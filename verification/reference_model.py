"""Independent check of the AnyLogic model, using only the Python standard library.

Run: python verification/reference_model.py
It mirrors docs/model-design.md. All times are minutes and distances are nautical miles.
"""
import heapq
import math
import random
import statistics as st

SPEED = 152 / 60  # nautical miles per minute
BASE, MAIN, FORWARD = (0, 0), (0, 0), (19, 0)
ZONES = [(30, 20), (38, 0), (25, -20)]


def flight(a, b, rng):
    mode = math.dist(a, b) / SPEED
    if mode == 0:
        return 0.0
    return mode if rng is None else max(0, rng.triangular(mode - 5, mode + 5, mode))


def truncated_normal(rng, mean, sd):
    while True:
        x = rng.gauss(mean, sd)
        if x >= 0:
            return x


def mission(pickup, hospital, rng):
    """Return (dispatch-to-handoff, dispatch-to-back-at-base)."""
    prep = 20 if rng is None else truncated_normal(rng, 20, 5)
    load = 10 if rng is None else rng.triangular(5, 15, 10)
    offload = 5 if rng is None else truncated_normal(rng, 5, 2)
    out = flight(BASE, pickup, rng)
    inbound = flight(pickup, hospital, rng)
    care = prep + out + load + inbound + offload
    return care, care + flight(hospital, BASE, rng)


def simulate(requests, helicopters, urgent_first, forward_open, rng, horizon):
    """requests: list of (time, urgency, pickup). Returns (urgency, response) pairs."""
    hospital = FORWARD if forward_open else MAIN
    free = [0.0] * helicopters
    heapq.heapify(free)
    pending = sorted(requests)
    queue, done, i = [], [], 0
    while i < len(pending) or queue:
        now = heapq.heappop(free)
        if not queue:
            now = max(now, pending[i][0])
        while i < len(pending) and pending[i][0] <= now:
            t, u, z = pending[i]
            heapq.heappush(queue, ((-u if urgent_first else 0), t, i, u, z))
            i += 1
        _, t, _, u, z = heapq.heappop(queue)
        care, cycle = mission(z, hospital, rng)
        if now + care <= horizon:
            done.append((u, now + care - t))
        heapq.heappush(free, now + cycle)
    return done


def experiment(helicopters, urgent_first, forward_open, reps=300, hours=72, rate=1.0):
    pct, mean = [], []
    for seed in range(reps):
        rng = random.Random(seed)
        t, reqs = 0.0, []
        while True:
            t += rng.expovariate(rate / 60)
            if t > hours * 60:
                break
            u = rng.choices([3, 2, 1], [1, 2, 4])[0]
            reqs.append((t, u, rng.choice(ZONES)))
        urgent = [r for u, r in simulate(reqs, helicopters, urgent_first,
                                         forward_open, rng, hours * 60) if u == 3]
        if urgent:
            pct.append(100 * sum(r <= 60 for r in urgent) / len(urgent))
            mean.append(st.mean(urgent))
    half = 1.96 * st.stdev(pct) / math.sqrt(len(pct))
    return st.mean(pct), half, st.mean(mean)


if __name__ == "__main__":
    east = (38, 0)
    print("T1 forward team open:  ", mission(east, FORWARD, None))
    print("T2 forward team closed:", mission(east, MAIN, None))
    print("T3 two calls, one helicopter:",
          simulate([(0, 1, east), (1, 3, east)], 1, False, True, None, 1e9))
    print("T4 routine waits for urgent:",
          simulate([(0, 1, east), (1, 1, east), (2, 3, east)], 1, True, True, None, 1e9))
    print("\nhelicopters  policy        forward team  urgent within 60 min    mean urgent")
    for fwd in (True, False):
        for h in (1, 2, 3, 4):
            for pol in (False, True):
                p, ci, m = experiment(h, pol, fwd)
                print(f"{h:>6}       {'urgent first' if pol else 'first come  '}  "
                      f"{'open  ' if fwd else 'closed'}        {p:5.1f}% +/- {ci:3.1f}         {m:6.1f} min")
