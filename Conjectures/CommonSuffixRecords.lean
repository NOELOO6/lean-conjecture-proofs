import Mathlib

/-!
# Record lengths of matching terminal digits in different bases

Source: https://oeis.org/A396363
Conjecture: Charles L. Hohn

Nat.digits lists digits from right to left, so equal prefixes of the
lists give equal terminal digit blocks. A pair witnesses the record
when it attains the maximum at that integer, exceeding every earlier
positive integer's maximum. We order the two bases by size.
-/

namespace OMA.S_oeis_a396363

def SharesDigits (n b c k : ℕ) : Prop :=
  2 ≤ b ∧ b < c ∧ k ≤ (Nat.digits b n).length ∧
    k ≤ (Nat.digits c n).length ∧ (Nat.digits b n).take k = (Nat.digits c n).take k

def OtherBaseRecord (n : ℕ) : Prop :=
  0 < n ∧ ∃ b c k : ℕ, SharesDigits n b c k ∧ (b ≠ 2 ∨ c ≠ 3) ∧
    (∀ u v l : ℕ, SharesDigits n u v l → l ≤ k) ∧
    (∀ m : ℕ, 0 < m → m < n → ∀ u v l : ℕ, SharesDigits m u v l → l < k)

end OMA.S_oeis_a396363

namespace CommonSuffix396363

open OMA.S_oeis_a396363

/-- Equality of the low k digits, allowing leading zeroes during the computation. -/
private def matches (u v : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, x, y => (x%u == y%v) && matches u v k (x/u) (y/v)

private theorem matches_of_digits {u v : ℕ} (hu : 1 < u) (hv : 1 < v) (k x y : ℕ)
    (hx : k ≤ (Nat.digits u x).length) (hy : k ≤ (Nat.digits v y).length)
    (h : (Nat.digits u x).take k = (Nat.digits v y).take k) : matches u v k x y = true := by
  induction k generalizing x y with
  | zero => rfl
  | succ k ih =>
    have xp : 0 < x := by by_contra! h0; have : x=0 := by omega; simp [this] at hx
    have yp : 0 < y := by by_contra! h0; have : y=0 := by omega; simp [this] at hy
    rw [Nat.digits_def' hu xp] at hx h
    rw [Nat.digits_def' hv yp] at hy h
    simp only [List.take_succ_cons, List.cons.injEq] at h
    simp only [List.length_cons, Nat.succ_le_succ_iff] at hx hy
    simp [matches, h.1, ih _ _ hx hy h.2]

private theorem shorten {n u v k j : ℕ} (h : SharesDigits n u v k) (hj : j ≤ k) :
    SharesDigits n u v j := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := h
  refine ⟨h1,h2,hj.trans h3,hj.trans h4,?_⟩
  simpa only [List.take_take, Nat.min_eq_left hj] using congrArg (List.take j) h5

private theorem size_bound {n u v k : ℕ} (hn : n ≠ 0) (h : SharesDigits n u v (k+1)) :
    v^k ≤ n := by
  obtain ⟨hu, huv, _, len, _⟩ := h
  have p := Nat.base_pow_length_digits_le v n (by omega) hn
  have q : v^(k+1) ≤ v^(Nat.digits v n).length := Nat.pow_le_pow_right (by omega) len
  rw [pow_succ, Nat.mul_comm] at q
  exact Nat.le_of_mul_le_mul_left (q.trans p) (by omega)

private def passes (m : ℕ) : Bool :=
  decide (m ≥ 65664) ||
    ((decide (m < 6561) || !(matches 2 3 9 m m)) &&
     (decide (m < 65536) || (!(matches 2 4 9 m m) && !(matches 3 4 9 m m))))

private def block (b : ℕ) : Bool := (List.range 256).all (fun i => passes (256*b+i))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
private theorem groups (g : Fin 17) :
    (List.range 16).all (fun j => block (16*g.val+j)) = true := by
  fin_cases g <;> decide

private theorem passes_all (m : ℕ) (hm : m < 65664) : passes m = true := by
  have a := List.all_eq_true.mp (groups ⟨m/4096,by omega⟩) (m/256%16)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  change block (16*(m/4096)+m/256%16)=true at a
  rw [show 16*(m/4096)+m/256%16=m/256 by omega] at a
  have b := List.all_eq_true.mp a (m%256) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  change passes (256*(m/256)+m%256) = true at b
  rwa [show 256*(m/256)+m%256=m by omega] at b

theorem exceptional_record : OtherBaseRecord 65664 := by
  have witness : SharesDigits 65664 3 4 9 := by unfold SharesDigits; decide
  refine ⟨by decide,3,4,9,witness,Or.inl (by decide),?_,?_⟩
  · intro u v l h
    by_contra! hbad
    have s := shorten h (show 10 ≤ l by omega)
    have bound := size_bound (by decide : 65664 ≠ 0) s
    have hv : v < 4 := by
      by_contra! h4
      have w := Nat.pow_le_pow_left h4 9
      omega
    obtain ⟨hu,huv,_,_,w⟩ := s
    have U : u=2 := by omega
    have V : v=3 := by omega
    subst u; subst v
    exact (by decide : (Nat.digits 2 65664).take 10 ≠ (Nat.digits 3 65664).take 10) w
  · intro m hm hm' u v l h
    by_contra! hbad
    have s := shorten h (show 9 ≤ l by omega)
    have bound := size_bound (by omega : m ≠ 0) s
    have hv : v < 5 := by
      by_contra! h5
      have w := Nat.pow_le_pow_left h5 8
      omega
    obtain ⟨hu,huv,lu,lv,eq⟩ := s
    have b := matches_of_digits (by omega : 1<u) (by omega : 1<v) 9 m m lu lv eq
    have z := passes_all m hm'
    have H : (u=2 ∧ v=3) ∨ (u=2 ∧ v=4) ∨ (u=3 ∧ v=4) := by omega
    rcases H with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    all_goals norm_num at bound
    all_goals simp [passes, b, show ¬m≥65664 by omega, show ¬m<6561 by omega] at z
    all_goals omega

end CommonSuffix396363
