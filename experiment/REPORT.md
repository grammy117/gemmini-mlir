# gemmini — version-1

Produced by `merlin.agent` run `gemmini-compiler-spike` on 2026-12-09T22:14:52Z. Merlin wrote this file; the author did not.

| | |
|---|---|
| outcome | **solved** after 4 rounds |
| experiment | `EL1` (raw baseline) |
| feedback | level `checks`, treatments none |
| loop / roles | `compiler` / author |
| model / effort | `gpt-6.1-sol` / `high` |
| runner | `exec` (codex-cli 0.167.1, helpers 3) |
| budget | 8 rounds, 1800 s per round, wall ∞ s, tokens ∞ |
| tokens used | 4,823,967 |
| seed | none |

## Rounds

| round | grade | checks | tier | commit |
|---|---|---|---|---|
| 0 | fail | 13/14 | spike | `6b41ca256964` |
| 1 | fail | 12/13 | offload | `ceaf25a06486` |
| 2 | fail | 13/14 | spike | `c9a49825b591` |
| 3 | pass | 14/14 | public-phase | `ccd6942d128e` |

## Format and compiler checks

- **merlin.oot layout**: ok
- **layout warnings**: 0
- **last grade**: format: merlin.oot layout: 0 errors, 0 warnings; probe: 6/6 unseen programs compiled through every level (seed 920288320); offload: offload: 3 of 3 program(s) compute on the gemmini accelerator (seed 201371692); spike: 3/3 programs correct on spike (seed 410475628); public-phase: 1/1 programs correct on spike (seed 0)
- **released round**: round 3 (the best round)

## Repositories

| name | commit | branch | dirty |
|---|---|---|---|
| merlin | `748f97b17af2` | exp/gemmini-compiler-spike | False |

## Reproduce

```sh
python -m merlin.agent run /scratch/grammy/blast-dev/merlin/examples/designs/gemmini/experiments/compiler-spike/run.json --level 1 --feedback-level checks --loop compiler --runner exec --max-rounds 8 --run-dir <new>
```

Every input, digest and version is in `reproduce.json` next to this file.
