import PackedRange
import UpperData
namespace NoeDyadic.Upper
open Packing
private theorem scalesValid : ∀ w ∈ ws, 0<w.scale := fun w hw =>
  (of_decide_eq_true (List.all_eq_true.mp weight_spec w hw)).1
set_option maxRecDepth 8192 in
private theorem digitBound : |(-100000000:ℤ)| + gateSize gs + weightSize ws * 16200 < 1125899906842624/2 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_0 : fits (packedSlack ws gs (-100000000) 0 126) 126 := by decide +kernel
private theorem range_0_126 {r : ℕ} (h1 : 0≤r) (h2 : r<126) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_0 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_126 : fits (packedSlack ws gs (-100000000) 126 127) 127 := by decide +kernel
private theorem range_126_253 {r : ℕ} (h1 : 126≤r) (h2 : r<253) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_126 h1 h2
private theorem range_0_253 {r : ℕ} (h1 : 0≤r) (h2 : r<253) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<126
  · exact range_0_126 h1 mid
  · exact range_126_253 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_253 : fits (packedSlack ws gs (-100000000) 253 126) 126 := by decide +kernel
private theorem range_253_379 {r : ℕ} (h1 : 253≤r) (h2 : r<379) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_253 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_379 : fits (packedSlack ws gs (-100000000) 379 127) 127 := by decide +kernel
private theorem range_379_506 {r : ℕ} (h1 : 379≤r) (h2 : r<506) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_379 h1 h2
private theorem range_253_506 {r : ℕ} (h1 : 253≤r) (h2 : r<506) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<379
  · exact range_253_379 h1 mid
  · exact range_379_506 (by omega) h2
private theorem range_0_506 {r : ℕ} (h1 : 0≤r) (h2 : r<506) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<253
  · exact range_0_253 h1 mid
  · exact range_253_506 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_506 : fits (packedSlack ws gs (-100000000) 506 126) 126 := by decide +kernel
private theorem range_506_632 {r : ℕ} (h1 : 506≤r) (h2 : r<632) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_506 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_632 : fits (packedSlack ws gs (-100000000) 632 127) 127 := by decide +kernel
private theorem range_632_759 {r : ℕ} (h1 : 632≤r) (h2 : r<759) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_632 h1 h2
private theorem range_506_759 {r : ℕ} (h1 : 506≤r) (h2 : r<759) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<632
  · exact range_506_632 h1 mid
  · exact range_632_759 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_759 : fits (packedSlack ws gs (-100000000) 759 126) 126 := by decide +kernel
private theorem range_759_885 {r : ℕ} (h1 : 759≤r) (h2 : r<885) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_759 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_885 : fits (packedSlack ws gs (-100000000) 885 127) 127 := by decide +kernel
private theorem range_885_1012 {r : ℕ} (h1 : 885≤r) (h2 : r<1012) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_885 h1 h2
private theorem range_759_1012 {r : ℕ} (h1 : 759≤r) (h2 : r<1012) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<885
  · exact range_759_885 h1 mid
  · exact range_885_1012 (by omega) h2
private theorem range_506_1012 {r : ℕ} (h1 : 506≤r) (h2 : r<1012) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<759
  · exact range_506_759 h1 mid
  · exact range_759_1012 (by omega) h2
private theorem range_0_1012 {r : ℕ} (h1 : 0≤r) (h2 : r<1012) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<506
  · exact range_0_506 h1 mid
  · exact range_506_1012 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1012 : fits (packedSlack ws gs (-100000000) 1012 126) 126 := by decide +kernel
private theorem range_1012_1138 {r : ℕ} (h1 : 1012≤r) (h2 : r<1138) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1012 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1138 : fits (packedSlack ws gs (-100000000) 1138 127) 127 := by decide +kernel
private theorem range_1138_1265 {r : ℕ} (h1 : 1138≤r) (h2 : r<1265) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1138 h1 h2
private theorem range_1012_1265 {r : ℕ} (h1 : 1012≤r) (h2 : r<1265) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1138
  · exact range_1012_1138 h1 mid
  · exact range_1138_1265 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1265 : fits (packedSlack ws gs (-100000000) 1265 126) 126 := by decide +kernel
private theorem range_1265_1391 {r : ℕ} (h1 : 1265≤r) (h2 : r<1391) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1265 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1391 : fits (packedSlack ws gs (-100000000) 1391 127) 127 := by decide +kernel
private theorem range_1391_1518 {r : ℕ} (h1 : 1391≤r) (h2 : r<1518) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1391 h1 h2
private theorem range_1265_1518 {r : ℕ} (h1 : 1265≤r) (h2 : r<1518) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1391
  · exact range_1265_1391 h1 mid
  · exact range_1391_1518 (by omega) h2
private theorem range_1012_1518 {r : ℕ} (h1 : 1012≤r) (h2 : r<1518) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1265
  · exact range_1012_1265 h1 mid
  · exact range_1265_1518 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1518 : fits (packedSlack ws gs (-100000000) 1518 126) 126 := by decide +kernel
private theorem range_1518_1644 {r : ℕ} (h1 : 1518≤r) (h2 : r<1644) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1518 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1644 : fits (packedSlack ws gs (-100000000) 1644 127) 127 := by decide +kernel
private theorem range_1644_1771 {r : ℕ} (h1 : 1644≤r) (h2 : r<1771) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1644 h1 h2
private theorem range_1518_1771 {r : ℕ} (h1 : 1518≤r) (h2 : r<1771) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1644
  · exact range_1518_1644 h1 mid
  · exact range_1644_1771 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1771 : fits (packedSlack ws gs (-100000000) 1771 127) 127 := by decide +kernel
private theorem range_1771_1898 {r : ℕ} (h1 : 1771≤r) (h2 : r<1898) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1771 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_1898 : fits (packedSlack ws gs (-100000000) 1898 127) 127 := by decide +kernel
private theorem range_1898_2025 {r : ℕ} (h1 : 1898≤r) (h2 : r<2025) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_1898 h1 h2
private theorem range_1771_2025 {r : ℕ} (h1 : 1771≤r) (h2 : r<2025) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1898
  · exact range_1771_1898 h1 mid
  · exact range_1898_2025 (by omega) h2
private theorem range_1518_2025 {r : ℕ} (h1 : 1518≤r) (h2 : r<2025) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1771
  · exact range_1518_1771 h1 mid
  · exact range_1771_2025 (by omega) h2
private theorem range_1012_2025 {r : ℕ} (h1 : 1012≤r) (h2 : r<2025) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1518
  · exact range_1012_1518 h1 mid
  · exact range_1518_2025 (by omega) h2
private theorem range_0_2025 {r : ℕ} (h1 : 0≤r) (h2 : r<2025) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<1012
  · exact range_0_1012 h1 mid
  · exact range_1012_2025 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2025 : fits (packedSlack ws gs (-100000000) 2025 126) 126 := by decide +kernel
