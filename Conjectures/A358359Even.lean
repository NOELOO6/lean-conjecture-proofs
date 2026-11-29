import Mathlib.Order.Interval.Finset.Nat
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Even-indexed Lucas numbers in the golden-power Beatty array

Ashburn classifies the odd-indexed Lucas numbers in Proposition 10 of
arXiv:2610.05776. Here the positive rows containing an even-indexed
Lucas number L_s, s ≥ 4, are exactly the even indices i with 2i ≤ s.
The proof locates each scaled Beatty interval using the conjugate power.

Related proofs: Noppakaew, Kanwarunyu and Wanitchatchawan, Fibonacci Quarterly
61 (2023), 167–177; KoaOkano's two-Lucas-number proof in LeftToSolve PR 107452.
-/
namespace Conjectures.EvenLucasBeatty
open scoped goldenRatio
noncomputable section

def lucas : ℕ → ℕ
  | 0 => 2
  | 1 => 1
  | n+2 => lucas (n+1) + lucas n

def inRow (n i : ℕ) : Prop := ∃ k : ℕ, 0 < k ∧ ⌊(k:ℝ)*φ^i⌋₊ = n

private def q : ℝ := -ψ
private theorem hq : 0 < q := neg_pos.mpr Real.goldenConj_neg
private theorem phiq : φ*q=1 := by unfold q; nlinarith [Real.goldenRatio_mul_goldenConj]
private theorem smallq : q < 5/8 := by
  have sq := Real.goldenConj_sq
  unfold q
  by_contra! hh
  nlinarith [mul_nonneg (show 0 ≤ -ψ-5/8 by linarith) (show 0 ≤ -ψ+13/8 by linarith)]

private theorem mono {a b : ℕ} (h : a ≤ b) : q^b ≤ q^a :=
  pow_le_pow_of_le_one hq.le (by linarith [smallq]) h

private theorem bound {a b : ℕ} (h : a ≤ b) : q^b ≤ (5/8:ℝ)^a :=
  (mono h).trans (pow_le_pow_left₀ hq.le smallq.le a)

private theorem luc_pos : ∀ n, 0 < lucas n
  | 0 => by decide
  | 1 => by decide
  | n+2 => by rw [lucas]; exact Nat.add_pos_left (luc_pos (n+1)) _

private theorem binet : ∀ n : ℕ, (lucas n:ℝ)=φ^n+ψ^n
  | 0 => by norm_num [lucas]
  | 1 => by simpa [lucas] using Real.goldenRatio_add_goldenConj.symm
  | n+2 => by
    rw [lucas,Nat.cast_add,binet (n+1),binet n,pow_add φ n 2,pow_add ψ n 2,
      Real.goldenRatio_sq,Real.goldenConj_sq,pow_succ,pow_succ]; ring

private theorem even_binet {s : ℕ} (hs : Even s) : (lucas s:ℝ)=φ^s+q^s := by
  rw [binet]; simp [q,hs.neg_pow]
private theorem odd_binet {s : ℕ} (hs : Odd s) : (lucas s:ℝ)=φ^s-q^s := by
  rw [binet]; simp [q,hs.neg_pow]

private theorem hit {n i : ℕ} :
    inRow n i ↔ ∃ k : ℕ, 0 < k ∧ (n:ℝ)*q^i ≤ k ∧ (k:ℝ) < (n+1)*q^i := by
  have h := pow_pos hq i
  have e (x : ℝ) : (x*φ^i)*q^i=x := by rw [mul_assoc,← mul_pow,phiq,one_pow,mul_one]
  constructor
  · rintro ⟨k,hk,he⟩
    obtain ⟨hl,hu⟩ := (Nat.floor_eq_iff (by positivity : 0 ≤ (k:ℝ)*φ^i)).mp he
    exact ⟨k,hk,by simpa only [e] using mul_le_mul_of_nonneg_right hl h.le,
      by simpa only [e] using mul_lt_mul_of_pos_right hu h⟩
  · rintro ⟨k,hk,hl,hu⟩
    refine ⟨k,hk,(Nat.floor_eq_iff (by positivity : 0 ≤ (k:ℝ)*φ^i)).mpr ⟨?_,?_⟩⟩
    · apply (mul_le_mul_iff_of_pos_right h).mp; rwa [e]
    · apply (mul_lt_mul_iff_of_pos_right h).mp; rwa [e]

