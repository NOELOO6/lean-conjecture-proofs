"""Split an exact parity module at theorem boundaries, preserving all public group names."""
from pathlib import Path
import re,sys
def split(w,name,keep=1):
    w=Path(w)
    source=(w/(name+'.lean')).read_text()
    prefix,decls=source.split('namespace '+name+'\n',1)
    decls=decls.split('end '+name)[0]
    masks={}
    for m in re.finditer(r'^def mask(\d+) : .*?\nprivate theorem ok\1 : .*?\n',decls,re.M):
        masks[m[1]]=m[0].replace('def mask','private def mask',1)
    groups=list(re.finditer(r'^theorem group\d+ : .*?\n  window_at .*?\n',decls,re.M))
    assert masks and groups and len(groups)==decls.count('  window_at ')
    mods=[]
    for i in range(0,len(groups),keep):
        sub=name+'Split'+str(i)
        rows=[m[0] for m in groups[i:i+keep]]
        keys={re.search(r' ok(\d+) \(by decide \+kernel\)',r)[1] for r in rows}
        (w/(sub+'.lean')).write_text(prefix+'namespace '+name+'\n'+''.join(masks[k] for k in sorted(keys))+''.join(rows)+'end '+name+'\n')
        mods.append(sub)
    (w/(name+'.lean')).write_text(''.join('import '+m+'\n' for m in mods))
    return mods
if __name__=='__main__':print('\n'.join(split(Path.cwd(),sys.argv[1])))
