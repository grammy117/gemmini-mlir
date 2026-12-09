"""Static tensor and scalar lowering to C expressions in xDSL EmitC operations.

The EmitC fragments interleave with individual dynamic RoCC issue operations.
This keeps the instruction schedule explicit until final LLVM translation.
"""
import math
import struct
from xdsl.dialects import builtin, func
from xdsl.ir import Block, Region
from xdsl.dialects.llvm import LLVMPointerType
from xdsl.ir.affine import AffineDimExpr, AffineConstantExpr, AffineBinaryOpExpr
from ..common import name, attr, ints
from ...dialect.isa.dynamic import IssueOp
from .math_runtime import ERF_RUNTIME

HEADER = r'''
typedef signed char i8;
typedef short i16;
typedef int i32;
typedef long i64;
typedef unsigned long u64;
static float bits_float(unsigned x) { union { unsigned u; float f; } v = {x}; return v.f; }
static float sqrt_float(float x) {
  float result;
  __asm__("fsqrt.s %0, %1, rne" : "=f"(result) : "f"(x));
  return result;
}
static float round_even(float x) {
  if (!(x < 8388608.0f && x > -8388608.0f)) return x;
  i32 v; float r;
  __asm__ volatile("fcvt.w.s %0, %1, rne" : "=r"(v) : "f"(x));
  __asm__ volatile("fcvt.s.w %0, %1, rne" : "=f"(r) : "r"(v));
  return r;
}
static float max_float(float a, float b) { return a != a ? a : b != b ? b : a > b ? a : b; }
static float min_float(float a, float b) { return a != a ? a : b != b ? b : a < b ? a : b; }
'''

def shape(v):
    return tuple(v.type.get_shape())

def element(t):
    return t.element_type if isinstance(t, builtin.TensorType) else t

def ctype(t):
    t = element(t)
    if isinstance(t, builtin.Float32Type): return 'float'
    if isinstance(t, builtin.Float64Type): return 'double'
    if isinstance(t, builtin.IndexType): return 'i64'
    bits = t.width.data
    return {1:'_Bool',8:'i8',16:'i16',32:'i32',64:'i64'}[bits]

def size(v): return math.prod(shape(v))

def linear(indices, dims):
    value = '0'
    for i,d in zip(indices, dims):
        value = f'(({value})*{d}+({i}))'
    return value

def affine(e, ds):
    if isinstance(e, AffineDimExpr): return ds[e.position]
    if isinstance(e, AffineConstantExpr): return str(e.value)
    if isinstance(e, AffineBinaryOpExpr):
        a,b = affine(e.lhs,ds), affine(e.rhs,ds)
        k = e.kind.name.lower()
        if k == 'add': return f'({a}+{b})'
        if k == 'mul': return f'({a}*{b})'
        if k == 'mod': return f'({a}%{b})'
        if k == 'floordiv': return f'({a}/{b})'
        if k == 'ceildiv': return f'(({a}+{b}-1)/{b})'
    raise ValueError(f'unsupported affine expression {e}')

