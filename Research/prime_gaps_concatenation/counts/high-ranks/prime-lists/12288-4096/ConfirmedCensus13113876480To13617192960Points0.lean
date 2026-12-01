module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c32 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116579840=589574241 :=
  positive_midpoint (a:=13113876480) (b:=13116579840) (c:=13119210329) (lo:=589458154) (mid:=589574241) (hi:=589687237) (u:=116087) (v:=112996) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115115302=589511316 :=
  positive_midpoint (a:=13113876480) (b:=13115115302) (c:=13116579840) (lo:=589458154) (mid:=589511316) (hi:=589574241) (u:=53162) (v:=62925) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114490880=589484438 :=
  positive_midpoint (a:=13113876480) (b:=13114490880) (c:=13115115302) (lo:=589458154) (mid:=589484438) (hi:=589511316) (u:=26284) (v:=26878) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114122240=589468606 :=
  positive_midpoint (a:=13113876480) (b:=13114122240) (c:=13114490880) (lo:=589458154) (mid:=589468606) (hi:=589484438) (u:=10452) (v:=15832) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13113999360=589463379 :=
  positive_midpoint (a:=13113876480) (b:=13113999360) (c:=13114122240) (lo:=589458154) (mid:=589463379) (hi:=589468606) (u:=5225) (v:=5227) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13113945764=589461115 :=
  positive_midpoint (a:=13113876480) (b:=13113945764) (c:=13113999360) (lo:=589458154) (mid:=589461115) (hi:=589463379) (u:=2961) (v:=2264) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114083346=589466974 :=
  positive_midpoint (a:=13113999360) (b:=13114083346) (c:=13114122240) (lo:=589463379) (mid:=589466974) (hi:=589468606) (u:=3595) (v:=1632) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114255327=589474315 :=
  positive_midpoint (a:=13114122240) (b:=13114255327) (c:=13114490880) (lo:=589468606) (mid:=589474315) (hi:=589484438) (u:=5709) (v:=10123) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114245120=589473852 :=
  positive_midpoint (a:=13114122240) (b:=13114245120) (c:=13114255327) (lo:=589468606) (mid:=589473852) (hi:=589474315) (u:=5246) (v:=463) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114368000=589479097 :=
  positive_midpoint (a:=13114255327) (b:=13114368000) (c:=13114490880) (lo:=589474315) (mid:=589479097) (hi:=589484438) (u:=4782) (v:=5341) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114859520=589500289 :=
  positive_midpoint (a:=13114490880) (b:=13114859520) (c:=13115115302) (lo:=589484438) (mid:=589500289) (hi:=589511316) (u:=15851) (v:=11027) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114736640=589495051 :=
  positive_midpoint (a:=13114490880) (b:=13114736640) (c:=13114859520) (lo:=589484438) (mid:=589495051) (hi:=589500289) (u:=10613) (v:=5238) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114613760=589489783 :=
  positive_midpoint (a:=13114490880) (b:=13114613760) (c:=13114736640) (lo:=589484438) (mid:=589489783) (hi:=589495051) (u:=5345) (v:=5268) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114771299=589496510 :=
  positive_midpoint (a:=13114736640) (b:=13114771299) (c:=13114859520) (lo:=589495051) (mid:=589496510) (hi:=589500289) (u:=1459) (v:=3779) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114982400=589505588 :=
  positive_midpoint (a:=13114859520) (b:=13114982400) (c:=13115115302) (lo:=589500289) (mid:=589505588) (hi:=589511316) (u:=5299) (v:=5728) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13114908898=589502423 :=
  positive_midpoint (a:=13114859520) (b:=13114908898) (c:=13114982400) (lo:=589500289) (mid:=589502423) (hi:=589505588) (u:=2134) (v:=3165) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115105280=589510912 :=
  positive_midpoint (a:=13114982400) (b:=13115105280) (c:=13115115302) (lo:=589505588) (mid:=589510912) (hi:=589511316) (u:=5324) (v:=404) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116088320=589553095 :=
  positive_midpoint (a:=13115115302) (b:=13116088320) (c:=13116579840) (lo:=589511316) (mid:=589553095) (hi:=589574241) (u:=41779) (v:=21146) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115596800=589532044 :=
  positive_midpoint (a:=13115115302) (b:=13115596800) (c:=13116088320) (lo:=589511316) (mid:=589532044) (hi:=589553095) (u:=20728) (v:=21051) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115351040=589521442 :=
  positive_midpoint (a:=13115115302) (b:=13115351040) (c:=13115596800) (lo:=589511316) (mid:=589521442) (hi:=589532044) (u:=10126) (v:=10602) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115228160=589516152 :=
  positive_midpoint (a:=13115115302) (b:=13115228160) (c:=13115351040) (lo:=589511316) (mid:=589516152) (hi:=589521442) (u:=4836) (v:=5290) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115473920=589526717 :=
  positive_midpoint (a:=13115351040) (b:=13115473920) (c:=13115596800) (lo:=589521442) (mid:=589526717) (hi:=589532044) (u:=5275) (v:=5327) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115842560=589542540 :=
  positive_midpoint (a:=13115596800) (b:=13115842560) (c:=13116088320) (lo:=589532044) (mid:=589542540) (hi:=589553095) (u:=10496) (v:=10555) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115719680=589537250 :=
  positive_midpoint (a:=13115596800) (b:=13115719680) (c:=13115842560) (lo:=589532044) (mid:=589537250) (hi:=589542540) (u:=5206) (v:=5290) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13115965440=589547812 :=
  positive_midpoint (a:=13115842560) (b:=13115965440) (c:=13116088320) (lo:=589542540) (mid:=589547812) (hi:=589553095) (u:=5272) (v:=5283) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116353864=589564529 :=
  positive_midpoint (a:=13116088320) (b:=13116353864) (c:=13116579840) (lo:=589553095) (mid:=589564529) (hi:=589574241) (u:=11434) (v:=9712) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116319456=589563062 :=
  positive_midpoint (a:=13116088320) (b:=13116319456) (c:=13116353864) (lo:=589553095) (mid:=589563062) (hi:=589564529) (u:=9967) (v:=1467) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116211200=589558369 :=
  positive_midpoint (a:=13116088320) (b:=13116211200) (c:=13116319456) (lo:=589553095) (mid:=589558369) (hi:=589563062) (u:=5274) (v:=4693) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116334080=589563679 :=
  positive_midpoint (a:=13116319456) (b:=13116334080) (c:=13116353864) (lo:=589563062) (mid:=589563679) (hi:=589564529) (u:=617) (v:=850) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116457088=589568981 :=
  positive_midpoint (a:=13116353864) (b:=13116457088) (c:=13116579840) (lo:=589564529) (mid:=589568981) (hi:=589574241) (u:=4452) (v:=5260) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116456960=589568976 :=
  positive_midpoint (a:=13116353864) (b:=13116456960) (c:=13116457088) (lo:=589564529) (mid:=589568976) (hi:=589568981) (u:=4447) (v:=5) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116525905=589571903 :=
  positive_midpoint (a:=13116457088) (b:=13116525905) (c:=13116579840) (lo:=589568981) (mid:=589571903) (hi:=589574241) (u:=2922) (v:=2338) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117808640=589626864 :=
  positive_midpoint (a:=13116579840) (b:=13117808640) (c:=13119210329) (lo:=589574241) (mid:=589626864) (hi:=589687237) (u:=52623) (v:=60373) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117042055=589594120 :=
  positive_midpoint (a:=13116579840) (b:=13117042055) (c:=13117808640) (lo:=589574241) (mid:=589594120) (hi:=589626864) (u:=19879) (v:=32744) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116835590=589585168 :=
  positive_midpoint (a:=13116579840) (b:=13116835590) (c:=13117042055) (lo:=589574241) (mid:=589585168) (hi:=589594120) (u:=10927) (v:=8952) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116702720=589579469 :=
  positive_midpoint (a:=13116579840) (b:=13116702720) (c:=13116835590) (lo:=589574241) (mid:=589579469) (hi:=589585168) (u:=5228) (v:=5699) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116663541=589577809 :=
  positive_midpoint (a:=13116579840) (b:=13116663541) (c:=13116702720) (lo:=589574241) (mid:=589577809) (hi:=589579469) (u:=3568) (v:=1660) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116825600=589584725 :=
  positive_midpoint (a:=13116702720) (b:=13116825600) (c:=13116835590) (lo:=589579469) (mid:=589584725) (hi:=589585168) (u:=5256) (v:=443) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116948480=589590057 :=
  positive_midpoint (a:=13116835590) (b:=13116948480) (c:=13117042055) (lo:=589585168) (mid:=589590057) (hi:=589594120) (u:=4889) (v:=4063) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116938822=589589632 :=
  positive_midpoint (a:=13116835590) (b:=13116938822) (c:=13116948480) (lo:=589585168) (mid:=589589632) (hi:=589590057) (u:=4464) (v:=425) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13116973233=589591098 :=
  positive_midpoint (a:=13116948480) (b:=13116973233) (c:=13117042055) (lo:=589590057) (mid:=589591098) (hi:=589594120) (u:=1041) (v:=3022) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117440000=589611181 :=
  positive_midpoint (a:=13117042055) (b:=13117440000) (c:=13117808640) (lo:=589594120) (mid:=589611181) (hi:=589626864) (u:=17061) (v:=15683) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117194240=589600561 :=
  positive_midpoint (a:=13117042055) (b:=13117194240) (c:=13117440000) (lo:=589594120) (mid:=589600561) (hi:=589611181) (u:=6441) (v:=10620) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117071360=589595351 :=
  positive_midpoint (a:=13117042055) (b:=13117071360) (c:=13117194240) (lo:=589594120) (mid:=589595351) (hi:=589600561) (u:=1231) (v:=5210) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117317120=589605861 :=
  positive_midpoint (a:=13117194240) (b:=13117317120) (c:=13117440000) (lo:=589600561) (mid:=589605861) (hi:=589611181) (u:=5300) (v:=5320) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117685760=589621686 :=
  positive_midpoint (a:=13117440000) (b:=13117685760) (c:=13117808640) (lo:=589611181) (mid:=589621686) (hi:=589626864) (u:=10505) (v:=5178) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117562880=589616456 :=
  positive_midpoint (a:=13117440000) (b:=13117562880) (c:=13117685760) (lo:=589611181) (mid:=589616456) (hi:=589621686) (u:=5275) (v:=5230) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117695903=589622099 :=
  positive_midpoint (a:=13117685760) (b:=13117695903) (c:=13117808640) (lo:=589621686) (mid:=589622099) (hi:=589626864) (u:=413) (v:=4765) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118590749=589660532 :=
  positive_midpoint (a:=13117808640) (b:=13118590749) (c:=13119210329) (lo:=589626864) (mid:=589660532) (hi:=589687237) (u:=33668) (v:=26705) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118177280=589642819 :=
  positive_midpoint (a:=13117808640) (b:=13118177280) (c:=13118590749) (lo:=589626864) (mid:=589642819) (hi:=589660532) (u:=15955) (v:=17713) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117931520=589632194 :=
  positive_midpoint (a:=13117808640) (b:=13117931520) (c:=13118177280) (lo:=589626864) (mid:=589632194) (hi:=589642819) (u:=5330) (v:=10625) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13117867980=589629437 :=
  positive_midpoint (a:=13117808640) (b:=13117867980) (c:=13117931520) (lo:=589626864) (mid:=589629437) (hi:=589632194) (u:=2573) (v:=2757) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118054400=589637482 :=
  positive_midpoint (a:=13117931520) (b:=13118054400) (c:=13118177280) (lo:=589632194) (mid:=589637482) (hi:=589642819) (u:=5288) (v:=5337) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118423040=589653375 :=
  positive_midpoint (a:=13118177280) (b:=13118423040) (c:=13118590749) (lo:=589642819) (mid:=589653375) (hi:=589660532) (u:=10556) (v:=7157) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118300160=589648101 :=
  positive_midpoint (a:=13118177280) (b:=13118300160) (c:=13118423040) (lo:=589642819) (mid:=589648101) (hi:=589653375) (u:=5282) (v:=5274) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118545920=589658593 :=
  positive_midpoint (a:=13118423040) (b:=13118545920) (c:=13118590749) (lo:=589653375) (mid:=589658593) (hi:=589660532) (u:=5218) (v:=1939) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118934953=589675441 :=
  positive_midpoint (a:=13118590749) (b:=13118934953) (c:=13119210329) (lo:=589660532) (mid:=589675441) (hi:=589687237) (u:=14909) (v:=11796) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118791680=589669267 :=
  positive_midpoint (a:=13118590749) (b:=13118791680) (c:=13118934953) (lo:=589660532) (mid:=589669267) (hi:=589675441) (u:=8735) (v:=6174) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118668800=589663956 :=
  positive_midpoint (a:=13118590749) (b:=13118668800) (c:=13118791680) (lo:=589660532) (mid:=589663956) (hi:=589669267) (u:=3424) (v:=5311) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13118914560=589674547 :=
  positive_midpoint (a:=13118791680) (b:=13118914560) (c:=13118934953) (lo:=589669267) (mid:=589674547) (hi:=589675441) (u:=5280) (v:=894) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13119037440=589679825 :=
  positive_midpoint (a:=13118934953) (b:=13119037440) (c:=13119210329) (lo:=589675441) (mid:=589679825) (hi:=589687237) (u:=4384) (v:=7412) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13119003796=589678416 :=
  positive_midpoint (a:=13118934953) (b:=13119003796) (c:=13119037440) (lo:=589675441) (mid:=589678416) (hi:=589679825) (u:=2975) (v:=1409) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13119160320=589685125 :=
  positive_midpoint (a:=13119037440) (b:=13119160320) (c:=13119210329) (lo:=589679825) (mid:=589685125) (hi:=589687237) (u:=5300) (v:=2112) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank762547FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13113945763:ℕ).primeCounting=589461115 := c1 h0 h1
