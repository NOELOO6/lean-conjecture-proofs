/-
Shortest arithmetic programs

Can a prime take fewer arithmetic operations to construct from 1 than its immediate
predecessor?

Rosario Patanè’s prime counterexample has exact lengths 7 for 3359 and 8 for 3358. The
upper bounds are explicit programs starting from 1. For the lower bounds, the proof
covers arbitrary signed integer registers and all three operations, then uses native
evaluation to check the remaining finite searches.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A173419.md
-/

module

public import Mathlib.Tactic

/-! # Straight-line computation of a prime and its predecessor

Rosario Patanè identified 3359 in 2026 as a counterexample to Dmitry
Kamenetsky’s conjecture in OEIS A173419. The search below allows
unbounded integer intermediates and checks the final finite search by native evaluation.
-/

@[expose] public section
namespace Conjectures.ArithmeticPrograms

/-- The registers initially contain 1. A step adjoins a sum, a difference
(in either order), or a product of two previously available integers.
The computation may stop before its budget has been exhausted. -/
inductive Builds (target : Int) : Nat → List Int → Prop where
  | done {k s} : target ∈ s → Builds target k s
  | step {k s x y z} : x ∈ s → y ∈ s → (z=x+y ∨ z=x-y ∨ z=x*y) →
      Builds target k (z::s) → Builds target (k+1) s

def attainable (n k : Nat) : Prop := Builds (n:Int) k [1]

private def results (a b : Nat) := [a+b,a-b,b-a,a*b]

private theorem abs_moves (x y z : ℤ) (h : z=x+y ∨ z=x-y ∨ z=x*y) :
    z.natAbs ∈ results x.natAbs y.natAbs := by
  simp only [results,List.mem_cons,List.not_mem_nil,or_false]
  obtain ha := Int.natAbs_eq_iff.mp (show x.natAbs=x.natAbs from rfl)
  obtain hb := Int.natAbs_eq_iff.mp (show y.natAbs=y.natAbs from rfl)
  rcases h with h|h|h
  · have hz := Int.natAbs_eq_iff.mp (show z.natAbs=z.natAbs from rfl)
    omega
  · have hz := Int.natAbs_eq_iff.mp (show z.natAbs=z.natAbs from rfl)
    omega
  · exact Or.inr (Or.inr (Or.inr (h ▸ Int.natAbs_mul x y)))

private def cap : Nat → Nat → Nat
  | 0,m => m
  | k+1,m => cap k (m*m)

private theorem le_cap (k m : Nat) (hm : 2 ≤ m) : m ≤ cap k m := by
  induction k generalizing m with
  | zero => exact le_rfl
  | succ k ih =>
    have mm : m ≤ m*m := Nat.le_mul_of_pos_right _ (by omega)
    exact mm.trans (ih _ (by omega))

private theorem growth {t : Int} {k : Nat} {s : List Int} (h : Builds t k s)
    (m : Nat) (hm : 2 ≤ m) (bounds : ∀ x ∈ s, Int.natAbs x ≤ m) :
    t.natAbs ≤ cap k m := by
  induction h generalizing m with
  | done ht => exact (bounds _ ht).trans (le_cap _ _ hm)
  | @step k s x y z hx hy hop rest ih =>
    have ax := bounds x hx
    have ay := bounds y hy
    have mm : m ≤ m*m := Nat.le_mul_of_pos_right _ (by omega)
    have dbl : m+m ≤ m*m := by nlinarith only [Nat.mul_le_mul_right m hm]
    have az := abs_moves x y z hop
    simp only [results,List.mem_cons,List.not_mem_nil,or_false] at az
    apply ih (m*m) (by omega)
    intro v hv
    rcases List.mem_cons.mp hv with e|e
    · subst v
      rcases az with a|a|a|a
      · omega
      · omega
      · omega
      · rw [a]; exact Nat.mul_le_mul ax ay
    · exact (bounds v e).trans mm

private def maximum : List Nat → Nat
  | [] => 2
  | x::s => max x (maximum s)

private theorem max_bounds (s : List Nat) : 2 ≤ maximum s ∧ ∀ x ∈ s, x ≤ maximum s := by
  induction s with
  | nil => simp [maximum]
  | cons a s ih =>
    refine ⟨ih.1.trans (le_max_right _ _),?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl|h
    · exact le_max_left _ _
    · exact (ih.2 _ h).trans (le_max_right _ _)

private def fresh (s : List Nat) := ((s.flatMap fun x =>
  s.flatMap fun y => results x y).eraseDups).filter (fun z => !s.contains z)

private theorem fresh_mem {s : List Nat} {x y z : Nat} (hx : x ∈ s) (hy : y ∈ s)
    (hz : z ∈ results x y) (hn : z ∉ s) : z ∈ fresh s := by
  simpa [fresh,List.mem_flatMap] using
    (show (∃ a ∈ s, ∃ b ∈ s, z ∈ results a b) ∧ z ∉ s from ⟨⟨x,hx,y,hy,hz⟩,hn⟩)

private def finalMove (t : Nat) (s : List Nat) :=
  s.any fun a => s.any fun b => (results a b).contains t

