module

public import Conjectures.FourSquareBalance

/-! # Removing powers of four and checking the finite seed minima -/

@[expose] public section
namespace Conjectures.FourSquareBalance

theorem min_pow_four (n : ℕ) (hn : n%2=0) (k : ℕ) :
    minimum (n*4^k)=2^k*minimum n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show n*4^(k+1)=4*(n*4^k) by ring,four_scale _ (by simp [Nat.mul_mod,hn]),ih,pow_succ]
    ring

theorem raw_pow_four (n : ℕ) (hn : n%2=0) (k : ℕ) :
    raw (n*4^k)=(2:ℝ)^k*raw n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show n*4^(k+1)=4*(n*4^k) by ring,raw_scale _ (by simp [Nat.mul_mod,hn]),ih,pow_succ]
    ring

theorem sqrt_pow_four (n k : ℕ) :
    Real.sqrt (n*4^k:ℕ)=(2:ℝ)^k*Real.sqrt n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show n*4^(k+1)=4*(n*4^k) by ring,Nat.cast_mul,Nat.cast_ofNat,
      Real.sqrt_mul (by norm_num : (0:ℝ)≤4),ih,pow_succ]
    norm_num;ring

theorem strip {n : ℕ} (hn : 0<n) : ∃ b k : ℕ,0<b ∧ b%8≠0 ∧
    (k=0 ∨ b%2=0) ∧ n=b*4^k := by
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases h : n%8=0
  · have eq : n=4*(n/4) := by omega
    obtain ⟨b,k,pos,good,hk,e⟩:=ih (n/4) (by omega) (by omega)
    have even : b%2=0 := by rcases hk with rfl|g;simp at e;omega;exact g
    exact ⟨b,k+1,pos,good,Or.inr even,by calc n=4*(n/4):=eq
                                              _=b*4^(k+1):=by rw [e];ring⟩
  · exact ⟨n,0,hn,h,Or.inl rfl,by simp⟩

def testRep (n m : ℕ) : Bool := (List.range (m+1)).any fun a =>
  (List.range (m+1)).any fun b => (List.range (m+1)).any fun c =>
    (List.range (m+1)).any fun d => decide (a^2+b^2+c^2+d^2=n)

theorem testRep_iff (n m : ℕ) : testRep n m=true ↔ rep n m := by
  simp only [testRep,List.any_eq_true,List.mem_range,decide_eq_true_eq,Nat.lt_succ_iff]
  constructor
  · rintro ⟨a,ha,b,hb,c,hc,d,hd,e⟩;exact ⟨a,b,c,d,e,ha,hb,hc,hd⟩
  · rintro ⟨a,b,c,d,e,ha,hb,hc,hd⟩;exact ⟨a,ha,b,hb,c,hc,d,hd,e⟩

theorem min_checked (n m : ℕ) (hm : 0<m) (atMost : testRep n m=true)
    (below : testRep n (m-1)=false) : minimum n=m := by
  have h:=min_le ((testRep_iff ..).mp atMost)
  have f : ¬minimum n≤m-1 := by
    intro t
    have := (testRep_iff ..).mpr (rep_iff.mpr t)
    simp_all
  omega

theorem min1 : minimum 1=1 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min6 : minimum 6=2 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min11 : minimum 11=3 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min14 : minimum 14=3 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min30 : minimum 30=4 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min44 : minimum 44=5 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min46 : minimum 46=5 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min53 : minimum 53=6 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)
theorem min62 : minimum 62=6 := min_checked _ _ (by decide) (by decide +kernel) (by decide +kernel)

theorem min24 : minimum 24=4 := by rw [show 24=4*6 by decide,four_scale _ (by decide),min6]
theorem min56 : minimum 56=6 := by rw [show 56=4*14 by decide,four_scale _ (by decide),min14]
theorem min96 : minimum 96=8 := by rw [show 96=4*24 by decide,four_scale _ (by decide),min24]
theorem min176 : minimum 176=10 := by rw [show 176=4*44 by decide,four_scale _ (by decide),min44]
theorem min224 : minimum 224=12 := by rw [show 224=4*56 by decide,four_scale _ (by decide),min56]
theorem min384 : minimum 384=16 := by rw [show 384=4*96 by decide,four_scale _ (by decide),min96]

end Conjectures.FourSquareBalance
