# Assumptions

Status is **Sourced** or **Placeholder**. "Frial" is [Frial, AFIT thesis, March 2022](https://scholar.afit.edu/cgi/viewcontent.cgi?article=6342&context=etd). **Open it and check each value and page before relying on it.**

| Input | Value | Status | Source or reasoning |
|---|---|---|---|
| Preparation | Normal, mean 20, SD 5 min, no negatives | Sourced | Frial pp. 26-27 |
| Loading | Triangular 5 / 10 / 15 min | Sourced | Frial pp. 26-27 |
| Handoff | Normal, mean 5, SD 2 min, no negatives | Sourced | Frial pp. 26-27 |
| Flight time | Distance / speed, triangular +/-5 min | Sourced | Frial pp. 26-27 |
| Cruise speed | 152 knots | Sourced | Frial p. 26 |
| Triage mix | Urgent 1/7, priority 2/7, routine 4/7 | Sourced | Frial p. 26 |
| Call rate | 1 per hour | Simplified | Same background rate as Frial, but random and independent. Frial's calls cluster |
| Patients per call | 1 | Simplified | Frial uses 1 to 6 |
| Hospital beds | Unlimited | Simplified | Frial uses 10 emergency beds per hospital |
| Run length | 72 h, starting empty | Sourced | Frial p. 24 |
| Helicopters | 2 | Placeholder | |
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
Its text doesn't give the map distances, and it has four helicopters at four locations, clustered calls, limited beds and several patients per call. Use its results (42% baseline, 73% best policy) as context, not as a pass/fail test.

## Clock definition
This project counts request to handoff. The JAMA Surgery study reports helicopter transport time, so its 43-minute median may not measure the same interval. Check before comparing.
