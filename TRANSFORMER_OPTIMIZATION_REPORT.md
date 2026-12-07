# Decoder-chain optimizations on the full-model backend

This branch, `work/full-model-optimization-plus-transformer`, takes the compiler delivered on `mlsys27/full-model-optimization` and applies the host-lowering and grouping optimizations developed on `work/transformer-intergroup-3block`.

**Benchmark.** Three complete Llama-style decoder blocks run back to back on the existing Gemmini RTL. Results:

- **mlsys:** 1,957,734 cycles.
- **Combined:** 1,060,118 cycles. That is a 45.8% reduction, or a 1.85× speedup.
- **Correctness:** all 256 final outputs are bit-exact to the quantized PyTorch reference in both arms.
- **Measured best:** one ported change, running `linalg-generalize-named-ops` *before* elementwise fusion, costs cycles once everything else is on. Restoring the original pass order alone (`GEMMINI_OPT_FUSION=0`; upstream fusion still runs, as on mlsys) gives **984,250 cycles**: a 49.7% reduction from mlsys, or 1.99×. Every other pass's receipt is identical in that arm.
- **Defaults:** the branch keeps the local branch's defaults so the port stays faithful. Flipping this one default is a single-line change to `compiler/optimization.json`.

The mlsys device-scheduling changes are inert on this workload: its executable is byte-identical to the frozen paper compiler's. Every cycle of the difference therefore comes from the ported optimizations. The section [Optimizations](#optimizations) explains each one: what changed, where it sits in the stack, why it is legal, what it transforms, and how far it generalizes.

**Which ones belong in Merlin core.** Four of the ported passes don't depend on Gemmini or on how this particular compiler emits its IR: pure-tensor CSE (1), static strided-copy lowering (6), and the pair aligned allocation plus call contracts (4 + 5). CSE and the copy lowering can't add work. The pair joins them after one fix: today aligned allocation can lose, because the arena binder doesn't accept `aligned_alloc`. Bounded RNE (3) and helper inlining (7) need an explicit policy, because their gains depend on the host ISA and the build shape. Generalize-before-fusion (2) costs cycles. Shared-product scheduling (8b) is Gemmini-specific. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

| Compiler | Profile | Compiler tree digest | Three-block cycles | Device calls | ELF bytes |
|---|---|---|---:|---:|---:|
| mlsys27 `506ed74` | `combined-v3` | `fcd2d9a6…` | 1,957,734 | 21 | 196,696 |
| **This branch `0653ac0`** | **`transformer-v1`** | **`5cd66a04…`** | **1,060,118** | **12** | **168,704** |
| This branch `0653ac0`, `GEMMINI_OPT_FUSION=0` (original fuse-then-generalize order) | `transformer-v1` | `5cd66a04…` | 984,250 | 12 | 176,896 |

## Benchmark and method

**Workload.** The benchmark is three sequential decoder blocks, each with distinct quantized weights:

- batch 1, 8 tokens, model width 32, 2 heads of width 16, MLP width 64
- each block contains RMSNorm, RoPE, causal attention, both residuals and the SiLU-gated MLP
- each of the 21 projections is a W8A8 integer product on Gemmini: `int8(round_even(x·32))`, then `int8 × int8 → int32`, then scale back by `1/4096`

Normalization, attention scores, softmax, residuals and SiLU stay FP32 on the Rocket host. The capture and references live in [`walkthrough/three_block_optimization/capture/`](walkthrough/three_block_optimization/capture/); they are the same bytes measured on the source branch.

**Route.** Every arm goes through the same steps:

1. The unchanged walkthrough builder ([`prepare_variant.py`](walkthrough/attention_optimization/prepare_variant.py)) runs the compiler, then Clang `-O3` (RV64GC, `-ffp-contract=off`, no vectorization), and links the bare-metal runtime.
2. A Spike run compares all outputs.
3. The ELF runs on the existing `GemminiRocketConfig` Verilator model (SHA-256 `a37f42b6…`), pinned to one host core.
4. `mcycle` brackets the complete `kernel_entry`: host math, allocation, copies, descriptors, device command issue, waits and device work. Boot and printing are excluded.

**Arm identity.** Each arm's compiler is exported from an exact commit plus a tuning file into a fresh directory ([`bench.py`](walkthrough/combined_chain/bench.py)) and identified by its tree digest. Both measured configurations are registered profiles, so `compiler/benchmarks/full_models/prepare_profile.py transformer-v1` (or `combined-v3`) reproduces the exact compiler and verifies every file. Both arms use the same `combined-v3.tuning.json`.

**Determinism.** Verilator is deterministic for a given loadable image, so each distinct image is run once. An arm whose loadable image equals an already-measured one inherits that cycle count, and the inheritance is recorded in [`results.json`](walkthrough/combined_chain/results.json).

**Gates checked before any timing.** These are byte comparisons of loadable images and of `combined.ll`:

| Gate | Result |
|---|---|
| Ported compiler with every local pass off equals mlsys | identical (`c0db7e5e…`) |
| Same, with grouping sub-flags on but `GROUPS=0` | identical: sub-flags are inert without clustering |
| mlsys `combined-v3` equals the frozen paper compiler `7cd030e` | identical: the mlsys three-block run is also the first frozen three-block measurement |
| Combined default equals the measured local final build | identical (`176f6dd1…`, same `combined.ll`) |
| Last ladder step (`GROUPS=1`) equals the plain default build | identical |
| mlsys `compiler/tests` | 298 passed before the port and 298 after; 299 at the branch tip, which adds the `transformer-v1` exact-export case |
| Ported semantic checks (`check_*.py`) | 52 cases pass |

## Results

| Step (cumulative, three blocks) | Cycles | Δ vs previous | Δ vs mlsys | ELF bytes | Device calls |
|---|---:|---:|---:|---:|---:|
| mlsys27/full-model-optimization, combined-v3 profile | 1,957,734 | — | — | 196,696 | 21 |
| + pure-tensor CSE before device extraction | 1,624,250 | -333,484 (-17.03%) | -17.03% | 168,024 | 21 |
| + generalize named ops before elementwise fusion | 1,639,267 | +15,017 (+0.92%) | -16.27% | 155,736 | 21 |
| + bounded scalar RNE quantization | 1,449,383 | -189,884 (-11.58%) | -25.97% | 151,584 | 21 |
| + aligned_alloc host allocation | 1,281,707 | -167,676 (-11.57%) | -34.53% | 159,720 | 21 |
| + allocator and math call contracts | 1,137,173 | -144,534 (-11.28%) | -41.91% | 159,720 | 21 |
| + static strided-copy lowering | 1,078,242 | -58,931 (-5.18%) | -44.92% | 171,552 | 21 |
| + full native helper inlining | 1,067,468 | -10,774 (-1.00%) | -45.47% | 168,704 | 21 |
| + shared-product grouping (= combined default) | 1,060,118 | -7,350 (-0.69%) | -45.85% | 168,704 | 12 |

