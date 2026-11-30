import Research.WichmannRulers

/-!
Two further consequences of the strict-margin construction proved by Lluis Eriksson.
The extremal-capacity argument is due to vidvudsc. The fixed threshold A395909 statement
is by Sudharsan Rajendiran. Its reflection and clipping proof and the eventual optimality
corollary are by NOELOO6.

The final list-gap statement and its supporting difference-basis definitions are from
google-deepmind/formal-conjectures, commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53,
FormalConjectures/Wikipedia/SparseRuler.lean and its imported difference-basis definitions.
-/
namespace OMA.S_oeis_a395909

/-- `M` is a complete ruler of length `L`. -/
def IsComplete (L : ℕ) (M : Finset ℕ) : Prop :=
  0 ∈ M ∧ L ∈ M ∧ (∀ x ∈ M, x ≤ L) ∧ ∀ d ∈ Finset.Icc 1 L, ∃ a ∈ M, ∃ b ∈ M, a + d = b

/-- `M` is a perfect ruler of length `L`. -/
def IsPerfect (L : ℕ) (M : Finset ℕ) : Prop :=
  IsComplete L M ∧ ∀ M' : Finset ℕ, IsComplete L M' → M.card ≤ M'.card

/-- `M` is an optimal ruler of length `L`. -/
def IsOptimal (L : ℕ) (M : Finset ℕ) : Prop :=
  IsPerfect L M ∧ ∀ L' > L, ∀ M' : Finset ℕ, IsPerfect L' M' → M'.card ≠ M.card

/-- The segment lengths of the Wichmann ruler `W(r, s)`. -/
def wichSegs (r s : ℕ) : List ℕ :=
  List.replicate r 1 ++ [r + 1] ++ List.replicate r (2 * r + 1) ++ List.replicate s (4 * r + 3) ++
    List.replicate (r + 1) (2 * r + 2) ++ List.replicate r 1

/-- The marks of the ruler with segment lengths `l`: all partial sums of `l`. -/
def marksOf (l : List ℕ) : Finset ℕ :=
  ((List.range (l.length + 1)).map fun i => (l.take i).sum).toFinset

end OMA.S_oeis_a395909

namespace ClassRefute
open OMA.S_oeis_a395909
/- The extremal-capacity lemmas are by vidvudsc, from LeftToSolve PR 138267. -/
namespace Capacity
theorem length_bound {L : ℕ} {M : Finset ℕ} (h : IsComplete L M) : L ≤ M.card * M.card := by
  have sub : Finset.Icc 1 L ⊆ (M ×ˢ M).image (fun p : ℕ × ℕ => p.2 - p.1) := by
    intro d hd
    obtain ⟨a, ha, b, hb, hab⟩ := h.2.2.2 d hd
    exact Finset.mem_image.mpr ⟨(a,b), Finset.mem_product.mpr ⟨ha,hb⟩, by simp; omega⟩
  have hh := (Finset.card_le_card sub).trans Finset.card_image_le
  simpa using hh

