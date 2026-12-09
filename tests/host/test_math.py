"""Regression: whole-module host math must produce a self-contained object."""
import importlib.util
import ctypes
import json
import math
from pathlib import Path
import random
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]


def load_file(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def test_host_math_links_without_libm(tmp_path):
    subprocess.run([
        sys.executable, str(ROOT / 'tools/compile.py'),
        str(Path(__file__).with_name('rsqrt.mlir')), '--out', str(tmp_path),
    ], check=True)
    receipt = json.loads((tmp_path / 'compile.json').read_text())
    assert [stage['level'] for stage in receipt['stages']] == ['tile', 'isa', 'llvm']
    assert receipt['abi'] == 'merlin.c'
    toolchain = load_file('test_toolchain', ROOT / 'conversion/toolchain.py')
    undefined = subprocess.check_output([
        toolchain.tool('llvm-nm'), '--undefined-only', str(tmp_path / receipt['artifact']),
    ], text=True)
    assert not undefined.strip(), f'bare-metal math has unresolved symbols: {undefined}'
    symbols = subprocess.check_output([
        toolchain.tool('llvm-nm'), '--defined-only', str(tmp_path / receipt['artifact']),
    ], text=True)
    assert ' T forward' in symbols


def test_erf_accuracy_and_special_values(tmp_path):
    # Compile the exact runtime source for the host, then compare its float
    # results with the independent system binary64 erf rounded to binary32.
    runtime = load_file('test_math_runtime', ROOT / 'conversion/tile_to_isa/math_runtime.py')
    toolchain = load_file('test_math_toolchain', ROOT / 'conversion/toolchain.py')
    source = tmp_path / 'erf.c'
    library = tmp_path / 'erf.so'
    source.write_text(runtime.ERF_RUNTIME + '\nfloat evaluate(float x) { return erf_float(x); }\n')
    subprocess.run([
        toolchain.tool('clang'), '-O2', '-ffp-contract=off', '-fno-builtin',
        '-shared', '-fPIC', str(source), '-o', str(library),
    ], check=True)
    native = ctypes.CDLL(str(library))
    evaluate = native.evaluate
    evaluate.argtypes = [ctypes.c_float]
    evaluate.restype = ctypes.c_float

    def f32(value):
        return struct.unpack('f', struct.pack('f', value))[0]

    def bits(value):
        return struct.unpack('I', struct.pack('f', value))[0]

    values = [0.0, -0.0, math.inf, -math.inf, math.nan]
    for magnitude in (1e-45, 1e-38, 1e-10, 0.5, 0.84375, 1.0, 1.25,
                      2.0, 3.9192058434061727, 4.0, 8.0, 100.0):
        values.extend((magnitude, -magnitude))
    rng = random.Random(177)
    values.extend(rng.uniform(-4, 4) for _ in range(20000))
    values.extend(struct.unpack('f', struct.pack('I', rng.getrandbits(32)))[0]
                  for _ in range(4000))
    for value in values:
        value = f32(value)
        actual = evaluate(value)
        expected = f32(math.erf(value))
        if math.isnan(expected):
            assert math.isnan(actual)
        else:
            assert abs(bits(actual) - bits(expected)) <= 1, (value, actual, expected)
            if value == 0.0:
                assert bits(actual) == bits(expected)
