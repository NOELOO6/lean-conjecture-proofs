import Bounds3
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Data.Nat.ModEq

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def unitsTo (X : ℕ) := (Ioc 0 X).filter (fun d => d.Coprime 3)
def terms (N s : ℕ) := (Ioc 0 N).filter (fun m => m % 3 = s)
def inv3 (d : ℕ) := (d % 3)^3 % 3

theorem cop_mod (n : ℕ) : (n%3).Coprime 3 ↔ n.Coprime 3 := by
  change Nat.gcd (n % 3) 3 = 1 ↔ Nat.gcd n 3 = 1
  rw [← Nat.gcd_rec, Nat.gcd_comm]

theorem unit_pos {s : ℕ} (h : s.Coprime 3) : 0 < s := by
  by_contra! h0
  have : s = 0 := by omega
  simp [this] at h

theorem inv3_mul (d : ℕ) (hd : d.Coprime 3) : inv3 d * d ≡ 1 [MOD 3] := by
  have hh : ∀ a : Fin 3, a.val.Coprime 3 → a.val^3%3*a.val%3=1 := by decide +kernel
  have h := hh ⟨d%3, Nat.mod_lt _ (by decide)⟩ ((cop_mod d).2 hd)
  simpa only [Nat.ModEq, inv3, Nat.mul_mod, Nat.mod_mod] using h

theorem unit_shift {d m s : ℕ} (hd : d.Coprime 3) :
    d*m ≡ s [MOD 3] ↔ m ≡ inv3 d*s [MOD 3] := by
  have h₁ := inv3_mul d hd
  constructor
  · intro hm
    have H := hm.mul_left (inv3 d)
    rw [← Nat.mul_assoc] at H
    exact (by simpa using (h₁.mul_right m).symm : m ≡ inv3 d * d * m [MOD 3]).trans H
  · intro hm
    have H := hm.mul_left d
    rw [← Nat.mul_assoc, Nat.mul_comm d (inv3 d)] at H
    exact H.trans (by simpa using h₁.mul_right s)

theorem inv3_unit {d : ℕ} (hd : d.Coprime 3) : (inv3 d).Coprime 3 :=
  Nat.coprime_of_mul_modEq_one d (inv3_mul d hd)

theorem terms_image {N s : ℕ} (hs : 0<s) (hu : s<3) :
    (range (count N s)).image (fun j => s+3*j) = terms N s := by
  ext m
  simp only [terms, mem_image, mem_range, mem_filter, mem_Ioc, count]
  constructor
  · rintro ⟨j,hj,rfl⟩
    constructor
    · constructor <;> omega
    · omega
  · rintro ⟨⟨hm,hmN⟩,hmod⟩
    exact ⟨m/3, by omega, by omega⟩

theorem card_terms {N s : ℕ} (hs : 0<s) (hu : s<3) : (terms N s).card = count N s := by
  rw [← terms_image hs hu, card_image_of_injective]
  · simp
  · intro a b h; dsimp at h; omega

theorem logAP_terms {N s : ℕ} (hs : 0<s) (hu : s<3) :
    logAP 3 s (count N s) = ∑ n ∈ terms N s, Real.log n := by
  rw [← terms_image hs hu, sum_image]
  · rfl
  · intro x hx y hy he; dsimp at he; omega

theorem terms_multiples {N s d : ℕ} (hd0 : 0<d) (hd : d.Coprime 3) (hu : s<3) :
    (terms N s).filter (fun m => d ∣ m) =
    (terms (N/d) ((inv3 d*s)%3)).image (fun j => d*j) := by
  ext m
  simp only [terms, mem_filter, mem_Ioc, mem_image]
  constructor
  · rintro ⟨⟨⟨hm,hmN⟩,hms⟩,j,rfl⟩
    have hj0 : 0 < j := by
      by_contra! h
      have hz : j = 0 := by omega
      simp [hz] at hm
    refine ⟨j, ⟨⟨hj0, (Nat.le_div_iff_mul_le hd0).2 (by simpa [Nat.mul_comm] using hmN)⟩, ?_⟩, rfl⟩
    exact (unit_shift hd).1 (show d*j ≡ s [MOD 3] by simpa [Nat.ModEq,Nat.mod_eq_of_lt hu] using hms)
  · rintro ⟨j,⟨⟨hj,hjN⟩,hjs⟩,rfl⟩
    refine ⟨⟨⟨Nat.mul_pos hd0 hj, ?_⟩,?_⟩, dvd_mul_right d j⟩
    · simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hd0).1 hjN
    · have h := (unit_shift hd).2 (show j ≡ inv3 d*s [MOD 3] from hjs)
      simpa [Nat.ModEq, Nat.mod_eq_of_lt hu] using h

/-- Decompose every log in the progression into its von Mangoldt divisor sum. -/
theorem convolution {N X s : ℕ} (hNX : N ≤ X) (hs : s.Coprime 3) (hu : s<3) :
    logAP 3 s (count N s) =
      ∑ d ∈ unitsTo X, vonMangoldt d * (count (N/d) ((inv3 d*s)%3) : ℕ) := by
  classical
  rw [logAP_terms (unit_pos hs) hu]
  have hdiv (n : ℕ) (hn : n ∈ terms N s) :
      n.divisors = (unitsTo X).filter (fun d => d ∣ n) := by
    obtain ⟨⟨hn0,hnN⟩,hns⟩ := (show (0<n ∧ n≤N) ∧ n%3=s from by simpa [terms] using hn)
    have hnc : n.Coprime 3 := (cop_mod n).1 (hns.symm ▸ hs)
    ext d
    simp only [Nat.mem_divisors, unitsTo, mem_filter, mem_Ioc]
    constructor
    · rintro ⟨hd,_⟩
      exact ⟨⟨⟨Nat.pos_of_dvd_of_pos hd hn0,(Nat.le_of_dvd hn0 hd).trans (hnN.trans hNX)⟩,
        hnc.coprime_dvd_left hd⟩, hd⟩
    · exact fun h => ⟨h.2, hn0.ne'⟩
  calc
    _ = ∑ n ∈ terms N s, ∑ d ∈ unitsTo X, if d ∣ n then vonMangoldt d else 0 := by
      apply sum_congr rfl; intro n hn
      rw [← vonMangoldt_sum, hdiv n hn, sum_filter]
    _ = ∑ d ∈ unitsTo X, ∑ n ∈ terms N s, if d ∣ n then vonMangoldt d else 0 := sum_comm
    _ = _ := by
      apply sum_congr rfl; intro d hd
      obtain ⟨⟨hd0,_⟩,hdc⟩ := (show (0<d ∧ d≤X) ∧ d.Coprime 3 from by simpa [unitsTo] using hd)
      have hc := (cop_mod _).2 (Nat.Coprime.mul_left (inv3_unit hdc) hs)
      rw [← sum_filter, sum_const, terms_multiples hd0 hdc hu, card_image_of_injective, card_terms (unit_pos hc) (Nat.mod_lt _ (by decide)), nsmul_eq_mul, mul_comm]
      intro x y he; exact Nat.eq_of_mul_eq_mul_left hd0 he
end
end ProgressionEstimate
