"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<1x2xf32>, tensor<21x2xi8>, tensor<21xf32>, tensor<21xf32>) -> tensor<1x21xf32>}> ({
  ^bb0(%features: tensor<1x2xf32>, %weights: tensor<21x2xi8>, %scale: tensor<21xf32>, %bias: tensor<21xf32>):
    %c1 = "arith.constant"() <{value = 3.125000e-02 : f32}> : () -> f32
    %s2 = "tensor.splat"(%c1) : (f32) -> tensor<f32>
    %c3 = "arith.constant"() <{value = 0 : i64}> : () -> i64
    %s4 = "tensor.splat"(%c3) : (i64) -> tensor<i64>
    %c9 = "arith.constant"() <{value = -1.280000e+02 : f32}> : () -> f32
    %c10 = "arith.constant"() <{value = 1.270000e+02 : f32}> : () -> f32
    %e11 = "tensor.empty"() : () -> tensor<1x2xi8>
    %v12 = "linalg.generic"(%features, %s2, %s4, %e11) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> ()>, affine_map<(d0, d1) -> ()>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%0: f32, %1: f32, %2: i64, %3: i8):
      %one = "arith.constant"() <{value = 1.000000e+00 : f32}> : () -> f32
      %r = "arith.divf"(%one, %1) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %m = "arith.mulf"(%0, %r) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_1 = "math.roundeven"(%m) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z = "arith.sitofp"(%2) : (i64) -> f32
      %s = "arith.addf"(%r_1, %z) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo = "arith.maximumf"(%s, %c9) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi = "arith.minimumf"(%lo, %c10) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord = "arith.cmpf"(%hi, %hi) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c = "arith.select"(%ord, %hi, %nan) : (i1, f32, f32) -> f32
      %q = "arith.fptosi"(%c) : (f32) -> i8
      "linalg.yield"(%q) : (i8) -> ()
    }) : (tensor<1x2xf32>, tensor<f32>, tensor<i64>, tensor<1x2xi8>) -> tensor<1x2xi8>
    %e17 = "tensor.empty"() : () -> tensor<2x21xi8>
    %v18 = "linalg.transpose"(%weights, %e17) <{permutation = array<i64: 1, 0>}> ({
    ^bb0(%4: i8, %5: i8):
      "linalg.yield"(%4) : (i8) -> ()
    }) : (tensor<21x2xi8>, tensor<2x21xi8>) -> tensor<2x21xi8>
    %v21 = "merlin_iface.dispatch"(%v12, %v18) ({
    ^bb0(%6: tensor<1x2xi8>, %7: tensor<2x21xi8>):
      %8 = "merlin_iface.matmul"(%6, %7) : (tensor<1x2xi8>, tensor<2x21xi8>) -> tensor<1x21xi32>
      %9 = "merlin_iface.commit"(%8) {epilogue = []} : (tensor<1x21xi32>) -> tensor<1x21xi32>
      "merlin_iface.yield"(%9) : (tensor<1x21xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op12"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<1x2xi8>, tensor<2x21xi8>) -> tensor<1x21xi32>
    %e25 = "tensor.empty"() : () -> tensor<1x21xf32>
    %v26 = "linalg.generic"(%v21, %e25) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a27: i32, %a28: f32):
      %f = "arith.sitofp"(%a27) : (i32) -> f32
      "linalg.yield"(%f) : (f32) -> ()
    }) : (tensor<1x21xi32>, tensor<1x21xf32>) -> tensor<1x21xf32>
    %c29 = "arith.constant"() <{value = 0.000298609288 : f32}> : () -> f32
    %s30 = "tensor.splat"(%c29) : (f32) -> tensor<1x21xf32>
    %v32 = "linalg.generic"(%v26, %s30, %e25) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a33: f32, %a34: f32, %a35: f32):
      %p = "arith.mulf"(%a33, %a34) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p) : (f32) -> ()
    }) : (tensor<1x21xf32>, tensor<1x21xf32>, tensor<1x21xf32>) -> tensor<1x21xf32>
    %v37 = "linalg.generic"(%v32, %scale, %e25) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a38: f32, %a39: f32, %a40: f32):
      %p_1 = "arith.mulf"(%a38, %a39) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_1) : (f32) -> ()
    }) : (tensor<1x21xf32>, tensor<21xf32>, tensor<1x21xf32>) -> tensor<1x21xf32>
    %v42 = "linalg.generic"(%v37, %bias, %e25) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a43: f32, %a44: f32, %a45: f32):
      %s_1 = "arith.addf"(%a43, %a44) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%s_1) : (f32) -> ()
    }) : (tensor<1x21xf32>, tensor<21xf32>, tensor<1x21xf32>) -> tensor<1x21xf32>
    "func.return"(%v42) : (tensor<1x21xf32>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "fc_0_2x21", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()