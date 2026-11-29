module

public import Conjectures.SymmetricGreedy
public import Conjectures.BinaryGreedyWeight

/-! # The binary-weight greedy sequence is its own inverse -/

@[expose] public section
namespace Conjectures.BinaryGreedy

theorem weight_eq (i : ℕ) : wt (a i)=wt i := by
  cases i with
  | zero => rfl
  | succ k =>
    by_cases hp : PowTwo (k+1)
    · rw [fixed_power hp]
    · exact (specs hp).2.2.1

theorem positive {i : ℕ} (h : 0 < i) : 0 < a i := by
  have hw : 0 < wt (a i) := weight_eq i ▸ wt_pos h
  by_contra! he
  have eq : a i=0 := by omega
  rw [eq] at hw
  exact Nat.lt_irrefl 0 hw

theorem ordinary_fresh {i j : ℕ} (h : i < j) : a i≠a j := by
  cases j with
  | zero => omega
  | succ j =>
    rcases Nat.eq_zero_or_pos i with rfl|hi
    · change 0≠a (j+1)
      exact (positive (Nat.zero_lt_succ _)).ne'
         |>.symm
    · by_cases hp : PowTwo (j+1)
      · intro eq
        have val : a i=j+1 := eq.trans (fixed_power hp)
        have pi : PowTwo i := (power_iff i).mpr (by rw [← weight_eq i,val];exact (power_iff _).mp hp)
        cases i with
        | zero => omega
        | succ i => rw [fixed_power pi] at val;omega
      · intro eq
        apply (specs hp).1
        exact mem_terms.mpr ⟨i,hi,by omega,eq⟩

theorem injective : Function.Injective a := by
  intro i j eq
  rcases lt_trichotomy i j with h|h|h
  · exact False.elim (ordinary_fresh h eq)
  · exact h
  · exact False.elim (ordinary_fresh h eq.symm)

def eligible (i j : ℕ) : Prop :=
  (i=j ∧ (i=0 ∨ PowTwo i)) ∨
  (0 < i ∧ 0 < j ∧ i≠j ∧ wt i=wt j ∧ 1 < Nat.gcd i j)

theorem rel_symm {i j : ℕ} : eligible i j → eligible j i := by
  rintro (⟨rfl,h⟩|⟨hi,hj,hn,hw,hg⟩)
  · exact Or.inl ⟨rfl,h⟩
  · exact Or.inr ⟨hj,hi,hn.symm,hw.symm,Nat.gcd_comm i j ▸ hg⟩

theorem rel_actual (i : ℕ) : eligible i (a i) := by
  cases i with
  | zero => exact Or.inl ⟨rfl,Or.inl rfl⟩
  | succ i =>
    by_cases hp : PowTwo (i+1)
    · exact Or.inl ⟨(fixed_power hp).symm,Or.inr hp⟩
    · have h:=specs hp
      exact Or.inr ⟨by omega,positive (by omega),h.2.1.symm,h.2.2.1.symm,h.2.2.2⟩

theorem greedy_le (i j : ℕ) (rel : eligible i j) (avail : ∀ k < i,a k≠j) : a i ≤ j := by
  cases i with
  | zero => exact Nat.zero_le _
  | succ i =>
    by_cases hp : PowTwo (i+1)
    · rw [fixed_power hp]
      rcases rel with ⟨e,_⟩|⟨_,_,_,hw,_⟩
      · omega
      · have pj:=(power_iff j).mpr (hw ▸ (power_iff _).mp hp)
        by_contra! lt
        cases j with
        | zero => omega
        | succ j => exact avail _ lt (fixed_power pj)
    · rcases rel with ⟨_,hz|h⟩|⟨_,_,hne,hw,hg⟩
      · omega
      · contradiction
      · have fresh : j∉terms i := by
          intro mem
          obtain ⟨k,_,hle,e⟩:=mem_terms.mp mem
          exact avail k (by omega) e
        unfold PowTwo at hp
        rw [a_succ,next,if_neg hp]
        exact Nat.sInf_le ⟨fresh,hne.symm,hw.symm,hg⟩

theorem involutive : Function.Involutive a :=
  GreedyMatching.involution a eligible rel_symm rel_actual injective greedy_le

theorem bijective : Set.BijOn a {n : ℕ | 1 ≤ n} {m : ℕ | 1 ≤ m} :=
  ⟨fun _ h => positive h,injective.injOn,fun j hj => ⟨a j,positive hj,involutive j⟩⟩

end Conjectures.BinaryGreedy
