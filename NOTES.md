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
  Device stores are fenced before host reads and all returns. Square root uses
  explicit Rocket fsqrt.s with RNE, and reciprocal square root uses binary32
  1/sqrt. Neither operation requires libm, including special-value inputs.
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

## Round 1: public-phase reciprocal square root

Grader round 0 passed format, probes (6/6), offload (3/3), and Spike (3/3),
but public-phase compilation stopped at unsupported scalar math.rsqrt.
Added general math.rsqrt host lowering as binary32 1/sqrt(x). Also replaced
math.sqrt's compiler builtin with explicit fsqrt.s so negative inputs cannot
introduce a sqrtf/errno library dependency in the bare-metal object.

Validation after the fix:
- New tests/host/rsqrt.mlir returns both sqrt and rsqrt arrays through the full
  ABI. Its regression test compiles all stages and verifies the resulting object
  defines forward and has no unresolved symbols. Generated assembly has fsqrt.s
  and fdiv.s. Host math and generated tile pytest: 2 passed.
- oot_check: clean.
- Spike seed 118: 3/3 connected matmul, projection residual, projection block.
- Public-phase itself remains available only to the independent grader; await
  its rerun to confirm the missing operation was the final issue.

## Round 2: upstream linalg construction failure

Grader round 1 again passed format, probe (6/6), and offload (3/3), then
reported a pre-driver interface-lowering error for matmul_0_12x3x14:
Could not build linalg op at %result = linalg.generic. Public-phase was not
reached, so the preceding rsqrt fix remains pending independent confirmation.

Investigation and evidence:
- oot_run seed 829351741, families matmul/matmul_bias/matmul_chain: 3/3 pass
  with max_dim 16 and 32. The exposed tool draws different shapes from the
  grader despite the same reported seed. A matmul-only replay also passes.
- A valid complete interface with exactly M=12,K=3,N=14 compiles through every
  target stage to forward.o. Reproducer and artifacts are under
  build/upstream-repro/ (not compiler inputs or dependencies).
- Host math/tile pytest still passes (2 tests); oot_check is clean.
- The reported failure occurs in Merlin interface lowering, before target
  driver invocation. The documented optional shared transforms run after input
  admission/parsing, so there is no supported repository hook to repair the
  reported linalg construction error before it occurs. Merlin implementation
  and grader source are unavailable and were not inspected.

No backend or shared-plan change is justified by this evidence. Preserve the
working implementation and rsqrt fix. The external interface-lowering issue
needs a reproducible source input or upstream repair; a fresh independent
public-phase evaluation is still needed.

## Round 3: public-phase error function

Grader round 2 passed format, probe (6/6), offload (3/3), and Spike (3/3).
The previous upstream linalg construction failure did not recur. Public-phase
now compiles beyond rsqrt and stops at unsupported scalar math.erf.

Added reusable math.erf lowering to an object-local erf_float routine in
conversion/tile_to_isa/math_runtime.py. It evaluates Kummer's positive series
for erf, using binary64 intermediates to avoid cancellation near +/-1. The
exp(-x*x) factor uses a Taylor series after reduction to [-0.5,0], then five
squarings. At |x| >= 4, binary32 erf rounds to +/-1. NaNs and signed zero are
preserved. No external exp/erf/libm symbols or heap are needed. This is general
host numerical lowering and does not select programs or models by name.

Validation:
- The full-chain host fixture now returns sqrt, rsqrt, and erf through the ABI;
  its object defines forward and has no unresolved symbols.
- A native compilation of the exact runtime C is compared against independent
  system binary64 math.erf rounded to binary32: 20,000 uniform samples, 4,000
  random bit patterns, and explicit special/boundary values agree within 1 ULP.
- Host math and tile regression tests: 3 passed.
- oot_check: clean.
- Spike seed 277: 3/3 connected products, identity block, fully connected layer.
- The independent public-phase rerun is still needed to establish the final gate.
