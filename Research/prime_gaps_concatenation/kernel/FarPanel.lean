import PrimePanels
namespace FiroozCount.Wheel30

theorem maskJoin {l r a b : ℕ} (left : l=a) (right : r=b) : l ||| r = a ||| b :=
  congrArg₂ (· ||| ·) left right

/-- Beyond the sieving primes the surviving wheel bits already exclude one and every small prime. -/
theorem far_panel_prime {width base y i bits marked : ℕ} (m : PrimePanel width 7 (y+1))
    (seven : 7≤y) (far : y<30*(base/8)) (fit : i<width) (cap : value (base+i)<(y+1)^2)
    (bad : m.bad base=marked) (result : (2^width-1) ^^^ (marked%2^width)=bits) :
    bits.testBit i=true ↔ (value (base+i)).Prime := by
  have more : base/8≤(base+i)/8 := Nat.div_le_div_right (by omega)
  have past : y<value (base+i) := by unfold value;omega
  have hsmall : m.restore.testBit (base+i)=false := by
    cases t : m.restore.testBit (base+i) with
    | false => rfl
    | true => have g:=(m.restore_ok _).mp t;omega
  have one : (1:ℕ).testBit (base+i)=false := by
    have pos : base+i≠0 := by omega
    rw [show 1=(2:ℕ)^0 by rfl,Nat.testBit_two_pow];simp [Ne.symm pos]
  rw [←panel_prime m seven fit cap,←result]
  simp only [PrimePanel.bits,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,
    fit,decide_true,Bool.true_and,hsmall,one,bad,Bool.or_false]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.far_panel_prime
