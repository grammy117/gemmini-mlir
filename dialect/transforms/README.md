# Target dialect transformations

Declare each pass in `pipeline.json` with `name` and `after`. The `after` value
names the dialect level whose IR the pass consumes. For example, a `tile` pass
runs after `input_to_tile` and before `tile_to_isa`. Passes at the same level run
in list order. For xDSL, supply a `module` in `passes/` that exposes `run(text)`.
For C++, register the pass in the driver's optimizer. The compile receipt
records the executed pass and conversion names in order.

Merlin runs the shared transformations, fusion and dispatch selection specified
by `global-opt/plan.json` before giving `merlin_iface` to the target compiler.
