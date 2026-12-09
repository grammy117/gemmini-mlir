"""Runtime-register form of a single generated Gemmini instruction.

The generated machine dialect describes constant register payloads. This form
retains equivalent encoding fields with symbolic EmitC register expressions.
"""
from xdsl.dialects.builtin import IntegerAttr, StringAttr
from xdsl.ir import Dialect
from xdsl.irdl import IRDLOperation, irdl_op_definition, attr_def
from xdsl.utils.exceptions import VerifyException

@irdl_op_definition
class IssueOp(IRDLOperation):
    name = 'gemmini_isa.issue'
    opcode = attr_def(IntegerAttr)
    funct3 = attr_def(IntegerAttr)
    funct7 = attr_def(IntegerAttr)
    rs1 = attr_def(StringAttr)
    rs2 = attr_def(StringAttr)

    def verify_(self):
        if (self.opcode.value.data != 0x7b or self.funct3.value.data != 3
                or self.funct7.value.data not in (0,1,2,3,4,5,6,7,14)):
            raise VerifyException('unsupported or forbidden accelerator instruction')

Dynamic = Dialect('gemmini_dynamic', [IssueOp], [])