How to read the ladder:

- Each step enables one more optimization on top of the previous step, so a step's Δ includes its interactions with everything already enabled.
- The source branch saw the order matter. Call contracts alone gained little until allocation provenance was visible, and grouping regressed at an early checkpoint before helping at the end.
- A different order would shift credit between steps without changing the endpoints.
- The fusion reordering is the clearest case. In ladder position it costs +0.92%. Restoring the original order in the finished build saves 7.16% (step 2), so its cost grows once the later passes are on. This benchmark measures that interaction but does not decompose it.

**Dynamic call counts.** These come from a functional Spike profile ([`profile_program.py`](walkthrough/combined_chain/profile_program.py)) that wraps runtime functions; Spike counts are never used as timing. For three blocks:

| Arm | `rsqrtf` | `sinf` / `cosf` | `expf` | `powf` | `memrefCopy` | heap allocations | `free` |
|---|---:|---:|---:|---:|---:|---:|---:|
| mlsys | 1,536 | 768 / 768 | 1,920 | 0 | 36 | 81 `malloc` | 81 |
| + CSE | 1,536 | 64 / 64 | 1,920 | 0 | 36 | 61 `malloc` | 61 |
| + aligned alloc | 1,536 | 64 / 64 | 1,920 | 0 | 36 | 81 `aligned_alloc` | 81 |
| + contracts | **48** | 64 / 64 | 1,920 | 0 | 36 | 81 | 81 |
| + static copies | 48 | 64 / 64 | 1,920 | 0 | **0** | 81 | 81 |
| + inlining, grouping | 48 | 64 / 64 | 1,920 | **8** | 0 | 81 | 81 |
| final, original fuse-then-generalize order | 48 | 64 / 64 | 1,920 | 8 | 0 | 95 | 95 |

**Host/device split.** The functional profile's retired-instruction proxy puts device-call segments at 0.78% of the mlsys run and 0.56% of the combined run. The 640 `expf` per block (attention softmax and MLP SiLU) are untouched. They depend on runtime activations, and replacing libm would change the numerical contract.

## The mlsys27 device changes on this workload

`combined-v3` enables device-side knobs:

- convolution spatial pipelining and K segments, horizontal boundary batching, strided pointwise gather
- dense traffic-family selection, batched and staged initializers, segmented ready readout
- batched and tracked elementwise epochs

On three decoder blocks it produces a loadable image byte-identical to the frozen paper compiler's. It also stays byte-identical *with* the ported grouping: the combined default equals the local branch's final image, which was built with the frozen tuning.

What the evidence shows:

- There are no convolutions, pools, or device-side residual or bias epilogues for those knobs to act on.
- The dense products are 8×32×32, 8×32×64 and 8×64×32 with zero initializers. The identical images show that the traffic-family, initializer and segmented-readout selections all keep the incumbent schedules at these sizes, both for the seven single-product groups and for the `{Q,K,V}` and `{gate,up}` shared-product clusters.
- A positive control on the one-block build shows the route does read the exported tuning: flipping `DENSE_RHS_TRANSFERS` from `block64` to `primitive` changes 723 lines of `combined.ll`. So "identical" means the incumbent schedule was selected, not that the knobs were ignored.

This says nothing about the larger shapes the mlsys knobs target. On their held-out panel the GEMM family improved to 0.953× (BERT/ViT shapes).

## Where each optimization sits

```text
PyTorch decoder chain ─► model2MLIR FXImporter ─► captured tensor MLIR (linalg/tensor/arith/math)
   │  [1] pure-tensor CSE                     backend/source_cse.py           tensor SSA, before routing
   │  [8a] shared-product source clustering   backend/source_clusters.py      tensor SSA, before routing
   ▼
device-region discovery and extraction (backend/source_groups.py) ──► device groups ──► Gemmini schedules
   │  [8b] wide per-member RHS, shared readout epochs, literal epochs
   │       backend/shared_products.py, shared_rhs_transfers.py               checked schedule IR
   ▼
host program (stock-CLI upstream MLIR pipeline, compiler_library/merlin/llvmlower/stock_cli.py)
   │  [2] generalize-named-ops before linalg-fuse-elementwise-ops             host tensor IR
   │      one-shot-bufferize … ownership-based deallocation
   │  [6] static strided memref.copy → typed loop nest  backend/host_copies.py   bufferized memref IR
   │      convert-linalg-to-loops … 
   │  [4] finalize-memref-to-llvm{use-aligned-alloc=true}                     memref → LLVM
   ▼
llvm-link host + device + shims ─► combined.ll
   │  [3] bounded RNE legalization    backend/host_quant_rne.py               linked LLVM IR
   │  [5] allocator/math contracts    backend/host_contracts.py               linked LLVM IR
   │  [7] helper visibility/inlining  backend/native_helpers.py               linked LLVM IR
   ▼
Clang -O3 (RV64GC, lp64d) ─► model.o ─► link bare-metal runtime ─► ELF ─► Verilator RTL
```

Every optimization is selected in [`compiler/optimization.json`](compiler/optimization.json), and each has a `GEMMINI_OPT_*` override:

- `SOURCE_CSE`, `FUSION`, `GROUPS`, `WIDE_SHARED`, `LITERAL_SHARED`, `READOUT_SHARED`
- `RNE`, `ALIGNED_ALLOC`, `CONTRACTS`, `STATIC_COPIES`
- `NATIVE_HELPERS` = `none` | `internalize` | `inline_all` | `inline_adapters`

With every Boolean override set to `0` and `GEMMINI_OPT_NATIVE_HELPERS=none`, the compiler reproduces the mlsys executable byte for byte.

## Which optimizations belong in Merlin core

**The question.** Merlin's ownership rule (its `AGENT.md` and `CLAUDE.md`) puts any transform that can be selected independently of the accelerator in Merlin. Target facts, device schedules and instruction selection stay in the target's out-of-tree (OOT) repository, of which this compiler is one. This section reads "regardless of the backend or agent" as follows: the pass stays correct and profitable whatever OOT compiler, written by whichever agent, produced the device side, and it does not rely on how this compiler happens to spell its IR.

**What "guaranteed" can mean.** One workload measured once guarantees nothing elsewhere. The tests below are about mechanism instead:

