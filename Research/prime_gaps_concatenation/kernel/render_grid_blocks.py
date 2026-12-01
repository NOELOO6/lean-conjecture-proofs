"""Generate composable proofs for a binary least-factor grid."""
from pathlib import Path
import struct
from render_ranges import paired
from render_dag import balanced_choices

def blocks(w,source,name,backup,pilot=False,prior=None,family_origin=None,selected=None,tests_per_module=128):
    w=Path(w)
    w.mkdir(exist_ok=True)
    stream=Path(source).open('rb')
    def nums(n):
        return list(struct.unpack('<'+'I'*n,stream.read(4*n)))
    width,tiles,levels,num_planes=nums(4)
    ps=nums(levels);m=levels-1
    assert width%16==0 and ps[0]==5
    span=width//8*30; groups={}
    opening=('open '+(family_origin or prior[0])+'\n') if prior else ''
    def write(tail,deps,ls,phase):
        mod=name+tail
        groups.setdefault(phase,[]).append(mod)
        (w/(mod+'.lean')).write_text('\n'.join('import '+s for s in deps)+f'\nnamespace FiroozCount.{name}\nopen Wheel30\n{opening}set_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'+ '\n'.join(ls)+f'\nend FiroozCount.{name}\n')
        return mod
    def check_range(test,tag,lo,end,size):
        ls=[];items=[]
        for i in range(lo,end,size):
            hi=min(i+size,end);nm=f'{tag}c{i}'
            ls.append(f'theorem {nm} : ∀ i, {i} ≤ i → i < {hi} → {test} i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck {test} {i} {hi-i}=true)')
            items.append((i,hi,nm))
        return ls,items
    def join(items,test,tag,ls):
        def merge(a,b):
            lo,mid,lh=a;start,hi,rh=b;assert start==mid
            nm=f'{tag}j{lo}_{hi}'
            ls.append(f'theorem {nm} : ∀ i, {lo} ≤ i → i < {hi} → {test} i=true := check_join {lh} {rh}')
            return lo,hi,nm
        return paired(items,merge)
    if prior:
        prior_name,skip=prior
        assert 1<skip<tiles
        family=(family_origin or prior_name)+'Family'
    else:
        skip=0
        frozen=[]; selectors=[]
        for lo in range(0,m,24):
            vals=ps[lo+1:min(lo+25,m+1)];sym='row'+str(lo)
            frozen.append(write('Rows'+str(lo),['RoughBlocks'],[
                f'def {sym} : Array SweepRow := eval% ((#['+','.join(map(str,vals))+f'] : Array ℕ).map (sweepRow {width}))'],'families'))
            selectors.append((lo,f'({sym}[i-{lo}]?.getD (.dense 1 0))'))
        prime_pages=[]
        for lo in range(0,len(ps),16):
            value=sum(p<<(16*j) for j,p in enumerate(ps[lo:lo+16]))
            prime_pages.append((lo//16,hex(value)))
        base=write('Base',frozen,[
            'def primeWord (j : ℕ) : ℕ := '+balanced_choices(prime_pages,'j','0'),
            'def level (i : ℕ) := readField (primeWord (i/16)) (16*(i%16)) 16',
            'def row (i : ℕ) := '+balanced_choices(selectors,'i','(.dense 1 0)'),
            f'def familyTest (i : ℕ) := decide (level i<level (i+1) ∧ fastPrime (level (i+1))=true ∧ 5<level (i+1) ∧ emptyGap (level i) (level (i+1))=true ∧ row i=sweepRow {width} (level (i+1)))',
            'def counts (packed i : ℕ) := readField packed (32*i) 32'],'base')
        family_parts=[]; intervals=[]
        for low in range(0,m,24):
            ls,items=check_range('familyTest','ff',low,min(low+24,m),4)
            intervals.append(join(items,'familyTest','ff',ls))
            family_parts.append(write('VerifyRows'+str(low),[base],ls,'family-checks'))
        ls=[]
        fit=join(intervals,'familyTest','ff',ls)[2]
        facts=(f'theorem facts (i : ℕ) (h : i<{m}) : level i<level (i+1) ∧ '
               f'fastPrime (level (i+1))=true ∧ 5<level (i+1) ∧ emptyGap (level i) (level (i+1))=true ∧ '
               f'row i=sweepRow {width} (level (i+1)) := of_decide_eq_true ({fit} i (Nat.zero_le _) h)')
        ls += [facts,f'def family : SweepFamily {width} where','  level := level','  row := row',f'  size := {m}',
               '  first := by decide','  grows i h := (facts i h).1','  prime i h := (fastPrime_spec _).mp (facts i h).2.1',
               '  above i h := (facts i h).2.2.1','  gap i h := (facts i h).2.2.2.1','  exact_row i h := (facts i h).2.2.2.2']
        family=write('Family',family_parts,ls,'family-end')
    offset_before=0;last=0
    all_blocks=[(0,skip,f'{prior_name}.b0_{skip}',prior_name+'Table')] if prior else []
    for j in range(tiles):
        lo=j*span;hi=lo+span;start=j*width
        if j<skip or (selected is not None and j not in selected):
            stream.seek((width//8)*num_planes+levels*4,1)
            if j>=skip:all_blocks.append((j,j+1,'tile'+str(j),name+'Tile'+str(j)))
            continue
        if j:
            pos=stream.tell()
            stream.seek(pos-levels*4)
            offset_before=sum(v<<(32*i) for i,v in enumerate(nums(levels)))
        cols=[hex(int.from_bytes(stream.read(width//8),'little')) for _ in range(num_planes)]
        after=nums(levels)
        last=sum(v<<(32*i) for i,v in enumerate(after))
        mask=f'bits{j}';enter=f'start{j}';leave=f'end{j}';test=f'test{j}'
        data=write('Data'+str(j),[family],[
            f'def {mask} (i : ℕ) := greaterPlanes ['+','.join(cols)+'] i 0',
            f'def {enter} := counts {hex(offset_before)}',f'def {leave} := counts {hex(last)}',
            f'def {test} := nextTest (lanes:={width//16}) family {start} {mask} {enter} {leave}'],'data')
        packets=[];roots=[]
        for k in range(0,m,tests_per_module):
            ls,rows=check_range(test,'g'+str(j)+'_',k,min(m,k+tests_per_module),8)
            root=join(rows,test,'g'+str(j)+'_',ls)
            roots.append(root)
            packets.append(write(f'Tile{j}At{k}',[data],ls,'checks'))
        ls=[];node=join(roots,test,'g'+str(j)+'_',ls)[2]
        ls += [f'def tile{j} : RoughBlock level {enter} {leave} {m} {lo} {hi} :=',
               f'  ⟨localRead {mask} {enter} {width//16} {start},',
               f'    multiple_range_points (base:={start}) (lanes:={width//16}) family {mask} {enter} {leave}',
               '      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)',
               f'      (fun i h=>{node} i (Nat.zero_le _) h)⟩']
        block=write(f'Tile{j}',packets,ls,'blocks');all_blocks.append((j,j+1,'tile'+str(j),block))
        offset_before=last
    assert stream.read(1)==b'';stream.close()
    curr=all_blocks;lv=0
    while len(curr)>1:
        nxt=[]
        for j in range(0,len(curr),32):
            inputs=curr[j:j+32]
            if len(inputs)==1:nxt.append(inputs[0]);continue
            ls=[]
            def merge(a,b):
                l,mid,al,_=a;start,r,br,_=b;assert mid==start
                nm=f'b{l}_{r}'
                ls.append(f'def {nm} := joinBlock {al} {br}')
                return l,r,nm,None
            lo,hi,sym,_=paired(inputs,merge)
            mod=write(f'Range{lv}At{j}',[item[3] for item in inputs],ls,'join'+str(lv))
            nxt.append((lo,hi,sym,mod))
        curr=nxt;lv+=1
    _,_,sym,mod=curr[0]
    # Dense inverse lookup, checked for equality at every access by blockCache.
    reverse=[0]*(ps[-1]+1)
    for i,p in enumerate(ps):reverse[p]=i
    tabs=[hex(sum(v<<(16*j) for j,v in enumerate(reverse[i:i+64]))) for i in range(0,len(reverse),64)]
    fallback='(fun _ _=>none)' if backup=='None' else backup+'.cache'
    valid='(by intro p x v hp h; cases h)' if backup=='None' else backup+'.valid'
    ls=['def reverseWords : Array ℕ := #['+','.join(tabs)+']',
        'def index (p : ℕ) := readField (reverseWords[p/64]?.getD 0) (16*(p%64)) 16',
        f'def cache := blockCache {sym} index {fallback}',
        f'theorem valid : CacheSound cache := block_cache_sound {sym} index (by intro i;simp [start0,counts,readField]) {valid}']
    if pilot:ls+=['theorem sample : phi 2879 (43:ℕ).factorial=409 := (valid 43 2879 409 (by decide) (by decide +kernel)).symm',
                   'example : phi 960 (7:ℕ).factorial=219 := (valid 7 960 219 (by decide) (by decide +kernel)).symm']
    final=write('Table',[mod]+([] if backup=='None' else ['SmallCache' if backup=='Small' else backup+'Table']),ls,'end')
    with (w/(final+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{name}.valid\n')
    for phase,mods in groups.items():(w/(name+'-'+phase+'.txt')).write_text('\n'.join(mods)+'\n')
    return groups
if __name__=='__main__':
    import sys
    blocks(Path('.'),sys.argv[1],sys.argv[2],sys.argv[3])
