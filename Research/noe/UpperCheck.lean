import UpperData
namespace NoeDyadic.Upper
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
private theorem cert_0 : rows (raw ws gs (-100000000)) 0 126 := by decide +kernel
private theorem b_0_126 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 126) : (raw ws gs (-100000000)) r := rows_sound cert_0 h1 (by omega)
private theorem cert_126 : rows (raw ws gs (-100000000)) 126 127 := by decide +kernel
private theorem b_126_253 {r : ℕ} (h1 : 126 ≤ r) (h2 : r < 253) : (raw ws gs (-100000000)) r := rows_sound cert_126 h1 (by omega)
private theorem b_0_253 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 253) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 126
  · exact b_0_126 h1 h
  · exact b_126_253 (by omega) h2
private theorem cert_253 : rows (raw ws gs (-100000000)) 253 126 := by decide +kernel
private theorem b_253_379 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 379) : (raw ws gs (-100000000)) r := rows_sound cert_253 h1 (by omega)
private theorem cert_379 : rows (raw ws gs (-100000000)) 379 127 := by decide +kernel
private theorem b_379_506 {r : ℕ} (h1 : 379 ≤ r) (h2 : r < 506) : (raw ws gs (-100000000)) r := rows_sound cert_379 h1 (by omega)
private theorem b_253_506 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 506) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 379
  · exact b_253_379 h1 h
  · exact b_379_506 (by omega) h2
private theorem b_0_506 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 506) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 253
  · exact b_0_253 h1 h
  · exact b_253_506 (by omega) h2
private theorem cert_506 : rows (raw ws gs (-100000000)) 506 126 := by decide +kernel
private theorem b_506_632 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 632) : (raw ws gs (-100000000)) r := rows_sound cert_506 h1 (by omega)
private theorem cert_632 : rows (raw ws gs (-100000000)) 632 127 := by decide +kernel
private theorem b_632_759 {r : ℕ} (h1 : 632 ≤ r) (h2 : r < 759) : (raw ws gs (-100000000)) r := rows_sound cert_632 h1 (by omega)
private theorem b_506_759 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 759) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 632
  · exact b_506_632 h1 h
  · exact b_632_759 (by omega) h2
private theorem cert_759 : rows (raw ws gs (-100000000)) 759 126 := by decide +kernel
private theorem b_759_885 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 885) : (raw ws gs (-100000000)) r := rows_sound cert_759 h1 (by omega)
private theorem cert_885 : rows (raw ws gs (-100000000)) 885 127 := by decide +kernel
private theorem b_885_1012 {r : ℕ} (h1 : 885 ≤ r) (h2 : r < 1012) : (raw ws gs (-100000000)) r := rows_sound cert_885 h1 (by omega)
private theorem b_759_1012 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 1012) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 885
  · exact b_759_885 h1 h
  · exact b_885_1012 (by omega) h2
private theorem b_506_1012 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 1012) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 759
  · exact b_506_759 h1 h
  · exact b_759_1012 (by omega) h2
private theorem b_0_1012 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 1012) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 506
  · exact b_0_506 h1 h
  · exact b_506_1012 (by omega) h2
private theorem cert_1012 : rows (raw ws gs (-100000000)) 1012 126 := by decide +kernel
private theorem b_1012_1138 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1138) : (raw ws gs (-100000000)) r := rows_sound cert_1012 h1 (by omega)
private theorem cert_1138 : rows (raw ws gs (-100000000)) 1138 127 := by decide +kernel
private theorem b_1138_1265 {r : ℕ} (h1 : 1138 ≤ r) (h2 : r < 1265) : (raw ws gs (-100000000)) r := rows_sound cert_1138 h1 (by omega)
private theorem b_1012_1265 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1265) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1138
  · exact b_1012_1138 h1 h
  · exact b_1138_1265 (by omega) h2
private theorem cert_1265 : rows (raw ws gs (-100000000)) 1265 126 := by decide +kernel
private theorem b_1265_1391 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1391) : (raw ws gs (-100000000)) r := rows_sound cert_1265 h1 (by omega)
private theorem cert_1391 : rows (raw ws gs (-100000000)) 1391 127 := by decide +kernel
private theorem b_1391_1518 {r : ℕ} (h1 : 1391 ≤ r) (h2 : r < 1518) : (raw ws gs (-100000000)) r := rows_sound cert_1391 h1 (by omega)
private theorem b_1265_1518 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1518) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1391
  · exact b_1265_1391 h1 h
  · exact b_1391_1518 (by omega) h2
private theorem b_1012_1518 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1518) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1265
  · exact b_1012_1265 h1 h
  · exact b_1265_1518 (by omega) h2
private theorem cert_1518 : rows (raw ws gs (-100000000)) 1518 126 := by decide +kernel
private theorem b_1518_1644 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1644) : (raw ws gs (-100000000)) r := rows_sound cert_1518 h1 (by omega)
private theorem cert_1644 : rows (raw ws gs (-100000000)) 1644 127 := by decide +kernel
private theorem b_1644_1771 {r : ℕ} (h1 : 1644 ≤ r) (h2 : r < 1771) : (raw ws gs (-100000000)) r := rows_sound cert_1644 h1 (by omega)
private theorem b_1518_1771 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1771) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1644
  · exact b_1518_1644 h1 h
  · exact b_1644_1771 (by omega) h2
private theorem cert_1771 : rows (raw ws gs (-100000000)) 1771 127 := by decide +kernel
private theorem b_1771_1898 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 1898) : (raw ws gs (-100000000)) r := rows_sound cert_1771 h1 (by omega)
private theorem cert_1898 : rows (raw ws gs (-100000000)) 1898 127 := by decide +kernel
private theorem b_1898_2025 {r : ℕ} (h1 : 1898 ≤ r) (h2 : r < 2025) : (raw ws gs (-100000000)) r := rows_sound cert_1898 h1 (by omega)
private theorem b_1771_2025 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 2025) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1898
  · exact b_1771_1898 h1 h
  · exact b_1898_2025 (by omega) h2
private theorem b_1518_2025 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 2025) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1771
  · exact b_1518_1771 h1 h
  · exact b_1771_2025 (by omega) h2
private theorem b_1012_2025 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 2025) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1518
  · exact b_1012_1518 h1 h
  · exact b_1518_2025 (by omega) h2
private theorem b_0_2025 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 2025) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 1012
  · exact b_0_1012 h1 h
  · exact b_1012_2025 (by omega) h2
