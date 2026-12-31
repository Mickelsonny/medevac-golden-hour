# Project
MBSE study of military medical evacuation against the 60-minute "golden hour". SysML v2, AnyLogic PLE, V&V.

# Rules
- Never edit anything inside a `_alp` folder or an `.alpx` file. Model changes are made in AnyLogic.
- Give AnyLogic code as short Java snippets, and say which element and field each goes in.
- Keep it simple. Make small changes and don't restructure files without asking.
- Units: minutes and nautical miles.
- Never invent results, sources or parameter values. Mark unsourced values as placeholders.
- Do not change `verification/reference_model.py` just to make it agree with AnyLogic. Find the cause.
- If a requirement, assumption or test changes, say which other docs and SysML elements need updating.

# Where things are
- `sysml/medevac.sysml`: system model
- `docs/requirements.md`: requirement IDs and time budget
- `docs/model-design.md`: what to build, with element names
- `docs/verification.md`: tests and expected values

# Current goal
Milestone 1: finish the SysML requirements and time budget.