theorem extend {L : ℕ} {M : Finset ℕ} (h : IsComplete L M) :
    IsComplete (L + 1) (insert (L + 1) M) ∧ (insert (L+1) M).card = M.card + 1 := by
  have fresh : L+1 ∉ M := fun hh => by have := h.2.2.1 _ hh; omega
  refine ⟨⟨Finset.mem_insert_of_mem h.1, Finset.mem_insert_self _ _, ?_, ?_⟩,
    Finset.card_insert_of_notMem fresh⟩
  · intro x hx
    rcases Finset.mem_insert.mp hx with rfl | h'
    · exact le_rfl
    · exact (h.2.2.1 x h').trans (by omega)
  · intro d hd
    obtain ⟨hlo,hhi⟩ := Finset.mem_Icc.mp hd
    by_cases eq : d = L+1
    · exact ⟨0, Finset.mem_insert_of_mem h.1, L+1, Finset.mem_insert_self _ _, by omega⟩
    · obtain ⟨a,ha,b,hb,h'⟩ := h.2.2.2 d (Finset.mem_Icc.mpr ⟨hlo, by omega⟩)
      exact ⟨a,Finset.mem_insert_of_mem ha,b,Finset.mem_insert_of_mem hb,h'⟩

/-- From any feasible length, find a weakly longer optimal ruler which uses the whole budget. -/
theorem optimal_above {L k : ℕ} {M : Finset ℕ} (h : IsComplete L M) (hc : M.card ≤ k) :
    ∃ D ≥ L, ∃ N : Finset ℕ, N.card = k ∧ IsOptimal D N := by
  classical
  let good := (Finset.range (k*k+1)).filter (fun d => ∃ N : Finset ℕ, IsComplete d N ∧ N.card ≤ k)
  have mem {d : ℕ} {N : Finset ℕ} (hd : IsComplete d N) (hb : N.card ≤ k) : d ∈ good := by
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le
      ((length_bound hd).trans (Nat.mul_le_mul hb hb))), N, hd, hb⟩
  have hg : good.Nonempty := ⟨L, mem h hc⟩
  let D := good.max' hg
  have hD : D ∈ good := Finset.max'_mem _ _
  obtain ⟨N, hn, hnk⟩ := (Finset.mem_filter.mp hD).2
  have leD {d : ℕ} {P : Finset ℕ} (hp : IsComplete d P) (ht : P.card ≤ k) : d ≤ D :=
    Finset.le_max' _ _ (mem hp ht)
  have need (P : Finset ℕ) (hp : IsComplete D P) : k ≤ P.card := by
    by_contra! hl
    obtain ⟨he, hec⟩ := extend hp
    have hb := leD he (by omega)
    omega
  have exactk := le_antisymm hnk (need N hn)
  refine ⟨D, leD h hc, N, exactk, ⟨hn, fun P hp => exactk ▸ need P hp⟩, ?_⟩
  intro d hd P hp eq
  have hb := leD hp.1 (by omega)
  omega

end Capacity
end ClassRefute

namespace ClassRefute
open OMA.S_oeis_a395909 RulerGaps

theorem mem_scan_take (l : List ℕ) (x t : ℕ) :
    t ∈ l.scanl (·+·) x ↔ ∃ i ≤ l.length, t=x+(l.take i).sum := by
  induction l generalizing x with
  | nil => simp
  | cons a l ih =>
    rw [List.scanl_cons, List.mem_cons, ih]
    constructor
    · rintro (rfl | ⟨i,hi,ht⟩)
      · exact ⟨0,by simp,by simp⟩
      · exact ⟨i+1,by simpa using hi,by simpa [Nat.add_assoc] using ht⟩
    · rintro ⟨i,hi,ht⟩
      cases i with
      | zero => left; simpa using ht
      | succ i =>
        right
        exact ⟨i,by simpa using hi,by simpa [Nat.add_assoc] using ht⟩

theorem registry_marks (r s : ℕ) : marksOf (wichSegs r s) = marks r s := by
  ext t
  simp only [marksOf,marks,List.mem_toFinset,List.mem_map,List.mem_range,mem_scan_take,
    Nat.zero_add]
  change (∃ i, i < (gaps r s).length+1 ∧ ((gaps r s).take i).sum = t) ↔ _
  constructor
  · rintro ⟨i,hi,ht⟩; exact ⟨i,by omega,ht.symm⟩
  · rintro ⟨i,hi,ht⟩; exact ⟨i,by omega,ht.symm⟩

private theorem start_mem (l : List ℕ) (x : ℕ) : x ∈ l.scanl (·+·) x := by
  cases l <;> simp

private theorem split_scan (a b : List ℕ) (x t : ℕ) :
    t ∈ (a++b).scanl (·+·) x ↔
    t ∈ a.scanl (·+·) x ∨ t ∈ b.scanl (·+·) (x+a.sum) := by
  induction a generalizing x with
  | nil => simp only [List.nil_append,List.scanl_nil,List.mem_singleton,List.sum_nil,Nat.add_zero];
           exact ⟨Or.inr,fun h => h.elim (fun e => e ▸ start_mem b _) id⟩
  | cons a l ih =>
    simp only [List.cons_append,List.scanl_cons,List.mem_cons,ih,List.sum_cons,Nat.add_assoc,or_assoc]

private theorem ones (n x t : ℕ) : t ∈ (List.replicate n 1).scanl (·+·) x ↔ x ≤ t ∧ t ≤ x+n := by
  induction n generalizing x with
  | zero => simp; omega
  | succ n ih =>
    rw [List.replicate_succ,List.scanl_cons,List.mem_cons,ih]
    omega