private theorem cert_2025 : rows (raw ws gs (-100000000)) 2025 126 := by decide +kernel
private theorem b_2025_2151 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2151) : (raw ws gs (-100000000)) r := rows_sound cert_2025 h1 (by omega)
private theorem cert_2151 : rows (raw ws gs (-100000000)) 2151 127 := by decide +kernel
private theorem b_2151_2278 {r : ℕ} (h1 : 2151 ≤ r) (h2 : r < 2278) : (raw ws gs (-100000000)) r := rows_sound cert_2151 h1 (by omega)
private theorem b_2025_2278 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2278) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2151
  · exact b_2025_2151 h1 h
  · exact b_2151_2278 (by omega) h2
private theorem cert_2278 : rows (raw ws gs (-100000000)) 2278 126 := by decide +kernel
private theorem b_2278_2404 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2404) : (raw ws gs (-100000000)) r := rows_sound cert_2278 h1 (by omega)
private theorem cert_2404 : rows (raw ws gs (-100000000)) 2404 127 := by decide +kernel
private theorem b_2404_2531 {r : ℕ} (h1 : 2404 ≤ r) (h2 : r < 2531) : (raw ws gs (-100000000)) r := rows_sound cert_2404 h1 (by omega)
private theorem b_2278_2531 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2531) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2404
  · exact b_2278_2404 h1 h
  · exact b_2404_2531 (by omega) h2
private theorem b_2025_2531 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2531) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2278
  · exact b_2025_2278 h1 h
  · exact b_2278_2531 (by omega) h2
private theorem cert_2531 : rows (raw ws gs (-100000000)) 2531 126 := by decide +kernel
private theorem b_2531_2657 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2657) : (raw ws gs (-100000000)) r := rows_sound cert_2531 h1 (by omega)
private theorem cert_2657 : rows (raw ws gs (-100000000)) 2657 127 := by decide +kernel
private theorem b_2657_2784 {r : ℕ} (h1 : 2657 ≤ r) (h2 : r < 2784) : (raw ws gs (-100000000)) r := rows_sound cert_2657 h1 (by omega)
private theorem b_2531_2784 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2784) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2657
  · exact b_2531_2657 h1 h
  · exact b_2657_2784 (by omega) h2
private theorem cert_2784 : rows (raw ws gs (-100000000)) 2784 126 := by decide +kernel
private theorem b_2784_2910 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 2910) : (raw ws gs (-100000000)) r := rows_sound cert_2784 h1 (by omega)
private theorem cert_2910 : rows (raw ws gs (-100000000)) 2910 127 := by decide +kernel
private theorem b_2910_3037 {r : ℕ} (h1 : 2910 ≤ r) (h2 : r < 3037) : (raw ws gs (-100000000)) r := rows_sound cert_2910 h1 (by omega)
private theorem b_2784_3037 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 3037) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2910
  · exact b_2784_2910 h1 h
  · exact b_2910_3037 (by omega) h2
private theorem b_2531_3037 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 3037) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2784
  · exact b_2531_2784 h1 h
  · exact b_2784_3037 (by omega) h2
private theorem b_2025_3037 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 3037) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2531
  · exact b_2025_2531 h1 h
  · exact b_2531_3037 (by omega) h2
private theorem cert_3037 : rows (raw ws gs (-100000000)) 3037 126 := by decide +kernel
private theorem b_3037_3163 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3163) : (raw ws gs (-100000000)) r := rows_sound cert_3037 h1 (by omega)
private theorem cert_3163 : rows (raw ws gs (-100000000)) 3163 127 := by decide +kernel
private theorem b_3163_3290 {r : ℕ} (h1 : 3163 ≤ r) (h2 : r < 3290) : (raw ws gs (-100000000)) r := rows_sound cert_3163 h1 (by omega)
private theorem b_3037_3290 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3290) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3163
  · exact b_3037_3163 h1 h
  · exact b_3163_3290 (by omega) h2
private theorem cert_3290 : rows (raw ws gs (-100000000)) 3290 126 := by decide +kernel
private theorem b_3290_3416 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3416) : (raw ws gs (-100000000)) r := rows_sound cert_3290 h1 (by omega)
private theorem cert_3416 : rows (raw ws gs (-100000000)) 3416 127 := by decide +kernel
private theorem b_3416_3543 {r : ℕ} (h1 : 3416 ≤ r) (h2 : r < 3543) : (raw ws gs (-100000000)) r := rows_sound cert_3416 h1 (by omega)
private theorem b_3290_3543 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3543) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3416
  · exact b_3290_3416 h1 h
  · exact b_3416_3543 (by omega) h2
private theorem b_3037_3543 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3543) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3290
  · exact b_3037_3290 h1 h
  · exact b_3290_3543 (by omega) h2
private theorem cert_3543 : rows (raw ws gs (-100000000)) 3543 126 := by decide +kernel
private theorem b_3543_3669 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3669) : (raw ws gs (-100000000)) r := rows_sound cert_3543 h1 (by omega)
private theorem cert_3669 : rows (raw ws gs (-100000000)) 3669 127 := by decide +kernel
private theorem b_3669_3796 {r : ℕ} (h1 : 3669 ≤ r) (h2 : r < 3796) : (raw ws gs (-100000000)) r := rows_sound cert_3669 h1 (by omega)
private theorem b_3543_3796 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3796) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3669
  · exact b_3543_3669 h1 h
  · exact b_3669_3796 (by omega) h2
private theorem cert_3796 : rows (raw ws gs (-100000000)) 3796 127 := by decide +kernel
private theorem b_3796_3923 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 3923) : (raw ws gs (-100000000)) r := rows_sound cert_3796 h1 (by omega)
private theorem cert_3923 : rows (raw ws gs (-100000000)) 3923 127 := by decide +kernel
private theorem b_3923_4050 {r : ℕ} (h1 : 3923 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := rows_sound cert_3923 h1 (by omega)
private theorem b_3796_4050 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3923
  · exact b_3796_3923 h1 h
  · exact b_3923_4050 (by omega) h2
private theorem b_3543_4050 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3796
  · exact b_3543_3796 h1 h
  · exact b_3796_4050 (by omega) h2
private theorem b_3037_4050 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3543
  · exact b_3037_3543 h1 h
  · exact b_3543_4050 (by omega) h2
private theorem b_2025_4050 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 3037
  · exact b_2025_3037 h1 h
  · exact b_3037_4050 (by omega) h2
private theorem b_0_4050 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 4050) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 2025
  · exact b_0_2025 h1 h
  · exact b_2025_4050 (by omega) h2
