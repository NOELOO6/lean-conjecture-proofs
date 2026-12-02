module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c32 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196912640=1100210697 :=
  positive_midpoint (a:=25193472000) (b:=25196912640) (c:=25200599040) (lo:=1100066935) (mid:=1100210697) (hi:=1100364680) (u:=143762) (v:=153983) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195315200=1100143992 :=
  positive_midpoint (a:=25193472000) (b:=25195315200) (c:=25196912640) (lo:=1100066935) (mid:=1100143992) (hi:=1100210697) (u:=77057) (v:=66705) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194332160=1100102955 :=
  positive_midpoint (a:=25193472000) (b:=25194332160) (c:=25195315200) (lo:=1100066935) (mid:=1100102955) (hi:=1100143992) (u:=36020) (v:=41037) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25193963520=1100087560 :=
  positive_midpoint (a:=25193472000) (b:=25193963520) (c:=25194332160) (lo:=1100066935) (mid:=1100087560) (hi:=1100102955) (u:=20625) (v:=15395) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25193717760=1100077252 :=
  positive_midpoint (a:=25193472000) (b:=25193717760) (c:=25193963520) (lo:=1100066935) (mid:=1100077252) (hi:=1100087560) (u:=10317) (v:=10308) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25193594880=1100072118 :=
  positive_midpoint (a:=25193472000) (b:=25193594880) (c:=25193717760) (lo:=1100066935) (mid:=1100072118) (hi:=1100077252) (u:=5183) (v:=5134) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25193840640=1100082341 :=
  positive_midpoint (a:=25193717760) (b:=25193840640) (c:=25193963520) (lo:=1100077252) (mid:=1100082341) (hi:=1100087560) (u:=5089) (v:=5219) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194086400=1100092712 :=
  positive_midpoint (a:=25193963520) (b:=25194086400) (c:=25194332160) (lo:=1100087560) (mid:=1100092712) (hi:=1100102955) (u:=5152) (v:=10243) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194057226=1100091479 :=
  positive_midpoint (a:=25193963520) (b:=25194057226) (c:=25194086400) (lo:=1100087560) (mid:=1100091479) (hi:=1100092712) (u:=3919) (v:=1233) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194209280=1100097909 :=
  positive_midpoint (a:=25194086400) (b:=25194209280) (c:=25194332160) (lo:=1100092712) (mid:=1100097909) (hi:=1100102955) (u:=5197) (v:=5046) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194823680=1100123511 :=
  positive_midpoint (a:=25194332160) (b:=25194823680) (c:=25195315200) (lo:=1100102955) (mid:=1100123511) (hi:=1100143992) (u:=20556) (v:=20481) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194577920=1100113241 :=
  positive_midpoint (a:=25194332160) (b:=25194577920) (c:=25194823680) (lo:=1100102955) (mid:=1100113241) (hi:=1100123511) (u:=10286) (v:=10270) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194455040=1100108086 :=
  positive_midpoint (a:=25194332160) (b:=25194455040) (c:=25194577920) (lo:=1100102955) (mid:=1100108086) (hi:=1100113241) (u:=5131) (v:=5155) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194700800=1100118367 :=
  positive_midpoint (a:=25194577920) (b:=25194700800) (c:=25194823680) (lo:=1100113241) (mid:=1100118367) (hi:=1100123511) (u:=5126) (v:=5144) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195069440=1100133688 :=
  positive_midpoint (a:=25194823680) (b:=25195069440) (c:=25195315200) (lo:=1100123511) (mid:=1100133688) (hi:=1100143992) (u:=10177) (v:=10304) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25194946560=1100128626 :=
  positive_midpoint (a:=25194823680) (b:=25194946560) (c:=25195069440) (lo:=1100123511) (mid:=1100128626) (hi:=1100133688) (u:=5115) (v:=5062) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195192320=1100138856 :=
  positive_midpoint (a:=25195069440) (b:=25195192320) (c:=25195315200) (lo:=1100133688) (mid:=1100138856) (hi:=1100143992) (u:=5168) (v:=5136) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196175360=1100179910 :=
  positive_midpoint (a:=25195315200) (b:=25196175360) (c:=25196912640) (lo:=1100143992) (mid:=1100179910) (hi:=1100210697) (u:=35918) (v:=30787) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195806720=1100164507 :=
  positive_midpoint (a:=25195315200) (b:=25195806720) (c:=25196175360) (lo:=1100143992) (mid:=1100164507) (hi:=1100179910) (u:=20515) (v:=15403) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195560960=1100154111 :=
  positive_midpoint (a:=25195315200) (b:=25195560960) (c:=25195806720) (lo:=1100143992) (mid:=1100154111) (hi:=1100164507) (u:=10119) (v:=10396) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195438080=1100149013 :=
  positive_midpoint (a:=25195315200) (b:=25195438080) (c:=25195560960) (lo:=1100143992) (mid:=1100149013) (hi:=1100154111) (u:=5021) (v:=5098) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195683840=1100159367 :=
  positive_midpoint (a:=25195560960) (b:=25195683840) (c:=25195806720) (lo:=1100154111) (mid:=1100159367) (hi:=1100164507) (u:=5256) (v:=5140) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196052480=1100174817 :=
  positive_midpoint (a:=25195806720) (b:=25196052480) (c:=25196175360) (lo:=1100164507) (mid:=1100174817) (hi:=1100179910) (u:=10310) (v:=5093) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25195929600=1100169660 :=
  positive_midpoint (a:=25195806720) (b:=25195929600) (c:=25196052480) (lo:=1100164507) (mid:=1100169660) (hi:=1100174817) (u:=5153) (v:=5157) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196088560=1100176320 :=
  positive_midpoint (a:=25196052480) (b:=25196088560) (c:=25196175360) (lo:=1100174817) (mid:=1100176320) (hi:=1100179910) (u:=1503) (v:=3590) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196469471=1100192151 :=
  positive_midpoint (a:=25196175360) (b:=25196469471) (c:=25196912640) (lo:=1100179910) (mid:=1100192151) (hi:=1100210697) (u:=12241) (v:=18546) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196342499=1100186811 :=
  positive_midpoint (a:=25196175360) (b:=25196342499) (c:=25196469471) (lo:=1100179910) (mid:=1100186811) (hi:=1100192151) (u:=6901) (v:=5340) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196298240=1100184932 :=
  positive_midpoint (a:=25196175360) (b:=25196298240) (c:=25196342499) (lo:=1100179910) (mid:=1100184932) (hi:=1100186811) (u:=5022) (v:=1879) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196421120=1100190092 :=
  positive_midpoint (a:=25196342499) (b:=25196421120) (c:=25196469471) (lo:=1100186811) (mid:=1100190092) (hi:=1100192151) (u:=3281) (v:=2059) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196666880=1100200482 :=
  positive_midpoint (a:=25196469471) (b:=25196666880) (c:=25196912640) (lo:=1100192151) (mid:=1100200482) (hi:=1100210697) (u:=8331) (v:=10215) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196544000=1100195334 :=
  positive_midpoint (a:=25196469471) (b:=25196544000) (c:=25196666880) (lo:=1100192151) (mid:=1100195334) (hi:=1100200482) (u:=3183) (v:=5148) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25196789760=1100205564 :=
  positive_midpoint (a:=25196666880) (b:=25196789760) (c:=25196912640) (lo:=1100200482) (mid:=1100205564) (hi:=1100210697) (u:=5082) (v:=5133) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198755840=1100287706 :=
  positive_midpoint (a:=25196912640) (b:=25198755840) (c:=25200599040) (lo:=1100210697) (mid:=1100287706) (hi:=1100364680) (u:=77009) (v:=76974) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197772800=1100246688 :=
  positive_midpoint (a:=25196912640) (b:=25197772800) (c:=25198755840) (lo:=1100210697) (mid:=1100246688) (hi:=1100287706) (u:=35991) (v:=41018) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197281280=1100226061 :=
  positive_midpoint (a:=25196912640) (b:=25197281280) (c:=25197772800) (lo:=1100210697) (mid:=1100226061) (hi:=1100246688) (u:=15364) (v:=20627) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197104349=1100218617 :=
  positive_midpoint (a:=25196912640) (b:=25197104349) (c:=25197281280) (lo:=1100210697) (mid:=1100218617) (hi:=1100226061) (u:=7920) (v:=7444) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197035520=1100215814 :=
  positive_midpoint (a:=25196912640) (b:=25197035520) (c:=25197104349) (lo:=1100210697) (mid:=1100215814) (hi:=1100218617) (u:=5117) (v:=2803) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197158400=1100220842 :=
  positive_midpoint (a:=25197104349) (b:=25197158400) (c:=25197281280) (lo:=1100218617) (mid:=1100220842) (hi:=1100226061) (u:=2225) (v:=5219) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197527040=1100236361 :=
  positive_midpoint (a:=25197281280) (b:=25197527040) (c:=25197772800) (lo:=1100226061) (mid:=1100236361) (hi:=1100246688) (u:=10300) (v:=10327) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197404160=1100231201 :=
  positive_midpoint (a:=25197281280) (b:=25197404160) (c:=25197527040) (lo:=1100226061) (mid:=1100231201) (hi:=1100236361) (u:=5140) (v:=5160) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197649920=1100241598 :=
  positive_midpoint (a:=25197527040) (b:=25197649920) (c:=25197772800) (lo:=1100236361) (mid:=1100241598) (hi:=1100246688) (u:=5237) (v:=5090) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198264320=1100267132 :=
  positive_midpoint (a:=25197772800) (b:=25198264320) (c:=25198755840) (lo:=1100246688) (mid:=1100267132) (hi:=1100287706) (u:=20444) (v:=20574) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198018560=1100256906 :=
  positive_midpoint (a:=25197772800) (b:=25198018560) (c:=25198264320) (lo:=1100246688) (mid:=1100256906) (hi:=1100267132) (u:=10218) (v:=10226) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25197895680=1100251846 :=
  positive_midpoint (a:=25197772800) (b:=25197895680) (c:=25198018560) (lo:=1100246688) (mid:=1100251846) (hi:=1100256906) (u:=5158) (v:=5060) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198141440=1100262080 :=
  positive_midpoint (a:=25198018560) (b:=25198141440) (c:=25198264320) (lo:=1100256906) (mid:=1100262080) (hi:=1100267132) (u:=5174) (v:=5052) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198510080=1100277380 :=
  positive_midpoint (a:=25198264320) (b:=25198510080) (c:=25198755840) (lo:=1100267132) (mid:=1100277380) (hi:=1100287706) (u:=10248) (v:=10326) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198387200=1100272239 :=
  positive_midpoint (a:=25198264320) (b:=25198387200) (c:=25198510080) (lo:=1100267132) (mid:=1100272239) (hi:=1100277380) (u:=5107) (v:=5141) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198632960=1100282521 :=
  positive_midpoint (a:=25198510080) (b:=25198632960) (c:=25198755840) (lo:=1100277380) (mid:=1100282521) (hi:=1100287706) (u:=5141) (v:=5185) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199616000=1100323539 :=
  positive_midpoint (a:=25198755840) (b:=25199616000) (c:=25200599040) (lo:=1100287706) (mid:=1100323539) (hi:=1100364680) (u:=35833) (v:=41141) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199247360=1100308282 :=
  positive_midpoint (a:=25198755840) (b:=25199247360) (c:=25199616000) (lo:=1100287706) (mid:=1100308282) (hi:=1100323539) (u:=20576) (v:=15257) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199001600=1100298023 :=
  positive_midpoint (a:=25198755840) (b:=25199001600) (c:=25199247360) (lo:=1100287706) (mid:=1100298023) (hi:=1100308282) (u:=10317) (v:=10259) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25198878720=1100292863 :=
  positive_midpoint (a:=25198755840) (b:=25198878720) (c:=25199001600) (lo:=1100287706) (mid:=1100292863) (hi:=1100298023) (u:=5157) (v:=5160) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199124480=1100303150 :=
  positive_midpoint (a:=25199001600) (b:=25199124480) (c:=25199247360) (lo:=1100298023) (mid:=1100303150) (hi:=1100308282) (u:=5127) (v:=5132) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199493120=1100318375 :=
  positive_midpoint (a:=25199247360) (b:=25199493120) (c:=25199616000) (lo:=1100308282) (mid:=1100318375) (hi:=1100323539) (u:=10093) (v:=5164) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199370240=1100313281 :=
  positive_midpoint (a:=25199247360) (b:=25199370240) (c:=25199493120) (lo:=1100308282) (mid:=1100313281) (hi:=1100318375) (u:=4999) (v:=5094) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199517178=1100319364 :=
  positive_midpoint (a:=25199493120) (b:=25199517178) (c:=25199616000) (lo:=1100318375) (mid:=1100319364) (hi:=1100323539) (u:=989) (v:=4175) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25200107520=1100344119 :=
  positive_midpoint (a:=25199616000) (b:=25200107520) (c:=25200599040) (lo:=1100323539) (mid:=1100344119) (hi:=1100364680) (u:=20580) (v:=20561) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199861760=1100333827 :=
  positive_midpoint (a:=25199616000) (b:=25199861760) (c:=25200107520) (lo:=1100323539) (mid:=1100333827) (hi:=1100344119) (u:=10288) (v:=10292) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199738880=1100328686 :=
  positive_midpoint (a:=25199616000) (b:=25199738880) (c:=25199861760) (lo:=1100323539) (mid:=1100328686) (hi:=1100333827) (u:=5147) (v:=5141) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25199984640=1100338982 :=
  positive_midpoint (a:=25199861760) (b:=25199984640) (c:=25200107520) (lo:=1100333827) (mid:=1100338982) (hi:=1100344119) (u:=5155) (v:=5137) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25200353280=1100354313 :=
  positive_midpoint (a:=25200107520) (b:=25200353280) (c:=25200599040) (lo:=1100344119) (mid:=1100354313) (hi:=1100364680) (u:=10194) (v:=10367) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25200230400=1100349248 :=
  positive_midpoint (a:=25200107520) (b:=25200230400) (c:=25200353280) (lo:=1100344119) (mid:=1100349248) (hi:=1100354313) (u:=5129) (v:=5065) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25200476160=1100359517 :=
  positive_midpoint (a:=25200353280) (b:=25200476160) (c:=25200599040) (lo:=1100354313) (mid:=1100359517) (hi:=1100364680) (u:=5204) (v:=5163) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank396919FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25194057225:ℕ).primeCounting=1100091479 := c5 h0 h1
theorem rank396887FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25196088559:ℕ).primeCounting=1100176320 := c23 h0 h1
theorem rank396883FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25196342498:ℕ).primeCounting=1100186811 := c26 h0 h1
theorem rank396881FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25196469470:ℕ).primeCounting=1100192151 := c28 h0 h1
theorem rank396871FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25197104348:ℕ).primeCounting=1100218617 := c34 h0 h1
theorem rank396833FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25199517177:ℕ).primeCounting=1100319364 := c55 h0 h1
end ConfirmedCensus25193472000To25696788480
