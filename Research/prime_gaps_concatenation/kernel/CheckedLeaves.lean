import LayerEvaluator
import DagCount
namespace FiroozCount

def certifiedValue (quick : ℕ→ℕ→Option ℕ) (rows : ℕ→PhiNode) (cap : ℕ)
    (previous : ℕ→ℕ) (guess : ℕ→ℕ→ℕ) (p u : ℕ) :=
  readPhi quick rows cap u (previous p) (guess (previous p) u)

theorem certifiedValue_sound {quick : ℕ→ℕ→Option ℕ} {rows : ℕ→PhiNode} {cap : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (past : ∀ j<cap,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (previous : ℕ→ℕ) (guess : ℕ→ℕ→ℕ) {p u v : ℕ}
    (order : previous p<p) (gap : (previous p).primeCounting=(p-1).primeCounting)
    (ok : certifiedValue quick rows cap previous guess p u=some v) :
    v=phi u (p-1).factorial :=
  (readPhi_sound leaf past ok).trans (phi_flat (by omega) gap u)

def checkedBand (lpf : ℕ→ℕ) (mu : ℕ→ℤ) (value : ℕ→Option ℕ)
    (p lo : ℕ) : ℕ→Option ℤ
  | 0 => some 0
  | k+1 => do
    let m:=lo+k+1
    let tail ← checkedBand lpf mu value p lo k
    if (m=1 ∨ p<lpf m) ∧ mu m≠0 then
      let v ← value m
      return tail+mu m*(v:ℤ)
    else return tail

theorem checkedBand_spec {lpf : ℕ→ℕ} {mu : ℕ→ℤ} {value : ℕ→Option ℕ} {f : ℕ→ℕ}
    {p lo n : ℕ} (sound : ∀ m v,value m=some v → v=f m) {v : ℤ}
    (ok : checkedBand lpf mu value p lo n=some v) :
    v=weightedBand lpf mu (fun m=>(f m:ℤ)) p lo n := by
  induction n generalizing v with
  | zero => simpa [checkedBand,weightedBand] using ok.symm
  | succ k ih =>
    cases prev : checkedBand lpf mu value p lo k with
    | none => simp [checkedBand,prev] at ok
    | some old =>
      have prior:=ih prev
      simp only [checkedBand,prev,Option.bind_some] at ok
      change (if (lo+k+1=1 ∨ p<lpf (lo+k+1)) ∧ mu (lo+k+1)≠0 then
        (value (lo+k+1)).bind (fun t => some (old+mu (lo+k+1)*(t:ℤ))) else some old)=some v at ok
      by_cases good : lo+k+1=1 ∨ p<lpf (lo+k+1)
      · rw [weightedBand,if_pos good,←prior]
        by_cases nz : mu (lo+k+1)=0
        · rw [if_neg (fun h=>h.2 nz),Option.some.injEq] at ok
          simp [nz,ok]
        · rw [if_pos ⟨good,nz⟩] at ok
          cases got : value (lo+k+1) with
          | none => simp only [got,Option.bind_none] at ok;contradiction
          | some val =>
            rw [←sound _ _ got]
            simpa only [got,Option.bind_some,Option.some.injEq] using ok.symm
      · rw [weightedBand,if_neg good,←prior]
        rw [if_neg (fun h=>good h.1),Option.some.injEq] at ok
        exact ok.symm

def checkedPairs (value : ℕ→Option ℕ) : List ℕ→Option ℕ
  | [] => some 0
  | q::qs => do
    let v ← value q
    let tail ← checkedPairs value qs
    return v+tail

theorem checkedPairs_spec {value : ℕ→Option ℕ} {f : ℕ→ℕ} (qs : List ℕ)
    (sound : ∀ q v,value q=some v → v=f q) {total : ℕ}
    (ok : checkedPairs value qs=some total) :
    (total:ℤ)=intSum (fun q=>(f q:ℤ)) qs := by
  induction qs generalizing total with
  | nil => simpa [checkedPairs,intSum] using congrArg (fun t : ℕ=>(t:ℤ)) (Option.some.inj ok.symm)
  | cons q qs ih =>
    cases v : value q with
    | none => simp [checkedPairs,v] at ok
    | some n =>
      cases rest : checkedPairs value qs with
      | none => simp [checkedPairs,v,rest] at ok
      | some r =>
        have e : n+r=total := by simpa [checkedPairs,v,rest] using ok
        rw [←e,Nat.cast_add,sound _ _ v,ih rest,intSum]

end FiroozCount
#print axioms FiroozCount.checkedPairs_spec