theorem rank762539FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13114083345:ℕ).primeCounting=589466974 := c3 h0 h1
theorem rank762529FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13114255326:ℕ).primeCounting=589474315 := c6 h0 h1
theorem rank762499FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13114771298:ℕ).primeCounting=589496510 := c11 h0 h1
theorem rank762491FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13114908897:ℕ).primeCounting=589502423 := c13 h0 h1
theorem rank762479FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13115115301:ℕ).primeCounting=589511316 := c16 h0 h1
theorem rank762409FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116319455:ℕ).primeCounting=589563062 := c26 h0 h1
theorem rank762407FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116353863:ℕ).primeCounting=589564529 := c28 h0 h1
theorem rank762401FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116457087:ℕ).primeCounting=589568981 := c30 h0 h1
theorem rank762397FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116525904:ℕ).primeCounting=589571903 := c31 h0 h1
theorem rank762389FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116663540:ℕ).primeCounting=589577809 := c33 h0 h1
theorem rank762379FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116835589:ℕ).primeCounting=589585168 := c36 h0 h1
theorem rank762373FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116938821:ℕ).primeCounting=589589632 := c37 h0 h1
theorem rank762371FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13116973232:ℕ).primeCounting=589591098 := c39 h0 h1
theorem rank762367FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13117042054:ℕ).primeCounting=589594120 := c40 h0 h1
theorem rank762329FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13117695902:ℕ).primeCounting=589622099 := c47 h0 h1
theorem rank762319FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13117867979:ℕ).primeCounting=589629437 := c49 h0 h1
theorem rank762277FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13118590748:ℕ).primeCounting=589660532 := c56 h0 h1
theorem rank762257FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13118934952:ℕ).primeCounting=589675441 := c60 h0 h1
theorem rank762253FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13119003795:ℕ).primeCounting=589678416 := c61 h0 h1
end ConfirmedCensus13113876480To13617192960
