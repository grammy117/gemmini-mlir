include "mlir/IR/OpBase.td"
include "mlir/Interfaces/SideEffectInterfaces.td"
def Tile : Dialect { let name = "gemmini_tile"; let cppNamespace = "::gemmini_tile"; }
def Tile_matmul_T0 : RankedTensorOf<[I8], [CPred<"!::llvm::cast<::mlir::RankedTensorType>($_self).getEncoding() && ::llvm::cast<::mlir::RankedTensorType>($_self).getShape() == ::llvm::ArrayRef<int64_t>({16, 16})">]>;
def Tile_matmul_T1 : RankedTensorOf<[I8], [CPred<"!::llvm::cast<::mlir::RankedTensorType>($_self).getEncoding() && ::llvm::cast<::mlir::RankedTensorType>($_self).getShape() == ::llvm::ArrayRef<int64_t>({16, 16})">]>;
def Tile_matmul_T2 : RankedTensorOf<[I32], [CPred<"!::llvm::cast<::mlir::RankedTensorType>($_self).getEncoding() && ::llvm::cast<::mlir::RankedTensorType>($_self).getShape() == ::llvm::ArrayRef<int64_t>({16, 16})">]>;
def Tile_matmul : Op<Tile, "matmul", [Pure]> {
  let arguments = (ins Tile_matmul_T0:$lhs, Tile_matmul_T1:$rhs);
  let results = (outs Tile_matmul_T2:$value);
}