class Generator:
    def __init__(self, module):
        self.module = module
        self.names = {}
        self.serial = 0
        self.ops = []
        self.globals = [HEADER, ERF_RUNTIME]

    def unique(self, prefix='v'):
        self.serial += 1
        return f'{prefix}{self.serial}'

    def line(self, code):
        self.ops.append(builtin.UnregisteredOp.with_name('emitc.verbatim').create(
            attributes={'value': builtin.StringAttr(code)}))

    def issue(self, funct, rs1, rs2):
        # Custom-3, xs1=xs2=1, xd=0. Runtime registers are EmitC expressions.
        self.ops.append(IssueOp.create(attributes={
            'opcode': builtin.IntegerAttr(0x7b,64),
            'funct3': builtin.IntegerAttr(3,64),
            'funct7': builtin.IntegerAttr(funct,64),
            'rs1': builtin.StringAttr(str(rs1)), 'rs2': builtin.StringAttr(str(rs2))}))

    def alloc(self, v):
        n = self.unique('buf')
        self.globals.append(f'static {ctype(v.type)} {n}[{max(1,size(v))}] __attribute__((aligned(64)));')
        self.names[v] = n
        return n

    def loops(self, dims):
        ds = [self.unique('d') for _ in dims]
        for d,extent in zip(ds,dims): self.line(f'for (i64 {d}=0; {d}<{extent}; ++{d}) {{')
        return ds

    def endloops(self, ds):
        self.line('}'*len(ds))

    def copy(self, dst, src, count):
        d = self.unique('i')
        self.line(f'for (i64 {d}=0; {d}<{count}; ++{d}) {dst}[{d}]={src}[{d}];')

    def constant(self, v):
        if isinstance(v, builtin.IntegerAttr): return str(v.value.data)
        if isinstance(v, builtin.FloatAttr):
            x = v.value.data
            bits = struct.unpack('<I',struct.pack('<f',x))[0]
            return f'bits_float({bits}U)'
        raise ValueError(f'unsupported constant {v}')

    def scalar(self, op, env, ds=()):
        k = name(op)
        a = [env[v] for v in op.operands]
        if k in ('linalg.yield', 'tensor.yield'): return a
        if k == 'arith.constant': expr = self.constant(attr(op,'value'))
        elif k == 'linalg.index': expr = ds[attr(op,'dim').value.data]
        elif k in ('arith.sitofp','arith.uitofp','arith.fptosi','arith.fptoui','arith.trunci','arith.extsi','arith.extui','arith.index_cast','arith.extf','arith.truncf'):
            expr = f'(({ctype(op.results[0].type)})({a[0]}))'
        elif k == 'arith.select': expr = f'({a[0]} ? {a[1]} : {a[2]})'
        elif k in ('arith.maximumf','arith.maxnumf'): expr = f'max_float({a[0]},{a[1]})'
        elif k in ('arith.minimumf','arith.minnumf'): expr = f'min_float({a[0]},{a[1]})'
        elif k in ('arith.maxsi','arith.maxui'): expr = f'({a[0]} > {a[1]} ? {a[0]} : {a[1]})'
        elif k in ('arith.minsi','arith.minui'): expr = f'({a[0]} < {a[1]} ? {a[0]} : {a[1]})'
        elif k == 'math.roundeven': expr = f'round_even({a[0]})'
        elif k == 'math.sqrt': expr = f'sqrt_float({a[0]})'
        elif k == 'math.rsqrt': expr = f'(1.0f / sqrt_float({a[0]}))'
        elif k == 'math.erf': expr = f'erf_float({a[0]})'
        elif k == 'math.absf': expr = f'__builtin_fabsf({a[0]})'
        elif k == 'arith.negf': expr = f'(-{a[0]})'
        elif k == 'arith.cmpf':
            pred = attr(op,'predicate').value.data
            x,y = a
            ordered = f'(({x}=={x}) && ({y}=={y}))'
            comp = {1:'==',2:'>',3:'>=',4:'<',5:'<=',6:'!=',9:'==',10:'>',11:'>=',12:'<',13:'<=',14:'!='}
            if pred in (0,15): expr = str(int(pred==15))
            elif pred == 7: expr = ordered
            elif pred == 8: expr = f'!{ordered}'
            elif pred < 7: expr = f'({ordered} && ({x}{comp[pred]}{y}))'
            else: expr = f'(!{ordered} || ({x}{comp[pred]}{y}))'
        elif k == 'arith.cmpi':
            pred = attr(op,'predicate').value.data
            cmp = {0:'==',1:'!=',2:'<',3:'<=',4:'>',5:'>=',6:'<',7:'<=',8:'>',9:'>='}[pred]
            expr = f'({a[0]}{cmp}{a[1]})'
        else:
            binary = {'arith.addf':'+','arith.subf':'-','arith.mulf':'*','arith.divf':'/',
                      'arith.addi':'+','arith.subi':'-','arith.muli':'*','arith.divsi':'/',
                      'arith.ori':'|','arith.andi':'&','arith.xori':'^','arith.shli':'<<','arith.shrsi':'>>'}
            if k not in binary: raise ValueError(f'unsupported scalar op {k}')
            expr = f'({a[0]} {binary[k]} {a[1]})'
        v = op.results[0]
        dest = self.unique('s')
        self.line(f'{ctype(v.type)} {dest} = {expr};')
        env[v] = dest
        return None

    def generic(self, op):
        maps = [v.data for v in attr(op,'indexing_maps')]
        rank = maps[0].num_dims
        bounds = [None]*rank
        for v,amap in zip(op.operands,maps):
            for e,d in zip(amap.results,shape(v)):
                if isinstance(e,AffineDimExpr): bounds[e.position] = d
        if any(d is None for d in bounds): raise ValueError('cannot infer static linalg loop bounds')
        outputs = list(op.operands[-len(op.results):])
        dests = [self.alloc(v) for v in op.results]
        block = op.regions[0].block
        for arg,src,dest in zip(block.args[-len(outputs):],outputs,dests):
            if arg.uses: self.copy(dest,self.names[src],size(src))
        ds = self.loops(bounds)
        env = dict(self.names)
        for i,(arg,v,amap) in enumerate(zip(block.args,op.operands,maps)):
            buf = self.names[v] if i < len(op.operands)-len(outputs) else dests[i-(len(op.operands)-len(outputs))]
            env[arg] = f'{buf}[{linear([affine(e,ds) for e in amap.results],shape(v))}]'
        result = None
        for inner in block.ops: result = self.scalar(inner,env,ds)
        for v,dest,amap,val in zip(op.results,dests,maps[-len(outputs):],result):
            self.line(f'{dest}[{linear([affine(e,ds) for e in amap.results],shape(v))}] = {val};')
        self.endloops(ds)

    def reduce(self, op):
        source, initial = op.operands
        result = op.results[0]
        dest = self.alloc(result)
        self.copy(dest,self.names[initial],size(result))
        ds = self.loops(shape(source))
        reduced = set(ints(attr(op,'dimensions')))
        dstidx = linear([d for i,d in enumerate(ds) if i not in reduced],shape(result))
        block = op.regions[0].block
        env = dict(self.names)
        env[block.args[0]] = f'{self.names[source]}[{linear(ds,shape(source))}]'
        env[block.args[1]] = f'{dest}[{dstidx}]'
        values = None
        for inner in block.ops: values = self.scalar(inner,env,ds)
        self.line(f'{dest}[{dstidx}] = {values[0]};')
        self.endloops(ds)

    def product(self, op):
        a,b = op.operands[:2]
        out = self.alloc(op.results[0])
        A,B = self.names[a],self.names[b]
        M,K = shape(a); _,N = shape(b)
        self.line('{')
        self.issue(0, '(1ULL<<2) | (1ULL<<16)', '1ULL<<48')
        self.issue(0, '(0x3f800000ULL<<32) | (16ULL<<16) | 1', K)
        self.issue(0, '(0x3f800000ULL<<32) | (16ULL<<16) | (1ULL<<3) | 1', N)
        self.issue(0, '2', f'(0x3f800000ULL<<32) | {N*4}')
        if len(op.operands)==3:
            self.issue(0, '(0x3f800000ULL<<32) | (16ULL<<16) | (2ULL<<3) | 1', 0)
        self.line(f'for (i64 mi=0; mi<{M}; mi+=16) {{ for(i64 nj=0; nj<{N}; nj+=16) {{')
        self.line(f'u64 mr=({M}-mi<16?{M}-mi:16), nc=({N}-nj<16?{N}-nj:16);')
        bias = len(op.operands)==3
        if bias:
            self.issue(14,f'(u64)({self.names[op.operands[2]]}+nj)', '(mr<<48) | (nc<<32) | 0x80000000ULL')
        self.line(f'for(i64 kk=0; kk<{K}; kk+=16) {{ u64 kr=({K}-kk<16?{K}-kk:16);')
        self.issue(2,f'(u64)({A}+mi*{K}+kk)', '(mr<<48) | (kr<<32)')
        self.issue(1,f'(u64)({B}+kk*{N}+nj)', '(kr<<48) | (nc<<32) | 16')
        accum = '1' if bias else '(kk != 0)'
        self.issue(6, '(kr<<48) | (nc<<32) | 16', f'(mr<<48) | (nc<<32) | 0x80000000ULL | ((u64){accum}<<30)')
        self.issue(4, '(mr<<48) | (kr<<32)', '(16ULL<<48) | (16ULL<<32) | 0xffffffffULL')
        self.line('}')
        self.issue(3, f'(u64)({out}+mi*{N}+nj)', '(mr<<48) | (nc<<32) | 0xa0000000ULL')
        self.line('__asm__ volatile("fence" ::: "memory");')
        self.line('}}}')

    def tensor(self, op):
        k = name(op)
        v = op.results[0]
        args = list(op.operands)
        if k in ('tensor.collapse_shape','tensor.expand_shape','tensor.cast'):
            self.names[v] = self.names[args[0]]
            return
        dest = self.alloc(v)
        if k == 'tensor.empty': return
        if k == 'tensor.splat':
            d = self.unique('i')
            self.line(f'for(i64 {d}=0; {d}<{size(v)}; ++{d}) {dest}[{d}]={self.names[args[0]]};')
        elif k == 'linalg.transpose':
            ds = self.loops(shape(v))
            perm = ints(attr(op,'permutation'))
            srcds = [None]*len(ds)
            for i,p in enumerate(perm): srcds[p] = ds[i]
            self.line(f'{dest}[{linear(ds,shape(v))}] = {self.names[args[0]]}[{linear(srcds,shape(args[0]))}];')
            self.endloops(ds)
        elif k in ('tensor.extract_slice','tensor.insert_slice'):
            src = args[0]
            offsets = ints(attr(op,'static_offsets')); strides = ints(attr(op,'static_strides'))
            if k == 'tensor.insert_slice':
                self.copy(dest,self.names[args[1]],size(v))
                ds = self.loops(shape(src))
                di = linear([f'({o}+{d}*{s})' for o,d,s in zip(offsets,ds,strides)],shape(v))
                si = linear(ds,shape(src))
            else:
                ds = self.loops(shape(v))
                si = linear([f'({o}+{d}*{s})' for o,d,s in zip(offsets,ds,strides)],shape(src))
                di = linear(ds,shape(v))
            self.line(f'{dest}[{di}] = {self.names[src]}[{si}];')
            self.endloops(ds)
        elif k == 'tensor.concat':
            dim = attr(op,'dim').value.data
            offset = 0
            for src in args:
                ds = self.loops(shape(src))
                idx = list(ds); idx[dim] = f'({idx[dim]}+{offset})'
                self.line(f'{dest}[{linear(idx,shape(v))}]={self.names[src]}[{linear(ds,shape(src))}];')
                self.endloops(ds)
                offset += shape(src)[dim]
        else: raise ValueError(f'unsupported tensor operation {k}')

    def run(self):
        fs = [op for op in self.module.body.block.ops if isinstance(op,func.FuncOp)]
        if len(fs)!=1: raise ValueError('expected one complete forward function')
        f = fs[0]
        block = f.body.block
        ret = block.last_op
        params = []
        for i,v in enumerate(block.args):
            self.names[v] = f'a{i}'
            params.append(f'const {ctype(v.type)} *a{i}')
        for i,v in enumerate(ret.operands): params.append(f'{ctype(v.type)} *o{i}')
        self.line('void forward('+','.join(params)+') {')
        self.line('__asm__ volatile("fence" ::: "memory");')
        for op in block.ops:
            k = name(op)
            if k == 'func.return':
                for i,v in enumerate(op.operands): self.copy(f'o{i}',self.names[v],size(v))
            elif k in ('gemmini_tile.product','gemmini_tile.matmul'): self.product(op)
            elif k == 'linalg.generic': self.generic(op)
            elif k == 'linalg.reduce': self.reduce(op)
            elif k.startswith('tensor.') or k == 'linalg.transpose': self.tensor(op)
            else: self.scalar(op,self.names)
        self.line('__asm__ volatile("fence" ::: "memory");\n}')
        self.ops.append(func.ReturnOp())
        newf = func.FuncOp('forward', ([LLVMPointerType()] * len(params), []),
                           Region(Block(self.ops, arg_types=[LLVMPointerType()]*len(params))))
        header = builtin.UnregisteredOp.with_name('emitc.verbatim').create(attributes={
            'value':builtin.StringAttr('\n'.join(self.globals))})
        return builtin.ModuleOp([header,newf])
