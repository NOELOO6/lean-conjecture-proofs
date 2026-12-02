"""Generate OriginalBig15Verified (the 759 highC cubic jumps of P15) using Word16Table."""
from pathlib import Path
from render_ranges import paired


def emit(w, mod, deps, lines):
    text = '\n'.join(
        ['import ' + d for d in deps]
        + ['set_option maxHeartbeats 0', 'set_option maxRecDepth 100000', 'namespace FiroozCount.OriginalBig15']
        + lines
        + ['end FiroozCount.OriginalBig15']
    ) + '\n'
    (w / f'{mod}.lean').write_text(text)


def generate(w, count=759, tile=64, packet=4):
    w = Path(w)
    emit(w, 'OriginalBig15Input', [
        'Quick15Rank', 'Word16Table', 'Lmo15Index', 'DensePrimeRanks',
        'OriginalSieve15bigTable', 'LedgerParts', 'DagPackets',
    ], [
        'def pc := preferDense Lmo15.numericRank WordCert16.pc 400000',
        'theorem ranks : ∀ t ≤ 11603983879, pc t = t.primeCounting :=',
        '  preferDense_ok Lmo15.numeric_rank_ok WordCert16.oracle',
        'def bigTest (i : ℕ) :=',
        '  goodJump pc Lmo15.atPrime 11603983879 400000 (OriginalSieve15.big i)',
    ])

    mods = []
    anchors = []

    def combine(a, b, lines):
        l, m, h = a
        n, r, t = b
        assert m == n
        z = f'BigAt{l}To{r}'
        lines.append(f'theorem {z} : ∀ i, {l} ≤ i → i < {r} → bigTest i = true := check_join {h} {t}')
        return l, r, z

    for start in range(0, count, tile):
        lines = []
        parts = []
        for j in range(start, min(start + tile, count), packet):
            end = min(j + packet, start + tile, count)
            name = f'BigAt{j}'
            lines.append(
                f'theorem {name} : ∀ i, {j} ≤ i → i < {end} → bigTest i = true := '
                f'batchCheck_ok _ {j} {end - j} (by decide +kernel)'
            )
            parts.append((j, end, name))
        anchors.append(paired(parts, lambda a, b: combine(a, b, lines)))
        mod = f'OriginalBig15BigPart{start}'
        emit(w, mod, ['OriginalBig15Input'], lines)
        mods.append(mod)

    done_lines = []
    _, _, root = paired(anchors, lambda a, b: combine(a, b, done_lines))
    done_lines.append(f'theorem allBig (i : ℕ) (h : i < {count}) : bigTest i = true := {root} i (Nat.zero_le _) h')
    emit(w, 'OriginalBig15BigDone', mods, done_lines)

    emit(w, 'OriginalBig15Verified', ['OriginalBig15BigDone'], [
        f'theorem verified (i : ℕ) (h : i < {count}) :',
        '    (OriginalSieve15.big i).loss = jumpLoss Nat.primeCounting Lmo15.atPrime',
        '      (OriginalSieve15.big i).x (OriginalSieve15.big i).a (OriginalSieve15.big i).p :=',
        '  good_jump_ok ranks Lmo15.index_actual _ (allBig i h)',
    ])
    with (w / 'OriginalBig15Verified.lean').open('a') as f:
        f.write('#print axioms FiroozCount.OriginalBig15.verified\n')

    (w / 'original-big15-parts.txt').write_text('\n'.join(mods) + '\n')
    highc = w / 'highC.bin'
    if highc.is_file():
        raw = highc.read_bytes()
        assert len(raw) == count * 24, f'Unexpected highC.bin size {len(raw)}'
        big_hex = hex(int.from_bytes(raw, 'little'))
        export_src = f'''module
import OriginalBig15Verified
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
set_option maxHeartbeats 0
set_option maxRecDepth 100000

open scoped BigOperators

namespace FiroozCount.OriginalBig15Export

public def bigBytes : ℕ := {big_hex}

public def bigRow (i : ℕ) : ℕ × ℕ × ℕ × ℕ :=
  let v := (bigBytes >>> (192 * i)) % (2 ^ 192)
  ((v >>> 32) % (2 ^ 56), (v >>> 88) % (2 ^ 24), (v >>> 112) % (2 ^ 24), (v >>> 136) % (2 ^ 56))

public def pureEasyPhi (k u : ℕ) : ℕ :=
  if u = 0 then 0 else 1 + (u.primeCounting - k)

public def pureJumpLoss (x a p : ℕ) : ℕ :=
  ∑ j ∈ Finset.range (p.primeCounting - a.primeCounting),
    pureEasyPhi (a.primeCounting + j) (x / Nat.nth Nat.Prime (a.primeCounting + j))

private def matchRow (i : ℕ) : Bool :=
  let r := FiroozCount.OriginalSieve15.big i
  let e := bigRow i
  decide (e.1 = r.x ∧ e.2.1 = r.a ∧ e.2.2.1 = r.p ∧ e.2.2.2 = r.loss ∧ r.a ≤ r.p ∧ r.p ≤ 400000)

private theorem match_all : FiroozCount.batchCheck matchRow 0 {count} = true := by decide +kernel

public theorem verified_pure (i : ℕ) (h : i < {count}) :
    let e := bigRow i
    e.2.2.2 = pureJumpLoss e.1 e.2.1 e.2.2.1 := by
  have hm := of_decide_eq_true (FiroozCount.batchCheck_ok matchRow 0 {count} match_all i (Nat.zero_le _) h)
  rcases hm with ⟨hx, ha, hp, hloss, hle, hp400⟩
  dsimp only
  rw [hx, ha, hp, hloss]
  have hv := FiroozCount.OriginalBig15.verified i h
  rw [hv, FiroozCount.jumpLoss, FiroozCount.linear_fin, pureJumpLoss]
  apply Finset.sum_congr rfl
  intro j hj
  have jlim := Finset.mem_range.mp hj
  have ap : (FiroozCount.OriginalSieve15.big i).a.primeCounting ≤ (FiroozCount.OriginalSieve15.big i).p.primeCounting :=
    Nat.count_monotone _ (Nat.succ_le_succ hle)
  have pb : (FiroozCount.OriginalSieve15.big i).p.primeCounting ≤ (400000 : ℕ).primeCounting :=
    Nat.count_monotone _ (Nat.succ_le_succ hp400)
  have hi : (FiroozCount.OriginalSieve15.big i).a.primeCounting + j < (400000 : ℕ).primeCounting := by omega
  have same := FiroozCount.checked_nth FiroozCount.Lmo15.index_actual hi
  have before : ((Nat.nth Nat.Prime ((FiroozCount.OriginalSieve15.big i).a.primeCounting + j)) - 1).primeCounting =
      (FiroozCount.OriginalSieve15.big i).a.primeCounting + j := by
    rw [Nat.primeCounting_sub_one]; exact Nat.primeCounting'_nth_eq _
  simp only [FiroozCount.easyPhi, pureEasyPhi, same, before]

end FiroozCount.OriginalBig15Export
#print axioms FiroozCount.OriginalBig15Export.verified_pure
'''
        (w / 'OriginalBig15Export.lean').write_text(export_src)
    print(f'Generated OriginalBig15Verified: {count} jumps in {len(mods)} modules (tile={tile}, packet={packet})', flush=True)


if __name__ == '__main__':
    generate(Path.cwd())
