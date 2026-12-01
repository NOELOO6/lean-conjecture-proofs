import Dag5Check0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D5
theorem b0_424 : (i : ℕ) → (0 ≤ i) → (i < 424) → test i=true := check_join b0 b256
theorem phi_result : phi 99999 (184:ℕ).factorial=10163 :=
  phi_dag_root (index:=423) (cap:=424) (p:=181) leaves admissible ranks
    (fun i h=>b0_424 i (Nat.zero_le _) h) (by decide) (by decide +kernel)
    (by decide) (by decide) (by decide +kernel)
end FiroozCount.D5
#print axioms FiroozCount.D5.phi_result
