# Experiments

Write what you expect **before** running. Use random seeds and at least 100 replications per setting.

| ID | Question | Vary | Requirement |
|---|---|---|---|
| E1 | Does the baseline meet the mission requirement? | Nothing | SYS-1 |
| E2 | What happens when assets are lost, and do more helicopters fix it? | `nHelicopters` 1 to 4, with `forwardOpen` true and false | SYS-2, SYS-3 |
| E3 | Does urgent-first dispatch help, and when? | `urgentFirst`, at 1 to 4 helicopters | SYS-1 |
| E4 | Is a faster launch worth more than another helicopter? | `prepMean` 20, 15, 10, against one more helicopter | SYS-1 |

## Run log
| Date | Experiment | Commit | Expected | Mean (95% CI) | What it means |
|---|---|---|---|---|---|

## Recommendation
Finish with one page: the problem, the options, the evidence, what you recommend and what could change your mind.
