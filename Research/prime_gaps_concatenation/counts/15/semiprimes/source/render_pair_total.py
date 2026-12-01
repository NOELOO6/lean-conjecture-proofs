"""Assemble the already enumerated semiprime correction queries in bounded modules."""
from pathlib import Path
from render_ranges import paired
from render_wheel import parameters
def create(w,e,alpha):
    x,y,r,limit=parameters(e,alpha)
    ns=f'FiroozCount.WordCert{e}';pre=f'Total{e}'
    hint=(w/f'wheel{e}-hints.txt').open().readline()
    lim,piy,pir,total,ranklast,stride=map(int,hint.split());assert lim==limit
    size=int((w/f'word{e}-query-width.txt').read_text())
    mods=(w/f'word{e}-pairs.txt').read_text().split()
    def write(label,imports,rows):
        m=pre+label
        (w/(m+'.lean')).write_text('\n'.join('import '+x for x in imports)+f'\nnamespace {ns}\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'+'\n'.join(rows)+f'\nend {ns}\n')
        return m
    entries=[(lo,min(size,r+1-lo),'qv'+str(i),'qc'+str(i)) for i,lo in enumerate(range(y+1,r+1,size))]
    assert len(mods)==(len(entries)+7)//8
    groups=[];parts=[]
    def merge(a,b):
        l,al,lv,lh=a;start,bl,rv,rh=b;assert l+al==start
        value=f'pairTotal{l}_{al+bl}';prf='ok'+value
        lines.append(f'def {value} := {rv}+{lv}')
        lines.append(f'theorem {prf} : querySum sel valAt {l} {al+bl}={value} := pair_interval_join sel valAt {l} {al} {bl} {rv} {lv} {rh} {lh}')
        return l,al+bl,value,prf
    for i in range(0,len(mods),16):
        lines=[];groups.append(paired(entries[i*8:min((i+16)*8,len(entries))],merge))
        parts.append(write('Group'+str(i),['PairGroups']+mods[i:i+16],lines))
    lines=[];lo,ln,value,prf=paired(groups,merge)
    correction=total+piy*(piy-1)//2-pir*(pir-1)//2
    lines += [f'theorem total_queries : querySum sel valAt {lo} {ln}={total} := {prf}.trans (by decide +kernel)',
              f'theorem semiprime_correction : querySum sel valAt {lo} {ln}+triangleFast (pc {y})-triangleFast (pc {r})={correction} := by',
              '  rw [total_queries];decide +kernel']
    m=write('Result',parts,lines)
    with (w/(m+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.semiprime_correction\n')
    (w/f'pair-total-{e}-groups.txt').write_text('\n'.join(parts)+'\n')
    print(f'e={e}: sum of prime ranks {total}, semiprime correction {correction}',flush=True)
    return parts+[m]
if __name__=='__main__':
    import sys
    create(Path.cwd(),int(sys.argv[1]),4)
