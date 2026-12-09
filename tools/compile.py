"""The compiler driver Merlin runs: ``compile.py INPUT --out DIR``.

It runs each conversion, then the passes declared for its output dialect.
For a composed compiler it runs the base chain before the final conversion.
The final IR at each dialect level goes to ``DIR/ir/`` and the execution order
to ``DIR/compile.json``. Conversions expose ``convert(text)`` and passes
expose ``run(text)``.

When the last conversion also exposes ``emit(text: str, out: Path) -> str | None``,
its code generation, the driver calls it on the final IR and records the file it
wrote in ``out`` as the ``artifact`` (a RISC-V object or assembly defining ``forward``
with the ``merlin.c`` C signature), which ``merlin oot run`` links and executes.
Use ``--through tile`` to produce only the checked virtual tile stage.
"""

import argparse
import importlib
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import _repo  # noqa: E402


def plan(root: Path) -> list:
    """(kind, package, entry) in run order, across this repository and its bases."""
    manifest = json.loads((root / "merlin-oot.json").read_text())
    package = _repo.install(root, manifest["target"])
    staged = "target_pipeline" in manifest
    pipeline = manifest["target_pipeline"] if staged else manifest["global_opt"]["pipeline"]
    namespace = "dialect.transforms.passes" if staged else "global_opt.passes"
    passes = [("pass", f"{package}.{namespace}", entry | {"level": entry.get("after")})
              for entry in json.loads((root / pipeline).read_text())["passes"]]
    base = manifest.get("extends")
    steps = [] if staged else list(passes)
    for entry in manifest["conversions"]:
        if base and entry["to"] == "llvm":
            steps.extend(plan(root / base["path"]))
        steps.append(("conversion", package, entry))
        if staged:
            steps.extend(step for step in passes if step[2]["after"] == entry["to"])
    return steps


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("input", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--context", type=Path, help="merlin.oot.context: knobs, quantization recipe")
    parser.add_argument("--through", choices=("tile",), help="stop at verified virtual tile IR")
    args = parser.parse_args()
    manifest = json.loads((_repo.ROOT / "merlin-oot.json").read_text())
    if args.through and (manifest.get("extends") or not manifest.get("tile_mappings")
                         or manifest["dialects"][0]["level"] != args.through):
        parser.error("--through tile requires a non-composed compiler with a typed input-to-tile stage")
    context = json.loads(args.context.read_text()) if args.context else {}
    steps = plan(_repo.ROOT)
    text = args.input.read_text()
    (args.out / "ir").mkdir(parents=True, exist_ok=True)
    passes, stages = [], []
    for index, (kind, package, entry) in enumerate(steps, start=1):
        if kind == "pass":
            text = importlib.import_module(f"{package}.{entry['module']}").run(text)
            passes.append(entry["name"])
            level = entry["level"]
        else:
            module = importlib.import_module(f"{package}.conversion.{Path(entry['path']).name}")
            text = module.convert(text)
            passes.append(entry["pass"])
            level = entry["to"]
        if level is None or (index < len(steps) and steps[index][0] == "pass"
                             and steps[index][2]["level"] == level):
            continue
        ir = f"ir/{index}-{level}.mlir"
        (args.out / ir).write_text(text)
        if level != "llvm" or index == len(steps):
            stages.append({"level": level, "ir": ir})
        if level == args.through:
            break
    record = {"schema": "merlin.oot.compile", "stages": stages, "passes": passes,
              "knobs": context.get("knobs", {})}
    if "quantization" in context:
        record["quantization"] = context["quantization"]
    if args.through:
        record["through"] = args.through
        record["physical_residency_claimed"] = False
    else:
        emit = getattr(module, "emit", None)  # the last step is this repository's conversion to LLVM
        artifact = emit(text, args.out) if emit is not None else None
        if artifact:
            record["artifact"] = artifact
        record["abi"] = "merlin.c"
    (args.out / "compile.json").write_text(json.dumps(record, indent=2) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
