"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<1x24x4x4xf32>, tensor<6x24x1x1xi8>, tensor<6xf32>, tensor<6xf32>, tensor<6x6x3x3xi8>, tensor<6xf32>, tensor<6xf32>, tensor<24x6x1x1xi8>, tensor<24xf32>, tensor<24xf32>) -> tensor<1x24x4x4xf32>}> ({
  ^bb0(%input: tensor<1x24x4x4xf32>, %reduce_weights: tensor<6x24x1x1xi8>, %reduce_scale: tensor<6xf32>, %reduce_bias: tensor<6xf32>, %spatial_weights: tensor<6x6x3x3xi8>, %spatial_scale: tensor<6xf32>, %spatial_bias: tensor<6xf32>, %expand_weights: tensor<24x6x1x1xi8>, %expand_scale: tensor<24xf32>, %expand_bias: tensor<24xf32>):
    %c1 = "arith.constant"() <{value = 3.125000e-02 : f32}> : () -> f32
    %s2 = "tensor.splat"(%c1) : (f32) -> tensor<f32>
    %c3 = "arith.constant"() <{value = 0 : i64}> : () -> i64
    %s4 = "tensor.splat"(%c3) : (i64) -> tensor<i64>
    %e5 = "tensor.empty"() : () -> tensor<f32>
    %v6 = "linalg.generic"(%s2, %e5) <{indexing_maps = [affine_map<() -> ()>, affine_map<() -> ()>], iterator_types = [], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a7: f32, %a8: f32):
      %one = "arith.constant"() <{value = 1.000000e+00 : f32}> : () -> f32
      %r = "arith.divf"(%one, %a7) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%r) : (f32) -> ()
    }) : (tensor<f32>, tensor<f32>) -> tensor<f32>
    %c9 = "arith.constant"() <{value = -1.280000e+02 : f32}> : () -> f32
    %c10 = "arith.constant"() <{value = 1.270000e+02 : f32}> : () -> f32
    %e11 = "tensor.empty"() : () -> tensor<1x24x4x4xi8>
    %v12 = "linalg.generic"(%input, %v6, %s4, %e11) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%a13: f32, %a14: f32, %a15: i64, %a16: i8):
      %m = "arith.mulf"(%a13, %a14) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_1 = "math.roundeven"(%m) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z = "arith.sitofp"(%a15) : (i64) -> f32
      %s = "arith.addf"(%r_1, %z) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo = "arith.maximumf"(%s, %c9) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi = "arith.minimumf"(%lo, %c10) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord = "arith.cmpf"(%hi, %hi) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c = "arith.select"(%ord, %hi, %nan) : (i1, f32, f32) -> f32
      %q = "arith.fptosi"(%c) : (f32) -> i8
      "linalg.yield"(%q) : (i8) -> ()
    }) : (tensor<1x24x4x4xf32>, tensor<f32>, tensor<i64>, tensor<1x24x4x4xi8>) -> tensor<1x24x4x4xi8>
    %e19 = "tensor.empty"() : () -> tensor<1x4x4x24xi8>
    %v20 = "linalg.transpose"(%v12, %e19) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%0: i8, %1: i8):
      "linalg.yield"(%0) : (i8) -> ()
    }) : (tensor<1x24x4x4xi8>, tensor<1x4x4x24xi8>) -> tensor<1x4x4x24xi8>
    %v21 = "tensor.collapse_shape"(%v20) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x24xi8>) -> tensor<384xi8>
    %v22 = "tensor.expand_shape"(%v21) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 24>}> : (tensor<384xi8>) -> tensor<16x24xi8>
    %e23 = "tensor.empty"() : () -> tensor<6x1x1x24xi8>
    %v24 = "linalg.transpose"(%reduce_weights, %e23) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%2: i8, %3: i8):
      "linalg.yield"(%2) : (i8) -> ()
    }) : (tensor<6x24x1x1xi8>, tensor<6x1x1x24xi8>) -> tensor<6x1x1x24xi8>
    %v25 = "tensor.collapse_shape"(%v24) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<6x1x1x24xi8>) -> tensor<144xi8>
    %v26 = "tensor.expand_shape"(%v25) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 6, 24>}> : (tensor<144xi8>) -> tensor<6x24xi8>
    %e27 = "tensor.empty"() : () -> tensor<24x6xi8>
    %v28 = "linalg.transpose"(%v26, %e27) <{permutation = array<i64: 1, 0>}> ({
    ^bb0(%4: i8, %5: i8):
      "linalg.yield"(%4) : (i8) -> ()
    }) : (tensor<6x24xi8>, tensor<24x6xi8>) -> tensor<24x6xi8>
    %v31 = "merlin_iface.dispatch"(%v22, %v28) ({
    ^bb0(%6: tensor<16x24xi8>, %7: tensor<24x6xi8>):
      %8 = "merlin_iface.matmul"(%6, %7) : (tensor<16x24xi8>, tensor<24x6xi8>) -> tensor<16x6xi32>
      %9 = "merlin_iface.commit"(%8) {epilogue = []} : (tensor<16x6xi32>) -> tensor<16x6xi32>
      "merlin_iface.yield"(%9) : (tensor<16x6xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op22"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<16x24xi8>, tensor<24x6xi8>) -> tensor<16x6xi32>
    %e35 = "tensor.empty"() : () -> tensor<16x6xf32>
    %v36 = "linalg.generic"(%v31, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a37: i32, %a38: f32):
      %f = "arith.sitofp"(%a37) : (i32) -> f32
      "linalg.yield"(%f) : (f32) -> ()
    }) : (tensor<16x6xi32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %c39 = "arith.constant"() <{value = 8.62010784e-05 : f32}> : () -> f32
    %s40 = "tensor.splat"(%c39) : (f32) -> tensor<16x6xf32>
    %v42 = "linalg.generic"(%v36, %s40, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a43: f32, %a44: f32, %a45: f32):
      %p = "arith.mulf"(%a43, %a44) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p) : (f32) -> ()
    }) : (tensor<16x6xf32>, tensor<16x6xf32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %v47 = "linalg.generic"(%v42, %reduce_scale, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a48: f32, %a49: f32, %a50: f32):
      %p_1 = "arith.mulf"(%a48, %a49) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_1) : (f32) -> ()
    }) : (tensor<16x6xf32>, tensor<6xf32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %v51 = "tensor.collapse_shape"(%v47) <{reassociation = [[0 : i64, 1 : i64]]}> : (tensor<16x6xf32>) -> tensor<96xf32>
    %v52 = "tensor.expand_shape"(%v51) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 4, 4, 6>}> : (tensor<96xf32>) -> tensor<1x4x4x6xf32>
    %e53 = "tensor.empty"() : () -> tensor<1x6x4x4xf32>
    %v54 = "linalg.transpose"(%v52, %e53) <{permutation = array<i64: 0, 3, 1, 2>}> ({
    ^bb0(%10: f32, %11: f32):
      "linalg.yield"(%10) : (f32) -> ()
    }) : (tensor<1x4x4x6xf32>, tensor<1x6x4x4xf32>) -> tensor<1x6x4x4xf32>
    %v55 = "tensor.expand_shape"(%reduce_bias) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 6, 1, 1>}> : (tensor<6xf32>) -> tensor<1x6x1x1xf32>
    %v57 = "linalg.generic"(%v54, %v55, %e53) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, 0, 0)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a58: f32, %a59: f32, %a60: f32):
      %s_1 = "arith.addf"(%a58, %a59) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%s_1) : (f32) -> ()
    }) : (tensor<1x6x4x4xf32>, tensor<1x6x1x1xf32>, tensor<1x6x4x4xf32>) -> tensor<1x6x4x4xf32>
    %e75 = "tensor.empty"() : () -> tensor<1x6x4x4xi8>
    %v76 = "linalg.generic"(%v57, %v6, %s4, %e75) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%12: f32, %13: f32, %14: i64, %15: i8):
      %zero = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %neg = "arith.cmpf"(%12, %zero) <{predicate = 4 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %r_2 = "arith.select"(%neg, %zero, %12) : (i1, f32, f32) -> f32
      %m_1 = "arith.mulf"(%r_2, %13) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_3 = "math.roundeven"(%m_1) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z_1 = "arith.sitofp"(%14) : (i64) -> f32
      %s_2 = "arith.addf"(%r_3, %z_1) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo_1 = "arith.maximumf"(%s_2, %c9) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi_1 = "arith.minimumf"(%lo_1, %c10) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord_1 = "arith.cmpf"(%hi_1, %hi_1) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan_1 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c_1 = "arith.select"(%ord_1, %hi_1, %nan_1) : (i1, f32, f32) -> f32
      %q_1 = "arith.fptosi"(%c_1) : (f32) -> i8
      "linalg.yield"(%q_1) : (i8) -> ()
    }) : (tensor<1x6x4x4xf32>, tensor<f32>, tensor<i64>, tensor<1x6x4x4xi8>) -> tensor<1x6x4x4xi8>
    %c81 = "arith.constant"() <{value = 0 : i8}> : () -> i8
    %s82 = "tensor.splat"(%c81) : (i8) -> tensor<1x6x6x6xi8>
    %v83 = "tensor.insert_slice"(%v76, %s82) <{static_offsets = array<i64: 0, 0, 1, 1>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 1, 0, 0, 0>}> : (tensor<1x6x4x4xi8>, tensor<1x6x6x6xi8>) -> tensor<1x6x6x6xi8>
    %v84 = "tensor.extract_slice"(%v83) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 6, 4, 6>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x6x6xi8>) -> tensor<1x6x4x6xi8>
    %v85 = "tensor.extract_slice"(%v84) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %e86 = "tensor.empty"() : () -> tensor<1x4x4x6xi8>
    %v87 = "linalg.transpose"(%v85, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%16: i8, %17: i8):
      "linalg.yield"(%16) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v88 = "tensor.collapse_shape"(%v87) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v89 = "tensor.expand_shape"(%v88) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v91 = "tensor.extract_slice"(%v84) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v93 = "linalg.transpose"(%v91, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%18: i8, %19: i8):
      "linalg.yield"(%18) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v94 = "tensor.collapse_shape"(%v93) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v95 = "tensor.expand_shape"(%v94) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v97 = "tensor.extract_slice"(%v84) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v99 = "linalg.transpose"(%v97, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%20: i8, %21: i8):
      "linalg.yield"(%20) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v100 = "tensor.collapse_shape"(%v99) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v101 = "tensor.expand_shape"(%v100) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v102 = "tensor.extract_slice"(%v83) <{static_offsets = array<i64: 0, 0, 1, 0>, static_sizes = array<i64: 1, 6, 4, 6>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x6x6xi8>) -> tensor<1x6x4x6xi8>
    %v103 = "tensor.extract_slice"(%v102) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v105 = "linalg.transpose"(%v103, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%22: i8, %23: i8):
      "linalg.yield"(%22) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v106 = "tensor.collapse_shape"(%v105) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v107 = "tensor.expand_shape"(%v106) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v109 = "tensor.extract_slice"(%v102) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v111 = "linalg.transpose"(%v109, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%24: i8, %25: i8):
      "linalg.yield"(%24) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v112 = "tensor.collapse_shape"(%v111) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v113 = "tensor.expand_shape"(%v112) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v115 = "tensor.extract_slice"(%v102) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v117 = "linalg.transpose"(%v115, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%26: i8, %27: i8):
      "linalg.yield"(%26) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v118 = "tensor.collapse_shape"(%v117) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v119 = "tensor.expand_shape"(%v118) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v120 = "tensor.extract_slice"(%v83) <{static_offsets = array<i64: 0, 0, 2, 0>, static_sizes = array<i64: 1, 6, 4, 6>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x6x6xi8>) -> tensor<1x6x4x6xi8>
    %v121 = "tensor.extract_slice"(%v120) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v123 = "linalg.transpose"(%v121, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%28: i8, %29: i8):
      "linalg.yield"(%28) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v124 = "tensor.collapse_shape"(%v123) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v125 = "tensor.expand_shape"(%v124) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v127 = "tensor.extract_slice"(%v120) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v129 = "linalg.transpose"(%v127, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%30: i8, %31: i8):
      "linalg.yield"(%30) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v130 = "tensor.collapse_shape"(%v129) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v131 = "tensor.expand_shape"(%v130) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v133 = "tensor.extract_slice"(%v120) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 6, 4, 4>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x6x4x6xi8>) -> tensor<1x6x4x4xi8>
    %v135 = "linalg.transpose"(%v133, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%32: i8, %33: i8):
      "linalg.yield"(%32) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v136 = "tensor.collapse_shape"(%v135) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v137 = "tensor.expand_shape"(%v136) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %v138 = "tensor.concat"(%v89, %v95, %v101, %v107, %v113, %v119, %v125, %v131, %v137) <{dim = 1 : i64}> : (tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>, tensor<16x6xi8>) -> tensor<16x54xi8>
    %e139 = "tensor.empty"() : () -> tensor<6x3x3x6xi8>
    %v140 = "linalg.transpose"(%spatial_weights, %e139) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%34: i8, %35: i8):
      "linalg.yield"(%34) : (i8) -> ()
    }) : (tensor<6x6x3x3xi8>, tensor<6x3x3x6xi8>) -> tensor<6x3x3x6xi8>
    %v141 = "tensor.collapse_shape"(%v140) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<6x3x3x6xi8>) -> tensor<324xi8>
    %v142 = "tensor.expand_shape"(%v141) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 6, 54>}> : (tensor<324xi8>) -> tensor<6x54xi8>
    %e143 = "tensor.empty"() : () -> tensor<54x6xi8>
    %v144 = "linalg.transpose"(%v142, %e143) <{permutation = array<i64: 1, 0>}> ({
    ^bb0(%36: i8, %37: i8):
      "linalg.yield"(%36) : (i8) -> ()
    }) : (tensor<6x54xi8>, tensor<54x6xi8>) -> tensor<54x6xi8>
    %v147 = "merlin_iface.dispatch"(%v138, %v144) ({
    ^bb0(%38: tensor<16x54xi8>, %39: tensor<54x6xi8>):
      %40 = "merlin_iface.matmul"(%38, %39) : (tensor<16x54xi8>, tensor<54x6xi8>) -> tensor<16x6xi32>
      %41 = "merlin_iface.commit"(%40) {epilogue = []} : (tensor<16x6xi32>) -> tensor<16x6xi32>
      "merlin_iface.yield"(%41) : (tensor<16x6xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op87"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<16x54xi8>, tensor<54x6xi8>) -> tensor<16x6xi32>
    %v152 = "linalg.generic"(%v147, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a153: i32, %a154: f32):
      %f_1 = "arith.sitofp"(%a153) : (i32) -> f32
      "linalg.yield"(%f_1) : (f32) -> ()
    }) : (tensor<16x6xi32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %c155 = "arith.constant"() <{value = 5.74673832e-05 : f32}> : () -> f32
    %s156 = "tensor.splat"(%c155) : (f32) -> tensor<16x6xf32>
    %v158 = "linalg.generic"(%v152, %s156, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a159: f32, %a160: f32, %a161: f32):
      %p_2 = "arith.mulf"(%a159, %a160) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_2) : (f32) -> ()
    }) : (tensor<16x6xf32>, tensor<16x6xf32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %v163 = "linalg.generic"(%v158, %spatial_scale, %e35) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a164: f32, %a165: f32, %a166: f32):
      %p_3 = "arith.mulf"(%a164, %a165) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_3) : (f32) -> ()
    }) : (tensor<16x6xf32>, tensor<6xf32>, tensor<16x6xf32>) -> tensor<16x6xf32>
    %v167 = "tensor.collapse_shape"(%v163) <{reassociation = [[0 : i64, 1 : i64]]}> : (tensor<16x6xf32>) -> tensor<96xf32>
    %v168 = "tensor.expand_shape"(%v167) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 4, 4, 6>}> : (tensor<96xf32>) -> tensor<1x4x4x6xf32>
    %v170 = "linalg.transpose"(%v168, %e53) <{permutation = array<i64: 0, 3, 1, 2>}> ({
    ^bb0(%42: f32, %43: f32):
      "linalg.yield"(%42) : (f32) -> ()
    }) : (tensor<1x4x4x6xf32>, tensor<1x6x4x4xf32>) -> tensor<1x6x4x4xf32>
    %v171 = "tensor.expand_shape"(%spatial_bias) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 6, 1, 1>}> : (tensor<6xf32>) -> tensor<1x6x1x1xf32>
    %v173 = "linalg.generic"(%v170, %v171, %e53) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, 0, 0)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a174: f32, %a175: f32, %a176: f32):
      %s_3 = "arith.addf"(%a174, %a175) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%s_3) : (f32) -> ()
    }) : (tensor<1x6x4x4xf32>, tensor<1x6x1x1xf32>, tensor<1x6x4x4xf32>) -> tensor<1x6x4x4xf32>
    %v192 = "linalg.generic"(%v173, %v6, %s4, %e75) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%44: f32, %45: f32, %46: i64, %47: i8):
      %zero_1 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %neg_1 = "arith.cmpf"(%44, %zero_1) <{predicate = 4 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %r_4 = "arith.select"(%neg_1, %zero_1, %44) : (i1, f32, f32) -> f32
      %m_2 = "arith.mulf"(%r_4, %45) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_5 = "math.roundeven"(%m_2) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z_2 = "arith.sitofp"(%46) : (i64) -> f32
      %s_4 = "arith.addf"(%r_5, %z_2) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo_2 = "arith.maximumf"(%s_4, %c9) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi_2 = "arith.minimumf"(%lo_2, %c10) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord_2 = "arith.cmpf"(%hi_2, %hi_2) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan_2 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c_2 = "arith.select"(%ord_2, %hi_2, %nan_2) : (i1, f32, f32) -> f32
      %q_2 = "arith.fptosi"(%c_2) : (f32) -> i8
      "linalg.yield"(%q_2) : (i8) -> ()
    }) : (tensor<1x6x4x4xf32>, tensor<f32>, tensor<i64>, tensor<1x6x4x4xi8>) -> tensor<1x6x4x4xi8>
    %v200 = "linalg.transpose"(%v192, %e86) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%48: i8, %49: i8):
      "linalg.yield"(%48) : (i8) -> ()
    }) : (tensor<1x6x4x4xi8>, tensor<1x4x4x6xi8>) -> tensor<1x4x4x6xi8>
    %v201 = "tensor.collapse_shape"(%v200) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x4x4x6xi8>) -> tensor<96xi8>
    %v202 = "tensor.expand_shape"(%v201) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 16, 6>}> : (tensor<96xi8>) -> tensor<16x6xi8>
    %e203 = "tensor.empty"() : () -> tensor<24x1x1x6xi8>
    %v204 = "linalg.transpose"(%expand_weights, %e203) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%50: i8, %51: i8):
      "linalg.yield"(%50) : (i8) -> ()
    }) : (tensor<24x6x1x1xi8>, tensor<24x1x1x6xi8>) -> tensor<24x1x1x6xi8>
    %v205 = "tensor.collapse_shape"(%v204) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<24x1x1x6xi8>) -> tensor<144xi8>
    %v206 = "tensor.expand_shape"(%v205) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 24, 6>}> : (tensor<144xi8>) -> tensor<24x6xi8>
    %e207 = "tensor.empty"() : () -> tensor<6x24xi8>
    %v208 = "linalg.transpose"(%v206, %e207) <{permutation = array<i64: 1, 0>}> ({
    ^bb0(%52: i8, %53: i8):
      "linalg.yield"(%52) : (i8) -> ()
    }) : (tensor<24x6xi8>, tensor<6x24xi8>) -> tensor<6x24xi8>
    %v211 = "merlin_iface.dispatch"(%v202, %v208) ({
    ^bb0(%54: tensor<16x6xi8>, %55: tensor<6x24xi8>):
      %56 = "merlin_iface.matmul"(%54, %55) : (tensor<16x6xi8>, tensor<6x24xi8>) -> tensor<16x24xi32>
      %57 = "merlin_iface.commit"(%56) {epilogue = []} : (tensor<16x24xi32>) -> tensor<16x24xi32>
      "merlin_iface.yield"(%57) : (tensor<16x24xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op109"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<16x6xi8>, tensor<6x24xi8>) -> tensor<16x24xi32>
    %e215 = "tensor.empty"() : () -> tensor<16x24xf32>
    %v216 = "linalg.generic"(%v211, %e215) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a217: i32, %a218: f32):
      %f_2 = "arith.sitofp"(%a217) : (i32) -> f32
      "linalg.yield"(%f_2) : (f32) -> ()
    }) : (tensor<16x24xi32>, tensor<16x24xf32>) -> tensor<16x24xf32>
    %c219 = "arith.constant"() <{value = 0.000172402157 : f32}> : () -> f32
    %s220 = "tensor.splat"(%c219) : (f32) -> tensor<16x24xf32>
    %v222 = "linalg.generic"(%v216, %s220, %e215) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a223: f32, %a224: f32, %a225: f32):
      %p_4 = "arith.mulf"(%a223, %a224) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_4) : (f32) -> ()
    }) : (tensor<16x24xf32>, tensor<16x24xf32>, tensor<16x24xf32>) -> tensor<16x24xf32>
    %v227 = "linalg.generic"(%v222, %expand_scale, %e215) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a228: f32, %a229: f32, %a230: f32):
      %p_5 = "arith.mulf"(%a228, %a229) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_5) : (f32) -> ()
    }) : (tensor<16x24xf32>, tensor<24xf32>, tensor<16x24xf32>) -> tensor<16x24xf32>
    %v231 = "tensor.collapse_shape"(%v227) <{reassociation = [[0 : i64, 1 : i64]]}> : (tensor<16x24xf32>) -> tensor<384xf32>
    %v232 = "tensor.expand_shape"(%v231) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 4, 4, 24>}> : (tensor<384xf32>) -> tensor<1x4x4x24xf32>
    %e233 = "tensor.empty"() : () -> tensor<1x24x4x4xf32>
    %v234 = "linalg.transpose"(%v232, %e233) <{permutation = array<i64: 0, 3, 1, 2>}> ({
    ^bb0(%58: f32, %59: f32):
      "linalg.yield"(%58) : (f32) -> ()
    }) : (tensor<1x4x4x24xf32>, tensor<1x24x4x4xf32>) -> tensor<1x24x4x4xf32>
    %v235 = "tensor.expand_shape"(%expand_bias) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 24, 1, 1>}> : (tensor<24xf32>) -> tensor<1x24x1x1xf32>
    %v237 = "linalg.generic"(%v234, %v235, %e233) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, 0, 0)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a238: f32, %a239: f32, %a240: f32):
      %s_5 = "arith.addf"(%a238, %a239) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%s_5) : (f32) -> ()
    }) : (tensor<1x24x4x4xf32>, tensor<1x24x1x1xf32>, tensor<1x24x4x4xf32>) -> tensor<1x24x4x4xf32>
    %v247 = "linalg.generic"(%v237, %input, %e233) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%60: f32, %61: f32, %62: f32):
      %s_6 = "arith.addf"(%60, %61) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %zero_2 = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %neg_2 = "arith.cmpf"(%s_6, %zero_2) <{predicate = 4 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %r_6 = "arith.select"(%neg_2, %zero_2, %s_6) : (i1, f32, f32) -> f32
      "linalg.yield"(%r_6) : (f32) -> ()
    }) : (tensor<1x24x4x4xf32>, tensor<1x24x4x4xf32>, tensor<1x24x4x4xf32>) -> tensor<1x24x4x4xf32>
    "func.return"(%v247) : (tensor<1x24x4x4xf32>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "block_0_24x6x24x4x4x1xi", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()