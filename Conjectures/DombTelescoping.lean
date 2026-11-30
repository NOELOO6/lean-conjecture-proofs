import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic

/-! A creative telescoping proof of Zhi-Hong Sun's finite Domb identity,
with explicit certificates for both summands of its third-order recurrence. -/
namespace DombTelescoping
open Finset

def fac (n : ℕ) : ℚ := n.factorial
theorem fac_ne (n : ℕ) : fac n≠0 := by unfold fac; positivity
theorem fac_step (n : ℕ) : fac (n+1)=((n:ℚ)+1)*fac n := by simp [fac,Nat.factorial_succ]

def leftTerm (i j : ℕ) : ℚ :=
  fac (i+j)^2*fac (2*i)*fac (2*j)/(fac i^4*fac j^4)

def rightTerm (i j : ℕ) : ℚ :=
  4^j*fac (2*i)*fac (3*i+j)/(fac i^5*fac j)

def L (n k : ℕ) : ℚ := if k≤n then leftTerm k (n-k) else 0
def R (n k : ℕ) : ℚ := if 2*k≤n then rightTerm k (n-2*k) else 0

theorem left_j (i j : ℕ) :
    ((j:ℚ)+1)^3*leftTerm i (j+1) =
      2*(2*(j:ℚ)+1)*((i:ℚ)+j+1)^2*leftTerm i j := by
  simp only [leftTerm, show 2*(j+1)=(2*j+1)+1 by omega,
    show i+(j+1)=(i+j)+1 by omega,fac_step,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem left_diag (i j : ℕ) :
    ((i:ℚ)+1)^3*(2*(j:ℚ)+1)*leftTerm (i+1) j =
      ((j:ℚ)+1)^3*(2*(i:ℚ)+1)*leftTerm i (j+1) := by
  simp only [leftTerm,show 2*(i+1)=(2*i+1)+1 by omega,
    show 2*(j+1)=(2*j+1)+1 by omega,show i+1+j=(i+j)+1 by omega,
    show i+(j+1)=(i+j)+1 by omega,fac_step,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (i:ℚ)+1≠0 by positivity,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem right_j (i j : ℕ) :
    ((j:ℚ)+1)*rightTerm i (j+1) = 4*(3*(i:ℚ)+j+1)*rightTerm i j := by
  simp only [rightTerm,show 3*i+(j+1)=(3*i+j)+1 by omega,
    fac_step,pow_succ (4:ℚ),Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem right_diag (i j : ℕ) :
    8*((i:ℚ)+1)^4*rightTerm (i+1) j =
    (2*(i:ℚ)+1)*(3*(i:ℚ)+j+3)*((j:ℚ)+2)*((j:ℚ)+1)*rightTerm i (j+2) := by
  simp only [rightTerm,show 2*(i+1)=(2*i+1)+1 by omega,
    show 3*(i+1)+j=((3*i+j+1)+1)+1 by omega,
    show 3*i+(j+2)=(3*i+j+1)+1 by omega,show j+2=(j+1)+1 by omega,
    fac_step,pow_succ (4:ℚ),Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (i:ℚ)+1≠0 by positivity,show (j:ℚ)+1≠0 by positivity,
    show (j:ℚ)+1+1≠0 by positivity] <;> ring

theorem L_back (n k : ℕ) :
    2*((n:ℚ)+1)^2*(2*((n:ℚ)+1-k)-1)*L n k=((n:ℚ)+1-k)^3*L (n+1) k := by
  by_cases h : k≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [L,if_pos (show k≤k+j by omega),if_pos (show k≤k+j+1 by omega),
      show k+j-k=j by omega,show k+j+1-k=j+1 by omega,Nat.cast_add]
    linear_combination (norm := ring) -(left_j k j)
  · by_cases e : k=n+1
    · subst k; simp [L]
    · simp [L,h,show ¬k≤n+1 by omega]

theorem L_side (n k : ℕ) :
    ((k:ℚ)+1)^3*(2*((n:ℚ)-k)-1)*L n (k+1) =
      ((n:ℚ)-k)^3*(2*(k:ℚ)+1)*L n k := by
  by_cases h : k+1≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [L,if_pos (show k+1≤k+1+j by omega),if_pos (show k≤k+1+j by omega),
      show k+1+j-(k+1)=j by omega,show k+1+j-k=j+1 by omega,Nat.cast_add,Nat.cast_one]
    linear_combination (norm := ring) left_diag k j
  · by_cases e : k=n
    · subst k; simp [L]
    · simp [L,h,show ¬k≤n by omega]

theorem R_back (n k : ℕ) :
    4*((n:ℚ)+1+k)*R n k=((n:ℚ)+1-2*k)*R (n+1) k := by
  by_cases h : 2*k≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [R,if_pos (show 2*k≤2*k+j by omega),if_pos (show 2*k≤2*k+j+1 by omega),
      show 2*k+j-2*k=j by omega,show 2*k+j+1-2*k=j+1 by omega,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
    linear_combination (norm := ring) -(right_j k j)
  · by_cases e : 2*k=n+1
    · have rat : 2*(k:ℚ)=(n:ℚ)+1 := by exact_mod_cast e
      simp [R,h,e,rat]
    · simp [R,h,show ¬2*k≤n+1 by omega]

theorem R_side (n k : ℕ) :
    8*((k:ℚ)+1)^4*R n (k+1) =
      (2*(k:ℚ)+1)*((n:ℚ)+k+1)*((n:ℚ)-2*k)*((n:ℚ)-2*k-1)*R n k := by
  by_cases h : 2*k+2≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [R,if_pos (show 2*(k+1)≤2*k+2+j by omega),if_pos (show 2*k≤2*k+2+j by omega),
      show 2*k+2+j-2*(k+1)=j by omega,show 2*k+2+j-2*k=j+2 by omega,
      Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
    linear_combination (norm := ring) right_diag k j
  · rw [R,if_neg (by omega)]
    by_cases high : n<2*k
    · simp [R,show ¬2*k≤n by omega]
    · rcases (show n=2*k ∨ n=2*k+1 by omega) with rfl | rfl <;> push_cast <;> ring

#print axioms L_side
#print axioms R_side
end DombTelescoping
