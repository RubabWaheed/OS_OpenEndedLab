import json
def run(procs, algo):
    # procs: list of (name, at, bt)
    left = list(procs); t = 0; done = {}; order = []; log = []; gantt = []
    while left:
        avail = [p for p in left if p[1] <= t]
        if not avail:
            nxt = min(p[1] for p in left)
            gantt.append(("IDLE", t, nxt)); log.append(f"t={t}: no process has arrived, CPU idle until t={nxt}")
            t = nxt; continue
        if algo == "FCFS":
            p = min(avail, key=lambda x: (x[1], x[0]))
            log.append(f"t={t}: pick {p[0]} (earliest arrival among {[a[0] for a in avail]})")
        else:
            p = min(avail, key=lambda x: (x[2], x[1], x[0]))
            log.append(f"t={t}: available {[a[0]+'(bt='+str(a[2])+')' for a in avail]} -> pick {p[0]} (smallest burst = {p[2]})")
        st = t; t += p[2]
        done[p[0]] = dict(at=p[1], bt=p[2], st=st, ct=t, tat=t-p[1], wt=t-p[1]-p[2])
        gantt.append((p[0], st, t)); order.append(p[0]); left.remove(p)
    n = len(procs)
    avg_wt = sum(d['wt'] for d in done.values())/n; avg_tat = sum(d['tat'] for d in done.values())/n
    return dict(order=order, log=log, gantt=gantt, rows=done, avg_wt=avg_wt, avg_tat=avg_tat)
sets = {
 "A": [("P1",0,6),("P2",2,4),("P3",3,1),("P4",5,7),("P5",6,2),("P6",8,3)],
 "B": [("P1",0,7),("P2",1,3),("P3",2,4),("P4",4,1),("P5",5,5)],
 "C": [("P1",3,5),("P2",4,2),("P3",5,4),("P4",6,2),("P5",9,1),("P6",10,3)],
}
out = {}
for k, ps in sets.items():
    out[k] = dict(procs=ps, FCFS=run(ps,"FCFS"), SJF=run(ps,"SJF"))
json.dump(out, open("sched.json","w"), indent=1)
for k in out:
    print("=== SET", k)
    for a in ("FCFS","SJF"):
        r = out[k][a]
        print(a, "order", r["order"], "avgWT %.2f avgTAT %.2f" % (r["avg_wt"], r["avg_tat"]))
        print("  gantt", " ".join(f"|{g[0]}({g[1]}-{g[2]})" for g in r["gantt"]))
        for n, d in r["rows"].items(): print("  ", n, d)
        assert all(d['wt']==d['tat']-d['bt'] for d in r['rows'].values())
        for l in r["log"]: print("   ", l)
    print("diff avgWT", round(out[k]["FCFS"]["avg_wt"]-out[k]["SJF"]["avg_wt"],2))
