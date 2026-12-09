#include "mlir/Parser/Parser.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/Bytecode/BytecodeOpInterface.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/DialectImplementation.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"
#include "MachineDialect.h.inc"
#define GET_OP_CLASSES
#include "MachineOps.h.inc"
#include "MachineDialect.cpp.inc"
#define GET_OP_CLASSES
#include "MachineOps.cpp.inc"
using namespace gemmini_isa;
void Machine::initialize() {
addOperations<
#define GET_OP_LIST
#include "MachineOps.cpp.inc"
>(); }
mlir::LogicalResult Inst_config_execute::verify() { return verifyFields(); }
mlir::LogicalResult Inst_config_load::verify() { return verifyFields(); }
mlir::LogicalResult Inst_config_store::verify() { return verifyFields(); }
mlir::LogicalResult Inst_config_normalization::verify() { return verifyFields(); }
mlir::LogicalResult Inst_mvin2::verify() { return verifyFields(); }
mlir::LogicalResult Inst_mvin::verify() { return verifyFields(); }
mlir::LogicalResult Inst_mvin3::verify() { return verifyFields(); }
mlir::LogicalResult Inst_mvout::verify() { return verifyFields(); }
mlir::LogicalResult Inst_store_spad::verify() { return verifyFields(); }
mlir::LogicalResult Inst_compute_preloaded::verify() { return verifyFields(); }
mlir::LogicalResult Inst_compute_accumulate::verify() { return verifyFields(); }
mlir::LogicalResult Inst_preload::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_bounds::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_addrs_ab::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_addrs_dc::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_strides_ab::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_strides_dc::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_spad_ab::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_ws_config_spad_c::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_1::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_2::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_3::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_4::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_5::verify() { return verifyFields(); }
mlir::LogicalResult Inst_loop_conv_ws_config_6::verify() { return verifyFields(); }
mlir::LogicalResult Inst_flush::verify() { return verifyFields(); }
mlir::LogicalResult Inst_clkgate_en::verify() { return verifyFields(); }
mlir::LogicalResult Inst_counter_op::verify() { return verifyFields(); }
int main(int argc, char **argv) { mlir::DialectRegistry r; r.insert<Machine>();
if (argc == 3 && (llvm::StringRef(argv[1]) == "--encode" || llvm::StringRef(argv[1]) == "--encode-words")) { mlir::MLIRContext ctx(r);
auto module = mlir::parseSourceFile<mlir::ModuleOp>(argv[2], &ctx); if (!module) return 1;
module->walk([&](mlir::Operation *op) { llvm::SmallVector<uint64_t> words;
if (auto inst = llvm::dyn_cast<Inst_config_execute>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_config_load>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_config_store>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_config_normalization>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_mvin2>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_mvin>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_mvin3>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_mvout>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_store_spad>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_compute_preloaded>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_compute_accumulate>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_preload>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_bounds>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_addrs_ab>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_addrs_dc>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_strides_ab>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_strides_dc>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_spad_ab>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_ws_config_spad_c>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_1>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_2>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_3>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_4>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_5>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_loop_conv_ws_config_6>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_flush>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_clkgate_en>(op)) words = inst.encodeWords();
if (auto inst = llvm::dyn_cast<Inst_counter_op>(op)) words = inst.encodeWords();
if (!words.empty()) { llvm::outs() << op->getName(); for (auto word : words) llvm::outs() << " " << word;
llvm::outs() << "\n"; } }); return 0; }
return mlir::asMainReturnCode(mlir::MlirOptMain(argc, argv, "machine verifier", r)); }