private theorem range_2025_2151 {r : ℕ} (h1 : 2025≤r) (h2 : r<2151) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2025 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2151 : fits (packedSlack ws gs (-100000000) 2151 127) 127 := by decide +kernel
private theorem range_2151_2278 {r : ℕ} (h1 : 2151≤r) (h2 : r<2278) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2151 h1 h2
private theorem range_2025_2278 {r : ℕ} (h1 : 2025≤r) (h2 : r<2278) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2151
  · exact range_2025_2151 h1 mid
  · exact range_2151_2278 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2278 : fits (packedSlack ws gs (-100000000) 2278 126) 126 := by decide +kernel
private theorem range_2278_2404 {r : ℕ} (h1 : 2278≤r) (h2 : r<2404) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2278 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2404 : fits (packedSlack ws gs (-100000000) 2404 127) 127 := by decide +kernel
private theorem range_2404_2531 {r : ℕ} (h1 : 2404≤r) (h2 : r<2531) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2404 h1 h2
private theorem range_2278_2531 {r : ℕ} (h1 : 2278≤r) (h2 : r<2531) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2404
  · exact range_2278_2404 h1 mid
  · exact range_2404_2531 (by omega) h2
private theorem range_2025_2531 {r : ℕ} (h1 : 2025≤r) (h2 : r<2531) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2278
  · exact range_2025_2278 h1 mid
  · exact range_2278_2531 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2531 : fits (packedSlack ws gs (-100000000) 2531 126) 126 := by decide +kernel
private theorem range_2531_2657 {r : ℕ} (h1 : 2531≤r) (h2 : r<2657) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2531 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2657 : fits (packedSlack ws gs (-100000000) 2657 127) 127 := by decide +kernel
private theorem range_2657_2784 {r : ℕ} (h1 : 2657≤r) (h2 : r<2784) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2657 h1 h2
private theorem range_2531_2784 {r : ℕ} (h1 : 2531≤r) (h2 : r<2784) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2657
  · exact range_2531_2657 h1 mid
  · exact range_2657_2784 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2784 : fits (packedSlack ws gs (-100000000) 2784 126) 126 := by decide +kernel
private theorem range_2784_2910 {r : ℕ} (h1 : 2784≤r) (h2 : r<2910) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2784 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_2910 : fits (packedSlack ws gs (-100000000) 2910 127) 127 := by decide +kernel
private theorem range_2910_3037 {r : ℕ} (h1 : 2910≤r) (h2 : r<3037) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_2910 h1 h2
private theorem range_2784_3037 {r : ℕ} (h1 : 2784≤r) (h2 : r<3037) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2910
  · exact range_2784_2910 h1 mid
  · exact range_2910_3037 (by omega) h2
private theorem range_2531_3037 {r : ℕ} (h1 : 2531≤r) (h2 : r<3037) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2784
  · exact range_2531_2784 h1 mid
  · exact range_2784_3037 (by omega) h2
private theorem range_2025_3037 {r : ℕ} (h1 : 2025≤r) (h2 : r<3037) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2531
  · exact range_2025_2531 h1 mid
  · exact range_2531_3037 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3037 : fits (packedSlack ws gs (-100000000) 3037 126) 126 := by decide +kernel
private theorem range_3037_3163 {r : ℕ} (h1 : 3037≤r) (h2 : r<3163) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3037 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3163 : fits (packedSlack ws gs (-100000000) 3163 127) 127 := by decide +kernel
private theorem range_3163_3290 {r : ℕ} (h1 : 3163≤r) (h2 : r<3290) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3163 h1 h2
private theorem range_3037_3290 {r : ℕ} (h1 : 3037≤r) (h2 : r<3290) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3163
  · exact range_3037_3163 h1 mid
  · exact range_3163_3290 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3290 : fits (packedSlack ws gs (-100000000) 3290 126) 126 := by decide +kernel
private theorem range_3290_3416 {r : ℕ} (h1 : 3290≤r) (h2 : r<3416) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3290 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3416 : fits (packedSlack ws gs (-100000000) 3416 127) 127 := by decide +kernel
private theorem range_3416_3543 {r : ℕ} (h1 : 3416≤r) (h2 : r<3543) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3416 h1 h2
private theorem range_3290_3543 {r : ℕ} (h1 : 3290≤r) (h2 : r<3543) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3416
  · exact range_3290_3416 h1 mid
  · exact range_3416_3543 (by omega) h2
private theorem range_3037_3543 {r : ℕ} (h1 : 3037≤r) (h2 : r<3543) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3290
  · exact range_3037_3290 h1 mid
  · exact range_3290_3543 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3543 : fits (packedSlack ws gs (-100000000) 3543 126) 126 := by decide +kernel
private theorem range_3543_3669 {r : ℕ} (h1 : 3543≤r) (h2 : r<3669) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3543 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3669 : fits (packedSlack ws gs (-100000000) 3669 127) 127 := by decide +kernel
private theorem range_3669_3796 {r : ℕ} (h1 : 3669≤r) (h2 : r<3796) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3669 h1 h2
private theorem range_3543_3796 {r : ℕ} (h1 : 3543≤r) (h2 : r<3796) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3669
  · exact range_3543_3669 h1 mid
  · exact range_3669_3796 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3796 : fits (packedSlack ws gs (-100000000) 3796 127) 127 := by decide +kernel
