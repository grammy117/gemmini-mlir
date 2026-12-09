"""Resolve the LLVM tools used by both final IR generation and object emission."""
import os
import shutil
from pathlib import Path

def tool(name):
    for root in (os.environ.get('LLVM_BIN', ''), '/scratch/grammy/blast-dev/llvm-build/bin'):
        if root and (Path(root) / name).is_file():
            return str(Path(root) / name)
    found = shutil.which(name)
    if found:
        return found
    raise RuntimeError(f'{name} is required for code generation')
