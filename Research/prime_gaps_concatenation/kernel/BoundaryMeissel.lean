import FastLevels
import DecadeTable
namespace FiroozCount

theorem boundaryMeissel {e w d tableY limit y v : ℕ} (width : w≤524288)
    (tseven : 7≤tableY) (tfit : limit+1≤2^d*w) (tsafe : limit<(tableY+1)^2)
    (seven : 7≤y) (within : y≤10^e-1) (cut : 10^e-1<(y+1)^3) (sev : 7≤(10^e-1).sqrt)
    (root : (10^e-1).sqrt≤limit) (upper : (10^e-1)/(y+1)≤limit)
    (checked : fastCount w d tableY limit (10^e-1) y = v) : Firoozbakht.below e = v := by
  rw [fastCount_eq,tableMeissel_spec width tseven tfit tsafe seven within cut sev root upper,
    Nat.primeCounting_sub_one] at checked
  exact checked

end FiroozCount
