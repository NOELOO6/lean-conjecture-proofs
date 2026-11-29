module

public import Conjectures.FibonacciSquareWindow

/-! # Lattice points between the two neighboring Fibonacci fractions -/

@[expose] public section
namespace Conjectures.FibonacciCF

def coordinates (p q b c : ℤ) : Prop := ∃ x y : ℕ,
  b=(x:ℤ)*q+(y:ℤ)*(p+q) ∧ c=(x:ℤ)*p+(y:ℤ)*q

private theorem unimodular (p q b c z : ℤ) (det : q*q-p*(p+q)=z) (unit : z*z=1) :
    coordinates p q b c ↔ 0 ≤ (b*q-c*(p+q))*z ∧ 0 ≤ (c*q-b*p)*z := by
  constructor
  · rintro ⟨x,y,rfl,rfl⟩
    constructor
    · calc
        0 ≤ (x:ℤ) := by positivity
        _ = (x:ℤ)*(q*q-p*(p+q))*z := by rw [det,mul_assoc,unit,mul_one]
        _ = _ := by ring
    · calc
        0 ≤ (y:ℤ) := by positivity
        _ = (y:ℤ)*(q*q-p*(p+q))*z := by rw [det,mul_assoc,unit,mul_one]
        _ = _ := by ring
  · rintro ⟨hx,hy⟩
    refine ⟨((b*q-c*(p+q))*z).toNat,((c*q-b*p)*z).toNat,?_,?_⟩
    · rw [Int.toNat_of_nonneg hx,Int.toNat_of_nonneg hy]
      calc
        b = b*(q*q-p*(p+q))*z := by rw [det,mul_assoc,unit,mul_one]
        _ = _ := by ring
    · rw [Int.toNat_of_nonneg hx,Int.toNat_of_nonneg hy]
      calc
        c = c*(q*q-p*(p+q))*z := by rw [det,mul_assoc,unit,mul_one]
        _ = _ := by ring

theorem window (m : ℕ) (p q : ℤ) (ha : 0 < m.sqrt) (hp : 0 ≤ p) (hq : 0 < q)
    (norm : oval p q= -1 ∨ oval p q=1) :
    between ((p:ℝ)/q) ((q:ℝ)/(p+q)) (fracRoot m) ↔ coordinates p q (width m) (height m) := by
  have pos : 0 < p+q := by omega
  have rpos : 0 < (p:ℝ)+q := by exact_mod_cast pos
  have qr : (0:ℝ)<q := by exact_mod_cast hq
  have det : q*q-p*(p+q) = -oval p q := by unfold oval;ring
  rcases norm with h|h
  · have d : q*q-p*(p+q)=1 := by rw [det,h];norm_num
    have d1 : oval q (p+q)=1 := by rw [oval_next,h];norm_num
    have order : (p:ℝ)/q < (q:ℝ)/(p+q) := (div_lt_div_iff₀ qr rpos).mpr (by
      have e : (q:ℝ)*q-p*(p+q)=1 := by exact_mod_cast d
      linarith)
    have e1:=lower_endpoint m p q ha hp hq h
    have e2:=upper_endpoint m q (p+q) ha hq.le pos d1
    push_cast at e2
    rw [unimodular _ _ _ _ 1 d (by decide)]
    simp only [mul_one]
    unfold between
    constructor
    · rintro (⟨a,b⟩|⟨b,a⟩)
      · exact ⟨sub_nonneg.mpr (e2.mp b),sub_nonneg.mpr (e1.mp a)⟩
      · linarith
    · rintro ⟨a,b⟩
      exact Or.inl ⟨e1.mpr (sub_nonneg.mp b),e2.mpr (sub_nonneg.mp a)⟩
  · have d : q*q-p*(p+q)= -1 := by rw [det,h]
    have d1 : oval q (p+q)= -1 := by rw [oval_next,h]
    have order : (q:ℝ)/(p+q) < (p:ℝ)/q := (div_lt_div_iff₀ rpos qr).mpr (by
      have e : (q:ℝ)*q-p*(p+q)= -1 := by exact_mod_cast d
      linarith)
    have e1:=upper_endpoint m p q ha hp hq h
    have e2:=lower_endpoint m q (p+q) ha hq.le pos d1
    push_cast at e2
    rw [unimodular _ _ _ _ (-1) d (by decide)]
    simp only [mul_neg_one,neg_sub,sub_nonneg]
    unfold between
    constructor
    · rintro (⟨a,b⟩|⟨b,a⟩)
      · linarith
      · exact ⟨e2.mp b,e1.mp a⟩
    · rintro ⟨b,a⟩
      exact Or.inr ⟨e2.mpr b,e1.mpr a⟩

theorem root_coords (m k : ℕ) (hm : ¬IsSquare m) :
    hasDenominators (k+1) (fracRoot m) ↔
      coordinates (Nat.fib k) (Nat.fib (k+1)) (width m) (height m) := by
  obtain ⟨a,l,r,irr⟩:=fraction_data hm
  rw [matches_ones,cylinder _ _ ⟨l,r⟩ irr,mob_fib,right_fib,Nat.fib_add_two (n:=k),Nat.cast_add]
  have e:=window m (Nat.fib k) (Nat.fib (k+1)) a (by positivity)
    (by exact_mod_cast Nat.fib_pos.mpr (by omega)) (fib_oval k)
  simpa only [Int.cast_natCast] using e

end Conjectures.FibonacciCF
