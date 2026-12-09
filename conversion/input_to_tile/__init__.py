"""convert-input-to-gemmini-tile: import whole SSA modules into gemmini_tile."""
from xdsl.dialects.builtin import UnregisteredOp, StringAttr, DenseArrayBase, i64
from xdsl.rewriter import Rewriter
from ...dialect.tile.schedule import ProductOp
from ...dialect.tile.tile import Tile_matmul
from ..common import parse, dump, name, attr
PASS = 'convert-input-to-gemmini-tile'

def convert(text):
    module = parse(text)
    for op in list(module.walk()):
        kind = name(op)
        if kind not in ('merlin_iface.dispatch', 'merlin_iface.dispatch_bias', 'merlin_iface.tile'):
            continue
        if len(op.results) != 1:
            raise ValueError('A placed product must have one accumulator result')
        if kind == 'merlin_iface.tile':
            from . import importer
            pins = {key: attr(op,key) for key in importer.PINS}
            if (any(not isinstance(value,StringAttr) for value in pins.values())
                    or pins['unit'].data != 'gemmini'
                    or pins['mapping'].data != 'matmul'
                    or pins['design_sha256'].data != '42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8'
                    or pins['contract_sha256'].data != '303ea2f5af36112d7d9750ea32c1ad4b92e5b2303712af8afa0396c269de6480'):
                raise ValueError('tile design or contract pin differs from the generated mapping')
            operands = list(op.operands)
        else:
            body = op.regions[0].block
            # Resolve interface arguments and commits, rather than assuming operand order.
            values = dict(zip(body.args, op.operands))
            product = None
            bias = None
            for inner in body.ops:
                k = name(inner)
                if k == 'merlin_iface.matmul':
                    product = [values[v] for v in inner.operands]
                    values[inner.results[0]] = inner.results[0]
                elif k in ('merlin_iface.bias', 'merlin_iface.add_bias', 'merlin_iface.bias_add'):
                    bias = values[inner.operands[1]]
                elif k == 'merlin_iface.commit':
                    values[inner.results[0]] = values.get(inner.operands[0], inner.operands[0])
            if product is None:
                raise ValueError('placed dispatch contains no supported product')
            operands = product[:2]
            if bias is None and len(product) == 3:
                bias = product[2]
            if bias is not None:
                operands.append(bias)
            elif len(op.operands) == 3:
                operands.append(op.operands[2])
        lhs, rhs = operands[:2]
        m,k = lhs.type.get_shape(); k2,n = rhs.type.get_shape()
        if k != k2 or tuple(op.results[0].type.get_shape()) != (m,n):
            raise ValueError('incompatible product shapes')
        attrs = {'tile_shape': DenseArrayBase.from_list(i64, [16,16,16]),
                 'schedule': StringAttr('weight_stationary'),
                 'operand_storage': StringAttr('scratchpad'),
                 'result_storage': StringAttr('accumulator')}
        replacement = (Tile_matmul.create(operands=operands, result_types=[op.results[0].type])
                       if kind == "merlin_iface.tile" else ProductOp.create(
                           operands=operands, result_types=[op.results[0].type], attributes=attrs))
        Rewriter.replace_op(op, replacement)
    return dump(module)
