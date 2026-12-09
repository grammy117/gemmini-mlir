import subprocess
import sys
from pathlib import Path


def test_product(tmp_path):
    root = Path(__file__).resolve().parents[2]
    activation, weight = bytearray(256), bytearray(256)
    activation[240] = 0x1  # +1
    weight[15] = 0xfe  # -2
    a, w, out = [tmp_path / f for f in ("a.bin", "w.bin", "result.bin")]
    a.write_bytes(activation)
    w.write_bytes(weight)
    subprocess.run([sys.executable, root / "tools/run_tile.py",
                    root / "tests/tile/matmul.mlir", "matmul", a, w, out], check=True)
    assert out.read_bytes() == bytes(1020) + b'\xfe\xff\xff\xff'

