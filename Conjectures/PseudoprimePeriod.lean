module

public import Mathlib.Data.Nat.ModEq

/-! # Periodic modular certificates for a Fermat witness

Once two powers a full period apart agree, every later power reduces
to the corresponding exponent in the first block. Applying this
twice reduces both the candidate number and the exponent in the
Fermat congruence to finite data.
-/

@[expose] public section
namespace Conjectures.PseudoprimeGap

theorem repeat_blocks {b s L m : ℕ} (h : b^(s+L) ≡ b^s [MOD m]) (r u : ℕ) :
    b^(s+r+L*u) ≡ b^(s+r) [MOD m] := by
  induction u with
  | zero => simp only [Nat.mul_zero,Nat.add_zero];rfl
  | succ u ih =>
    apply Nat.ModEq.trans _ ih
    calc b^(s+r+L*(u+1)) = b^(s+L)*b^(r+L*u) := by
           rw [←pow_add,Nat.mul_succ];congr 1 <;> omega
         _ ≡ b^s*b^(r+L*u) [MOD m] := h.mul_right _
         _ = b^(s+r+L*u) := by rw [←pow_add,Nat.add_assoc]

theorem reduce_power {b s L m : ℕ} (h : b^(s+L) ≡ b^s [MOD m]) (k : ℕ) :
    b^(s+k) ≡ b^(s+k%L) [MOD m] := by
  have t:=repeat_blocks h (k%L) (k/L)
  rwa [Nat.add_assoc,Nat.mod_add_div] at t

theorem reduce_exponent {b t q : ℕ} (h : b^t ≡ 1 [MOD q]) (v : ℕ) :
    b^v ≡ b^(v%t) [MOD q] := by
  have h₀ : b^(0+t) ≡ b^0 [MOD q] := by simpa using h
  simpa only [Nat.zero_add] using reduce_power h₀ v

theorem fermat_obstruction {D M k s L q t : ℕ} (i : ℕ) (hD : 0 < D)
    (hqM : q∣M) (htM : t∣M)
    (hq : 2^(s+L) ≡ 2^s [MOD q]) (ht : 2^(s+L) ≡ 2^s [MOD t])
    (ord : 2^t ≡ 1 [MOD q])
    (factor : 2^(s+k%L)+D ≡ 0 [MOD q])
    (bad : ¬ 2^((2^(s+k%L)+(D-1))%t) ≡ 1 [MOD q]) :
    ¬2^(2^(s+k)+(D+M*i)-1) ≡ 1 [MOD 2^(s+k)+(D+M*i)] := by
  intro f
  have qm : M*i ≡ 0 [MOD q] := Nat.modEq_zero_iff_dvd.mpr (hqM.trans (dvd_mul_right ..))
  have tm : M*i ≡ 0 [MOD t] := Nat.modEq_zero_iff_dvd.mpr (htM.trans (dvd_mul_right ..))
  have qn : 2^(s+k)+(D+M*i) ≡ 0 [MOD q] := by
    apply Nat.ModEq.trans _ factor
    simpa only [Nat.add_zero] using (reduce_power hq k).add ((Nat.ModEq.refl D).add qm)
  have ff := f.of_dvd (Nat.modEq_zero_iff_dvd.mp qn)
  have ex : (2^(s+k)+(D+M*i)-1) ≡ (2^(s+k%L)+(D-1)) [MOD t] := by
    have e:=(reduce_power ht k).add ((Nat.ModEq.refl (D-1)).add tm)
    rw [Nat.add_zero] at e
    have delta : D+M*i=(D-1+M*i)+1 := by
      calc D+M*i=(D-1+1)+M*i := by rw [Nat.sub_add_cancel hD]
           _ = _ := Nat.add_right_comm ..
    rw [delta,←Nat.add_assoc,Nat.add_sub_cancel]
    exact e
  have r := reduce_exponent ord (2^(s+k)+(D+M*i)-1)
  rw [show (2^(s+k)+(D+M*i)-1)%t=(2^(s+k%L)+(D-1))%t from ex] at r
  exact bad (r.symm.trans ff)

end Conjectures.PseudoprimeGap
