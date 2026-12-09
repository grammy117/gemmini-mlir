"builtin.module"() ({
  "func.func"() <{sym_name = "forward", function_type = (tensor<8xf32>) -> (tensor<8xf32>, tensor<8xf32>, tensor<8xf32>) }> ({
  ^bb0(%input: tensor<8xf32>):
    %empty = "tensor.empty"() : () -> tensor<8xf32>
    %sqrt = "linalg.generic"(%input, %empty) <{indexing_maps = [affine_map<(d0) -> (d0)>, affine_map<(d0) -> (d0)>], iterator_types = [#linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%x: f32, %unused: f32):
      %s = "math.sqrt"(%x) : (f32) -> f32
      "linalg.yield"(%s) : (f32) -> ()
    }) : (tensor<8xf32>, tensor<8xf32>) -> tensor<8xf32>
    %rsqrt = "linalg.generic"(%input, %empty) <{indexing_maps = [affine_map<(d0) -> (d0)>, affine_map<(d0) -> (d0)>], iterator_types = [#linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%x: f32, %unused: f32):
      %r = "math.rsqrt"(%x) : (f32) -> f32
      "linalg.yield"(%r) : (f32) -> ()
    }) : (tensor<8xf32>, tensor<8xf32>) -> tensor<8xf32>
    %erf = "linalg.generic"(%input, %empty) <{indexing_maps = [affine_map<(d0) -> (d0)>, affine_map<(d0) -> (d0)>], iterator_types = [#linalg.iterator_type<parallel>], operandSegmentSizes = array<i32: 1, 1>}> ({
    ^bb0(%x: f32, %unused: f32):
      %e = "math.erf"(%x) : (f32) -> f32
      "linalg.yield"(%e) : (f32) -> ()
    }) : (tensor<8xf32>, tensor<8xf32>) -> tensor<8xf32>
    "func.return"(%sqrt, %rsqrt, %erf) : (tensor<8xf32>, tensor<8xf32>, tensor<8xf32>) -> ()
  }) : () -> ()
}) : () -> ()
