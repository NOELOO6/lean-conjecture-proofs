module

public import Conjectures.ReversionSupport
public import Conjectures.PowerSeriesFixedPoint

/-! # The self-composition equation A = (X + A(A))^b

For b≥2 taking the b-th power gains one order of coefficient
agreement, giving a unique fixed point with zero constant term.
-/

@[expose] public section
namespace Conjectures.SelfComposition
open PowerSeries Reversion
open scoped PowerSeries
noncomputable section
variable {R S : Type*} [CommRing R] [CommRing S]

def strip (f : PS R) := f-C (constantCoeff f)
theorem strip_zero (f : PS R) : Vanish (strip f) := by simp [strip,Vanish]
theorem strip_eq {f : PS R} (h : Vanish f) : strip f=f := by simp [strip,h]

theorem strip_close {n : ℕ} {f g : PS R} (h : Close n f g) : Close n (strip f) (strip g) := by
  apply (close_iff ..).mpr
  intro j hj
  have a:=(close_iff ..).mp h j hj
  have b:=(close_iff ..).mp h 0 (by omega)
  rw [coeff_zero_eq_constantCoeff_apply,coeff_zero_eq_constantCoeff_apply] at b
  simp [strip,a,b]

def inner (f : PS R) := X+subst f f
def step (b : ℕ) (f : PS R) := (inner (strip f))^b
def Defines (b : ℕ) (f : PS R) := Vanish f ∧ f=(inner f)^b

theorem inner_zero {f : PS R} (hf : Vanish f) : Vanish (inner f) := by
  simp [inner,Vanish,comp_constant hf,hf]

theorem contraction {b : ℕ} (hb : 2≤b) : SeriesFixedPoint.Contracting (step (R:=R) b) := by
  intro n f g h
  have eq:=strip_close h
  have a:=close_comp (strip_zero f) (strip_zero g) eq eq
  have c:=close_add (close_refl n (X:PS R)) a
  obtain ⟨j,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : b≠0)
  exact close_pow_succ c (inner_zero (strip_zero f)) (inner_zero (strip_zero g)) j (by omega)

def canonical (R : Type*) [CommRing R] (b : ℕ) : PS R := SeriesFixedPoint.limit (step b)

theorem canonical_defines {b : ℕ} (hb : 2≤b) : Defines b (canonical R b) := by
  have e:=SeriesFixedPoint.fixed (contraction (R:=R) hb)
  change canonical R b=step b (canonical R b) at e
  have h : Vanish (canonical R b) := e ▸ vanish_pow (inner_zero (strip_zero _)) (by omega : 0<b)
  exact ⟨h,by simpa [step,strip_eq h] using e⟩

theorem canonical_unique {b : ℕ} (hb : 2≤b) {f : PS R} (hf : Defines b f) : f=canonical R b := by
  apply SeriesFixedPoint.unique (contraction hb)
  simpa [step,strip_eq hf.1] using hf.2

theorem map_defines (φ : R →+* S) {b : ℕ} {f : PS R} (hf : Defines b f) : Defines b (map φ f) := by
  refine ⟨by rw [Vanish,← coeff_zero_eq_constantCoeff_apply,coeff_map,coeff_zero_eq_constantCoeff_apply,hf.1,map_zero],?_⟩
  have eq:=congrArg (map φ) hf.2
  have comp : map φ (subst f f)=subst (map φ f) (map φ f) := map_subst (h:=φ) (HasSubst.of_constantCoeff_zero' hf.1) f
  simpa only [inner,map_pow,map_add,map_X,comp] using eq

theorem dilation_support {m : ℕ} {c d : ZMod m} {a f : PS R} (ha : Vanish a)
    (sa : Supported m c a) (sf : Supported m d f) : Supported m (c*d) (subst a f) := by
  intro n hn
  rw [coeff_comp _ _ ha]
  apply Finset.sum_eq_zero
  intro j _
  by_cases e : (j:ZMod m)=d
  · rw [(supported_pow sa j) n (by simpa [e] using hn),mul_zero]
  · rw [sf j e,zero_mul]

theorem support_canonical {b : ℕ} (hb : 2≤b) :
    Supported (b*b-1) (b:ZMod (b*b-1)) (canonical R b) := by
  let m:=b*b-1
  have mod : (b:ZMod m)*b=1 := by
    have z:=ZMod.natCast_self m
    have h : b*b=m+1 := by dsimp [m]; have := Nat.mul_self_le_mul_self hb; omega
    simpa only [← Nat.cast_mul,h,Nat.cast_add,z,Nat.cast_one,zero_add]
  have hstep (f : PS R) (hf : Supported m (b:ZMod m) f) (vz : Vanish f) :
      Supported m (b:ZMod m) (step b f) := by
    have s:=dilation_support vz hf hf
    rw [mod] at s
    simpa [step,strip_eq vz,inner] using supported_pow (supported_add (supported_X m) s) b
  have h (n : ℕ) : Supported m (b:ZMod m) (SeriesFixedPoint.approximant (step b) n : PS R) ∧
      Vanish (SeriesFixedPoint.approximant (step b) n : PS R) := by
    induction n with
    | zero => exact ⟨supported_zero m (b:ZMod m),by simp [SeriesFixedPoint.approximant,Vanish]⟩
    | succ n ih => exact ⟨hstep _ ih.1 ih.2,vanish_pow (inner_zero (strip_zero _)) (by omega : 0<b)⟩
  intro n hn
  simpa only [canonical,SeriesFixedPoint.limit,coeff_mk] using (h (n+1)).1 n hn

end
end Conjectures.SelfComposition
