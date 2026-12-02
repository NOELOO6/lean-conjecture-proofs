"""Numerical exploration of the unique-minimum test through 2z-1.
The optional exclusions use the difference lemmas of @masmt555, JetfiRex,
@holoiii and @abjiang22 in LeftToSolve mo-489584.R2. This search is outside
the Lean proof. A budget overrun is unknown. Run with a positive power of
two as the argument. Credits: @NOELOO6 with Codex."""
import sys
B=int(sys.argv[1])
assert B > 0 and B.bit_count() == 1
powers=[2**i for i in range(B.bit_length())]
bad={x-y for x in powers for y in powers if y<x}
possible=[];unknown=[];cost=0
for r in range(1,B):
 if r in bad:continue
 u=B+2*r
 remaining=3000
 def dfs(chosen,possible):
  global remaining
  remaining-=1
  from collections import Counter
  co=set(powers)|{B+v for v in chosen}
  if max(Counter(x-y for x in co for y in co if x>y).values(),default=0)>2:return
  if remaining<0:raise TimeoutError()
  best=possible
  tie=False
  for t in range(r+1,u):
   weights=[((t-v)//B+((t-v)%B).bit_count()) for v in chosen if v<=t]
   w=min(weights)
   if weights.count(w)==1:continue
   cand={v for v in possible if v<=t and (t-v).bit_count()<w}
   if not cand:return
   if not tie or len(cand)<len(best):best=cand;tie=True
  if not tie:return chosen
  for v in sorted(best):
   possible=possible-{v}
   ans=dfs(chosen|{v},{x for x in possible if abs(x-v) not in bad})
   if ans:return ans
 try:
  ans=dfs({0,r},{v for v in range(r+1,u) if v not in bad and v-r not in bad})
  if ans:possible.append(r)
 except TimeoutError:unknown.append(r)
 cost+=3000-remaining
print(B,'remaining',possible[:20],len(possible),'unknown',len(unknown),'cost',cost)