private theorem separated (l : List ℕ) (hl : ∀ a ∈ l, 2 ≤ a) (x t : ℕ) :
    t ∈ l.scanl (·+·) x → t+1 ∉ l.scanl (·+·) x := by
  induction l generalizing x with
  | nil => simp; omega
  | cons a l ih =>
    have ha := hl a List.mem_cons_self
    have hrest : ∀ b ∈ l, 2 ≤ b := fun b hb => hl b (List.mem_cons_of_mem _ hb)
    simp only [List.scanl_cons,List.mem_cons]
    rintro (rfl|ht) (he|ht')
    · omega
    · have := (scan_bounds l (t+a) (t+1) ht').1; omega
    · have := (scan_bounds l (x+a) t ht).1; omega
    · exact ih hrest _ ht ht'

def middle (r s : ℕ) : List ℕ := [r+1] ++ List.replicate r (2*r+1) ++
  List.replicate s (4*r+3) ++ List.replicate (r+1) (2*r+2)

theorem decompose (r s : ℕ) :
    gaps r s = (List.replicate r 1 ++ middle r s) ++ List.replicate r 1 := by
  simp [gaps,middle,List.append_assoc]

theorem parts {t r s : ℕ} : t ∈ marks r s ↔
    t ≤ r ∨ t ∈ (middle r s).scanl (·+·) r ∨
    (r+(middle r s).sum ≤ t ∧ t ≤ r+(middle r s).sum+r) := by
  simp [marks,decompose,split_scan,ones,or_assoc]

theorem initial {t r s : ℕ} (h : t ≤ r) : t ∈ marks r s := parts.mpr (Or.inl h)

theorem adjacent {t r s : ℕ} (hr : 1 ≤ r) (ht : r < t)
    (ha : t ∈ marks r s) (hb : t+1 ∈ marks r s) :
    (gaps r s).sum ≤ t+r := by
  have hsep : ∀ v ∈ middle r s, 2 ≤ v := by intro v hv; simp [middle] at hv; omega
  have hend : r+(middle r s).sum ∈ (middle r s).scanl (·+·) r := by
    apply (mem_scan_take ..).mpr
    exact ⟨_,le_rfl,by simp⟩
  have h : r+(middle r s).sum ≤ t := by
    by_contra! h
    have hmid : t ∈ (middle r s).scanl (·+·) r := by rcases parts.mp ha with h'|h'|h' <;> first | exact h' | omega
    apply separated _ hsep _ _ hmid
    rcases parts.mp hb with h'|h'|h'
    · omega
    · exact h'
    · rwa [show t+1 = r+(middle r s).sum by omega]
  simp [decompose]
  omega

theorem finish_mem (r s : ℕ) : (gaps r s).sum ∈ marks r s := by
  apply parts.mpr
  right; right
  simp [decompose,Nat.add_assoc]

end ClassRefute

namespace ClassRefute
open OMA.S_oeis_a395909 RulerGaps

def rev (L : ℕ) (A : Finset ℕ) := A.image (fun x => L-x)

theorem rev_card {L : ℕ} {A : Finset ℕ} (h : ∀ x ∈ A, x ≤ L) : (rev L A).card=A.card := by
  apply Finset.card_image_of_injOn
  intro a ha b hb he
  have := h a ha
  have := h b hb
  change L-a=L-b at he
  omega

theorem mem_rev {L t : ℕ} {A : Finset ℕ} (h : ∀ x ∈ A, x ≤ L) (ht : t ≤ L) :
    t ∈ rev L A ↔ L-t ∈ A := by
  constructor
  · rintro ht'
    obtain ⟨x,hx,he⟩ := Finset.mem_image.mp ht'
    have := h x hx
    change L-x=t at he
    rwa [show L-t=x by omega]
  · intro hx
    exact Finset.mem_image.mpr ⟨L-t,hx,by omega⟩

theorem involution {L : ℕ} {A : Finset ℕ} (h : ∀ x ∈ A, x ≤ L) : rev L (rev L A)=A := by
  ext t
  constructor
  · intro ht
    obtain ⟨x,hx,he⟩ := Finset.mem_image.mp ht
    obtain ⟨y,hy,hf⟩ := Finset.mem_image.mp hx
    change L-x=t at he
    change L-y=x at hf
    have := h y hy
    rwa [show t=y by omega]
  · intro ht
    have := h t ht
    exact Finset.mem_image.mpr ⟨L-t,Finset.mem_image.mpr ⟨t,ht,rfl⟩,by omega⟩

theorem complete_rev {L : ℕ} {A : Finset ℕ} (hc : IsComplete L A) : IsComplete L (rev L A) := by
  obtain ⟨hz,hL,hbd,hd⟩ := hc
  refine ⟨Finset.mem_image.mpr ⟨L,hL,by simp⟩,Finset.mem_image.mpr ⟨0,hz,by simp⟩,?_,?_⟩
  · intro t ht
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp ht
    exact Nat.sub_le .. 
  · intro d h
    obtain ⟨a,ha,b,hb,hab⟩ := hd d h
    have := hbd a ha
    have := hbd b hb
    exact ⟨L-b,Finset.mem_image.mpr ⟨b,hb,rfl⟩,L-a,Finset.mem_image.mpr ⟨a,ha,rfl⟩,by omega⟩

theorem optimal_rev {L : ℕ} {A : Finset ℕ} (ha : IsOptimal L A) : IsOptimal L (rev L A) := by
  have he := rev_card ha.1.1.2.2.1
  exact ⟨⟨complete_rev ha.1.1,fun T ht => he ▸ ha.1.2 T ht⟩,fun n hn T ht => he ▸ ha.2 n hn T ht⟩

theorem small_step (l : List ℕ) (x L : ℕ) (h : ∀ a ∈ l, 0 < a ∧ a ≤ 7) (he : L ≤ x+l.sum) :
    L-x ≤ 7*(rev L (l.scanl (·+·) x).toFinset).card := by
  induction l generalizing x with
  | nil => simp at he; omega
  | cons a l ih =>
    have ha := h a List.mem_cons_self
    have ht : ∀ b ∈ l, 0 < b ∧ b ≤ 7 := fun b hb => h b (List.mem_cons_of_mem _ hb)
    have hsum : L ≤ x+a+l.sum := by simpa [Nat.add_assoc] using he
    have hind := ih (x+a) ht hsum
    by_cases hx : L ≤ x
    · omega
    have fresh : L-x ∉ rev L (l.scanl (·+·) (x+a)).toFinset := by
      intro hin
      obtain ⟨y,hy,hy'⟩ := Finset.mem_image.mp hin
      have := (scan_bounds l (x+a) y (List.mem_toFinset.mp hy)).1
      change L-y=L-x at hy'
      omega
    change L-x ≤ 7*((((a::l).scanl (·+·) x).toFinset).image (fun z => L-z)).card
    rw [List.scanl_cons,List.toFinset_cons,Finset.image_insert]
    change L-x ≤ 7*(insert (L-x) (rev L (l.scanl (·+·) (x+a)).toFinset)).card
    rw [Finset.card_insert_of_notMem fresh]
    change L-x ≤ 7*((rev L (l.scanl (·+·) (x+a)).toFinset).card+1)
    omega

theorem reached {L r s : ℕ} {A : Finset ℕ} (hz : 0 ∈ A) (he : A = rev L (marks r s)) :
    L ≤ (gaps r s).sum := by
  rw [he] at hz
  obtain ⟨x,hx,h⟩ := Finset.mem_image.mp hz
  have hx' := (scan_bounds (gaps r s) 0 x (List.mem_toFinset.mp hx)).2
  change L-x=0 at h
  omega

theorem uncut_bound {L r s : ℕ} {A : Finset ℕ} (h : IsComplete L A)
    (he : A=rev L (marks r s)) (hs : (gaps r s).sum ≤ L) :
    3*L ≤ A.card^2+3*A.card := by
  have hL := reached h.1 he
  have eq : L=(gaps r s).sum := by omega
  have card : A.card=(marks r s).card := by
    rw [he]; apply rev_card
    intro x hx
    exact (by simpa using (scan_bounds (gaps r s) 0 x (List.mem_toFinset.mp hx)).2 : x ≤ (gaps r s).sum) |>.trans hs
  rw [eq,card,card_marks,gap_sum]
  exact span_bound r s

theorem straight_bound {L r s : ℕ} {A : Finset ℕ} (h : IsComplete L A)
    (he : A=marks r s) : 3*L ≤ A.card^2+3*A.card := by
  have hmem := h.2.1
  rw [he] at hmem
  have hs := le_span hmem
  rw [he,card_marks]
  exact (Nat.mul_le_mul_left 3 hs).trans (span_bound r s)

end ClassRefute

namespace ClassRefute
open OMA.S_oeis_a395909 RulerGaps

theorem both_clipped {L r s u v : ℕ} {A : Finset ℕ}
    (h : IsComplete L A) (hrev : A=rev L (marks r s))
    (hopp : rev L A=rev L (marks u v))
    (hru : r ≤ u) (hbulk : 7*A.card < L) : 3*L ≤ A.card^2+3*A.card := by
  have hs := reached h.1 hrev
  have hr : 2 ≤ r := by
    by_contra! hsmall
    have hstep : ∀ a ∈ gaps r s, 0 < a ∧ a ≤ 7 := by
      intro a ha
      simp [gaps] at ha
      omega
    have hb := small_step (gaps r s) 0 L hstep (by simpa using hs)
    change L-0 ≤ 7*(rev L (marks r s)).card at hb
    rw [←hrev] at hb
    omega
  have lower (t : ℕ) (ht : t ≤ r) (htL : t ≤ L) : t ∈ A := by
    have hmem : L-t ∈ rev L (marks u v) := Finset.mem_image.mpr ⟨t,initial (ht.trans hru),rfl⟩
    rw [←hopp] at hmem
    have ht' := (mem_rev h.2.2.1 (Nat.sub_le L t)).mp hmem
    rwa [show L-(L-t)=t by omega] at ht'
  have count : min r L ≤ A.card := by
    have sub : Finset.Icc 0 (min r L) ⊆ A := by
      intro t ht
      have ht' := (Finset.mem_Icc.mp ht).2
      exact lower t (ht'.trans (min_le_left ..)) (ht'.trans (min_le_right ..))
    have hh := Finset.card_le_card sub
    simp at hh
    omega
  have hrl : 2*r < L := by omega
  have from_A (k : ℕ) (hk : 0 < k) (hk' : k ≤ r) : L-k ∈ marks r s := by
    have ha := lower k hk' (by omega)
    rw [hrev] at ha
    obtain ⟨x,hx,he⟩ := Finset.mem_image.mp ha
    change L-x=k at he
    rwa [show L-k=x by omega]
  have h₁ := from_A r (by omega) le_rfl
  have h₂ := from_A (r-1) (by omega) (Nat.sub_le ..)
  rw [show L-(r-1)=L-r+1 by omega] at h₂
  have ha := adjacent (by omega : 1 ≤ r) (by omega : r < L-r) h₁ h₂
  exact uncut_bound h hrev (by omega)

theorem either_bound {L : ℕ} {A : Finset ℕ} (hc : IsComplete L A)
    (hbulk : 7*A.card < L)
    (hp : ∃ r s, A=marks r s ∨ A=rev L (marks r s))
    (hq : ∃ r s, rev L A=marks r s ∨ rev L A=rev L (marks r s)) :
    3*L ≤ A.card^2+3*A.card := by
  obtain ⟨r,s,hp|hp⟩ := hp
  · exact straight_bound hc hp
  obtain ⟨u,v,hq|hq⟩ := hq
  · simpa only [rev_card hc.2.2.1] using straight_bound (complete_rev hc) hq
  by_cases hru : r ≤ u
  · exact both_clipped hc hp hq hru hbulk
  · have hinv := involution hc.2.2.1
    have hh := both_clipped (complete_rev hc) hq (hinv.trans hp) (by omega)
      (by rwa [rev_card hc.2.2.1])
    simpa only [rev_card hc.2.2.1] using hh

theorem refute
    (hex : ∀ K : ℕ, ∃ n > K, ∃ R : Finset ℕ, RulerBasics.Full n R ∧ 25*R.card^2 ≤ 73*n) :
    ¬ (∀ (L : ℕ) (A : Finset ℕ), IsOptimal L A → 13 < A.card-1 →
      ∃ r s : ℕ, A = marksOf (wichSegs r s) ∨ A = (marksOf (wichSegs r s)).image (fun x => L-x)) := by
  intro hall
  obtain ⟨n,hn,R,hR,hs⟩ := hex 1000000
  obtain ⟨hz,he⟩ := RulerBasics.ends (by omega : 0 < n) hR
  have hcomp : IsComplete n R := by
    refine ⟨hz,he,hR.1,?_⟩
    intro d hd
    obtain ⟨x,hx,hxd⟩ := hR.2 d (Finset.mem_Icc.mp hd).1 (Finset.mem_Icc.mp hd).2
    exact ⟨x,hx,x+d,hxd,rfl⟩
  obtain ⟨L,hL,A,hcard,hopt⟩ := Capacity.optimal_above hcomp (le_refl R.card)
  obtain ⟨hlarge,hsep⟩ := RulerBasics.separation hn (RulerBasics.span_le_card_sq hR) hs
  have hmass : 1000*R.card ≤ R.card^2 := by
    simpa [pow_two] using Nat.mul_le_mul_right R.card hlarge.le
  have hbulk : 7*A.card < L := by omega
  have eqrev := rev_card hopt.1.1.2.2.1
  have hp := hall L A hopt (by omega)
  have hq := hall L (rev L A) (optimal_rev hopt) (by omega)
  simp only [registry_marks] at hp hq
  have lim := either_bound hopt.1.1 hbulk hp hq
  rw [hcard] at lim
  omega
end ClassRefute



open scoped Pointwise

namespace Finset
variable {G : Type*} [DecidableEq G] [Div G] {A B S T : Finset G}

/-- A finset $A$ is a *ratio basis* for $S$ if every element of $S$ is a ratio $a / b$ of two
elements $a, b \in A$, i.e. $S \subseteq A / A$. -/
@[to_additive IsDifferenceBasis
/-- A finset $A$ is a *difference basis* for $S$ if every element of $S$ is a difference $a - b$
of two elements $a, b \in A$, i.e. $S \subseteq A - A$. -/]
def IsRatioBasis (A S : Finset G) : Prop := S ⊆ A / A

/-- A finset $A$ is a ratio basis for $S$ iff every $x \in S$ is a ratio of two elements of $A$. -/
@[to_additive isDifferenceBasis_iff
/-- A finset $A$ is a difference basis for $S$ iff every $x \in S$ is a difference of two elements
of $A$. -/]
theorem isRatioBasis_iff : IsRatioBasis A S ↔ ∀ x ∈ S, ∃ a ∈ A, ∃ b ∈ A, a / b = x := by
  simp only [IsRatioBasis, subset_iff, mem_div]

/-- Shrinking the target set preserves being a ratio basis. -/
@[to_additive /-- Shrinking the target set preserves being a difference basis. -/]
theorem IsRatioBasis.mono_left (h : IsRatioBasis A S) (hTS : T ⊆ S) : IsRatioBasis A T :=
  hTS.trans h

/-- Enlarging the basis preserves being a ratio basis. -/
@[to_additive /-- Enlarging the basis preserves being a difference basis. -/]
theorem IsRatioBasis.mono_right (h : IsRatioBasis A S) (hAB : A ⊆ B) : IsRatioBasis B S :=
  h.trans (div_subset_div hAB hAB)

/-- A ratio basis for $S$ has at least $\sqrt{|S|}$ elements: $|S| \le |A|^2$. -/
@[to_additive /-- A difference basis for $S$ has at least $\sqrt{|S|}$ elements: $|S| \le |A|^2$. -/]
theorem IsRatioBasis.card_le_sq (h : IsRatioBasis A S) : S.card ≤ A.card ^ 2 :=
  calc S.card ≤ (A / A).card := card_le_card h
    _ ≤ A.card * A.card := card_div_le
    _ = A.card ^ 2 := (pow_two _).symm

end Finset

namespace SparseRuler

/-- A ruler is described by its list of *segment lengths* (gaps) `g`, so that its marks are
the partial sums $0 = m_0 < m_1 < \cdots < m_n = L$, where $n$ (`g.length`) is the number of
segments and $L$ (`g.sum`) is the length. -/
def marks (g : List ℕ) : Finset ℕ :=
  (Finset.range (g.length + 1)).image (fun i => (g.take i).sum)

/-- A ruler is *complete* (a perfect ruler) if its marks form a difference basis for
$\{0, 1, \ldots, L\}$, i.e. every distance $k \le L$ is the difference of two marks. This is
`Finset.IsDifferenceBasis` applied to the marks. -/
def IsComplete (g : List ℕ) : Prop :=
  (marks g).IsDifferenceBasis (Finset.range (g.sum + 1))

/-- A complete ruler is *minimal* if no complete ruler of the same length $L$ has fewer marks
(equivalently, fewer segments). -/
def IsMinimal (g : List ℕ) : Prop :=
  IsComplete g ∧ ∀ g' : List ℕ, IsComplete g' → g'.sum = g.sum → g.length ≤ g'.length

/-- A complete ruler is *maximal* if no complete ruler with the same number of marks
(equivalently, the same number of segments) has greater length. -/
def IsMaximal (g : List ℕ) : Prop :=
  IsComplete g ∧ ∀ g' : List ℕ, IsComplete g' → g'.length = g.length → g'.sum ≤ g.sum

/-- A ruler is *optimal* if it is both minimal and maximal. -/
def IsOptimal (g : List ℕ) : Prop := IsMinimal g ∧ IsMaximal g

/-- The *Wichmann ruler* $W(r, s)$ [Wi63], given by its segment-length sequence
$$1^r,\; (r+1),\; (2r+1)^r,\; (4r+3)^s,\; (2r+2)^{r+1},\; 1^r,$$
where $a^b$ denotes $b$ consecutive segments of length $a$. -/
def wichmannGaps (r s : ℕ) : List ℕ :=
  List.replicate r 1 ++ [r + 1] ++ List.replicate r (2 * r + 1) ++
    List.replicate s (4 * r + 3) ++ List.replicate (r + 1) (2 * r + 2) ++ List.replicate r 1

end SparseRuler

namespace FCRefute
open OMA.S_oeis_a395909 ClassRefute

private theorem marks_scan (g : List ℕ) : SparseRuler.marks g=(g.scanl (·+·) 0).toFinset := by
  ext t
  simp only [SparseRuler.marks,Finset.mem_image,Finset.mem_range,List.mem_toFinset,
    ClassRefute.mem_scan_take,Nat.zero_add]
  constructor
  · rintro ⟨i,hi,ht⟩; exact ⟨i,by omega,ht.symm⟩
  · rintro ⟨i,hi,ht⟩; exact ⟨i,by omega,ht.symm⟩

private theorem list_ends (g : List ℕ) : 0 ∈ SparseRuler.marks g ∧ g.sum ∈ SparseRuler.marks g := by
  rw [marks_scan]
  simp only [List.mem_toFinset,mem_scan_take,Nat.zero_add]
  exact ⟨⟨0,by omega,by simp⟩,⟨g.length,le_rfl,by simp⟩⟩

private theorem list_bound {g : List ℕ} {x : ℕ} (hx : x ∈ SparseRuler.marks g) : x ≤ g.sum := by
  rw [marks_scan] at hx
  simpa using (RulerGaps.scan_bounds g 0 x (List.mem_toFinset.mp hx)).2

private theorem list_complete {g : List ℕ} (hc : SparseRuler.IsComplete g) :
    IsComplete g.sum (SparseRuler.marks g) := by
  refine ⟨(list_ends g).1,(list_ends g).2,fun _ h => list_bound h,?_⟩
  intro d hd
  obtain ⟨hl,hu⟩ := Finset.mem_Icc.mp hd
  obtain ⟨a,ha,b,hb,he⟩ := Finset.isDifferenceBasis_iff.mp hc d (Finset.mem_range.mpr (by omega))
  exact ⟨b,hb,a,ha,by omega⟩

private def steps : ℕ → List ℕ → List ℕ
  | _, [] => []
  | x, y::ys => (y-x)::steps y ys

private theorem steps_length (x : ℕ) (l : List ℕ) : (steps x l).length=l.length := by
  induction l generalizing x <;> simp [steps, *]

private theorem steps_scan {l : List ℕ} (hs : l.Pairwise (· ≤ ·)) (x : ℕ) (hx : ∀ y ∈ l, x ≤ y) :
    (steps x l).scanl (·+·) x=x::l := by
  induction l generalizing x with
  | nil => simp [steps]
  | cons a l ih =>
    obtain ⟨h₁,h₂⟩ := List.pairwise_cons.mp hs
    have hxa := hx a List.mem_cons_self
    rw [steps,List.scanl_cons,show x+(a-x)=a by omega,ih h₂ a h₁]

private theorem count_le (g : List ℕ) : (SparseRuler.marks g).card ≤ g.length+1 := by
  simpa only [SparseRuler.marks,Finset.card_range] using
    (Finset.card_image_le (s:=Finset.range (g.length+1)) (f:=fun i => (g.take i).sum))

private theorem convert {L : ℕ} {A : Finset ℕ} (h : IsOptimal L A) :
    ∃ g : List ℕ, SparseRuler.IsOptimal g ∧ g.sum=L ∧ g.length+1=A.card := by
  let l := (A.erase 0).sort (· ≤ ·)
  let g := steps 0 l
  have hs : g.scanl (·+·) 0=0::l := steps_scan (Finset.pairwise_sort ..) _ (by simp)
  have hm : SparseRuler.marks g=A := by
    rw [marks_scan,hs,List.toFinset_cons]
    simp [l,h.1.1.1]
  have hlength : g.length+1=A.card := by
    dsimp [g]; rw [steps_length]
    simp [l,Finset.card_erase_of_mem h.1.1.1]
    have := Finset.card_pos.mpr (show A.Nonempty from ⟨0,h.1.1.1⟩)
    omega
  have hL : L ∈ SparseRuler.marks g := hm.symm ▸ h.1.1.2.1
  have hsum : g.sum=L := le_antisymm (h.1.1.2.2.1 _ (hm ▸ (list_ends g).2)) (list_bound hL)
  have hcomplete : SparseRuler.IsComplete g := by
    apply Finset.isDifferenceBasis_iff.mpr
    rw [hm,hsum]
    intro d hd
    by_cases hz : d=0
    · subst d; exact ⟨0,h.1.1.1,0,h.1.1.1,rfl⟩
    have hlt := Finset.mem_range.mp hd
    obtain ⟨a,ha,b,hb,e⟩ := h.1.1.2.2.2 d (Finset.mem_Icc.mpr ⟨by omega,by omega⟩)
    exact ⟨b,hb,a,ha,by omega⟩
  refine ⟨g,⟨⟨hcomplete,?_⟩,⟨hcomplete,?_⟩⟩,hsum,hlength⟩
  · intro t ht he
    have htv := list_complete ht
    have he' := he.trans hsum
    rw [he'] at htv
    have hmin := h.1.2 _ htv
    have hct := count_le t
    omega
  · intro t ht he
    by_contra! hlt
    have hct := count_le t
    obtain ⟨D,hD,B,hB,hopt⟩ := Capacity.optimal_above (list_complete ht) (show (SparseRuler.marks t).card ≤ A.card by omega)
    exact h.2 D (by omega) B hopt.1 hB

theorem refute
    (hex : ∀ K : ℕ, ∃ n > K, ∃ R : Finset ℕ, RulerBasics.Full n R ∧ 25*R.card^2 ≤ 73*n) :
    ¬ (∃ N : ℕ, ∀ g : List ℕ, SparseRuler.IsOptimal g → N < g.sum →
      ∃ r s : ℕ, g=SparseRuler.wichmannGaps r s ∨ g=(SparseRuler.wichmannGaps r s).reverse) := by
  rintro ⟨N,hall⟩
  obtain ⟨n,hn,R,hR,hs⟩ := hex (max N 1000000)
  have hn' : 1000000 < n := (le_max_right ..).trans_lt hn
  obtain ⟨hz,he⟩ := RulerBasics.ends (by omega : 0 < n) hR
  have hcomp : IsComplete n R := by
    refine ⟨hz,he,hR.1,?_⟩
    intro d hd
    obtain ⟨x,hx,hxd⟩ := hR.2 d (Finset.mem_Icc.mp hd).1 (Finset.mem_Icc.mp hd).2
    exact ⟨x,hx,x+d,hxd,rfl⟩
  obtain ⟨L,hL,A,hcard,hopt⟩ := Capacity.optimal_above hcomp (le_refl R.card)
  obtain ⟨g,hg,hsum,hlen⟩ := convert hopt
  obtain ⟨r,s,hg'⟩ := hall g hg (by omega)
  have hlength : (SparseRuler.wichmannGaps r s).length=4*r+s+2 := by
    simp [SparseRuler.wichmannGaps]; omega
  have htotal : (SparseRuler.wichmannGaps r s).sum=4*r*(r+s+2)+3*(s+1) := RulerGaps.gap_sum r s
  have hsep := (RulerBasics.separation hn' (RulerBasics.span_le_card_sq hR) hs).2
  have hb := RulerGaps.span_bound r s
  rcases hg' with hs'|hs' <;> rw [hs'] at hsum hlen <;>
    simp only [List.length_reverse,List.sum_reverse,hlength,htotal] at hsum hlen <;>
    rw [show 4*r+s+3=R.card by omega] at hb <;> omega
end FCRefute


open OMA.S_oeis_a395909 in
theorem A395909_disproof :
    ¬ (∀ (L : ℕ) (A : Finset ℕ), IsOptimal L A → 13 < A.card - 1 →
      ∃ r s : ℕ, A = marksOf (wichSegs r s) ∨ A = (marksOf (wichSegs r s)).image (fun x => L - x)) :=
  ClassRefute.refute SparseRulers.restricted_rulers_73_25

theorem wichmann_eventual_disproof :
    ¬ (∃ N : ℕ, ∀ g : List ℕ, SparseRuler.IsOptimal g → N < g.sum →
        ∃ r s : ℕ, g = SparseRuler.wichmannGaps r s ∨ g = (SparseRuler.wichmannGaps r s).reverse) :=
  FCRefute.refute SparseRulers.restricted_rulers_73_25
