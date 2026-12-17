"""Economy pacing simulator: how long do players take to reach each upgrade and milestone?

    python3 pacing.py economy.example.json            # simulate, print medians, check targets
    python3 pacing.py my_economy.json --players 1000 --seed 7

Mirror the game's Config module in the JSON, change a number, run again. Exit code 1 if any
target fails, so it can run in CI after every balance change.

The simulated players never get bored, never misplay on purpose and always buy the cheapest
affordable upgrade. So this proves the *pacing*, not the fun. Five silent playtesters prove
the fun.

Config keys (see economy.example.json):
  players            how many simulated players (default 300)
  hours              how long each one plays, in total (default 6)
  loop.seconds       seconds per loop for loop 1, 2, 3 ... (the last value repeats)
  loop.income        currency for one successful loop, before upgrades
  loop.spread        +/- random spread on income (0.25 = 75%..125%)
  loop.fail_chance   chance a loop fails
  loop.fail_income   share of income still paid on a failed loop
  upgrades[]         {name, cost, mult}: income is multiplied by every owned upgrade's mult
  milestones[]       {name, earned}: lifetime earnings thresholds (the long-term goals)
  targets[]          {upgrades: n, by_min: m} or {milestone: name, by_min: m}
  minutes_per_day    for converting long goals into days of play (default 20)
"""
import argparse
import json
import random
import statistics as st
import sys


def simulate(cfg, seed):
    r = random.Random(seed)
    loop = cfg["loop"]
    secs = loop["seconds"]
    ups = sorted(cfg.get("upgrades", []), key=lambda u: u["cost"])
    miles = sorted(cfg.get("milestones", []), key=lambda m: m["earned"])
    horizon = cfg.get("hours", 6) * 3600
    t = cash = earned = 0.0
    mult, bought, n = 1.0, 0, 0
    up_at, mile_at = {}, {}
    while t < horizon and (bought < len(ups) or len(mile_at) < len(miles)):
        t += secs[min(n, len(secs) - 1)] * r.uniform(0.9, 1.1)
        n += 1
        pay = loop["income"] * mult * r.uniform(1 - loop.get("spread", 0), 1 + loop.get("spread", 0))
        if r.random() < loop.get("fail_chance", 0):
            pay *= loop.get("fail_income", 0)
        cash += pay
        earned += pay
        while bought < len(ups) and cash >= ups[bought]["cost"]:
            cash -= ups[bought]["cost"]
            mult *= ups[bought].get("mult", 1.0)
            bought += 1
            up_at.setdefault(bought, t)
        for m in miles:
            if earned >= m["earned"]:
                mile_at.setdefault(m["name"], t)
    return up_at, mile_at


def median_minutes(runs, key, index):
    got = [run[index][key] / 60 for run in runs if key in run[index]]
    return (st.median(got), len(got)) if got else (None, 0)


def fmt(minutes):
    if minutes is None:
        return "never"
    return f"{minutes:6.1f} min" if minutes < 120 else f"{minutes / 60:6.1f} h  "


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("config")
    ap.add_argument("--players", type=int)
    ap.add_argument("--seed", type=int, default=1)
    a = ap.parse_args()
    with open(a.config, encoding="utf-8") as f:
        cfg = json.load(f)
    players = a.players or cfg.get("players", 300)
    runs = [simulate(cfg, a.seed * 100003 + i) for i in range(players)]
    per_day = cfg.get("minutes_per_day", 20)

    ups = sorted(cfg.get("upgrades", []), key=lambda u: u["cost"])
    print(f"{players} simulated players, {cfg.get('hours', 6)} h each. Medians (share who got there):\n")
    print("Upgrades bought")
    for i in sorted({1, 2, 4, 8, len(ups) // 2, len(ups)} - {0}):
        if i <= len(ups):
            m, k = median_minutes(runs, i, 0)
            print(f"  {i:3} of {len(ups)}  {fmt(m)}  ({100 * k // players}%)")
    print("\nMilestones (lifetime earnings)")
    for ms in sorted(cfg.get("milestones", []), key=lambda m: m["earned"]):
        m, k = median_minutes(runs, ms["name"], 1)
        days = f"  ≈ {m / per_day:4.1f} days at {per_day} min/day" if m else ""
        print(f"  {ms['name']:<14} {fmt(m)}  ({100 * k // players}%){days}")

    failed = 0
    if cfg.get("targets"):
        print("\nTargets")
    for tg in cfg.get("targets", []):
        if "upgrades" in tg:
            label, (m, _) = f"{tg['upgrades']} upgrade(s)", median_minutes(runs, tg["upgrades"], 0)
        else:
            label, (m, _) = f"milestone '{tg['milestone']}'", median_minutes(runs, tg["milestone"], 1)
        ok = m is not None and m <= tg["by_min"]
        failed += not ok
        print(f"  {'PASS' if ok else 'FAIL'}  {label} by {tg['by_min']} min (median {fmt(m).strip()})")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
