import Conjectures.LargeRecordData

namespace Conjectures.LargeRecords

set_option maxHeartbeats 5000000 in
private theorem missing_small_prime {n : ℕ} (hn : 0<n) (hb : n≤60540480) :
    ∃ p : ℕ, p.Prime ∧ p≠2 ∧ ¬p∣n ∧ p≤23 := by
  by_cases h3 : 3∣n
  swap
  · exact ⟨3,by decide,by decide,h3,by decide⟩
  by_cases h5 : 5∣n
  swap
  · exact ⟨5,by decide,by decide,h5,by decide⟩
  by_cases h7 : 7∣n
  swap
  · exact ⟨7,by decide,by decide,h7,by decide⟩
  by_cases h11 : 11∣n
  swap
  · exact ⟨11,by decide,by decide,h11,by decide⟩
  by_cases h13 : 13∣n
  swap
  · exact ⟨13,by decide,by decide,h13,by decide⟩
  by_cases h17 : 17∣n
  swap
  · exact ⟨17,by decide,by decide,h17,by decide⟩
  by_cases h19 : 19∣n
  swap
  · exact ⟨19,by decide,by decide,h19,by decide⟩
  by_cases h23 : 23∣n
  swap
  · exact ⟨23,by decide,by decide,h23,by decide⟩
  have prod15 : 15 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 3 5) h3 h5
  have prod105 : 105 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 15 7) prod15 h7
  have prod1155 : 1155 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 105 11) prod105 h11
  have prod15015 : 15015 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 1155 13) prod1155 h13
  have prod255255 : 255255 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 15015 17) prod15015 h17
  have prod4849845 : 4849845 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 255255 19) prod255255 h19
  have prod111546435 : 111546435 ∣ n := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 4849845 23) prod4849845 h23
  exact False.elim ((Nat.not_le_of_gt (by decide : 60540480 < 111546435)) ((Nat.le_of_dvd hn prod111546435).trans hb))

theorem prefix_rep {n : ℕ} (hn : Record n) (hb : n≤60540480) : Values prefixSlots n (tau n) := by
  obtain ⟨p,hp,hp2,miss,hple⟩ := missing_small_prime hn.1 hb
  have primes : ∀ s ∈ prefixSlots, s.1.Prime := by
    intro s hs
    exact of_decide_eq_true (List.all_eq_true.mp (by decide : prefixSlots.all (fun s => decide s.1.Prime)=true) s hs)
  apply values_of_factors _ n hn.1 primes
  · intro q hq
    have hqprime := Nat.prime_of_mem_primeFactors hq
    have hsmall := prime_bound hn hp hp2 miss hqprime (Nat.dvd_of_mem_primeFactors hq)
    have bound : q≤46 := by omega
    interval_cases q <;> first | decide | norm_num at hqprime
  · intro s hs
    have hr := of_decide_eq_true (List.all_eq_true.mp
      (by decide : prefixSlots.all (fun a => decide (60540480<a.1^(a.2+1)))=true) s hs)
    by_contra! h
    have ord : s.1^(n.factorization s.1) ≤ n := Nat.ordProj_le s.1 (by have := hn.1; omega)
    have le : s.1^(s.2+1) ≤ s.1^(n.factorization s.1) :=
      Nat.pow_le_pow_right (primes s hs).pos (by omega)
    exact Nat.not_lt_of_ge (le.trans (ord.trans hb)) hr

private def prefixFront2 : Table :=
  (.node (8192,14) (.node (64,7) (.node (8,4) (.node (2,2) (.node (1,1) .empty .empty) (.node (4,3) .empty .empty)) (.node (32,6) (.node (16,5) .empty .empty) .empty)) (.node (1024,11) (.node (256,9) (.node (128,8) .empty .empty) (.node (512,10) .empty .empty)) (.node (4096,13) (.node (2048,12) .empty .empty) .empty))) (.node (1048576,21) (.node (131072,18) (.node (32768,16) (.node (16384,15) .empty .empty) (.node (65536,17) .empty .empty)) (.node (524288,20) (.node (262144,19) .empty .empty) .empty)) (.node (8388608,24) (.node (4194304,23) (.node (2097152,22) .empty .empty) .empty) (.node (33554432,26) (.node (16777216,25) .empty .empty) .empty))))

