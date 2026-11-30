"""Search for disjoint square tilings by the first n consecutive oblongs."""
import argparse
from ortools.sat.python import cp_model
from pathlib import Path
import json

def solve(n,sides,seconds,fixed=(),seed=1):
    assert sum(s*s for s in sides)==sum(k*(k+1) for k in range(1,n+1))
    m=cp_model.CpModel()
    by_tile=[[] for _ in range(n+1)]
    all_choices=[]
    for b,s in enumerate(sides):
        xs=[];ys=[];widths=[];heights=[];areas=[]
        boundary=[[] for _ in range(4)]
        corners=[[] for _ in range(4)]
        for k in range(1,min(n,s-1)+1):
            if fixed and ((k in fixed) != (b==0)):continue
            use=m.new_bool_var(f'u{b}_{k}')
            turn=m.new_bool_var(f'r{b}_{k}')
            m.add(turn<=use)
            w=m.new_int_var(k,k+1,'');h=m.new_int_var(k,k+1,'')
            m.add(w==k+turn);m.add(h==k+1-turn)
            x=m.new_int_var(0,s-k,'');y=m.new_int_var(0,s-k,'')
            x1=m.new_int_var(k,s,'');y1=m.new_int_var(k,s,'')
            m.add(x+w==x1);m.add(y+h==y1)
            xs.append(m.new_optional_interval_var(x,w,x1,use,''))
            ys.append(m.new_optional_interval_var(y,h,y1,use,''))
            widths.append(w);heights.append(h);areas.append(k*(k+1)*use)
            by_tile[k].append(use);all_choices.append((b,k,use,x,y,w,h))
            sides_touch=[]
            for j,(v,t) in enumerate([(x,0),(x1,s),(y,0),(y1,s)]):
                edge=m.new_bool_var('')
                m.add(v==t).only_enforce_if(edge)
                m.add(v!=t).only_enforce_if([use,~edge])
                m.add(edge<=use)
                rot=m.new_bool_var('')
                longer=(~turn if j<2 else turn)
                m.add_bool_and([longer,edge]).only_enforce_if(rot)
                m.add_bool_or([~longer,~edge,rot])
                boundary[j].append(k*edge+rot)
                sides_touch.append(edge)
            for j,(u,v) in enumerate([(0,2),(0,3),(1,2),(1,3)]):
                a,c=sides_touch[u],sides_touch[v]
                corn=m.new_bool_var('')
                m.add_bool_and([a,c]).only_enforce_if(corn)
                m.add_bool_or([~a,~c,corn])
                corners[j].append(corn)
            m.add(x==0).only_enforce_if(~use);m.add(y==0).only_enforce_if(~use)
        m.add_no_overlap_2d(xs,ys);m.add_cumulative(xs,heights,s);m.add_cumulative(ys,widths,s)
        m.add(sum(areas)==s*s)
        for terms in boundary:m.add(sum(terms)==s)
        for terms in corners:m.add_exactly_one(terms)
        # Choose bottom left to carry the largest of the four corner tiles.
        # Each of the other three corners is reachable by a square symmetry.
        for j in range(1,4):
            m.add(sum((t+1)*v for t,v in enumerate(corners[0])) >= sum((t+1)*v for t,v in enumerate(corners[j])))
    for row in by_tile[1:]:m.add_exactly_one(row)
    solver=cp_model.CpSolver();solver.parameters.max_time_in_seconds=seconds
    solver.parameters.num_search_workers=4;solver.parameters.random_seed=seed
    result=solver.solve(m); print(n,sides,solver.status_name(result),solver.wall_time,flush=True)
    if result in (cp_model.OPTIMAL,cp_model.FEASIBLE):
        data=[(b,k,solver.value(x),solver.value(y),solver.value(w),solver.value(h)) for b,k,u,x,y,w,h in all_choices if solver.value(u)]
        print(json.dumps(data));Path(f'witness-{n}-{sides[0]}.json').write_text(json.dumps(dict(n=n,sides=sides,rectangles=data)))
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('n',type=int);a.add_argument('sides');a.add_argument('seconds',type=int);a.add_argument('--seed',type=int,default=1)
    v=a.parse_args();solve(v.n,list(map(int,v.sides.split(','))),v.seconds,seed=v.seed)
