include "mlir/IR/OpBase.td"
include "mlir/IR/CommonAttrConstraints.td"
def Machine : Dialect { let name = "gemmini_isa"; let cppNamespace = "::gemmini_isa"; }
def Op_Inst_config_execute : Op<Machine, "config_execute"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_config_type, UI64Attr:$rs1_dataflow, UI64Attr:$rs1_activation, UI64Attr:$rs1_strides_only, UI64Attr:$rs1_transpose_a, UI64Attr:$rs1_transpose_b, UI64Attr:$rs1_a_stride, UI64Attr:$rs1_accumulator_scale_bits, UI64Attr:$rs2_input_shift, UI64Attr:$rs2_relu6_shift, UI64Attr:$rs2_c_stride);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_config_type = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue();
if (rs1_config_type < 0ULL || rs1_config_type > 0ULL || rs1_config_type % 1ULL) return emitOpError("invalid rs1_config_type");
auto rs1_dataflow = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_dataflow").getValue().getZExtValue();
if (rs1_dataflow < 0ULL || rs1_dataflow > 1ULL || rs1_dataflow % 1ULL) return emitOpError("invalid rs1_dataflow");
auto rs1_activation = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue();
if (rs1_activation < 0ULL || rs1_activation > 3ULL || rs1_activation % 1ULL) return emitOpError("invalid rs1_activation");
auto rs1_strides_only = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_strides_only").getValue().getZExtValue();
if (rs1_strides_only < 0ULL || rs1_strides_only > 1ULL || rs1_strides_only % 1ULL) return emitOpError("invalid rs1_strides_only");
auto rs1_transpose_a = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_a").getValue().getZExtValue();
if (rs1_transpose_a < 0ULL || rs1_transpose_a > 1ULL || rs1_transpose_a % 1ULL) return emitOpError("invalid rs1_transpose_a");
auto rs1_transpose_b = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_b").getValue().getZExtValue();
if (rs1_transpose_b < 0ULL || rs1_transpose_b > 1ULL || rs1_transpose_b % 1ULL) return emitOpError("invalid rs1_transpose_b");
auto rs1_a_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_stride").getValue().getZExtValue();
if (rs1_a_stride < 0ULL || rs1_a_stride > 65535ULL || rs1_a_stride % 1ULL) return emitOpError("invalid rs1_a_stride");
auto rs1_accumulator_scale_bits = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_accumulator_scale_bits").getValue().getZExtValue();
if (rs1_accumulator_scale_bits < 0ULL || rs1_accumulator_scale_bits > 4294967295ULL || rs1_accumulator_scale_bits % 1ULL) return emitOpError("invalid rs1_accumulator_scale_bits");
auto rs2_input_shift = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_shift").getValue().getZExtValue();
if (rs2_input_shift < 0ULL || rs2_input_shift > 4294967295ULL || rs2_input_shift % 1ULL) return emitOpError("invalid rs2_input_shift");
auto rs2_relu6_shift = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_relu6_shift").getValue().getZExtValue();
if (rs2_relu6_shift < 0ULL || rs2_relu6_shift > 65535ULL || rs2_relu6_shift % 1ULL) return emitOpError("invalid rs2_relu6_shift");
auto rs2_c_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_stride").getValue().getZExtValue();
if (rs2_c_stride < 0ULL || rs2_c_stride > 65535ULL || rs2_c_stride % 1ULL) return emitOpError("invalid rs2_c_stride");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {123ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_dataflow").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue() << 3) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_strides_only").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_a").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_b").getValue().getZExtValue() << 9) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_stride").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_accumulator_scale_bits").getValue().getZExtValue() << 32), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_shift").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_relu6_shift").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_stride").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_config_load : Op<Machine, "config_load"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_config_type, UI64Attr:$rs1_shrink, UI64Attr:$rs1_state, UI64Attr:$rs1_pixel_repeats, UI64Attr:$rs1_block_stride, UI64Attr:$rs1_scale_bits, UI64Attr:$rs2_host_stride_bytes);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_config_type = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue();
if (rs1_config_type < 1ULL || rs1_config_type > 1ULL || rs1_config_type % 1ULL) return emitOpError("invalid rs1_config_type");
auto rs1_shrink = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_shrink").getValue().getZExtValue();
if (rs1_shrink < 0ULL || rs1_shrink > 1ULL || rs1_shrink % 1ULL) return emitOpError("invalid rs1_shrink");
auto rs1_state = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_state").getValue().getZExtValue();
if (rs1_state < 0ULL || rs1_state > 2ULL || rs1_state % 1ULL) return emitOpError("invalid rs1_state");
auto rs1_pixel_repeats = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pixel_repeats").getValue().getZExtValue();
if (rs1_pixel_repeats < 0ULL || rs1_pixel_repeats > 31ULL || rs1_pixel_repeats % 1ULL) return emitOpError("invalid rs1_pixel_repeats");
auto rs1_block_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_block_stride").getValue().getZExtValue();
if (rs1_block_stride < 0ULL || rs1_block_stride > 16383ULL || rs1_block_stride % 1ULL) return emitOpError("invalid rs1_block_stride");
auto rs1_scale_bits = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_scale_bits").getValue().getZExtValue();
if (rs1_scale_bits < 0ULL || rs1_scale_bits > 4294967295ULL || rs1_scale_bits % 1ULL) return emitOpError("invalid rs1_scale_bits");
auto rs2_host_stride_bytes = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_host_stride_bytes").getValue().getZExtValue();
if (rs2_host_stride_bytes < 0ULL || rs2_host_stride_bytes > 18446744073709551615ULL || rs2_host_stride_bytes % 1ULL) return emitOpError("invalid rs2_host_stride_bytes");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {123ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_shrink").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_state").getValue().getZExtValue() << 3) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pixel_repeats").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_block_stride").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_scale_bits").getValue().getZExtValue() << 32), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_host_stride_bytes").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_config_store : Op<Machine, "config_store"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_config_type, UI64Attr:$rs1_activation, UI64Attr:$rs1_pool_stride, UI64Attr:$rs1_pool_size, UI64Attr:$rs1_upper_padding, UI64Attr:$rs1_left_padding, UI64Attr:$rs1_pool_out_dim, UI64Attr:$rs1_pool_out_rows, UI64Attr:$rs1_pool_out_columns, UI64Attr:$rs1_out_rows, UI64Attr:$rs1_out_columns, UI64Attr:$rs2_host_stride_bytes, UI64Attr:$rs2_accumulator_scale_bits);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_config_type = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue();
if (rs1_config_type < 2ULL || rs1_config_type > 2ULL || rs1_config_type % 1ULL) return emitOpError("invalid rs1_config_type");
auto rs1_activation = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue();
if (rs1_activation < 0ULL || rs1_activation > 3ULL || rs1_activation % 1ULL) return emitOpError("invalid rs1_activation");
auto rs1_pool_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_stride").getValue().getZExtValue();
if (rs1_pool_stride < 0ULL || rs1_pool_stride > 3ULL || rs1_pool_stride % 1ULL) return emitOpError("invalid rs1_pool_stride");
auto rs1_pool_size = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_size").getValue().getZExtValue();
if (rs1_pool_size < 0ULL || rs1_pool_size > 3ULL || rs1_pool_size % 1ULL) return emitOpError("invalid rs1_pool_size");
auto rs1_upper_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_upper_padding").getValue().getZExtValue();
if (rs1_upper_padding < 0ULL || rs1_upper_padding > 3ULL || rs1_upper_padding % 1ULL) return emitOpError("invalid rs1_upper_padding");
auto rs1_left_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_left_padding").getValue().getZExtValue();
if (rs1_left_padding < 0ULL || rs1_left_padding > 3ULL || rs1_left_padding % 1ULL) return emitOpError("invalid rs1_left_padding");
auto rs1_pool_out_dim = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_dim").getValue().getZExtValue();
if (rs1_pool_out_dim < 0ULL || rs1_pool_out_dim > 255ULL || rs1_pool_out_dim % 1ULL) return emitOpError("invalid rs1_pool_out_dim");
auto rs1_pool_out_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_rows").getValue().getZExtValue();
if (rs1_pool_out_rows < 0ULL || rs1_pool_out_rows > 255ULL || rs1_pool_out_rows % 1ULL) return emitOpError("invalid rs1_pool_out_rows");
auto rs1_pool_out_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_columns").getValue().getZExtValue();
if (rs1_pool_out_columns < 0ULL || rs1_pool_out_columns > 255ULL || rs1_pool_out_columns % 1ULL) return emitOpError("invalid rs1_pool_out_columns");
auto rs1_out_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_out_rows").getValue().getZExtValue();
if (rs1_out_rows < 0ULL || rs1_out_rows > 255ULL || rs1_out_rows % 1ULL) return emitOpError("invalid rs1_out_rows");
auto rs1_out_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_out_columns").getValue().getZExtValue();
if (rs1_out_columns < 0ULL || rs1_out_columns > 255ULL || rs1_out_columns % 1ULL) return emitOpError("invalid rs1_out_columns");
auto rs2_host_stride_bytes = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_host_stride_bytes").getValue().getZExtValue();
if (rs2_host_stride_bytes < 0ULL || rs2_host_stride_bytes > 4294967295ULL || rs2_host_stride_bytes % 1ULL) return emitOpError("invalid rs2_host_stride_bytes");
auto rs2_accumulator_scale_bits = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_accumulator_scale_bits").getValue().getZExtValue();
if (rs2_accumulator_scale_bits < 0ULL || rs2_accumulator_scale_bits > 4294967295ULL || rs2_accumulator_scale_bits % 1ULL) return emitOpError("invalid rs2_accumulator_scale_bits");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {123ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_stride").getValue().getZExtValue() << 4) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_size").getValue().getZExtValue() << 6) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_upper_padding").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_left_padding").getValue().getZExtValue() << 10) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_dim").getValue().getZExtValue() << 24) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_rows").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_out_columns").getValue().getZExtValue() << 40) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_out_rows").getValue().getZExtValue() << 48) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_out_columns").getValue().getZExtValue() << 56), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_host_stride_bytes").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_accumulator_scale_bits").getValue().getZExtValue() << 32)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_config_normalization : Op<Machine, "config_normalization"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_config_type, UI64Attr:$rs1_statistics_id, UI64Attr:$rs1_activation_msb, UI64Attr:$rs1_statistics_id_only, UI64Attr:$rs1_constant_type, UI64Attr:$rs1_constant, UI64Attr:$rs2_qb, UI64Attr:$rs2_qc);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_config_type = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue();
if (rs1_config_type < 3ULL || rs1_config_type > 3ULL || rs1_config_type % 1ULL) return emitOpError("invalid rs1_config_type");
auto rs1_statistics_id = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_statistics_id").getValue().getZExtValue();
if (rs1_statistics_id < 0ULL || rs1_statistics_id > 255ULL || rs1_statistics_id % 1ULL) return emitOpError("invalid rs1_statistics_id");
auto rs1_activation_msb = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation_msb").getValue().getZExtValue();
if (rs1_activation_msb < 0ULL || rs1_activation_msb > 1ULL || rs1_activation_msb % 1ULL) return emitOpError("invalid rs1_activation_msb");
auto rs1_statistics_id_only = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_statistics_id_only").getValue().getZExtValue();
if (rs1_statistics_id_only < 0ULL || rs1_statistics_id_only > 1ULL || rs1_statistics_id_only % 1ULL) return emitOpError("invalid rs1_statistics_id_only");
auto rs1_constant_type = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_constant_type").getValue().getZExtValue();
if (rs1_constant_type < 0ULL || rs1_constant_type > 1ULL || rs1_constant_type % 1ULL) return emitOpError("invalid rs1_constant_type");
auto rs1_constant = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_constant").getValue().getZExtValue();
if (rs1_constant < 0ULL || rs1_constant > 4294967295ULL || rs1_constant % 1ULL) return emitOpError("invalid rs1_constant");
auto rs2_qb = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_qb").getValue().getZExtValue();
if (rs2_qb < 0ULL || rs2_qb > 4294967295ULL || rs2_qb % 1ULL) return emitOpError("invalid rs2_qb");
auto rs2_qc = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_qc").getValue().getZExtValue();
if (rs2_qc < 0ULL || rs2_qc > 4294967295ULL || rs2_qc % 1ULL) return emitOpError("invalid rs2_qc");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {123ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_config_type").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_statistics_id").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation_msb").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_statistics_id_only").getValue().getZExtValue() << 17) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_constant_type").getValue().getZExtValue() << 18) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_constant").getValue().getZExtValue() << 32), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_qb").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_qc").getValue().getZExtValue() << 32)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_mvin2 : Op<Machine, "mvin2"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_host_address, UI64Attr:$rs2_destination_row, UI64Attr:$rs2_destination_garbage, UI64Attr:$rs2_destination_norm_command, UI64Attr:$rs2_destination_read_full, UI64Attr:$rs2_destination_accumulate, UI64Attr:$rs2_destination_is_accumulator, UI64Attr:$rs2_destination_columns, UI64Attr:$rs2_destination_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_host_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue();
if (rs1_host_address < 0ULL || rs1_host_address > 18446744073709551615ULL || rs1_host_address % 1ULL) return emitOpError("invalid rs1_host_address");
auto rs2_destination_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue();
if (rs2_destination_row < 0ULL || rs2_destination_row > 16383ULL || rs2_destination_row % 1ULL) return emitOpError("invalid rs2_destination_row");
auto rs2_destination_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue();
if (rs2_destination_garbage < 0ULL || rs2_destination_garbage > 1ULL || rs2_destination_garbage % 1ULL) return emitOpError("invalid rs2_destination_garbage");
auto rs2_destination_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue();
if (rs2_destination_norm_command < 0ULL || rs2_destination_norm_command > 7ULL || rs2_destination_norm_command % 1ULL) return emitOpError("invalid rs2_destination_norm_command");
auto rs2_destination_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue();
if (rs2_destination_read_full < 0ULL || rs2_destination_read_full > 1ULL || rs2_destination_read_full % 1ULL) return emitOpError("invalid rs2_destination_read_full");
auto rs2_destination_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue();
if (rs2_destination_accumulate < 0ULL || rs2_destination_accumulate > 1ULL || rs2_destination_accumulate % 1ULL) return emitOpError("invalid rs2_destination_accumulate");
auto rs2_destination_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue();
if (rs2_destination_is_accumulator < 0ULL || rs2_destination_is_accumulator > 1ULL || rs2_destination_is_accumulator % 1ULL) return emitOpError("invalid rs2_destination_is_accumulator");
auto rs2_destination_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue();
if (rs2_destination_columns < 0ULL || rs2_destination_columns > 127ULL || rs2_destination_columns % 1ULL) return emitOpError("invalid rs2_destination_columns");
auto rs2_destination_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue();
if (rs2_destination_rows < 0ULL || rs2_destination_rows > 31ULL || rs2_destination_rows % 1ULL) return emitOpError("invalid rs2_destination_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {33554555ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_mvin : Op<Machine, "mvin"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_host_address, UI64Attr:$rs2_destination_row, UI64Attr:$rs2_destination_garbage, UI64Attr:$rs2_destination_norm_command, UI64Attr:$rs2_destination_read_full, UI64Attr:$rs2_destination_accumulate, UI64Attr:$rs2_destination_is_accumulator, UI64Attr:$rs2_destination_columns, UI64Attr:$rs2_destination_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_host_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue();
if (rs1_host_address < 0ULL || rs1_host_address > 18446744073709551615ULL || rs1_host_address % 1ULL) return emitOpError("invalid rs1_host_address");
auto rs2_destination_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue();
if (rs2_destination_row < 0ULL || rs2_destination_row > 16383ULL || rs2_destination_row % 1ULL) return emitOpError("invalid rs2_destination_row");
auto rs2_destination_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue();
if (rs2_destination_garbage < 0ULL || rs2_destination_garbage > 1ULL || rs2_destination_garbage % 1ULL) return emitOpError("invalid rs2_destination_garbage");
auto rs2_destination_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue();
if (rs2_destination_norm_command < 0ULL || rs2_destination_norm_command > 7ULL || rs2_destination_norm_command % 1ULL) return emitOpError("invalid rs2_destination_norm_command");
auto rs2_destination_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue();
if (rs2_destination_read_full < 0ULL || rs2_destination_read_full > 1ULL || rs2_destination_read_full % 1ULL) return emitOpError("invalid rs2_destination_read_full");
auto rs2_destination_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue();
if (rs2_destination_accumulate < 0ULL || rs2_destination_accumulate > 1ULL || rs2_destination_accumulate % 1ULL) return emitOpError("invalid rs2_destination_accumulate");
auto rs2_destination_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue();
if (rs2_destination_is_accumulator < 0ULL || rs2_destination_is_accumulator > 1ULL || rs2_destination_is_accumulator % 1ULL) return emitOpError("invalid rs2_destination_is_accumulator");
auto rs2_destination_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue();
if (rs2_destination_columns < 0ULL || rs2_destination_columns > 127ULL || rs2_destination_columns % 1ULL) return emitOpError("invalid rs2_destination_columns");
auto rs2_destination_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue();
if (rs2_destination_rows < 0ULL || rs2_destination_rows > 31ULL || rs2_destination_rows % 1ULL) return emitOpError("invalid rs2_destination_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {67108987ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_mvin3 : Op<Machine, "mvin3"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_host_address, UI64Attr:$rs2_destination_row, UI64Attr:$rs2_destination_garbage, UI64Attr:$rs2_destination_norm_command, UI64Attr:$rs2_destination_read_full, UI64Attr:$rs2_destination_accumulate, UI64Attr:$rs2_destination_is_accumulator, UI64Attr:$rs2_destination_columns, UI64Attr:$rs2_destination_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_host_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue();
if (rs1_host_address < 0ULL || rs1_host_address > 18446744073709551615ULL || rs1_host_address % 1ULL) return emitOpError("invalid rs1_host_address");
auto rs2_destination_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue();
if (rs2_destination_row < 0ULL || rs2_destination_row > 16383ULL || rs2_destination_row % 1ULL) return emitOpError("invalid rs2_destination_row");
auto rs2_destination_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue();
if (rs2_destination_garbage < 0ULL || rs2_destination_garbage > 1ULL || rs2_destination_garbage % 1ULL) return emitOpError("invalid rs2_destination_garbage");
auto rs2_destination_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue();
if (rs2_destination_norm_command < 0ULL || rs2_destination_norm_command > 7ULL || rs2_destination_norm_command % 1ULL) return emitOpError("invalid rs2_destination_norm_command");
auto rs2_destination_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue();
if (rs2_destination_read_full < 0ULL || rs2_destination_read_full > 1ULL || rs2_destination_read_full % 1ULL) return emitOpError("invalid rs2_destination_read_full");
auto rs2_destination_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue();
if (rs2_destination_accumulate < 0ULL || rs2_destination_accumulate > 1ULL || rs2_destination_accumulate % 1ULL) return emitOpError("invalid rs2_destination_accumulate");
auto rs2_destination_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue();
if (rs2_destination_is_accumulator < 0ULL || rs2_destination_is_accumulator > 1ULL || rs2_destination_is_accumulator % 1ULL) return emitOpError("invalid rs2_destination_is_accumulator");
auto rs2_destination_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue();
if (rs2_destination_columns < 0ULL || rs2_destination_columns > 127ULL || rs2_destination_columns % 1ULL) return emitOpError("invalid rs2_destination_columns");
auto rs2_destination_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue();
if (rs2_destination_rows < 0ULL || rs2_destination_rows > 31ULL || rs2_destination_rows % 1ULL) return emitOpError("invalid rs2_destination_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {469762171ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_mvout : Op<Machine, "mvout"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_host_address, UI64Attr:$rs2_source_row, UI64Attr:$rs2_source_garbage, UI64Attr:$rs2_source_norm_command, UI64Attr:$rs2_source_read_full, UI64Attr:$rs2_source_accumulate, UI64Attr:$rs2_source_is_accumulator, UI64Attr:$rs2_source_columns, UI64Attr:$rs2_source_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_host_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue();
if (rs1_host_address < 0ULL || rs1_host_address > 18446744073709551615ULL || rs1_host_address % 1ULL) return emitOpError("invalid rs1_host_address");
auto rs2_source_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_row").getValue().getZExtValue();
if (rs2_source_row < 0ULL || rs2_source_row > 16383ULL || rs2_source_row % 1ULL) return emitOpError("invalid rs2_source_row");
auto rs2_source_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_garbage").getValue().getZExtValue();
if (rs2_source_garbage < 0ULL || rs2_source_garbage > 1ULL || rs2_source_garbage % 1ULL) return emitOpError("invalid rs2_source_garbage");
auto rs2_source_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_norm_command").getValue().getZExtValue();
if (rs2_source_norm_command < 0ULL || rs2_source_norm_command > 7ULL || rs2_source_norm_command % 1ULL) return emitOpError("invalid rs2_source_norm_command");
auto rs2_source_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_read_full").getValue().getZExtValue();
if (rs2_source_read_full < 0ULL || rs2_source_read_full > 1ULL || rs2_source_read_full % 1ULL) return emitOpError("invalid rs2_source_read_full");
auto rs2_source_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_accumulate").getValue().getZExtValue();
if (rs2_source_accumulate < 0ULL || rs2_source_accumulate > 1ULL || rs2_source_accumulate % 1ULL) return emitOpError("invalid rs2_source_accumulate");
auto rs2_source_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_is_accumulator").getValue().getZExtValue();
if (rs2_source_is_accumulator < 0ULL || rs2_source_is_accumulator > 1ULL || rs2_source_is_accumulator % 1ULL) return emitOpError("invalid rs2_source_is_accumulator");
auto rs2_source_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_columns").getValue().getZExtValue();
if (rs2_source_columns < 0ULL || rs2_source_columns > 127ULL || rs2_source_columns % 1ULL) return emitOpError("invalid rs2_source_columns");
auto rs2_source_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_rows").getValue().getZExtValue();
if (rs2_source_rows < 0ULL || rs2_source_rows > 31ULL || rs2_source_rows % 1ULL) return emitOpError("invalid rs2_source_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {100663419ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_host_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_store_spad : Op<Machine, "store_spad"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_destination_row, UI64Attr:$rs1_destination_garbage, UI64Attr:$rs1_destination_norm_command, UI64Attr:$rs1_destination_read_full, UI64Attr:$rs1_destination_accumulate, UI64Attr:$rs1_destination_is_accumulator, UI64Attr:$rs1_stride, UI64Attr:$rs2_source_row, UI64Attr:$rs2_source_garbage, UI64Attr:$rs2_source_norm_command, UI64Attr:$rs2_source_read_full, UI64Attr:$rs2_source_accumulate, UI64Attr:$rs2_source_is_accumulator, UI64Attr:$rs2_source_columns, UI64Attr:$rs2_source_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_destination_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_row").getValue().getZExtValue();
if (rs1_destination_row < 0ULL || rs1_destination_row > 16383ULL || rs1_destination_row % 1ULL) return emitOpError("invalid rs1_destination_row");
auto rs1_destination_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_garbage").getValue().getZExtValue();
if (rs1_destination_garbage < 0ULL || rs1_destination_garbage > 1ULL || rs1_destination_garbage % 1ULL) return emitOpError("invalid rs1_destination_garbage");
auto rs1_destination_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_norm_command").getValue().getZExtValue();
if (rs1_destination_norm_command < 0ULL || rs1_destination_norm_command > 7ULL || rs1_destination_norm_command % 1ULL) return emitOpError("invalid rs1_destination_norm_command");
auto rs1_destination_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_read_full").getValue().getZExtValue();
if (rs1_destination_read_full < 0ULL || rs1_destination_read_full > 1ULL || rs1_destination_read_full % 1ULL) return emitOpError("invalid rs1_destination_read_full");
auto rs1_destination_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_accumulate").getValue().getZExtValue();
if (rs1_destination_accumulate < 0ULL || rs1_destination_accumulate > 1ULL || rs1_destination_accumulate % 1ULL) return emitOpError("invalid rs1_destination_accumulate");
auto rs1_destination_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_is_accumulator").getValue().getZExtValue();
if (rs1_destination_is_accumulator < 0ULL || rs1_destination_is_accumulator > 1ULL || rs1_destination_is_accumulator % 1ULL) return emitOpError("invalid rs1_destination_is_accumulator");
auto rs1_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_stride").getValue().getZExtValue();
if (rs1_stride < 0ULL || rs1_stride > 4294967295ULL || rs1_stride % 1ULL) return emitOpError("invalid rs1_stride");
auto rs2_source_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_row").getValue().getZExtValue();
if (rs2_source_row < 0ULL || rs2_source_row > 16383ULL || rs2_source_row % 1ULL) return emitOpError("invalid rs2_source_row");
auto rs2_source_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_garbage").getValue().getZExtValue();
if (rs2_source_garbage < 0ULL || rs2_source_garbage > 1ULL || rs2_source_garbage % 1ULL) return emitOpError("invalid rs2_source_garbage");
auto rs2_source_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_norm_command").getValue().getZExtValue();
if (rs2_source_norm_command < 0ULL || rs2_source_norm_command > 7ULL || rs2_source_norm_command % 1ULL) return emitOpError("invalid rs2_source_norm_command");
auto rs2_source_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_read_full").getValue().getZExtValue();
if (rs2_source_read_full < 0ULL || rs2_source_read_full > 1ULL || rs2_source_read_full % 1ULL) return emitOpError("invalid rs2_source_read_full");
auto rs2_source_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_accumulate").getValue().getZExtValue();
if (rs2_source_accumulate < 0ULL || rs2_source_accumulate > 1ULL || rs2_source_accumulate % 1ULL) return emitOpError("invalid rs2_source_accumulate");
auto rs2_source_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_is_accumulator").getValue().getZExtValue();
if (rs2_source_is_accumulator < 0ULL || rs2_source_is_accumulator > 1ULL || rs2_source_is_accumulator % 1ULL) return emitOpError("invalid rs2_source_is_accumulator");
auto rs2_source_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_columns").getValue().getZExtValue();
if (rs2_source_columns < 0ULL || rs2_source_columns > 127ULL || rs2_source_columns % 1ULL) return emitOpError("invalid rs2_source_columns");
auto rs2_source_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_rows").getValue().getZExtValue();
if (rs2_source_rows < 0ULL || rs2_source_rows > 31ULL || rs2_source_rows % 1ULL) return emitOpError("invalid rs2_source_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {771752059ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_destination_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_stride").getValue().getZExtValue() << 32), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_source_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_compute_preloaded : Op<Machine, "compute_preloaded"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_a_row, UI64Attr:$rs1_a_garbage, UI64Attr:$rs1_a_norm_command, UI64Attr:$rs1_a_read_full, UI64Attr:$rs1_a_accumulate, UI64Attr:$rs1_a_is_accumulator, UI64Attr:$rs1_a_columns, UI64Attr:$rs1_a_rows, UI64Attr:$rs2_b_row, UI64Attr:$rs2_b_garbage, UI64Attr:$rs2_b_norm_command, UI64Attr:$rs2_b_read_full, UI64Attr:$rs2_b_accumulate, UI64Attr:$rs2_b_is_accumulator, UI64Attr:$rs2_b_columns, UI64Attr:$rs2_b_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_a_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_row").getValue().getZExtValue();
if (rs1_a_row < 0ULL || rs1_a_row > 16383ULL || rs1_a_row % 1ULL) return emitOpError("invalid rs1_a_row");
auto rs1_a_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_garbage").getValue().getZExtValue();
if (rs1_a_garbage < 0ULL || rs1_a_garbage > 1ULL || rs1_a_garbage % 1ULL) return emitOpError("invalid rs1_a_garbage");
auto rs1_a_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_norm_command").getValue().getZExtValue();
if (rs1_a_norm_command < 0ULL || rs1_a_norm_command > 7ULL || rs1_a_norm_command % 1ULL) return emitOpError("invalid rs1_a_norm_command");
auto rs1_a_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_read_full").getValue().getZExtValue();
if (rs1_a_read_full < 0ULL || rs1_a_read_full > 1ULL || rs1_a_read_full % 1ULL) return emitOpError("invalid rs1_a_read_full");
auto rs1_a_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_accumulate").getValue().getZExtValue();
if (rs1_a_accumulate < 0ULL || rs1_a_accumulate > 1ULL || rs1_a_accumulate % 1ULL) return emitOpError("invalid rs1_a_accumulate");
auto rs1_a_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_is_accumulator").getValue().getZExtValue();
if (rs1_a_is_accumulator < 0ULL || rs1_a_is_accumulator > 1ULL || rs1_a_is_accumulator % 1ULL) return emitOpError("invalid rs1_a_is_accumulator");
auto rs1_a_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_columns").getValue().getZExtValue();
if (rs1_a_columns < 0ULL || rs1_a_columns > 16ULL || rs1_a_columns % 1ULL) return emitOpError("invalid rs1_a_columns");
auto rs1_a_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_rows").getValue().getZExtValue();
if (rs1_a_rows < 0ULL || rs1_a_rows > 16ULL || rs1_a_rows % 1ULL) return emitOpError("invalid rs1_a_rows");
auto rs2_b_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_row").getValue().getZExtValue();
if (rs2_b_row < 0ULL || rs2_b_row > 16383ULL || rs2_b_row % 1ULL) return emitOpError("invalid rs2_b_row");
auto rs2_b_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_garbage").getValue().getZExtValue();
if (rs2_b_garbage < 0ULL || rs2_b_garbage > 1ULL || rs2_b_garbage % 1ULL) return emitOpError("invalid rs2_b_garbage");
auto rs2_b_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_norm_command").getValue().getZExtValue();
if (rs2_b_norm_command < 0ULL || rs2_b_norm_command > 7ULL || rs2_b_norm_command % 1ULL) return emitOpError("invalid rs2_b_norm_command");
auto rs2_b_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_read_full").getValue().getZExtValue();
if (rs2_b_read_full < 0ULL || rs2_b_read_full > 1ULL || rs2_b_read_full % 1ULL) return emitOpError("invalid rs2_b_read_full");
auto rs2_b_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_accumulate").getValue().getZExtValue();
if (rs2_b_accumulate < 0ULL || rs2_b_accumulate > 1ULL || rs2_b_accumulate % 1ULL) return emitOpError("invalid rs2_b_accumulate");
auto rs2_b_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_is_accumulator").getValue().getZExtValue();
if (rs2_b_is_accumulator < 0ULL || rs2_b_is_accumulator > 1ULL || rs2_b_is_accumulator % 1ULL) return emitOpError("invalid rs2_b_is_accumulator");
auto rs2_b_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_columns").getValue().getZExtValue();
if (rs2_b_columns < 0ULL || rs2_b_columns > 16ULL || rs2_b_columns % 1ULL) return emitOpError("invalid rs2_b_columns");
auto rs2_b_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_rows").getValue().getZExtValue();
if (rs2_b_rows < 0ULL || rs2_b_rows > 16ULL || rs2_b_rows % 1ULL) return emitOpError("invalid rs2_b_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {134217851ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_rows").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_compute_accumulate : Op<Machine, "compute_accumulate"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_a_row, UI64Attr:$rs1_a_garbage, UI64Attr:$rs1_a_norm_command, UI64Attr:$rs1_a_read_full, UI64Attr:$rs1_a_accumulate, UI64Attr:$rs1_a_is_accumulator, UI64Attr:$rs1_a_columns, UI64Attr:$rs1_a_rows, UI64Attr:$rs2_b_row, UI64Attr:$rs2_b_garbage, UI64Attr:$rs2_b_norm_command, UI64Attr:$rs2_b_read_full, UI64Attr:$rs2_b_accumulate, UI64Attr:$rs2_b_is_accumulator, UI64Attr:$rs2_b_columns, UI64Attr:$rs2_b_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_a_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_row").getValue().getZExtValue();
if (rs1_a_row < 0ULL || rs1_a_row > 16383ULL || rs1_a_row % 1ULL) return emitOpError("invalid rs1_a_row");
auto rs1_a_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_garbage").getValue().getZExtValue();
if (rs1_a_garbage < 0ULL || rs1_a_garbage > 1ULL || rs1_a_garbage % 1ULL) return emitOpError("invalid rs1_a_garbage");
auto rs1_a_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_norm_command").getValue().getZExtValue();
if (rs1_a_norm_command < 0ULL || rs1_a_norm_command > 7ULL || rs1_a_norm_command % 1ULL) return emitOpError("invalid rs1_a_norm_command");
auto rs1_a_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_read_full").getValue().getZExtValue();
if (rs1_a_read_full < 0ULL || rs1_a_read_full > 1ULL || rs1_a_read_full % 1ULL) return emitOpError("invalid rs1_a_read_full");
auto rs1_a_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_accumulate").getValue().getZExtValue();
if (rs1_a_accumulate < 0ULL || rs1_a_accumulate > 1ULL || rs1_a_accumulate % 1ULL) return emitOpError("invalid rs1_a_accumulate");
auto rs1_a_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_is_accumulator").getValue().getZExtValue();
if (rs1_a_is_accumulator < 0ULL || rs1_a_is_accumulator > 1ULL || rs1_a_is_accumulator % 1ULL) return emitOpError("invalid rs1_a_is_accumulator");
auto rs1_a_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_columns").getValue().getZExtValue();
if (rs1_a_columns < 0ULL || rs1_a_columns > 16ULL || rs1_a_columns % 1ULL) return emitOpError("invalid rs1_a_columns");
auto rs1_a_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_rows").getValue().getZExtValue();
if (rs1_a_rows < 0ULL || rs1_a_rows > 16ULL || rs1_a_rows % 1ULL) return emitOpError("invalid rs1_a_rows");
auto rs2_b_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_row").getValue().getZExtValue();
if (rs2_b_row < 0ULL || rs2_b_row > 16383ULL || rs2_b_row % 1ULL) return emitOpError("invalid rs2_b_row");
auto rs2_b_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_garbage").getValue().getZExtValue();
if (rs2_b_garbage < 0ULL || rs2_b_garbage > 1ULL || rs2_b_garbage % 1ULL) return emitOpError("invalid rs2_b_garbage");
auto rs2_b_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_norm_command").getValue().getZExtValue();
if (rs2_b_norm_command < 0ULL || rs2_b_norm_command > 7ULL || rs2_b_norm_command % 1ULL) return emitOpError("invalid rs2_b_norm_command");
auto rs2_b_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_read_full").getValue().getZExtValue();
if (rs2_b_read_full < 0ULL || rs2_b_read_full > 1ULL || rs2_b_read_full % 1ULL) return emitOpError("invalid rs2_b_read_full");
auto rs2_b_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_accumulate").getValue().getZExtValue();
if (rs2_b_accumulate < 0ULL || rs2_b_accumulate > 1ULL || rs2_b_accumulate % 1ULL) return emitOpError("invalid rs2_b_accumulate");
auto rs2_b_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_is_accumulator").getValue().getZExtValue();
if (rs2_b_is_accumulator < 0ULL || rs2_b_is_accumulator > 1ULL || rs2_b_is_accumulator % 1ULL) return emitOpError("invalid rs2_b_is_accumulator");
auto rs2_b_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_columns").getValue().getZExtValue();
if (rs2_b_columns < 0ULL || rs2_b_columns > 16ULL || rs2_b_columns % 1ULL) return emitOpError("invalid rs2_b_columns");
auto rs2_b_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_rows").getValue().getZExtValue();
if (rs2_b_rows < 0ULL || rs2_b_rows > 16ULL || rs2_b_rows % 1ULL) return emitOpError("invalid rs2_b_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {167772283ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_rows").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_preload : Op<Machine, "preload"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_preload_row, UI64Attr:$rs1_preload_garbage, UI64Attr:$rs1_preload_norm_command, UI64Attr:$rs1_preload_read_full, UI64Attr:$rs1_preload_accumulate, UI64Attr:$rs1_preload_is_accumulator, UI64Attr:$rs1_preload_columns, UI64Attr:$rs1_preload_rows, UI64Attr:$rs2_destination_row, UI64Attr:$rs2_destination_garbage, UI64Attr:$rs2_destination_norm_command, UI64Attr:$rs2_destination_read_full, UI64Attr:$rs2_destination_accumulate, UI64Attr:$rs2_destination_is_accumulator, UI64Attr:$rs2_destination_columns, UI64Attr:$rs2_destination_rows);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_preload_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_row").getValue().getZExtValue();
if (rs1_preload_row < 0ULL || rs1_preload_row > 16383ULL || rs1_preload_row % 1ULL) return emitOpError("invalid rs1_preload_row");
auto rs1_preload_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_garbage").getValue().getZExtValue();
if (rs1_preload_garbage < 0ULL || rs1_preload_garbage > 1ULL || rs1_preload_garbage % 1ULL) return emitOpError("invalid rs1_preload_garbage");
auto rs1_preload_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_norm_command").getValue().getZExtValue();
if (rs1_preload_norm_command < 0ULL || rs1_preload_norm_command > 7ULL || rs1_preload_norm_command % 1ULL) return emitOpError("invalid rs1_preload_norm_command");
auto rs1_preload_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_read_full").getValue().getZExtValue();
if (rs1_preload_read_full < 0ULL || rs1_preload_read_full > 1ULL || rs1_preload_read_full % 1ULL) return emitOpError("invalid rs1_preload_read_full");
auto rs1_preload_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_accumulate").getValue().getZExtValue();
if (rs1_preload_accumulate < 0ULL || rs1_preload_accumulate > 1ULL || rs1_preload_accumulate % 1ULL) return emitOpError("invalid rs1_preload_accumulate");
auto rs1_preload_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_is_accumulator").getValue().getZExtValue();
if (rs1_preload_is_accumulator < 0ULL || rs1_preload_is_accumulator > 1ULL || rs1_preload_is_accumulator % 1ULL) return emitOpError("invalid rs1_preload_is_accumulator");
auto rs1_preload_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_columns").getValue().getZExtValue();
if (rs1_preload_columns < 0ULL || rs1_preload_columns > 16ULL || rs1_preload_columns % 1ULL) return emitOpError("invalid rs1_preload_columns");
auto rs1_preload_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_rows").getValue().getZExtValue();
if (rs1_preload_rows < 0ULL || rs1_preload_rows > 16ULL || rs1_preload_rows % 1ULL) return emitOpError("invalid rs1_preload_rows");
auto rs2_destination_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue();
if (rs2_destination_row < 0ULL || rs2_destination_row > 16383ULL || rs2_destination_row % 1ULL) return emitOpError("invalid rs2_destination_row");
auto rs2_destination_garbage = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue();
if (rs2_destination_garbage < 0ULL || rs2_destination_garbage > 1ULL || rs2_destination_garbage % 1ULL) return emitOpError("invalid rs2_destination_garbage");
auto rs2_destination_norm_command = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue();
if (rs2_destination_norm_command < 0ULL || rs2_destination_norm_command > 7ULL || rs2_destination_norm_command % 1ULL) return emitOpError("invalid rs2_destination_norm_command");
auto rs2_destination_read_full = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue();
if (rs2_destination_read_full < 0ULL || rs2_destination_read_full > 1ULL || rs2_destination_read_full % 1ULL) return emitOpError("invalid rs2_destination_read_full");
auto rs2_destination_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue();
if (rs2_destination_accumulate < 0ULL || rs2_destination_accumulate > 1ULL || rs2_destination_accumulate % 1ULL) return emitOpError("invalid rs2_destination_accumulate");
auto rs2_destination_is_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue();
if (rs2_destination_is_accumulator < 0ULL || rs2_destination_is_accumulator > 1ULL || rs2_destination_is_accumulator % 1ULL) return emitOpError("invalid rs2_destination_is_accumulator");
auto rs2_destination_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue();
if (rs2_destination_columns < 0ULL || rs2_destination_columns > 16ULL || rs2_destination_columns % 1ULL) return emitOpError("invalid rs2_destination_columns");
auto rs2_destination_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue();
if (rs2_destination_rows < 0ULL || rs2_destination_rows > 16ULL || rs2_destination_rows % 1ULL) return emitOpError("invalid rs2_destination_rows");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {201326715ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_preload_rows").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_row").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_garbage").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_norm_command").getValue().getZExtValue() << 26) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_read_full").getValue().getZExtValue() << 29) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_accumulate").getValue().getZExtValue() << 30) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_is_accumulator").getValue().getZExtValue() << 31) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_destination_rows").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws : Op<Machine, "loop_ws"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_accumulate, UI64Attr:$rs1_full_c, UI64Attr:$rs1_low_d, UI64Attr:$rs1_activation, UI64Attr:$rs1_b_scratchpad, UI64Attr:$rs1_a_scratchpad, UI64Attr:$rs2_transpose_a, UI64Attr:$rs2_transpose_b, UI64Attr:$rs2_residual_add, UI64Attr:$rs2_skip_load_a, UI64Attr:$rs2_skip_load_b, UI64Attr:$rs2_skip_load_d, UI64Attr:$rs2_skip_execute, UI64Attr:$rs2_skip_store, UI64Attr:$rs2_advance_accumulator, UI64Attr:$rs2_scratchpad_only, UI64Attr:$rs2_c_scratchpad_address);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_accumulate = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_accumulate").getValue().getZExtValue();
if (rs1_accumulate < 0ULL || rs1_accumulate > 1ULL || rs1_accumulate % 1ULL) return emitOpError("invalid rs1_accumulate");
auto rs1_full_c = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_full_c").getValue().getZExtValue();
if (rs1_full_c < 0ULL || rs1_full_c > 1ULL || rs1_full_c % 1ULL) return emitOpError("invalid rs1_full_c");
auto rs1_low_d = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_low_d").getValue().getZExtValue();
if (rs1_low_d < 0ULL || rs1_low_d > 1ULL || rs1_low_d % 1ULL) return emitOpError("invalid rs1_low_d");
auto rs1_activation = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue();
if (rs1_activation < 0ULL || rs1_activation > 7ULL || rs1_activation % 1ULL) return emitOpError("invalid rs1_activation");
auto rs1_b_scratchpad = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_b_scratchpad").getValue().getZExtValue();
if (rs1_b_scratchpad < 0ULL || rs1_b_scratchpad > 3ULL || rs1_b_scratchpad % 1ULL) return emitOpError("invalid rs1_b_scratchpad");
auto rs1_a_scratchpad = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_scratchpad").getValue().getZExtValue();
if (rs1_a_scratchpad < 0ULL || rs1_a_scratchpad > 3ULL || rs1_a_scratchpad % 1ULL) return emitOpError("invalid rs1_a_scratchpad");
auto rs2_transpose_a = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_transpose_a").getValue().getZExtValue();
if (rs2_transpose_a < 0ULL || rs2_transpose_a > 1ULL || rs2_transpose_a % 1ULL) return emitOpError("invalid rs2_transpose_a");
auto rs2_transpose_b = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_transpose_b").getValue().getZExtValue();
if (rs2_transpose_b < 0ULL || rs2_transpose_b > 1ULL || rs2_transpose_b % 1ULL) return emitOpError("invalid rs2_transpose_b");
auto rs2_residual_add = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_residual_add").getValue().getZExtValue();
if (rs2_residual_add < 0ULL || rs2_residual_add > 1ULL || rs2_residual_add % 1ULL) return emitOpError("invalid rs2_residual_add");
auto rs2_skip_load_a = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_a").getValue().getZExtValue();
if (rs2_skip_load_a < 0ULL || rs2_skip_load_a > 1ULL || rs2_skip_load_a % 1ULL) return emitOpError("invalid rs2_skip_load_a");
auto rs2_skip_load_b = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_b").getValue().getZExtValue();
if (rs2_skip_load_b < 0ULL || rs2_skip_load_b > 1ULL || rs2_skip_load_b % 1ULL) return emitOpError("invalid rs2_skip_load_b");
auto rs2_skip_load_d = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_d").getValue().getZExtValue();
if (rs2_skip_load_d < 0ULL || rs2_skip_load_d > 1ULL || rs2_skip_load_d % 1ULL) return emitOpError("invalid rs2_skip_load_d");
auto rs2_skip_execute = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_execute").getValue().getZExtValue();
if (rs2_skip_execute < 0ULL || rs2_skip_execute > 1ULL || rs2_skip_execute % 1ULL) return emitOpError("invalid rs2_skip_execute");
auto rs2_skip_store = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_store").getValue().getZExtValue();
if (rs2_skip_store < 0ULL || rs2_skip_store > 1ULL || rs2_skip_store % 1ULL) return emitOpError("invalid rs2_skip_store");
auto rs2_advance_accumulator = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_advance_accumulator").getValue().getZExtValue();
if (rs2_advance_accumulator < 0ULL || rs2_advance_accumulator > 1ULL || rs2_advance_accumulator % 1ULL) return emitOpError("invalid rs2_advance_accumulator");
auto rs2_scratchpad_only = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_scratchpad_only").getValue().getZExtValue();
if (rs2_scratchpad_only < 0ULL || rs2_scratchpad_only > 1ULL || rs2_scratchpad_only % 1ULL) return emitOpError("invalid rs2_scratchpad_only");
auto rs2_c_scratchpad_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_scratchpad_address").getValue().getZExtValue();
if (rs2_c_scratchpad_address < 0ULL || rs2_c_scratchpad_address > 4294967295ULL || rs2_c_scratchpad_address % 1ULL) return emitOpError("invalid rs2_c_scratchpad_address");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {268435579ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_accumulate").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_full_c").getValue().getZExtValue() << 1) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_low_d").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_activation").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_b_scratchpad").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_scratchpad").getValue().getZExtValue() << 18), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_transpose_a").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_transpose_b").getValue().getZExtValue() << 1) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_residual_add").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_a").getValue().getZExtValue() << 3) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_b").getValue().getZExtValue() << 4) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_load_d").getValue().getZExtValue() << 5) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_execute").getValue().getZExtValue() << 6) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_skip_store").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_advance_accumulator").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_scratchpad_only").getValue().getZExtValue() << 9) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_scratchpad_address").getValue().getZExtValue() << 32)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_bounds : Op<Machine, "loop_ws_config_bounds"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_BOUNDS.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_pad_i, UI64Attr:$rs1_pad_j, UI64Attr:$rs1_pad_k, UI64Attr:$rs2_max_i, UI64Attr:$rs2_max_j, UI64Attr:$rs2_max_k);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_pad_i = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_i").getValue().getZExtValue();
if (rs1_pad_i < 0ULL || rs1_pad_i > 65535ULL || rs1_pad_i % 1ULL) return emitOpError("invalid rs1_pad_i");
auto rs1_pad_j = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_j").getValue().getZExtValue();
if (rs1_pad_j < 0ULL || rs1_pad_j > 65535ULL || rs1_pad_j % 1ULL) return emitOpError("invalid rs1_pad_j");
auto rs1_pad_k = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_k").getValue().getZExtValue();
if (rs1_pad_k < 0ULL || rs1_pad_k > 65535ULL || rs1_pad_k % 1ULL) return emitOpError("invalid rs1_pad_k");
auto rs2_max_i = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_i").getValue().getZExtValue();
if (rs2_max_i < 0ULL || rs2_max_i > 65535ULL || rs2_max_i % 1ULL) return emitOpError("invalid rs2_max_i");
auto rs2_max_j = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_j").getValue().getZExtValue();
if (rs2_max_j < 0ULL || rs2_max_j > 65535ULL || rs2_max_j % 1ULL) return emitOpError("invalid rs2_max_j");
auto rs2_max_k = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_k").getValue().getZExtValue();
if (rs2_max_k < 0ULL || rs2_max_k > 65535ULL || rs2_max_k % 1ULL) return emitOpError("invalid rs2_max_k");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {301990011ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_i").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_j").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pad_k").getValue().getZExtValue() << 32), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_i").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_j").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_max_k").getValue().getZExtValue() << 32)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_addrs_ab : Op<Machine, "loop_ws_config_addrs_ab"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_ADDRS_AB.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_a_address, UI64Attr:$rs2_b_address);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_a_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_address").getValue().getZExtValue();
if (rs1_a_address < 0ULL || rs1_a_address > 18446744073709551615ULL || rs1_a_address % 1ULL) return emitOpError("invalid rs1_a_address");
auto rs2_b_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_address").getValue().getZExtValue();
if (rs2_b_address < 0ULL || rs2_b_address > 18446744073709551615ULL || rs2_b_address % 1ULL) return emitOpError("invalid rs2_b_address");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {335544443ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_address").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_addrs_dc : Op<Machine, "loop_ws_config_addrs_dc"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_ADDRS_DC.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_d_address, UI64Attr:$rs2_c_address);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_d_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_d_address").getValue().getZExtValue();
if (rs1_d_address < 0ULL || rs1_d_address > 18446744073709551615ULL || rs1_d_address % 1ULL) return emitOpError("invalid rs1_d_address");
auto rs2_c_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_address").getValue().getZExtValue();
if (rs2_c_address < 0ULL || rs2_c_address > 18446744073709551615ULL || rs2_c_address % 1ULL) return emitOpError("invalid rs2_c_address");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {369098875ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_d_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_address").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_strides_ab : Op<Machine, "loop_ws_config_strides_ab"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_STRIDES_AB.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_a_stride, UI64Attr:$rs2_b_stride);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_a_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_stride").getValue().getZExtValue();
if (rs1_a_stride < 0ULL || rs1_a_stride > 18446744073709551615ULL || rs1_a_stride % 1ULL) return emitOpError("invalid rs1_a_stride");
auto rs2_b_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_stride").getValue().getZExtValue();
if (rs2_b_stride < 0ULL || rs2_b_stride > 18446744073709551615ULL || rs2_b_stride % 1ULL) return emitOpError("invalid rs2_b_stride");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {402653307ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_stride").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_stride").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_strides_dc : Op<Machine, "loop_ws_config_strides_dc"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_STRIDES_DC.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_d_stride, UI64Attr:$rs2_c_stride);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_d_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_d_stride").getValue().getZExtValue();
if (rs1_d_stride < 0ULL || rs1_d_stride > 18446744073709551615ULL || rs1_d_stride % 1ULL) return emitOpError("invalid rs1_d_stride");
auto rs2_c_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_stride").getValue().getZExtValue();
if (rs2_c_stride < 0ULL || rs2_c_stride > 18446744073709551615ULL || rs2_c_stride % 1ULL) return emitOpError("invalid rs2_c_stride");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {436207739ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_d_stride").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_c_stride").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_spad_ab : Op<Machine, "loop_ws_config_spad_ab"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_SPAD_AB.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_a_start, UI64Attr:$rs2_b_end);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_a_start = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_start").getValue().getZExtValue();
if (rs1_a_start < 0ULL || rs1_a_start > 16383ULL || rs1_a_start % 1ULL) return emitOpError("invalid rs1_a_start");
auto rs2_b_end = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_end").getValue().getZExtValue();
if (rs2_b_end < 0ULL || rs2_b_end > 32767ULL || rs2_b_end % 1ULL) return emitOpError("invalid rs2_b_end");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {805306491ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_start").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_b_end").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_ws_config_spad_c : Op<Machine, "loop_ws_config_spad_c"> {
  let summary = "Forbidden to compilers by isa.LOOP_WS_CONFIG_SPAD_C.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {838860923ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws : Op<Machine, "loop_conv_ws"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_no_bias, UI64Attr:$rs1_rotate_weights, UI64Attr:$rs1_transpose_output_1203, UI64Attr:$rs1_transpose_weight_1203, UI64Attr:$rs1_transpose_weight_0132, UI64Attr:$rs1_transpose_input_3120, UI64Attr:$rs1_depthwise, UI64Attr:$rs1_max_pixels_per_row, UI64Attr:$rs1_b_scratchpad, UI64Attr:$rs1_a_scratchpad, UI64Attr:$rs2_no_pool, UI64Attr:$rs2_downsample, UI64Attr:$rs2_input_dilated, UI64Attr:$rs2_activation);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_no_bias = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_no_bias").getValue().getZExtValue();