set_option maxRecDepth 8192 in
private theorem prefixStage2 : stageOK 60540480 2 25 oneRow prefixFront2 = true := by decide +kernel

private theorem prefixCoverage2 : Covers 60540480 [(2,25)] prefixFront2 :=
  covers_cons (by decide) (covers_nil 60540480) prefixStage2

private def prefixFront3 : Table :=
  (.node (20736,45) (.node (216,16) (.node (18,6) (.node (4,3) (.node (2,2) (.node (1,1) .empty .empty) (.node (3,2) .empty .empty)) (.node (8,4) (.node (6,4) .empty .empty) (.node (12,6) .empty .empty))) (.node (72,12) (.node (36,9) (.node (24,8) .empty .empty) (.node (48,10) .empty .empty)) (.node (108,12) (.node (96,12) .empty .empty) (.node (144,15) .empty .empty)))) (.node (2592,30) (.node (864,24) (.node (432,20) (.node (288,18) .empty .empty) (.node (576,21) .empty .empty)) (.node (1296,25) (.node (1152,24) .empty .empty) (.node (1728,28) .empty .empty))) (.node (7776,36) (.node (5184,35) (.node (3456,32) .empty .empty) (.node (6912,36) .empty .empty)) (.node (13824,40) (.node (10368,40) .empty .empty) (.node (15552,42) .empty .empty))))) (.node (1492992,84) (.node (186624,63) (.node (82944,55) (.node (41472,50) (.node (31104,48) .empty .empty) (.node (62208,54) .empty .empty)) (.node (124416,60) (.node (93312,56) .empty .empty) (.node (165888,60) .empty .empty))) (.node (559872,72) (.node (373248,70) (.node (248832,66) .empty .empty) (.node (497664,72) .empty .empty)) (.node (995328,78) (.node (746496,77) .empty .empty) (.node (1119744,80) .empty .empty)))) (.node (11943936,105) (.node (4478976,96) (.node (2239488,88) (.node (1990656,84) .empty .empty) (.node (2985984,91) .empty .empty)) (.node (6718464,99) (.node (5971968,98) .empty .empty) (.node (8957952,104) .empty .empty))) (.node (26873856,117) (.node (17915904,112) (.node (13436928,108) .empty .empty) (.node (23887872,112) .empty .empty)) (.node (40310784,120) (.node (35831808,120) .empty .empty) (.node (53747712,126) .empty .empty))))))

set_option maxRecDepth 8192 in
private theorem prefixStage3 : stageOK 60540480 3 16 prefixFront2 prefixFront3 = true := by decide +kernel

private theorem prefixCoverage3 : Covers 60540480 [(3,16),(2,25)] prefixFront3 :=
  covers_cons (by decide) prefixCoverage2 prefixStage3

