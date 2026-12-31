# Project
MBSE study of military medical evacuation against the 60-minute "golden hour". SysML v2, AnyLogic PLE, V&V.

# Rules
- Never edit anything inside a `_alp` folder or an `.alpx` file. Model changes are made in AnyLogic.
- Give AnyLogic code as short Java snippets, and say which element and field each goes in.
- Keep it simple. Make small changes and don't restructure files without asking.
- Units: minutes and nautical miles.
- Never invent results, sources or parameter values. Mark unsourced values as placeholders.
- Do not change `verification/reference_model.py` just to make it agree with AnyLogic. Find the cause.
- This is a learning project. Explain, check and give hints, but let the author build the model and write the SysML unless they ask you to.
- If a requirement, assumption or test changes, say which other docs and SysML elements need updating.

# Where things are
- `sysml/medevac.sysml`: system model
- `docs/requirements.md`: requirement IDs and time budget
- `docs/model-design.md`: what to build, with element names
- `docs/verification.md`: tests and expected values
- `docs/assumptions.md`: input values, sources and the fictional map
- `docs/experiments.md`: experiments E1 to E4 and the run log
- `docs/traceability.md`: requirement to SysML, AnyLogic and test
- `verification/reference_model.py`: independent Python check
- `model/`: AnyLogic project (not built yet)
- `results/`: exported data and charts

# Current goal
M1: build a single mission in AnyLogic. It should print 57.5 min (T1), then 65.0 min with the forward team closed (T2).

Later milestones:
- M2: parameters, map coordinates and flight time function (T1, T2)
- M3: helicopter pool, return to base and queue (T3)
- M4: urgency levels and dispatch rule (T4)
- M5: random calls and times (T5, T6)
- M6: outputs and one chart
- M7: animated helicopters on a map (T1 to T6 still pass)

The SysML requirements, time budget and T1 are done. T2 to T6 and MOD-1 to MOD-6 are left out of the SysML on purpose; add each one alongside its test.
