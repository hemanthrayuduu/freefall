import random
from freefall.tasks import queue
R=random.Random(7); n=bad=0
for _ in range(60000):
    pad=R.choice(["  ","    ","\t","   "]); k=R.randint(2,9); out=[]; items=[]
    for i in range(1,k+1):
        text=f"task {i}"; out.append(f"{pad}{i}. {text}"); item=text
        kind=R.choice(["","","bullets","steps"])
        for j in range(1,R.randint(2,4)) if kind else ():
            ln=f"{pad*2}  "+(f"- part {j}" if kind=="bullets" else f"{j}. step {j}")
            out.append(ln); item+="\n"+ln
        items.append(item)
    t="\n".join(out); n+=1
    a=queue.split(t); b=queue.split(t.strip())
    if not (a and b and a.items==items==b.items): bad+=1; ex=t
print("random indented lists:",n,"changed by trimming or mis-split:",bad)
if bad: print(repr(ex[:300]))