1. **No accelerator facts.** The pass reads no device facts, schedules or OOT modules. It runs on IR that every Merlin route produces: tensor SSA, bufferized memrefs or host LLVM.
2. **No reliance on this compiler's spelling.** Its benefit doesn't depend on an IR form that only this compiler emits, or on a defect in this compiler. A matcher keyed on one spelling is still safe elsewhere, but it may never fire.
3. **Can't add work.** When it fires, it only removes dynamic work or adds true facts. It doesn't recompute values, give up another optimization or bet on inlining. Second-order costs, such as code size and longer live ranges, are named below.

A pass that passes all three never makes the host do more work. How much it saves still depends on the input.

| # | Optimization | Layer | 1. No accelerator facts | 2. Spelling-independent | 3. Can't add work | Verdict |
|---|---|---|---|---|---|---|
| 1 | Pure-tensor CSE | tensor SSA | yes | yes | yes (live ranges) | **Core, default on** |
| 6 | Static strided copies | bufferized memref | yes | yes | yes (code size) | **Core, default on** |
| 4 + 5 | `aligned_alloc` + call contracts | memref→LLVM; LLVM declarations | yes | yes | only after the arena-binder fix | **Core, default on after one fix** |
| 3 | Bounded RNE | linked LLVM | yes, but host-ISA-specific | no: one quantizer spelling | yes, when it fires | Core already has the mechanism; host ISA is an explicit policy |
| 7 | Helper inlining | linked LLVM | yes | no: single-entry executable | no | The bug-fix lesson goes to core; inlining stays a policy |
| 2 | Generalize before fusion | host tensor IR | yes, but the sign depends on what the backend offloads | no: depends on which ops arrive as named ops | no (measured +7.16%) | Already a core flag; leave it off |
| 8a | Shared-product clustering | tensor SSA | legality yes; payoff needs a shared-operand schedule | no: uses Gemmini's contraction discovery | no | Legality check could move; the decision stays in the OOT |
| 8b | Shared-product schedules | device schedule IR | no | — | — | **Stays in the OOT** |

**Where each one lives today.** "Core" means `src/merlin` on the local Merlin branch `mlsys27/megaphase` (`e47c4fd16`). Local `main` (`e45205bf9`) lacks `tensor_provenance_cse`, `host_pointwise_fusion` and `stock_cli`. The bundled `compiler/compiler_library/merlin` matches megaphase in every related module checked (`late_quant_rne`, `copy_expand`, `tensor_provenance_cse`, `host_pointwise_fusion`, `arena_bind`, `ciface_inline`, `pipeline`), except `stock_cli.py`. A third Merlin branch, `mlsys27/full-model-optimization`, also carries the opt-in `post_round_clamp` that step 3 compares against.

Two core gates matter for promotion. `check_no_regex.py` rejects `import re` in core library code, and `check_no_target_name.py` rejects target-name literals such as `gemmini`. Every ported pass's receipt schema starts with `gemmini.`, except the two source passes (`optimized.*`).

| # | Already in Merlin core | Where the port lives | Blocks a move to core as written |
|---|---|---|---|
| 1 | `tensor_provenance_cse` merges duplicate views, copies, transposes and casts (megaphase only) | OOT `source_cse.py`, which imports those helpers and adds the elementwise `linalg.generic` rule | nothing in the gates; needs independent shape tests |
| 6 | `copy_expand` (`expand_memref_copy`, main and megaphase): default off, Python-runner route only, rewrites *every* static copy | OOT `host_copies.py`, wired in through the bundled `stock_cli.py` | the bundled `stock_cli.py` imports `backend.host_copies`, so core would import the OOT; schema `gemmini.static_host_copies.v1` |
| 4 | not present; `arena_bind` matches only `@malloc(i64 N)` | bundled `stock_cli.py` only | `import re` in that `stock_cli.py` |
| 5 | not present | OOT `host_contracts.py` | `import re`; schema `gemmini.host_llvm_contracts.v1` |
| 3 | `late_quant_rne` has `host_isa` ∈ {`portable`, `rv64gc`} and a `combine_clamp` mode that emits the same `fmax.s`/`fmin.s`/`fcvt.w.s … rne` sequence | OOT `host_quant_rne.py`, which imports core helpers and duplicates the rewrite behind a different guard | duplicate implementation; schema `gemmini.scalar_bounded_quant_rne.v1` |
| 7 | `ciface_inline` marks for inlining only C-interface implementations whose flattened argument count exceeds a limit (default 256) | OOT `native_helpers.py` | `import re`; schema `gemmini.native_helpers.v1` |
| 2 | `MERLIN_GENERALIZE_BEFORE_FUSE` in `pipeline.py`; identity-domain fusion in `host_pointwise_fusion.fuse_live_pointwise` (megaphase) | OOT sets the variable in `host_runtime.py` | — |
| 8a | not present | OOT `source_clusters.py`, which imports `_contraction_plans`, `_raw_operands` and `_zero` from the OOT's `source_groups`, `source_shared_groups` and `frontend` | tied to Gemmini region discovery |

### Core, default on

**1. Pure-tensor CSE.** It runs on captured tensor MLIR before any routing decision, and imports only xDSL and core `tensor_provenance_cse`.

- **Can't add work.** It deletes whole operations and adds none. The second-order cost is that a merged value stays live until its last consumer, which can raise peak memory. Peak memory wasn't measured here; allocation sites fell from 127 to 83 and dynamic heap allocations from 81 to 61.
- **The gain depends on the frontend, not the backend.** The work it removes here is mainly RoPE tables that model2MLIR recomputed in 12 places, and Q, K and V quantizing one activation three times; the benchmark doesn't split the 17% between them. A frontend that already shares that work gains nothing and loses nothing.
- **Why stock `cse` doesn't already do it.** Every captured op carries its own `prov.*` attributes, and an attribute-exact CSE treats such ops as different. The host pipeline's `cse` also runs after extraction, when the duplicates already sit in separate host subgraphs. This pass ignores and merges `prov.*` attributes and nothing else.
- **Effect on backends.** Region discovery now sees one quantization feeding three products instead of three private copies. A backend that wants a private copy inside each device group must duplicate a multi-consumer pure producer itself. That is a backend capability, and Gemmini's grouping (8) uses the shared form.
- **To promote.** Fold the elementwise-generic rule into `deduplicate_tensor_preparation`, call it before device extraction on the core route, and add the independent shape and tail cases that Merlin's generalization rule requires. Two cleanups belong with it: `_eligible` checks the attribute set twice, and `_pure_body` hard-codes `arith.extsi` and `linalg.index` because the pinned xDSL lacks `Pure` on them.

**6. Static strided-copy lowering.** It runs on bufferized host memrefs and reads no target facts.