private def prefixFront5 : Table :=
  (.node (21600,72) (.node (240,20) (.node (24,8) (.node (8,4) (.node (3,2) (.node (2,2) (.node (1,1) .empty .empty) .empty) (.node (6,4) (.node (4,3) .empty .empty) .empty)) (.node (18,6) (.node (12,6) (.node (10,4) .empty .empty) .empty) (.node (20,6) .empty .empty))) (.node (90,12) (.node (48,10) (.node (36,9) (.node (30,8) .empty .empty) .empty) (.node (72,12) (.node (60,12) .empty .empty) .empty)) (.node (120,16) (.node (108,12) (.node (96,12) .empty .empty) .empty) (.node (180,18) .empty .empty)))) (.node (3600,45) (.node (1080,32) (.node (540,24) (.node (480,24) (.node (360,24) .empty .empty) .empty) (.node (720,30) (.node (600,24) .empty .empty) .empty)) (.node (2160,40) (.node (1800,36) (.node (1440,36) .empty .empty) .empty) (.node (2880,42) .empty .empty))) (.node (8640,56) (.node (5760,48) (.node (5400,48) (.node (4320,48) .empty .empty) .empty) (.node (7200,54) (.node (6480,50) .empty .empty) .empty)) (.node (14400,63) (.node (12960,60) (.node (10800,60) .empty .empty) .empty) (.node (17280,64) .empty .empty))))) (.node (1296000,160) (.node (259200,120) (.node (108000,96) (.node (43200,84) (.node (32400,75) (.node (28800,72) .empty .empty) .empty) (.node (86400,96) (.node (64800,90) .empty .empty) .empty)) (.node (194400,108) (.node (172800,108) (.node (129600,105) .empty .empty) .empty) (.node (216000,112) .empty .empty))) (.node (648000,140) (.node (388800,126) (.node (345600,120) (.node (324000,120) .empty .empty) .empty) (.node (518400,135) (.node (432000,128) .empty .empty) .empty)) (.node (972000,144) (.node (864000,144) (.node (777600,144) .empty .empty) .empty) (.node (1036800,150) .empty .empty)))) (.node (11664000,224) (.node (3888000,192) (.node (2332800,168) (.node (1944000,168) (.node (1555200,162) .empty .empty) .empty) (.node (3110400,180) (.node (2592000,180) .empty .empty) .empty)) (.node (7776000,216) (.node (6480000,200) (.node (5184000,200) .empty .empty) .empty) (.node (10368000,220) .empty .empty))) (.node (23328000,252) (.node (19440000,240) (.node (15552000,240) (.node (12960000,225) .empty .empty) .empty) (.node (20736000,240) .empty .empty)) (.node (46656000,280) (.node (38880000,270) (.node (31104000,264) .empty .empty) .empty) (.node (58320000,280) .empty .empty))))))

set_option maxRecDepth 8192 in
private theorem prefixStage5 : stageOK 60540480 5 11 prefixFront3 prefixFront5 = true := by decide +kernel

private theorem prefixCoverage5 : Covers 60540480 [(5,11),(3,16),(2,25)] prefixFront5 :=
  covers_cons (by decide) prefixCoverage3 prefixStage5

private def prefixFront7 : Table :=
  (.node (37800,96) (.node (420,24) (.node (48,10) (.node (10,4) (.node (4,3) (.node (2,2) (.node (1,1) .empty .empty) (.node (3,2) .empty .empty)) (.node (8,4) (.node (6,4) .empty .empty) .empty)) (.node (24,8) (.node (18,6) (.node (12,6) .empty .empty) (.node (20,6) .empty .empty)) (.node (36,9) (.node (30,8) .empty .empty) .empty))) (.node (120,16) (.node (90,12) (.node (72,12) (.node (60,12) .empty .empty) (.node (84,12) .empty .empty)) (.node (108,12) (.node (96,12) .empty .empty) .empty)) (.node (240,20) (.node (180,18) (.node (168,16) .empty .empty) .empty) (.node (360,24) (.node (336,20) .empty .empty) .empty)))) (.node (2520,48) (.node (720,30) (.node (600,24) (.node (504,24) (.node (480,24) .empty .empty) (.node (540,24) .empty .empty)) (.node (672,24) (.node (630,24) .empty .empty) .empty)) (.node (1440,36) (.node (1080,32) (.node (840,32) .empty .empty) (.node (1260,36) .empty .empty)) (.node (2160,40) (.node (1680,40) .empty .empty) .empty))) (.node (10080,72) (.node (4320,48) (.node (3780,48) (.node (3360,48) .empty .empty) (.node (4200,48) .empty .empty)) (.node (7560,64) (.node (5040,60) .empty .empty) .empty)) (.node (20160,84) (.node (15120,80) (.node (12600,72) .empty .empty) .empty) (.node (30240,96) (.node (25200,90) .empty .empty) .empty))))) (.node (1814400,240) (.node (423360,168) (.node (100800,126) (.node (60480,112) (.node (45360,100) (.node (40320,96) .empty .empty) (.node (50400,108) .empty .empty)) (.node (90720,120) (.node (75600,120) .empty .empty) .empty)) (.node (211680,144) (.node (151200,144) (.node (120960,128) .empty .empty) (.node (201600,144) .empty .empty)) (.node (302400,168) (.node (226800,150) .empty .empty) .empty))) (.node (1058400,216) (.node (756000,192) (.node (529200,180) (.node (453600,180) .empty .empty) (.node (604800,192) .empty .empty)) (.node (907200,210) (.node (846720,192) .empty .empty) .empty)) (.node (1411200,216) (.node (1360800,216) (.node (1209600,216) .empty .empty) .empty) (.node (1587600,225) (.node (1512000,224) .empty .empty) .empty)))) (.node (10584000,336) (.node (5292000,288) (.node (3175200,270) (.node (2721600,252) (.node (2116800,252) .empty .empty) (.node (3024000,256) .empty .empty)) (.node (4233600,288) (.node (3628800,270) .empty .empty) .empty)) (.node (6350400,315) (.node (6048000,288) (.node (5443200,288) .empty .empty) .empty) (.node (9525600,324) (.node (8467200,324) .empty .empty) .empty))) (.node (25401600,405) (.node (18144000,360) (.node (15876000,360) (.node (12700800,360) .empty .empty) (.node (16934400,360) .empty .empty)) (.node (21168000,384) (.node (19051200,378) .empty .empty) .empty)) (.node (42336000,432) (.node (38102400,432) (.node (31752000,420) .empty .empty) .empty) (.node (50803200,450) (.node (47628000,432) .empty .empty) .empty))))))

