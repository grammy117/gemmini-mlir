# Gemmini out-of-tree compiler

This xDSL compiler accepts complete static Merlin interface functions and produces
one bare-pointer forward entry, with argument pointers followed by result
pointers. The conversion chain is input -> tile -> isa -> llvm.

The importer follows dispatch-region SSA operands, including i32 column bias,
and preserves surrounding host operations and function result order. Pinned
virtual tiles retain the generated executable gemmini_tile.matmul operation.
General products use a registered gemmini_tile.product schedule operation.

The tile verification pass checks the 16-lane design and operand types. The ISA
conversion expands each product into explicit weight-stationary schedules using
two scratchpad tile windows and one accumulator tile. Boundary dimensions use
instruction row/column counts. Bias loads use a separate load context with zero
host row stride. Later reduction tiles accumulate; full i32 readout bypasses
narrowing. No hardware loop commands are emitted.

Host tensor layouts, slices, concatenation, reductions, scalar arithmetic and
quantization lower through EmitC fragments. The ISA stage contains individual
verified gemmini_isa.issue operations with encoding fields and symbolic host
register expressions. The final conversion compiles these fragments with Clang
and imports the complete LLVM dialect. Object emission uses this final LLVM
stage to generate forward.o, including all host operations and RoCC commands.
Stores are fenced before host consumers and before return.

Supported programs include plain/bias/connected products, convolution im2col,
float epilogues, quantization, identity/projection residuals, max/average pooling,
fully connected layers, and complete bottlenecks. Connected products and multiple
live results use one compilation and entry point. Static intermediate arrays
reside in BSS, avoiding bare-metal heap or external math-library dependencies.
Square root, reciprocal square root, and error-function epilogues use local
runtime code and Rocket floating-point instructions.

Compile with: python tools/compile.py INPUT --out DIR [--context CONTEXT]
The output contains stage IR, compile.json and forward.o with abi merlin.c.
The --through tile option stops after the checked tile stage. LLVM tools resolve
from LLVM_BIN, the installed llvm-build suite, then PATH; Clang and
mlir-translate must be compatible versions.

Shared placement is selected in global-opt/plan.json. Quantization admission
uses the generated numerical contracts; explicit interface host arithmetic
implements the epilogues. This initial functional backend adds no tuning knobs.
Generated tile interpreter and machine encoding fixtures remain under tests/.
