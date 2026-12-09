# Quantization

Merlin derives [the admissible numerical contracts](schemes.json) from operand formats,
reduction order, tile mappings, readout bindings and workload quantization policies.
Each entry pins the arithmetic, including the paired ranges and the order of
rounding and saturation. Capture-only settings such as calibration count and
observer epsilon may vary because the compiler consumes explicit scales.

When a bundle contains a recipe, Merlin compares it with these contracts before
handing the recipe to the OOT compiler. Admission checks input compatibility.
The compiler must also implement the corresponding lowering. Run `merlin design
capsules SPEC --oot .` to produce TorchAO and numerical witnesses for supported mappings.
