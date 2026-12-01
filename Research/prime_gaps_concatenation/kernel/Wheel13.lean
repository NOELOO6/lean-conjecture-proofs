import Wheels
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.W13
def ps : List ℕ := [13, 11, 7, 5, 3, 2]
theorem primeList : ps=fastList 13 := by decide +kernel
def table : RankTree := eval% roughTree 256 7 ps
theorem table_ok : table=roughTree 256 7 ps := by decide +kernel
def value (x : ℕ) := wheelPhi 30030 5760 256 7 table x
theorem value_spec (x : ℕ) : value x=phi x (13:ℕ).factorial :=
  wheelPhi_spec (k:=13) primeList table_ok (by decide) (by decide) (by decide)
    (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel) x
end FiroozCount.W13
#print axioms FiroozCount.W13.value_spec
