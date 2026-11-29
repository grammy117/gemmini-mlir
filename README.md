# Full-model accelerator backend optimization

This development branch contains the numerical fixes and general scheduling improvements evaluated after the paper's Exo-assisted compiler. It preserves the existing device-tuning defaults. The decoder-chain host optimizations described below are on by default for whole captured programs. Select a measured configuration explicitly using the [reproduction guide](compiler/benchmarks/full_models/README.md).

| Configuration | Measured workload | Complete-model FireSim cycles |
| --- | --- | ---: |
| combined-v3 | ResNet-50, original common controller | 42,161,644 |
| full-v1 | TinyLlama, 128-token prefill and 32 greedy decode steps | 25,565,477,501 |

These are kernel-provider comparisons with the same original host controller and numerical program per model. They are separate from experiments that compile the full host program through Merlin. Each configuration has its own source inventory and results. The combined-v3 ResNet result does not establish a TinyLlama result for that configuration.

## Whole-program decoder-chain configuration

This branch also ports the host-lowering and shared-product grouping optimizations from `work/transformer-intergroup-3block`. They apply only when the compiler lowers a complete captured tensor program (the mixed host/device route). `merlin_iface` kernel-provider sources, including the ResNet and TinyLlama provider builds above, never reach them. They are on by default in `compiler/optimization.json`. Setting every Boolean `GEMMINI_OPT_*` override to `0`, with `GEMMINI_OPT_NATIVE_HELPERS=none`, reproduces the full-model compiler's executable byte for byte. Device tuning defaults are unchanged.

| Configuration | Measured workload | Verilator RTL cycles |
| --- | --- | ---: |
| combined-v3 | Three sequential Llama-style decoder blocks, whole program compiled | 1,957,734 |
| transformer-v1 | Same program | 1,060,118 |
| transformer-v1, `GEMMINI_OPT_FUSION=0` (original fuse-then-generalize order) | Same program | 984,250 |

See [TRANSFORMER_OPTIMIZATION_REPORT.md](TRANSFORMER_OPTIMIZATION_REPORT.md) for each optimization, its legality conditions and the per-step measurements.

The original paper compiler remains on `paper/refinement/exo-kernels-4plus4h`. Existing records directly under `experiment/` describe that historical compiler, not the modified compiler on this branch. New measurements and exact configuration inventories are under [experiment/full-model-optimization](experiment/full-model-optimization). Historical documents retained inside exported compiler snapshots are provenance records, not current release instructions.

No weights, reference tensors, private controllers, or large execution artifacts are included in this repository. The guide identifies required external inputs and their expected hashes. Functional Spike checks establish numerical behavior. The full-model performance numbers come from FireSim and the decoder-chain numbers from the existing Gemmini Verilator RTL model; none of them are retired-instruction counts.
