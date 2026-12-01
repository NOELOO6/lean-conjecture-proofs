"""Generate signed LMO layer sums. Lean checks the supplied row totals independently."""
from pathlib import Path
import math,sys,re,bisect
from render_dag import balanced_choices
from render_ranges import paired
from render_frozen import prime_counts
from render_factor_table import make as make_factors
from render_prime_index import make as make_index
w=Path(__file__).parent
endpoint=[0,4,25,168,1229,9592,78498,664579,5761455,50847534,455052511,4118054813,37607912018,346065536839,3204941750802,29844570422669,279238341033925]
def generate(e,rough,alpha=1,optimized=False,shared=None,paged=False,page_blocks=32,block_limit=1024,anchors=False,flag_width=None,upper_hyper=False):
    x=10**e-1
    z=round(x**(1/3))
    while x>=(z+1)**3:z+=1
    y=z*alpha;r=math.isqrt(x);limit=max(r,x//(y+1))
    hint=w/f'wheel{e}-hints.txt'
    if hint.exists():
        with hint.open() as f:actual,b,c,total,rank_limit,natural=map(int,f.readline().split())
        assert actual==limit
        flags=prime_counts(y);ps=[p for p in range(2,y+1) if flags[p]];assert len(ps)==b
    else:
        flags=prime_counts(limit)
        ps=[p for p in range(2,y+1) if flags[p]]
        prim=[p for p in range(y+1,r+1) if flags[p]]
        pi=0;prev=0;total=0
        for p in reversed(prim):
            t=x//p;pi+=flags.count(1,prev+1,t+1);prev=t;total+=pi
        b=len(ps);c=b+len(prim)
    ph=endpoint[e]+1+total+(b*(b-1)-c*(c-1))//2-b
    prefix=f'Lmo{e}';ns='FiroozCount.'+prefix;look=f'WordCert{e}';groups={}
    lookup_module=f'Word{e}Table'
    if shared:
        look,lookup_module,limit=shared
        assert y<=limit

    def write(label,imports,body,phase):
        name=prefix+label;groups.setdefault(phase,[]).append(name)
        (w/(name+'.lean')).write_text('\n'.join(['import '+i for i in dict.fromkeys(imports)]+[
            'set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+body+['end '+ns])+'\n')
        return name
    if flag_width is not None: make_factors(prefix,y,True,flag_width)
    else: make_factors(prefix,y)
    indexed=make_index(prefix,y,ps)
    pre=[f'def pc := {look}.pc','def sel := primeBit',
         f'theorem ranks : ∀ t≤{limit},pc t=t.primeCounting := {look}.oracle',
         f'theorem bit_ok (n : ℕ) (h : n≤{y}) : sel n=decide n.Prime := primeBit_ok n h',
         f'theorem index_ok (n : ℕ) (fit : n≤{y}) (hp : n.Prime) : atPrime (pc n-1)=n := by',
         f'  rw [ranks n (by omega)];exact index_actual n fit hp',
         f'theorem topRank : pc {y}={len(ps)} := by decide +kernel']
    extra=[]
    if optimized:
        from render_dense import make as make_dense
        extra=[make_dense(w,prefix,y,ps),'ClusterHint']
        pre[0]=f'def pc := preferDense smallRank {look}.pc {y}'
        pre[2]=f'theorem ranks : ∀ t≤{limit},pc t=t.primeCounting := preferDense_ok small_rank_ok {look}.oracle'
        pre.append(f'theorem actual_top : ({y}:ℕ).primeCounting={len(ps)} := (ranks {y} (by decide)).symm.trans topRank')
    common=write('Table',['LazyRow',f'{prefix}Factors',indexed,lookup_module,rough+'Table','DagCount']+extra,pre,'base')
    def aggregate(body,key,lower,end,expression,joiner,leaf=None,block=256,owner=None,page_deps=None):
        chunks=[]
        block=min(block,block_limit)
        page_size=block*page_blocks
        if paged and owner and end-lower>page_size:
            for lo in range(lower,end,page_size):
                hi=min(end,lo+page_size);child=[]
                v,h=aggregate(child,key,lo,hi,expression,joiner,leaf,block)
                module=write(f'Band{key}At{lo}',[owner],child,'pages')
                page_deps.append(module)
                chunks.append((lo,hi-lo,v,h))
        else:
            starts=list(range(lower,end,block)) or [lower]
            for lo in starts:
                num=min(block,end-lo);idx=key+str(lo);term=expression(lo,num)
                if leaf:
                    body.extend(leaf(lo,num,idx,term))
                else:
                    body += [f'def v{idx} : ℤ := eval% {term}',f'theorem c{idx} : {term}=v{idx} := by decide +kernel']
                chunks.append((lo,num,'v'+idx,'c'+idx))
        def merge(a,b):
            lo,num,v,h=a;lo2,n2,u,k=b;assert lo+num==lo2
            idx=f'{key}{lo}_{num+n2}';term=expression(lo,num+n2)
            body.extend([f'def v{idx} : ℤ := {v}+{u}',f'theorem c{idx} : {term}=v{idx} :=',
                '  '+joiner(lo,num,n2,v,u,h,k)])
            return lo,num+n2,'v'+idx,'c'+idx
        return paired(chunks,merge)[2:]
    body=[];ordinary_f=f'(fun m=>(phi210 ({x}/m):ℤ))'
    def weighted(f,p):
        base=f'weightedBand factors.least factors.sign {f} {p}'
        return (lambda lo,n:f'{base} {lo} {n}',lambda l,a,b,v,u,h,k:f'band_join factors.least factors.sign {f} {p} {l} {a} {b} {v} {u} {h} {k}')
    ord_pages=[]
    v,h=aggregate(body,'o',0,y,*weighted(ordinary_f,7),owner=common,page_deps=ord_pages)
    body += [f'def ordV := {v}',f'theorem ordC : ordinary {x} {y}=ordV := computed_ordinary factors factor_ok {h}']
    ord_mod=write('Ordinary',[common]+ord_pages,body,'rows')
    recipes=[ord_pages+[ord_mod]]
    if anchors:
        from render_anchors import numeric_anchors
        iz=bisect.bisect_right(ps,z)
        val=numeric_anchors(x,y)
        tail=(b-iz)*(b-iz-1)//2
        output=[f'theorem ordinary_exact : ordinary {x} {y}=({val}:ℤ) := ordC.trans (by decide +kernel)',
          f'theorem high_exact : layerSum {x} {y} {z+1} {y-z}=(-{tail}:ℤ) :=',
          f'  counted_trivial_tail (n:={b}) (m:={iz}) ranks (by decide) (by decide) (by decide) (by decide) (by decide) topRank (by decide +kernel)']
        last=write('Anchors',[ord_mod],output,'anchors')
        with (w/(last+'.lean')).open('a') as f:
            f.write(f'#print axioms {ns}.ordinary_exact\n#print axioms {ns}.high_exact\n')
        (w/(prefix+'-ordinary-pages.txt')).write_text('\n'.join(ord_pages)+'\n')
        (w/(prefix+'-table.txt')).write_text(common+'\n')
        print(f'{prefix}: x={x}, y={y}, exact ordinary hint {val}, upper triangular hint {-tail}',flush=True)
        return
    segments=[];parts=[ord_mod];prev=7
    stop=z
    if upper_hyper:
        from render_hyper_rows import generate as generate_hyper
        stop=max(math.isqrt(x//y),math.isqrt(math.isqrt(x)),math.isqrt(y))
        hypermods=generate_hyper(w,e,alpha)
        recipes.extend([[m] for m in hypermods[:-1]])
        parts.append(hypermods[-1])
    rows=[(i,p) for i,p in enumerate(ps) if 8<=p<=stop]
    for g in range(0,len(rows),8):
        body=[];fields=[];page_deps=[];owner=prefix+'Fields'+str(g//8) if paged else common
        for i,p in rows[g:g+8]:
            field=f'rf{p}'; frozen=p**4<=x
            base=('eval% ' if frozen else '')+f'fastLevels {p-1}'
            equality='by decide +kernel' if frozen else 'rfl'
            field_body=fields if paged else body
            field_body += [f'def ps{p} : List ℕ := {base}',f'theorem ps{p}_ok : ps{p}=fastLevels {p-1} := {equality}',
                f'def {field} := lazyRow {rough}.cache pc {limit} {p} (fun _=>ps{p}) {i}',
                f'theorem rs{p} (t : ℕ) : {field} t=phi t ({p}-1).factorial :=',
                f'  lazyRow_spec (levels:=fun _=>ps{p}) {rough}.valid ranks (by decide) ps{p}_ok ((by decide +kernel : {i}=pc {p-1}).trans (ranks _ (by decide))) t']
            f=f'(fun q=>({field} ({x}/({p}*q)):ℤ))'
            if y>=p*p:
                v,h=aggregate(body,f'm{p}x',y//p,y,*weighted(f,p),owner=owner,page_deps=page_deps); val=v
                proof=f'numerical_mu_row factors factor_ok {field} rs{p} {h}'
            else:
                def expr(lo,n):return f'sliceValues atPrime {f} {lo} {n}'
                def join(l,a,b,v,u,h,k):return f'sliceValues_join atPrime {f} {l} {a} {b} {v} {u} {h} {k}'
                cut=max(p,min(y,x//(p*p)));mid=bisect.bisect_right(ps,cut)
                def cluster(lo,n,idx,term):
                    cv=f'(clusterValue smallRank atPrime {field} {x} {y} {p} {lo} {n}:ℤ)'
                    return [f'def v{idx} : ℤ := eval% {cv}',f'theorem ec{idx} : {cv}=v{idx} := by decide +kernel',
                      f'theorem c{idx} : {term}=v{idx} := computed_cluster index_actual rs{p} (by decide) actual_top {lo} {n} (by decide) ec{idx}']
                v,h=aggregate(body,f'p{p}x',i+1,mid,expr,join,cluster if optimized else None,1024 if optimized and not frozen else 256,owner=owner,page_deps=page_deps);val=f'(-({v}+({len(ps)-mid}:ℤ)))'
                proof=f'split_pair_row (pc:=pc) (sel:=sel) (cut:={cut}) (base:={i+1}) (mid:={mid}) (top:={len(ps)}) {field} ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs{p} {h}'
            body += [f'def rv{p} : ℤ := {val}',f'theorem cr{p} : crossed {x} {y} {p}=rv{p} := {proof}',
                f'theorem sl{p} : layerSum {x} {y} {prev+1} {p-prev}=rv{p} := single_layer (by decide +kernel) cr{p}']
            segments.append((prev+1,p-prev,'rv'+str(p),'sl'+str(p)));prev=p
        if paged:write('Fields'+str(g//8),[common],fields,'fields')
        row=write('Row'+str(g//8),[owner]+page_deps,body,'rows')
        parts.append(row)
        recipes.append(([owner] if paged else [])+page_deps+[row])
    out=[]
    if prev<stop:
        out.append(f'theorem tail_empty : layerSum {x} {y} {prev+1} {stop-prev}=0 := none_layers (by decide +kernel)')
        segments.append((prev+1,stop-prev,'(0:ℤ)','tail_empty'))
    if upper_hyper:
        line=next(v for v in (w/f'Hyper{e}Result.lean').read_text().splitlines() if v.startswith('theorem hyper_exact'))
        value=re.search(r'=\((-?\d+):ℤ\)',line)[1]
        segments.append((stop+1,z-stop,f'({value}:ℤ)','hyper_exact'))
    if z<y:
        iz=bisect.bisect_right(ps,z);v='(-'+str((b-iz)*(b-iz-1)//2)+':ℤ)'
        out.append(f'theorem high_tail : layerSum {x} {y} {z+1} {y-z}={v} := counted_trivial_tail (n:={b}) (m:={iz}) ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)')
        segments.append((z+1,y-z,v,'high_tail'))
    def merge_layers(a,b):
        l,z,v,h=a;ll,zz,vv,hh=b;assert l+z==ll
        tag=f'l{l}_{z+zz}';out.extend([f'def v{tag} : ℤ := {v}+{vv}',f'theorem c{tag} : layerSum {x} {y} {l} {z+zz}=v{tag} := layer_join {x} {y} {l} {z} {zz} {v} {vv} {h} {hh}'])
        return l,z+zz,'v'+tag,'c'+tag
    _,_,v,h=paired(segments,merge_layers)
    out.extend([f'theorem phi_result : phi {x} ({y}:ℕ).factorial={ph} := count_layers (first:=ordV) (sums:={v}) (by decide) ordC {h} (by decide +kernel)'])
    end=write('Phi',parts,out,'phi')
    with (w/(end+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.phi_result\n')
    for phase,mods in groups.items():(w/f'{prefix}-{phase}.txt').write_text('\n'.join(mods)+'\n')
    if paged:
        (w/(prefix+'-recipes.txt')).write_text('\n'.join(' '.join(t) for t in recipes)+'\n')
    print(f'{prefix}: x={x} y={y} phi={ph} prime layers={len(rows)}')
if __name__=='__main__':generate(int(sys.argv[1]),sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 1,len(sys.argv)>4 and sys.argv[4]=='cluster')
