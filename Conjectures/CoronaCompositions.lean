import Mathlib

/-! # Bounded compositions in Jeffery's first-corona counting formula -/

namespace Conjectures.Corona
open Finset
noncomputable section

abbrev Good (n a : ℕ) := {c : Composition a // c.blocks.all (fun j => decide (j ≤ n-1)) = true}

def boundedCount (n a : ℕ) : ℕ := Fintype.card (Good n a)

lemma good_iff {n a : ℕ} (c : Composition a) :
    c.blocks.all (fun j => decide (j ≤ n-1)) = true ↔ ∀ j ∈ c.blocks, j ≤ n-1 := by simp

lemma small_count {n a : ℕ} (ha : a<n) : boundedCount n a = 2^(a-1) := by
  classical
  have h : ∀ c : Composition a, c.blocks.all (fun j => decide (j ≤ n-1)) = true :=
    fun c => (good_iff c).mpr (fun j hj => by have := c.blocks_le hj; omega)
  let e : Good n a ≃ Composition a :=
    { toFun := Subtype.val
      invFun := fun c => ⟨c,h c⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  exact (Fintype.card_congr e).trans (composition_card a)

private lemma good_heq {n a b : ℕ} (ha : a=b) {x : Good n a} {y : Good n b}
    (he : x.val.blocks=y.val.blocks) : HEq x y := by
  subst b
  exact heq_of_eq (Subtype.ext (Composition.ext he))

/-- In a composition of s+n-1, removing its first block leaves a composition
of s+i, where i counts backwards from the maximal allowed block length. -/
private def splitFirst {n : ℕ} (hn : 2≤n) (s : ℕ) :
    Good n (s+(n-1)) ≃ (i : Fin (n-1)) × Good n (s+i.val) where
  toFun c := by
    let L := c.val.blocks
    have hsum : L.sum = s+(n-1) := c.val.blocks_sum
    have hne : L≠[] := by intro he; simp [he] at hsum; omega
    have hmem : L.headI ∈ L := by cases hh : L with
                                     | nil => contradiction
                                     | cons a t => simp
    have hpos : 0<L.headI := c.val.blocks_pos hmem
    have hle := (good_iff c.val).mp c.property _ hmem
    let i : Fin (n-1) := ⟨n-1-L.headI,by omega⟩
    refine ⟨i,⟨⟨L.tail,?_,?_⟩,?_⟩⟩
    · intro j hj
      exact c.val.blocks_pos (List.mem_of_mem_tail hj)
    · have := List.headI_add_tail_sum L
      dsimp only [i]
      omega
    · apply (good_iff _).mpr
      intro j hj
      exact (good_iff c.val).mp c.property _ (List.mem_of_mem_tail hj)
  invFun p := by
    let h := n-1-p.1.val
    refine ⟨⟨h::p.2.val.blocks,?_,?_⟩,?_⟩
    · intro j hj
      rcases List.mem_cons.mp hj with rfl|ht
      · dsimp [h]; have := p.1.isLt; omega
      · exact p.2.val.blocks_pos ht
    · simp only [List.sum_cons,Composition.blocks_sum]
      dsimp [h]; have := p.1.isLt; omega
    · apply (good_iff _).mpr
      intro j hj
      rcases List.mem_cons.mp hj with rfl|ht
      · exact Nat.sub_le _ _
      · exact (good_iff _).mp p.2.property _ ht
  left_inv c := by
    apply Subtype.ext
    apply Composition.ext
    change (n-1-(n-1-c.val.blocks.headI)) :: c.val.blocks.tail = c.val.blocks
    obtain ⟨v,hv⟩ := c
    obtain ⟨l,hl,hs⟩ := v
    cases l with
    | nil => simp at hs; omega
    | cons a t =>
      change (n-1-(n-1-a))::t=a::t
      have hb : a≤n-1 := by simpa using ((good_iff _).mp hv a (by simp))
      congr 1; omega
  right_inv := by
    rintro ⟨i,c⟩
    apply Sigma.ext
    · apply Fin.ext
      change n-1-(n-1-i.val)=i.val
      have := i.isLt; omega
    · apply good_heq (by
        change s+(n-1-(n-1-i.val)) = s+i.val
        have := i.isLt; omega)
      rfl

theorem sliding_window {n : ℕ} (hn : 2≤n) (s : ℕ) :
    boundedCount n (s+(n-1)) = ∑ i ∈ range (n-1), boundedCount n (s+i) := by
  unfold boundedCount
  rw [Fintype.card_congr (splitFirst hn s), Fintype.card_sigma,Fin.sum_univ_eq_sum_range (fun i => Fintype.card (Good n (s+i)))]

theorem count_step {n : ℕ} (hn : 2≤n) (s : ℕ) :
    boundedCount n (s+n) + boundedCount n s = 2*boundedCount n (s+(n-1)) := by
  have h := sliding_window hn (s+1)
  have h2 := sliding_window hn s
  have w : s+1+(n-1)= s+n := by omega
  rw [w] at h
  have h3 : (∑ i ∈ range (n-1),boundedCount n (s+1+i)) + boundedCount n s =
      (∑ i ∈ range (n-1),boundedCount n (s+i)) + boundedCount n (s+(n-1)) := by
    have he := Finset.sum_range_succ' (fun i => boundedCount n (s+i)) (n-1)
    rw [Finset.sum_range_succ] at he
    simpa only [Nat.add_zero,Nat.add_right_comm s 1, Nat.add_assoc] using he.symm
  omega

theorem count_at {n : ℕ} (hn : 2≤n) : boundedCount n n + 1 = 2^(n-1) := by
  have h := count_step hn 0
  simp only [Nat.zero_add,small_count (show 0<n by omega),Nat.zero_sub,pow_zero,
    small_count (show n-1<n by omega)] at h
  rw [show n-1=(n-1-1)+1 by omega,pow_succ]
  omega

theorem high_dvd {n r : ℕ} (hn : 2≤n) (hr : r<n) :
    2^(r-1) ∣ boundedCount n (n+r) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have h := count_step hn (r+1)
    rw [show r+1+n=n+(r+1) by omega, show r+1+(n-1)=n+r by omega,
      small_count hr] at h
    obtain ⟨z,hz⟩ := ih (by omega)
    cases r with
    | zero => simp
    | succ r =>
      simp only [Nat.succ_sub_succ_eq_sub,Nat.sub_zero] at h hz ⊢
      have he : 2^(r+1) ∣ 2*boundedCount n (n+(r+1)) := by
        rw [hz,pow_succ]
        exact ⟨z,by ring⟩
      rw [←h] at he
      exact (Nat.dvd_add_iff_left (dvd_refl _)).mpr he

end
end Conjectures.Corona