set_option maxRecDepth 8192 in
private theorem prefixStage7 : stageOK 60540480 7 9 prefixFront5 prefixFront7 = true := by decide +kernel

private theorem prefixCoverage7 : Covers 60540480 [(7,9),(5,11),(3,16),(2,25)] prefixFront7 :=
  covers_cons (by decide) prefixCoverage5 prefixStage7

private def prefixFront11 : Table :=
  (.node (20160,84) (.node (504,24) (.node (60,12) (.node (12,6) (.node (4,3) (.node (2,2) (.node (1,1) .empty .empty) (.node (3,2) .empty .empty)) (.node (8,4) (.node (6,4) .empty .empty) (.node (10,4) .empty .empty))) (.node (30,8) (.node (20,6) (.node (18,6) .empty .empty) (.node (24,8) .empty .empty)) (.node (48,10) (.node (36,9) .empty .empty) .empty))) (.node (168,16) (.node (96,12) (.node (84,12) (.node (72,12) .empty .empty) (.node (90,12) .empty .empty)) (.node (120,16) (.node (108,12) .empty .empty) .empty)) (.node (360,24) (.node (240,20) (.node (180,18) .empty .empty) (.node (336,20) .empty .empty)) (.node (480,24) (.node (420,24) .empty .empty) .empty)))) (.node (3360,48) (.node (840,32) (.node (660,24) (.node (600,24) (.node (540,24) .empty .empty) (.node (630,24) .empty .empty)) (.node (720,30) (.node (672,24) .empty .empty) .empty)) (.node (1680,40) (.node (1260,36) (.node (1080,32) .empty .empty) (.node (1440,36) .empty .empty)) (.node (2520,48) (.node (2160,40) .empty .empty) .empty))) (.node (7560,64) (.node (4320,48) (.node (3960,48) (.node (3780,48) .empty .empty) (.node (4200,48) .empty .empty)) (.node (5040,60) (.node (4620,48) .empty .empty) .empty)) (.node (13860,72) (.node (10080,72) (.node (9240,64) .empty .empty) (.node (12600,72) .empty .empty)) (.node (18480,80) (.node (15120,80) .empty .empty) .empty))))) (.node (1330560,256) (.node (138600,144) (.node (41580,96) (.node (36960,96) (.node (27720,96) (.node (25200,90) .empty .empty) (.node (30240,96) .empty .empty)) (.node (40320,96) (.node (37800,96) .empty .empty) .empty)) (.node (75600,120) (.node (50400,108) (.node (45360,100) .empty .empty) (.node (55440,120) .empty .empty)) (.node (110880,144) (.node (83160,128) .empty .empty) .empty))) (.node (443520,192) (.node (277200,180) (.node (166320,160) (.node (151200,144) .empty .empty) (.node (221760,168) .empty .empty)) (.node (415800,192) (.node (332640,192) .empty .empty) .empty)) (.node (831600,240) (.node (554400,216) (.node (498960,200) .empty .empty) (.node (665280,224) .empty .empty)) (.node (1108800,252) (.node (997920,240) .empty .empty) .empty)))) (.node (13305600,432) (.node (4989600,360) (.node (2494800,300) (.node (2217600,288) (.node (1663200,288) .empty .empty) (.node (2328480,288) .empty .empty)) (.node (4656960,336) (.node (3326400,336) .empty .empty) .empty)) (.node (9313920,384) (.node (6652800,384) (.node (5821200,360) .empty .empty) (.node (8316000,384) .empty .empty)) (.node (11642400,432) (.node (9979200,420) .empty .empty) .empty))) (.node (29937600,504) (.node (17463600,450) (.node (15523200,432) (.node (14968800,432) .empty .empty) (.node (16632000,448) .empty .empty)) (.node (23284800,504) (.node (19958400,480) .empty .empty) .empty)) (.node (46569600,576) (.node (34927200,540) (.node (33264000,512) .empty .empty) (.node (39916800,540) .empty .empty)) (.node (59875200,576) (.node (58212000,576) .empty .empty) .empty))))))

