# Requirements

IDs here match `sysml/medevac.sysml`. Set the targets before running experiments, then leave them alone. A failed requirement is a valid result.

## Mission requirement
| ID | Requirement | Basis | Verified by |
|---|---|---|---|
| SYS-1 | At least 75% of urgent patients shall be handed off at a hospital within 60 minutes of the request. | 60 min: 2009 mandate. 75%: my target, informed by the 75.2% of missions within 60 min after the mandate | E1 |

## Time budget derived from SYS-1
| ID | Phase | Budget (min) | What it implies at 152 knots |
|---|---|---|---|
| SYS-1.1 | Prepare and launch | 20 | |
| SYS-1.2 | Fly to pickup | 15 | Pickup within 38 nm of base |
| SYS-1.3 | Load | 10 | |
| SYS-1.4 | Fly to hospital | 10 | Hospital within 25.3 nm of pickup |
| SYS-1.5 | Hand off | 5 | |
| | **Total** | **60** | No margin, and no time waiting for a helicopter |

Verified by T1. The budget assumes the forward team is open. With it closed, the east zone flight to the main hospital takes 15 minutes, which fails SYS-1.4 by 5 minutes; SYS-2 covers that case.

The empty margin is a real finding. A mission that meets every budget only on average will miss 60 minutes much of the time.

## Resilience requirements
Targets are set by this project, not taken from a source.

| ID | Requirement | Verified by |
|---|---|---|
| SYS-2 | With the forward surgical team unavailable, at least 50% of urgent patients shall be handed off within 60 minutes. | E2 |
| SYS-3 | With exactly one helicopter fewer than the starting fleet, the SYS-1 percentage shall fall by no more than 15 percentage points. | E2 |

## Model requirements
| ID | Requirement | Verified by |
|---|---|---|
| MOD-1 | The clock shall start at the request and stop at handoff. | T1 |
| MOD-2 | Closing the forward team shall send patients to the main hospital. | T2 |
| MOD-3 | A helicopter shall serve one request at a time and be unavailable until it returns to base. | T3 |
| MOD-4 | With urgent-first dispatch, a waiting urgent request shall go before waiting routine requests. | T4 |
| MOD-5 | A fixed seed with the same inputs shall reproduce the same outputs. | T5 |
| MOD-6 | Results shall agree with the independent model within the tolerance in `verification.md`. | T6 |