private theorem cert_4050 : rows (raw ws gs (-100000000)) 4050 126 := by decide +kernel
private theorem b_4050_4176 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4176) : (raw ws gs (-100000000)) r := rows_sound cert_4050 h1 (by omega)
private theorem cert_4176 : rows (raw ws gs (-100000000)) 4176 127 := by decide +kernel
private theorem b_4176_4303 {r : ℕ} (h1 : 4176 ≤ r) (h2 : r < 4303) : (raw ws gs (-100000000)) r := rows_sound cert_4176 h1 (by omega)
private theorem b_4050_4303 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4303) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4176
  · exact b_4050_4176 h1 h
  · exact b_4176_4303 (by omega) h2
private theorem cert_4303 : rows (raw ws gs (-100000000)) 4303 126 := by decide +kernel
private theorem b_4303_4429 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4429) : (raw ws gs (-100000000)) r := rows_sound cert_4303 h1 (by omega)
private theorem cert_4429 : rows (raw ws gs (-100000000)) 4429 127 := by decide +kernel
private theorem b_4429_4556 {r : ℕ} (h1 : 4429 ≤ r) (h2 : r < 4556) : (raw ws gs (-100000000)) r := rows_sound cert_4429 h1 (by omega)
private theorem b_4303_4556 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4556) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4429
  · exact b_4303_4429 h1 h
  · exact b_4429_4556 (by omega) h2
private theorem b_4050_4556 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4556) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4303
  · exact b_4050_4303 h1 h
  · exact b_4303_4556 (by omega) h2
private theorem cert_4556 : rows (raw ws gs (-100000000)) 4556 126 := by decide +kernel
private theorem b_4556_4682 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4682) : (raw ws gs (-100000000)) r := rows_sound cert_4556 h1 (by omega)
private theorem cert_4682 : rows (raw ws gs (-100000000)) 4682 127 := by decide +kernel
private theorem b_4682_4809 {r : ℕ} (h1 : 4682 ≤ r) (h2 : r < 4809) : (raw ws gs (-100000000)) r := rows_sound cert_4682 h1 (by omega)
private theorem b_4556_4809 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4809) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4682
  · exact b_4556_4682 h1 h
  · exact b_4682_4809 (by omega) h2
private theorem cert_4809 : rows (raw ws gs (-100000000)) 4809 126 := by decide +kernel
private theorem b_4809_4935 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 4935) : (raw ws gs (-100000000)) r := rows_sound cert_4809 h1 (by omega)
private theorem cert_4935 : rows (raw ws gs (-100000000)) 4935 127 := by decide +kernel
private theorem b_4935_5062 {r : ℕ} (h1 : 4935 ≤ r) (h2 : r < 5062) : (raw ws gs (-100000000)) r := rows_sound cert_4935 h1 (by omega)
private theorem b_4809_5062 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 5062) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4935
  · exact b_4809_4935 h1 h
  · exact b_4935_5062 (by omega) h2
private theorem b_4556_5062 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 5062) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4809
  · exact b_4556_4809 h1 h
  · exact b_4809_5062 (by omega) h2
private theorem b_4050_5062 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 5062) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4556
  · exact b_4050_4556 h1 h
  · exact b_4556_5062 (by omega) h2
private theorem cert_5062 : rows (raw ws gs (-100000000)) 5062 126 := by decide +kernel
private theorem b_5062_5188 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5188) : (raw ws gs (-100000000)) r := rows_sound cert_5062 h1 (by omega)
private theorem cert_5188 : rows (raw ws gs (-100000000)) 5188 127 := by decide +kernel
private theorem b_5188_5315 {r : ℕ} (h1 : 5188 ≤ r) (h2 : r < 5315) : (raw ws gs (-100000000)) r := rows_sound cert_5188 h1 (by omega)
private theorem b_5062_5315 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5315) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5188
  · exact b_5062_5188 h1 h
  · exact b_5188_5315 (by omega) h2
private theorem cert_5315 : rows (raw ws gs (-100000000)) 5315 126 := by decide +kernel
private theorem b_5315_5441 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5441) : (raw ws gs (-100000000)) r := rows_sound cert_5315 h1 (by omega)
private theorem cert_5441 : rows (raw ws gs (-100000000)) 5441 127 := by decide +kernel
private theorem b_5441_5568 {r : ℕ} (h1 : 5441 ≤ r) (h2 : r < 5568) : (raw ws gs (-100000000)) r := rows_sound cert_5441 h1 (by omega)
private theorem b_5315_5568 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5568) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5441
  · exact b_5315_5441 h1 h
  · exact b_5441_5568 (by omega) h2
private theorem b_5062_5568 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5568) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5315
  · exact b_5062_5315 h1 h
  · exact b_5315_5568 (by omega) h2
private theorem cert_5568 : rows (raw ws gs (-100000000)) 5568 126 := by decide +kernel
private theorem b_5568_5694 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5694) : (raw ws gs (-100000000)) r := rows_sound cert_5568 h1 (by omega)
private theorem cert_5694 : rows (raw ws gs (-100000000)) 5694 127 := by decide +kernel
private theorem b_5694_5821 {r : ℕ} (h1 : 5694 ≤ r) (h2 : r < 5821) : (raw ws gs (-100000000)) r := rows_sound cert_5694 h1 (by omega)
private theorem b_5568_5821 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5821) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5694
  · exact b_5568_5694 h1 h
  · exact b_5694_5821 (by omega) h2
private theorem cert_5821 : rows (raw ws gs (-100000000)) 5821 127 := by decide +kernel
private theorem b_5821_5948 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 5948) : (raw ws gs (-100000000)) r := rows_sound cert_5821 h1 (by omega)
private theorem cert_5948 : rows (raw ws gs (-100000000)) 5948 127 := by decide +kernel
private theorem b_5948_6075 {r : ℕ} (h1 : 5948 ≤ r) (h2 : r < 6075) : (raw ws gs (-100000000)) r := rows_sound cert_5948 h1 (by omega)
private theorem b_5821_6075 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 6075) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5948
  · exact b_5821_5948 h1 h
  · exact b_5948_6075 (by omega) h2
private theorem b_5568_6075 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 6075) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5821
  · exact b_5568_5821 h1 h
  · exact b_5821_6075 (by omega) h2
private theorem b_5062_6075 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 6075) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5568
  · exact b_5062_5568 h1 h
  · exact b_5568_6075 (by omega) h2
private theorem b_4050_6075 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 6075) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 5062
  · exact b_4050_5062 h1 h
  · exact b_5062_6075 (by omega) h2
private theorem cert_6075 : rows (raw ws gs (-100000000)) 6075 126 := by decide +kernel
private theorem b_6075_6201 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6201) : (raw ws gs (-100000000)) r := rows_sound cert_6075 h1 (by omega)
private theorem cert_6201 : rows (raw ws gs (-100000000)) 6201 127 := by decide +kernel
private theorem b_6201_6328 {r : ℕ} (h1 : 6201 ≤ r) (h2 : r < 6328) : (raw ws gs (-100000000)) r := rows_sound cert_6201 h1 (by omega)
private theorem b_6075_6328 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6328) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6201
  · exact b_6075_6201 h1 h
  · exact b_6201_6328 (by omega) h2
