# Assumptions

Status is **Sourced**, **Simplified** (deliberately simpler than Frial) or **Placeholder**. "Frial" is [Frial, AFIT thesis, March 2022](https://scholar.afit.edu/cgi/viewcontent.cgi?article=6342&context=etd).

| Input | Value | Status | Source or reasoning |
|---|---|---|---|
| Flight time | Distance / speed, triangular +/-5 min | Sourced | Frial (pp. 19, 26) |
| Cruise speed | 152 knots | Sourced | Frial (p. 26) |
| Triage mix | Urgent 1/7, priority 2/7, routine 4/7 | Sourced | Frial (p. 26) |
| Preparation | Normal, mean 20, SD 5 min, no negatives | Sourced | Frial (p. 27) |
| Loading | Triangular 5 / 10 / 15 min | Sourced | Frial (p. 27) |
| Handoff | Normal, mean 5, SD 2 min, no negatives | Sourced | Frial (p. 27) |
| Run length | 72 hours, starting empty | Sourced | Frial (pp. 15, 28) |
| Call rate | 1 per hour | Simplified | Same background rate as Frial (p. 26), but random and independent rather than clustered (pp. 13-14) |
| Patients per call | 1 | Simplified | Frial (p. 27) uses 1 to 6 |
| Hospital beds | Unlimited | Simplified | Frial (pp. 27, 46) uses a maximum of 10 emergency beds per MTF in the baseline |
| Helicopters | 2 | Placeholder | Not sourced; Frial (p. 25) uses 4 units |
| Map | See below | Placeholder | Fictional |

## Fictional map (nautical miles)
| Place | x | y |
|---|---|---|
| Helicopter base and main hospital | 0 | 0 |
| Forward surgical team | 19 | 0 |
| Pickup zone 0, north | 30 | 20 |
| Pickup zone 1, east | 38 | 0 |
| Pickup zone 2, south | 25 | -20 |

Each call is equally likely to come from any zone.

## Why results won't match the thesis
Its text doesn't give the map distances, and it has four helicopters at four locations, clustered calls, limited beds and several patients per call. Use its results (42% baseline, pp. 28-29; 73% best policy, which rejects all routine requests, pp. 32-33) as context, not as a pass/fail test.

## Clock definition
This project counts request to handoff. The JAMA Surgery study reports helicopter transport time, so its 43-minute median may not measure the same interval. Check before comparing.
