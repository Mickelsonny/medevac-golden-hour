# Model design

Use these exact names so the snippets work. Model time unit: **minutes**.

## Agent type `EvacRequest`
Variables: `int urgency` (3 urgent, 2 priority, 1 routine), `int zone`, `double receivedAt`

## Main: parameters
| Type | Name | Default |
|---|---|---|
| int | `nHelicopters` | 2 |
| double | `callsPerHour` | 1 |
| double | `prepMean` | 20 |
| boolean | `urgentFirst` | false |
| boolean | `forwardOpen` | true |
| boolean | `variability` | true |
| boolean | `testMode` | false |
| int | `testCalls` | 1 |

## Main: variables and statistics
- `double[] zoneX` = `{30, 38, 25}` and `double[] zoneY` = `{20, 0, -20}`
- `int nCalls`, `int urgentTotal`, `int urgentOnTime`, all starting at 0
- Statistics `urgentTimes`

## Main: functions
`flightMin(double x1, double y1, double x2, double y2)`, returns `double`:
```java
double mode = Math.hypot(x2 - x1, y2 - y1) / (152.0 / 60);
if (mode == 0 || !variability) return mode;
return Math.max(0, triangular(mode - 5, mode + 5, mode));
```
`hospitalX()`, returns `double` (every hospital has y = 0):
```java
return forwardOpen ? 19 : 0;
```
`pickUrgency()`, returns `int`:
```java
double u = uniform(0, 7);
return u < 1 ? 3 : (u < 3 ? 2 : 1);
```

## Main: flowchart
Set the agent type of every block to `EvacRequest`. Select **Maximum capacity** on every Delay, and **Maximum queue capacity** on the Seize.

| # | Block | Name | Key settings |
|---|---|---|---|
| 1 | Source | `calls` | Interarrival time `testMode ? 1 : exponential(callsPerHour / 60.0)`. Limit arrivals to `testMode ? testCalls : 1000000`. On at exit: code A |
| 2 | Seize | `seizeHelicopter` | 1 unit of `helicopters`. Task priority `urgentFirst ? agent.urgency : 0` |
| 3 | Delay | `prepare` | `variability ? normal(0, 1000, prepMean, 5) : prepMean` |
| 4 | Delay | `flyToPickup` | `flightMin(0, 0, zoneX[agent.zone], zoneY[agent.zone])` |
| 5 | Delay | `load` | `variability ? triangular(5, 15, 10) : 10` |
| 6 | Delay | `flyToHospital` | `flightMin(zoneX[agent.zone], zoneY[agent.zone], hospitalX(), 0)` |
| 7 | Delay | `handOff` | `variability ? normal(0, 1000, 5, 2) : 5`. On exit: code B |
| 8 | Delay | `returnToBase` | `flightMin(hospitalX(), 0, 0, 0)` |
| 9 | Release | `releaseHelicopter` | All resources seized by `seizeHelicopter` |
| 10 | Sink | `done` | |

Also add a ResourcePool named `helicopters` with capacity `nHelicopters`.

**Code A** (`calls`, On at exit):
```java
nCalls++;
agent.receivedAt = time();
if (testMode) {
    agent.zone = 1;
    agent.urgency = (nCalls == testCalls) ? 3 : 1;
} else {
    agent.zone = uniform_discr(0, 2);
    agent.urgency = pickUrgency();
}
```
**Code B** (`handOff`, On exit):
```java
double response = time() - agent.receivedAt;
if (testMode) traceln("urgency " + agent.urgency + ": " + response + " min");
if (agent.urgency == 3) {
    urgentTotal++;
    urgentTimes.add(response);
    if (response <= 60) urgentOnTime++;
}
```
The request keeps the helicopter while it flies home, but its own clock stops at handoff.

## Outputs
- `urgentOnTimePct`, percent of urgent patients on time: `urgentTotal == 0 ? 0 : 100.0 * urgentOnTime / urgentTotal`
- `urgentMeanMin`, mean urgent time in minutes: `urgentTimes.mean()`
- `fleetUsePct`, percent of fleet in use: `100.0 * helicopters.utilization()`

Patients still in the system when a run ends are not counted, which makes an overloaded system look better than it is.

## After V1: helicopters as agents
1. Create an agent type `Helicopter` and set it as the new resource unit in `helicopters`.
2. Give it a statechart: Idle, Preparing, FlyingToPickup, Loading, FlyingToHospital, HandingOff, Returning.
3. Store the assigned helicopter on the request, and send it a message as each phase starts.
4. Place the base, hospitals and zones on a map and animate the flights.

T1 to T6 must still pass afterward.
