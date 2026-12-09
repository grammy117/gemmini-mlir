"""convert-gemmini-isa-to-llvm: lower EmitC and RoCC to actual LLVM IR."""
import subprocess
import tempfile
from pathlib import Path
from ..common import parse, name, attr
from ..toolchain import tool
PASS = 'convert-gemmini-isa-to-llvm'
def run(args):
    result = subprocess.run(args, capture_output=True, text=True)
    if result.returncode:
        raise RuntimeError(f'{Path(args[0]).name} failed: {result.stderr[-6000:]}')
    return result

FLAGS = ['--target=riscv64-unknown-elf','-march=rv64gc','-mabi=lp64d','-mcmodel=medany']

def c_source(text):
    module = parse(text)
    code = []
    for op in module.walk():
        k = name(op)
        if k == 'emitc.verbatim': code.append(attr(op,'value').data)
        elif k == 'gemmini_isa.issue':
            funct = attr(op,'funct7').value.data
            if funct not in (0,1,2,3,4,5,6,7,14): raise ValueError('instruction is not admitted')
            a,b = (attr(op,key).data for key in ('rs1','rs2'))
            code.append(f'__asm__ volatile(".insn r 0x7b, 3, {funct}, x0, %0, %1" :: "r"((u64)({a})), "r"((u64)({b})) : "memory");')
    return '\n'.join(code)+'\n'

def convert(text):
    # Keep temporary artifacts inside this repository. The returned LLVM dialect
    # contains every host operation and inline RoCC command, and is the emit input.
    root = Path(__file__).resolve().parents[2]
    with tempfile.TemporaryDirectory(prefix='.llvm-',dir=root) as directory:
        p = Path(directory)
        (p/'forward.c').write_text(c_source(text))
        run([tool('clang'),*FLAGS,'-O2','-ffp-contract=off','-fno-builtin','-fno-vectorize','-fno-slp-vectorize',
                        '-S','-emit-llvm',str(p/'forward.c'),'-o',str(p/'forward.ll')])
        result = run([tool('mlir-translate'),'--import-llvm',str(p/'forward.ll')])
        return result.stdout

def emit(text,out):
    out = Path(out)
    (out/'forward.mlir').write_text(text)
    run([tool('mlir-translate'),'--mlir-to-llvmir',str(out/'forward.mlir'),'-o',str(out/'forward.ll')])
    run([tool('clang'),*FLAGS,'-O2','-c',str(out/'forward.ll'),'-o',str(out/'forward.o')])
    return 'forward.o'