private theorem near {n i a : ℕ} {d : ℝ} (ha : 0 < a)
    (hs : (n:ℝ)*q^i=a+d) (hl : -1 < d) (hu : d+q^i ≤ 1) :
    inRow n i ↔ d ≤ 0 ∧ 0 < d+q^i := by
  rw [hit]
  constructor
  · rintro ⟨k,_,h₁,h₂⟩
    rw [add_mul,one_mul,hs] at h₂
    rw [hs] at h₁
    suffices k=a by subst k; constructor <;> linarith
    by_contra hn
    rcases lt_or_gt_of_ne hn with h|h
    · have hh : (k:ℝ)+1 ≤ a := by exact_mod_cast h
      linarith
    · have hh : (a:ℝ)+1 ≤ k := by exact_mod_cast h
      linarith
  · rintro ⟨h₁,h₂⟩
    exact ⟨a,ha,by linarith,by rw [add_mul,one_mul,hs]; linarith⟩

private theorem scaled {s i : ℕ} (hs : Even s) (hi : i ≤ s) :
    (lucas s:ℝ)*q^i = φ^(s-i)+q^(s+i) := by
  rw [even_binet hs,add_mul,pow_add q]
  congr 1
  calc
    _ = φ^(s-i)*(φ^i*q^i) := by rw [← mul_assoc,← pow_add,Nat.sub_add_cancel hi]
    _ = _ := by rw [← mul_pow,phiq,one_pow,mul_one]

/-- Complete positive-row classification for even Lucas indices at least four. -/
theorem rows_of_even_lucas {s i : ℕ} (hs : Even s) (hs₄ : 4 ≤ s) (hi : 0 < i) :
    inRow (lucas s) i ↔ Even i ∧ 2*i ≤ s := by
  by_cases his : i ≤ s
  · have hscale := scaled hs his
    have hh := pow_pos hq (s+i)
    rcases Nat.even_or_odd i with ei|oi
    · have ed : Even (s-i) := by obtain ⟨u,hu⟩ := hs; obtain ⟨v,hv⟩ := ei; exact ⟨u-v,by omega⟩
      have hB := even_binet ed
      have e : (lucas s:ℝ)*q^i = lucas (s-i) + (q^(s+i)-q^(s-i)) := by linarith
      have hle := mono (show s-i ≤ s+i by omega)
      have h₁ := mono (show 0 ≤ s-i by omega)
      have h₂ := bound (show 1 ≤ i by omega)
      rw [near (luc_pos _) e (by simpa using (show -(q^0) < q^(s+i)-q^(s-i) by linarith))
        (by norm_num at h₂; linarith),and_iff_right (sub_nonpos.mpr hle),and_iff_right ei]
      constructor
      · intro h
        by_contra! hc
        have hgap : s-i+2 ≤ i := by obtain ⟨u,hu⟩ := hs; obtain ⟨v,hv⟩ := ei; omega
        have hsm := mono hgap
        have hlg := mono (show s-i+2 ≤ s+i by omega)
        have ht := bound (a:=2) (b:=2) (by omega)
        rw [pow_add q (s-i) 2] at hsm hlg
        nlinarith [mul_nonneg (show 0 ≤ q^(s-i) from (pow_pos hq _).le) (show 0 ≤ 1-2*q^2 by norm_num at ht; linarith)]
      · intro h
        have hh' := mono (show i ≤ s-i by omega)
        linarith
    · have od : Odd (s-i) := by obtain ⟨u,hu⟩ := hs; obtain ⟨v,hv⟩ := oi; exact ⟨u-v-1,by omega⟩
      have hB := odd_binet od
      have e : (lucas s:ℝ)*q^i = lucas (s-i) + (q^(s+i)+q^(s-i)) := by linarith
      have hl : 0 < q^(s+i)+q^(s-i) := add_pos hh (pow_pos hq _)
      have hu : q^(s+i)+q^(s-i)+q^i ≤ 1 := by
        have hsmall := bound (show 5 ≤ s+i by omega)
        by_cases hi₁ : i=1
        · have ha := bound (show 3 ≤ s-i by omega)
          have hb := bound (show 1 ≤ i by omega)
          norm_num at hsmall ha hb; linarith
        · have ha := bound (show 1 ≤ s-i by obtain ⟨u,hu⟩ := hs; obtain ⟨v,hv⟩ := oi; omega)
          have hb := bound (show 3 ≤ i by obtain ⟨v,hv⟩ := oi; omega)
          norm_num at hsmall ha hb; linarith
      rw [near (luc_pos _) e (by linarith) hu]
      exact iff_of_false (fun h => (not_le_of_gt hl) h.1) (by rintro ⟨⟨v,hv⟩,_⟩; obtain ⟨u,hu⟩ := oi; omega)
  · have hej : (lucas s:ℝ)*q^i=q^(i-s)+q^(s+i) := by
      rw [even_binet hs,add_mul,pow_add q]
      congr 1
      have e : q^i=q^s*q^(i-s) := by rw [← pow_add]; congr 1; omega
      rw [e,← mul_assoc,← mul_pow,phiq,one_pow,one_mul]
    apply iff_of_false _ (by rintro ⟨_,h⟩; omega)
    rw [hit]; rintro ⟨k,hk,_,hu⟩
    rw [add_mul,one_mul,hej] at hu
    have ha := bound (show 1 ≤ i-s by omega)
    have hb := bound (show 5 ≤ s+i by omega)
    have hc := bound (show 5 ≤ i by omega)
    have hk' : (1:ℝ) ≤ k := by exact_mod_cast hk
    norm_num at ha hb hc; linarith