private theorem range_3796_3923 {r : ℕ} (h1 : 3796≤r) (h2 : r<3923) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3796 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_3923 : fits (packedSlack ws gs (-100000000) 3923 127) 127 := by decide +kernel
private theorem range_3923_4050 {r : ℕ} (h1 : 3923≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_3923 h1 h2
private theorem range_3796_4050 {r : ℕ} (h1 : 3796≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3923
  · exact range_3796_3923 h1 mid
  · exact range_3923_4050 (by omega) h2
private theorem range_3543_4050 {r : ℕ} (h1 : 3543≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3796
  · exact range_3543_3796 h1 mid
  · exact range_3796_4050 (by omega) h2
private theorem range_3037_4050 {r : ℕ} (h1 : 3037≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3543
  · exact range_3037_3543 h1 mid
  · exact range_3543_4050 (by omega) h2
private theorem range_2025_4050 {r : ℕ} (h1 : 2025≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<3037
  · exact range_2025_3037 h1 mid
  · exact range_3037_4050 (by omega) h2
private theorem range_0_4050 {r : ℕ} (h1 : 0≤r) (h2 : r<4050) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<2025
  · exact range_0_2025 h1 mid
  · exact range_2025_4050 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4050 : fits (packedSlack ws gs (-100000000) 4050 126) 126 := by decide +kernel
private theorem range_4050_4176 {r : ℕ} (h1 : 4050≤r) (h2 : r<4176) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4050 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4176 : fits (packedSlack ws gs (-100000000) 4176 127) 127 := by decide +kernel
private theorem range_4176_4303 {r : ℕ} (h1 : 4176≤r) (h2 : r<4303) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4176 h1 h2
private theorem range_4050_4303 {r : ℕ} (h1 : 4050≤r) (h2 : r<4303) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4176
  · exact range_4050_4176 h1 mid
  · exact range_4176_4303 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4303 : fits (packedSlack ws gs (-100000000) 4303 126) 126 := by decide +kernel
private theorem range_4303_4429 {r : ℕ} (h1 : 4303≤r) (h2 : r<4429) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4303 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4429 : fits (packedSlack ws gs (-100000000) 4429 127) 127 := by decide +kernel
private theorem range_4429_4556 {r : ℕ} (h1 : 4429≤r) (h2 : r<4556) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4429 h1 h2
private theorem range_4303_4556 {r : ℕ} (h1 : 4303≤r) (h2 : r<4556) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4429
  · exact range_4303_4429 h1 mid
  · exact range_4429_4556 (by omega) h2
private theorem range_4050_4556 {r : ℕ} (h1 : 4050≤r) (h2 : r<4556) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4303
  · exact range_4050_4303 h1 mid
  · exact range_4303_4556 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4556 : fits (packedSlack ws gs (-100000000) 4556 126) 126 := by decide +kernel
private theorem range_4556_4682 {r : ℕ} (h1 : 4556≤r) (h2 : r<4682) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4556 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4682 : fits (packedSlack ws gs (-100000000) 4682 127) 127 := by decide +kernel
private theorem range_4682_4809 {r : ℕ} (h1 : 4682≤r) (h2 : r<4809) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4682 h1 h2
private theorem range_4556_4809 {r : ℕ} (h1 : 4556≤r) (h2 : r<4809) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4682
  · exact range_4556_4682 h1 mid
  · exact range_4682_4809 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4809 : fits (packedSlack ws gs (-100000000) 4809 126) 126 := by decide +kernel
private theorem range_4809_4935 {r : ℕ} (h1 : 4809≤r) (h2 : r<4935) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4809 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_4935 : fits (packedSlack ws gs (-100000000) 4935 127) 127 := by decide +kernel
private theorem range_4935_5062 {r : ℕ} (h1 : 4935≤r) (h2 : r<5062) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_4935 h1 h2
private theorem range_4809_5062 {r : ℕ} (h1 : 4809≤r) (h2 : r<5062) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4935
  · exact range_4809_4935 h1 mid
  · exact range_4935_5062 (by omega) h2
private theorem range_4556_5062 {r : ℕ} (h1 : 4556≤r) (h2 : r<5062) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4809
  · exact range_4556_4809 h1 mid
  · exact range_4809_5062 (by omega) h2
private theorem range_4050_5062 {r : ℕ} (h1 : 4050≤r) (h2 : r<5062) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4556
  · exact range_4050_4556 h1 mid
  · exact range_4556_5062 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5062 : fits (packedSlack ws gs (-100000000) 5062 126) 126 := by decide +kernel
private theorem range_5062_5188 {r : ℕ} (h1 : 5062≤r) (h2 : r<5188) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5062 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5188 : fits (packedSlack ws gs (-100000000) 5188 127) 127 := by decide +kernel
private theorem range_5188_5315 {r : ℕ} (h1 : 5188≤r) (h2 : r<5315) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5188 h1 h2
private theorem range_5062_5315 {r : ℕ} (h1 : 5062≤r) (h2 : r<5315) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5188
  · exact range_5062_5188 h1 mid
  · exact range_5188_5315 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5315 : fits (packedSlack ws gs (-100000000) 5315 126) 126 := by decide +kernel
private theorem range_5315_5441 {r : ℕ} (h1 : 5315≤r) (h2 : r<5441) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5315 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5441 : fits (packedSlack ws gs (-100000000) 5441 127) 127 := by decide +kernel
private theorem range_5441_5568 {r : ℕ} (h1 : 5441≤r) (h2 : r<5568) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5441 h1 h2
private theorem range_5315_5568 {r : ℕ} (h1 : 5315≤r) (h2 : r<5568) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5441
  · exact range_5315_5441 h1 mid
  · exact range_5441_5568 (by omega) h2
private theorem range_5062_5568 {r : ℕ} (h1 : 5062≤r) (h2 : r<5568) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5315
  · exact range_5062_5315 h1 mid
  · exact range_5315_5568 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5568 : fits (packedSlack ws gs (-100000000) 5568 126) 126 := by decide +kernel
private theorem range_5568_5694 {r : ℕ} (h1 : 5568≤r) (h2 : r<5694) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5568 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5694 : fits (packedSlack ws gs (-100000000) 5694 127) 127 := by decide +kernel
private theorem range_5694_5821 {r : ℕ} (h1 : 5694≤r) (h2 : r<5821) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5694 h1 h2
private theorem range_5568_5821 {r : ℕ} (h1 : 5568≤r) (h2 : r<5821) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5694
  · exact range_5568_5694 h1 mid
  · exact range_5694_5821 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5821 : fits (packedSlack ws gs (-100000000) 5821 127) 127 := by decide +kernel
private theorem range_5821_5948 {r : ℕ} (h1 : 5821≤r) (h2 : r<5948) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5821 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_5948 : fits (packedSlack ws gs (-100000000) 5948 127) 127 := by decide +kernel
private theorem range_5948_6075 {r : ℕ} (h1 : 5948≤r) (h2 : r<6075) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_5948 h1 h2
private theorem range_5821_6075 {r : ℕ} (h1 : 5821≤r) (h2 : r<6075) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5948
  · exact range_5821_5948 h1 mid
  · exact range_5948_6075 (by omega) h2
private theorem range_5568_6075 {r : ℕ} (h1 : 5568≤r) (h2 : r<6075) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5821
  · exact range_5568_5821 h1 mid
  · exact range_5821_6075 (by omega) h2
private theorem range_5062_6075 {r : ℕ} (h1 : 5062≤r) (h2 : r<6075) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5568
  · exact range_5062_5568 h1 mid
  · exact range_5568_6075 (by omega) h2
private theorem range_4050_6075 {r : ℕ} (h1 : 4050≤r) (h2 : r<6075) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<5062
  · exact range_4050_5062 h1 mid
  · exact range_5062_6075 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6075 : fits (packedSlack ws gs (-100000000) 6075 126) 126 := by decide +kernel
private theorem range_6075_6201 {r : ℕ} (h1 : 6075≤r) (h2 : r<6201) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6075 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6201 : fits (packedSlack ws gs (-100000000) 6201 127) 127 := by decide +kernel
private theorem range_6201_6328 {r : ℕ} (h1 : 6201≤r) (h2 : r<6328) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6201 h1 h2
private theorem range_6075_6328 {r : ℕ} (h1 : 6075≤r) (h2 : r<6328) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6201
  · exact range_6075_6201 h1 mid
  · exact range_6201_6328 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6328 : fits (packedSlack ws gs (-100000000) 6328 126) 126 := by decide +kernel
private theorem range_6328_6454 {r : ℕ} (h1 : 6328≤r) (h2 : r<6454) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6328 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6454 : fits (packedSlack ws gs (-100000000) 6454 127) 127 := by decide +kernel
private theorem range_6454_6581 {r : ℕ} (h1 : 6454≤r) (h2 : r<6581) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6454 h1 h2
private theorem range_6328_6581 {r : ℕ} (h1 : 6328≤r) (h2 : r<6581) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6454
  · exact range_6328_6454 h1 mid
  · exact range_6454_6581 (by omega) h2
private theorem range_6075_6581 {r : ℕ} (h1 : 6075≤r) (h2 : r<6581) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6328
  · exact range_6075_6328 h1 mid
  · exact range_6328_6581 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6581 : fits (packedSlack ws gs (-100000000) 6581 126) 126 := by decide +kernel
private theorem range_6581_6707 {r : ℕ} (h1 : 6581≤r) (h2 : r<6707) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6581 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6707 : fits (packedSlack ws gs (-100000000) 6707 127) 127 := by decide +kernel
private theorem range_6707_6834 {r : ℕ} (h1 : 6707≤r) (h2 : r<6834) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6707 h1 h2
private theorem range_6581_6834 {r : ℕ} (h1 : 6581≤r) (h2 : r<6834) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6707
  · exact range_6581_6707 h1 mid
  · exact range_6707_6834 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6834 : fits (packedSlack ws gs (-100000000) 6834 126) 126 := by decide +kernel
private theorem range_6834_6960 {r : ℕ} (h1 : 6834≤r) (h2 : r<6960) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6834 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_6960 : fits (packedSlack ws gs (-100000000) 6960 127) 127 := by decide +kernel
private theorem range_6960_7087 {r : ℕ} (h1 : 6960≤r) (h2 : r<7087) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_6960 h1 h2
private theorem range_6834_7087 {r : ℕ} (h1 : 6834≤r) (h2 : r<7087) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6960
  · exact range_6834_6960 h1 mid
  · exact range_6960_7087 (by omega) h2
private theorem range_6581_7087 {r : ℕ} (h1 : 6581≤r) (h2 : r<7087) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6834
  · exact range_6581_6834 h1 mid
  · exact range_6834_7087 (by omega) h2
private theorem range_6075_7087 {r : ℕ} (h1 : 6075≤r) (h2 : r<7087) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6581
  · exact range_6075_6581 h1 mid
  · exact range_6581_7087 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7087 : fits (packedSlack ws gs (-100000000) 7087 126) 126 := by decide +kernel
private theorem range_7087_7213 {r : ℕ} (h1 : 7087≤r) (h2 : r<7213) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7087 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7213 : fits (packedSlack ws gs (-100000000) 7213 127) 127 := by decide +kernel
private theorem range_7213_7340 {r : ℕ} (h1 : 7213≤r) (h2 : r<7340) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7213 h1 h2
private theorem range_7087_7340 {r : ℕ} (h1 : 7087≤r) (h2 : r<7340) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7213
  · exact range_7087_7213 h1 mid
  · exact range_7213_7340 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7340 : fits (packedSlack ws gs (-100000000) 7340 126) 126 := by decide +kernel
private theorem range_7340_7466 {r : ℕ} (h1 : 7340≤r) (h2 : r<7466) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7340 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7466 : fits (packedSlack ws gs (-100000000) 7466 127) 127 := by decide +kernel
private theorem range_7466_7593 {r : ℕ} (h1 : 7466≤r) (h2 : r<7593) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7466 h1 h2
private theorem range_7340_7593 {r : ℕ} (h1 : 7340≤r) (h2 : r<7593) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7466
  · exact range_7340_7466 h1 mid
  · exact range_7466_7593 (by omega) h2
private theorem range_7087_7593 {r : ℕ} (h1 : 7087≤r) (h2 : r<7593) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7340
  · exact range_7087_7340 h1 mid
  · exact range_7340_7593 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7593 : fits (packedSlack ws gs (-100000000) 7593 126) 126 := by decide +kernel
private theorem range_7593_7719 {r : ℕ} (h1 : 7593≤r) (h2 : r<7719) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7593 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7719 : fits (packedSlack ws gs (-100000000) 7719 127) 127 := by decide +kernel
private theorem range_7719_7846 {r : ℕ} (h1 : 7719≤r) (h2 : r<7846) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7719 h1 h2
private theorem range_7593_7846 {r : ℕ} (h1 : 7593≤r) (h2 : r<7846) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7719
  · exact range_7593_7719 h1 mid
  · exact range_7719_7846 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7846 : fits (packedSlack ws gs (-100000000) 7846 127) 127 := by decide +kernel
private theorem range_7846_7973 {r : ℕ} (h1 : 7846≤r) (h2 : r<7973) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7846 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_7973 : fits (packedSlack ws gs (-100000000) 7973 127) 127 := by decide +kernel
private theorem range_7973_8100 {r : ℕ} (h1 : 7973≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_7973 h1 h2
private theorem range_7846_8100 {r : ℕ} (h1 : 7846≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7973
  · exact range_7846_7973 h1 mid
  · exact range_7973_8100 (by omega) h2
private theorem range_7593_8100 {r : ℕ} (h1 : 7593≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7846
  · exact range_7593_7846 h1 mid
  · exact range_7846_8100 (by omega) h2
private theorem range_7087_8100 {r : ℕ} (h1 : 7087≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7593
  · exact range_7087_7593 h1 mid
  · exact range_7593_8100 (by omega) h2
private theorem range_6075_8100 {r : ℕ} (h1 : 6075≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<7087
  · exact range_6075_7087 h1 mid
  · exact range_7087_8100 (by omega) h2
private theorem range_4050_8100 {r : ℕ} (h1 : 4050≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<6075
  · exact range_4050_6075 h1 mid
  · exact range_6075_8100 (by omega) h2
private theorem range_0_8100 {r : ℕ} (h1 : 0≤r) (h2 : r<8100) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<4050
  · exact range_0_4050 h1 mid
  · exact range_4050_8100 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8100 : fits (packedSlack ws gs (-100000000) 8100 126) 126 := by decide +kernel
private theorem range_8100_8226 {r : ℕ} (h1 : 8100≤r) (h2 : r<8226) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8100 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8226 : fits (packedSlack ws gs (-100000000) 8226 127) 127 := by decide +kernel
private theorem range_8226_8353 {r : ℕ} (h1 : 8226≤r) (h2 : r<8353) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8226 h1 h2
private theorem range_8100_8353 {r : ℕ} (h1 : 8100≤r) (h2 : r<8353) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8226
  · exact range_8100_8226 h1 mid
  · exact range_8226_8353 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8353 : fits (packedSlack ws gs (-100000000) 8353 126) 126 := by decide +kernel
private theorem range_8353_8479 {r : ℕ} (h1 : 8353≤r) (h2 : r<8479) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8353 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8479 : fits (packedSlack ws gs (-100000000) 8479 127) 127 := by decide +kernel
private theorem range_8479_8606 {r : ℕ} (h1 : 8479≤r) (h2 : r<8606) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8479 h1 h2
private theorem range_8353_8606 {r : ℕ} (h1 : 8353≤r) (h2 : r<8606) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8479
  · exact range_8353_8479 h1 mid
  · exact range_8479_8606 (by omega) h2
private theorem range_8100_8606 {r : ℕ} (h1 : 8100≤r) (h2 : r<8606) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8353
  · exact range_8100_8353 h1 mid
  · exact range_8353_8606 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8606 : fits (packedSlack ws gs (-100000000) 8606 126) 126 := by decide +kernel
private theorem range_8606_8732 {r : ℕ} (h1 : 8606≤r) (h2 : r<8732) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8606 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8732 : fits (packedSlack ws gs (-100000000) 8732 127) 127 := by decide +kernel
private theorem range_8732_8859 {r : ℕ} (h1 : 8732≤r) (h2 : r<8859) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8732 h1 h2
private theorem range_8606_8859 {r : ℕ} (h1 : 8606≤r) (h2 : r<8859) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8732
  · exact range_8606_8732 h1 mid
  · exact range_8732_8859 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8859 : fits (packedSlack ws gs (-100000000) 8859 126) 126 := by decide +kernel
private theorem range_8859_8985 {r : ℕ} (h1 : 8859≤r) (h2 : r<8985) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8859 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_8985 : fits (packedSlack ws gs (-100000000) 8985 127) 127 := by decide +kernel
private theorem range_8985_9112 {r : ℕ} (h1 : 8985≤r) (h2 : r<9112) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_8985 h1 h2
private theorem range_8859_9112 {r : ℕ} (h1 : 8859≤r) (h2 : r<9112) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8985
  · exact range_8859_8985 h1 mid
  · exact range_8985_9112 (by omega) h2
private theorem range_8606_9112 {r : ℕ} (h1 : 8606≤r) (h2 : r<9112) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8859
  · exact range_8606_8859 h1 mid
  · exact range_8859_9112 (by omega) h2
private theorem range_8100_9112 {r : ℕ} (h1 : 8100≤r) (h2 : r<9112) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8606
  · exact range_8100_8606 h1 mid
  · exact range_8606_9112 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9112 : fits (packedSlack ws gs (-100000000) 9112 126) 126 := by decide +kernel
private theorem range_9112_9238 {r : ℕ} (h1 : 9112≤r) (h2 : r<9238) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9112 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9238 : fits (packedSlack ws gs (-100000000) 9238 127) 127 := by decide +kernel
private theorem range_9238_9365 {r : ℕ} (h1 : 9238≤r) (h2 : r<9365) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9238 h1 h2
private theorem range_9112_9365 {r : ℕ} (h1 : 9112≤r) (h2 : r<9365) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9238
  · exact range_9112_9238 h1 mid
  · exact range_9238_9365 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9365 : fits (packedSlack ws gs (-100000000) 9365 126) 126 := by decide +kernel
private theorem range_9365_9491 {r : ℕ} (h1 : 9365≤r) (h2 : r<9491) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9365 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9491 : fits (packedSlack ws gs (-100000000) 9491 127) 127 := by decide +kernel
private theorem range_9491_9618 {r : ℕ} (h1 : 9491≤r) (h2 : r<9618) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9491 h1 h2
private theorem range_9365_9618 {r : ℕ} (h1 : 9365≤r) (h2 : r<9618) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9491
  · exact range_9365_9491 h1 mid
  · exact range_9491_9618 (by omega) h2
private theorem range_9112_9618 {r : ℕ} (h1 : 9112≤r) (h2 : r<9618) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9365
  · exact range_9112_9365 h1 mid
  · exact range_9365_9618 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9618 : fits (packedSlack ws gs (-100000000) 9618 126) 126 := by decide +kernel
private theorem range_9618_9744 {r : ℕ} (h1 : 9618≤r) (h2 : r<9744) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9618 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9744 : fits (packedSlack ws gs (-100000000) 9744 127) 127 := by decide +kernel
private theorem range_9744_9871 {r : ℕ} (h1 : 9744≤r) (h2 : r<9871) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9744 h1 h2
private theorem range_9618_9871 {r : ℕ} (h1 : 9618≤r) (h2 : r<9871) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9744
  · exact range_9618_9744 h1 mid
  · exact range_9744_9871 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9871 : fits (packedSlack ws gs (-100000000) 9871 127) 127 := by decide +kernel
private theorem range_9871_9998 {r : ℕ} (h1 : 9871≤r) (h2 : r<9998) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9871 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_9998 : fits (packedSlack ws gs (-100000000) 9998 127) 127 := by decide +kernel
private theorem range_9998_10125 {r : ℕ} (h1 : 9998≤r) (h2 : r<10125) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_9998 h1 h2
private theorem range_9871_10125 {r : ℕ} (h1 : 9871≤r) (h2 : r<10125) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9998
  · exact range_9871_9998 h1 mid
  · exact range_9998_10125 (by omega) h2
private theorem range_9618_10125 {r : ℕ} (h1 : 9618≤r) (h2 : r<10125) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9871
  · exact range_9618_9871 h1 mid
  · exact range_9871_10125 (by omega) h2
private theorem range_9112_10125 {r : ℕ} (h1 : 9112≤r) (h2 : r<10125) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9618
  · exact range_9112_9618 h1 mid
  · exact range_9618_10125 (by omega) h2
private theorem range_8100_10125 {r : ℕ} (h1 : 8100≤r) (h2 : r<10125) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<9112
  · exact range_8100_9112 h1 mid
  · exact range_9112_10125 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10125 : fits (packedSlack ws gs (-100000000) 10125 126) 126 := by decide +kernel
private theorem range_10125_10251 {r : ℕ} (h1 : 10125≤r) (h2 : r<10251) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10125 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10251 : fits (packedSlack ws gs (-100000000) 10251 127) 127 := by decide +kernel
private theorem range_10251_10378 {r : ℕ} (h1 : 10251≤r) (h2 : r<10378) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10251 h1 h2
private theorem range_10125_10378 {r : ℕ} (h1 : 10125≤r) (h2 : r<10378) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10251
  · exact range_10125_10251 h1 mid
  · exact range_10251_10378 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10378 : fits (packedSlack ws gs (-100000000) 10378 126) 126 := by decide +kernel
private theorem range_10378_10504 {r : ℕ} (h1 : 10378≤r) (h2 : r<10504) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10378 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10504 : fits (packedSlack ws gs (-100000000) 10504 127) 127 := by decide +kernel
private theorem range_10504_10631 {r : ℕ} (h1 : 10504≤r) (h2 : r<10631) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10504 h1 h2
private theorem range_10378_10631 {r : ℕ} (h1 : 10378≤r) (h2 : r<10631) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10504
  · exact range_10378_10504 h1 mid
  · exact range_10504_10631 (by omega) h2
private theorem range_10125_10631 {r : ℕ} (h1 : 10125≤r) (h2 : r<10631) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10378
  · exact range_10125_10378 h1 mid
  · exact range_10378_10631 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10631 : fits (packedSlack ws gs (-100000000) 10631 126) 126 := by decide +kernel
private theorem range_10631_10757 {r : ℕ} (h1 : 10631≤r) (h2 : r<10757) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10631 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10757 : fits (packedSlack ws gs (-100000000) 10757 127) 127 := by decide +kernel
private theorem range_10757_10884 {r : ℕ} (h1 : 10757≤r) (h2 : r<10884) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10757 h1 h2
private theorem range_10631_10884 {r : ℕ} (h1 : 10631≤r) (h2 : r<10884) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10757
  · exact range_10631_10757 h1 mid
  · exact range_10757_10884 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_10884 : fits (packedSlack ws gs (-100000000) 10884 126) 126 := by decide +kernel
private theorem range_10884_11010 {r : ℕ} (h1 : 10884≤r) (h2 : r<11010) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_10884 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11010 : fits (packedSlack ws gs (-100000000) 11010 127) 127 := by decide +kernel
private theorem range_11010_11137 {r : ℕ} (h1 : 11010≤r) (h2 : r<11137) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11010 h1 h2
private theorem range_10884_11137 {r : ℕ} (h1 : 10884≤r) (h2 : r<11137) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11010
  · exact range_10884_11010 h1 mid
  · exact range_11010_11137 (by omega) h2
private theorem range_10631_11137 {r : ℕ} (h1 : 10631≤r) (h2 : r<11137) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10884
  · exact range_10631_10884 h1 mid
  · exact range_10884_11137 (by omega) h2
private theorem range_10125_11137 {r : ℕ} (h1 : 10125≤r) (h2 : r<11137) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10631
  · exact range_10125_10631 h1 mid
  · exact range_10631_11137 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11137 : fits (packedSlack ws gs (-100000000) 11137 126) 126 := by decide +kernel
private theorem range_11137_11263 {r : ℕ} (h1 : 11137≤r) (h2 : r<11263) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11137 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11263 : fits (packedSlack ws gs (-100000000) 11263 127) 127 := by decide +kernel
private theorem range_11263_11390 {r : ℕ} (h1 : 11263≤r) (h2 : r<11390) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11263 h1 h2
private theorem range_11137_11390 {r : ℕ} (h1 : 11137≤r) (h2 : r<11390) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11263
  · exact range_11137_11263 h1 mid
  · exact range_11263_11390 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11390 : fits (packedSlack ws gs (-100000000) 11390 126) 126 := by decide +kernel
private theorem range_11390_11516 {r : ℕ} (h1 : 11390≤r) (h2 : r<11516) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11390 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11516 : fits (packedSlack ws gs (-100000000) 11516 127) 127 := by decide +kernel
private theorem range_11516_11643 {r : ℕ} (h1 : 11516≤r) (h2 : r<11643) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11516 h1 h2
private theorem range_11390_11643 {r : ℕ} (h1 : 11390≤r) (h2 : r<11643) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11516
  · exact range_11390_11516 h1 mid
  · exact range_11516_11643 (by omega) h2
private theorem range_11137_11643 {r : ℕ} (h1 : 11137≤r) (h2 : r<11643) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11390
  · exact range_11137_11390 h1 mid
  · exact range_11390_11643 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11643 : fits (packedSlack ws gs (-100000000) 11643 126) 126 := by decide +kernel
private theorem range_11643_11769 {r : ℕ} (h1 : 11643≤r) (h2 : r<11769) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11643 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11769 : fits (packedSlack ws gs (-100000000) 11769 127) 127 := by decide +kernel
private theorem range_11769_11896 {r : ℕ} (h1 : 11769≤r) (h2 : r<11896) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11769 h1 h2
private theorem range_11643_11896 {r : ℕ} (h1 : 11643≤r) (h2 : r<11896) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11769
  · exact range_11643_11769 h1 mid
  · exact range_11769_11896 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_11896 : fits (packedSlack ws gs (-100000000) 11896 127) 127 := by decide +kernel
private theorem range_11896_12023 {r : ℕ} (h1 : 11896≤r) (h2 : r<12023) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_11896 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12023 : fits (packedSlack ws gs (-100000000) 12023 127) 127 := by decide +kernel
private theorem range_12023_12150 {r : ℕ} (h1 : 12023≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12023 h1 h2
private theorem range_11896_12150 {r : ℕ} (h1 : 11896≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12023
  · exact range_11896_12023 h1 mid
  · exact range_12023_12150 (by omega) h2
private theorem range_11643_12150 {r : ℕ} (h1 : 11643≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11896
  · exact range_11643_11896 h1 mid
  · exact range_11896_12150 (by omega) h2
private theorem range_11137_12150 {r : ℕ} (h1 : 11137≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11643
  · exact range_11137_11643 h1 mid
  · exact range_11643_12150 (by omega) h2
private theorem range_10125_12150 {r : ℕ} (h1 : 10125≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<11137
  · exact range_10125_11137 h1 mid
  · exact range_11137_12150 (by omega) h2
private theorem range_8100_12150 {r : ℕ} (h1 : 8100≤r) (h2 : r<12150) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<10125
  · exact range_8100_10125 h1 mid
  · exact range_10125_12150 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12150 : fits (packedSlack ws gs (-100000000) 12150 126) 126 := by decide +kernel
private theorem range_12150_12276 {r : ℕ} (h1 : 12150≤r) (h2 : r<12276) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12150 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12276 : fits (packedSlack ws gs (-100000000) 12276 127) 127 := by decide +kernel
private theorem range_12276_12403 {r : ℕ} (h1 : 12276≤r) (h2 : r<12403) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12276 h1 h2
private theorem range_12150_12403 {r : ℕ} (h1 : 12150≤r) (h2 : r<12403) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12276
  · exact range_12150_12276 h1 mid
  · exact range_12276_12403 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12403 : fits (packedSlack ws gs (-100000000) 12403 126) 126 := by decide +kernel
private theorem range_12403_12529 {r : ℕ} (h1 : 12403≤r) (h2 : r<12529) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12403 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12529 : fits (packedSlack ws gs (-100000000) 12529 127) 127 := by decide +kernel
private theorem range_12529_12656 {r : ℕ} (h1 : 12529≤r) (h2 : r<12656) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12529 h1 h2
private theorem range_12403_12656 {r : ℕ} (h1 : 12403≤r) (h2 : r<12656) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12529
  · exact range_12403_12529 h1 mid
  · exact range_12529_12656 (by omega) h2
private theorem range_12150_12656 {r : ℕ} (h1 : 12150≤r) (h2 : r<12656) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12403
  · exact range_12150_12403 h1 mid
  · exact range_12403_12656 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12656 : fits (packedSlack ws gs (-100000000) 12656 126) 126 := by decide +kernel
private theorem range_12656_12782 {r : ℕ} (h1 : 12656≤r) (h2 : r<12782) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12656 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12782 : fits (packedSlack ws gs (-100000000) 12782 127) 127 := by decide +kernel
private theorem range_12782_12909 {r : ℕ} (h1 : 12782≤r) (h2 : r<12909) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12782 h1 h2
private theorem range_12656_12909 {r : ℕ} (h1 : 12656≤r) (h2 : r<12909) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12782
  · exact range_12656_12782 h1 mid
  · exact range_12782_12909 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_12909 : fits (packedSlack ws gs (-100000000) 12909 126) 126 := by decide +kernel
private theorem range_12909_13035 {r : ℕ} (h1 : 12909≤r) (h2 : r<13035) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_12909 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13035 : fits (packedSlack ws gs (-100000000) 13035 127) 127 := by decide +kernel
private theorem range_13035_13162 {r : ℕ} (h1 : 13035≤r) (h2 : r<13162) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13035 h1 h2
private theorem range_12909_13162 {r : ℕ} (h1 : 12909≤r) (h2 : r<13162) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13035
  · exact range_12909_13035 h1 mid
  · exact range_13035_13162 (by omega) h2
private theorem range_12656_13162 {r : ℕ} (h1 : 12656≤r) (h2 : r<13162) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12909
  · exact range_12656_12909 h1 mid
  · exact range_12909_13162 (by omega) h2
private theorem range_12150_13162 {r : ℕ} (h1 : 12150≤r) (h2 : r<13162) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12656
  · exact range_12150_12656 h1 mid
  · exact range_12656_13162 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13162 : fits (packedSlack ws gs (-100000000) 13162 126) 126 := by decide +kernel
private theorem range_13162_13288 {r : ℕ} (h1 : 13162≤r) (h2 : r<13288) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13162 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13288 : fits (packedSlack ws gs (-100000000) 13288 127) 127 := by decide +kernel
private theorem range_13288_13415 {r : ℕ} (h1 : 13288≤r) (h2 : r<13415) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13288 h1 h2
private theorem range_13162_13415 {r : ℕ} (h1 : 13162≤r) (h2 : r<13415) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13288
  · exact range_13162_13288 h1 mid
  · exact range_13288_13415 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13415 : fits (packedSlack ws gs (-100000000) 13415 126) 126 := by decide +kernel
private theorem range_13415_13541 {r : ℕ} (h1 : 13415≤r) (h2 : r<13541) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13415 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13541 : fits (packedSlack ws gs (-100000000) 13541 127) 127 := by decide +kernel
private theorem range_13541_13668 {r : ℕ} (h1 : 13541≤r) (h2 : r<13668) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13541 h1 h2
private theorem range_13415_13668 {r : ℕ} (h1 : 13415≤r) (h2 : r<13668) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13541
  · exact range_13415_13541 h1 mid
  · exact range_13541_13668 (by omega) h2
private theorem range_13162_13668 {r : ℕ} (h1 : 13162≤r) (h2 : r<13668) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13415
  · exact range_13162_13415 h1 mid
  · exact range_13415_13668 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13668 : fits (packedSlack ws gs (-100000000) 13668 126) 126 := by decide +kernel
private theorem range_13668_13794 {r : ℕ} (h1 : 13668≤r) (h2 : r<13794) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13668 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13794 : fits (packedSlack ws gs (-100000000) 13794 127) 127 := by decide +kernel
private theorem range_13794_13921 {r : ℕ} (h1 : 13794≤r) (h2 : r<13921) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13794 h1 h2
private theorem range_13668_13921 {r : ℕ} (h1 : 13668≤r) (h2 : r<13921) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13794
  · exact range_13668_13794 h1 mid
  · exact range_13794_13921 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_13921 : fits (packedSlack ws gs (-100000000) 13921 127) 127 := by decide +kernel
private theorem range_13921_14048 {r : ℕ} (h1 : 13921≤r) (h2 : r<14048) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_13921 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14048 : fits (packedSlack ws gs (-100000000) 14048 127) 127 := by decide +kernel
private theorem range_14048_14175 {r : ℕ} (h1 : 14048≤r) (h2 : r<14175) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14048 h1 h2
private theorem range_13921_14175 {r : ℕ} (h1 : 13921≤r) (h2 : r<14175) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14048
  · exact range_13921_14048 h1 mid
  · exact range_14048_14175 (by omega) h2
private theorem range_13668_14175 {r : ℕ} (h1 : 13668≤r) (h2 : r<14175) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13921
  · exact range_13668_13921 h1 mid
  · exact range_13921_14175 (by omega) h2
private theorem range_13162_14175 {r : ℕ} (h1 : 13162≤r) (h2 : r<14175) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13668
  · exact range_13162_13668 h1 mid
  · exact range_13668_14175 (by omega) h2
private theorem range_12150_14175 {r : ℕ} (h1 : 12150≤r) (h2 : r<14175) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<13162
  · exact range_12150_13162 h1 mid
  · exact range_13162_14175 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14175 : fits (packedSlack ws gs (-100000000) 14175 126) 126 := by decide +kernel
private theorem range_14175_14301 {r : ℕ} (h1 : 14175≤r) (h2 : r<14301) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14175 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14301 : fits (packedSlack ws gs (-100000000) 14301 127) 127 := by decide +kernel
private theorem range_14301_14428 {r : ℕ} (h1 : 14301≤r) (h2 : r<14428) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14301 h1 h2
private theorem range_14175_14428 {r : ℕ} (h1 : 14175≤r) (h2 : r<14428) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14301
  · exact range_14175_14301 h1 mid
  · exact range_14301_14428 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14428 : fits (packedSlack ws gs (-100000000) 14428 126) 126 := by decide +kernel
private theorem range_14428_14554 {r : ℕ} (h1 : 14428≤r) (h2 : r<14554) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14428 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14554 : fits (packedSlack ws gs (-100000000) 14554 127) 127 := by decide +kernel
private theorem range_14554_14681 {r : ℕ} (h1 : 14554≤r) (h2 : r<14681) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14554 h1 h2
private theorem range_14428_14681 {r : ℕ} (h1 : 14428≤r) (h2 : r<14681) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14554
  · exact range_14428_14554 h1 mid
  · exact range_14554_14681 (by omega) h2
private theorem range_14175_14681 {r : ℕ} (h1 : 14175≤r) (h2 : r<14681) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14428
  · exact range_14175_14428 h1 mid
  · exact range_14428_14681 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14681 : fits (packedSlack ws gs (-100000000) 14681 126) 126 := by decide +kernel
private theorem range_14681_14807 {r : ℕ} (h1 : 14681≤r) (h2 : r<14807) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14681 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14807 : fits (packedSlack ws gs (-100000000) 14807 127) 127 := by decide +kernel
private theorem range_14807_14934 {r : ℕ} (h1 : 14807≤r) (h2 : r<14934) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14807 h1 h2
private theorem range_14681_14934 {r : ℕ} (h1 : 14681≤r) (h2 : r<14934) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14807
  · exact range_14681_14807 h1 mid
  · exact range_14807_14934 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_14934 : fits (packedSlack ws gs (-100000000) 14934 126) 126 := by decide +kernel
private theorem range_14934_15060 {r : ℕ} (h1 : 14934≤r) (h2 : r<15060) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_14934 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15060 : fits (packedSlack ws gs (-100000000) 15060 127) 127 := by decide +kernel
private theorem range_15060_15187 {r : ℕ} (h1 : 15060≤r) (h2 : r<15187) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15060 h1 h2
private theorem range_14934_15187 {r : ℕ} (h1 : 14934≤r) (h2 : r<15187) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15060
  · exact range_14934_15060 h1 mid
  · exact range_15060_15187 (by omega) h2
private theorem range_14681_15187 {r : ℕ} (h1 : 14681≤r) (h2 : r<15187) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14934
  · exact range_14681_14934 h1 mid
  · exact range_14934_15187 (by omega) h2
private theorem range_14175_15187 {r : ℕ} (h1 : 14175≤r) (h2 : r<15187) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14681
  · exact range_14175_14681 h1 mid
  · exact range_14681_15187 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15187 : fits (packedSlack ws gs (-100000000) 15187 126) 126 := by decide +kernel
private theorem range_15187_15313 {r : ℕ} (h1 : 15187≤r) (h2 : r<15313) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15187 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15313 : fits (packedSlack ws gs (-100000000) 15313 127) 127 := by decide +kernel
private theorem range_15313_15440 {r : ℕ} (h1 : 15313≤r) (h2 : r<15440) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15313 h1 h2
private theorem range_15187_15440 {r : ℕ} (h1 : 15187≤r) (h2 : r<15440) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15313
  · exact range_15187_15313 h1 mid
  · exact range_15313_15440 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15440 : fits (packedSlack ws gs (-100000000) 15440 126) 126 := by decide +kernel
private theorem range_15440_15566 {r : ℕ} (h1 : 15440≤r) (h2 : r<15566) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15440 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15566 : fits (packedSlack ws gs (-100000000) 15566 127) 127 := by decide +kernel
private theorem range_15566_15693 {r : ℕ} (h1 : 15566≤r) (h2 : r<15693) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15566 h1 h2
private theorem range_15440_15693 {r : ℕ} (h1 : 15440≤r) (h2 : r<15693) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15566
  · exact range_15440_15566 h1 mid
  · exact range_15566_15693 (by omega) h2
private theorem range_15187_15693 {r : ℕ} (h1 : 15187≤r) (h2 : r<15693) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15440
  · exact range_15187_15440 h1 mid
  · exact range_15440_15693 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15693 : fits (packedSlack ws gs (-100000000) 15693 126) 126 := by decide +kernel
private theorem range_15693_15819 {r : ℕ} (h1 : 15693≤r) (h2 : r<15819) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15693 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15819 : fits (packedSlack ws gs (-100000000) 15819 127) 127 := by decide +kernel
private theorem range_15819_15946 {r : ℕ} (h1 : 15819≤r) (h2 : r<15946) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15819 h1 h2
private theorem range_15693_15946 {r : ℕ} (h1 : 15693≤r) (h2 : r<15946) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15819
  · exact range_15693_15819 h1 mid
  · exact range_15819_15946 (by omega) h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_15946 : fits (packedSlack ws gs (-100000000) 15946 127) 127 := by decide +kernel
private theorem range_15946_16073 {r : ℕ} (h1 : 15946≤r) (h2 : r<16073) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_15946 h1 h2
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem block_16073 : fits (packedSlack ws gs (-100000000) 16073 127) 127 := by decide +kernel
private theorem range_16073_16200 {r : ℕ} (h1 : 16073≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r :=
  packed_range (cap:=16200) scalesValid digitBound (by decide) block_16073 h1 h2
private theorem range_15946_16200 {r : ℕ} (h1 : 15946≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<16073
  · exact range_15946_16073 h1 mid
  · exact range_16073_16200 (by omega) h2
private theorem range_15693_16200 {r : ℕ} (h1 : 15693≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15946
  · exact range_15693_15946 h1 mid
  · exact range_15946_16200 (by omega) h2
private theorem range_15187_16200 {r : ℕ} (h1 : 15187≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15693
  · exact range_15187_15693 h1 mid
  · exact range_15693_16200 (by omega) h2
private theorem range_14175_16200 {r : ℕ} (h1 : 14175≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<15187
  · exact range_14175_15187 h1 mid
  · exact range_15187_16200 (by omega) h2
private theorem range_12150_16200 {r : ℕ} (h1 : 12150≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<14175
  · exact range_12150_14175 h1 mid
  · exact range_14175_16200 (by omega) h2
private theorem range_8100_16200 {r : ℕ} (h1 : 8100≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<12150
  · exact range_8100_12150 h1 mid
  · exact range_12150_16200 (by omega) h2
private theorem range_0_16200 {r : ℕ} (h1 : 0≤r) (h2 : r<16200) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases mid : r<8100
  · exact range_0_8100 h1 mid
  · exact range_8100_16200 (by omega) h2
theorem pointwise (r : ℕ) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases h : r < 16200
  · exact range_0_16200 (Nat.zero_le r) h
  · have H := far_kernel ws r (fun v hv => (of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)).1)
    have G := full_budget gs (fun g hg => (of_decide_eq_true (List.all_eq_true.mp gate_spec g hg)).2) (show 16200≤r by omega)
    rw [density_zero,zero_mul,zero_add] at H
    rw [wanted,if_neg (by omega : r≠1),zero_add,G]
    exact H.trans full_cap
end NoeDyadic.Upper
