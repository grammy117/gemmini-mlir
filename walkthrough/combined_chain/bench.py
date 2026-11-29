"""Build and compare compiler arms on the three-block decoder chain.

Each arm names an exact compiler commit, a tuning file and explicit
GEMMINI_OPT_* settings. Compilers are exported with ``git archive`` into a fresh
output root outside the repository, identified by the same tree digest that
``compiler/benchmarks/full_models/prepare_profile.py`` uses, and built through
the unchanged ``walkthrough/attention_optimization/prepare_variant.py`` route.
``build_summary.json`` records the harness checkout's commit, not the arm's
compiler, so ``arms.json`` is the identity record for every arm.

    bench.py build   --arms arms.json --output-root OUT [--only NAME ...]
    bench.py compare --output-root OUT
    bench.py collect --output-root OUT --receipts DIR

RTL runs are started separately, one pinned core per arm:
    taskset -c CORE PYTHON OUT/variants/NAME/run_verilator.py --seconds S --max-cycles M
"""
import argparse
import hashlib
import io
import json
import os
import shutil
import subprocess
import sys
import tarfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
PYTHON = Path('/scratch/grammy/blast/model2MLIR/.venv/bin/python')
OBJCOPY = Path('/scratch/grammy/blast/chipyard/.conda-env/riscv-tools/bin/riscv64-unknown-elf-objcopy')
CAPTURES = {1: REPO/'walkthrough/transformer_layer/capture', 3: REPO/'walkthrough/three_block_optimization/capture'}
FLAGS = ('SOURCE_CSE', 'FUSION', 'GROUPS', 'WIDE_SHARED', 'LITERAL_SHARED', 'READOUT_SHARED',
         'RNE', 'ALIGNED_ALLOC', 'CONTRACTS', 'STATIC_COPIES')
RECEIPTS = ('source-cse.json', 'source-clusters.json', 'scalar-quant-rne.json', 'host-contracts.json',
            'native-helpers.json', 'static-host-copies.json', 'host-pointwise-fusion.json', 'placement.json')


