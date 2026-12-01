import Weights
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

namespace NoeDyadic.Packing
private abbrev B : ℤ := 1125899906842624

def pack (f : ℕ → ℤ) (a : ℕ) : ℕ → ℤ
  | 0 => 0
  | k+1 => pack f a k + B^k*f (a+k)

theorem pack_congr {f g : ℕ → ℤ} {a k : ℕ} (h : ∀ j < k, f (a+j) = g (a+j)) :
    pack f a k = pack g a k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pack,pack,ih (fun j hj => h j (by omega)),h k (by omega)]

theorem pack_append (f : ℕ → ℤ) (a k j : ℕ) :
    pack f a (k+j) = pack f a k + B^k*pack f (a+k) j := by
  induction j with
  | zero => simp [pack]
  | succ j ih =>
    rw [Nat.add_succ,pack,ih,pack,pow_add,Nat.add_assoc]; ring

theorem pack_linear (f g : ℕ → ℤ) (c : ℤ) (a k : ℕ) :
    pack (fun i => c*f i + g i) a k = c*pack f a k + pack g a k := by
  induction k with
  | zero => simp [pack]
  | succ k ih => rw [pack,pack,pack,ih]; ring

def geom (n : ℕ) : ℤ := (B^n - 1)/(B-1)

theorem geom_mul (n : ℕ) : geom n * (B-1) = B^n-1 := by
  have dvd : B-1 ∣ B^n-1 := by
    induction n with
    | zero => simp
    | succ k ih =>
      have he : B^(k+1)-1 = (B^k-1)*B + (B-1) := by rw [pow_succ]; ring
      rw [he]; exact Int.dvd_add (dvd_mul_of_dvd_left ih _) (dvd_refl _)
  exact Int.ediv_mul_cancel dvd

theorem pack_constant (a k : ℕ) (v : ℤ) : pack (fun _ => v) a k = geom k*v := by
  induction k with
  | zero => simp [pack,geom]
  | succ k ih =>
    have step : geom (k+1) = geom k + B^k := by
      have h := geom_mul k; have l := geom_mul (k+1)
      rw [pow_succ] at l
      linarith
    rw [pack,ih,step]; ring

def floors (s a k : ℕ) : ℕ → ℤ
  | 0 => 0
  | fuel+1 =>
    if k=0 then 0 else
    let take := min k (s-a%s)
    geom take*(a/s:ℕ) + B^take * floors s (a+take) (k-take) fuel

theorem floors_eq (s : ℕ) (hs : 0<s) (a k fuel : ℕ) (hk : k≤fuel) :
    floors s a k fuel = pack (fun j => (j/s:ℕ)) a k := by
  induction fuel generalizing a k with
  | zero =>
    have he : k=0 := by omega
    subst k; rfl
  | succ fuel ih =>
    by_cases zero : k=0
    · subst k; simp [floors,pack]
    let t := min k (s-a%s)
    have hmod := Nat.mod_lt a hs
    have pos : 0<t := by dsimp [t]; omega
    have le : t ≤ k := min_le_left .. 
    have bd : t ≤ s-a%s := min_le_right ..
    have const : pack (fun j => (j/s:ℕ)) a t = pack (fun _ => (a/s:ℕ)) a t := by
      apply pack_congr
      intro j hj
      congr 1
      have h := Nat.mod_add_div a s
      have he : a+j = (a%s+j)+s*(a/s) := by omega
      rw [he,Nat.add_mul_div_left _ _ hs,Nat.div_eq_of_lt (by omega),zero_add]
    rw [floors,if_neg zero]
    change geom t * (a/s:ℕ) + B^t*floors s (a+t) (k-t) fuel = _
    rw [ih _ _ (by omega)]
    conv_rhs => rw [show k=t+(k-t) by omega,pack_append,const,pack_constant]

end NoeDyadic.Packing