- **Can't add work.** Each rewritten copy replaces a call to MLIR's rank-generic `memrefCopy` walker with a typed load/store loop. Core's `copy_expand` documentation measured that walker at about 79 retired instructions per element.
- **Second-order cost.** Code size grows, by 11,832 bytes here (159,720 → 171,552). On a model with many distinct strided copies that becomes instruction-cache pressure.
- **Core already has the mechanism, with a broader rule.** `copy_expand` is a default-off feature on the Python-runner route. It turns *every* static copy into `linalg.copy` and relies on bufferization producing disjoint buffers. The OOT version is narrower: it rewrites only strided copies, leaves contiguous ones on `memcpy`, and proves the two allocation roots are distinct. The narrower rule is the one that can't add work, because a scalar loop is not guaranteed to beat `memcpy` on a large contiguous block.
- **To promote.** Keep one core implementation with the OOT's selection rule and root proof, spliced at the stock-CLI loop boundary and on by default. The bundled `stock_cli.py` currently imports the OOT module, which reverses Merlin's dependency direction.

**4 + 5. Aligned allocation and call contracts, as a pair.** Both are host-only and accelerator-free. (4) is an upstream lowering option, and (5) only edits declarations.

- **(5) alone adds true facts and nothing else,** but without the allocation provenance from (4) those facts change nothing. The source branch measured that directly.
- **(4) can still lose today.** It trades arena binding for provenance. Core `arena_bind._parse_malloc` matches only `call ptr @malloc(i64 N)`, so the 20 arena-bound sites (6,976 bytes) went back to the heap. Here the trade is a net win (-11.57%). On a model with many more static temporaries, the lost arena could outweigh the alias-analysis gain.
- **The fix.** Teaching the binder the two-argument `aligned_alloc(i64 A, i64 N)` form ([follow-up 2](#follow-ups-ranked-by-evidence)) removes the trade, and the pair then passes all three tests. The runtime must provide C11 `aligned_alloc`, and the route should refuse when it doesn't.
- **Where (5) belongs.** The fact that does the work is `nounwind willreturn` on `rsqrtf`, a non-standard libm name about which LLVM infers nothing. In core it belongs where the host lowering declares compiler-owned math functions, at declaration time, not in a post-link text rewrite. The allocator `noalias` facts duplicate LLVM's own inference except under `-fno-builtin`.
- **To promote.** Rewrite both without `re`, parsing the pipeline string and the LLVM declarations structurally, and rename the receipt schemas.

### Core mechanism, explicit policy

**3. Bounded RNE.** It is independent of the accelerator but specific to the host ISA. It is therefore not backend-independent in the sense that matters for host code.

- **Host ISA.** It emits RV64 F-extension inline asm and refuses any `host_isa` other than `rv64gc`. On a host whose LLVM backend already lowers round-to-even inline, the gain shrinks or disappears.
- **One spelling.** It matches a `roundevenf` call, then two ordered compare/select clamps at exactly the full integer range, then `fptosi`. A frontend or OOT that clamps before rounding, uses the `llvm.roundeven` intrinsic or uses other bounds will not match. The pass then changes nothing, which is safe but gains nothing.
- **When it fires,** it can't add work and is bit-exact.
- **Core already has it.** Core `late_quant_rne` (main and megaphase) contains this rewrite. It also has a `portable` mode, which substitutes the `llvm.roundeven.f32` intrinsic and keeps the clamps. The OOT pass imports core helpers and duplicates the rewrite behind a different guard: it accepts linked whole-program LLVM and checks ownership against the routed source.
- **To promote.** Widen core's guard to accept that input and delete the OOT copy. Keep the ISA choice explicit, with `portable` for hosts that have no qualified instruction sequence.

**7. Native helper inlining.** Split it in two.

- **The lesson is generic.** The frozen materializer requested inlining on `inline.ll`, a file read only by an `opt` stage that is absent here, so the request silently never took effect. Apply link-time policy to the IR that is actually compiled, and record a missing tool as a skipped stage, not as success. That holds for any route that hands work to an optional tool.
- **The policy is not guaranteed.** `inline_all` beat `inline_adapters` by 0.25% here, but it also left eight constant `powf` calls unfolded, because the freestanding entry is `no-builtins`. Forced inlining also grows code on larger models, and it assumes the single-entry `kernel_entry` executable.
- **The conservative candidate is `internalize`.** It gives LLVM's own cost model the whole program without forcing any inlining. It was not measured separately here.
- **To promote.** Rewrite without `re`, and decide whether it extends or replaces core `ciface_inline`.

### Do not make default

**2. Generalize before fusion.** The switch is already in core (`MERLIN_GENERALIZE_BEFORE_FUSE`); the OOT only sets it.

- **It can add work.** It lets upstream fusion recompute RoPE and mask work inside reductions, which cost 7.16% here.
- **The sign depends on the backend.** The cost lands in the attention contractions. They are FP32 in this capture and Gemmini takes only the int8 projections, so they stay on the host. A backend that also offloads attention would not pay it; one that leaves more contractions on the host would pay more.
- **The core candidate is identity-domain fusion.** `host_pointwise_fusion.fuse_live_pointwise` fuses a producer into a consumer only when both have the same domain. That removes buffers without recomputation, so it passes test 3 by construction. It has not been measured on this chain ([follow-up 1](#follow-ups-ranked-by-evidence)).
- **In this branch** the knob is `generalize_before_fusion` in `compiler/optimization.json`. Turning it off is the measured best (984,250 cycles); it stays on only to keep the port faithful.

**8. Shared-product grouping.** The device half (8b) stays in the OOT. Scratchpad row disjointness, 16×16 tiles, `CONFIG_ST` words and the `single_panel` limit of 4×4 tiles are all Gemmini facts.

- **The clustering half (8a) proves legality with generic tensor-SSA reasoning:** the same SSA operand, inputs that dominate, only pure operations crossed, and private zero seeds. However, the pass gets its contraction discovery from Gemmini's region code.
- **Its payoff depends entirely on the backend** having a shared-operand schedule. Without one it is just a reorder, which can lengthen live ranges. The source branch saw it regress at an early checkpoint; here it gained 0.69%.
- **What core could offer** is an analysis: find sibling contractions that share an SSA operand, and move them together when that is legal. Whether to cluster stays with the backend's cost model.

### What the percentages mean elsewhere

The ladder's percentages belong to this workload. Device work is about 0.6% of its runtime, so host savings make up almost the entire result. On a model where device time dominates, the same host savings are a smaller fraction of the total, even when they remove the same work. The core candidates above remove that work on any backend; how much it is worth has to be measured per workload.

## Optimizations

### 1. Pure-tensor CSE before device extraction

**What was modified.** New pass [`compiler/backend/source_cse.py`](compiler/backend/source_cse.py) (`optimize_module`, `optimize_source`), called from `_mixed()` in [`compiler/backend/program.py`](compiler/backend/program.py) before region discovery. It reuses Merlin's existing tensor-preparation CSE eligibility (`tensor_provenance_cse`) for views, copies, transposes and casts, and extends it to pure elementwise `linalg.generic`.

**Where it sits.** On the captured tensor-level MLIR, as the first transformation in the compiler: before the source router decides what becomes a device group, and before any call boundary exists.

**What makes it legal.**

- Tensor SSA values are immutable, so two operations that compute the same function of the *same SSA operands* produce equal values. One result can replace the other.
- *Same function* is checked structurally:
  - same operation name, operand SSA identity and result types
  - after stripping only `prov.*` provenance attributes, structurally equivalent indexing maps, iterator types, scalar body and every other attribute
- For `linalg.generic`, eligibility additionally requires:
  - one result and one output; static positive shapes; no tensor encoding
  - all-parallel iterators and an identity output map
  - a destination produced by `tensor.empty` whose block argument is never read, so ignoring that destination is sound
  - a body made only of `Pure` `arith`/`math` operations, `linalg.index` and `linalg.yield`
- Any `strictfp` attribute on the operation or its function refuses.
- Any non-`arith`/`math`/`tensor` operation, or any `linalg` op with an impure body, is a barrier that clears all candidates, so nothing is matched across calls or effects.
- Values in the return cone are never merged, which keeps distinct returned results distinct.
- Provenance is merged, not discarded.
- No value equality is inferred from equal shapes or from distinct SSA values that happen to hold equal data.

**What it transforms.** On three blocks it removes:

- 100 `linalg.generic`
- 106 `arith.constant`
- 92 `tensor.splat`
- 9 `collapse_shape` and 24 `expand_shape`

The visible consequences:

- **Quantization sites drop from 21 to 12.** Q, K and V of each block quantize the same normalized activation once instead of three times, and gate and up share one quantization.
- **RoPE angle tables are computed once instead of in 12 places.** They depend only on position SSA values, so the 768 `sinf` and 768 `cosf` calls drop to 64 each.
- **Allocation sites drop from 127 to 83,** and dynamic heap allocations from 81 to 61.

Measured effect: 1,957,734 → 1,624,250 cycles (-333,484, -17.03%).

**How it generalizes.**

- It is target-independent and model-independent. It applies wherever a frontend re-materializes identical preparation for several consumers: multi-projection attention, positional encodings, repeated broadcast/reshape chains, and preparation duplicated by decomposition.
- It must run *before* extraction. Once Q, K and V become separate device calls, their shared preparation sits in separate host subgraphs and the sharing is no longer visible.
- **Limits.** It works within one block and between barriers; it covers all-parallel generics only (no reductions); it matches only SSA identity (it can't prove that two loads of equal weights are equal); and the destination must be `tensor.empty`.
- **Extensions.** Reductions with identical iteration order could be admitted, as could dominance-based matching across blocks.

**Merlin core.** Candidate, default on: fold it into core `tensor_provenance_cse`. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 2. Generalize named operations before elementwise fusion

**What was modified.** [`compiler/backend/host_runtime.py`](compiler/backend/host_runtime.py) sets `MERLIN_GENERALIZE_BEFORE_FUSE=1` for the stock-CLI host lowering. When the flag is disabled it removes any inherited value: Merlin tests for a non-empty string, so `"0"` would still enable it. The existing switch in the bundled `merlin/llvmlower/pipeline.py` swaps two upstream passes.

| | Host pass order |
|---|---|
| mlsys | `canonicalize, cse, linalg-fuse-elementwise-ops, linalg-generalize-named-ops, one-shot-bufferize, …` |
| combined | `canonicalize, cse, linalg-generalize-named-ops, linalg-fuse-elementwise-ops, one-shot-bufferize, …` |

**Where it sits.** On host tensor IR, at the start of the upstream MLIR host pipeline and before bufferization.

**What makes it legal.**

- Both passes are standard upstream MLIR. `linalg-generalize-named-ops` rewrites a named op (`linalg.add`, `linalg.mul`, `linalg.fill`, …) into the `linalg.generic` with identical semantics.
- `linalg-fuse-elementwise-ops` fuses an all-parallel producer into a consumer by inlining the producer's scalar body at each use. The consumer may be elementwise or a reduction. Every value is still computed by the same scalar operations in the same order; at most a producer value is recomputed, which cannot change it. No reduction is reassociated.
- Contraction is disabled at native compilation (`-ffp-contract=off`), so no FMA is formed afterwards.
- Only the *visibility* of existing named ops to the fuser changes.

**What it transforms.** Replaying both orders on the same three-block host input, the generalize-first order leaves **59 loop nests instead of 80**, and **12 materialized `tensor.empty` intermediates instead of 23**. The quantize producer and consumer chains around each projection become single loops instead of separate passes over intermediate buffers. In the final build, the generalize-first order leaves 14 fewer heap buffers per run than the original order (81 vs 95 allocations). The ELF shrinks from 168,024 to 155,736 bytes.

**It also over-fuses attention, and on balance it costs cycles.** Upstream `linalg-fuse-elementwise-ops` fuses an elementwise producer into *any* consumer whose indexing map projects onto the producer's domain, including reductions with a larger iteration space. Once the RoPE and mask operations are generics, it sinks them into the FP32 attention contractions:

- The QKᵀ reduction body grows from 5 to 8 scalar operations, with three more multiplies and adds inside the per-key loop. That is consistent with the RoPE rotation `q·cos + rot(q)·sin` now being computed for every key instead of once per query element.
- The softmax normalization reduction absorbs a conversion and a multiply (3 → 5 operations).

Per-segment functional profiles show where it lands. The host segment between each block's QKV and O calls (RoPE, QKᵀ, softmax, AV) executes about 17,000 more instructions per block. Only the final residual segment saves (≈10,000).

Measured effects:

- **In ladder position:** 1,624,250 → 1,639,267 cycles (+15,017, +0.92%).
- **Leave-one-out from the final build:** everything else on, with `FUSION=0` restoring the original fuse-then-generalize order (upstream fusion still runs). This gives 984,250 cycles, -75,868 cycles (-7.16%) relative to the combined default. That arm's RNE, copy, contract, cluster, helper and CSE receipts are identical to the default's, so the difference comes from the pass order alone.

The source branch credited this step jointly with CSE. Measured separately, CSE carries the gain.

**How it generalizes.**

- The ordering is legal for any host pipeline that mixes named elementwise ops with generics. Whether it pays depends on the fusion *policy*, not the ordering.
- **Better policy.** Fuse only when producer and consumer enumerate the same domain exactly once, never into a consumer with reduction or broadcast dimensions the producer lacks. That keeps the buffer savings without recomputation. Merlin's own `host_pointwise_fusion.fuse_live_pointwise` implements this identity-domain rule, and an upstream `ControlFusionFn` could express it.
- **Limit.** Pipelines whose transform schedules match *named* ops, for example a vectorization schedule keyed on `linalg.matmul`, must not generalize first. Merlin's pipeline refuses to move generalization across a transform interpreter. Here every contraction has already been extracted to the device, so the host has no such schedule.

**Merlin core.** The switch is already a core flag; don't make it default. The core candidate is identity-domain fusion. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 3. Bounded scalar RNE quantization

**What was modified.** New pass [`compiler/backend/host_quant_rne.py`](compiler/backend/host_quant_rne.py) (`rewrite`). It is applied in `materialize_combined_llvm_dialect()` ([`host_runtime.py`](compiler/backend/host_runtime.py)) to the linked `combined.ll`, before contracts and helper policy. The input is saved as `before-scalar-quant-rne.ll` and a route receipt is written.

**Where it sits.** On linked whole-program LLVM IR (host, device stubs and shims): the last compiler-owned IR before Clang.

**What it transforms.** Each element's quantization chain becomes three instructions with a static rounding mode:

```text
before: r = call roundevenf(x); lo = select(fcmp olt r,-128), -128, r; hi = select(fcmp ogt lo,127), 127, lo; q = fptosi hi to i8
after:  w = asm "fmax.s ft0,x,-128.0; fmin.s ft0,ft0,127.0; fcvt.w.s w,ft0,rne"; q = trunc w to i8
```

**What makes it legal.**

- **Rounding commutes with the clamp.** Ties-to-even rounding is monotone and the bounds are integers, so clamping before or after rounding gives the same integer.
- **The rounding mode is static.** `fcvt.w.s` with a static `rne` mode is independent of the dynamic `frm` CSR.
- **The full chain is proved.** The matcher requires:
  - the complete ordered-compare clamp pair, with bounds *exactly* `[-2^(w-1), 2^(w-1)-1]` of the destination width (`i1`–`i24`)
  - a root that is a `roundevenf` call
  - no other use of any intermediate value
- **NaN behaves the same.** The original `fptosi` of NaN is poison, so any defined result refines it.
- **Refusals.** The pass refuses:
  - any non-RV64GC target
  - `strictfp` or constrained-FP anywhere
  - a `roundevenf` the source defines or calls itself
  - more `roundevenf` calls than the source had `math.roundeven` operations, which would mean the call isn't compiler-owned
- The pass bytes are those qualified on the source branch, where an execution check covered 2,901 values × 3 widths × 5 rounding modes (43,515 comparisons).

**What it transforms here.** 12 routes on three blocks remove every runtime `roundevenf` call. The ELF shrinks from 155,736 to 151,584 bytes.

Measured effect: 1,639,267 → 1,449,383 cycles (-189,884, -11.58%).

**How it generalizes.**

- It applies to every saturating round-half-even float-to-int quantizer, the standard W8A8/W4A8 activation path.
- **Direct extensions.** Unsigned destinations (`fcvt.wu.s`), f64 sources, and non-full-range integral bounds, which stay legal with the same commutation argument. Vector forms such as RVV `vfcvt` with a static `frm`, or AArch64 `fcvtns`, could follow.
- **Upstream.** mlsys27 Merlin's opt-in `post_round_clamp` recognizes the same chains (12/12 on this input). However, its guard requires host-only LLVM from before device linking, and it keeps the float clamps.

**Merlin core.** Core `late_quant_rne` already carries this rewrite behind an explicit `host_isa` policy. Widen its guard rather than keep a second copy; the gain is specific to the host ISA. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 4. Aligned host allocation

**What was modified.** With `MERLIN_STOCK_ALIGNED_ALLOC=1`, the bundled [`stock_cli.py`](compiler/compiler_library/merlin/llvmlower/stock_cli.py) rewrites the single `finalize-memref-to-llvm` in the selected pipeline to `finalize-memref-to-llvm{use-aligned-alloc=true}`. It refuses if the pipeline already sets that option or has a different number of such passes. `host_runtime.py` sets the variable from `aligned_host_allocations`.

**Where it sits.** At the conversion of host memrefs to LLVM, at the end of the upstream host pipeline.

**What makes it legal.**

- It is a standard upstream lowering option.
- The bare-metal runtime already implements `aligned_alloc(alignment, size)` with the required alignment, and `free` releases it (C11).
- The descriptor's allocated and aligned pointers become the same pointer. No size, layout, initialization or lifetime changes.

**What it transforms.** The default lowering calls `malloc(size + align)` and then aligns the pointer arithmetically:

```text
ptrtoint → urem → sub → add → inttoptr
```

The integer round trip hides the fact that the pointer is a fresh allocation. LLVM already infers `declare noalias ptr @malloc` and `declare noalias ptr @aligned_alloc(i64 allocalign, i64)` from the library names, but the `inttoptr` result of the manual alignment no longer carries that provenance. With `aligned_alloc`, the call result is the descriptor pointer itself, so alias analysis can separate fresh output buffers from inputs. After Clang `-O3` the module has 12% fewer static stores (3,956 → 3,472), and the Spike instruction proxy falls 5.7%.

Measured effect: 1,449,383 → 1,281,707 cycles (-167,676, -11.57%). That is larger than the instruction drop alone, consistent with the removed memory traffic. This is also the prerequisite for step 5.

**Interaction found by this benchmark.** Merlin's static arena binder (`arena_bind.py`) is active on this route and recognizes only `call ptr @malloc(i64 N)`:

| Arm | Allocations bound to the arena |
|---|---|
| mlsys | 44 sites (29,248 bytes) |
| after CSE | 20 sites (6,976 bytes) |
| with `aligned_alloc` | none: the binder reports 0 sites |

So those 20 allocations go back to the heap, and dynamic allocate/free pairs rise from 61 to 81. The local branch has the same interaction; its report's "zero bound arena bytes" describes the aligned build only. Teaching the binder the two-argument `aligned_alloc` form would keep both benefits (follow-up 2 below).

**How it generalizes.** Any MLIR memref-to-LLVM host whose runtime provides `aligned_alloc` gets allocation provenance that LLVM alias analysis can use. Arena planners and other `malloc`-keyed post-passes must be updated to accept it.

**Merlin core.** Default on, together with step 5, once core `arena_bind` accepts `aligned_alloc`. Until then it can lose on models with many arena-bound temporaries. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 5. Allocator and owned math call contracts

**What was modified.** New pass [`compiler/backend/host_contracts.py`](compiler/backend/host_contracts.py) (`rewrite`). It runs on the linked LLVM after RNE, and only touches declarations:

- `declare noalias ptr @malloc` and `@aligned_alloc`
- `nounwind willreturn` appended to compiler-owned math declarations that already carry `memory(none)`

When contracts are enabled, the RNE inline asm also carries `nounwind willreturn memory(none)`.

**Where it sits.** On linked LLVM IR, at function declarations, before Clang.

**What makes it legal.**

- A fresh allocator result does not alias any other live object; that is the C allocation-function guarantee LLVM's `noalias` return expresses.
- Each math function involved (`rsqrtf`, `expf`, `sinf`, `cosf`, `powf`) already has `memory(none)` from the compiler's own `math.*` lowering. A pure scalar libm call also terminates and does not unwind.
- A contract is added only when the symbol is compiler-owned: the routed source neither defines nor calls a function of that name. The signature must be the standard one.
- Any `strictfp` or fenv attribute in the source refuses the whole module.
- No value expression changes.

**Which fact does the work.** The facts that matter on this toolchain are `nounwind willreturn` on `rsqrtf`:

- LLVM recognizes `expf`, `sinf`, `cosf` and `powf` as library functions and already infers `nounwind willreturn` for them.
- `rsqrtf` is not a standard libm function, so it arrives with only `memory(none)`. A call that may not return cannot be speculated out of a loop.
- The allocator `noalias` facts duplicate what LLVM infers by name here. They matter only in a `-fno-builtin` compilation, where that inference is off.

**What it transforms.** With fresh-pointer provenance from step 4, LLVM's ordinary alias analysis proves that RMSNorm's output stores cannot overwrite its input. With `rsqrtf` now speculatable, LICM hoists each row's inverse square root out of the channel loop:

```text
before: for row: for channel: y = x * rsqrt(var(row) + eps)
after:  for row: inv = rsqrt(var(row) + eps); for channel: y = x * inv
```

Dynamic `rsqrtf` calls fall from 1,536 to 48: 3 blocks × 2 norms × 8 tokens. The formula and the libm function are unchanged.

Measured effect: 1,281,707 → 1,137,173 cycles (-144,534, -11.28%).

**How it generalizes.**

- Any per-row invariant inside a fused loop benefits once provenance and purity are visible: normalization scales, softmax maxima and denominators that are computed once per row, and dequantization scales.
- These are producer facts for ordinary LLVM passes, not a new analysis.
- **Limit.** Without allocation provenance (step 4) the facts are inert, which the source branch measured directly.

**Merlin core.** Paired with step 4. Emit the `rsqrtf` facts where core declares compiler-owned math functions, and drop the regex rewrite. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 6. Static strided-copy lowering

**What was modified.** New pass [`compiler/backend/host_copies.py`](compiler/backend/host_copies.py) (`rewrite`). [`stock_cli.py`](compiler/compiler_library/merlin/llvmlower/stock_cli.py) splits the host pipeline at `func.func(convert-linalg-to-loops)`, prints the bufferized module, rewrites it, and resumes. The receipt is `static-host-copies.json`.

**Where it sits.** On bufferized host memref IR, after ownership-based deallocation and before loop conversion.

**What makes it legal.** A `memref.copy` becomes an identity `linalg.generic` (load, yield, store) only when all of these hold:

- source and destination have equal static positive shapes (rank 1–8)
- the element type is the same supported representation (f16, bf16, f32, f64, i8, i16, i32 or i64)
- the memory space is the default one, and at least one side has a non-identity strided layout; fully contiguous copies keep the stock `memcpy` path
- layouts are identity or strided
- the copy carries no attributes other than `prov.*`
- following `subview`, `cast`, `collapse_shape`, `expand_shape`, `reinterpret_cast` and `view` back to their roots, the two roots are *distinct* `alloc`/`alloca`/`get_global` operations, and at least one is a fresh `alloc`/`alloca`

Distinct roots mean disjoint storage, so element order cannot matter and the loop writes exactly the values the copy writes. Unknown or borrowed roots keep the original copy.

**What it transforms.**

- 36 strided copies on three blocks become typed loops with constant shapes and strides, which LLVM unrolls and simplifies. 18 contiguous copies are left as `memcpy`.
- Every runtime call to `memrefCopy`, MLIR's rank-generic descriptor walker, disappears: 36 → 0.
- The ELF grows from 159,720 to 171,552 bytes from unrolled copy loops.

Measured effect: 1,137,173 → 1,078,242 cycles (-58,931, -5.18%).

**How it generalizes.**

- It applies to any MLIR host where bufferization of `insert_slice`, `extract_slice`, transposes or concatenations leaves strided copies.
- **Extensions.** Borrowed caller buffers could be admitted through Merlin's typed borrowed-effect contracts, and dynamic shapes through runtime extents.
- Merlin already has `expand_memref_copy`, but only on the Python-runner route. This is the stock-CLI port, with a disjointness proof added.

**Merlin core.** Candidate, default on: merge into core `copy_expand` with this narrower strided-only rule. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 7. Native helper inlining on the consumed LLVM

**What was modified.** New pass [`compiler/backend/native_helpers.py`](compiler/backend/native_helpers.py). `materialize_combined_llvm_dialect()` applies `native_helper_policy` to the `combined.ll` that Clang actually compiles.

The frozen materializer requested inlining only in `inline.ll`, the input to a standalone `opt` stage that is unavailable on this machine, so that request was never applied. This branch keeps that legacy annotation for policy `none` (commit `0653ac0`), so installations that have `opt` keep the mlsys behaviour.

**Where it sits.** On linked LLVM IR. Only function linkage and attributes change.

**What makes it legal.**

- The materializer emits a single-entry executable whose only public symbol is `kernel_entry`.
- Every other *defined* helper is internalized and marked `alwaysinline`: the host `forward`, C-interface wrappers, device-group functions and shims.
- External runtime declarations are untouched.
- Exactly one entry definition is required.
- The pass refuses:
  - unusual linkage (`weak`, `linkonce`, `available_externally`, …)
  - explicit visibility
  - `noinline`, `optnone`, `naked` and `returns_twice`

**What it transforms.**

- In the 7-group build, 69 helpers are internalized and always-inline; in the clustered build, 43.
- Descriptor forwarding and wrapper constants become visible to constant propagation. The device-side retired-instruction proxy halves (9,722 → 4,148).
- The ELF shrinks from 171,552 to 168,704 bytes.

Measured effect: 1,078,242 → 1,067,468 cycles (-10,774, -1.00%).

**Side effect.** The C entry wrapper is freestanding (`no-builtins`). Once everything is inlined into it, eight constant RoPE `powf` calls stay as runtime calls (0 → 8). The `inline_adapters` policy avoids this, but lost on the three-block chain in the source branch's sweep: 1,062,721 vs 1,060,118 cycles.

**How it generalizes.** Any whole-program build with one entry can apply it. The general lesson is to apply link-time policy to the LLVM that is actually consumed, and to treat a missing tool as a skipped stage, not as success.

**Merlin core.** The lesson moves to core; the inlining policy stays explicit. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### 8. Shared-product grouping

This step has two parts: source clustering, and the device schedule for each cluster.

**What was modified.**

- New pass [`compiler/backend/source_clusters.py`](compiler/backend/source_clusters.py) (`cluster_products`), called after source CSE in `_mixed()`.
- [`compiler/backend/shared_products.py`](compiler/backend/shared_products.py) now selects:
  - uniform shared readout epochs and a hoisted raw readout configuration (`shared_readout_configs`)
  - wide per-member RHS transfers
  - the existing bounded literal-epoch specializer
- [`compiler/backend/shared_rhs_transfers.py`](compiler/backend/shared_rhs_transfers.py) gives each member its own RHS pitch.

**Where it sits.**

- **Clustering:** on tensor SSA, after CSE and before region discovery.
- **Scheduling:** on the device side, in the existing `SHARED_PRODUCTS=single_panel` shared-LHS route, from checked schedule IR to Gemmini instruction emission.

**What makes it legal.**

- **Clustering** groups consecutive contractions in one block that share the *same SSA* LHS (or RHS). To move later members up beside the first:
  - every real input must already dominate the first member
  - every operation crossed must be pure: `arith`/`math`, `tensor` ops without memory effects, or `linalg` ops with tensor results only, with no memrefs or calls
  - zero initializers must be bounded closed constant constructors (at most 32 `constant`/`empty`/`splat`/`fill` ops); each member gets its own private clone
  - `strictfp` refuses
  - Moving pure operations past one another cannot change any value.
  - The existing region-closure checks still run afterwards.
- **Scheduling** relies on the existing shared scheduler's proofs, which are SMT-checked through `z3`:
  - every load epoch writes pairwise-disjoint scratchpad rows and drains before its readers
  - execute epochs keep each original preload/compute pair, operand and issue order
  - readout happens only after completion
- **Wide RHS transfers** are expanded back into primitive tile bands and checked *equal* to the original counted command stream, including every drain, so the same bytes move under the same completion epochs.
- **The hoisted readout configuration** is used only when every raw-int32 store carries identical `CONFIG_ST` words. That mirrors the public `gemmini.h` pattern of configuring once per matmul.

**What it transforms.**

- Six clusters form: `{Q,K,V}` and `{gate,up}` in each of the three blocks. Physical device calls drop from 21 to 12, and each cluster loads its shared activation once.
- The device proxy falls a further 4,148 → 3,226.
- It equals the combined default byte for byte.

Measured effect: 1,067,468 → 1,060,118 cycles (-7,350, -0.69%).

**How it generalizes.**

- Any graph where several products consume one activation is a candidate: QKV, gate/up, multi-query or grouped-query heads, and mixture-of-experts experts with a shared input.
- **Limit.** `single_panel` requires each member's whole output to fit in at most 4 M-tiles × 4 N-tiles of the 16×16 array. Wider outputs fall back to independent products, though they remain correct.
- The savings are bounded by the activation share of traffic. That share is large here and small for decode-time 1024-wide projections, where the weights dominate.

**Merlin core.** The schedules (8b) stay in the OOT. The clustering legality check (8a) could move, but whether to cluster stays with the backend. See [Which optimizations belong in Merlin core](#which-optimizations-belong-in-merlin-core).

### Porting changes that are not optimizations

- [`compiler/backend/host_runtime.py`](compiler/backend/host_runtime.py) (`0653ac0`) restores the legacy `alwaysinline` annotation on `inline.ll` for helper policy `none`. It is inert on this route, where standalone `opt` is absent, as the all-off gate shows.
- [`compiler/benchmarks/full_models/prepare_profile.py`](compiler/benchmarks/full_models/prepare_profile.py) accepts every profile in `profiles.json`, and `transformer-v1` is registered with its verified 1,303-file inventory.
- The harness's per-step timeout rose from 240 s to 900 s. No product changes.

## Follow-ups, ranked by evidence

1. **Replace unrestricted elementwise fusion with identity-domain fusion.** This keeps the 14 removed buffers and the quantize-chain fusion, and stops RoPE and mask work from being recomputed inside the FP32 attention reductions. Simply restoring the original order already recovers -75,868 cycles (-7.16%). A domain-preserving policy that also keeps the buffer savings could do better than that.
2. **Teach the static arena binder `aligned_alloc`.** This recovers 20 arena-bound allocations (6,976 bytes) that step 4 sends back to the heap, without giving up the provenance step 5 needs. The source branch's profile put an allocate/free pair at roughly 200 cycles, so this is worth about 4,000 cycles (~0.4%) here, and more on models with more temporaries.
3. **Reduce the remaining host math.** All 1,920 `expf` calls remain and dominate. Any change to them is a numerical-contract decision, such as an exact table method or a qualified approximation, not a compiler-only change.
4. **Fold the eight runtime `powf` calls.** A contract that lets the inlined freestanding entry constant-fold libm calls of constants would remove the `inline_all` side effect without switching to `inline_adapters`.
5. **Re-measure at realistic widths.** At those widths the mlsys device knobs and the `single_panel` limit both start to matter. Device time is about 0.6% here, so this workload cannot rank device optimizations.
6. **Re-check on FireSim.** All results here use Verilator with magic memory. Allocation and copy traffic will cost more against DDR.

## Reproduce

```sh
B=/scratch/grammy/blast/gemmini-mlir-combined     # checkout of this branch
OUT=/scratch/grammy/combined-chain-bench-NEW      # fresh, outside the repository
cd $B
/scratch/grammy/blast/model2MLIR/.venv/bin/python walkthrough/combined_chain/bench.py build \
  --arms walkthrough/combined_chain/arms.json --output-root $OUT --only M_mlsys C_combined
/scratch/grammy/blast/model2MLIR/.venv/bin/python walkthrough/combined_chain/bench.py compare --output-root $OUT
taskset -c 64 /scratch/grammy/blast/model2MLIR/.venv/bin/python $OUT/variants/C_combined/run_verilator.py \
  --seconds 3000 --max-cycles 6000000
```

`arms.json` also defines the gates and every ladder step. Each arm's identity, image digest, call profile and RTL receipt are joined in [`walkthrough/combined_chain/results.json`](walkthrough/combined_chain/results.json). The compact compiler receipts per arm are in [`walkthrough/combined_chain/receipts/`](walkthrough/combined_chain/receipts/).

The experiment ran with at most four single-core RTL jobs at a time, on a shared host.