/-- The full set of positive rows containing L_s has cardinality floor(s/4). -/
theorem even_lucas_multiplicity {s : ℕ} (hs : Even s) (hs₄ : 4 ≤ s) :
    ∃ rows : Finset ℕ, (∀ i, i ∈ rows ↔ 0 < i ∧ inRow (lucas s) i) ∧
      rows.card = s / 4 := by
  refine ⟨(Finset.Icc 1 (s/4)).image (fun j => 2*j), ?_, ?_⟩
  · intro i
    simp only [Finset.mem_image, Finset.mem_Icc]
    constructor
    · rintro ⟨j, ⟨hj,hb⟩, rfl⟩
      have hp : 0 < 2*j := by omega
      exact ⟨hp,(rows_of_even_lucas hs hs₄ hp).mpr ⟨⟨j,by omega⟩,by omega⟩⟩
    · rintro ⟨hi,hrow⟩
      obtain ⟨⟨j,hj⟩,hb⟩ := (rows_of_even_lucas hs hs₄ hi).mp hrow
      exact ⟨j,⟨by omega,by omega⟩,by omega⟩
  · have hinj : Function.Injective (fun j : ℕ => 2*j) := by
      intro a b h; change 2*a=2*b at h; omega
    rw [Finset.card_image_of_injective _ hinj,Nat.card_Icc]
    omega

/-- The two exceptional even-indexed Lucas numbers are 2 and 3. -/
theorem small_even_lucas (i : ℕ) (hi : 0 < i) :
    (inRow (lucas 0) i ↔ i = 2) ∧ (inRow (lucas 2) i ↔ i = 1) := by
  change (inRow 2 i ↔ i=2) ∧ (inRow 3 i ↔ i=1)
  have hs : q^2+q=1 := by unfold q; nlinarith [Real.goldenConj_sq]
  have hlo : 3/5 < q := by
    by_contra! h
    nlinarith [mul_nonneg (show 0 ≤ 3/5-q by linarith) (show 0 ≤ q+8/5 by linarith [hq])]
  have hhi := smallq
  by_cases h₁ : i=1
  · subst i
    simp only [hit,pow_one,Nat.cast_ofNat,show (1:ℕ) ≠ 2 by decide,iff_false,iff_true]
    constructor
    · rintro ⟨k,_,hk,hupp⟩
      have hk' : 1 < k := by exact_mod_cast (show (1:ℝ) < k by linarith)
      have hk'' : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      omega
    · exact ⟨2,by decide,by norm_num; linarith,by norm_num; linarith⟩
  by_cases h₂ : i=2
  · subst i
    simp only [hit,Nat.cast_ofNat,show (2:ℕ) ≠ 1 by decide,iff_true,iff_false]
    constructor
    · exact ⟨1,by decide,by norm_num; linarith,by norm_num; linarith⟩
    · rintro ⟨k,_,hk,hupp⟩
      have hk' : 1 < k := by exact_mod_cast (show (1:ℝ) < k by linarith)
      have hk'' : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      omega
  have ht := bound (show 3 ≤ i by omega)
  have hn (n : ℕ) (hn : n ≤ 3) : ¬ inRow n i := by
    rw [hit]; rintro ⟨k,hk,_,hu⟩
    have hn' : (n:ℝ) ≤ 3 := by exact_mod_cast hn
    have hk' : (1:ℝ) ≤ k := by exact_mod_cast hk
    norm_num at ht
    nlinarith [mul_nonneg (show 0 ≤ 3-(n:ℝ) by linarith) (pow_pos hq i).le]
  exact ⟨iff_of_false (hn 2 (by decide)) h₂,iff_of_false (hn 3 (by decide)) h₁⟩

end
end Conjectures.EvenLucasBeatty
