import ClusterHint
namespace FiroozCount

/-- In a special leaf the partner is at least the sieving prime.
Any terminal prime-rank query then lies below the square root of the original input. -/
theorem limited_leaf {p q x : ℕ} (le : p≤q) :
    min (x/(p*q)) (p*p)≤Nat.sqrt x := by
  let k:=min (x/(p*q)) (p*p)
  have first : k≤x/(p*q):=min_le_left _ _
  have second : k≤p*q:=(min_le_right _ _).trans (Nat.mul_le_mul_left p le)
  apply Nat.le_sqrt.mpr
  calc k*k ≤ (x/(p*q))*(p*q) := Nat.mul_le_mul first second
       _ ≤ x := Nat.div_mul_le_self x _

theorem terminal_below_root {x p q : ℕ} (le : p≤q) (terminal : x/(p*q)<p*p) :
    x/(p*q)≤Nat.sqrt x := by simpa [min_eq_left terminal.le] using limited_leaf (x:=x) le

theorem nonterminal_threshold {x p q : ℕ} (le : p≤q) (hard : p*p≤x/(p*q)) :
    p*p≤Nat.sqrt x := by simpa [min_eq_right hard] using limited_leaf (x:=x) le

end FiroozCount
#print axioms FiroozCount.terminal_below_root
