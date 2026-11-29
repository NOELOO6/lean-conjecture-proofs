module

public import Conjectures.RascoeDyck
public import Mathlib.Data.List.OfFn

/-! # The weight-preserving bijection with ordinary Dyck paths

Each forest produces a unique physical up/down word. Every Dyck word is
obtained exactly once. Its weight is twice the peak-height sum minus
the semilength; the extremal peak bound recovers Rascoe's cutoff.
-/
@[expose] public section
namespace Conjectures.Rascoe
open Finset
noncomputable section

def chosenRuns (m : Mot) : Runs := (match_for_word m.steps m.exc.2).choose

theorem runs_match (m : Mot) : Match (chosenRuns m) m.steps :=
  (match_for_word m.steps m.exc.2).choose_spec

def runsOf : Forest → Runs
  | .nil => []
  | .node c s => chosenRuns (unpack c s)

def diagram (f : Forest) := bits (runsOf f)

theorem chosen_nonempty (m : Mot) : chosenRuns m≠[] := by
  intro h
  have e:=(runs_match m).lengths.1
  simp [h] at e

theorem chosen_injective : Function.Injective chosenRuns := by
  intro a b e
  have h : Match (chosenRuns b) a.steps := e ▸ runs_match a
  exact Mot.steps_injective (h.unique_word (runs_match b))

theorem diagram_injective : Function.Injective diagram := by
  intro f g h
  have eqn := bits_injective h
  cases f with
  | nil =>
    cases g with
    | nil => rfl
    | node c s => exact False.elim (chosen_nonempty (unpack c s) eqn.symm)
  | node c s =>
    cases g with
    | nil => exact False.elim (chosen_nonempty (unpack c s) eqn)
    | node a b =>
      have e : unpack c s=unpack a b:=chosen_injective eqn
      have hh := congrArg Mot.pair e
      rw [pair_unpack,pair_unpack] at hh
      cases hh;rfl

theorem diagram_dyck (f : Forest) : valid 0 (diagram f) ∧ height (diagram f)=0 := by
  cases f with
  | nil => exact ⟨le_rfl,rfl⟩
  | node c s =>
    let m:=unpack c s
    have h:=runs_match m
    change valid 0 (bits (chosenRuns m)) ∧ height (bits (chosenRuns m))=0
    rw [bits_valid,bits_height]
    exact ⟨h.safe_iff.mpr m.exc.1,by simp [endHt,h.lengths.1,h.lengths.2]⟩

theorem diagram_surj (w : List Bool) (hs : valid 0 w) (he : height w=0) :
    ∃ f : Forest, diagram f=w := by
  obtain ⟨r,rfl⟩:=dyck_has_runs w hs he
  by_cases hr : r=[]
  · subst r;exact ⟨.nil,rfl⟩
  rw [bits_height] at he
  obtain ⟨v,hv⟩:=match_of_runs r hr he
  obtain ⟨m,hm⟩:=excursion_of_steps v ⟨hv.safe_iff.mp ((bits_valid ..).mp hs),hv.balanced⟩
  have eqr := (runs_match m).unique_runs (hm ▸ hv : Match r m.steps)
  exact ⟨join m.pair,by
    change bits (chosenRuns (unpack m.pair.1 m.pair.2))=bits r
    rw [unpack_pair,eqr]⟩

def semilength (f : Forest) := total ((runsOf f).map Prod.fst)

theorem diagram_length (f : Forest) : (diagram f).length=2*semilength f := by
  have h:=(diagram_dyck f).2;change height (bits (runsOf f))=0 at h
  rw [bits_height,endHt] at h
  rw [diagram,bits_length,semilength];omega

theorem diagram_weight (f : Forest) :
    (f.cost oddPair 0:ℤ)=2*peaks 0 (diagram f)-semilength f := by
  cases f with
  | nil => simp [Forest.cost,diagram,runsOf,bits,peaks,semilength]
  | node c s =>
    let m:=unpack c s
    have e : join m.pair=.node c s := by rw [show m.pair=(c,s) from pair_unpack c s];rfl
    have co:=m.cost_pair 0
    rw [e] at co
    exact (congrArg (fun n : ℕ => (n:ℤ)) co).trans (runs_match m).peak_cost

theorem diagram_lower (f : Forest) : (semilength f:ℤ) ≤ peaks 0 (diagram f) := by
  have h:=(bits_valid (runsOf f) 0).mp (diagram_dyck f).1
  exact (bits_peaks (runsOf f) 0) ▸ peaks_at_least _ _ h

theorem diagram_upper (f : Forest) : 4*peaks 0 (diagram f) ≤ ((semilength f:ℤ)+1)^2 :=
  peak_square _

open Classical in
def paths (m k : ℕ) : Finset (List Bool) :=
  ((Finset.univ : Finset (Fin (2*m) → Bool)).filter (fun w => IsDyck w ∧ peakSum w=k)).image List.ofFn

theorem path_card (m k : ℕ) : (paths m k).card=T m k := by
  rw [paths,card_image_of_injective _ List.ofFn_injective];rfl

theorem mem_paths {m k : ℕ} {w : List Bool} : w ∈ paths m k ↔
    w.length=2*m ∧ valid 0 w ∧ height w=0 ∧ peaks 0 w=k := by
  classical
  constructor
  · intro h
    obtain ⟨v,hv,rfl⟩:=mem_image.mp h
    obtain ⟨hd,hp⟩:=(mem_filter.mp hv).2
    obtain ⟨hs,he⟩:=(isDyck_iff v).mp hd
    exact ⟨List.length_ofFn,hs,he,peakSum_eq v ▸ hp⟩
  · rintro ⟨len,hs,he,hp⟩
    let v : Fin (2*m) → Bool := fun i => w[i.val]'(by simpa only [len] using i.isLt)
    have ex : List.ofFn v=w := by
      apply List.ext_getElem
      · simp [len]
      · intro i hi hj;simp [v]
    refine mem_image.mpr ⟨v,mem_filter.mpr ⟨mem_univ _,(isDyck_iff v).mpr ?_,?_⟩,ex⟩
    · simpa [ex] using And.intro hs he
    · simpa [peakSum_eq,ex] using hp

end
end Conjectures.Rascoe