if (rs1_no_bias < 0ULL || rs1_no_bias > 1ULL || rs1_no_bias % 1ULL) return emitOpError("invalid rs1_no_bias");
auto rs1_rotate_weights = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_rotate_weights").getValue().getZExtValue();
if (rs1_rotate_weights < 0ULL || rs1_rotate_weights > 1ULL || rs1_rotate_weights % 1ULL) return emitOpError("invalid rs1_rotate_weights");
auto rs1_transpose_output_1203 = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_output_1203").getValue().getZExtValue();
if (rs1_transpose_output_1203 < 0ULL || rs1_transpose_output_1203 > 1ULL || rs1_transpose_output_1203 % 1ULL) return emitOpError("invalid rs1_transpose_output_1203");
auto rs1_transpose_weight_1203 = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_weight_1203").getValue().getZExtValue();
if (rs1_transpose_weight_1203 < 0ULL || rs1_transpose_weight_1203 > 1ULL || rs1_transpose_weight_1203 % 1ULL) return emitOpError("invalid rs1_transpose_weight_1203");
auto rs1_transpose_weight_0132 = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_weight_0132").getValue().getZExtValue();
if (rs1_transpose_weight_0132 < 0ULL || rs1_transpose_weight_0132 > 1ULL || rs1_transpose_weight_0132 % 1ULL) return emitOpError("invalid rs1_transpose_weight_0132");
auto rs1_transpose_input_3120 = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_input_3120").getValue().getZExtValue();
if (rs1_transpose_input_3120 < 0ULL || rs1_transpose_input_3120 > 1ULL || rs1_transpose_input_3120 % 1ULL) return emitOpError("invalid rs1_transpose_input_3120");
auto rs1_depthwise = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_depthwise").getValue().getZExtValue();
if (rs1_depthwise < 0ULL || rs1_depthwise > 1ULL || rs1_depthwise % 1ULL) return emitOpError("invalid rs1_depthwise");
auto rs1_max_pixels_per_row = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_max_pixels_per_row").getValue().getZExtValue();
if (rs1_max_pixels_per_row < 0ULL || rs1_max_pixels_per_row > 255ULL || rs1_max_pixels_per_row % 1ULL) return emitOpError("invalid rs1_max_pixels_per_row");
auto rs1_b_scratchpad = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_b_scratchpad").getValue().getZExtValue();
if (rs1_b_scratchpad < 0ULL || rs1_b_scratchpad > 3ULL || rs1_b_scratchpad % 1ULL) return emitOpError("invalid rs1_b_scratchpad");
auto rs1_a_scratchpad = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_scratchpad").getValue().getZExtValue();
if (rs1_a_scratchpad < 0ULL || rs1_a_scratchpad > 3ULL || rs1_a_scratchpad % 1ULL) return emitOpError("invalid rs1_a_scratchpad");
auto rs2_no_pool = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_no_pool").getValue().getZExtValue();
if (rs2_no_pool < 0ULL || rs2_no_pool > 1ULL || rs2_no_pool % 1ULL) return emitOpError("invalid rs2_no_pool");
auto rs2_downsample = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_downsample").getValue().getZExtValue();
if (rs2_downsample < 0ULL || rs2_downsample > 1ULL || rs2_downsample % 1ULL) return emitOpError("invalid rs2_downsample");
auto rs2_input_dilated = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_dilated").getValue().getZExtValue();
if (rs2_input_dilated < 0ULL || rs2_input_dilated > 1ULL || rs2_input_dilated % 1ULL) return emitOpError("invalid rs2_input_dilated");
auto rs2_activation = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_activation").getValue().getZExtValue();
if (rs2_activation < 0ULL || rs2_activation > 3ULL || rs2_activation % 1ULL) return emitOpError("invalid rs2_activation");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {503316603ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_no_bias").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_rotate_weights").getValue().getZExtValue() << 1) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_output_1203").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_weight_1203").getValue().getZExtValue() << 3) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_weight_0132").getValue().getZExtValue() << 4) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_transpose_input_3120").getValue().getZExtValue() << 5) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_depthwise").getValue().getZExtValue() << 6) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_max_pixels_per_row").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_b_scratchpad").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_a_scratchpad").getValue().getZExtValue() << 18), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_no_pool").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_downsample").getValue().getZExtValue() << 1) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_dilated").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_activation").getValue().getZExtValue() << 3)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_1 : Op<Machine, "loop_conv_ws_config_1"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_1.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_batch, UI64Attr:$rs1_input_rows, UI64Attr:$rs1_input_channels, UI64Attr:$rs1_output_channels, UI64Attr:$rs2_output_rows, UI64Attr:$rs2_pool_output_rows, UI64Attr:$rs2_output_columns, UI64Attr:$rs2_stride, UI64Attr:$rs2_padding);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_batch = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_batch").getValue().getZExtValue();
if (rs1_batch < 0ULL || rs1_batch > 65535ULL || rs1_batch % 1ULL) return emitOpError("invalid rs1_batch");
auto rs1_input_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_input_rows").getValue().getZExtValue();
if (rs1_input_rows < 0ULL || rs1_input_rows > 65535ULL || rs1_input_rows % 1ULL) return emitOpError("invalid rs1_input_rows");
auto rs1_input_channels = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_input_channels").getValue().getZExtValue();
if (rs1_input_channels < 0ULL || rs1_input_channels > 65535ULL || rs1_input_channels % 1ULL) return emitOpError("invalid rs1_input_channels");
auto rs1_output_channels = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_output_channels").getValue().getZExtValue();
if (rs1_output_channels < 0ULL || rs1_output_channels > 65535ULL || rs1_output_channels % 1ULL) return emitOpError("invalid rs1_output_channels");
auto rs2_output_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_rows").getValue().getZExtValue();
if (rs2_output_rows < 0ULL || rs2_output_rows > 65535ULL || rs2_output_rows % 1ULL) return emitOpError("invalid rs2_output_rows");
auto rs2_pool_output_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_pool_output_rows").getValue().getZExtValue();
if (rs2_pool_output_rows < 0ULL || rs2_pool_output_rows > 65535ULL || rs2_pool_output_rows % 1ULL) return emitOpError("invalid rs2_pool_output_rows");
auto rs2_output_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_columns").getValue().getZExtValue();
if (rs2_output_columns < 0ULL || rs2_output_columns > 65535ULL || rs2_output_columns % 1ULL) return emitOpError("invalid rs2_output_columns");
auto rs2_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_stride").getValue().getZExtValue();
if (rs2_stride < 0ULL || rs2_stride > 255ULL || rs2_stride % 1ULL) return emitOpError("invalid rs2_stride");
auto rs2_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_padding").getValue().getZExtValue();
if (rs2_padding < 0ULL || rs2_padding > 255ULL || rs2_padding % 1ULL) return emitOpError("invalid rs2_padding");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {536871035ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_batch").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_input_rows").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_input_channels").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_output_channels").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_rows").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_pool_output_rows").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_stride").getValue().getZExtValue() << 48) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_padding").getValue().getZExtValue() << 56)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_2 : Op<Machine, "loop_conv_ws_config_2"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_2.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_pool_padding, UI64Attr:$rs1_pool_stride, UI64Attr:$rs1_pool_size, UI64Attr:$rs1_pool_output_columns, UI64Attr:$rs1_kernel_dim, UI64Attr:$rs2_channels, UI64Attr:$rs2_columns, UI64Attr:$rs2_rows, UI64Attr:$rs2_batches);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_pool_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_padding").getValue().getZExtValue();
if (rs1_pool_padding < 0ULL || rs1_pool_padding > 255ULL || rs1_pool_padding % 1ULL) return emitOpError("invalid rs1_pool_padding");
auto rs1_pool_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_stride").getValue().getZExtValue();
if (rs1_pool_stride < 0ULL || rs1_pool_stride > 255ULL || rs1_pool_stride % 1ULL) return emitOpError("invalid rs1_pool_stride");
auto rs1_pool_size = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_size").getValue().getZExtValue();
if (rs1_pool_size < 0ULL || rs1_pool_size > 65535ULL || rs1_pool_size % 1ULL) return emitOpError("invalid rs1_pool_size");
auto rs1_pool_output_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_output_columns").getValue().getZExtValue();
if (rs1_pool_output_columns < 0ULL || rs1_pool_output_columns > 65535ULL || rs1_pool_output_columns % 1ULL) return emitOpError("invalid rs1_pool_output_columns");
auto rs1_kernel_dim = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_dim").getValue().getZExtValue();
if (rs1_kernel_dim < 0ULL || rs1_kernel_dim > 65535ULL || rs1_kernel_dim % 1ULL) return emitOpError("invalid rs1_kernel_dim");
auto rs2_channels = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_channels").getValue().getZExtValue();
if (rs2_channels < 0ULL || rs2_channels > 65535ULL || rs2_channels % 1ULL) return emitOpError("invalid rs2_channels");
auto rs2_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_columns").getValue().getZExtValue();
if (rs2_columns < 0ULL || rs2_columns > 65535ULL || rs2_columns % 1ULL) return emitOpError("invalid rs2_columns");
auto rs2_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_rows").getValue().getZExtValue();
if (rs2_rows < 0ULL || rs2_rows > 65535ULL || rs2_rows % 1ULL) return emitOpError("invalid rs2_rows");
auto rs2_batches = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_batches").getValue().getZExtValue();
if (rs2_batches < 0ULL || rs2_batches > 65535ULL || rs2_batches % 1ULL) return emitOpError("invalid rs2_batches");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {570425467ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_padding").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_stride").getValue().getZExtValue() << 8) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_size").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_output_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_dim").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_channels").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_columns").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_rows").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_batches").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_3 : Op<Machine, "loop_conv_ws_config_3"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_3.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_left_padding, UI64Attr:$rs1_kernel_channels, UI64Attr:$rs1_kernel_columns, UI64Attr:$rs1_kernel_rows, UI64Attr:$rs2_input_columns, UI64Attr:$rs2_pool_left_padding, UI64Attr:$rs2_down_padding, UI64Attr:$rs2_up_padding, UI64Attr:$rs2_right_padding);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_left_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_left_padding").getValue().getZExtValue();
if (rs1_left_padding < 0ULL || rs1_left_padding > 65535ULL || rs1_left_padding % 1ULL) return emitOpError("invalid rs1_left_padding");
auto rs1_kernel_channels = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_channels").getValue().getZExtValue();
if (rs1_kernel_channels < 0ULL || rs1_kernel_channels > 65535ULL || rs1_kernel_channels % 1ULL) return emitOpError("invalid rs1_kernel_channels");
auto rs1_kernel_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_columns").getValue().getZExtValue();
if (rs1_kernel_columns < 0ULL || rs1_kernel_columns > 65535ULL || rs1_kernel_columns % 1ULL) return emitOpError("invalid rs1_kernel_columns");
auto rs1_kernel_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_rows").getValue().getZExtValue();
if (rs1_kernel_rows < 0ULL || rs1_kernel_rows > 65535ULL || rs1_kernel_rows % 1ULL) return emitOpError("invalid rs1_kernel_rows");
auto rs2_input_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_columns").getValue().getZExtValue();
if (rs2_input_columns < 0ULL || rs2_input_columns > 65535ULL || rs2_input_columns % 1ULL) return emitOpError("invalid rs2_input_columns");
auto rs2_pool_left_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_pool_left_padding").getValue().getZExtValue();
if (rs2_pool_left_padding < 0ULL || rs2_pool_left_padding > 255ULL || rs2_pool_left_padding % 1ULL) return emitOpError("invalid rs2_pool_left_padding");
auto rs2_down_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_down_padding").getValue().getZExtValue();
if (rs2_down_padding < 0ULL || rs2_down_padding > 255ULL || rs2_down_padding % 1ULL) return emitOpError("invalid rs2_down_padding");
auto rs2_up_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_up_padding").getValue().getZExtValue();
if (rs2_up_padding < 0ULL || rs2_up_padding > 65535ULL || rs2_up_padding % 1ULL) return emitOpError("invalid rs2_up_padding");
auto rs2_right_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_right_padding").getValue().getZExtValue();
if (rs2_right_padding < 0ULL || rs2_right_padding > 65535ULL || rs2_right_padding % 1ULL) return emitOpError("invalid rs2_right_padding");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {603979899ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_left_padding").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_channels").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_columns").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_rows").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_columns").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_pool_left_padding").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_down_padding").getValue().getZExtValue() << 24) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_up_padding").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_right_padding").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_4 : Op<Machine, "loop_conv_ws_config_4"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_4.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_kernel_dilation, UI64Attr:$rs1_pool_down_padding, UI64Attr:$rs1_pool_up_padding, UI64Attr:$rs1_pool_right_padding, UI64Attr:$rs1_output_rows, UI64Attr:$rs2_output_columns, UI64Attr:$rs2_output_stride, UI64Attr:$rs2_weight_stride, UI64Attr:$rs2_input_stride);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_kernel_dilation = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_dilation").getValue().getZExtValue();
if (rs1_kernel_dilation < 0ULL || rs1_kernel_dilation > 1023ULL || rs1_kernel_dilation % 1ULL) return emitOpError("invalid rs1_kernel_dilation");
auto rs1_pool_down_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_down_padding").getValue().getZExtValue();
if (rs1_pool_down_padding < 0ULL || rs1_pool_down_padding > 2047ULL || rs1_pool_down_padding % 1ULL) return emitOpError("invalid rs1_pool_down_padding");
auto rs1_pool_up_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_up_padding").getValue().getZExtValue();
if (rs1_pool_up_padding < 0ULL || rs1_pool_up_padding > 2047ULL || rs1_pool_up_padding % 1ULL) return emitOpError("invalid rs1_pool_up_padding");
auto rs1_pool_right_padding = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_right_padding").getValue().getZExtValue();
if (rs1_pool_right_padding < 0ULL || rs1_pool_right_padding > 65535ULL || rs1_pool_right_padding % 1ULL) return emitOpError("invalid rs1_pool_right_padding");
auto rs1_output_rows = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_output_rows").getValue().getZExtValue();
if (rs1_output_rows < 0ULL || rs1_output_rows > 65535ULL || rs1_output_rows % 1ULL) return emitOpError("invalid rs1_output_rows");
auto rs2_output_columns = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_columns").getValue().getZExtValue();
if (rs2_output_columns < 0ULL || rs2_output_columns > 65535ULL || rs2_output_columns % 1ULL) return emitOpError("invalid rs2_output_columns");
auto rs2_output_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_stride").getValue().getZExtValue();
if (rs2_output_stride < 0ULL || rs2_output_stride > 65535ULL || rs2_output_stride % 1ULL) return emitOpError("invalid rs2_output_stride");
auto rs2_weight_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_weight_stride").getValue().getZExtValue();
if (rs2_weight_stride < 0ULL || rs2_weight_stride > 65535ULL || rs2_weight_stride % 1ULL) return emitOpError("invalid rs2_weight_stride");
auto rs2_input_stride = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_stride").getValue().getZExtValue();
if (rs2_input_stride < 0ULL || rs2_input_stride > 65535ULL || rs2_input_stride % 1ULL) return emitOpError("invalid rs2_input_stride");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {637534331ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_kernel_dilation").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_down_padding").getValue().getZExtValue() << 10) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_up_padding").getValue().getZExtValue() << 21) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_pool_right_padding").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_output_rows").getValue().getZExtValue() << 48), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_columns").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_stride").getValue().getZExtValue() << 16) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_weight_stride").getValue().getZExtValue() << 32) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_stride").getValue().getZExtValue() << 48)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_5 : Op<Machine, "loop_conv_ws_config_5"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_5.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_weight_address, UI64Attr:$rs2_output_address);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_weight_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_weight_address").getValue().getZExtValue();
if (rs1_weight_address < 0ULL || rs1_weight_address > 18446744073709551615ULL || rs1_weight_address % 1ULL) return emitOpError("invalid rs1_weight_address");
auto rs2_output_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_address").getValue().getZExtValue();
if (rs2_output_address < 0ULL || rs2_output_address > 18446744073709551615ULL || rs2_output_address % 1ULL) return emitOpError("invalid rs2_output_address");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {671088763ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_weight_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_output_address").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_loop_conv_ws_config_6 : Op<Machine, "loop_conv_ws_config_6"> {
  let summary = "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_6.compiler_use";
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_bias_address, UI64Attr:$rs2_input_address);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_bias_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_bias_address").getValue().getZExtValue();
if (rs1_bias_address < 0ULL || rs1_bias_address > 18446744073709551615ULL || rs1_bias_address % 1ULL) return emitOpError("invalid rs1_bias_address");
auto rs2_input_address = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_address").getValue().getZExtValue();
if (rs2_input_address < 0ULL || rs2_input_address > 18446744073709551615ULL || rs2_input_address % 1ULL) return emitOpError("invalid rs2_input_address");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {704643195ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_bias_address").getValue().getZExtValue() << 0), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs2_input_address").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_flush : Op<Machine, "flush"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_skip);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_skip = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_skip").getValue().getZExtValue();
if (rs1_skip < 0ULL || rs1_skip > 1ULL || rs1_skip % 1ULL) return emitOpError("invalid rs1_skip");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {234881147ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_skip").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_clkgate_en : Op<Machine, "clkgate_en"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_enable);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_enable = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_enable").getValue().getZExtValue();
if (rs1_enable < 0ULL || rs1_enable > 1ULL || rs1_enable % 1ULL) return emitOpError("invalid rs1_enable");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {738197627ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_enable").getValue().getZExtValue() << 0)}; } }];
  let hasVerifier = 1;
}
def Op_Inst_counter_op : Op<Machine, "counter_op"> {
  let arguments = (ins UI64Attr:$word_rd, UI64Attr:$word_xs2, UI64Attr:$word_xs1, UI64Attr:$word_xd, UI64Attr:$word_rs1, UI64Attr:$word_rs2, UI64Attr:$rs1_reset_counters, UI64Attr:$rs1_reset_snapshot, UI64Attr:$rs1_snapshot, UI64Attr:$rs1_configure, UI64Attr:$rs1_index, UI64Attr:$rs1_event, UI64Attr:$rs1_external);
  let extraClassDeclaration = [{ ::mlir::LogicalResult verifyFields(); llvm::SmallVector<uint64_t> encodeWords(); }];
  let extraClassDefinition = [{ ::mlir::LogicalResult $cppClass::verifyFields() {
auto word_rd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue();
if (word_rd < 0ULL || word_rd > 31ULL || word_rd % 1ULL) return emitOpError("invalid word_rd");
auto word_xs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue();
if (word_xs2 < 0ULL || word_xs2 > 1ULL || word_xs2 % 1ULL) return emitOpError("invalid word_xs2");
auto word_xs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue();
if (word_xs1 < 0ULL || word_xs1 > 1ULL || word_xs1 % 1ULL) return emitOpError("invalid word_xs1");
auto word_xd = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue();
if (word_xd < 0ULL || word_xd > 1ULL || word_xd % 1ULL) return emitOpError("invalid word_xd");
auto word_rs1 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue();
if (word_rs1 < 0ULL || word_rs1 > 31ULL || word_rs1 % 1ULL) return emitOpError("invalid word_rs1");
auto word_rs2 = (*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue();
if (word_rs2 < 0ULL || word_rs2 > 31ULL || word_rs2 % 1ULL) return emitOpError("invalid word_rs2");
auto rs1_reset_counters = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_reset_counters").getValue().getZExtValue();
if (rs1_reset_counters < 0ULL || rs1_reset_counters > 1ULL || rs1_reset_counters % 1ULL) return emitOpError("invalid rs1_reset_counters");
auto rs1_reset_snapshot = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_reset_snapshot").getValue().getZExtValue();
if (rs1_reset_snapshot < 0ULL || rs1_reset_snapshot > 1ULL || rs1_reset_snapshot % 1ULL) return emitOpError("invalid rs1_reset_snapshot");
auto rs1_snapshot = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_snapshot").getValue().getZExtValue();
if (rs1_snapshot < 0ULL || rs1_snapshot > 1ULL || rs1_snapshot % 1ULL) return emitOpError("invalid rs1_snapshot");
auto rs1_configure = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_configure").getValue().getZExtValue();
if (rs1_configure < 0ULL || rs1_configure > 1ULL || rs1_configure % 1ULL) return emitOpError("invalid rs1_configure");
auto rs1_index = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_index").getValue().getZExtValue();
if (rs1_index < 0ULL || rs1_index > 7ULL || rs1_index % 1ULL) return emitOpError("invalid rs1_index");
auto rs1_event = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_event").getValue().getZExtValue();
if (rs1_event < 0ULL || rs1_event > 63ULL || rs1_event % 1ULL) return emitOpError("invalid rs1_event");
auto rs1_external = (*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_external").getValue().getZExtValue();
if (rs1_external < 0ULL || rs1_external > 1ULL || rs1_external % 1ULL) return emitOpError("invalid rs1_external");
return ::mlir::success(); }
llvm::SmallVector<uint64_t> $cppClass::encodeWords() { return {4227858555ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rd").getValue().getZExtValue() << 7) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs2").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xs1").getValue().getZExtValue() << 13) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_xd").getValue().getZExtValue() << 14) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs1").getValue().getZExtValue() << 15) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("word_rs2").getValue().getZExtValue() << 20), 0ULL | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_reset_counters").getValue().getZExtValue() << 0) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_reset_snapshot").getValue().getZExtValue() << 1) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_snapshot").getValue().getZExtValue() << 2) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_configure").getValue().getZExtValue() << 3) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_index").getValue().getZExtValue() << 4) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_event").getValue().getZExtValue() << 12) | ((*this)->getAttrOfType<::mlir::IntegerAttr>("rs1_external").getValue().getZExtValue() << 31)}; } }];
  let hasVerifier = 1;
}