set_option maxRecDepth 8192 in
private theorem prefixStage11 : stageOK 60540480 11 7 prefixFront7 prefixFront11 = true := by decide +kernel

private theorem prefixCoverage11 : Covers 60540480 [(11,7),(7,9),(5,11),(3,16),(2,25)] prefixFront11 :=
  covers_cons (by decide) prefixCoverage7 prefixStage11

private def prefixFront13 : Table :=
  (.node (37800,96) (.node (630,24) (.node (72,12) (.node (12,6) (.node (4,3) (.node (2,2) (.node (1,1) .empty .empty) (.node (3,2) .empty .empty)) (.node (8,4) (.node (6,4) .empty .empty) (.node (10,4) .empty .empty))) (.node (30,8) (.node (20,6) (.node (18,6) .empty .empty) (.node (24,8) .empty .empty)) (.node (48,10) (.node (36,9) .empty .empty) (.node (60,12) .empty .empty)))) (.node (240,20) (.node (108,12) (.node (90,12) (.node (84,12) .empty .empty) (.node (96,12) .empty .empty)) (.node (168,16) (.node (120,16) .empty .empty) (.node (180,18) .empty .empty))) (.node (480,24) (.node (360,24) (.node (336,20) .empty .empty) (.node (420,24) .empty .empty)) (.node (540,24) (.node (504,24) .empty .empty) (.node (600,24) .empty .empty))))) (.node (4620,48) (.node (1680,40) (.node (840,32) (.node (672,24) (.node (660,24) .empty .empty) (.node (720,30) .empty .empty)) (.node (1260,36) (.node (1080,32) .empty .empty) (.node (1440,36) .empty .empty))) (.node (3780,48) (.node (2520,48) (.node (2160,40) .empty .empty) (.node (3360,48) .empty .empty)) (.node (4200,48) (.node (3960,48) .empty .empty) (.node (4320,48) .empty .empty)))) (.node (15120,80) (.node (9240,64) (.node (5040,60) (.node (4680,48) .empty .empty) (.node (7560,64) .empty .empty)) (.node (12600,72) (.node (10080,72) .empty .empty) (.node (13860,72) .empty .empty))) (.node (27720,96) (.node (20160,84) (.node (18480,80) .empty .empty) (.node (25200,90) .empty .empty)) (.node (32760,96) (.node (30240,96) .empty .empty) (.node (36960,96) .empty .empty)))))) (.node (665280,224) (.node (166320,160) (.node (75600,120) (.node (45360,100) (.node (41580,96) (.node (40320,96) .empty .empty) (.node (43680,96) .empty .empty)) (.node (55440,120) (.node (50400,108) .empty .empty) (.node (65520,120) .empty .empty))) (.node (131040,144) (.node (98280,128) (.node (83160,128) .empty .empty) (.node (110880,144) .empty .empty)) (.node (151200,144) (.node (138600,144) .empty .empty) (.node (163800,144) .empty .empty)))) (.node (393120,192) (.node (277200,180) (.node (221760,168) (.node (196560,160) .empty .empty) (.node (262080,168) .empty .empty)) (.node (332640,192) (.node (327600,180) .empty .empty) (.node (360360,192) .empty .empty))) (.node (491400,192) (.node (443520,192) (.node (415800,192) .empty .empty) (.node (480480,192) .empty .empty)) (.node (554400,216) (.node (498960,200) .empty .empty) (.node (655200,216) .empty .empty))))) (.node (5405400,384) (.node (1663200,288) (.node (997920,240) (.node (831600,240) (.node (720720,240) .empty .empty) (.node (982800,240) .empty .empty)) (.node (1330560,256) (.node (1081080,256) .empty .empty) (.node (1441440,288) .empty .empty))) (.node (2882880,336) (.node (1965600,288) (.node (1801800,288) .empty .empty) (.node (2162160,320) .empty .empty)) (.node (3603600,360) (.node (3326400,336) .empty .empty) (.node (4324320,384) .empty .empty)))) (.node (17297280,512) (.node (8648640,448) (.node (6486480,400) (.node (5765760,384) .empty .empty) (.node (7207200,432) .empty .empty)) (.node (12972960,480) (.node (10810800,480) .empty .empty) (.node (14414400,504) .empty .empty))) (.node (32432400,600) (.node (28828800,576) (.node (21621600,576) .empty .empty) (.node (30270240,576) .empty .empty)) (.node (60540480,672) (.node (43243200,672) .empty .empty) .empty))))))