private theorem cert_6328 : rows (raw ws gs (-100000000)) 6328 126 := by decide +kernel
private theorem b_6328_6454 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6454) : (raw ws gs (-100000000)) r := rows_sound cert_6328 h1 (by omega)
private theorem cert_6454 : rows (raw ws gs (-100000000)) 6454 127 := by decide +kernel
private theorem b_6454_6581 {r : ℕ} (h1 : 6454 ≤ r) (h2 : r < 6581) : (raw ws gs (-100000000)) r := rows_sound cert_6454 h1 (by omega)
private theorem b_6328_6581 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6581) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6454
  · exact b_6328_6454 h1 h
  · exact b_6454_6581 (by omega) h2
private theorem b_6075_6581 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6581) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6328
  · exact b_6075_6328 h1 h
  · exact b_6328_6581 (by omega) h2
private theorem cert_6581 : rows (raw ws gs (-100000000)) 6581 126 := by decide +kernel
private theorem b_6581_6707 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6707) : (raw ws gs (-100000000)) r := rows_sound cert_6581 h1 (by omega)
private theorem cert_6707 : rows (raw ws gs (-100000000)) 6707 127 := by decide +kernel
private theorem b_6707_6834 {r : ℕ} (h1 : 6707 ≤ r) (h2 : r < 6834) : (raw ws gs (-100000000)) r := rows_sound cert_6707 h1 (by omega)
private theorem b_6581_6834 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6834) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6707
  · exact b_6581_6707 h1 h
  · exact b_6707_6834 (by omega) h2
private theorem cert_6834 : rows (raw ws gs (-100000000)) 6834 126 := by decide +kernel
private theorem b_6834_6960 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 6960) : (raw ws gs (-100000000)) r := rows_sound cert_6834 h1 (by omega)
private theorem cert_6960 : rows (raw ws gs (-100000000)) 6960 127 := by decide +kernel
private theorem b_6960_7087 {r : ℕ} (h1 : 6960 ≤ r) (h2 : r < 7087) : (raw ws gs (-100000000)) r := rows_sound cert_6960 h1 (by omega)
private theorem b_6834_7087 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 7087) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6960
  · exact b_6834_6960 h1 h
  · exact b_6960_7087 (by omega) h2
private theorem b_6581_7087 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 7087) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6834
  · exact b_6581_6834 h1 h
  · exact b_6834_7087 (by omega) h2
private theorem b_6075_7087 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 7087) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6581
  · exact b_6075_6581 h1 h
  · exact b_6581_7087 (by omega) h2
private theorem cert_7087 : rows (raw ws gs (-100000000)) 7087 126 := by decide +kernel
private theorem b_7087_7213 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7213) : (raw ws gs (-100000000)) r := rows_sound cert_7087 h1 (by omega)
private theorem cert_7213 : rows (raw ws gs (-100000000)) 7213 127 := by decide +kernel
private theorem b_7213_7340 {r : ℕ} (h1 : 7213 ≤ r) (h2 : r < 7340) : (raw ws gs (-100000000)) r := rows_sound cert_7213 h1 (by omega)
private theorem b_7087_7340 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7340) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7213
  · exact b_7087_7213 h1 h
  · exact b_7213_7340 (by omega) h2
private theorem cert_7340 : rows (raw ws gs (-100000000)) 7340 126 := by decide +kernel
private theorem b_7340_7466 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7466) : (raw ws gs (-100000000)) r := rows_sound cert_7340 h1 (by omega)
private theorem cert_7466 : rows (raw ws gs (-100000000)) 7466 127 := by decide +kernel
private theorem b_7466_7593 {r : ℕ} (h1 : 7466 ≤ r) (h2 : r < 7593) : (raw ws gs (-100000000)) r := rows_sound cert_7466 h1 (by omega)
private theorem b_7340_7593 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7593) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7466
  · exact b_7340_7466 h1 h
  · exact b_7466_7593 (by omega) h2
private theorem b_7087_7593 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7593) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7340
  · exact b_7087_7340 h1 h
  · exact b_7340_7593 (by omega) h2
private theorem cert_7593 : rows (raw ws gs (-100000000)) 7593 126 := by decide +kernel
private theorem b_7593_7719 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7719) : (raw ws gs (-100000000)) r := rows_sound cert_7593 h1 (by omega)
private theorem cert_7719 : rows (raw ws gs (-100000000)) 7719 127 := by decide +kernel
private theorem b_7719_7846 {r : ℕ} (h1 : 7719 ≤ r) (h2 : r < 7846) : (raw ws gs (-100000000)) r := rows_sound cert_7719 h1 (by omega)
private theorem b_7593_7846 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7846) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7719
  · exact b_7593_7719 h1 h
  · exact b_7719_7846 (by omega) h2
private theorem cert_7846 : rows (raw ws gs (-100000000)) 7846 127 := by decide +kernel
private theorem b_7846_7973 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 7973) : (raw ws gs (-100000000)) r := rows_sound cert_7846 h1 (by omega)
private theorem cert_7973 : rows (raw ws gs (-100000000)) 7973 127 := by decide +kernel
private theorem b_7973_8100 {r : ℕ} (h1 : 7973 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := rows_sound cert_7973 h1 (by omega)
private theorem b_7846_8100 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7973
  · exact b_7846_7973 h1 h
  · exact b_7973_8100 (by omega) h2
private theorem b_7593_8100 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7846
  · exact b_7593_7846 h1 h
  · exact b_7846_8100 (by omega) h2
private theorem b_7087_8100 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7593
  · exact b_7087_7593 h1 h
  · exact b_7593_8100 (by omega) h2
private theorem b_6075_8100 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 7087
  · exact b_6075_7087 h1 h
  · exact b_7087_8100 (by omega) h2
private theorem b_4050_8100 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 6075
  · exact b_4050_6075 h1 h
  · exact b_6075_8100 (by omega) h2
private theorem b_0_8100 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 8100) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 4050
  · exact b_0_4050 h1 h
  · exact b_4050_8100 (by omega) h2
private theorem cert_8100 : rows (raw ws gs (-100000000)) 8100 126 := by decide +kernel
private theorem b_8100_8226 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8226) : (raw ws gs (-100000000)) r := rows_sound cert_8100 h1 (by omega)
private theorem cert_8226 : rows (raw ws gs (-100000000)) 8226 127 := by decide +kernel
private theorem b_8226_8353 {r : ℕ} (h1 : 8226 ≤ r) (h2 : r < 8353) : (raw ws gs (-100000000)) r := rows_sound cert_8226 h1 (by omega)
private theorem b_8100_8353 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8353) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8226
  · exact b_8100_8226 h1 h
  · exact b_8226_8353 (by omega) h2
