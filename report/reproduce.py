"""Recalculate the published paired endpoint from the frozen timing ledger."""
import gzip
import hashlib
import json
import math
import random
import statistics
from collections import Counter, defaultdict
from pathlib import Path

root=Path(__file__).resolve().parent
raw=gzip.decompress((root/"cases.jsonl.gz").read_bytes())
ref=json.loads((root/"summary.json").read_text())
def check(ok):
    if not ok:
        raise ValueError("ED-IM ledger disagreement")

check(hashlib.sha256(raw).hexdigest()==ref["uncompressed_sha256"])
rows=[json.loads(row) for row in raw.splitlines()]
check(len(rows)==len({(r["seed"],r["arm"]) for r in rows})==768)
check(Counter(r["seed"] for r in rows)=={i:2 for i in range(41000,41384)})
delta=defaultdict(int)
by_order=defaultdict(list)
by_attempt=defaultdict(int)
totals={key:[0]*3 for key in ("direct","hint")}
sizes=Counter()
for row in rows:
    ids=row["ids"]
    check(ids==sorted(set(ids)) and all(1<=i<=380 for i in ids))
    check(row["local"]==("unsat" if ids else None))
    if ids:
        sizes[len(ids)]+=1
    check(len(row["repeats"])==3)
    for rep,sample in enumerate(row["repeats"]):
        diff=sample["hint"]["total_ns"]-sample["direct"]["total_ns"]
        delta[row["seed"]]+=diff/3e9
        by_order[sample["first"]].append(diff)
        by_attempt[bool(ids)]+=diff
        for key in totals:
            totals[key][rep]+=sample[key]["total_ns"]/1e9
check(sum(sizes.values())==ref["attempts"]==ref["local_unsat"]==303)
for key in totals:
    check(all(math.isclose(a,b,abs_tol=1e-11) for a,b in zip(totals[key],ref["totals_s"][key],strict=True)))
    print(key,statistics.mean(totals[key]))
vals=[delta[i] for i in sorted(delta)]
rng=random.Random(408)
draws=sorted(math.fsum(rng.choices(vals,k=len(vals))) for _ in range(10000))
ci=[draws[249],draws[9749]]
check(math.fsum(vals)==ref["paired_delta_s"] and ci==ref["paired_ci95_s"])
print("paired seconds",math.fsum(vals),ci)
print("percent",100*math.fsum(vals)/statistics.mean(totals["direct"]))
print("sizes",dict(sorted(sizes.items())))
print("delta, seconds by attempted extraction",{k:v/3e9 for k,v in by_attempt.items()})
print("delta, ms by first route",{k:statistics.mean(v)/1e6 for k,v in by_order.items()})
