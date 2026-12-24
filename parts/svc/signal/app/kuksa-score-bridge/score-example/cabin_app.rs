// SPDX-License-Identifier: Apache-2.0
//! The S-CORE application of a cockpit test: it publishes the vehicle's speed (m/s) ten times a
//! second and owns the driver's temperature setpoint. A setpoint asked for on Climate2 is limited
//! to 16-28 degrees Celsius, applied, and published at once as the current one on Climate1. The
//! current setpoint is also repeated every second, for a bridge that connects later.
//!
//! cabin-app CONFIG SPEED_M_S SECONDS
use score_com::*;
use std::future::Future;
use std::pin::pin;
use std::sync::Arc;
use std::task::{Context, Poll, Wake, Waker};
use std::thread::Thread;
use std::time::{Duration, Instant};

#[derive(Debug, Reloc, CommData)]
#[repr(C)]
#[comm_data(id = "SpeedSample")]
pub struct SpeedSample {
    pub value: f64,
    pub quality: u8,
}
#[derive(Debug, Reloc, CommData)]
#[repr(C)]
#[comm_data(id = "TargetSpeed")]
pub struct TargetSpeed {
    pub value: f64,
}
#[derive(Debug, Reloc, CommData)]
#[repr(C)]
#[comm_data(id = "CruiseControlEnabled")]
pub struct CruiseControlEnabled {
    pub value: bool,
}
#[derive(Debug, Reloc, CommData)]
#[repr(C)]
#[comm_data(id = "CabinTemperature")]
pub struct CabinTemperature {
    pub value: f32,
}
interface!(
    interface VehicleDynamicsService {
        Id = "VehicleDynamicsService",
        speed: Event<SpeedSample>,
        target_speed: Event<TargetSpeed>,
        cruise_control_enabled: Event<CruiseControlEnabled>,
    }
);
interface!(
    interface CabinClimateService {
        Id = "CabinClimateService",
        driver_temperature_target: Event<CabinTemperature>,
        driver_temperature: Event<CabinTemperature>,
    }
);

/// Wakes the main thread when S-CORE's receive handler fires.
struct Unpark(Thread);
impl Wake for Unpark {
    fn wake(self: Arc<Self>) {
        self.0.unpark();
    }
}

fn main() {
    let a: Vec<String> = std::env::args().collect();
    let (speed, secs): (f64, u64) = (a[2].parse().unwrap(), a[3].parse().unwrap());
    let mut b = LolaRuntimeBuilderImpl::new();
    b.load_config(std::path::Path::new(&a[1]));
    let rt: LolaRuntimeImpl = b.build().expect("runtime");
    let spec = |s: &str| InstanceSpecifier::new(s).expect("specifier");
    let dynamics = rt
        .producer_builder::<VehicleDynamicsServiceInterface>(spec("/Vehicle/Service1/Instance"))
        .build()
        .expect("dynamics producer")
        .offer()
        .expect("dynamics offer");
    let climate = rt
        .producer_builder::<CabinClimateServiceInterface>(spec("/Vehicle/Climate1/Instance"))
        .build()
        .expect("climate producer")
        .offer()
        .expect("climate offer");
    println!("offered");

    let waker = Waker::from(Arc::new(Unpark(std::thread::current())));
    let mut cx = Context::from_waker(&waker);
    let (start, step) = (Instant::now(), Duration::from_millis(100));
    let (mut tick, mut setpoint, mut target) = (0u32, 22.0f32, None);
    let publish = |value: f32| {
        if let Err(e) = climate.driver_temperature.allocate().and_then(|s| s.write(CabinTemperature { value }).send()) {
            println!("setpoint not published: {e:?}");
        }
    };
    while start.elapsed().as_secs() < secs {
        if start.elapsed() >= step * tick {
            if let Err(e) = dynamics.speed.allocate().and_then(|s| s.write(SpeedSample { value: speed, quality: 3 }).send()) {
                println!("speed not published: {e:?}");
            }
            if tick % 10 == 0 {
                publish(setpoint);
            }
            if target.is_none() {
                let d = rt.find_service::<CabinClimateServiceInterface>(FindServiceSpecifier::Specific(spec(
                    "/Vehicle/Climate2/Instance",
                )));
                if let Some(c) = d.get_available_instances().ok().and_then(|i| i.into_iter().next()) {
                    target = c.build().ok().and_then(|c| c.driver_temperature_target.subscribe(3).ok());
                }
            }
            tick += 1;
        }
        let mut asked = None;
        if let Some(t) = &target {
            let receive = pin!(t.receive(SampleContainer::new(3), 1, 3));
            if let Poll::Ready((mut samples, _)) = receive.poll(&mut cx) {
                while let Some(s) = samples.pop_front() {
                    asked = Some(s.value);
                }
            }
        }
        if let Some(value) = asked {
            setpoint = value.clamp(16.0, 28.0);
            publish(setpoint);
            println!("setpoint asked {value} applied {setpoint}");
            continue;
        }
        std::thread::park_timeout((step * tick).saturating_sub(start.elapsed()));
    }
    let _ = climate.unoffer();
    let _ = dynamics.unoffer();
}
