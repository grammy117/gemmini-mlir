"""Whole-product tile plans, before expansion into individual memory tiles."""
from xdsl.dialects.builtin import TensorType, DenseArrayBase, StringAttr
from xdsl.ir import Dialect
from xdsl.irdl import IRDLOperation, irdl_op_definition, var_operand_def, result_def, attr_def
from xdsl.utils.exceptions import VerifyException

@irdl_op_definition
class ProductOp(IRDLOperation):
    name = 'gemmini_tile.product'
    inputs = var_operand_def(TensorType)
    output = result_def(TensorType)
    tile_shape = attr_def(DenseArrayBase)
    schedule = attr_def(StringAttr)
    operand_storage = attr_def(StringAttr)
    result_storage = attr_def(StringAttr)

    def verify_(self):
        if len(self.inputs) not in (2,3):
            raise VerifyException('product requires two operands and an optional accumulator bias')
        if tuple(self.tile_shape.iter_values()) != (16,16,16):
            raise VerifyException('tile shape must match the 16-lane design')

Schedule = Dialect('gemmini_schedule', [ProductOp], [])
