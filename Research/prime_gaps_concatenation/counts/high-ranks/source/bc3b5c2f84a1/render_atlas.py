"""Combine independently checked exact partial-sieve lookups at the same prime."""
from pathlib import Path
def make(w,e):
    if e==5:
        g,r='GridBlocks','SparseExample'
        imports=['GridBlocksTable','SparseExampleTable','Wheel13']
        extra=['def wheel17 := nextRough W13.value 17',
               'theorem wheel17_ok (t : ℕ) : wheel17 t=phi t (17:ℕ).factorial :=',
               '  nextRough_ok (q:=13) W13.value_spec (by decide) (by decide) (by decide +kernel) t']
        wheel='wheel17'
    else:
        assert e==14
        g,r='Grid50','Extra13'
        imports=['Grid50Table','Extra13Table','SegmentRoughTable']
        extra=[];wheel='SegmentRough.wheel17'
    ls=['import '+m for m in ['FixedWheel','TraceAccess',*imports]]+[f'namespace FiroozCount.Atlas{e}',*extra,
        f'def cache := cascadeCache {g}.cache (cascadeCache {r}.cache (extendedWheel {wheel}))',
        f'theorem valid : CacheSound cache := cascade_sound {g}.valid (cascade_sound {r}.valid (extended_wheel_ok {wheel}_ok))',
        f'end FiroozCount.Atlas{e}',f'#print axioms FiroozCount.Atlas{e}.valid']
    (Path(w)/f'Atlas{e}Table.lean').write_text('\n'.join(ls)+'\n')
