module

public import Conjectures.KurkovPartitionMatrix

/-! # The matrix square and the alternating inverse shift -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

def act (bit : Bool) (j : ℕ) (v : ℕ → ℚ) :=
  ∑ r∈range (j+1),signed bit j r*(matrix j r:ℚ)*v r

theorem act_pos (j : ℕ) (v : ℕ → ℚ) : act true j v=applyRow j v := by simp [act,signed,applyRow]

theorem act_sum {α : Type*} (b : Bool) (j : ℕ) (S : Finset α) (v : α → ℕ → ℚ) :
    act b j (fun r => ∑ x∈S,v x r)=∑ x∈S,act b j (v x) := by
  simp only [act,mul_sum,sum_comm (s:=range (j+1)) (t:=S)]

theorem act_congr (b : Bool) (j : ℕ) {f g : ℕ → ℚ} (h : ∀ r≤j,f r=g r) :
    act b j f=act b j g := by
  apply sum_congr rfl;intro r hr;rw [h r (by have := mem_range.mp hr;omega)]

theorem signs (b : Bool) (i k j : ℕ) : signed b i k * signed b k j=signed b (i+1) (j+1) := by
  cases b <;> simp only [signed,Bool.false_eq_true,↓reduceIte,one_mul]
  rw [←pow_add,show i+k+(k+j)=(i+j)+2*k by omega,pow_add,pow_mul,
    show i+1+(j+1)=(i+j)+2 by omega,pow_add]
  norm_num [pow_add]

theorem act_square (b : Bool) (j : ℕ) (v : ℕ → ℚ) : act b (j+1) v=
    signed b (j+1) 0*v 0 + act b j (fun i => act b i (fun r => v (r+1))) := by
  unfold act
  rw [sum_range_succ']
  simp only [matrix_zero,Nat.cast_one,mul_one]
  rw [add_comm]
  congr 1
  have cut (k : ℕ) (hk : k∈range (j+1)) :
      (∑ r∈range (k+1),signed b k r*(matrix k r:ℚ)*v (r+1))=
      ∑ r∈range (j+1),signed b k r*(matrix k r:ℚ)*v (r+1) := by
    apply sum_subset_zero_on_sdiff (range_mono (by have := mem_range.mp hk;omega : k+1≤j+1)) _ (fun _ _ => rfl)
    intro r hr
    have h := (mem_sdiff.mp hr).2
    simp only [mem_range] at h
    simp [matrix_above k r (by omega)]
  rw [sum_congr rfl (fun k hk => congrArg (fun z : ℚ => signed b j k*(matrix j k:ℚ)*z) (cut k hk))]
  simp_rw [matrix_step,Nat.cast_sum]
  simp only [mul_sum,sum_mul,Nat.cast_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro a _
  apply sum_congr rfl
  intro r _
  have sh := signs b j a r
  rw [←sh]
  ring

end Conjectures.KurkovPartitions