private def might (t : Nat) (s : List Nat) :=
  decide (t ≤ maximum s*maximum s) && finalMove t s

private theorem might_of_move {s : List Nat} {x y u : Nat} (hx : x ∈ s) (hy : y ∈ s)
    (h : u ∈ results x y) : might u s=true := by
  have a := (max_bounds s).2 _ hx
  have b := (max_bounds s).2 _ hy
  have two := (max_bounds s).1
  have double := Nat.mul_le_mul_right (maximum s) two
  have large : u ≤ maximum s*maximum s := by
    simp only [results,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with e|e|e|e
    · omega
    · omega
    · omega
    · rw [e]; exact Nat.mul_le_mul a b
  simp only [might,large,decide_true,Bool.true_and]
  exact List.any_eq_true.mpr ⟨x,hx,List.any_eq_true.mpr ⟨y,hy,by simpa using h⟩⟩

private def backwards (s : List Nat) (b : Nat) :=
  (decide (b ≤ 3358) && might (3358-b) s) || might (3358+b) s ||
  (decide (3358 ≤ b) && might (b-3358) s) ||
  (decide (0 < b ∧ 3358%b=0) && might (3358/b) s)

private def lastTwo (s : List Nat) :=
  s.contains 3358 || finalMove 3358 s || might 1679 s || s.any (backwards s)

private theorem backwards_hit {u b : Nat} {s : List Nat} (found : might u s=true)
    (e : 3358 ∈ results u b) : backwards s b=true := by
  simp only [results,List.mem_cons,List.not_mem_nil,or_false] at e
  simp only [backwards,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq]
  rcases e with e|e|e|e
  · exact Or.inl (Or.inl (Or.inl ⟨by omega,by rwa [show 3358-b=u by omega]⟩))
  · exact Or.inl (Or.inl (Or.inr (by rwa [show 3358+b=u by omega])))
  · exact Or.inl (Or.inr ⟨by omega,by rwa [show b-3358=u by omega]⟩)
  · have bp : 0 < b := by
      by_contra! no
      have eb : b=0 := by omega
      simp [eb] at e
    refine Or.inr ⟨⟨bp,?_⟩,?_⟩
    · rw [e,Nat.mul_mod_left]
    · rwa [e,Nat.mul_div_cancel _ bp]

private theorem diagonal_hit {u : Nat} (h : 3358 ∈ results u u) : u=1679 := by
  simp only [results,List.mem_cons,List.not_mem_nil,or_false,Nat.sub_self] at h
  by_cases le : u ≤ 57
  · have q := Nat.mul_self_le_mul_self le
    omega
  · have q := Nat.mul_self_le_mul_self (show 58 ≤ u by omega)
    omega

private theorem swap_results {t x y : Nat} (h : t ∈ results x y) : t ∈ results y x := by
  simpa [results,Nat.add_comm,Nat.mul_comm,or_comm,or_assoc,or_left_comm] using h

private theorem two_hit {s : List Nat} {u : Nat} (found : might u s=true)
    (last : 3358 ∈ (u::s) ∨ finalMove 3358 (u::s)=true) : lastTwo s=true := by
  simp only [lastTwo,Bool.or_eq_true,List.contains_iff_mem,List.any_eq_true]
  rcases last with cached|move
  · rcases List.mem_cons.mp cached with eq|old
    · subst u
      have f : finalMove 3358 s=true := (by simpa [might] using found : 3358 ≤ maximum s*maximum s ∧ finalMove 3358 s=true).2
      exact Or.inl (Or.inl (Or.inr f))
    · exact Or.inl (Or.inl (Or.inl old))
  · obtain ⟨a,ha,inner⟩ := List.any_eq_true.mp move
    obtain ⟨b,hb,hp⟩ := List.any_eq_true.mp inner
    have res : 3358 ∈ results a b := by simpa using hp
    rcases List.mem_cons.mp ha with ea|oa
    · subst a
      rcases List.mem_cons.mp hb with eb|ob
      · subst b
        have eq := diagonal_hit res
        exact Or.inl (Or.inr (eq ▸ found))
      · exact Or.inr ⟨b,ob,backwards_hit found res⟩
    · rcases List.mem_cons.mp hb with eb|ob
      · subst b
        exact Or.inr ⟨a,oa,backwards_hit found (swap_results res)⟩
      · exact Or.inl (Or.inl (Or.inr (List.any_eq_true.mpr
          ⟨a,oa,List.any_eq_true.mpr ⟨b,ob,hp⟩⟩)))

private def search (t : Nat) : Nat → List Nat → Bool
  | 0,s => s.contains t
  | k+1,s =>
    if t ∈ s then true else if cap (k+1) (maximum s) < t then false else
    if k=0 then finalMove t s else if k=1 ∧ t=3358 then lastTwo s else search t k s || (fresh s).any (fun v => search t k (v::s))

private theorem done_search {t : Nat} {s : List Nat} (h : t ∈ s) (k : Nat) :
    search t k s=true := by
  cases k <;> simp [search,h]

private theorem search_sound {t : Int} {k : Nat} {s : List Int} (h : Builds t k s)
    (v : List Nat) (incl : ∀ a ∈ s, Int.natAbs a ∈ v) : search t.natAbs k v=true := by
  induction h generalizing v with
  | done ht => exact done_search (incl _ ht) _
  | @step k s x y z hx hy hop rest ih =>
    by_cases cached : t.natAbs ∈ v
    · exact done_search cached _
    have e := growth (.step hx hy hop rest) _ (max_bounds v).1 (fun a ha => (max_bounds v).2 _ (incl a ha))
    rw [search,if_neg cached,if_neg (not_lt.mpr e)]
    have move := abs_moves x y z hop
    have embed (v' : List Nat) (old : ∀ a ∈ v, a ∈ v') (new : z.natAbs ∈ v') :
        ∀ a ∈ z::s, Int.natAbs a ∈ v' := by
      intro a ha
      rcases List.mem_cons.mp ha with rfl|ha
      · exact new
      · exact old _ (incl _ ha)
    by_cases zero : k=0
    · subst k
      simp only [if_true]
      have h0 := ih (z.natAbs::v) (embed _ (fun _ h => List.mem_cons_of_mem _ h) (by simp))
      have same : t.natAbs=z.natAbs := by simpa [search,cached] using h0
      rw [same]
      exact List.any_eq_true.mpr ⟨_,incl x hx,List.any_eq_true.mpr ⟨_,incl y hy,by simpa using move⟩⟩
    · simp only [if_neg zero]
      by_cases last : k=1 ∧ t.natAbs=3358
      · rw [if_pos last]
        obtain ⟨hk,ht⟩ := last
        have h1 := ih (z.natAbs::v) (embed _ (fun _ h => List.mem_cons_of_mem _ h) (by simp))
        rw [hk,ht,search] at h1
        apply two_hit (might_of_move (incl x hx) (incl y hy) move)
        by_cases was : 3358 ∈ z.natAbs::v
        · exact Or.inl was
        · rw [if_neg was] at h1
          split at h1
          next => contradiction
          next => exact Or.inr h1
      rw [if_neg last,Bool.or_eq_true]
      by_cases hz : z.natAbs ∈ v
      · exact Or.inl (ih v (embed v (fun _ h => h) hz))
      · exact Or.inr (List.any_eq_true.mpr ⟨_,fresh_mem (incl x hx) (incl y hy) move hz,
          ih _ (embed _ (fun _ h => List.mem_cons_of_mem _ h) (by simp))⟩)

private theorem prime_program : attainable 3359 7 := by
  unfold attainable
  apply Builds.step (x:=1) (y:=1) (z:=2) (by decide) (by decide) (Or.inl (by decide))
  apply Builds.step (x:=2) (y:=2) (z:=4) (by decide) (by decide) (Or.inl (by decide))
  apply Builds.step (x:=4) (y:=4) (z:=16) (by decide) (by decide) (Or.inr (Or.inr (by decide)))
  apply Builds.step (x:=16) (y:=1) (z:=15) (by decide) (by decide) (Or.inr (Or.inl (by decide)))
  apply Builds.step (x:=15) (y:=15) (z:=225) (by decide) (by decide) (Or.inr (Or.inr (by decide)))
  apply Builds.step (x:=15) (y:=225) (z:=3375) (by decide) (by decide) (Or.inr (Or.inr (by decide)))
  apply Builds.step (x:=3375) (y:=16) (z:=3359) (by decide) (by decide) (Or.inr (Or.inl (by decide)))
  exact .done (by decide)

/-- The single finite evaluation checks an over-approximation of every signed computation. -/
private theorem impossible : search 3358 7 [0,1]=false := by native_decide

theorem patane_witness : Nat.Prime 3359 ∧ attainable 3359 7 ∧ ¬ attainable 3358 7 := by
  refine ⟨by norm_num,prime_program,?_⟩
  intro h
  have u := search_sound h [0,1] (by intro a ha; simp only [List.mem_singleton] at ha; subst a; decide)
  change search 3358 7 [0,1]=true at u
  rw [impossible] at u
  contradiction

private theorem subtract_one {t : Int} {k : Nat} {s : List Int} (h : Builds t k s)
    (one : (1:Int) ∈ s) : Builds (t-1) (k+1) s := by
  induction h with
  | done ht =>
    exact .step ht one (Or.inr (Or.inl rfl)) (.done (by simp))
  | step hx hy op _ ih =>
    exact .step hx hy op (ih (List.mem_cons_of_mem _ one))

theorem exact_complexities : attainable 3359 7 ∧ ¬ attainable 3359 6 ∧
    attainable 3358 8 ∧ ¬ attainable 3358 7 := by
  refine ⟨prime_program,?_,subtract_one prime_program (by decide),patane_witness.2.2⟩
  intro h
  have ok := search_sound h [0,1] (by intro a ha; simp only [List.mem_singleton] at ha; subst a; decide)
  change search 3359 6 [0,1]=true at ok
  have cert : search 3359 6 [0,1]=false := by native_decide
  simp [cert] at ok

end Conjectures.ArithmeticPrograms
