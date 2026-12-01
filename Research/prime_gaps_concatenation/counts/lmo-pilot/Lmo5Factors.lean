import Lmo5FactorData0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def fpage (j : ℕ) := fa0 j
def fcode (n : ℕ) := readField (fpage (n/128)) (32*(n%128)) 32
def factors : FactorLookup := ⟨fun n=>fcode n/4,fun n=>if fcode n%4=0 then 0 else if fcode n%4=1 then 1 else -1⟩
def ftest (n : ℕ) := factors.check fastPrime n
theorem fc0 : batchCheck ftest 0 47=true := by decide +kernel
theorem fr0 : (i : ℕ) → (0 ≤ i) → (i < 47) → ftest i=true := batchCheck_ok _ _ _ fc0
theorem factor_ok (n : ℕ) (fit : n≤46) : factors.least n=n.minFac ∧ factors.sign n=factorSign n :=
  factors.sound fastPrime (fun p _ h=>(fastPrime_spec p).mp h) (fun i hi=>fr0 i (Nat.zero_le _) (by omega)) n fit
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.factor_ok
