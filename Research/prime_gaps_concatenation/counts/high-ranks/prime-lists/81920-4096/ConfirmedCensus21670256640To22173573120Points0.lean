module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21670256640To22173573120Boundaries
import ConfirmedCensus21670256640To22173573120Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem c32 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673451520=952642264 :=
  positive_midpoint (a:=21670256640) (b:=21673451520) (c:=21676769280) (lo:=952508335) (mid:=952642264) (hi:=952782076) (u:=133929) (v:=139812) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671854080=952575359 :=
  positive_midpoint (a:=21670256640) (b:=21671854080) (c:=21673451520) (lo:=952508335) (mid:=952575359) (hi:=952642264) (u:=67024) (v:=66905) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671148983=952545843 :=
  positive_midpoint (a:=21670256640) (b:=21671148983) (c:=21671854080) (lo:=952508335) (mid:=952545843) (hi:=952575359) (u:=37508) (v:=29516) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670748160=952529002 :=
  positive_midpoint (a:=21670256640) (b:=21670748160) (c:=21671148983) (lo:=952508335) (mid:=952529002) (hi:=952545843) (u:=20667) (v:=16841) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670502400=952518691 :=
  positive_midpoint (a:=21670256640) (b:=21670502400) (c:=21670748160) (lo:=952508335) (mid:=952518691) (hi:=952529002) (u:=10356) (v:=10311) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670379520=952513532 :=
  positive_midpoint (a:=21670256640) (b:=21670379520) (c:=21670502400) (lo:=952508335) (mid:=952513532) (hi:=952518691) (u:=5197) (v:=5159) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670625280=952523817 :=
  positive_midpoint (a:=21670502400) (b:=21670625280) (c:=21670748160) (lo:=952518691) (mid:=952523817) (hi:=952529002) (u:=5126) (v:=5185) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670993920=952539320 :=
  positive_midpoint (a:=21670748160) (b:=21670993920) (c:=21671148983) (lo:=952529002) (mid:=952539320) (hi:=952545843) (u:=10318) (v:=6523) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21670871040=952534161 :=
  positive_midpoint (a:=21670748160) (b:=21670871040) (c:=21670993920) (lo:=952529002) (mid:=952534161) (hi:=952539320) (u:=5159) (v:=5159) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671116800=952544512 :=
  positive_midpoint (a:=21670993920) (b:=21671116800) (c:=21671148983) (lo:=952539320) (mid:=952544512) (hi:=952545843) (u:=5192) (v:=1331) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671430770=952557693 :=
  positive_midpoint (a:=21671148983) (b:=21671430770) (c:=21671854080) (lo:=952545843) (mid:=952557693) (hi:=952575359) (u:=11850) (v:=17666) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671242911=952549795 :=
  positive_midpoint (a:=21671148983) (b:=21671242911) (c:=21671430770) (lo:=952545843) (mid:=952549795) (hi:=952557693) (u:=3952) (v:=7898) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671239680=952549665 :=
  positive_midpoint (a:=21671148983) (b:=21671239680) (c:=21671242911) (lo:=952545843) (mid:=952549665) (hi:=952549795) (u:=3822) (v:=130) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671362560=952554778 :=
  positive_midpoint (a:=21671242911) (b:=21671362560) (c:=21671430770) (lo:=952549795) (mid:=952554778) (hi:=952557693) (u:=4983) (v:=2915) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671608320=952565071 :=
  positive_midpoint (a:=21671430770) (b:=21671608320) (c:=21671854080) (lo:=952557693) (mid:=952565071) (hi:=952575359) (u:=7378) (v:=10288) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671485440=952559938 :=
  positive_midpoint (a:=21671430770) (b:=21671485440) (c:=21671608320) (lo:=952557693) (mid:=952559938) (hi:=952565071) (u:=2245) (v:=5133) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671731200=952570247 :=
  positive_midpoint (a:=21671608320) (b:=21671731200) (c:=21671854080) (lo:=952565071) (mid:=952570247) (hi:=952575359) (u:=5176) (v:=5112) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672651931=952608736 :=
  positive_midpoint (a:=21671854080) (b:=21672651931) (c:=21673451520) (lo:=952575359) (mid:=952608736) (hi:=952642264) (u:=33377) (v:=33528) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672345600=952595983 :=
  positive_midpoint (a:=21671854080) (b:=21672345600) (c:=21672651931) (lo:=952575359) (mid:=952595983) (hi:=952608736) (u:=20624) (v:=12753) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672099840=952585682 :=
  positive_midpoint (a:=21671854080) (b:=21672099840) (c:=21672345600) (lo:=952575359) (mid:=952585682) (hi:=952595983) (u:=10323) (v:=10301) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21671976960=952580587 :=
  positive_midpoint (a:=21671854080) (b:=21671976960) (c:=21672099840) (lo:=952575359) (mid:=952580587) (hi:=952585682) (u:=5228) (v:=5095) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672222720=952590822 :=
  positive_midpoint (a:=21672099840) (b:=21672222720) (c:=21672345600) (lo:=952585682) (mid:=952590822) (hi:=952595983) (u:=5140) (v:=5161) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672557991=952604862 :=
  positive_midpoint (a:=21672345600) (b:=21672557991) (c:=21672651931) (lo:=952595983) (mid:=952604862) (hi:=952608736) (u:=8879) (v:=3874) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672468480=952601131 :=
  positive_midpoint (a:=21672345600) (b:=21672468480) (c:=21672557991) (lo:=952595983) (mid:=952601131) (hi:=952604862) (u:=5148) (v:=3731) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672591360=952606216 :=
  positive_midpoint (a:=21672557991) (b:=21672591360) (c:=21672651931) (lo:=952604862) (mid:=952606216) (hi:=952608736) (u:=1354) (v:=2520) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672960000=952621713 :=
  positive_midpoint (a:=21672651931) (b:=21672960000) (c:=21673451520) (lo:=952608736) (mid:=952621713) (hi:=952642264) (u:=12977) (v:=20551) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672837120=952616436 :=
  positive_midpoint (a:=21672651931) (b:=21672837120) (c:=21672960000) (lo:=952608736) (mid:=952616436) (hi:=952621713) (u:=7700) (v:=5277) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672714240=952611313 :=
  positive_midpoint (a:=21672651931) (b:=21672714240) (c:=21672837120) (lo:=952608736) (mid:=952611313) (hi:=952616436) (u:=2577) (v:=5123) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21672839814=952616568 :=
  positive_midpoint (a:=21672837120) (b:=21672839814) (c:=21672960000) (lo:=952616436) (mid:=952616568) (hi:=952621713) (u:=132) (v:=5145) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673205760=952632034 :=
  positive_midpoint (a:=21672960000) (b:=21673205760) (c:=21673451520) (lo:=952621713) (mid:=952632034) (hi:=952642264) (u:=10321) (v:=10230) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673082880=952626869 :=
  positive_midpoint (a:=21672960000) (b:=21673082880) (c:=21673205760) (lo:=952621713) (mid:=952626869) (hi:=952632034) (u:=5156) (v:=5165) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673328640=952637129 :=
  positive_midpoint (a:=21673205760) (b:=21673328640) (c:=21673451520) (lo:=952632034) (mid:=952637129) (hi:=952642264) (u:=5095) (v:=5135) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675094666=952711656 :=
  positive_midpoint (a:=21673451520) (b:=21675094666) (c:=21676769280) (lo:=952642264) (mid:=952711656) (hi:=952782076) (u:=69392) (v:=70420) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674188800=952673438 :=
  positive_midpoint (a:=21673451520) (b:=21674188800) (c:=21675094666) (lo:=952642264) (mid:=952673438) (hi:=952711656) (u:=31174) (v:=38218) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673820160=952657882 :=
  positive_midpoint (a:=21673451520) (b:=21673820160) (c:=21674188800) (lo:=952642264) (mid:=952657882) (hi:=952673438) (u:=15618) (v:=15556) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673574400=952647463 :=
  positive_midpoint (a:=21673451520) (b:=21673574400) (c:=21673820160) (lo:=952642264) (mid:=952647463) (hi:=952657882) (u:=5199) (v:=10419) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673497431=952644230 :=
  positive_midpoint (a:=21673451520) (b:=21673497431) (c:=21673574400) (lo:=952642264) (mid:=952644230) (hi:=952647463) (u:=1966) (v:=3233) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673697280=952652564 :=
  positive_midpoint (a:=21673574400) (b:=21673697280) (c:=21673820160) (lo:=952647463) (mid:=952652564) (hi:=952657882) (u:=5101) (v:=5318) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674061134=952668036 :=
  positive_midpoint (a:=21673820160) (b:=21674061134) (c:=21674188800) (lo:=952657882) (mid:=952668036) (hi:=952673438) (u:=10154) (v:=5402) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21673943040=952663069 :=
  positive_midpoint (a:=21673820160) (b:=21673943040) (c:=21674061134) (lo:=952657882) (mid:=952663069) (hi:=952668036) (u:=5187) (v:=4967) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674065920=952668227 :=
  positive_midpoint (a:=21674061134) (b:=21674065920) (c:=21674188800) (lo:=952668036) (mid:=952668227) (hi:=952673438) (u:=191) (v:=5211) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674680320=952694307 :=
  positive_midpoint (a:=21674188800) (b:=21674680320) (c:=21675094666) (lo:=952673438) (mid:=952694307) (hi:=952711656) (u:=20869) (v:=17349) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674434560=952683892 :=
  positive_midpoint (a:=21674188800) (b:=21674434560) (c:=21674680320) (lo:=952673438) (mid:=952683892) (hi:=952694307) (u:=10454) (v:=10415) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674311680=952678708 :=
  positive_midpoint (a:=21674188800) (b:=21674311680) (c:=21674434560) (lo:=952673438) (mid:=952678708) (hi:=952683892) (u:=5270) (v:=5184) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674557440=952689053 :=
  positive_midpoint (a:=21674434560) (b:=21674557440) (c:=21674680320) (lo:=952683892) (mid:=952689053) (hi:=952694307) (u:=5161) (v:=5254) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674926080=952704547 :=
  positive_midpoint (a:=21674680320) (b:=21674926080) (c:=21675094666) (lo:=952694307) (mid:=952704547) (hi:=952711656) (u:=10240) (v:=7109) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21674803200=952699431 :=
  positive_midpoint (a:=21674680320) (b:=21674803200) (c:=21674926080) (lo:=952694307) (mid:=952699431) (hi:=952704547) (u:=5124) (v:=5116) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675048960=952709722 :=
  positive_midpoint (a:=21674926080) (b:=21675048960) (c:=21675094666) (lo:=952704547) (mid:=952709722) (hi:=952711656) (u:=5175) (v:=1934) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676032000=952750999 :=
  positive_midpoint (a:=21675094666) (b:=21676032000) (c:=21676769280) (lo:=952711656) (mid:=952750999) (hi:=952782076) (u:=39343) (v:=31077) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675540480=952730477 :=
  positive_midpoint (a:=21675094666) (b:=21675540480) (c:=21676032000) (lo:=952711656) (mid:=952730477) (hi:=952750999) (u:=18821) (v:=20522) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675294720=952720149 :=
  positive_midpoint (a:=21675094666) (b:=21675294720) (c:=21675540480) (lo:=952711656) (mid:=952720149) (hi:=952730477) (u:=8493) (v:=10328) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675171840=952714920 :=
  positive_midpoint (a:=21675094666) (b:=21675171840) (c:=21675294720) (lo:=952711656) (mid:=952714920) (hi:=952720149) (u:=3264) (v:=5229) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675417600=952725269 :=
  positive_midpoint (a:=21675294720) (b:=21675417600) (c:=21675540480) (lo:=952720149) (mid:=952725269) (hi:=952730477) (u:=5120) (v:=5208) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675786240=952740711 :=
  positive_midpoint (a:=21675540480) (b:=21675786240) (c:=21676032000) (lo:=952730477) (mid:=952740711) (hi:=952750999) (u:=10234) (v:=10288) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675663360=952735617 :=
  positive_midpoint (a:=21675540480) (b:=21675663360) (c:=21675786240) (lo:=952730477) (mid:=952735617) (hi:=952740711) (u:=5140) (v:=5094) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21675909120=952745845 :=
  positive_midpoint (a:=21675786240) (b:=21675909120) (c:=21676032000) (lo:=952740711) (mid:=952745845) (hi:=952750999) (u:=5134) (v:=5154) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676400640=952766501 :=
  positive_midpoint (a:=21676032000) (b:=21676400640) (c:=21676769280) (lo:=952750999) (mid:=952766501) (hi:=952782076) (u:=15502) (v:=15575) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676277760=952761307 :=
  positive_midpoint (a:=21676032000) (b:=21676277760) (c:=21676400640) (lo:=952750999) (mid:=952761307) (hi:=952766501) (u:=10308) (v:=5194) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676154880=952756127 :=
  positive_midpoint (a:=21676032000) (b:=21676154880) (c:=21676277760) (lo:=952750999) (mid:=952756127) (hi:=952761307) (u:=5128) (v:=5180) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676316241=952762971 :=
  positive_midpoint (a:=21676277760) (b:=21676316241) (c:=21676400640) (lo:=952761307) (mid:=952762971) (hi:=952766501) (u:=1664) (v:=3530) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676598162=952774833 :=
  positive_midpoint (a:=21676400640) (b:=21676598162) (c:=21676769280) (lo:=952766501) (mid:=952774833) (hi:=952782076) (u:=8332) (v:=7243) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676523520=952771622 :=
  positive_midpoint (a:=21676400640) (b:=21676523520) (c:=21676598162) (lo:=952766501) (mid:=952771622) (hi:=952774833) (u:=5121) (v:=3211) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21676646400=952776877 :=
  positive_midpoint (a:=21676598162) (b:=21676646400) (c:=21676769280) (lo:=952774833) (mid:=952776877) (hi:=952782076) (u:=2044) (v:=5199) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank461443FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21671148982:ℕ).primeCounting=952545843 := c8 h0 h1
theorem rank461441FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21671242910:ℕ).primeCounting=952549795 := c10 h0 h1
theorem rank461437FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21671430769:ℕ).primeCounting=952557693 := c12 h0 h1
theorem rank461413FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21672557990:ℕ).primeCounting=952604862 := c22 h0 h1
theorem rank461411FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21672651930:ℕ).primeCounting=952608736 := c24 h0 h1
theorem rank461407FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21672839813:ℕ).primeCounting=952616568 := c27 h0 h1
theorem rank461393FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21673497430:ℕ).primeCounting=952644230 := c33 h0 h1
theorem rank461381FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21674061133:ℕ).primeCounting=952668036 := c38 h0 h1
theorem rank461359FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21675094665:ℕ).primeCounting=952711656 := c48 h0 h1
theorem rank461333FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21676316240:ℕ).primeCounting=952762971 := c59 h0 h1
theorem rank461327FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21676598161:ℕ).primeCounting=952774833 := c62 h0 h1
end ConfirmedCensus21670256640To22173573120
