"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<1x25x3x3xf32>) -> tensor<1x25xi8>}> ({
  ^bb0(%input: tensor<1x25x3x3xf32>):
    %c1 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
    %s2 = "tensor.splat"(%c1) : (f32) -> tensor<1x25xf32>
    %v3 = "linalg.reduce"(%input, %s2) <{dimensions = array<i64: 2, 3>}> ({
    ^bb0(%in: f32, %acc: f32):
      %sum = "arith.addf"(%in, %acc) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%sum) : (f32) -> ()
    }) : (tensor<1x25x3x3xf32>, tensor<1x25xf32>) -> tensor<1x25xf32>
    %c4 = "arith.constant"() <{value = 9.000000e+00 : f32}> : () -> f32
    %s5 = "tensor.splat"(%c4) : (f32) -> tensor<1x25xf32>
    %c11 = "arith.constant"() <{value = 3.125000e-02 : f32}> : () -> f32
    %s12 = "tensor.splat"(%c11) : (f32) -> tensor<f32>
    %c13 = "arith.constant"() <{value = 0 : i64}> : () -> i64
    %s14 = "tensor.splat"(%c13) : (i64) -> tensor<i64>
    %c19 = "arith.constant"() <{value = -1.280000e+02 : f32}> : () -> f32
    %c20 = "arith.constant"() <{value = 1.270000e+02 : f32}> : () -> f32
    %e21 = "tensor.empty"() : () -> tensor<1x25xi8>
    %v22 = "linalg.generic"(%v3, %s5, %s12, %s14, %e21) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> ()>, affine_map<(d0, d1) -> ()>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 4, 1>}> ({
    ^bb0(%0: f32, %1: f32, %2: f32, %3: i64, %4: i8):
      %one = "arith.constant"() <{value = 1.000000e+00 : f32}> : () -> f32
      %r = "arith.divf"(%one, %2) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %q = "arith.divf"(%0, %1) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %m = "arith.mulf"(%q, %r) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_1 = "math.roundeven"(%m) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z = "arith.sitofp"(%3) : (i64) -> f32
      %s = "arith.addf"(%r_1, %z) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo = "arith.maximumf"(%s, %c19) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi = "arith.minimumf"(%lo, %c20) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord = "arith.cmpf"(%hi, %hi) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c = "arith.select"(%ord, %hi, %nan) : (i1, f32, f32) -> f32
      %q_1 = "arith.fptosi"(%c) : (f32) -> i8
      "linalg.yield"(%q_1) : (i8) -> ()
    }) : (tensor<1x25xf32>, tensor<1x25xf32>, tensor<f32>, tensor<i64>, tensor<1x25xi8>) -> tensor<1x25xi8>
    "func.return"(%v22) : (tensor<1x25xi8>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "pool_0_ax25x3x3", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()