import DetGeometry
namespace Ramsey
open OMA.S_oeis_a022344
open scoped goldenRatio
noncomputable section

def pair (F : ℤ → ℤ) (i : ℤ) : ℤ × ℤ := (F (i+1), F i)

theorem pair_succ {F : ℤ → ℤ} (hF : IsFibSeq F) (i : ℤ) :
    pair F (i+1) = step (pair F i) := by
  apply Prod.ext
  · exact hF i
  · rfl

theorem pair_iter {F : ℤ → ℤ} (hF : IsFibSeq F) (i : ℤ) (k : ℕ) :
    pair F (i+k) = (step^[k]) (pair F i) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.cast_succ, ← add_assoc, pair_succ hF, ih, Function.iterate_succ_apply']

theorem pair_same {F : ℤ → ℤ} (hF : IsFibSeq F) (i j : ℤ) :
    sameRow (pair F i) (pair F j) := by
  let t := max i j
  have hi : i ≤ t := le_max_left _ _
  have hj : j ≤ t := le_max_right _ _
  refine ⟨(t-i).toNat,(t-j).toNat,?_⟩
  rw [← pair_iter hF, ← pair_iter hF]
  congr 1 <;> omega

theorem fib_ext_rec (a b : ℤ) : IsFibSeq (fibExt a b) := by
  intro i
  cases i with
  | ofNat k => change fibNat a b (k+2) = fibNat a b (k+1) + fibNat a b k; rfl
  | negSucc k =>
    match k with
    | 0 => change b = a + (b-a); ring
    | 1 => change a = (b-a) + (2*a-b); ring
    | k+2 =>
      change fibNeg a b k = fibNeg a b (k+1) + fibNeg a b (k+2)
      rw [fibNeg]; ring

theorem row_rec (r : ℕ) : IsFibSeq (wythoffRow r) := fib_ext_rec _ _
theorem row_pair (r : ℕ) : pair (wythoffRow r) 0 = basePair r := by
  apply Prod.ext
  · change ⌊((r+1:ℕ):ℝ)*φ⌋ = ⌊((r:ℝ)+1)*φ⌋
    push_cast
    rfl
  · rfl

theorem agreement {F G : ℤ → ℤ} (hF : IsFibSeq F) (hG : IsFibSeq G)
    {a b : ℤ} (h : pair F a = pair G b) (i : ℤ) : F (i+a) = G (i+b) := by
  let k := max 0 (-i)
  have hk : 0 ≤ k := le_max_left _ _
  have hi : 0 ≤ i+k := by dsimp [k]; omega
  suffices hp : pair F (i+a) = pair G (i+b) by exact congrArg Prod.snd hp
  apply step_inj.iterate k.toNat
  rw [← pair_iter hF, ← pair_iter hG]
  have e (j : ℤ) : i+j+(k.toNat:ℤ) = j+((i+k).toNat:ℤ) := by omega
  rw [e a,e b,pair_iter hF,pair_iter hG,h]

theorem row_of_same {F : ℤ → ℤ} (hF : IsFibSeq F) (i : ℤ) (r : ℕ)
    (hs : sameRow (pair F i) (basePair r)) : AppearsInRow F r := by
  obtain ⟨a,b,h⟩ := hs
  rw [← row_pair,← pair_iter hF,← pair_iter (row_rec r),zero_add] at h
  refine ⟨i+a-b,fun z => ?_⟩
  have hz := agreement hF (row_rec r) h (z-b)
  convert hz using 2 <;> omega

theorem same_of_row {F : ℤ → ℤ} (hF : IsFibSeq F) {r : ℕ} (h : AppearsInRow F r) :
    sameRow (pair F 0) (basePair r) := by
  obtain ⟨s,hs⟩ := h
  have hp : pair F s = basePair r := by
    rw [← row_pair]; apply Prod.ext
    · simpa [pair,add_comm] using hs 1
    · simpa [pair] using hs 0
  rw [← hp]; exact pair_same hF 0 s

theorem row_unique {F : ℤ → ℤ} (hF : IsFibSeq F) {r s : ℕ} (hr : AppearsInRow F r)
    (hs : AppearsInRow F s) : r=s :=
  base_unique _ _ (same_trans (same_symm (same_of_row hF hr)) (same_of_row hF hs))

theorem gap_iter (p : ℤ × ℤ) (k : ℕ) :
    gap ((step^[k]) p) = (1-φ)^k*gap p := by
  induction k with
  | zero => simp
  | succ k ih => rw [Function.iterate_succ_apply',gap_step,ih,pow_succ]; ring

theorem find_row {F : ℤ → ℤ} (hF : IsFibSeq F) (he : EventuallyPos F) :
    ∃ r, AppearsInRow F r := by
  obtain ⟨i,hi⟩ := he
  let v := |gap (pair F i)|
  have hv : 0 ≤ v := abs_nonneg _
  obtain ⟨k,hk⟩ := exists_pow_lt_of_lt_one (show 0 < (v+1)⁻¹ by positivity)
    (show |1-φ| < 1 by rw [abs_lt]; constructor <;> linarith [phi_bounds.1,phi_bounds.2])
  have hh : |1-φ|^k*(v+1) < 1 := (lt_div_iff₀ (by positivity : 0<v+1)).mp (by simpa only [one_div] using hk)
  have hm : |1-φ|^k*v < 1 := by nlinarith [pow_nonneg (abs_nonneg (1-φ)) k]
  have hgap : |gap (pair F (i+k))| < 1 := by
    rw [pair_iter hF,gap_iter,abs_mul,abs_pow]; exact hm
  obtain ⟨hl,hu⟩ := abs_lt.mp hgap
  let j := i+(k:ℤ)
  have hx := hi (j+1) (by dsimp [j]; omega)
  have hy := hi j (by dsimp [j]; omega)
  have ex : (((F (j+1)).toNat:ℕ):ℝ) = (F (j+1):ℝ) := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg (by omega)]
  have ey : (((F j).toNat:ℕ):ℝ) = (F j:ℝ) := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg (by omega)]
  obtain ⟨r,d,hd⟩ := normalize (F (j+1)).toNat (F j).toNat (by omega)
    (by rw [ex,ey]; exact hl.le)
    (by rw [ex,ey]; exact hu.le.trans (by linarith [phi_bounds.1]))
  refine ⟨r,row_of_same hF j r ⟨0,d,?_⟩⟩
  rw [hd]; simp [pair,Int.toNat_of_nonneg hx.le,Int.toNat_of_nonneg hy.le]

end
end Ramsey
