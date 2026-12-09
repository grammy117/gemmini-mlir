"builtin.module"() ({
  "func.func"() <{function_type = (tensor<2x21xi8>, tensor<21x26xi8>, tensor<26xi32>) -> (tensor<2x26xi32>), sym_name = "forward"}> ({
  ^bb0(%lhs: tensor<2x21xi8>, %rhs: tensor<21x26xi8>, %bias: tensor<26xi32>):
    %result = "merlin_iface.dispatch"(%lhs, %rhs, %bias) ({
    ^bb0(%lhs_in: tensor<2x21xi8>, %rhs_in: tensor<21x26xi8>, %bias_in: tensor<26xi32>):
      %acc = "merlin_iface.matmul"(%lhs_in, %rhs_in, %bias_in) : (tensor<2x21xi8>, tensor<21x26xi8>, tensor<26xi32>) -> tensor<2x26xi32>
      %committed = "merlin_iface.commit"(%acc) {epilogue = []} : (tensor<2x26xi32>) -> tensor<2x26xi32>
      "merlin_iface.yield"(%committed) : (tensor<2x26xi32>) -> ()
    }) {unit = "gemmini", mapping = "matmul", sites = ["dispatch_bias_0"],
        resident = array<i64: 1, 2>, resident_results = array<i64>}
        : (tensor<2x21xi8>, tensor<21x26xi8>, tensor<26xi32>) -> (tensor<2x26xi32>)
    "func.return"(%result) : (tensor<2x26xi32>) -> ()
  }) : () -> ()
}) {merlin_iface.program = "forward",
     merlin_iface.units = {gemmini = "probe"}} : () -> ()
