# gemmini-mlir

Merlin out-of-tree compiler starter for gemmini (xdsl flavor, `merlin.oot`).

## Dialect levels

| level | dialect | models |
| --- | --- | --- |
| `tile` | `gemmini_tile` | Typed tile computations with executable semantics derived from the design contract. |
| `isa` | `gemmini_isa` | Instruction encodings, operand constraints and verifier rules derived from isa.py. |

## Conversion chain

`input -> tile -> isa -> llvm`

The generated driver calls each step in `conversion/<from>_to_<to>/`. The starter
provides conversion entry points. The backend author or agent implements and tests
the rewrites before running end-to-end compilation.

The generated [tile importer](conversion/input_to_tile/__init__.py) checks the
design and mapping hashes and translates bound `merlin_iface.tile`
operations to the generated virtual dialect. Run
`merlin oot compile . INTERFACE --through tile --out DIR` for the virtual IR
receipt. Run `python tools/run_tile.py --help` for the raw buffer options.
Residency metadata records a request for a later stage. Tile-to-ISA, scheduling
and code generation need a physical backend.


## Global optimization

The OOT driver reads [its target dialect pipeline](dialect/transforms/pipeline.json). Merlin reads
[heuristic knobs](global-opt/heuristics/knobs.json) and [quantization schemes](global-opt/quantization/schemes.json). Merlin reads transform and fusion selections from `global-opt/plan.json` for this interface input.
See `docs/oot-repository-format.md` in the Merlin checkout for the integration contract.

## Build and compile

The [OOT manifest](merlin-oot.json) records the build and compile commands.
