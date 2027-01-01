#!/usr/bin/env python3
"""Renders the KUKSA mw_com_provider's templates from a model. Its own generator is not public.
Usage: render.py MODEL.json TEMPLATE_DIR OUT_DIR   (needs jinja2 and rustfmt)"""
import json, pathlib, subprocess, sys
import jinja2
model, tdir, out = json.load(open(sys.argv[1])), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
names = {p.name[:-6].rsplit(".", 1)[0]: p.name for p in tdir.glob("*.jinja")}
load = jinja2.FunctionLoader(lambda n: (tdir / names.get(n, n)).read_text())
env = jinja2.Environment(loader=load, trim_blocks=True, lstrip_blocks=True, keep_trailing_newline=True,
    finalize=lambda v: str(v).lower() if isinstance(v, bool) else v)
env.globals["macros"] = env.get_template("macros").module
for name, file in names.items():
    if name == "macros": continue
    text = env.get_template(name).render(json=model)
    dst = out / file[:-6]
    if dst.suffix == ".json": text = json.dumps(json.loads(text), indent=2) + "\n"
    dst.write_text(text)
    if dst.suffix == ".rs": subprocess.run(["rustfmt", "--edition", "2021", str(dst)], check=True)
