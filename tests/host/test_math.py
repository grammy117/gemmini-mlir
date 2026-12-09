"""Regression: whole-module host math must produce a self-contained object."""
import importlib.util
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]


def test_sqrt_and_rsqrt_link_without_libm(tmp_path):
    subprocess.run([
        sys.executable, str(ROOT / 'tools/compile.py'),
        str(Path(__file__).with_name('rsqrt.mlir')), '--out', str(tmp_path),
    ], check=True)
    receipt = json.loads((tmp_path / 'compile.json').read_text())
    assert [stage['level'] for stage in receipt['stages']] == ['tile', 'isa', 'llvm']
    assert receipt['abi'] == 'merlin.c'
    spec = importlib.util.spec_from_file_location('test_toolchain', ROOT / 'conversion/toolchain.py')
    toolchain = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(toolchain)
    undefined = subprocess.check_output([
        toolchain.tool('llvm-nm'), '--undefined-only', str(tmp_path / receipt['artifact']),
    ], text=True)
    assert not undefined.strip(), f'bare-metal math has unresolved symbols: {undefined}'
    symbols = subprocess.check_output([
        toolchain.tool('llvm-nm'), '--defined-only', str(tmp_path / receipt['artifact']),
    ], text=True)
    assert ' T forward' in symbols
