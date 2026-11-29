module

public import Conjectures.RascoeLanes

/-! # The peak-endpoint bijection

Pair the descent-run and ascent-run endpoint indicators at each position.
Both lanes end with a mark. Removing that last pair produces a two-colored
Motzkin excursion. Prefix dominance is exactly the Dyck path condition.
-/
@[expose] public section
namespace Conjectures.Rascoe
noncomputable section

def Match (r : Runs) (w : List Flag) : Prop :=
  lane (r.map Prod.snd) = (w.map Prod.fst)++[true] ∧
  lane (r.map Prod.fst) = (w.map Prod.snd)++[true]

theorem pair_ext {α β : Type*} {a b : List (α × β)}
    (h : a.map Prod.fst=b.map Prod.fst) (j : a.map Prod.snd=b.map Prod.snd) : a=b := by
  induction a generalizing b with
  | nil => cases b <;> simp_all
  | cons x a ih =>
    cases b with
    | nil => simp at h
    | cons y b =>
      obtain ⟨h₁,h₂⟩:=List.cons.inj h;obtain ⟨j₁,j₂⟩:=List.cons.inj j
      rw [Prod.ext h₁ j₁,ih h₂ j₂]

theorem Match.unique_runs {r s : Runs} {w : List Flag} (h : Match r w) (j : Match s w) : r=s :=
  pair_ext (lane_inj (h.2.trans j.2.symm)) (lane_inj (h.1.trans j.1.symm))

theorem Match.unique_word {r : Runs} {w v : List Flag} (h : Match r w) (j : Match r v) : w=v :=
  pair_ext (List.append_cancel_right (h.1.symm.trans j.1)) (List.append_cancel_right (h.2.symm.trans j.2))

theorem Match.lengths {r : Runs} {w : List Flag} (h : Match r w) :
    total (r.map Prod.fst)=w.length+1 ∧ total (r.map Prod.snd)=w.length+1 := by
  constructor
  · simpa using congrArg List.length h.2
  · simpa using congrArg List.length h.1

theorem match_of_runs (r : Runs) (hr : r≠[]) (he : endHt r=0) : ∃ w, Match r w := by
  let a:=lane (r.map Prod.fst)
  let b:=lane (r.map Prod.snd)
  have e : a.length=b.length := by
    simp only [a,b,lane_len]
    unfold endHt at he;omega
  let u:=a.dropLast
  let d:=b.dropLast
  have l : u.length=d.length := by simp [u,d,e]
  refine ⟨d.zip u,?_,?_⟩
  · rw [List.map_fst_zip l.symm.le];exact (lane_peel _ (by simpa using hr)).symm
  · rw [List.map_snd_zip l.le];exact (lane_peel _ (by simpa using hr)).symm

theorem bal_count (w : List Flag) :
    bal w=((w.map Prod.fst).count true:ℤ)-((w.map Prod.snd).count true:ℤ) := by
  induction w with
  | nil => simp
  | cons p w ih =>
    rcases p with ⟨a,b⟩;cases a <;> cases b <;> simp [delta,ih] <;> ring

theorem Match.balanced {r : Runs} {w : List Flag} (h : Match r w) : bal w=0 := by
  have e₁:=congrArg (List.count true) h.1
  have e₂:=congrArg (List.count true) h.2
  simp at e₁ e₂;rw [bal_count];omega

theorem match_for_word (w : List Flag) (he : bal w=0) : ∃ r : Runs, Match r w := by
  let a:=parse 0 (w.map Prod.snd++[true])
  let b:=parse 0 (w.map Prod.fst++[true])
  have ha : lane a=w.map Prod.snd++[true] := by simpa [a,rep] using lane_parse 0 (w.map Prod.snd)
  have hb : lane b=w.map Prod.fst++[true] := by simpa [b,rep] using lane_parse 0 (w.map Prod.fst)
  have e₁:=congrArg (List.count true) ha
  have e₂:=congrArg (List.count true) hb
  simp at e₁ e₂;rw [bal_count] at he
  have eqn : a.length=b.length:=by omega
  exact ⟨a.zip b, by simpa [List.map_snd_zip eqn.symm.le] using hb,
    by simpa [List.map_fst_zip eqn.le] using ha⟩

theorem safe_prefix (z : ℤ) (w : List Flag) :
    safe z w ↔ ∀ i : ℕ, 0 ≤ z+bal (w.take i) := by
  induction w generalizing z with
  | nil => simp [safe]
  | cons b w ih =>
    rw [safe,ih];constructor
    · rintro ⟨hz,h⟩ i;cases i with
      | zero => simpa using hz
      | succ i => simpa [add_assoc] using h i
    · intro h;exact ⟨by simpa using h 0, fun i => by simpa [add_assoc] using h (i+1)⟩

theorem Match.safe_iff {r : Runs} {w : List Flag} (h : Match r w) :
    runSafe 0 r ↔ safe 0 w := by
  let u:=r.map Prod.fst
  let d:=r.map Prod.snd
  let all:=w++[(true,true)]
  have a : lane u=all.map Prod.snd := by simpa [u,all] using h.2
  have b : lane d=all.map Prod.fst := by simpa [d,all] using h.1
  have full : safe 0 all ↔ safe 0 w := by simp [all,safe_append,safe,h.balanced,delta]
  rw [←full,run_prefix,safe_prefix]
  have main:=marks_iff u d (by simp [u,d])
  simp only [a,b,← List.map_take] at main
  simp only [zero_add,bal_count,sub_nonneg,Int.ofNat_le] 
  simpa [u,d,endHt,List.map_take] using main.symm

end
end Conjectures.Rascoe
