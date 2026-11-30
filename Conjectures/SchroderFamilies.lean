import Conjectures.SchroderPeaks

namespace Conjectures.SchroderPeaks
open Finset
noncomputable section

abbrev joinPath (p : Path × Path) := Path.arch p.1 p.2

/-- Every first-return split by the semilength of the enclosed excursion. -/
def family (n : ℕ) : Finset Path :=
  match n with
  | 0 => {.empty}
  | n+1 => (family n).image Path.level ∪
    univ.biUnion (fun i : Fin (n+1) =>
      ((family i.val) ×ˢ (family (n-i.val))).image joinPath)
termination_by n
decreasing_by all_goals omega

lemma family_size (p : Path) (n : ℕ) : p∈family n ↔ p.size=n := by
  induction n using Nat.strong_induction_on generalizing p with
  | h n ih =>
    cases n with
    | zero => cases p <;> simp [family,Path.size]
    | succ n =>
      rw [family]
      simp only [mem_union,mem_image,mem_biUnion,mem_univ,true_and,mem_product]
      constructor
      · rintro (⟨t,ht,rfl⟩ | ⟨i,⟨u,t⟩,⟨hu,ht⟩,rfl⟩)
        · simp [Path.size,(ih n (by omega) t).mp ht]
        · have e := (ih i.val i.isLt u).mp hu
          have f := (ih (n-i.val) (by omega) t).mp ht
          dsimp only [joinPath,Path.size]
          have := i.isLt
          omega
      · cases p with
        | empty => simp [Path.size]
        | level t =>
          intro h
          exact Or.inl ⟨t,(ih n (by omega) t).mpr (by simpa [Path.size] using h),rfl⟩
        | arch u t =>
          intro h
          simp only [Path.size] at h
          have e : u.size<n+1 := by omega
          exact Or.inr ⟨⟨u.size,e⟩,(u,t),⟨(ih _ e u).mpr rfl,
            (ih _ (by omega) t).mpr (by dsimp;omega)⟩,rfl⟩

lemma join_inj : Function.Injective joinPath := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  simpa [joinPath] using h

lemma family_sum {A : Type*} [AddCommMonoid A] (v : Path → A) (n : ℕ) :
    (∑ p ∈ family (n+1), v p) =
    (∑ t ∈ family n, v (.level t))+
    ∑ i ∈ range (n+1), ∑ u ∈ family i, ∑ t ∈ family (n-i), v (.arch u t) := by
  classical
  let arches (i : Fin (n+1)) := ((family i.val) ×ˢ (family (n-i.val))).image joinPath
  have hlevel : Disjoint ((family n).image Path.level) (univ.biUnion arches) := by
    apply disjoint_left.mpr
    intro p hp ha
    obtain ⟨t,_,rfl⟩ := mem_image.mp hp
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp ha
    obtain ⟨⟨u,w⟩,_,hh⟩ := mem_image.mp hi
    cases hh
  have hdis : ∀ i∈(univ : Finset (Fin (n+1))), ∀ j∈univ, i≠j → Disjoint (arches i) (arches j) := by
    intro i _ j _ hij
    apply disjoint_left.mpr
    intro p hi hj
    obtain ⟨⟨u,t⟩,hut,rfl⟩ := mem_image.mp hi
    obtain ⟨⟨u',t'⟩,hut',he⟩ := mem_image.mp hj
    have hh := join_inj he
    cases hh
    have h₁ := (family_size _ _).mp (mem_product.mp hut).1
    have h₂ := (family_size _ _).mp (mem_product.mp hut').1
    exact hij (Fin.ext (h₁.symm.trans h₂))
  rw [family,sum_union hlevel,sum_image (fun _ _ _ _ h => Path.level.inj h),sum_biUnion hdis]
  congr 1
  rw [←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro i _
  dsimp only [arches]
  rw [sum_image (fun _ _ _ _ h => join_inj h),sum_product]

def riseWeight (f g : ℕ → ℤ) (h : ℕ) (p : Path) : ℤ :=
  ((p.levels h).map f).prod*((p.upSteps h).map g).prod

def peakWeight (f g : ℕ → ℤ) (p : Path) : ℤ :=
  ((p.levels 0).map f).prod * (((slots (p.peaks 0)-slots (p.valleys 0)).map g).prod)

theorem peak_weight_eq (f g : ℕ → ℤ) (p : Path) : peakWeight f g p=riseWeight f g 0 p := by
  rw [peakWeight,riseWeight,free_slots]

/-- One monomial per path, with the power of Y recording its number of rises. -/
def contribution (f g : ℕ → ℤ) (h : ℕ) (p : Path) : Polynomial ℤ :=
  Polynomial.C (riseWeight f g h p)*Polynomial.X^p.rises

def row (f g : ℕ → ℤ) (h n : ℕ) : Polynomial ℤ :=
  ∑ p ∈ family n, contribution f g h p

lemma row_zero (f g : ℕ → ℤ) (h : ℕ) : row f g h 0=1 := by
  simp [row,family,contribution,riseWeight,Path.levels,Path.upSteps,Path.rises]

lemma contribute_level (f g : ℕ → ℤ) (h : ℕ) (t : Path) :
    contribution f g h (.level t)=Polynomial.C (f h)*contribution f g h t := by
  simp [contribution,riseWeight,Path.levels,Path.upSteps,Path.rises,map_mul,mul_assoc]

lemma contribute_arch (f g : ℕ → ℤ) (h : ℕ) (u t : Path) :
    contribution f g h (.arch u t)=Polynomial.C (g h)*Polynomial.X*
      (contribution f g (h+1) u * contribution f g h t) := by
  simp [contribution,riseWeight,Path.levels,Path.upSteps,Path.rises,map_mul,pow_add]
  ring

theorem row_next (f g : ℕ → ℤ) (h n : ℕ) : row f g h (n+1)=
    Polynomial.C (f h)*row f g h n+Polynomial.C (g h)*Polynomial.X*
      ∑ i ∈ range (n+1), row f g (h+1) i*row f g h (n-i) := by
  unfold row
  rw [family_sum]
  simp only [contribute_level,contribute_arch,mul_sum,sum_mul,mul_assoc]
  rw [add_right_inj]
  apply sum_congr rfl
  intro i _
  rw [sum_comm]

end
end Conjectures.SchroderPeaks
