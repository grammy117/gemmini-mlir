"""Verify static signed products and the design's bounded tile dimensions."""
from ....conversion.common import parse, dump, name, attr, ints
from xdsl.dialects.builtin import TensorType, i8, i32

def run(text):
    module = parse(text)
    for op in module.walk():
        if name(op) != 'gemmini_tile.product':
            continue
        assert ints(attr(op, 'tile_shape')) == [16,16,16]
        assert all(v.type.element_type == i8 for v in op.operands[:2])
        assert op.results[0].type.element_type == i32
        assert all(d > 0 for v in (*op.operands, *op.results) for d in v.type.get_shape())
        if len(op.operands) == 3:
            assert op.operands[2].type.element_type == i32
    return dump(module)
