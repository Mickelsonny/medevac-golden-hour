# Golden Hour: MEDEVAC System Model

A model-based systems engineering (MBSE) study of military medical evacuation. It asks what it takes to get urgent casualties to a hospital within 60 minutes when a forward surgical team or helicopter is unavailable.

**Status:** in development. No results yet.

## Why 60 minutes
In 2009 the US Secretary of Defense mandated helicopter transport of critically injured casualties within 60 minutes. In a [study of the Afghanistan conflict](https://jamanetwork.com/journals/jamasurgery/fullarticle/2446845), median transport time fell from 90 to 43 minutes after the mandate.

## Approach
1. **Requirements and architecture** in SysML v2: the 60 minutes is split into a time budget for each mission phase.
2. **Simulation** in AnyLogic: urgent, priority and routine calls compete for a small helicopter fleet.
3. **Verification** against hand calculations and an independent Python model.
4. **Trade study** of fleet size, dispatch policy, response speed and surgical team availability.

```mermaid
flowchart LR
    A[Request] --> B[Wait for helicopter] --> C[Prepare] --> D[Fly to pickup] --> E[Load] --> F[Fly to hospital] --> G[Hand off]
    G --> H[Return to base]
```
The clock runs from request to handoff.

## Repository
| Path | Contents |
|---|---|
| `sysml/` | Requirements, structure, behavior and verification cases |
| `model/` | AnyLogic project (ALPX format) |
| `docs/` | Requirements, assumptions, design, tests, experiments, traceability |
| `verification/` | Independent Python check |
| `results/` | Exported data and charts |

## Limits
A concept-level personal learning project using public information only. The map is fictional and the model is not validated for operational or medical use. It measures time, not survival.
