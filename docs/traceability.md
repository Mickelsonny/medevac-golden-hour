# Traceability matrix

| Requirement | SysML element | AnyLogic element | Test or experiment | Result | Status |
|---|---|---|---|---|---|
| SYS-1 | `GoldenHour` | `urgentOnTime`, `urgentOnTimePct` | E1 | | Not run |
| SYS-1.1 | `PrepareBudget` | `prepare` | T1 | 20 min | Pass |
| SYS-1.2 | `OutboundBudget` | `flyToPickup` | T1 | 15 min | Pass |
| SYS-1.3 | `LoadBudget` | `load` | T1 | 10 min | Pass |
| SYS-1.4 | `InboundBudget` | `flyToHospital` | T1 | 7.5 min | Pass |
| SYS-1.5 | `HandoffBudget` | `handOff` | T1 | 5 min | Pass |
| SYS-2 | `ForwardTeamLoss` | `forwardOpen` | E2 | | Not run |
| SYS-3 | `HelicopterLoss` | `nHelicopters` | E2 | | Not run |
| MOD-1 | `ResponseClock` | `receivedAt`, code B | T1 | 57.5 min | Pass |
| MOD-2 | `ForwardTeamClosure` | `hospitalX` | T2 | 65.0 min | Pass |
| MOD-3 | `HelicopterOccupancy` | `seizeHelicopter`, `returnToBase` | T3 | 57.5, then 121.5 min | Pass |
| MOD-4 | `UrgentPriority` | Task priority | T4 | Routine 57.5, urgent 120.5, routine 186.5 min | Pass |
| MOD-5 | `FixedSeedReproducibility` | Experiment seed | T5 | Identical: 5 of 13, mean 64.2 min | Pass |
| MOD-6 | `IndependentAgreement` | Whole model | T6 | Largest difference 1.7 points | Pass |
