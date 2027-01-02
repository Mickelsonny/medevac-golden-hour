# Verification and validation

## Tests
T1 to T4 use `testMode = true` and `variability = false`. Test calls arrive 1 minute apart from the east zone; the last is urgent and the rest are routine. Read times from the AnyLogic console.

| ID | Setup | Expected response time(s) | Actual | Pass? | Commit |
|---|---|---|---|---|---|
| T1 | 1 call, 1 helicopter, forward team open | 57.5 min | 57.5 min | Y | c02e659 |
| T2 | Same, forward team closed | 65.0 min | 65.0 min | Y | c02e659 |
| T3 | 2 calls, 1 helicopter, open, first come | 57.5, then 121.5 min | 57.5, then 121.5 min | Y | d506d54 |
| T4 | 3 calls, 1 helicopter, open, urgent first | Routine 57.5, urgent 120.5, routine 186.5 min | Routine 57.5, urgent 120.5, routine 186.5 min | Y | bbd01f7 |
| T5 | Defaults, same fixed seed, run twice | Identical outputs | 5 of 13, mean 64.22349075061587 | Y | 668860b |
| T6 | Defaults, 72 h, 100+ replications | Mean percent on time within 5 points of the reference table | Largest difference 1.7 points (300 replications) | Y | 668860b |

### T1 by hand
20 prepare + 15 out (38 nm) + 10 load + 7.5 in (19 nm) + 5 handoff = **57.5 min**. With the forward team closed, the inbound flight is 38 nm, or 15 min, giving **65 min**.

### Reference table for T6
From `verification/reference_model.py`, 300 replications of 72 hours, first come first served:

| Helicopters | Forward team open | Forward team closed |
|---|---|---|
| 1 | 5.7% | 2.7% |
| 2 | 43.9% | 22.5% |
| 3 | 61.1% | 29.6% |
| 4 | 65.1% | 31.8% |

AnyLogic results for T6, 300 replications of 72 hours (difference from the reference in points):

| Helicopters | Forward team open | Forward team closed |
|---|---|---|
| 1 | 6.7% (+1.0) | 3.6% (+0.9) |
| 2 | 45.6% (+1.7) | 21.8% (-0.7) |
| 3 | 61.9% (+0.8) | 30.5% (+0.9) |
| 4 | 65.3% (+0.2) | 32.7% (+0.9) |

The reference values depend on the placeholder map. Rerun the script if you change an input.

## Validation
| Check | Compared with | Result |
|---|---|---|
| Baseline percent on time | Frial's 42% baseline; different scenario, so context only | |
| Direction of effects | More helicopters never reduce on-time care, on average | |
| Time budget | Published transport times, after checking the clock definitions match | |

State plainly what could not be validated.
