import Pairs
namespace FiroozCount
open Finset

theorem phi_zero (w : ℕ) : phi 0 w = 0 := by simp [phi,rough]

theorem phi_succ (x w : ℕ) : phi (x+1) w =
    phi x w + if (x+1).Coprime w then 1 else 0 := by
  by_cases h : (x+1).Coprime w
  · have eq : rough (x+1) w = insert (x+1) (rough x w) := by
      ext k
      simp only [mem_rough,mem_insert]
      constructor
      · rintro ⟨hl,hu,hc⟩
        by_cases e : k=x+1
        · exact Or.inl e
        · exact Or.inr ⟨hl,by omega,hc⟩
      · rintro (rfl | ⟨hl,hu,hc⟩)
        · exact ⟨by omega,le_rfl,h⟩
        · exact ⟨hl,by omega,hc⟩
    have absent : x+1 ∉ rough x w := fun bad => (by have := (mem_rough.mp bad).2.1; omega)
    rw [phi,eq,card_insert_of_notMem absent,if_pos h,phi]
  · have eq : rough (x+1) w = rough x w := by
      ext k; rw [mem_rough,mem_rough]
      constructor
      · rintro ⟨hl,hu,hc⟩
        have hn : k≠x+1 := fun e => h (e ▸ hc)
        exact ⟨hl,by omega,hc⟩
      · rintro ⟨hl,hu,hc⟩; exact ⟨hl,by omega,hc⟩
    rw [phi,eq,if_neg h,Nat.add_zero,phi]

theorem phi_period (w x : ℕ) : phi (w+x) w = phi w w + phi x w := by
  induction x with
  | zero => simp [phi_zero]
  | succ x ih =>
    rw [← Nat.add_assoc,phi_succ,ih,phi_succ x w]
    have eq : (w+x+1).Coprime w ↔ (x+1).Coprime w := by
      change Nat.gcd (w+x+1) w=1 ↔ Nat.gcd (x+1) w=1
      rw [Nat.add_assoc,Nat.add_comm w (x+1),Nat.gcd_add_self_left]
    rw [if_congr eq rfl rfl,Nat.add_assoc]

theorem phi_periods (w k t : ℕ) : phi (k*w+t) w = k*phi w w + phi t w := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul,show k*w+w+t=w+(k*w+t) by omega,phi_period,ih,Nat.succ_mul]
    omega

theorem phi_quot (w x : ℕ) : phi x w = (x/w)*phi w w + phi (x%w) w := by
  conv_lhs => rw [← Nat.div_add_mod x w, Nat.mul_comm w (x/w)]
  exact phi_periods _ _ _

/-- Count survivors of the four smallest primes with one division and one
210-entry prefix table. The packed prefix at residue r occupies byte r. -/
def wheelTable : ℕ := 0x302f2f2f2f2f2f2f2f2f2f2e2e2d2d2d2d2c2c2b2b2b2b2a2a2a2a2a2a2929282828282828272727272626252525252424242424242323232323232222212121212121202020201f1f1e1e1e1e1e1e1d1d1d1d1c1c1c1c1c1c1b1b1b1b1b1b1b1b1a1a1a1a1919181818181717161616161515151515151515141414141414131313131212121212121111101010100f0f0f0f0f0f0e0e0d0d0d0d0d0d0c0c0c0c0c0c0b0b0b0b0a0a0909090908080808080807070606060606060505050504040303030302020101010101010101010100

def phi210 (x : ℕ) := (x/210)*48 + (wheelTable >>> (8*(x%210)))%256

theorem wheel_table_valid : ∀ r : Fin 210,
    (wheelTable >>> (8*r.val))%256 = phi r.val 210 := by decide +kernel

theorem phi210_spec (x : ℕ) : phi210 x = phi x 210 := by
  rw [phi_quot 210 x,show phi 210 210 = 48 by decide +kernel,phi210]
  exact congrArg ((x/210*48)+·) (wheel_table_valid ⟨x%210,Nat.mod_lt _ (by decide)⟩)

end FiroozCount
#print axioms FiroozCount.phi210_spec
