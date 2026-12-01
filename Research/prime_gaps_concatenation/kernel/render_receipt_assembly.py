"""Cross-check every original sieve reference against its independently certified receipt."""
from pathlib import Path
from array import array
import os,sys
from render_forest import emit
from render_revealed import checks,packed

def index_file(w,path,n,groups):
    hints=array('I',[0])*n;seen=bytearray(n)
    for f,size,base in groups:
        with (w/f).open('rb') as stream:
            for j,record in enumerate(iter(lambda:stream.read(size),b'')):
                assert len(record)==size
                i=int.from_bytes(record[:4],'little')
                assert i<n and not seen[i]
                hints[i]=base+j;seen[i]=1
    if sys.byteorder!='little':hints.byteswap()
    with (w/path).open('wb') as out:hints.tofile(out)

def make(w,e):
    w=Path(w);ns=f'OriginalSieve{e}';lg=f'SieveLedger{e}';math=f'LedgerMath{e}';base=f'BaseLookups{e}'
    n,t,limit,last,cap,x,end=(57,31,2880,29,184,99999,181) if e==5 else (7387818,6075094,1006141440,6075082,400000,999999999999999,399989)
    low=(w/'lowC.bin').stat().st_size//24;big=(w/'highC.bin').stat().st_size//24
    ranks=(w/'rank.bin').stat().st_size//22;wheels=(w/'wheel.bin').stat().st_size//22
    index_file(w,'jump-hint.bin',n,[('lowC.bin',24,0),('highC.bin',24,low)])
    index_file(w,'term-hint.bin',t,[('wheel.bin',22,0),('rank.bin',22,0)])
    mods=[];groups=[]
    for label,f,width in [('termHint','term-hint.bin',32),('jumpHint','jump-hint.bin',32),('big','highC.bin',192)]:
        if not (w/f).stat().st_size:continue
        _,ms,definition=packed(w,ns,label,w/f,width)
        mod=ns+label+'Table'
        body=[definition,f'def {label} (i : ℕ) := '+('decodeJump ' if label=='big' else '')+f'(packedItem {label}Pages {width} 64 i)']
        emit(w,mod,ns,['ReceiptAssembly',*ms],body)
        mods+=ms;groups.append(mod)
    if not big:
        mod=ns+'bigTable';emit(w,mod,ns,['ReceiptAssembly'],['def big (_ : ℕ) : JumpReceipt := ⟨0,0,0,0,0⟩']);groups.append(mod)
    tmod=ns+'TerminalInput';jmod=ns+'JumpInput'
    emit(w,tmod,ns,[ns+'termHintTable',lg+'Term',base+'RankInput',math+'wheelTable'],[
        f'def terminal := receiptCover {lg}.terms {base}.rankEntry {math}.wj termHint {ranks} {wheels} {last} {limit}'])
    emit(w,jmod,ns,[ns+'jumpHintTable',ns+'bigTable',lg+'Graph',math+'lowCTable',('Loss5Input' if e==5 else 'Quick15Rank')],[
        f"def jump := coveredJump {lg}.terms {lg}.rows {math}.cj big jumpHint Lmo{e}.{'smallRank' if e==5 else 'numericRank'} {cap} {t} {low} {big}"])
    a=checks(w,ns,'Terminal','terminal',t,[tmod],tile=1024,packet=32)
    b=checks(w,ns,'Jump','jump',n,[jmod],tile=1024,packet=32)
    grids=[f'OriginalGrid{e}Through{k}' for k in ([50] if e==5 else [50,200,1000])]
    deps=[a,b,lg+'Shape',math+'lowCVerified',math+'wheelVerified',base+'RankVerified',base+'GapVerified',f'IndependentCubicLeaves{e}End',*[g+'Verified' for g in grids]]
    if e==15:deps.extend(['OriginalBig15Verified','Quick15Rank'])
    else:deps.append('Loss5Input')
    body=[f'theorem terminal_ok (i : ℕ) (h : i < {t}) : ({lg}.terms i).val = phi ({lg}.terms i).x ({lg}.terms i).p.factorial := by',
      f'  apply assembled_terminal (allTerminal i h)',
      f'  · exact fun j hj=>{base}.ranks j (by omega)',
      f'  · exact {math}.wheels',
      '  · intro kind lo hi']
    if e==5:body+=[f'    exact {grids[0]}.verified i h kind lo hi']
    else:
        body+= [f'    by_cases small : ({lg}.terms i).x≤50380800',f'    · exact {grids[0]}.verified i h kind lo small',
                f'    by_cases medium : ({lg}.terms i).x≤201523200',f'    · exact {grids[1]}.verified i h kind (by omega) medium',f'    exact {grids[2]}.verified i h kind (by omega) hi']
    body+= [f'  · exact fun bottom=>IndependentCubicLeaves{e}.last_values i bottom h',
            f'theorem jump_ok (i : ℕ) (h : i < {n}) : revealedJump Nat.primeCounting Lmo{e}.atPrime {lg}.terms {lg}.rows {t} i=true := by',
            f"  apply assembled_jump (allJump i h) Lmo{e}.{'small_rank_ok' if e==5 else 'numeric_rank_ok'} {math}.small_cubes",
            ('  exact OriginalBig15.verified' if e==15 else '  intro j hj;omega'),
            f'theorem phi_result : phi {x} ({cap}:ℕ).factorial={10163 if e==5 else 43779701413103} := by',
            f'  apply {lg}.rough_of_lookups Nat.primeCounting Lmo{e}.atPrime {base}.gaps (fun _ _=>rfl) Lmo{e}.index_actual terminal_ok jump_ok',
            f'  rw [←Lmo{e}.'+('small_rank_ok' if e==5 else 'numeric_rank_ok')+f' {end} (by decide),←Lmo{e}.'+('small_rank_ok' if e==5 else 'numeric_rank_ok')+f' {cap} (by decide)];decide +kernel']
    emit(w,ns+'Rough',ns,deps,body)
    with (w/(ns+'Rough.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.phi_result\n')
    (w/f'{ns}-data.txt').write_text('\n'.join(mods)+'\n')
    (w/f'{ns}-sources.txt').write_text('\n'.join(groups+[tmod,jmod])+'\n')
    return ns
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]))
