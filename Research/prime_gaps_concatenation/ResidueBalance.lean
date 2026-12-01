import Beyond13

namespace Firoozbakht

/-- Two of the eleven residues work, since the prime window covers both offset parities. -/
def offsetResidue (n : ℕ) : Prop := n%11=7 ∨ n%11=6

theorem coefficient_thirteen (start : coefficient 8=8)
    (counts : ∀ e : ℕ, 8≤e → e≤13 → below e=tabulated e) : coefficient 13=6 := by
  have step (e : ℕ) (lo : 8≤e) (hi : e≤12) :
      coefficient (e+1)=gapRun 2 (e+1) (coefficient e) (tabulated (e+1)-tabulated e) := by
    have length : below (e+1)-below e=tabulated (e+1)-tabulated e :=
      congrArg₂ Nat.sub (counts _ (by omega) (by omega)) (counts e lo (by omega))
    exact (boundary_transition _ _ (below_pos (by omega : 1≤e))).trans (congrArg _ length)
  have chain (f : ℕ→R) (init : f 8=8)
      (next : ∀ e, 8≤e → e≤12 → f (e+1)=gapRun 2 (e+1) (f e) (tabulated (e+1)-tabulated e)) :
      f 13=6 := by
    rw [next 12 (by decide) (by decide),next 11 (by decide) (by decide),
      next 10 (by decide) (by decide),next 9 (by decide) (by decide),
      next 8 (by decide) (by decide),init]
    decide +kernel
  exact chain coefficient start step

private theorem collapse (a b c d : R) (zero : a=0) :
    -(6+(b-a))-1+(d-c)=d+10*(b+c)-7 := by
  have minus : (10:R) = -1 := by decide
  rw [zero,minus]
  ring

private theorem balance_arithmetic (g : ℕ→R) (f d : ℕ→ℕ)
    (known : g 13=6) (c13 : f 13=tabulated 13) (odd : d 15%2=1)
    (step14 : g 14=g 13+d 14) (step15 : g 15=reflect (d 15) (g 14)) (step16 : g 16=g 15+d 16)
    (diff14 : d 14=f 14-f 13) (diff16 : d 16=f 16-f 15)
    (left : f 13≤f 14) (right : f 15≤f 16) :
    g 16=((f 16 + 10*(f 14+f 15) : ℕ):R)-7 := by
  have parity : ¬ Even (d 15) := by rw [Nat.even_iff];omega
  have zero : ((f 13):R)=0 := (ZMod.natCast_eq_natCast_iff' _ 0 11).mpr
    (c13 ▸ (by decide +kernel : tabulated 13%11=0))
  rw [step16,step15,step14,known,diff14,diff16]
  simp only [reflect,parity,if_false,Nat.cast_sub left,Nat.cast_sub right,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
  exact collapse _ _ _ _ zero

private theorem previous_size (j k : ℕ) (succ : k=j+1) : decadeSize k=below k-below j := by
  subst k
  simp only [decadeSize,Nat.add_sub_cancel]

private theorem monotone_count (a b : ℕ) (h : 10^a≤10^b) : below a≤below b :=
  Nat.count_monotone Nat.Prime h

theorem coefficient_balance (known : coefficient 13=6)
    (c13 : below 13=tabulated 13) (odd : decadeSize 15%2=1) :
    coefficient 16=((below 16 + 10*(below 14+below 15) : ℕ):R)-7 :=
  balance_arithmetic coefficient below decadeSize known c13 odd
    (even_decade (e:=13) (by decide) (by decide)) (odd_decade (e:=14) (by decide) (by decide))
    (even_decade (e:=15) (by decide) (by decide)) (previous_size 13 14 (by decide)) (previous_size 15 16 (by decide))
    (monotone_count 13 14 (by decide)) (monotone_count 15 16 (by decide))

private theorem two_offsets (n : ℕ) (g : R) (eq : g=(n:R)-7) (h : offsetResidue n) :
    g=0 ∨ g= -1 := by
  rw [eq]
  rcases h with seven | six
  · left
    have v : (n:R)=7 := (ZMod.natCast_eq_natCast_iff' _ 7 11).mpr seven
    rw [v];decide
  · right
    have v : (n:R)=6 := (ZMod.natCast_eq_natCast_iff' _ 6 11).mpr six
    rw [v];decide

theorem gap_of_balance (known : coefficient 13=6)
    (c13 : below 13=tabulated 13) (odd : decadeSize 15%2=1)
    (balance : offsetResidue (below 16 + 10*(below 14+below 15))) :
    coefficient 16=0 ∨ coefficient 16= -1 :=
  two_offsets (below 16 + 10*(below 14+below 15)) (coefficient 16)
    (coefficient_balance known c13 odd) balance

end Firoozbakht
#print axioms Firoozbakht.coefficient_thirteen
#print axioms Firoozbakht.gap_of_balance
