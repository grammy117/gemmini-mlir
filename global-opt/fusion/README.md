# Fusion

Which operations a dispatch absorbs is not decided here. Merlin decides what is legal
(from the design description) and `../plan.json` chooses among the legal alternatives
(`placement`: `prefer`, per-site `sites`, `shared_operands`). The manifest's `accepts`
lists the dispatch forms this compiler lowers (`dispatch`, `dispatch_bias_relu_scale`,
...); Merlin refuses to hand it any other form.

On prepared input, read the dispatch_search member of MERLIN_DISPATCH_CANDIDATES.
It lists local exact covers, representative comparison classes, SSA boundaries, and
readout refusals. The device-first queue prefers more covered device operations
and then fewer dispatches. Recheck discovery after changing the input. For interface input,
merlin lower --auto-dispatch writes dispatch-search.json and a replayable selected-plan.json.
Use --dispatch-runner to measure alternative placements on a whole program.

A prepared experiment can retain its input-bound catalog below experiment/dispatch/.
Use merlin oot dispatch REPO NAME --design SPEC --publish BUNDLE to create it.
Run the same command without --publish to list choices. Supply --choice and
--out to replay a choice, or --runner and --out to compare checked alternatives.
The catalog records the source bundle and design hashes. Use the saved plan only
on that input. Apply a fresh search when a graph rewrite changes the legal regions.

This directory documents how the compiler lowers each accepted form: where the bias is
preloaded, how the `relu` and `scale` epilogue map onto the unit's output path, and what
it does with `resident` operands. Nothing here may depend on a model, case or test name.
