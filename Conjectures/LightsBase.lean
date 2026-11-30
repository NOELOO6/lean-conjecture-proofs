import Conjectures.LightsModFib
import Conjectures.LightsSizes

/-! Exact polynomial Bézout certificates for the six base-board nullities. -/
namespace LightsBase
open LightsBits LightsRank LightsModFib LightsOut Polynomial
open scoped Polynomial

def bitsPair : ℕ → Bits × Bits
  | 0 => ([],[true])
  | n+1 =>
    let (a,b):=bitsPair n
    (b,plus (false::b) a)

theorem bitsPair_ok (n : ℕ) :
    poly (bitsPair n).1=fibP n ∧ poly (bitsPair n).2=fibP (n+1) := by
  induction n with
  | zero => simp [bitsPair,poly,bit,fibP]
  | succ n ih =>
    obtain ⟨a,b⟩:=ih
    simp only [bitsPair,poly_plus,poly,bit,Bool.false_eq_true,if_false,map_zero,zero_add,a,b]
    exact ⟨trivial,rfl⟩

def check (N d : ℕ) (g u v a b : Bits) : Bool :=
  let f:=(bitsPair N).1
  let s:=subst f varShift
  (degreeCode g == some d) && same (times g u) f && same (times g v) s &&
    same (plus (times a f) (times b s)) g

theorem check_sound {N d : ℕ} {g u v a b : Bits} (h : check N d g u v a b=true) :
    (common N).natDegree=d := by
  simp only [check,Bool.and_eq_true,beq_iff_eq,same_iff] at h
  obtain ⟨⟨⟨deg,left⟩,right⟩,bez⟩:=h
  simp only [poly_times,poly_plus,poly_subst,(bitsPair_ok N).1,poly_varShift] at left right bez
  have dl : poly g ∣ fibP N := ⟨_,left.symm⟩
  have dr : poly g ∣ translate (fibP N) := ⟨_,right.symm⟩
  have above : poly g ∣ common N := dvd_gcd dl dr
  have below : common N ∣ poly g := by
    rw [←bez]
    exact dvd_add (dvd_mul_of_dvd_right (gcd_dvd_left _ _) _) (dvd_mul_of_dvd_right (gcd_dvd_right _ _) _)
  have sp := degree_spec g
  rw [deg] at sp
  have nz : poly g ≠ 0 := by
    intro z
    have c : (poly g).coeff d≠0 := by simp [coeff,sp.1,bit]
    exact c (by simp [z])
  have gc : common N ≠ 0 := by intro z;rw [z] at below;exact nz (zero_dvd_iff.mp below)
  exact (le_antisymm (Polynomial.natDegree_le_of_dvd below nz)
    (Polynomial.natDegree_le_of_dvd above gc)).trans (natDegree_of_some deg)

theorem base_6 : (common 6).natDegree=2 :=
  check_sound (N:=6) (d:=2) (g:=(decode 3 6)) (u:=(decode 4 15)) (v:=(decode 4 8))
    (a:=(decode 2 3)) (b:=(decode 2 2)) (by decide +kernel)

theorem base_5 : (common 5).natDegree=4 :=
  check_sound (N:=5) (d:=4) (g:=(decode 5 21)) (u:=(decode 1 1)) (v:=(decode 1 1))
    (a:=(decode 0 0)) (b:=(decode 1 1)) (by decide +kernel)

theorem base_12 : (common 12).natDegree=6 :=
  check_sound (N:=12) (d:=6) (g:=(decode 7 120)) (u:=(decode 6 51)) (v:=(decode 6 32))
    (a:=(decode 4 15)) (b:=(decode 4 8)) (by decide +kernel)

theorem base_10 : (common 10).natDegree=8 :=
  check_sound (N:=10) (d:=8) (g:=(decode 9 273)) (u:=(decode 2 2)) (v:=(decode 2 3))
    (a:=(decode 1 1)) (b:=(decode 1 1)) (by decide +kernel)

theorem base_17 : (common 17).natDegree=8 :=
  check_sound (N:=17) (d:=8) (g:=(decode 9 261)) (u:=(decode 9 341)) (v:=(decode 9 321))
    (a:=(decode 5 16)) (b:=(decode 5 17)) (by decide +kernel)

theorem base_30 : (common 30).natDegree=10 :=
  check_sound (N:=30) (d:=10) (g:=(decode 11 1638)) (u:=(decode 20 1044495)) (v:=(decode 20 559240))
    (a:=(decode 6 51)) (b:=(decode 6 32)) (by decide +kernel)

#print axioms base_30
end LightsBase
