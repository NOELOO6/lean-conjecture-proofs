module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c32 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269998080=1558864048 :=
  positive_midpoint (a:=36266434560) (b:=36269998080) (c:=36273807360) (lo:=1558717689) (mid:=1558864048) (hi:=1559021137) (u:=146359) (v:=157089) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268277760=1558793597 :=
  positive_midpoint (a:=36266434560) (b:=36268277760) (c:=36269998080) (lo:=1558717689) (mid:=1558793597) (hi:=1558864048) (u:=75908) (v:=70451) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267417600=1558758135 :=
  positive_midpoint (a:=36266434560) (b:=36267417600) (c:=36268277760) (lo:=1558717689) (mid:=1558758135) (hi:=1558793597) (u:=40446) (v:=35462) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36266926080=1558737870 :=
  positive_midpoint (a:=36266434560) (b:=36266926080) (c:=36267417600) (lo:=1558717689) (mid:=1558737870) (hi:=1558758135) (u:=20181) (v:=20265) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36266680320=1558727808 :=
  positive_midpoint (a:=36266434560) (b:=36266680320) (c:=36266926080) (lo:=1558717689) (mid:=1558727808) (hi:=1558737870) (u:=10119) (v:=10062) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36266557440=1558722766 :=
  positive_midpoint (a:=36266434560) (b:=36266557440) (c:=36266680320) (lo:=1558717689) (mid:=1558722766) (hi:=1558727808) (u:=5077) (v:=5042) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36266803200=1558732824 :=
  positive_midpoint (a:=36266680320) (b:=36266803200) (c:=36266926080) (lo:=1558727808) (mid:=1558732824) (hi:=1558737870) (u:=5016) (v:=5046) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267171840=1558748038 :=
  positive_midpoint (a:=36266926080) (b:=36267171840) (c:=36267417600) (lo:=1558737870) (mid:=1558748038) (hi:=1558758135) (u:=10168) (v:=10097) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267048960=1558742926 :=
  positive_midpoint (a:=36266926080) (b:=36267048960) (c:=36267171840) (lo:=1558737870) (mid:=1558742926) (hi:=1558748038) (u:=5056) (v:=5112) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267294720=1558753098 :=
  positive_midpoint (a:=36267171840) (b:=36267294720) (c:=36267417600) (lo:=1558748038) (mid:=1558753098) (hi:=1558758135) (u:=5060) (v:=5037) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267786240=1558773293 :=
  positive_midpoint (a:=36267417600) (b:=36267786240) (c:=36268277760) (lo:=1558758135) (mid:=1558773293) (hi:=1558793597) (u:=15158) (v:=20304) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267540480=1558763136 :=
  positive_midpoint (a:=36267417600) (b:=36267540480) (c:=36267786240) (lo:=1558758135) (mid:=1558763136) (hi:=1558773293) (u:=5001) (v:=10157) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267494533=1558761302 :=
  positive_midpoint (a:=36267417600) (b:=36267494533) (c:=36267540480) (lo:=1558758135) (mid:=1558761302) (hi:=1558763136) (u:=3167) (v:=1834) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267663360=1558768245 :=
  positive_midpoint (a:=36267540480) (b:=36267663360) (c:=36267786240) (lo:=1558763136) (mid:=1558768245) (hi:=1558773293) (u:=5109) (v:=5048) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268032000=1558783443 :=
  positive_midpoint (a:=36267786240) (b:=36268032000) (c:=36268277760) (lo:=1558773293) (mid:=1558783443) (hi:=1558793597) (u:=10150) (v:=10154) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36267909120=1558778368 :=
  positive_midpoint (a:=36267786240) (b:=36267909120) (c:=36268032000) (lo:=1558773293) (mid:=1558778368) (hi:=1558783443) (u:=5075) (v:=5075) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268154880=1558788503 :=
  positive_midpoint (a:=36268032000) (b:=36268154880) (c:=36268277760) (lo:=1558783443) (mid:=1558788503) (hi:=1558793597) (u:=5060) (v:=5094) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269137920=1558828732 :=
  positive_midpoint (a:=36268277760) (b:=36269137920) (c:=36269998080) (lo:=1558793597) (mid:=1558828732) (hi:=1558864048) (u:=35135) (v:=35316) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268769280=1558813568 :=
  positive_midpoint (a:=36268277760) (b:=36268769280) (c:=36269137920) (lo:=1558793597) (mid:=1558813568) (hi:=1558828732) (u:=19971) (v:=15164) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268523520=1558803595 :=
  positive_midpoint (a:=36268277760) (b:=36268523520) (c:=36268769280) (lo:=1558793597) (mid:=1558803595) (hi:=1558813568) (u:=9998) (v:=9973) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268400640=1558798583 :=
  positive_midpoint (a:=36268277760) (b:=36268400640) (c:=36268523520) (lo:=1558793597) (mid:=1558798583) (hi:=1558803595) (u:=4986) (v:=5012) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268646400=1558808577 :=
  positive_midpoint (a:=36268523520) (b:=36268646400) (c:=36268769280) (lo:=1558803595) (mid:=1558808577) (hi:=1558813568) (u:=4982) (v:=4991) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268892160=1558818668 :=
  positive_midpoint (a:=36268769280) (b:=36268892160) (c:=36269137920) (lo:=1558813568) (mid:=1558818668) (hi:=1558828732) (u:=5100) (v:=10064) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36268809912=1558815229 :=
  positive_midpoint (a:=36268769280) (b:=36268809912) (c:=36268892160) (lo:=1558813568) (mid:=1558815229) (hi:=1558818668) (u:=1661) (v:=3439) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269015040=1558823758 :=
  positive_midpoint (a:=36268892160) (b:=36269015040) (c:=36269137920) (lo:=1558818668) (mid:=1558823758) (hi:=1558828732) (u:=5090) (v:=4974) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269629440=1558849056 :=
  positive_midpoint (a:=36269137920) (b:=36269629440) (c:=36269998080) (lo:=1558828732) (mid:=1558849056) (hi:=1558864048) (u:=20324) (v:=14992) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269383680=1558838916 :=
  positive_midpoint (a:=36269137920) (b:=36269383680) (c:=36269629440) (lo:=1558828732) (mid:=1558838916) (hi:=1558849056) (u:=10184) (v:=10140) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269260800=1558833851 :=
  positive_midpoint (a:=36269137920) (b:=36269260800) (c:=36269383680) (lo:=1558828732) (mid:=1558833851) (hi:=1558838916) (u:=5119) (v:=5065) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269506560=1558843960 :=
  positive_midpoint (a:=36269383680) (b:=36269506560) (c:=36269629440) (lo:=1558838916) (mid:=1558843960) (hi:=1558849056) (u:=5044) (v:=5096) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269862284=1558858501 :=
  positive_midpoint (a:=36269629440) (b:=36269862284) (c:=36269998080) (lo:=1558849056) (mid:=1558858501) (hi:=1558864048) (u:=9445) (v:=5547) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269752320=1558854050 :=
  positive_midpoint (a:=36269629440) (b:=36269752320) (c:=36269862284) (lo:=1558849056) (mid:=1558854050) (hi:=1558858501) (u:=4994) (v:=4451) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36269875200=1558859017 :=
  positive_midpoint (a:=36269862284) (b:=36269875200) (c:=36269998080) (lo:=1558858501) (mid:=1558859017) (hi:=1558864048) (u:=516) (v:=5031) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271841280=1558940149 :=
  positive_midpoint (a:=36269998080) (b:=36271841280) (c:=36273807360) (lo:=1558864048) (mid:=1558940149) (hi:=1559021137) (u:=76101) (v:=80988) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270981120=1558904677 :=
  positive_midpoint (a:=36269998080) (b:=36270981120) (c:=36271841280) (lo:=1558864048) (mid:=1558904677) (hi:=1558940149) (u:=40629) (v:=35472) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270489600=1558884428 :=
  positive_midpoint (a:=36269998080) (b:=36270489600) (c:=36270981120) (lo:=1558864048) (mid:=1558884428) (hi:=1558904677) (u:=20380) (v:=20249) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270243840=1558874272 :=
  positive_midpoint (a:=36269998080) (b:=36270243840) (c:=36270489600) (lo:=1558864048) (mid:=1558874272) (hi:=1558884428) (u:=10224) (v:=10156) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270120960=1558869165 :=
  positive_midpoint (a:=36269998080) (b:=36270120960) (c:=36270243840) (lo:=1558864048) (mid:=1558869165) (hi:=1558874272) (u:=5117) (v:=5107) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270366720=1558879323 :=
  positive_midpoint (a:=36270243840) (b:=36270366720) (c:=36270489600) (lo:=1558874272) (mid:=1558879323) (hi:=1558884428) (u:=5051) (v:=5105) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270735360=1558894646 :=
  positive_midpoint (a:=36270489600) (b:=36270735360) (c:=36270981120) (lo:=1558884428) (mid:=1558894646) (hi:=1558904677) (u:=10218) (v:=10031) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270612480=1558889492 :=
  positive_midpoint (a:=36270489600) (b:=36270612480) (c:=36270735360) (lo:=1558884428) (mid:=1558889492) (hi:=1558894646) (u:=5064) (v:=5154) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36270858240=1558899668 :=
  positive_midpoint (a:=36270735360) (b:=36270858240) (c:=36270981120) (lo:=1558894646) (mid:=1558899668) (hi:=1558904677) (u:=5022) (v:=5009) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271440956=1558923620 :=
  positive_midpoint (a:=36270981120) (b:=36271440956) (c:=36271841280) (lo:=1558904677) (mid:=1558923620) (hi:=1558940149) (u:=18943) (v:=16529) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271226880=1558914774 :=
  positive_midpoint (a:=36270981120) (b:=36271226880) (c:=36271440956) (lo:=1558904677) (mid:=1558914774) (hi:=1558923620) (u:=10097) (v:=8846) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271104000=1558909681 :=
  positive_midpoint (a:=36270981120) (b:=36271104000) (c:=36271226880) (lo:=1558904677) (mid:=1558909681) (hi:=1558914774) (u:=5004) (v:=5093) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271349760=1558919836 :=
  positive_midpoint (a:=36271226880) (b:=36271349760) (c:=36271440956) (lo:=1558914774) (mid:=1558919836) (hi:=1558923620) (u:=5062) (v:=3784) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271595520=1558930021 :=
  positive_midpoint (a:=36271440956) (b:=36271595520) (c:=36271841280) (lo:=1558923620) (mid:=1558930021) (hi:=1558940149) (u:=6401) (v:=10128) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271472640=1558924931 :=
  positive_midpoint (a:=36271440956) (b:=36271472640) (c:=36271595520) (lo:=1558923620) (mid:=1558924931) (hi:=1558930021) (u:=1311) (v:=5090) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271718400=1558935076 :=
  positive_midpoint (a:=36271595520) (b:=36271718400) (c:=36271841280) (lo:=1558930021) (mid:=1558935076) (hi:=1558940149) (u:=5055) (v:=5073) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272824320=1558980654 :=
  positive_midpoint (a:=36271841280) (b:=36272824320) (c:=36273807360) (lo:=1558940149) (mid:=1558980654) (hi:=1559021137) (u:=40505) (v:=40483) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272332800=1558960401 :=
  positive_midpoint (a:=36271841280) (b:=36272332800) (c:=36272824320) (lo:=1558940149) (mid:=1558960401) (hi:=1558980654) (u:=20252) (v:=20253) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272087040=1558950212 :=
  positive_midpoint (a:=36271841280) (b:=36272087040) (c:=36272332800) (lo:=1558940149) (mid:=1558950212) (hi:=1558960401) (u:=10063) (v:=10189) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36271964160=1558945223 :=
  positive_midpoint (a:=36271841280) (b:=36271964160) (c:=36272087040) (lo:=1558940149) (mid:=1558945223) (hi:=1558950212) (u:=5074) (v:=4989) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272209920=1558955292 :=
  positive_midpoint (a:=36272087040) (b:=36272209920) (c:=36272332800) (lo:=1558950212) (mid:=1558955292) (hi:=1558960401) (u:=5080) (v:=5109) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272578560=1558970510 :=
  positive_midpoint (a:=36272332800) (b:=36272578560) (c:=36272824320) (lo:=1558960401) (mid:=1558970510) (hi:=1558980654) (u:=10109) (v:=10144) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272455680=1558965496 :=
  positive_midpoint (a:=36272332800) (b:=36272455680) (c:=36272578560) (lo:=1558960401) (mid:=1558965496) (hi:=1558970510) (u:=5095) (v:=5014) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272701440=1558975585 :=
  positive_midpoint (a:=36272578560) (b:=36272701440) (c:=36272824320) (lo:=1558970510) (mid:=1558975585) (hi:=1558980654) (u:=5075) (v:=5069) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273315840=1559001017 :=
  positive_midpoint (a:=36272824320) (b:=36273315840) (c:=36273807360) (lo:=1558980654) (mid:=1559001017) (hi:=1559021137) (u:=20363) (v:=20120) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273070080=1558990839 :=
  positive_midpoint (a:=36272824320) (b:=36273070080) (c:=36273315840) (lo:=1558980654) (mid:=1558990839) (hi:=1559001017) (u:=10185) (v:=10178) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36272947200=1558985744 :=
  positive_midpoint (a:=36272824320) (b:=36272947200) (c:=36273070080) (lo:=1558980654) (mid:=1558985744) (hi:=1558990839) (u:=5090) (v:=5095) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273192960=1558995953 :=
  positive_midpoint (a:=36273070080) (b:=36273192960) (c:=36273315840) (lo:=1558990839) (mid:=1558995953) (hi:=1559001017) (u:=5114) (v:=5064) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273561600=1559011005 :=
  positive_midpoint (a:=36273315840) (b:=36273561600) (c:=36273807360) (lo:=1559001017) (mid:=1559011005) (hi:=1559021137) (u:=9988) (v:=10132) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273438720=1559005995 :=
  positive_midpoint (a:=36273315840) (b:=36273438720) (c:=36273561600) (lo:=1559001017) (mid:=1559005995) (hi:=1559011005) (u:=4978) (v:=5010) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273684480=1559016025 :=
  positive_midpoint (a:=36273561600) (b:=36273684480) (c:=36273807360) (lo:=1559011005) (mid:=1559016025) (hi:=1559021137) (u:=5020) (v:=5112) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank275729FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36267494532:ℕ).primeCounting=1558761302 := c9 h0 h1
theorem rank275719FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36268809911:ℕ).primeCounting=1558815229 := c21 h0 h1
theorem rank275711FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36269862283:ℕ).primeCounting=1558858501 := c30 h0 h1
theorem rank275699FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36271440955:ℕ).primeCounting=1558923620 := c44 h0 h1
end ConfirmedCensus36266434560To36769751040