private theorem cert_8353 : rows (raw ws gs (-100000000)) 8353 126 := by decide +kernel
private theorem b_8353_8479 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8479) : (raw ws gs (-100000000)) r := rows_sound cert_8353 h1 (by omega)
private theorem cert_8479 : rows (raw ws gs (-100000000)) 8479 127 := by decide +kernel
private theorem b_8479_8606 {r : ℕ} (h1 : 8479 ≤ r) (h2 : r < 8606) : (raw ws gs (-100000000)) r := rows_sound cert_8479 h1 (by omega)
private theorem b_8353_8606 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8606) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8479
  · exact b_8353_8479 h1 h
  · exact b_8479_8606 (by omega) h2
private theorem b_8100_8606 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8606) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8353
  · exact b_8100_8353 h1 h
  · exact b_8353_8606 (by omega) h2
private theorem cert_8606 : rows (raw ws gs (-100000000)) 8606 126 := by decide +kernel
private theorem b_8606_8732 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8732) : (raw ws gs (-100000000)) r := rows_sound cert_8606 h1 (by omega)
private theorem cert_8732 : rows (raw ws gs (-100000000)) 8732 127 := by decide +kernel
private theorem b_8732_8859 {r : ℕ} (h1 : 8732 ≤ r) (h2 : r < 8859) : (raw ws gs (-100000000)) r := rows_sound cert_8732 h1 (by omega)
private theorem b_8606_8859 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8859) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8732
  · exact b_8606_8732 h1 h
  · exact b_8732_8859 (by omega) h2
private theorem cert_8859 : rows (raw ws gs (-100000000)) 8859 126 := by decide +kernel
private theorem b_8859_8985 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 8985) : (raw ws gs (-100000000)) r := rows_sound cert_8859 h1 (by omega)
private theorem cert_8985 : rows (raw ws gs (-100000000)) 8985 127 := by decide +kernel
private theorem b_8985_9112 {r : ℕ} (h1 : 8985 ≤ r) (h2 : r < 9112) : (raw ws gs (-100000000)) r := rows_sound cert_8985 h1 (by omega)
private theorem b_8859_9112 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 9112) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8985
  · exact b_8859_8985 h1 h
  · exact b_8985_9112 (by omega) h2
private theorem b_8606_9112 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 9112) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8859
  · exact b_8606_8859 h1 h
  · exact b_8859_9112 (by omega) h2
private theorem b_8100_9112 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 9112) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8606
  · exact b_8100_8606 h1 h
  · exact b_8606_9112 (by omega) h2
private theorem cert_9112 : rows (raw ws gs (-100000000)) 9112 126 := by decide +kernel
private theorem b_9112_9238 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9238) : (raw ws gs (-100000000)) r := rows_sound cert_9112 h1 (by omega)
private theorem cert_9238 : rows (raw ws gs (-100000000)) 9238 127 := by decide +kernel
private theorem b_9238_9365 {r : ℕ} (h1 : 9238 ≤ r) (h2 : r < 9365) : (raw ws gs (-100000000)) r := rows_sound cert_9238 h1 (by omega)
private theorem b_9112_9365 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9365) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9238
  · exact b_9112_9238 h1 h
  · exact b_9238_9365 (by omega) h2
private theorem cert_9365 : rows (raw ws gs (-100000000)) 9365 126 := by decide +kernel
private theorem b_9365_9491 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9491) : (raw ws gs (-100000000)) r := rows_sound cert_9365 h1 (by omega)
private theorem cert_9491 : rows (raw ws gs (-100000000)) 9491 127 := by decide +kernel
private theorem b_9491_9618 {r : ℕ} (h1 : 9491 ≤ r) (h2 : r < 9618) : (raw ws gs (-100000000)) r := rows_sound cert_9491 h1 (by omega)
private theorem b_9365_9618 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9618) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9491
  · exact b_9365_9491 h1 h
  · exact b_9491_9618 (by omega) h2
private theorem b_9112_9618 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9618) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9365
  · exact b_9112_9365 h1 h
  · exact b_9365_9618 (by omega) h2
private theorem cert_9618 : rows (raw ws gs (-100000000)) 9618 126 := by decide +kernel
private theorem b_9618_9744 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9744) : (raw ws gs (-100000000)) r := rows_sound cert_9618 h1 (by omega)
private theorem cert_9744 : rows (raw ws gs (-100000000)) 9744 127 := by decide +kernel
private theorem b_9744_9871 {r : ℕ} (h1 : 9744 ≤ r) (h2 : r < 9871) : (raw ws gs (-100000000)) r := rows_sound cert_9744 h1 (by omega)
private theorem b_9618_9871 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9871) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9744
  · exact b_9618_9744 h1 h
  · exact b_9744_9871 (by omega) h2
private theorem cert_9871 : rows (raw ws gs (-100000000)) 9871 127 := by decide +kernel
private theorem b_9871_9998 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 9998) : (raw ws gs (-100000000)) r := rows_sound cert_9871 h1 (by omega)
private theorem cert_9998 : rows (raw ws gs (-100000000)) 9998 127 := by decide +kernel
private theorem b_9998_10125 {r : ℕ} (h1 : 9998 ≤ r) (h2 : r < 10125) : (raw ws gs (-100000000)) r := rows_sound cert_9998 h1 (by omega)
private theorem b_9871_10125 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 10125) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9998
  · exact b_9871_9998 h1 h
  · exact b_9998_10125 (by omega) h2
private theorem b_9618_10125 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 10125) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9871
  · exact b_9618_9871 h1 h
  · exact b_9871_10125 (by omega) h2
private theorem b_9112_10125 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 10125) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9618
  · exact b_9112_9618 h1 h
  · exact b_9618_10125 (by omega) h2
private theorem b_8100_10125 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 10125) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 9112
  · exact b_8100_9112 h1 h
  · exact b_9112_10125 (by omega) h2
private theorem cert_10125 : rows (raw ws gs (-100000000)) 10125 126 := by decide +kernel
private theorem b_10125_10251 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10251) : (raw ws gs (-100000000)) r := rows_sound cert_10125 h1 (by omega)
private theorem cert_10251 : rows (raw ws gs (-100000000)) 10251 127 := by decide +kernel
private theorem b_10251_10378 {r : ℕ} (h1 : 10251 ≤ r) (h2 : r < 10378) : (raw ws gs (-100000000)) r := rows_sound cert_10251 h1 (by omega)
private theorem b_10125_10378 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10378) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10251
  · exact b_10125_10251 h1 h
  · exact b_10251_10378 (by omega) h2
