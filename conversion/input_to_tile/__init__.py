"""Preserve verified Merlin tile computations in the target's virtual dialect."""

from ...dialect.tile.tile import Tile
from .importer import import_tiles

CONTRACTS = {'matmul': '303ea2f5af36112d7d9750ea32c1ad4b92e5b2303712af8afa0396c269de6480'}
RESIDENT_WEIGHTS = ('matmul',)
SEEDED_MAPPINGS = ()


def convert(text: str) -> str:
    return import_tiles(text, tile=Tile, target='gemmini', design_sha256='42b66787397bb3ac79a6d980d3dcd9a98e9d012ed56fd11a6bf80305963ab8d8',
                        contracts=CONTRACTS, resident_weights=RESIDENT_WEIGHTS, seeded_mappings=SEEDED_MAPPINGS)
