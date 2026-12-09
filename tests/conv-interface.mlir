"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<1x2x2x120xi8>, tensor<8x2x5x5xi8>, tensor<8xf32>, tensor<8xf32>) -> tensor<1x8x1x60xi8>}> ({
  ^bb0(%input: tensor<1x2x2x120xi8>, %weights: tensor<8x2x5x5xi8>, %scale: tensor<8xf32>, %bias: tensor<8xf32>):
    %c1 = "arith.constant"() <{value = 0 : i8}> : () -> i8
    %s2 = "tensor.splat"(%c1) : (i8) -> tensor<1x2x6x124xi8>
    %v3 = "tensor.insert_slice"(%input, %s2) <{static_offsets = array<i64: 0, 0, 2, 2>, static_sizes = array<i64: 1, 2, 2, 120>, static_strides = array<i64: 1, 1, 1, 1>, operandSegmentSizes = array<i32: 1, 1, 0, 0, 0>}> : (tensor<1x2x2x120xi8>, tensor<1x2x6x124xi8>) -> tensor<1x2x6x124xi8>
    %v4 = "tensor.extract_slice"(%v3) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 124>, static_strides = array<i64: 1, 1, 2, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x6x124xi8>) -> tensor<1x2x1x124xi8>
    %v5 = "tensor.extract_slice"(%v4) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %e6 = "tensor.empty"() : () -> tensor<1x1x60x2xi8>
    %v7 = "linalg.transpose"(%v5, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%0: i8, %1: i8):
      "linalg.yield"(%0) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v8 = "tensor.collapse_shape"(%v7) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v9 = "tensor.expand_shape"(%v8) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v11 = "tensor.extract_slice"(%v4) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v13 = "linalg.transpose"(%v11, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%2: i8, %3: i8):
      "linalg.yield"(%2) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v14 = "tensor.collapse_shape"(%v13) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v15 = "tensor.expand_shape"(%v14) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v17 = "tensor.extract_slice"(%v4) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v19 = "linalg.transpose"(%v17, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%4: i8, %5: i8):
      "linalg.yield"(%4) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v20 = "tensor.collapse_shape"(%v19) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v21 = "tensor.expand_shape"(%v20) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v23 = "tensor.extract_slice"(%v4) <{static_offsets = array<i64: 0, 0, 0, 3>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v25 = "linalg.transpose"(%v23, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%6: i8, %7: i8):
      "linalg.yield"(%6) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v26 = "tensor.collapse_shape"(%v25) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v27 = "tensor.expand_shape"(%v26) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v29 = "tensor.extract_slice"(%v4) <{static_offsets = array<i64: 0, 0, 0, 4>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v31 = "linalg.transpose"(%v29, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%8: i8, %9: i8):
      "linalg.yield"(%8) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v32 = "tensor.collapse_shape"(%v31) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v33 = "tensor.expand_shape"(%v32) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v34 = "tensor.extract_slice"(%v3) <{static_offsets = array<i64: 0, 0, 1, 0>, static_sizes = array<i64: 1, 2, 1, 124>, static_strides = array<i64: 1, 1, 2, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x6x124xi8>) -> tensor<1x2x1x124xi8>
    %v35 = "tensor.extract_slice"(%v34) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v37 = "linalg.transpose"(%v35, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%10: i8, %11: i8):
      "linalg.yield"(%10) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v38 = "tensor.collapse_shape"(%v37) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v39 = "tensor.expand_shape"(%v38) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v41 = "tensor.extract_slice"(%v34) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v43 = "linalg.transpose"(%v41, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%12: i8, %13: i8):
      "linalg.yield"(%12) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v44 = "tensor.collapse_shape"(%v43) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v45 = "tensor.expand_shape"(%v44) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v47 = "tensor.extract_slice"(%v34) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v49 = "linalg.transpose"(%v47, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%14: i8, %15: i8):
      "linalg.yield"(%14) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v50 = "tensor.collapse_shape"(%v49) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v51 = "tensor.expand_shape"(%v50) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v53 = "tensor.extract_slice"(%v34) <{static_offsets = array<i64: 0, 0, 0, 3>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v55 = "linalg.transpose"(%v53, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%16: i8, %17: i8):
      "linalg.yield"(%16) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v56 = "tensor.collapse_shape"(%v55) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v57 = "tensor.expand_shape"(%v56) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v59 = "tensor.extract_slice"(%v34) <{static_offsets = array<i64: 0, 0, 0, 4>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v61 = "linalg.transpose"(%v59, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%18: i8, %19: i8):
      "linalg.yield"(%18) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v62 = "tensor.collapse_shape"(%v61) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v63 = "tensor.expand_shape"(%v62) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v64 = "tensor.extract_slice"(%v3) <{static_offsets = array<i64: 0, 0, 2, 0>, static_sizes = array<i64: 1, 2, 1, 124>, static_strides = array<i64: 1, 1, 2, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x6x124xi8>) -> tensor<1x2x1x124xi8>
    %v65 = "tensor.extract_slice"(%v64) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v67 = "linalg.transpose"(%v65, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%20: i8, %21: i8):
      "linalg.yield"(%20) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v68 = "tensor.collapse_shape"(%v67) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v69 = "tensor.expand_shape"(%v68) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v71 = "tensor.extract_slice"(%v64) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v73 = "linalg.transpose"(%v71, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%22: i8, %23: i8):
      "linalg.yield"(%22) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v74 = "tensor.collapse_shape"(%v73) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v75 = "tensor.expand_shape"(%v74) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v77 = "tensor.extract_slice"(%v64) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v79 = "linalg.transpose"(%v77, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%24: i8, %25: i8):
      "linalg.yield"(%24) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v80 = "tensor.collapse_shape"(%v79) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v81 = "tensor.expand_shape"(%v80) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v83 = "tensor.extract_slice"(%v64) <{static_offsets = array<i64: 0, 0, 0, 3>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v85 = "linalg.transpose"(%v83, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%26: i8, %27: i8):
      "linalg.yield"(%26) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v86 = "tensor.collapse_shape"(%v85) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v87 = "tensor.expand_shape"(%v86) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v89 = "tensor.extract_slice"(%v64) <{static_offsets = array<i64: 0, 0, 0, 4>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v91 = "linalg.transpose"(%v89, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%28: i8, %29: i8):
      "linalg.yield"(%28) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v92 = "tensor.collapse_shape"(%v91) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v93 = "tensor.expand_shape"(%v92) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v94 = "tensor.extract_slice"(%v3) <{static_offsets = array<i64: 0, 0, 3, 0>, static_sizes = array<i64: 1, 2, 1, 124>, static_strides = array<i64: 1, 1, 2, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x6x124xi8>) -> tensor<1x2x1x124xi8>
    %v95 = "tensor.extract_slice"(%v94) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v97 = "linalg.transpose"(%v95, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%30: i8, %31: i8):
      "linalg.yield"(%30) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v98 = "tensor.collapse_shape"(%v97) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v99 = "tensor.expand_shape"(%v98) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v101 = "tensor.extract_slice"(%v94) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v103 = "linalg.transpose"(%v101, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%32: i8, %33: i8):
      "linalg.yield"(%32) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v104 = "tensor.collapse_shape"(%v103) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v105 = "tensor.expand_shape"(%v104) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v107 = "tensor.extract_slice"(%v94) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v109 = "linalg.transpose"(%v107, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%34: i8, %35: i8):
      "linalg.yield"(%34) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v110 = "tensor.collapse_shape"(%v109) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v111 = "tensor.expand_shape"(%v110) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v113 = "tensor.extract_slice"(%v94) <{static_offsets = array<i64: 0, 0, 0, 3>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v115 = "linalg.transpose"(%v113, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%36: i8, %37: i8):
      "linalg.yield"(%36) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v116 = "tensor.collapse_shape"(%v115) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v117 = "tensor.expand_shape"(%v116) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v119 = "tensor.extract_slice"(%v94) <{static_offsets = array<i64: 0, 0, 0, 4>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v121 = "linalg.transpose"(%v119, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%38: i8, %39: i8):
      "linalg.yield"(%38) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v122 = "tensor.collapse_shape"(%v121) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v123 = "tensor.expand_shape"(%v122) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v124 = "tensor.extract_slice"(%v3) <{static_offsets = array<i64: 0, 0, 4, 0>, static_sizes = array<i64: 1, 2, 1, 124>, static_strides = array<i64: 1, 1, 2, 1>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x6x124xi8>) -> tensor<1x2x1x124xi8>
    %v125 = "tensor.extract_slice"(%v124) <{static_offsets = array<i64: 0, 0, 0, 0>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v127 = "linalg.transpose"(%v125, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%40: i8, %41: i8):
      "linalg.yield"(%40) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v128 = "tensor.collapse_shape"(%v127) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v129 = "tensor.expand_shape"(%v128) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v131 = "tensor.extract_slice"(%v124) <{static_offsets = array<i64: 0, 0, 0, 1>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v133 = "linalg.transpose"(%v131, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%42: i8, %43: i8):
      "linalg.yield"(%42) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v134 = "tensor.collapse_shape"(%v133) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v135 = "tensor.expand_shape"(%v134) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v137 = "tensor.extract_slice"(%v124) <{static_offsets = array<i64: 0, 0, 0, 2>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v139 = "linalg.transpose"(%v137, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%44: i8, %45: i8):
      "linalg.yield"(%44) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v140 = "tensor.collapse_shape"(%v139) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v141 = "tensor.expand_shape"(%v140) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v143 = "tensor.extract_slice"(%v124) <{static_offsets = array<i64: 0, 0, 0, 3>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v145 = "linalg.transpose"(%v143, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%46: i8, %47: i8):
      "linalg.yield"(%46) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v146 = "tensor.collapse_shape"(%v145) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v147 = "tensor.expand_shape"(%v146) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v149 = "tensor.extract_slice"(%v124) <{static_offsets = array<i64: 0, 0, 0, 4>, static_sizes = array<i64: 1, 2, 1, 60>, static_strides = array<i64: 1, 1, 1, 2>, operandSegmentSizes = array<i32: 1, 0, 0, 0>}> : (tensor<1x2x1x124xi8>) -> tensor<1x2x1x60xi8>
    %v151 = "linalg.transpose"(%v149, %e6) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%48: i8, %49: i8):
      "linalg.yield"(%48) : (i8) -> ()
    }) : (tensor<1x2x1x60xi8>, tensor<1x1x60x2xi8>) -> tensor<1x1x60x2xi8>
    %v152 = "tensor.collapse_shape"(%v151) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<1x1x60x2xi8>) -> tensor<120xi8>
    %v153 = "tensor.expand_shape"(%v152) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 60, 2>}> : (tensor<120xi8>) -> tensor<60x2xi8>
    %v154 = "tensor.concat"(%v9, %v15, %v21, %v27, %v33, %v39, %v45, %v51, %v57, %v63, %v69, %v75, %v81, %v87, %v93, %v99, %v105, %v111, %v117, %v123, %v129, %v135, %v141, %v147, %v153) <{dim = 1 : i64}> : (tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>, tensor<60x2xi8>) -> tensor<60x50xi8>
    %e155 = "tensor.empty"() : () -> tensor<8x5x5x2xi8>
    %v156 = "linalg.transpose"(%weights, %e155) <{permutation = array<i64: 0, 2, 3, 1>}> ({
    ^bb0(%50: i8, %51: i8):
      "linalg.yield"(%50) : (i8) -> ()
    }) : (tensor<8x2x5x5xi8>, tensor<8x5x5x2xi8>) -> tensor<8x5x5x2xi8>
    %v157 = "tensor.collapse_shape"(%v156) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]]}> : (tensor<8x5x5x2xi8>) -> tensor<400xi8>
    %v158 = "tensor.expand_shape"(%v157) <{reassociation = [[0 : i64, 1 : i64]], static_output_shape = array<i64: 8, 50>}> : (tensor<400xi8>) -> tensor<8x50xi8>
    %e159 = "tensor.empty"() : () -> tensor<50x8xi8>
    %v160 = "linalg.transpose"(%v158, %e159) <{permutation = array<i64: 1, 0>}> ({
    ^bb0(%52: i8, %53: i8):
      "linalg.yield"(%52) : (i8) -> ()
    }) : (tensor<8x50xi8>, tensor<50x8xi8>) -> tensor<50x8xi8>
    %v163 = "merlin_iface.dispatch"(%v154, %v160) ({
    ^bb0(%54: tensor<60x50xi8>, %55: tensor<50x8xi8>):
      %56 = "merlin_iface.matmul"(%54, %55) : (tensor<60x50xi8>, tensor<50x8xi8>) -> tensor<60x8xi32>
      %57 = "merlin_iface.commit"(%56) {epilogue = []} : (tensor<60x8xi32>) -> tensor<60x8xi32>
      "merlin_iface.yield"(%57) : (tensor<60x8xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["op118"], resident = array<i64>, resident_results = array<i64>, prov.original_sites = []} : (tensor<60x50xi8>, tensor<50x8xi8>) -> tensor<60x8xi32>
    %e167 = "tensor.empty"() : () -> tensor<60x8xf32>
    %v168 = "linalg.generic"(%v163, %e167) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%a169: i32, %a170: f32):
      %f = "arith.sitofp"(%a169) : (i32) -> f32
      "linalg.yield"(%f) : (f32) -> ()
    }) : (tensor<60x8xi32>, tensor<60x8xf32>) -> tensor<60x8xf32>
    %c171 = "arith.constant"() <{value = 2.58256678e-05 : f32}> : () -> f32
    %s172 = "tensor.splat"(%c171) : (f32) -> tensor<60x8xf32>
    %v174 = "linalg.generic"(%v168, %s172, %e167) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a175: f32, %a176: f32, %a177: f32):
      %p = "arith.mulf"(%a175, %a176) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p) : (f32) -> ()
    }) : (tensor<60x8xf32>, tensor<60x8xf32>, tensor<60x8xf32>) -> tensor<60x8xf32>
    %v179 = "linalg.generic"(%v174, %scale, %e167) <{indexing_maps = [affine_map<(d0, d1) -> (d0, d1)>, affine_map<(d0, d1) -> (d1)>, affine_map<(d0, d1) -> (d0, d1)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a180: f32, %a181: f32, %a182: f32):
      %p_1 = "arith.mulf"(%a180, %a181) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%p_1) : (f32) -> ()
    }) : (tensor<60x8xf32>, tensor<8xf32>, tensor<60x8xf32>) -> tensor<60x8xf32>
    %v183 = "tensor.collapse_shape"(%v179) <{reassociation = [[0 : i64, 1 : i64]]}> : (tensor<60x8xf32>) -> tensor<480xf32>
    %v184 = "tensor.expand_shape"(%v183) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 1, 60, 8>}> : (tensor<480xf32>) -> tensor<1x1x60x8xf32>
    %e185 = "tensor.empty"() : () -> tensor<1x8x1x60xf32>
    %v186 = "linalg.transpose"(%v184, %e185) <{permutation = array<i64: 0, 3, 1, 2>}> ({
    ^bb0(%58: f32, %59: f32):
      "linalg.yield"(%58) : (f32) -> ()
    }) : (tensor<1x1x60x8xf32>, tensor<1x8x1x60xf32>) -> tensor<1x8x1x60xf32>
    %v187 = "tensor.expand_shape"(%bias) <{reassociation = [[0 : i64, 1 : i64, 2 : i64, 3 : i64]], static_output_shape = array<i64: 1, 8, 1, 1>}> : (tensor<8xf32>) -> tensor<1x8x1x1xf32>
    %v189 = "linalg.generic"(%v186, %v187, %e185) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, 0, 0)>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 2, 1>}> ({
    ^bb0(%a190: f32, %a191: f32, %a192: f32):
      %s = "arith.addf"(%a190, %a191) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      "linalg.yield"(%s) : (f32) -> ()
    }) : (tensor<1x8x1x60xf32>, tensor<1x8x1x1xf32>, tensor<1x8x1x60xf32>) -> tensor<1x8x1x60xf32>
    %c197 = "arith.constant"() <{value = 3.125000e-02 : f32}> : () -> f32
    %s198 = "tensor.splat"(%c197) : (f32) -> tensor<f32>
    %c199 = "arith.constant"() <{value = 0 : i64}> : () -> i64
    %s200 = "tensor.splat"(%c199) : (i64) -> tensor<i64>
    %c205 = "arith.constant"() <{value = -1.280000e+02 : f32}> : () -> f32
    %c206 = "arith.constant"() <{value = 1.270000e+02 : f32}> : () -> f32
    %e207 = "tensor.empty"() : () -> tensor<1x8x1x60xi8>
    %v208 = "linalg.generic"(%v189, %s198, %s200, %e207) <{indexing_maps = [affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> ()>, affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>], iterator_types = [#linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>, #linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 3, 1>}> ({
    ^bb0(%60: f32, %61: f32, %62: i64, %63: i8):
      %one = "arith.constant"() <{value = 1.000000e+00 : f32}> : () -> f32
      %r = "arith.divf"(%one, %61) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %zero = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %neg = "arith.cmpf"(%60, %zero) <{predicate = 4 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %r_1 = "arith.select"(%neg, %zero, %60) : (i1, f32, f32) -> f32
      %m = "arith.mulf"(%r_1, %r) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %r_2 = "math.roundeven"(%m) <{fastmath = #arith.fastmath<none>}> : (f32) -> f32
      %z = "arith.sitofp"(%62) : (i64) -> f32
      %s_1 = "arith.addf"(%r_2, %z) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %lo = "arith.maximumf"(%s_1, %c205) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %hi = "arith.minimumf"(%lo, %c206) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> f32
      %ord = "arith.cmpf"(%hi, %hi) <{predicate = 7 : i64, fastmath = #arith.fastmath<none>}> : (f32, f32) -> i1
      %nan = "arith.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
      %c = "arith.select"(%ord, %hi, %nan) : (i1, f32, f32) -> f32
      %q = "arith.fptosi"(%c) : (f32) -> i8
      "linalg.yield"(%q) : (i8) -> ()
    }) : (tensor<1x8x1x60xf32>, tensor<f32>, tensor<i64>, tensor<1x8x1x60xi8>) -> tensor<1x8x1x60xi8>
    "func.return"(%v208) : (tensor<1x8x1x60xi8>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "conv_0_2x8x5x2x2x120", merlin_iface.units = {gemmini = "42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8"}} : () -> ()