private theorem cert_10378 : rows (raw ws gs (-100000000)) 10378 126 := by decide +kernel
private theorem b_10378_10504 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10504) : (raw ws gs (-100000000)) r := rows_sound cert_10378 h1 (by omega)
private theorem cert_10504 : rows (raw ws gs (-100000000)) 10504 127 := by decide +kernel
private theorem b_10504_10631 {r : ℕ} (h1 : 10504 ≤ r) (h2 : r < 10631) : (raw ws gs (-100000000)) r := rows_sound cert_10504 h1 (by omega)
private theorem b_10378_10631 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10631) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10504
  · exact b_10378_10504 h1 h
  · exact b_10504_10631 (by omega) h2
private theorem b_10125_10631 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10631) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10378
  · exact b_10125_10378 h1 h
  · exact b_10378_10631 (by omega) h2
private theorem cert_10631 : rows (raw ws gs (-100000000)) 10631 126 := by decide +kernel
private theorem b_10631_10757 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10757) : (raw ws gs (-100000000)) r := rows_sound cert_10631 h1 (by omega)
private theorem cert_10757 : rows (raw ws gs (-100000000)) 10757 127 := by decide +kernel
private theorem b_10757_10884 {r : ℕ} (h1 : 10757 ≤ r) (h2 : r < 10884) : (raw ws gs (-100000000)) r := rows_sound cert_10757 h1 (by omega)
private theorem b_10631_10884 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10884) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10757
  · exact b_10631_10757 h1 h
  · exact b_10757_10884 (by omega) h2
private theorem cert_10884 : rows (raw ws gs (-100000000)) 10884 126 := by decide +kernel
private theorem b_10884_11010 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11010) : (raw ws gs (-100000000)) r := rows_sound cert_10884 h1 (by omega)
private theorem cert_11010 : rows (raw ws gs (-100000000)) 11010 127 := by decide +kernel
private theorem b_11010_11137 {r : ℕ} (h1 : 11010 ≤ r) (h2 : r < 11137) : (raw ws gs (-100000000)) r := rows_sound cert_11010 h1 (by omega)
private theorem b_10884_11137 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11137) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11010
  · exact b_10884_11010 h1 h
  · exact b_11010_11137 (by omega) h2
private theorem b_10631_11137 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 11137) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10884
  · exact b_10631_10884 h1 h
  · exact b_10884_11137 (by omega) h2
private theorem b_10125_11137 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 11137) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10631
  · exact b_10125_10631 h1 h
  · exact b_10631_11137 (by omega) h2
private theorem cert_11137 : rows (raw ws gs (-100000000)) 11137 126 := by decide +kernel
private theorem b_11137_11263 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11263) : (raw ws gs (-100000000)) r := rows_sound cert_11137 h1 (by omega)
private theorem cert_11263 : rows (raw ws gs (-100000000)) 11263 127 := by decide +kernel
private theorem b_11263_11390 {r : ℕ} (h1 : 11263 ≤ r) (h2 : r < 11390) : (raw ws gs (-100000000)) r := rows_sound cert_11263 h1 (by omega)
private theorem b_11137_11390 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11390) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11263
  · exact b_11137_11263 h1 h
  · exact b_11263_11390 (by omega) h2
private theorem cert_11390 : rows (raw ws gs (-100000000)) 11390 126 := by decide +kernel
private theorem b_11390_11516 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11516) : (raw ws gs (-100000000)) r := rows_sound cert_11390 h1 (by omega)
private theorem cert_11516 : rows (raw ws gs (-100000000)) 11516 127 := by decide +kernel
private theorem b_11516_11643 {r : ℕ} (h1 : 11516 ≤ r) (h2 : r < 11643) : (raw ws gs (-100000000)) r := rows_sound cert_11516 h1 (by omega)
private theorem b_11390_11643 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11643) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11516
  · exact b_11390_11516 h1 h
  · exact b_11516_11643 (by omega) h2
private theorem b_11137_11643 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11643) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11390
  · exact b_11137_11390 h1 h
  · exact b_11390_11643 (by omega) h2
private theorem cert_11643 : rows (raw ws gs (-100000000)) 11643 126 := by decide +kernel
private theorem b_11643_11769 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11769) : (raw ws gs (-100000000)) r := rows_sound cert_11643 h1 (by omega)
private theorem cert_11769 : rows (raw ws gs (-100000000)) 11769 127 := by decide +kernel
private theorem b_11769_11896 {r : ℕ} (h1 : 11769 ≤ r) (h2 : r < 11896) : (raw ws gs (-100000000)) r := rows_sound cert_11769 h1 (by omega)
private theorem b_11643_11896 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11896) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11769
  · exact b_11643_11769 h1 h
  · exact b_11769_11896 (by omega) h2
private theorem cert_11896 : rows (raw ws gs (-100000000)) 11896 127 := by decide +kernel
private theorem b_11896_12023 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12023) : (raw ws gs (-100000000)) r := rows_sound cert_11896 h1 (by omega)
private theorem cert_12023 : rows (raw ws gs (-100000000)) 12023 127 := by decide +kernel
private theorem b_12023_12150 {r : ℕ} (h1 : 12023 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := rows_sound cert_12023 h1 (by omega)
private theorem b_11896_12150 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12023
  · exact b_11896_12023 h1 h
  · exact b_12023_12150 (by omega) h2
private theorem b_11643_12150 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11896
  · exact b_11643_11896 h1 h
  · exact b_11896_12150 (by omega) h2
private theorem b_11137_12150 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11643
  · exact b_11137_11643 h1 h
  · exact b_11643_12150 (by omega) h2
private theorem b_10125_12150 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 11137
  · exact b_10125_11137 h1 h
  · exact b_11137_12150 (by omega) h2
private theorem b_8100_12150 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 12150) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 10125
  · exact b_8100_10125 h1 h
  · exact b_10125_12150 (by omega) h2
private theorem cert_12150 : rows (raw ws gs (-100000000)) 12150 126 := by decide +kernel
private theorem b_12150_12276 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12276) : (raw ws gs (-100000000)) r := rows_sound cert_12150 h1 (by omega)
private theorem cert_12276 : rows (raw ws gs (-100000000)) 12276 127 := by decide +kernel
private theorem b_12276_12403 {r : ℕ} (h1 : 12276 ≤ r) (h2 : r < 12403) : (raw ws gs (-100000000)) r := rows_sound cert_12276 h1 (by omega)
private theorem b_12150_12403 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12403) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12276
  · exact b_12150_12276 h1 h
  · exact b_12276_12403 (by omega) h2
