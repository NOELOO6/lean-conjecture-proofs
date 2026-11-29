module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.Tactic

/-! # Rational numbers with odd denominators

A rational in this ring that becomes integral after multiplication by a
power of two is already an integer, by Bézout. For n ≥ 2, dividing 2ⁿ
by n−1 gives an even element of the same ring.
-/

@[expose] public section
namespace Conjectures.OddDenominators

def ringOf : Subring ℚ where
  carrier := {q | ∃ b : ℕ, Odd b ∧ ∃ z : ℤ, q*b=z}
  one_mem' := ⟨1,by decide,1,by norm_num⟩
  zero_mem' := ⟨1,by decide,0,by norm_num⟩
  neg_mem' := by
    rintro q ⟨b,h,z,e⟩
    exact ⟨b,h,-z,by push_cast;rw [neg_mul,e]⟩
  add_mem' := by
    rintro q r ⟨a,ha,z,ez⟩ ⟨b,hb,w,ew⟩
    refine ⟨a*b,ha.mul hb,z*b+w*a,?_⟩
    push_cast; rw [←ez,←ew];ring
  mul_mem' := by
    rintro q r ⟨a,ha,z,ez⟩ ⟨b,hb,w,ew⟩
    refine ⟨a*b,ha.mul hb,z*w,?_⟩
    push_cast; rw [←ez,←ew];ring

abbrev Local := ringOf

theorem divide_weight (n : ℕ) (hn : 2≤n) (r : Local) :
    ∃ u : Local, ((n:Local)-1)*u=2^n*r ∧ 2∣u := by
  obtain ⟨k,m,hm,h⟩ := Nat.exists_eq_two_pow_mul_odd (n:=n-1) (by omega)
  have hm0 : m≠0 := fun e => by subst m;simp at hm
  have hk : k+1≤n := by
    have hp : k < 2^k := Nat.lt_two_pow_self
    have hle : 2^k≤2^k*m := Nat.le_mul_of_pos_right _ (by omega)
    omega
  have hi : (1/(m:ℚ))∈ringOf := ⟨m,hm,1,by push_cast;field_simp⟩
  let z : Local := ⟨1/(m:ℚ),hi⟩
  have hz : (m:Local)*z=1 := by
    apply Subtype.ext
    change (m:ℚ)*(1/(m:ℚ))=1
    field_simp
  have he : (n:Local)-1=2^k*(m:Local) := by
    have eq := congrArg (fun a : ℕ => (a:Local)) h
    simpa [Nat.cast_sub (by omega : 1≤n)] using eq
  let v := (2:Local)^(n-(k+1))*r*z
  refine ⟨2*v,?_,dvd_mul_right _ _⟩
  rw [he]
  calc
    _ = (2:Local)^(k+1+(n-(k+1)))*r*((m:Local)*z) := by dsimp [v];rw [pow_add,pow_succ];ring
    _ = _ := by rw [Nat.add_sub_of_le hk,hz,mul_one]

theorem integral_of_scaled (q : Local) (k : ℕ) (z : ℤ) (h : (q:ℚ)*2^k=z) :
    ∃ w : ℤ, (q:ℚ)=w := by
  obtain ⟨b,hb,w,hw⟩ := q.property
  have hc : Nat.Coprime (2^k) b := (Nat.coprime_two_left.mpr hb).pow_left k
  obtain ⟨s,t,hst⟩ := hc.isCoprime
  refine ⟨s*z+t*w,?_⟩
  have eq := congrArg (fun v : ℤ => (v:ℚ)) hst
  push_cast at eq ⊢
  rw [←h,←hw]
  linear_combination -(q:ℚ)*eq

theorem odd_integer (z : ℤ) (q : Local) (h : (z:ℚ)=1+2*(q:ℚ)) : Odd z := by
  obtain ⟨b,hb,w,hw⟩ := q.property
  have e : ((z-1)*b : ℤ)=2*w := by
    apply (Int.cast_injective (α:=ℚ))
    push_cast;linear_combination (b:ℚ)*h+2*hw
  have hev : Even ((z-1)*b : ℤ) := ⟨w,by omega⟩
  have ho : Odd (b:ℤ) := by exact_mod_cast hb
  rcases Int.even_mul.mp hev with h|h
  · obtain ⟨k,hk⟩ := h;exact ⟨k,by omega⟩
  · obtain ⟨s,hs⟩ := ho;obtain ⟨r,hr⟩ := h;omega

end Conjectures.OddDenominators
