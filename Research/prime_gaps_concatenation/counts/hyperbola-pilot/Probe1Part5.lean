import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h41_12_2 : clippedSum Probe1Rank atPrime 2439 12 2 12 2=13 := by decide +kernel
theorem hProbe1x41 : crossed 99999 46 41=(-5:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=2439) (s:=46) (a:=12) (n:=2) (k:=2) (top:=14) (first:=5)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h41_12_2
theorem hProbe1l41 : layerSum 99999 46 38 4=(-5:ℤ) := single_layer (by decide +kernel) hProbe1x41
end FiroozCount.Lmo5
