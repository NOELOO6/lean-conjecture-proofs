module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23683522560To24186839040Boundaries
import ConfirmedCensus23683522560To24186839040Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23683522560To24186839040
theorem c32 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686963200=1037085797 :=
  positive_midpoint (a:=23683522560) (b:=23686963200) (c:=23690403840) (lo:=1036941837) (mid:=1037085797) (hi:=1037229878) (u:=143960) (v:=144081) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685242880=1037013929 :=
  positive_midpoint (a:=23683522560) (b:=23685242880) (c:=23686963200) (lo:=1036941837) (mid:=1037013929) (hi:=1037085797) (u:=72092) (v:=71868) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684382720=1036977880 :=
  positive_midpoint (a:=23683522560) (b:=23684382720) (c:=23685242880) (lo:=1036941837) (mid:=1036977880) (hi:=1037013929) (u:=36043) (v:=36049) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23683891200=1036957333 :=
  positive_midpoint (a:=23683522560) (b:=23683891200) (c:=23684382720) (lo:=1036941837) (mid:=1036957333) (hi:=1036977880) (u:=15496) (v:=20547) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23683718155=1036950059 :=
  positive_midpoint (a:=23683522560) (b:=23683718155) (c:=23683891200) (lo:=1036941837) (mid:=1036950059) (hi:=1036957333) (u:=8222) (v:=7274) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23683645440=1036947017 :=
  positive_midpoint (a:=23683522560) (b:=23683645440) (c:=23683718155) (lo:=1036941837) (mid:=1036947017) (hi:=1036950059) (u:=5180) (v:=3042) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23683768320=1036952153 :=
  positive_midpoint (a:=23683718155) (b:=23683768320) (c:=23683891200) (lo:=1036950059) (mid:=1036952153) (hi:=1036957333) (u:=2094) (v:=5180) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684136960=1036967653 :=
  positive_midpoint (a:=23683891200) (b:=23684136960) (c:=23684382720) (lo:=1036957333) (mid:=1036967653) (hi:=1036977880) (u:=10320) (v:=10227) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684014080=1036962504 :=
  positive_midpoint (a:=23683891200) (b:=23684014080) (c:=23684136960) (lo:=1036957333) (mid:=1036962504) (hi:=1036967653) (u:=5171) (v:=5149) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684259840=1036972817 :=
  positive_midpoint (a:=23684136960) (b:=23684259840) (c:=23684382720) (lo:=1036967653) (mid:=1036972817) (hi:=1036977880) (u:=5164) (v:=5063) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684874240=1036998496 :=
  positive_midpoint (a:=23684382720) (b:=23684874240) (c:=23685242880) (lo:=1036977880) (mid:=1036998496) (hi:=1037013929) (u:=20616) (v:=15433) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684628480=1036988174 :=
  positive_midpoint (a:=23684382720) (b:=23684628480) (c:=23684874240) (lo:=1036977880) (mid:=1036988174) (hi:=1036998496) (u:=10294) (v:=10322) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684505600=1036983070 :=
  positive_midpoint (a:=23684382720) (b:=23684505600) (c:=23684628480) (lo:=1036977880) (mid:=1036983070) (hi:=1036988174) (u:=5190) (v:=5104) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684751360=1036993343 :=
  positive_midpoint (a:=23684628480) (b:=23684751360) (c:=23684874240) (lo:=1036988174) (mid:=1036993343) (hi:=1036998496) (u:=5169) (v:=5153) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684997120=1037003670 :=
  positive_midpoint (a:=23684874240) (b:=23684997120) (c:=23685242880) (lo:=1036998496) (mid:=1037003670) (hi:=1037013929) (u:=5174) (v:=10259) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23684952240=1037001791 :=
  positive_midpoint (a:=23684874240) (b:=23684952240) (c:=23684997120) (lo:=1036998496) (mid:=1037001791) (hi:=1037003670) (u:=3295) (v:=1879) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685120000=1037008800 :=
  positive_midpoint (a:=23684997120) (b:=23685120000) (c:=23685242880) (lo:=1037003670) (mid:=1037008800) (hi:=1037013929) (u:=5130) (v:=5129) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686103040=1037049897 :=
  positive_midpoint (a:=23685242880) (b:=23686103040) (c:=23686963200) (lo:=1037013929) (mid:=1037049897) (hi:=1037085797) (u:=35968) (v:=35900) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685611520=1037029390 :=
  positive_midpoint (a:=23685242880) (b:=23685611520) (c:=23686103040) (lo:=1037013929) (mid:=1037029390) (hi:=1037049897) (u:=15461) (v:=20507) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685365760=1037019089 :=
  positive_midpoint (a:=23685242880) (b:=23685365760) (c:=23685611520) (lo:=1037013929) (mid:=1037019089) (hi:=1037029390) (u:=5160) (v:=10301) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685288831=1037015854 :=
  positive_midpoint (a:=23685242880) (b:=23685288831) (c:=23685365760) (lo:=1037013929) (mid:=1037015854) (hi:=1037019089) (u:=1925) (v:=3235) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685488640=1037024257 :=
  positive_midpoint (a:=23685365760) (b:=23685488640) (c:=23685611520) (lo:=1037019089) (mid:=1037024257) (hi:=1037029390) (u:=5168) (v:=5133) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685857280=1037039705 :=
  positive_midpoint (a:=23685611520) (b:=23685857280) (c:=23686103040) (lo:=1037029390) (mid:=1037039705) (hi:=1037049897) (u:=10315) (v:=10192) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685734400=1037034562 :=
  positive_midpoint (a:=23685611520) (b:=23685734400) (c:=23685857280) (lo:=1037029390) (mid:=1037034562) (hi:=1037039705) (u:=5172) (v:=5143) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23685980160=1037044813 :=
  positive_midpoint (a:=23685857280) (b:=23685980160) (c:=23686103040) (lo:=1037039705) (mid:=1037044813) (hi:=1037049897) (u:=5108) (v:=5084) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686471680=1037065423 :=
  positive_midpoint (a:=23686103040) (b:=23686471680) (c:=23686963200) (lo:=1037049897) (mid:=1037065423) (hi:=1037085797) (u:=15526) (v:=20374) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686348800=1037060329 :=
  positive_midpoint (a:=23686103040) (b:=23686348800) (c:=23686471680) (lo:=1037049897) (mid:=1037060329) (hi:=1037065423) (u:=10432) (v:=5094) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686225920=1037055085 :=
  positive_midpoint (a:=23686103040) (b:=23686225920) (c:=23686348800) (lo:=1037049897) (mid:=1037055085) (hi:=1037060329) (u:=5188) (v:=5244) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686410870=1037062897 :=
  positive_midpoint (a:=23686348800) (b:=23686410870) (c:=23686471680) (lo:=1037060329) (mid:=1037062897) (hi:=1037065423) (u:=2568) (v:=2526) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686717440=1037075584 :=
  positive_midpoint (a:=23686471680) (b:=23686717440) (c:=23686963200) (lo:=1037065423) (mid:=1037075584) (hi:=1037085797) (u:=10161) (v:=10213) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686594560=1037070510 :=
  positive_midpoint (a:=23686471680) (b:=23686594560) (c:=23686717440) (lo:=1037065423) (mid:=1037070510) (hi:=1037075584) (u:=5087) (v:=5074) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23686840320=1037080709 :=
  positive_midpoint (a:=23686717440) (b:=23686840320) (c:=23686963200) (lo:=1037075584) (mid:=1037080709) (hi:=1037085797) (u:=5125) (v:=5088) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688806400=1037162977 :=
  positive_midpoint (a:=23686963200) (b:=23688806400) (c:=23690403840) (lo:=1037085797) (mid:=1037162977) (hi:=1037229878) (u:=77180) (v:=66901) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687946240=1037126871 :=
  positive_midpoint (a:=23686963200) (b:=23687946240) (c:=23688806400) (lo:=1037085797) (mid:=1037126871) (hi:=1037162977) (u:=41074) (v:=36106) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687454720=1037106318 :=
  positive_midpoint (a:=23686963200) (b:=23687454720) (c:=23687946240) (lo:=1037085797) (mid:=1037106318) (hi:=1037126871) (u:=20521) (v:=20553) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687208960=1037095982 :=
  positive_midpoint (a:=23686963200) (b:=23687208960) (c:=23687454720) (lo:=1037085797) (mid:=1037095982) (hi:=1037106318) (u:=10185) (v:=10336) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687086080=1037090889 :=
  positive_midpoint (a:=23686963200) (b:=23687086080) (c:=23687208960) (lo:=1037085797) (mid:=1037090889) (hi:=1037095982) (u:=5092) (v:=5093) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687331840=1037101194 :=
  positive_midpoint (a:=23687208960) (b:=23687331840) (c:=23687454720) (lo:=1037095982) (mid:=1037101194) (hi:=1037106318) (u:=5212) (v:=5124) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687700480=1037116574 :=
  positive_midpoint (a:=23687454720) (b:=23687700480) (c:=23687946240) (lo:=1037106318) (mid:=1037116574) (hi:=1037126871) (u:=10256) (v:=10297) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687577600=1037111368 :=
  positive_midpoint (a:=23687454720) (b:=23687577600) (c:=23687700480) (lo:=1037106318) (mid:=1037111368) (hi:=1037116574) (u:=5050) (v:=5206) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23687823360=1037121715 :=
  positive_midpoint (a:=23687700480) (b:=23687823360) (c:=23687946240) (lo:=1037116574) (mid:=1037121715) (hi:=1037126871) (u:=5141) (v:=5156) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688437760=1037147443 :=
  positive_midpoint (a:=23687946240) (b:=23688437760) (c:=23688806400) (lo:=1037126871) (mid:=1037147443) (hi:=1037162977) (u:=20572) (v:=15534) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688192000=1037137140 :=
  positive_midpoint (a:=23687946240) (b:=23688192000) (c:=23688437760) (lo:=1037126871) (mid:=1037137140) (hi:=1037147443) (u:=10269) (v:=10303) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688069120=1037131962 :=
  positive_midpoint (a:=23687946240) (b:=23688069120) (c:=23688192000) (lo:=1037126871) (mid:=1037131962) (hi:=1037137140) (u:=5091) (v:=5178) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688314880=1037142231 :=
  positive_midpoint (a:=23688192000) (b:=23688314880) (c:=23688437760) (lo:=1037137140) (mid:=1037142231) (hi:=1037147443) (u:=5091) (v:=5212) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688683520=1037157800 :=
  positive_midpoint (a:=23688437760) (b:=23688683520) (c:=23688806400) (lo:=1037147443) (mid:=1037157800) (hi:=1037162977) (u:=10357) (v:=5177) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688560640=1037152546 :=
  positive_midpoint (a:=23688437760) (b:=23688560640) (c:=23688683520) (lo:=1037147443) (mid:=1037152546) (hi:=1037157800) (u:=5103) (v:=5254) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688767498=1037161367 :=
  positive_midpoint (a:=23688683520) (b:=23688767498) (c:=23688806400) (lo:=1037157800) (mid:=1037161367) (hi:=1037162977) (u:=3567) (v:=1610) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689543680=1037193920 :=
  positive_midpoint (a:=23688806400) (b:=23689543680) (c:=23690403840) (lo:=1037162977) (mid:=1037193920) (hi:=1037229878) (u:=30943) (v:=35958) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689175040=1037178419 :=
  positive_midpoint (a:=23688806400) (b:=23689175040) (c:=23689543680) (lo:=1037162977) (mid:=1037178419) (hi:=1037193920) (u:=15442) (v:=15501) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688991963=1037170732 :=
  positive_midpoint (a:=23688806400) (b:=23688991963) (c:=23689175040) (lo:=1037162977) (mid:=1037170732) (hi:=1037178419) (u:=7755) (v:=7687) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23688929280=1037168103 :=
  positive_midpoint (a:=23688806400) (b:=23688929280) (c:=23688991963) (lo:=1037162977) (mid:=1037168103) (hi:=1037170732) (u:=5126) (v:=2629) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689052160=1037173219 :=
  positive_midpoint (a:=23688991963) (b:=23689052160) (c:=23689175040) (lo:=1037170732) (mid:=1037173219) (hi:=1037178419) (u:=2487) (v:=5200) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689420800=1037188709 :=
  positive_midpoint (a:=23689175040) (b:=23689420800) (c:=23689543680) (lo:=1037178419) (mid:=1037188709) (hi:=1037193920) (u:=10290) (v:=5211) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689297920=1037183569 :=
  positive_midpoint (a:=23689175040) (b:=23689297920) (c:=23689420800) (lo:=1037178419) (mid:=1037183569) (hi:=1037188709) (u:=5150) (v:=5140) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689440906=1037189529 :=
  positive_midpoint (a:=23689420800) (b:=23689440906) (c:=23689543680) (lo:=1037188709) (mid:=1037189529) (hi:=1037193920) (u:=820) (v:=4391) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690035200=1037214495 :=
  positive_midpoint (a:=23689543680) (b:=23690035200) (c:=23690403840) (lo:=1037193920) (mid:=1037214495) (hi:=1037229878) (u:=20575) (v:=15383) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689789440=1037204202 :=
  positive_midpoint (a:=23689543680) (b:=23689789440) (c:=23690035200) (lo:=1037193920) (mid:=1037204202) (hi:=1037214495) (u:=10282) (v:=10293) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689666560=1037199030 :=
  positive_midpoint (a:=23689543680) (b:=23689666560) (c:=23689789440) (lo:=1037193920) (mid:=1037199030) (hi:=1037204202) (u:=5110) (v:=5172) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23689912320=1037209358 :=
  positive_midpoint (a:=23689789440) (b:=23689912320) (c:=23690035200) (lo:=1037204202) (mid:=1037209358) (hi:=1037214495) (u:=5156) (v:=5137) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690280960=1037224765 :=
  positive_midpoint (a:=23690035200) (b:=23690280960) (c:=23690403840) (lo:=1037214495) (mid:=1037224765) (hi:=1037229878) (u:=10270) (v:=5113) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690158080=1037219585 :=
  positive_midpoint (a:=23690035200) (b:=23690158080) (c:=23690280960) (lo:=1037214495) (mid:=1037219585) (hi:=1037224765) (u:=5090) (v:=5180) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690338843=1037227163 :=
  positive_midpoint (a:=23690280960) (b:=23690338843) (c:=23690403840) (lo:=1037224765) (mid:=1037227163) (hi:=1037229878) (u:=2398) (v:=2715) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank422231FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23683718154:ℕ).primeCounting=1036950059 := c2 h0 h1
theorem rank422209FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23684952239:ℕ).primeCounting=1037001791 := c13 h0 h1
theorem rank422203FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23685288830:ℕ).primeCounting=1037015854 := c17 h0 h1
theorem rank422183FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23686410869:ℕ).primeCounting=1037062897 := c27 h0 h1
theorem rank422141FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23688767497:ℕ).primeCounting=1037161367 := c47 h0 h1
theorem rank422137FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23688991962:ℕ).primeCounting=1037170732 := c50 h0 h1
theorem rank422129FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23689440905:ℕ).primeCounting=1037189529 := c55 h0 h1
theorem rank422113FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23690338842:ℕ).primeCounting=1037227163 := c63 h0 h1
end ConfirmedCensus23683522560To24186839040
