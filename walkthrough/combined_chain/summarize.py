"""Join arm identities, image digests, call profiles and RTL receipts.

    summarize.py --output-root OUT --results walkthrough/combined_chain/results.json

Cycles come only from RTL receipts that passed with exact bits and normal
harness completion. An arm without its own receipt inherits cycles only from an
arm with the identical loadable image, and the inheritance is recorded.
"""
import argparse
import json
from pathlib import Path

LADDER = ['M_mlsys', 'L2_cse', 'L3_fusion', 'L4_rne', 'L5_aligned_alloc', 'L6_contracts',
          'L7_static_copies', 'L8_inline_all', 'L9_groups']
LABELS = {
    'M_mlsys': 'mlsys27/full-model-optimization, combined-v3 profile',
    'L2_cse': '+ pure-tensor CSE before device extraction',
    'L3_fusion': '+ generalize named ops before elementwise fusion',
    'L4_rne': '+ bounded scalar RNE quantization',
    'L5_aligned_alloc': '+ aligned_alloc host allocation',
    'L6_contracts': '+ allocator and math call contracts',
    'L7_static_copies': '+ static strided-copy lowering',
    'L8_inline_all': '+ full native helper inlining',
    'L9_groups': '+ shared-product grouping (= combined default)',
}


def rtl(variant):
    rows = []
    for path in sorted(variant.glob('verilator_*/result.json')):
        r = json.loads(path.read_text())
        ok = (r.get('status') == 'passed' and r.get('harness_finish') is True
              and r.get('comparison', {}).get('exact_bits') is True
              and r.get('comparison', {}).get('complete_output') is True)
        rows.append({'receipt': str(path), 'cycles': r.get('block_cycles'), 'accepted': ok,
                     'wall_seconds': r.get('wall_seconds'), 'elf_sha256': r.get('elf', {}).get('sha256'),
                     'simulator_sha256': r.get('simulator', {}).get('sha256')})
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-root', required=True)
    parser.add_argument('--results', required=True)
    args = parser.parse_args()
    out = Path(args.output_root).resolve()
    arms = json.loads((out/'arms.json').read_text())
    images = json.loads((out/'images.json').read_text())
    calls = json.loads((out/'profiles/call_counts.json').read_text())['counts']
    rows = {}
    for name, arm in arms.items():
        runs = rtl(out/'variants'/name)
        accepted = [r for r in runs if r['accepted']]
        rows[name] = {'role': arm['role'], 'commit': arm['commit'], 'compiler_tree_sha256': arm['compiler_tree_sha256'],
                      'tuning_sha256': arm['tuning_sha256'], 'optimization_json_sha256': arm['optimization_json_sha256'],
                      'env': arm['env'], **images[name], 'rtl_runs': runs,
                      'cycles': accepted[0]['cycles'] if accepted else None,
                      'cycles_source': 'own RTL receipt' if accepted else None,
                      'functional_calls': calls.get(name)}
    for name, row in rows.items():
        if row['cycles'] is None:
            twin = next((other for other, o in rows.items() if o['cycles'] is not None and o['cycles_source'] ==
                         'own RTL receipt' and o['loadable_image_sha256'] == row['loadable_image_sha256']), None)
            if twin:
                row['cycles'] = rows[twin]['cycles']
                row['cycles_source'] = f'identical loadable image to {twin}'
    base = rows['M_mlsys']['cycles']
    table = ['| Step (cumulative, three blocks) | Cycles | Δ vs previous | Δ vs mlsys | ELF bytes | Device calls |',
             '|---|---:|---:|---:|---:|---:|']
    previous = None
    for name in LADDER:
        r = rows[name]
        c = r['cycles']
        step = '—' if previous is None or c is None else f'{c - previous:+,} ({(c - previous) / previous:+.2%})'
        total = '—' if previous is None or c is None else f'{(c - base) / base:+.2%}'
        table.append(f"| {LABELS[name]} | {c:,} | {step} | {total} | {r['elf_bytes']:,} | {r['device_calls']} |"
                     if c is not None else f'| {LABELS[name]} | pending | | | | |')
        previous = c
    summary = {'schema': 'gemmini.combined_chain_results.v1', 'workload': 'three sequential Llama-style decoder blocks',
               'platform': 'Verilator GemminiRocketConfig, one cold run per distinct image, mcycle around kernel_entry',
               'baseline': 'M_mlsys', 'arms': rows, 'ladder': LADDER}
    Path(args.results).write_text(json.dumps(summary, indent=2) + '\n')
    print('\n'.join(table))


if __name__ == '__main__':
    main()
