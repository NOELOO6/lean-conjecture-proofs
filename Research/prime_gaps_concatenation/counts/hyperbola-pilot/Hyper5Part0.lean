import Lmo5Index
import Lmo5Density
import HyperbolaRow
import LayerTotals
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hh29_9_7 : heightSum smallRank atPrime 3448 9 9 7=104 := by decide +kernel
theorem hx29 : crossed 99999 184 29=(-170:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=3448) (s:=58) (a:=9) (n:=33) (k:=7) (top:=42) (first:=21)
    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hh29_9_7
theorem hl29 : layerSum 99999 184 24 6=(-170:ℤ) := single_layer (by decide +kernel) hx29
theorem hh31_10_6 : heightSum smallRank atPrime 3225 10 10 6=68 := by decide +kernel
theorem hx31 : crossed 99999 184 31=(-114:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=3225) (s:=56) (a:=10) (n:=32) (k:=6) (top:=42) (first:=17)
    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hh31_10_6
theorem hl31 : layerSum 99999 184 30 2=(-114:ℤ) := single_layer (by decide +kernel) hx31
theorem hh37_11_4 : heightSum smallRank atPrime 2702 11 11 4=29 := by decide +kernel
theorem hx37 : crossed 99999 184 37=(-62:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2702) (s:=51) (a:=11) (n:=31) (k:=4) (top:=42) (first:=10)
    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hh37_11_4
theorem hl37 : layerSum 99999 184 32 6=(-62:ℤ) := single_layer (by decide +kernel) hx37
theorem hh41_12_3 : heightSum smallRank atPrime 2439 12 12 3=12 := by decide +kernel
theorem hx41 : crossed 99999 184 41=(-39:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2439) (s:=49) (a:=12) (n:=30) (k:=3) (top:=42) (first:=5)
    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hh41_12_3
theorem hl41 : layerSum 99999 184 38 4=(-39:ℤ) := single_layer (by decide +kernel) hx41
theorem hh43_13_2 : heightSum smallRank atPrime 2325 13 13 2=5 := by decide +kernel
theorem hx43 : crossed 99999 184 43=(-31:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2325) (s:=48) (a:=13) (n:=29) (k:=2) (top:=42) (first:=3)
    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hh43_13_2
theorem hl43 : layerSum 99999 184 42 2=(-31:ℤ) := single_layer (by decide +kernel) hx43
theorem hyperEmpty : layerSum 99999 184 44 3=0 := none_layers (by decide +kernel)
theorem hband30_8 : layerSum 99999 184 30 8=(-176:ℤ) := layer_join 99999 184 30 2 6 (-114:ℤ) (-62:ℤ) hl31 hl37
theorem hband24_14 : layerSum 99999 184 24 14=(-346:ℤ) := layer_join 99999 184 24 6 8 (-170:ℤ) (-176:ℤ) hl29 hband30_8
theorem hband42_5 : layerSum 99999 184 42 5=(-31:ℤ) := layer_join 99999 184 42 2 3 (-31:ℤ) (0:ℤ) hl43 hyperEmpty
theorem hband38_9 : layerSum 99999 184 38 9=(-70:ℤ) := layer_join 99999 184 38 4 5 (-39:ℤ) (-31:ℤ) hl41 hband42_5
theorem hband24_23 : layerSum 99999 184 24 23=(-416:ℤ) := layer_join 99999 184 24 14 9 (-346:ℤ) (-70:ℤ) hband24_14 hband38_9
end FiroozCount.Lmo5
