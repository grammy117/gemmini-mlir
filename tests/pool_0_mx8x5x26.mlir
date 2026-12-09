"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<1x8x5x26xf32>) -> tensor<1x8x3x13xi8>}> ({
  ^bb0(%input: tensor<1x8x5x26xf32>):
    %c1 = "arith.constant"() <{value = 0xff800000 : f32}> : () -> f32
    %s2 = "tensor.splat"(%c1) : (f32) -> tensor<1x8x7x28xf32>
    %v3 = "tensor.insert_slice"(%input, %s2) <{static_offsets = array<i64: 0, 0, 1, 1>, static_sizes = array<i64: 1, 8, 5, 26>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 1, 0, 0, 0>}> : (tensor<1x8x5x26xf32>, tensor<1x8x7x28xf32>) -> tensor<1x8x7x28xf32>
    %s5 = "tensor.splat"(%c1) : (f32) -> tensor<1x8x3x13xf32>
    %e6 = "tensor.empty"() : () -> tensor<3x3xf32>
    %v7 = "linalg.generic"(%v3, %e6, %s5) <{indexing_maps = [affine_map<(d0, d1, d2, d3, d4, d5) -> (d0, d1, ((d2 * 2) + d4), ((d3 * 2) + d5))>, affine_map<(d0, d1, d2, d3, d4, d5) -> (d4, d5)>, affine_map<(d0, d1, d2, d3, d4, d5) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<reduction>, #linalg.iterator_type<reduction>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a8: f32, %a9: f32, %a10: f32):
      %nan = "arith.cmpf"(%a8, %a8) <{predicate = 14 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %gt = "arith.cmpf"(%a8, %a10) <{predicate = 2 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %take = "arith.ori"(%nan, %gt) : (i1, i1) -> i1
      %m = "arith.select"(%take, %a8, %a10) : (i1, f32, f32) -> f32
      "linalg.yield"(%m) : (f32) -> ()
    }) : (tensor<1x8x7x28xf32>, tensor<3x3xf32>, tensor<1x8x3x13xf32>) -> tensor<1x8x3x13xf32>
    %c11 = "arith.constant"() <{value = 3.125000e-02 : f32}> : () -> f32
    %s12 = "tensor.splat"(%c11) : (f32) -> tensor<f32>
    %c13 = "arith.constant"() <{value = 0 : i64}> : () -> i64
    %s14 = "tensor.splat"(%c13) : (i64) -> tensor<i64>
    %c19 = "arith.constant"() <{value = -1.280000e+02 : f32}> : () -> f32
    %c20 = "arith.constant"() <{value = 1.270000e+02 : f32}> : () -> f32
    %e21 = "tensor.empty"() : () -> tensor<1x8x3x13xi8>
    %v22 = "linalg.generic"(%v7, %s12, %s14, %e21) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%0: f32, %1: f32, %2: i64, %3: i8):
      %one = "arith.constant"() <{value = 1.000000e+00 : f32}> : () -> f32
      %r = "arith.divf"(%one, %1) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %m_1 = "arith.mulf"(%0, %r) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_1 = "math.roundeven"(%m_1) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z = "arith.sitofp"(%2) : (i64) -> f32
      %s = "arith.addf"(%r_1, %z) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo = "arith.maximumf"(%s, %c19) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi = "arith.minimumf"(%lo, %c20) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord = "arith.cmpf"(%hi, %hi) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan_1 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c = "arith.select"(%ord, %hi, %nan_1) : (i1, f32, f32) -> f32
      %q = "arith.fptosi"(%c) : (f32) -> i8
      "linalg.yield"(%q) : (i8) -> ()
    }) : (tensor<1x8x3x13xf32>, tensor<f32>, tensor<i64>, tensor<1x8x3x13xi8>) -> tensor<1x8x3x13xi8>
    "func.return"(%v22) : (tensor<1x8x3x13xi8>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "pool_0_mx8x5x26", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()