"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<2x21xi8>, tensor<21x26xi8>, tensor<26x21xi8>) -> (tensor<2x26xi32>, tensor<2x21xi32>)}> ({
  ^bb0(%lhs: tensor<2x21xi8>, %rhs: tensor<21x26xi8>, %weights: tensor<26x21xi8>):
    %result = "merlin_iface.dispatch"(%lhs, %rhs) ({
    ^bb0(%0: tensor<2x21xi8>, %1: tensor<21x26xi8>):
      %2 = "merlin_iface.matmul"(%0, %1) : (tensor<2x21xi8>, tensor<21x26xi8>) -> tensor<2x26xi32>
      %3 = "merlin_iface.commit"(%2) {epilogue = []} : (tensor<2x26xi32>) -> tensor<2x26xi32>
      "merlin_iface.yield"(%3) : (tensor<2x26xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op3"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<2x21xi8>, tensor<21x26xi8>) -> tensor<2x26xi32>
    %lower = "arith.constant"() <{value = -128 : i32}> : () -> i32
    %upper = "arith.constant"() <{value = 127 : i32}> : () -> i32
    %buffer = "tensor.empty"() : () -> tensor<2x26xi8>
    %narrow = "linalg.generic"(%result, %buffer) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%value: i32, %unused: i8):
      %low = "arith.maxsi"(%value, %lower) : (i32, i32) -> i32
      %clamped = "arith.minsi"(%low, %upper) : (i32, i32) -> i32
      %byte = "arith.trunci"(%clamped) : (i32) -> i8
      "linalg.yield"(%byte) : (i8) -> ()
    }) : (tensor<2x26xi32>, tensor<2x26xi8>) -> tensor<2x26xi8>
    %result_second = "merlin_iface.dispatch"(%narrow, %weights) ({
    ^bb0(%4: tensor<2x26xi8>, %5: tensor<26x21xi8>):
      %6 = "merlin_iface.matmul"(%4, %5) : (tensor<2x26xi8>, tensor<26x21xi8>) -> tensor<2x21xi32>
      %7 = "merlin_iface.commit"(%6) {epilogue = []} : (tensor<2x21xi32>) -> tensor<2x21xi32>
      "merlin_iface.yield"(%7) : (tensor<2x21xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op10"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<2x26xi8>, tensor<26x21xi8>) -> tensor<2x21xi32>
    "func.return"(%result, %result_second) : (tensor<2x26xi32>, tensor<2x21xi32>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "matmul_chain_0_2x21x26", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()