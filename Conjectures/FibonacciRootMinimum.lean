module

public import Conjectures.FibonacciFarey

/-! # The least radicand with a Fibonacci prefix of denominators -/

@[expose] public section
namespace Conjectures.FibonacciCF

def selected (p q : ℕ) : ℕ × ℕ := if q%2=1 then (p,q) else (q,p+q)
def radicand (u v : ℕ) := ((v+1)/2)^2+u+1
def candidate (k : ℕ) := let z:=selected (Nat.fib k) (Nat.fib (k+1)); radicand z.1 z.2
def eligible (n m : ℕ) := ¬IsSquare m ∧ hasDenominators n (fracRoot m)
noncomputable def sequence (n : ℕ) := if n=0 then 0 else sInf {m : ℕ | eligible n m}

theorem selected_parity (k : ℕ) :
    (selected (Nat.fib k) (Nat.fib (k+1))).2%2=1 := by
  have cop:=Nat.fib_coprime_fib_succ k
  unfold selected
  split
  · assumption
  · rename_i h
    change (Nat.fib k+Nat.fib (k+1))%2=1
    by_contra bad
    have d : 2∣Nat.gcd (Nat.fib k) (Nat.fib (k+1)) := Nat.dvd_gcd (by omega) (by omega)
    rw [show Nat.gcd (Nat.fib k) (Nat.fib (k+1))=1 from cop] at d
    omega

theorem selected_le (p q : ℕ) (le : p ≤ q) : (selected p q).1 ≤ (selected p q).2 := by
  unfold selected
  split <;> dsimp <;> omega

theorem radicand_data (u v : ℕ) (par : v%2=1) (le : u ≤ v) :
    ¬IsSquare (radicand u v) ∧ width (radicand u v)=v ∧ height (radicand u v)=u := by
  let a:=(v+1)/2
  have eq : 2*a=v+1 := by dsimp [a];omega
  have root : (radicand u v).sqrt=a := Nat.eq_sqrt'.mpr (by
    change a^2 ≤ a^2+u+1 ∧ a^2+u+1 < (a+1)^2
    constructor <;> nlinarith) |>.symm
  refine ⟨?_,?_,?_⟩
  · rintro ⟨z,hz⟩
    have e : (radicand u v).sqrt=z := by rw [hz,Nat.sqrt_eq]
    rw [root] at e;subst z
    change a^2+u+1=a*a at hz
    nlinarith
  · unfold width;rw [root]
    omega
  · unfold height;rw [root]
    change ((a^2+u+1:ℕ):ℤ)-(a:ℤ)^2-1=_
    push_cast;ring

theorem selected_coords (p q : ℕ) :
    coordinates p q (selected p q).2 (selected p q).1 := by
  unfold selected
  split
  · exact ⟨1,0,by simp,by simp⟩
  · exact ⟨0,1,by simp,by simp⟩

theorem selected_min (p q m : ℕ) (le : p ≤ q) (ha : 0 < m.sqrt)
    (coords : coordinates p q (width m) (height m)) :
    ((selected p q).2:ℤ) ≤ width m ∧ ((selected p q).1:ℤ) ≤ height m := by
  obtain ⟨x,y,wb,hc⟩:=coords
  have wbpos : 0 < width m := by unfold width;omega
  have hsum : (1:ℤ) ≤ (x:ℤ)+y := by
    by_contra! h
    have x0 : x=0 := by omega
    have y0 : y=0 := by omega
    simp [x0,y0] at wb
    omega
  have pp : (0:ℤ) ≤ p := by positivity
  have qq : (0:ℤ) ≤ q := by positivity
  have y0 : (0:ℤ) ≤ y := by positivity
  have lr : (p:ℤ) ≤ q := by exact_mod_cast le
  unfold selected
  split
  · dsimp
    constructor
    · have b:=mul_le_mul_of_nonneg_right hsum qq
      nlinarith [mul_nonneg y0 pp]
    · have b:=mul_le_mul_of_nonneg_right hsum pp
      nlinarith [mul_nonneg y0 (sub_nonneg.mpr lr)]
  · rename_i even
    have y1 : 0 < y := by
      by_contra! zero
      have z : y=0 := by omega
      simp [z,width] at wb
      obtain ⟨t,ht⟩ : 2∣q := by omega
      rw [ht] at wb
      push_cast at wb
      have two : (x:ℤ)*(2*(t:ℤ))=2*((x:ℤ)*t) := by ring
      omega
    have yi : (1:ℤ) ≤ y := by exact_mod_cast y1
    dsimp
    push_cast
    constructor
    · have b:=mul_le_mul_of_nonneg_right yi (add_nonneg pp qq)
      nlinarith [mul_nonneg (show (0:ℤ) ≤ x by positivity) qq]
    · have b:=mul_le_mul_of_nonneg_right yi qq
      nlinarith [mul_nonneg (show (0:ℤ) ≤ x by positivity) pp]

theorem minimum (k : ℕ) : sequence (k+1)=candidate k := by
  let p:=Nat.fib k
  let q:=Nat.fib (k+1)
  let z:=selected p q
  have r:=radicand_data z.1 z.2 (selected_parity k) (selected_le _ _ Nat.fib_le_fib_succ)
  change (if k+1=0 then _ else _)=radicand z.1 z.2
  rw [if_neg (by omega)]
  have good : eligible (k+1) (radicand z.1 z.2) := by
    refine ⟨r.1,(root_coords _ _ r.1).mpr ?_⟩
    rw [r.2.1,r.2.2]
    exact selected_coords _ _
  let S : Set ℕ := {m | eligible (k+1) m}
  have least (m : ℕ) (hm : eligible (k+1) m) : radicand z.1 z.2 ≤ m := by
    obtain ⟨ns,matchD⟩:=hm
    have ⟨b,c⟩:=selected_min p q m Nat.fib_le_fib_succ (fraction_data ns).1 ((root_coords _ _ ns).mp matchD)
    have rb : width (radicand z.1 z.2) ≤ width m := r.2.1 ▸ b
    have rc : height (radicand z.1 z.2) ≤ height m := r.2.2 ▸ c
    unfold width at rb
    have root : ((radicand z.1 z.2).sqrt:ℤ) ≤ m.sqrt := by omega
    unfold height at rc
    have sq:=mul_self_le_mul_self (by positivity : (0:ℤ) ≤ (radicand z.1 z.2).sqrt) root
    exact_mod_cast (show (radicand z.1 z.2:ℤ) ≤ m by nlinarith only [rc,sq])
  exact le_antisymm (Nat.sInf_le (s:=S) good) (least _ (Nat.sInf_mem (s:=S) ⟨_,good⟩))

end Conjectures.FibonacciCF
