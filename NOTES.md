# Gemmini compiler status

Implemented complete xDSL conversion chain and executable RV64GC/lp64d/medany
object generation. One compilation and one forward handle all SSA values and
all function results in ABI order. No kernels/ fixtures were present.

## Design and decisions

- Keep shared plan's device-first/default placement and empty shared transform
  list. Dispatches select products; generic host lowering handles their context.
- Input conversion resolves outlined region arguments, products and optional i32
  per-column seed. Pinned tiles retain generated gemmini_tile.matmul virtual
  semantics; general products use registered gemmini_tile.product operations.
- Registered target pass verifies static i8 inputs, i32 accumulators, and the
  design's 16x16x16 tiles. Driver records conversions, passes and knob values.
  This version introduces no tuning knobs.
- Explicit weight-stationary loops use scratchpad rows 0..15 and 16..31 and
  accumulator rows 0..15, within design memory capacities. Each k tile loads A/B,
  preloads B/destination, computes, and full-i32 MVOUT completes the output tile.
  Bias uses full-width accumulator MVIN3, stride zero, accumulating first compute.
  Never emit hardware loop/config-loop commands.
- ISA level interleaves EmitC host fragments and registered single-command
  gemmini_isa.issue ops with opcode/funct fields and runtime register expressions.
  This extends the generated constant-payload instruction catalog.
- Final LLVM dialect is the actual compiled host/accelerator program, imported
  with mlir-translate. Object emission translates that final stage back and
  compiles it; there is no separate bypass path for generating the object.
- Host lowering covers affine linalg generics/reductions, reduce, transpose,
  reshape, concat, splat, insert/extract slices and quantization arithmetic.
  Round-even uses RISC-V RNE conversions; FP contraction is disabled.
  Device stores are fenced before host reads and all returns.
- Intermediate arrays use static BSS, avoiding heap dependencies. Memory reuse
  and performance optimizations remain later-stage opportunities.
- LLVM tools must come from a compatible suite. Execution PATH contains an older
  mlir-translate, so prefer LLVM_BIN or the available llvm-build suite.

## Verification

- oot_check passes, including forbidden-instruction scan.
- Fresh probe seed 21: 10/10 across matmul, chains, conv, residual, pool, fc, block.
- Default dispatch probes seed 73: 6/6 including bias and pinned virtual tiles.
- Spike seed 12: 4/4 plain/connected products, dimensions up to 32.
- Spike seed 9: 4/4 bias products, dimensions up to 32.
- Spike seeds 20/52: 8/8 conv, residual, fc, pool, blocks; identity/projection
  shortcuts and max/average pooling exercised.
- Offload seed 73: 4/4 plain/bias/connected products depend on accelerator
  commands; zero matching outputs except 16/112 in one degenerate plain product.
- Final Spike seed 91: 4/4 matmul, chain, conv, pool after registered dialect
  verification and code-generation error reporting changes. Final oot_check is clean.
- Generated tile pytest passes; generated machine verification checks all 27
  modes, 30 operations, 414 accepted and 400 rejected boundary cases.

## Limits and open observations

- Annotated Spike timing unavailable: tool reports missing
  /scratch/grammy/blast-dev/builds/spike-timing/model.json.
- oot_run with family dispatch_tile fails during its reference evaluation:
  no numpy evaluation for builtin.unregistered. Pinned tiles pass format,
  fresh compilation probes and generated tile interpreter. This tool issue
  does not provide an executable result for that form.
- One quantized layer offload run matched many bias-dominated outputs with
  commands skipped. Direct product offload passes; all product arithmetic in
  this compiler is exclusively on Gemmini.
- Independent public-phase gate has no dedicated tool here. Whole bottleneck
  graphs are tested through the block family. Await grader.
