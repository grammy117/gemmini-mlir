from xdsl.dialects.builtin import TensorType, i32, i8
from xdsl.ir import Dialect
from xdsl.irdl import IRDLOperation, irdl_op_definition, operand_def, opt_operand_def, result_def, traits_def
from xdsl.traits import Pure
from xdsl.interpreter import InterpreterFunctions, impl, register_impls
def integer_tile_product(activation, weight, m, n, k, transposed):
    """Evaluate a single signed-i8 tile whose exact i32 result was proven at generation."""
    if not isinstance(activation, bytes) or not isinstance(weight, bytes):
        raise ValueError("expected two raw signed-byte tiles")
    if len(activation) != m * k or len(weight) != n * k:
        raise ValueError("operand byte counts differ from the declared tiles")
    a, w = memoryview(activation).cast("b"), memoryview(weight).cast("b")
    out = bytearray()
    for row in range(m):
        for col in range(n):
            dot = sum(a[row * k + i] * w[col * k + i if transposed else i * n + col] for i in range(k))
            out.extend(dot.to_bytes(4, "little", signed=True))
    return bytes(out)

@irdl_op_definition
class Tile_matmul(IRDLOperation):
    name = "gemmini_tile.matmul"
    lhs = operand_def(TensorType(i8, (16, 16)))
    rhs = operand_def(TensorType(i8, (16, 16)))
    value = result_def(TensorType(i32, (16, 16)))
    traits = traits_def(Pure())
Tile = Dialect("gemmini_tile", [Tile_matmul], [])
@register_impls
class TileFunctions(InterpreterFunctions):
    @impl(Tile_matmul)
    def eval_matmul(self, interpreter, op, args):
        return (integer_tile_product(*args, *(16, 16, 16, False)),)
