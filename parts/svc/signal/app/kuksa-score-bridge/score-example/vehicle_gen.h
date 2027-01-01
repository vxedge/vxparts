// SPDX-License-Identifier: Apache-2.0
// The VehicleDynamicsService and CabinClimateService interfaces that Eclipse KUKSA's mw_com_provider is generated for.
// Layouts match mw_com_provider/generated/mw_com_provider_types.rs.
#ifndef VEHICLE_DYNAMICS_EXAMPLE_VEHICLE_GEN_H
#define VEHICLE_DYNAMICS_EXAMPLE_VEHICLE_GEN_H
#include "score/mw/com/types.h"
#include <cstdint>

namespace vehicle
{
struct SpeedSample
{
    double value;
    std::uint8_t quality;
};
struct TargetSpeed
{
    double value;
};
struct CruiseControlEnabled
{
    bool value;
};
struct CabinTemperature
{
    float value;
};

template <typename Trait>
class VehicleDynamicsService : public Trait::Base
{
  public:
    using Trait::Base::Base;
    typename Trait::template Event<SpeedSample> speed{*this, "speed"};
    typename Trait::template Event<TargetSpeed> target_speed{*this, "target_speed"};
    typename Trait::template Event<CruiseControlEnabled> cruise_control_enabled{*this, "cruise_control_enabled"};
};
using VehicleDynamicsProxy = score::mw::com::AsProxy<VehicleDynamicsService>;
using VehicleDynamicsSkeleton = score::mw::com::AsSkeleton<VehicleDynamicsService>;

template <typename Trait>
class CabinClimateService : public Trait::Base
{
  public:
    using Trait::Base::Base;
    typename Trait::template Event<CabinTemperature> driver_temperature_target{*this, "driver_temperature_target"};
    typename Trait::template Event<CabinTemperature> driver_temperature{*this, "driver_temperature"};
};
using CabinClimateProxy = score::mw::com::AsProxy<CabinClimateService>;
using CabinClimateSkeleton = score::mw::com::AsSkeleton<CabinClimateService>;
}  // namespace vehicle
#endif