private theorem cert_12403 : rows (raw ws gs (-100000000)) 12403 126 := by decide +kernel
private theorem b_12403_12529 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12529) : (raw ws gs (-100000000)) r := rows_sound cert_12403 h1 (by omega)
private theorem cert_12529 : rows (raw ws gs (-100000000)) 12529 127 := by decide +kernel
private theorem b_12529_12656 {r : ℕ} (h1 : 12529 ≤ r) (h2 : r < 12656) : (raw ws gs (-100000000)) r := rows_sound cert_12529 h1 (by omega)
private theorem b_12403_12656 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12656) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12529
  · exact b_12403_12529 h1 h
  · exact b_12529_12656 (by omega) h2
private theorem b_12150_12656 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12656) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12403
  · exact b_12150_12403 h1 h
  · exact b_12403_12656 (by omega) h2
private theorem cert_12656 : rows (raw ws gs (-100000000)) 12656 126 := by decide +kernel
private theorem b_12656_12782 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12782) : (raw ws gs (-100000000)) r := rows_sound cert_12656 h1 (by omega)
private theorem cert_12782 : rows (raw ws gs (-100000000)) 12782 127 := by decide +kernel
private theorem b_12782_12909 {r : ℕ} (h1 : 12782 ≤ r) (h2 : r < 12909) : (raw ws gs (-100000000)) r := rows_sound cert_12782 h1 (by omega)
private theorem b_12656_12909 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12909) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12782
  · exact b_12656_12782 h1 h
  · exact b_12782_12909 (by omega) h2
private theorem cert_12909 : rows (raw ws gs (-100000000)) 12909 126 := by decide +kernel
private theorem b_12909_13035 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13035) : (raw ws gs (-100000000)) r := rows_sound cert_12909 h1 (by omega)
private theorem cert_13035 : rows (raw ws gs (-100000000)) 13035 127 := by decide +kernel
private theorem b_13035_13162 {r : ℕ} (h1 : 13035 ≤ r) (h2 : r < 13162) : (raw ws gs (-100000000)) r := rows_sound cert_13035 h1 (by omega)
private theorem b_12909_13162 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13162) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13035
  · exact b_12909_13035 h1 h
  · exact b_13035_13162 (by omega) h2
private theorem b_12656_13162 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 13162) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12909
  · exact b_12656_12909 h1 h
  · exact b_12909_13162 (by omega) h2
private theorem b_12150_13162 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 13162) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12656
  · exact b_12150_12656 h1 h
  · exact b_12656_13162 (by omega) h2
private theorem cert_13162 : rows (raw ws gs (-100000000)) 13162 126 := by decide +kernel
private theorem b_13162_13288 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13288) : (raw ws gs (-100000000)) r := rows_sound cert_13162 h1 (by omega)
private theorem cert_13288 : rows (raw ws gs (-100000000)) 13288 127 := by decide +kernel
private theorem b_13288_13415 {r : ℕ} (h1 : 13288 ≤ r) (h2 : r < 13415) : (raw ws gs (-100000000)) r := rows_sound cert_13288 h1 (by omega)
private theorem b_13162_13415 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13415) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13288
  · exact b_13162_13288 h1 h
  · exact b_13288_13415 (by omega) h2
private theorem cert_13415 : rows (raw ws gs (-100000000)) 13415 126 := by decide +kernel
private theorem b_13415_13541 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13541) : (raw ws gs (-100000000)) r := rows_sound cert_13415 h1 (by omega)
private theorem cert_13541 : rows (raw ws gs (-100000000)) 13541 127 := by decide +kernel
private theorem b_13541_13668 {r : ℕ} (h1 : 13541 ≤ r) (h2 : r < 13668) : (raw ws gs (-100000000)) r := rows_sound cert_13541 h1 (by omega)
private theorem b_13415_13668 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13668) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13541
  · exact b_13415_13541 h1 h
  · exact b_13541_13668 (by omega) h2
private theorem b_13162_13668 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13668) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13415
  · exact b_13162_13415 h1 h
  · exact b_13415_13668 (by omega) h2
private theorem cert_13668 : rows (raw ws gs (-100000000)) 13668 126 := by decide +kernel
private theorem b_13668_13794 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13794) : (raw ws gs (-100000000)) r := rows_sound cert_13668 h1 (by omega)
private theorem cert_13794 : rows (raw ws gs (-100000000)) 13794 127 := by decide +kernel
private theorem b_13794_13921 {r : ℕ} (h1 : 13794 ≤ r) (h2 : r < 13921) : (raw ws gs (-100000000)) r := rows_sound cert_13794 h1 (by omega)
private theorem b_13668_13921 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13921) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13794
  · exact b_13668_13794 h1 h
  · exact b_13794_13921 (by omega) h2
private theorem cert_13921 : rows (raw ws gs (-100000000)) 13921 127 := by decide +kernel
private theorem b_13921_14048 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14048) : (raw ws gs (-100000000)) r := rows_sound cert_13921 h1 (by omega)
private theorem cert_14048 : rows (raw ws gs (-100000000)) 14048 127 := by decide +kernel
private theorem b_14048_14175 {r : ℕ} (h1 : 14048 ≤ r) (h2 : r < 14175) : (raw ws gs (-100000000)) r := rows_sound cert_14048 h1 (by omega)
private theorem b_13921_14175 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14175) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14048
  · exact b_13921_14048 h1 h
  · exact b_14048_14175 (by omega) h2
private theorem b_13668_14175 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 14175) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13921
  · exact b_13668_13921 h1 h
  · exact b_13921_14175 (by omega) h2
private theorem b_13162_14175 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 14175) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13668
  · exact b_13162_13668 h1 h
  · exact b_13668_14175 (by omega) h2
private theorem b_12150_14175 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 14175) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 13162
  · exact b_12150_13162 h1 h
  · exact b_13162_14175 (by omega) h2
private theorem cert_14175 : rows (raw ws gs (-100000000)) 14175 126 := by decide +kernel
private theorem b_14175_14301 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14301) : (raw ws gs (-100000000)) r := rows_sound cert_14175 h1 (by omega)
private theorem cert_14301 : rows (raw ws gs (-100000000)) 14301 127 := by decide +kernel
private theorem b_14301_14428 {r : ℕ} (h1 : 14301 ≤ r) (h2 : r < 14428) : (raw ws gs (-100000000)) r := rows_sound cert_14301 h1 (by omega)
private theorem b_14175_14428 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14428) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14301
  · exact b_14175_14301 h1 h
  · exact b_14301_14428 (by omega) h2