set_option maxRecDepth 8192 in
private theorem prefixStage13 : stageOK 60540480 13 6 prefixFront11 prefixFront13 = true := by decide +kernel

private theorem prefixCoverage13 : Covers 60540480 [(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixFront13 :=
  covers_cons (by decide) prefixCoverage11 prefixStage13

private def prefixFront17 : Table :=
  (.node (65520,120) (.node (840,32) (.node (90,12) (.node (18,6) (.node (6,4) (.node (3,2) (.node (2,2) (.node (1,1) .empty .empty) .empty) (.node (4,3) .empty .empty)) (.node (10,4) (.node (8,4) .empty .empty) (.node (12,6) .empty .empty))) (.node (48,10) (.node (30,8) (.node (24,8) (.node (20,6) .empty .empty) .empty) (.node (36,9) .empty .empty)) (.node (72,12) (.node (60,12) .empty .empty) (.node (84,12) .empty .empty)))) (.node (420,24) (.node (180,18) (.node (120,16) (.node (108,12) (.node (96,12) .empty .empty) .empty) (.node (168,16) .empty .empty)) (.node (336,20) (.node (240,20) .empty .empty) (.node (360,24) .empty .empty))) (.node (630,24) (.node (540,24) (.node (504,24) (.node (480,24) .empty .empty) .empty) (.node (600,24) .empty .empty)) (.node (672,24) (.node (660,24) .empty .empty) (.node (720,30) .empty .empty))))) (.node (12600,72) (.node (3960,48) (.node (2160,40) (.node (1440,36) (.node (1260,36) (.node (1080,32) .empty .empty) .empty) (.node (1680,40) .empty .empty)) (.node (3360,48) (.node (2520,48) .empty .empty) (.node (3780,48) .empty .empty))) (.node (5040,60) (.node (4620,48) (.node (4320,48) (.node (4200,48) .empty .empty) .empty) (.node (4680,48) .empty .empty)) (.node (9240,64) (.node (7560,64) .empty .empty) (.node (10080,72) .empty .empty)))) (.node (36960,96) (.node (25200,90) (.node (18480,80) (.node (15120,80) (.node (13860,72) .empty .empty) .empty) (.node (20160,84) .empty .empty)) (.node (30240,96) (.node (27720,96) .empty .empty) (.node (32760,96) .empty .empty))) (.node (43680,96) (.node (41580,96) (.node (40320,96) (.node (37800,96) .empty .empty) .empty) (.node (42840,96) .empty .empty)) (.node (50400,108) (.node (45360,100) .empty .empty) (.node (55440,120) .empty .empty)))))) (.node (1663200,288) (.node (415800,192) (.node (166320,160) (.node (131040,144) (.node (98280,128) (.node (83160,128) (.node (75600,120) .empty .empty) .empty) (.node (110880,144) .empty .empty)) (.node (151200,144) (.node (138600,144) .empty .empty) (.node (163800,144) .empty .empty))) (.node (327600,180) (.node (262080,168) (.node (221760,168) (.node (196560,160) .empty .empty) .empty) (.node (277200,180) .empty .empty)) (.node (360360,192) (.node (332640,192) .empty .empty) (.node (393120,192) .empty .empty)))) (.node (720720,240) (.node (498960,200) (.node (480480,192) (.node (471240,192) (.node (443520,192) .empty .empty) .empty) (.node (491400,192) .empty .empty)) (.node (655200,216) (.node (554400,216) .empty .empty) (.node (665280,224) .empty .empty))) (.node (1081080,256) (.node (982800,240) (.node (942480,240) (.node (831600,240) .empty .empty) .empty) (.node (997920,240) .empty .empty)) (.node (1413720,256) (.node (1330560,256) .empty .empty) (.node (1441440,288) .empty .empty))))) (.node (12252240,480) (.node (4324320,384) (.node (2827440,320) (.node (1965600,288) (.node (1884960,288) (.node (1801800,288) .empty .empty) .empty) (.node (2162160,320) .empty .empty)) (.node (3326400,336) (.node (2882880,336) .empty .empty) (.node (3603600,360) .empty .empty))) (.node (6486480,400) (.node (5765760,384) (.node (5654880,384) (.node (5405400,384) .empty .empty) .empty) (.node (6126120,384) .empty .empty)) (.node (8648640,448) (.node (7207200,432) .empty .empty) (.node (10810800,480) .empty .empty)))) (.node (28828800,576) (.node (18378360,512) (.node (14414400,504) (.node (14137200,480) (.node (12972960,480) .empty .empty) .empty) (.node (17297280,512) .empty .empty)) (.node (24504480,576) (.node (21621600,576) .empty .empty) (.node (28274400,576) .empty .empty))) (.node (43243200,672) (.node (32432400,600) (.node (30630600,576) (.node (30270240,576) .empty .empty) .empty) (.node (36756720,640) .empty .empty)) (.node (56548800,672) (.node (49008960,672) .empty .empty) (.node (60540480,672) .empty .empty)))))))

set_option maxRecDepth 8192 in
private theorem prefixStage17 : stageOK 60540480 17 6 prefixFront13 prefixFront17 = true := by decide +kernel

private theorem prefixCoverage17 : Covers 60540480 [(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixFront17 :=
  covers_cons (by decide) prefixCoverage13 prefixStage17

set_option maxRecDepth 8192 in
private theorem prefixStage19 : stageOK 60540480 19 6 prefixFront17 prefixData.table = true := by decide +kernel

private theorem prefixCoverage19 : Covers 60540480 [(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage17 prefixStage19

set_option maxRecDepth 8192 in
private theorem prefixStage23 : stageOK 60540480 23 5 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage23 : Covers 60540480 [(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage19 prefixStage23

set_option maxRecDepth 8192 in
private theorem prefixStage29 : stageOK 60540480 29 5 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage29 : Covers 60540480 [(29,5),(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage23 prefixStage29

set_option maxRecDepth 8192 in
private theorem prefixStage31 : stageOK 60540480 31 5 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage31 : Covers 60540480 [(31,5),(29,5),(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage29 prefixStage31

set_option maxRecDepth 8192 in
private theorem prefixStage37 : stageOK 60540480 37 4 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage37 : Covers 60540480 [(37,4),(31,5),(29,5),(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage31 prefixStage37

set_option maxRecDepth 8192 in
private theorem prefixStage41 : stageOK 60540480 41 4 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage41 : Covers 60540480 [(41,4),(37,4),(31,5),(29,5),(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage37 prefixStage41

set_option maxRecDepth 8192 in
private theorem prefixStage43 : stageOK 60540480 43 4 prefixData.table prefixData.table = true := by decide +kernel

private theorem prefixCoverage43 : Covers 60540480 [(43,4),(41,4),(37,4),(31,5),(29,5),(23,5),(19,6),(17,6),(13,6),(11,7),(7,9),(5,11),(3,16),(2,25)] prefixData.table :=
  covers_cons (by decide) prefixCoverage41 prefixStage43

theorem prefix_record_row {n : ℕ} (hn : Record n) (hb : n≤60540480) :
    (n,tau n) ∈ prefixData.table.rows :=
  covered_record hn (prefix_rep hn hb) hb prefixCoverage43 (CertifiedTable.correct prefixData_ok)

set_option maxRecDepth 8192 in
private theorem roster : (prefixData.table.rows.map Prod.fst).toFinset = prefixNumbers.toFinset := by decide +kernel

set_option maxRecDepth 8192 in
private theorem order_checked : prefixData.table.rows.all (fun a =>
    decide (a.1≤60540480) && prefixData.table.rows.all (fun b =>
      decide (a.1≤b.1 → a.2≤b.2))) = true := by decide +kernel

theorem prefix_iff {n : ℕ} (hb : n≤60540480) : Record n ↔ n∈prefixNumbers := by
  constructor
  · intro hn
    have h : n∈(prefixData.table.rows.map Prod.fst).toFinset := by
      apply List.mem_toFinset.mpr
      exact List.mem_map.mpr ⟨(n,tau n),prefix_record_row hn hb,rfl⟩
    rw [roster] at h
    simpa using h
  · intro hlisted
    have h : n∈(prefixData.table.rows.map Prod.fst).toFinset := by rw [roster]; simpa
    obtain ⟨row,hrow,heq⟩ := List.mem_map.mp (List.mem_toFinset.mp h)
    obtain ⟨nr,d⟩ := row
    change nr=n at heq
    subst nr
    have corr := CertifiedTable.correct prefixData_ok _ hrow
    refine ⟨corr.1,?_⟩
    intro j hj hjn
    by_contra! hd
    let S := {k : ℕ | 1≤k ∧ tau n<tau k}
    have hjS : j∈S := ⟨hj,hd⟩
    let m := sInf S
    have hm : m∈S := Nat.sInf_mem ⟨j,hjS⟩
    have hmj : m≤j := Nat.sInf_le hjS
    have hr : Record m := by
      refine ⟨hm.1,?_⟩
      intro k hk hkm
      by_contra! high
      have hkn := (show tau n<tau m from hm.2).trans high
      exact (Nat.not_le_of_lt hkm) (Nat.sInf_le (show k∈S from ⟨hk,hkn⟩))
    have hmr := prefix_record_row hr (by omega)
    have checks := List.all_eq_true.mp order_checked _ hmr
    simp only [Bool.and_eq_true] at checks
    have cmp := of_decide_eq_true (List.all_eq_true.mp checks.2 _ hrow)
    have hd' : tau m≤d := cmp (by change m≤n; omega)
    have hstrict : tau n<tau m := hm.2
    change 0<n ∧ tau n=d at corr
    omega

end Conjectures.LargeRecords
