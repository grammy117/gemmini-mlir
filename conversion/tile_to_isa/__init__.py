"""lower-gemmini-tile-to-gemmini-isa: explicit gemmini_isa RoCC and host schedules."""
from ..common import parse, dump
from .host import Generator
PASS = 'lower-gemmini-tile-to-gemmini-isa'

def convert(text):
    return dump(Generator(parse(text)).run())
