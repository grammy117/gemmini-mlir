"""Shared xDSL parsing and printing for complete interface modules."""
from io import StringIO
from xdsl.context import Context
from xdsl.dialects import builtin, func
from xdsl.parser import Parser
from xdsl.printer import Printer

def parse(text):
    ctx = Context(allow_unregistered=True)
    ctx.load_dialect(builtin.Builtin)
    ctx.load_dialect(func.Func)
    from ..dialect.tile.tile import Tile
    ctx.load_dialect(Tile)
    from ..dialect.tile.schedule import Schedule
    from ..dialect.isa.dynamic import Dynamic
    ctx.load_dialect(Schedule)
    ctx.load_dialect(Dynamic)
    module = Parser(ctx, text).parse_module()
    module.verify()
    return module

def dump(module):
    stream = StringIO()
    Printer(stream=stream, print_generic_format=True).print_op(module)
    return stream.getvalue() + '\n'

def name(op):
    return op.op_name.data if isinstance(op, builtin.UnregisteredOp) else op.name

def attr(op, key):
    return op.properties.get(key, op.attributes.get(key))

def ints(value):
    return list(value.iter_values()) if hasattr(value, 'iter_values') else [v.value.data for v in value]