private theorem cert_14428 : rows (raw ws gs (-100000000)) 14428 126 := by decide +kernel
private theorem b_14428_14554 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14554) : (raw ws gs (-100000000)) r := rows_sound cert_14428 h1 (by omega)
private theorem cert_14554 : rows (raw ws gs (-100000000)) 14554 127 := by decide +kernel
private theorem b_14554_14681 {r : ℕ} (h1 : 14554 ≤ r) (h2 : r < 14681) : (raw ws gs (-100000000)) r := rows_sound cert_14554 h1 (by omega)
private theorem b_14428_14681 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14681) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14554
  · exact b_14428_14554 h1 h
  · exact b_14554_14681 (by omega) h2
private theorem b_14175_14681 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14681) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14428
  · exact b_14175_14428 h1 h
  · exact b_14428_14681 (by omega) h2
private theorem cert_14681 : rows (raw ws gs (-100000000)) 14681 126 := by decide +kernel
private theorem b_14681_14807 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14807) : (raw ws gs (-100000000)) r := rows_sound cert_14681 h1 (by omega)
private theorem cert_14807 : rows (raw ws gs (-100000000)) 14807 127 := by decide +kernel
private theorem b_14807_14934 {r : ℕ} (h1 : 14807 ≤ r) (h2 : r < 14934) : (raw ws gs (-100000000)) r := rows_sound cert_14807 h1 (by omega)
private theorem b_14681_14934 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14934) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14807
  · exact b_14681_14807 h1 h
  · exact b_14807_14934 (by omega) h2
private theorem cert_14934 : rows (raw ws gs (-100000000)) 14934 126 := by decide +kernel
private theorem b_14934_15060 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15060) : (raw ws gs (-100000000)) r := rows_sound cert_14934 h1 (by omega)
private theorem cert_15060 : rows (raw ws gs (-100000000)) 15060 127 := by decide +kernel
private theorem b_15060_15187 {r : ℕ} (h1 : 15060 ≤ r) (h2 : r < 15187) : (raw ws gs (-100000000)) r := rows_sound cert_15060 h1 (by omega)
private theorem b_14934_15187 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15187) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15060
  · exact b_14934_15060 h1 h
  · exact b_15060_15187 (by omega) h2
private theorem b_14681_15187 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 15187) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14934
  · exact b_14681_14934 h1 h
  · exact b_14934_15187 (by omega) h2
private theorem b_14175_15187 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 15187) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14681
  · exact b_14175_14681 h1 h
  · exact b_14681_15187 (by omega) h2
private theorem cert_15187 : rows (raw ws gs (-100000000)) 15187 126 := by decide +kernel
private theorem b_15187_15313 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15313) : (raw ws gs (-100000000)) r := rows_sound cert_15187 h1 (by omega)
private theorem cert_15313 : rows (raw ws gs (-100000000)) 15313 127 := by decide +kernel
private theorem b_15313_15440 {r : ℕ} (h1 : 15313 ≤ r) (h2 : r < 15440) : (raw ws gs (-100000000)) r := rows_sound cert_15313 h1 (by omega)
private theorem b_15187_15440 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15440) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15313
  · exact b_15187_15313 h1 h
  · exact b_15313_15440 (by omega) h2
private theorem cert_15440 : rows (raw ws gs (-100000000)) 15440 126 := by decide +kernel
private theorem b_15440_15566 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15566) : (raw ws gs (-100000000)) r := rows_sound cert_15440 h1 (by omega)
private theorem cert_15566 : rows (raw ws gs (-100000000)) 15566 127 := by decide +kernel
private theorem b_15566_15693 {r : ℕ} (h1 : 15566 ≤ r) (h2 : r < 15693) : (raw ws gs (-100000000)) r := rows_sound cert_15566 h1 (by omega)
private theorem b_15440_15693 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15693) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15566
  · exact b_15440_15566 h1 h
  · exact b_15566_15693 (by omega) h2
private theorem b_15187_15693 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15693) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15440
  · exact b_15187_15440 h1 h
  · exact b_15440_15693 (by omega) h2
private theorem cert_15693 : rows (raw ws gs (-100000000)) 15693 126 := by decide +kernel
private theorem b_15693_15819 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15819) : (raw ws gs (-100000000)) r := rows_sound cert_15693 h1 (by omega)
private theorem cert_15819 : rows (raw ws gs (-100000000)) 15819 127 := by decide +kernel
private theorem b_15819_15946 {r : ℕ} (h1 : 15819 ≤ r) (h2 : r < 15946) : (raw ws gs (-100000000)) r := rows_sound cert_15819 h1 (by omega)
private theorem b_15693_15946 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15946) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15819
  · exact b_15693_15819 h1 h
  · exact b_15819_15946 (by omega) h2
private theorem cert_15946 : rows (raw ws gs (-100000000)) 15946 127 := by decide +kernel
private theorem b_15946_16073 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16073) : (raw ws gs (-100000000)) r := rows_sound cert_15946 h1 (by omega)
private theorem cert_16073 : rows (raw ws gs (-100000000)) 16073 127 := by decide +kernel
private theorem b_16073_16200 {r : ℕ} (h1 : 16073 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := rows_sound cert_16073 h1 (by omega)
private theorem b_15946_16200 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 16073
  · exact b_15946_16073 h1 h
  · exact b_16073_16200 (by omega) h2
private theorem b_15693_16200 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15946
  · exact b_15693_15946 h1 h
  · exact b_15946_16200 (by omega) h2
private theorem b_15187_16200 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15693
  · exact b_15187_15693 h1 h
  · exact b_15693_16200 (by omega) h2
private theorem b_14175_16200 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 15187
  · exact b_14175_15187 h1 h
  · exact b_15187_16200 (by omega) h2
private theorem b_12150_16200 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 14175
  · exact b_12150_14175 h1 h
  · exact b_14175_16200 (by omega) h2
private theorem b_8100_16200 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 12150
  · exact b_8100_12150 h1 h
  · exact b_12150_16200 (by omega) h2
private theorem b_0_16200 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 16200) : (raw ws gs (-100000000)) r := by
  by_cases h : r < 8100
  · exact b_0_8100 h1 h
  · exact b_8100_16200 (by omega) h2
theorem pointwise (r : ℕ) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases h : r < 16200
  · exact of_decide_eq_true (b_0_16200 (Nat.zero_le r) h)
  · have H := far_kernel ws r (fun v hv => (of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)).1)
    have G := full_budget gs (fun g hg => (of_decide_eq_true (List.all_eq_true.mp gate_spec g hg)).2) (show 16200≤r by omega)
    rw [density_zero,zero_mul,zero_add] at H
    rw [wanted,if_neg (by omega : r≠1),zero_add,G]
    exact H.trans full_cap
end NoeDyadic.Upper