def sha256(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def tree_digest(root):
    rows = sorted(({'path': p.relative_to(root).as_posix(), 'sha256': sha256(p)}
                   for p in root.rglob('*') if p.is_file()), key=lambda r: r['path'])
    return hashlib.sha256(json.dumps(rows, sort_keys=True).encode()).hexdigest(), len(rows)


def export(commit, tuning, destination):
    """Fresh compiler tree from an exact commit, with the selected tuning file."""
    if destination.exists():
        return
    raw = subprocess.check_output(['git', '-C', str(REPO), 'archive', commit, 'compiler'])
    staging = destination.with_name(destination.name + '.partial')
    shutil.rmtree(staging, ignore_errors=True)
    staging.mkdir(parents=True)
    with tarfile.open(fileobj=io.BytesIO(raw)) as archive:
        for member in archive.getmembers():
            parts = Path(member.name).parts
            if parts[0] != 'compiler' or '..' in parts or member.issym() or member.islnk():
                raise ValueError('unsupported archive member: ' + member.name)
            target = staging.joinpath(*parts[1:])
            if member.isdir():
                target.mkdir(parents=True, exist_ok=True)
            elif member.isfile():
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(archive.extractfile(member).read())
                target.chmod(member.mode)
    if tuning is not None:
        shutil.copyfile(REPO/tuning, staging/'tuning.json')
    staging.rename(destination)


def environment(arm):
    env = {k: v for k, v in os.environ.items() if not k.startswith('GEMMINI_OPT_')}
    for key, value in arm.get('env', {}).items():
        if key != 'NATIVE_HELPERS' and key not in FLAGS:
            raise ValueError('unknown optimization flag ' + key)
        env['GEMMINI_OPT_' + key] = str(value)
    env.update(OMP_NUM_THREADS='1', OPENBLAS_NUM_THREADS='1', MKL_NUM_THREADS='1', PYTHONDONTWRITEBYTECODE='1')
    return env


def build(args):
    arms = json.loads(Path(args.arms).read_text())['arms']
    out = Path(args.output_root).resolve()
    if out.is_relative_to(REPO):
        raise ValueError('output root must be outside the repository')
    (out/'compilers').mkdir(parents=True, exist_ok=True)
    (out/'identities').mkdir(exist_ok=True)
    for arm in arms:
        if args.only and arm['name'] not in args.only:
            continue
        commit = subprocess.check_output(['git', '-C', str(REPO), 'rev-parse', arm['commit']], text=True).strip()
        tuning = arm.get('tuning')
        key = commit[:12] + ('-' + sha256(REPO/tuning)[:12] if tuning else '-own')
        compiler = out/'compilers'/key
        export(commit, tuning, compiler)
        digest, files = tree_digest(compiler)
        blocks = arm.get('blocks', 3)
        subprocess.run([str(PYTHON), str(REPO/'walkthrough/attention_optimization/prepare_variant.py'),
                        '--name', arm['name'], '--compiler', str(compiler), '--opt', '3',
                        '--capture', str(CAPTURES[blocks]), '--output-root', str(out/'variants')],
                       cwd=REPO, env=environment(arm), check=True, timeout=3600)
        identity = {**arm, 'commit': commit, 'compiler': str(compiler), 'compiler_tree_sha256': digest,
                    'compiler_files': files, 'tuning_sha256': sha256(compiler/'tuning.json'),
                    'optimization_json_sha256': sha256(compiler/'optimization.json')
                    if (compiler/'optimization.json').exists() else None, 'blocks': blocks}
        (out/'identities'/(arm['name'] + '.json')).write_text(json.dumps(identity, indent=2) + '\n')


def loadable(elf, scratch):
    image = scratch/(elf.parent.parent.name + '.bin')
    subprocess.run([str(OBJCOPY), '-O', 'binary', str(elf), str(image)], check=True)
    return sha256(image)


def compare(args):
    out = Path(args.output_root).resolve()
    index = {p.stem: json.loads(p.read_text()) for p in sorted((out/'identities').glob('*.json'))}
    (out/'arms.json').write_text(json.dumps(index, indent=2) + '\n')
    scratch = out/'images'
    scratch.mkdir(exist_ok=True)
    rows = {}
    for name, arm in index.items():
        build_dir = out/'variants'/name/'build'
        summary = json.loads((build_dir/'build_summary.json').read_text())
        rows[name] = {'loadable_image_sha256': loadable(build_dir/'attention_block.elf', scratch),
                      'combined_ll_sha256': sha256(build_dir/'combined.ll'),
                      'elf_bytes': summary['elf_bytes'], 'device_calls': summary['device_calls'],
                      'spike_exact_bits': summary['numerical_execution']['exact_bits']}
    (out/'images.json').write_text(json.dumps(rows, indent=2) + '\n')
    print(json.dumps(rows, indent=2))


def collect(args):
    """Copy compact receipts (never ELFs, objects or captures) into the repository."""
    out = Path(args.output_root).resolve()
    dest = Path(args.receipts).resolve()
    index = json.loads((out/'arms.json').read_text())
    for name in index:
        variant = out/'variants'/name
        target = dest/name
        target.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(variant/'selection.json', target/'selection.json')
        for receipt in RECEIPTS:
            found = sorted(variant.glob('fresh10-authored-compiler/*/**/' + receipt))
            if len(found) > 1:
                raise ValueError(f'{name}: several {receipt} receipts')
            if found:
                shutil.copyfile(found[0], target/receipt)
        for run in sorted(variant.glob('verilator_*/result.json')):
            shutil.copyfile(run, target/('rtl-' + run.parent.name + '.json'))
    for name in ('arms.json', 'images.json'):
        if (out/name).exists():
            shutil.copyfile(out/name, dest/name)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest='command', required=True)
    b = sub.add_parser('build'); b.add_argument('--arms', required=True); b.add_argument('--output-root', required=True)
    b.add_argument('--only', nargs='*')
    c = sub.add_parser('compare'); c.add_argument('--output-root', required=True)
    r = sub.add_parser('collect'); r.add_argument('--output-root', required=True); r.add_argument('--receipts', required=True)
    args = parser.parse_args()
    {'build': build, 'compare': compare, 'collect': collect}[args.command](args)


if __name__ == '__main__':
    main()
