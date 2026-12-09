"""Conversion `convert-gemmini-isa-to-llvm`: isa -> llvm.

Parse the incoming IR, rewrite it into the `llvm` level, and print it. Return final LLVM dialect defining the merlin.c bare-pointer forward entry.
Merlin translates, links and executes it. For custom machine code implement emit(text, out)
to return the path of an object or assembly file inside out.
"""
PASS = "convert-gemmini-isa-to-llvm"


def convert(text: str) -> str:
    raise NotImplementedError("convert-gemmini-isa-to-llvm is not implemented yet")
