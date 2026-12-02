module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44822814720To45326131200Boundaries
import ConfirmedCensus44822814720To45326131200Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44822814720To45326131200
theorem c32 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826501120=1909196248 :=
  positive_midpoint (a:=44822814720) (b:=44826501120) (c:=44830384242) (lo:=1909045923) (mid:=1909196248) (hi:=1909354571) (u:=150325) (v:=158323) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824657920=1909121043 :=
  positive_midpoint (a:=44822814720) (b:=44824657920) (c:=44826501120) (lo:=1909045923) (mid:=1909121043) (hi:=1909196248) (u:=75120) (v:=75205) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823674880=1909080828 :=
  positive_midpoint (a:=44822814720) (b:=44823674880) (c:=44824657920) (lo:=1909045923) (mid:=1909080828) (hi:=1909121043) (u:=34905) (v:=40215) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823183360=1909060917 :=
  positive_midpoint (a:=44822814720) (b:=44823183360) (c:=44823674880) (lo:=1909045923) (mid:=1909060917) (hi:=1909080828) (u:=14994) (v:=19911) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823060480=1909055837 :=
  positive_midpoint (a:=44822814720) (b:=44823060480) (c:=44823183360) (lo:=1909045923) (mid:=1909055837) (hi:=1909060917) (u:=9914) (v:=5080) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44822937600=1909050911 :=
  positive_midpoint (a:=44822814720) (b:=44822937600) (c:=44823060480) (lo:=1909045923) (mid:=1909050911) (hi:=1909055837) (u:=4988) (v:=4926) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823150261=1909059532 :=
  positive_midpoint (a:=44823060480) (b:=44823150261) (c:=44823183360) (lo:=1909055837) (mid:=1909059532) (hi:=1909060917) (u:=3695) (v:=1385) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823429120=1909070953 :=
  positive_midpoint (a:=44823183360) (b:=44823429120) (c:=44823674880) (lo:=1909060917) (mid:=1909070953) (hi:=1909080828) (u:=10036) (v:=9875) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823306240=1909065943 :=
  positive_midpoint (a:=44823183360) (b:=44823306240) (c:=44823429120) (lo:=1909060917) (mid:=1909065943) (hi:=1909070953) (u:=5026) (v:=5010) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823552000=1909075832 :=
  positive_midpoint (a:=44823429120) (b:=44823552000) (c:=44823674880) (lo:=1909070953) (mid:=1909075832) (hi:=1909080828) (u:=4879) (v:=4996) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824166400=1909100896 :=
  positive_midpoint (a:=44823674880) (b:=44824166400) (c:=44824657920) (lo:=1909080828) (mid:=1909100896) (hi:=1909121043) (u:=20068) (v:=20147) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823920640=1909090966 :=
  positive_midpoint (a:=44823674880) (b:=44823920640) (c:=44824166400) (lo:=1909080828) (mid:=1909090966) (hi:=1909100896) (u:=10138) (v:=9930) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44823797760=1909085899 :=
  positive_midpoint (a:=44823674880) (b:=44823797760) (c:=44823920640) (lo:=1909080828) (mid:=1909085899) (hi:=1909090966) (u:=5071) (v:=5067) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824043520=1909095868 :=
  positive_midpoint (a:=44823920640) (b:=44824043520) (c:=44824166400) (lo:=1909090966) (mid:=1909095868) (hi:=1909100896) (u:=4902) (v:=5028) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824412160=1909110931 :=
  positive_midpoint (a:=44824166400) (b:=44824412160) (c:=44824657920) (lo:=1909100896) (mid:=1909110931) (hi:=1909121043) (u:=10035) (v:=10112) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824289280=1909105877 :=
  positive_midpoint (a:=44824166400) (b:=44824289280) (c:=44824412160) (lo:=1909100896) (mid:=1909105877) (hi:=1909110931) (u:=4981) (v:=5054) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824535040=1909115953 :=
  positive_midpoint (a:=44824412160) (b:=44824535040) (c:=44824657920) (lo:=1909110931) (mid:=1909115953) (hi:=1909121043) (u:=5022) (v:=5090) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825561329=1909157874 :=
  positive_midpoint (a:=44824657920) (b:=44825561329) (c:=44826501120) (lo:=1909121043) (mid:=1909157874) (hi:=1909196248) (u:=36831) (v:=38374) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825149440=1909141037 :=
  positive_midpoint (a:=44824657920) (b:=44825149440) (c:=44825561329) (lo:=1909121043) (mid:=1909141037) (hi:=1909157874) (u:=19994) (v:=16837) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824903680=1909131059 :=
  positive_midpoint (a:=44824657920) (b:=44824903680) (c:=44825149440) (lo:=1909121043) (mid:=1909131059) (hi:=1909141037) (u:=10016) (v:=9978) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44824780800=1909126074 :=
  positive_midpoint (a:=44824657920) (b:=44824780800) (c:=44824903680) (lo:=1909121043) (mid:=1909126074) (hi:=1909131059) (u:=5031) (v:=4985) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825026560=1909136055 :=
  positive_midpoint (a:=44824903680) (b:=44825026560) (c:=44825149440) (lo:=1909131059) (mid:=1909136055) (hi:=1909141037) (u:=4996) (v:=4982) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825395200=1909151162 :=
  positive_midpoint (a:=44825149440) (b:=44825395200) (c:=44825561329) (lo:=1909141037) (mid:=1909151162) (hi:=1909157874) (u:=10125) (v:=6712) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825272320=1909146120 :=
  positive_midpoint (a:=44825149440) (b:=44825272320) (c:=44825395200) (lo:=1909141037) (mid:=1909146120) (hi:=1909151162) (u:=5083) (v:=5042) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825518080=1909156119 :=
  positive_midpoint (a:=44825395200) (b:=44825518080) (c:=44825561329) (lo:=1909151162) (mid:=1909156119) (hi:=1909157874) (u:=4957) (v:=1755) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826009600=1909176199 :=
  positive_midpoint (a:=44825561329) (b:=44826009600) (c:=44826501120) (lo:=1909157874) (mid:=1909176199) (hi:=1909196248) (u:=18325) (v:=20049) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825763840=1909166113 :=
  positive_midpoint (a:=44825561329) (b:=44825763840) (c:=44826009600) (lo:=1909157874) (mid:=1909166113) (hi:=1909176199) (u:=8239) (v:=10086) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825640960=1909161123 :=
  positive_midpoint (a:=44825561329) (b:=44825640960) (c:=44825763840) (lo:=1909157874) (mid:=1909161123) (hi:=1909166113) (u:=3249) (v:=4990) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44825886720=1909171161 :=
  positive_midpoint (a:=44825763840) (b:=44825886720) (c:=44826009600) (lo:=1909166113) (mid:=1909171161) (hi:=1909176199) (u:=5048) (v:=5038) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826255360=1909186244 :=
  positive_midpoint (a:=44826009600) (b:=44826255360) (c:=44826501120) (lo:=1909176199) (mid:=1909186244) (hi:=1909196248) (u:=10045) (v:=10004) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826132480=1909181183 :=
  positive_midpoint (a:=44826009600) (b:=44826132480) (c:=44826255360) (lo:=1909176199) (mid:=1909181183) (hi:=1909186244) (u:=4984) (v:=5061) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826378240=1909191258 :=
  positive_midpoint (a:=44826255360) (b:=44826378240) (c:=44826501120) (lo:=1909186244) (mid:=1909191258) (hi:=1909196248) (u:=5014) (v:=4990) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828467200=1909276534 :=
  positive_midpoint (a:=44826501120) (b:=44828467200) (c:=44830384242) (lo:=1909196248) (mid:=1909276534) (hi:=1909354571) (u:=80286) (v:=78037) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827484160=1909236245 :=
  positive_midpoint (a:=44826501120) (b:=44827484160) (c:=44828467200) (lo:=1909196248) (mid:=1909236245) (hi:=1909276534) (u:=39997) (v:=40289) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826992640=1909216272 :=
  positive_midpoint (a:=44826501120) (b:=44826992640) (c:=44827484160) (lo:=1909196248) (mid:=1909216272) (hi:=1909236245) (u:=20024) (v:=19973) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826746880=1909206214 :=
  positive_midpoint (a:=44826501120) (b:=44826746880) (c:=44826992640) (lo:=1909196248) (mid:=1909206214) (hi:=1909216272) (u:=9966) (v:=10058) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826624000=1909201197 :=
  positive_midpoint (a:=44826501120) (b:=44826624000) (c:=44826746880) (lo:=1909196248) (mid:=1909201197) (hi:=1909206214) (u:=4949) (v:=5017) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44826869760=1909211301 :=
  positive_midpoint (a:=44826746880) (b:=44826869760) (c:=44826992640) (lo:=1909206214) (mid:=1909211301) (hi:=1909216272) (u:=5087) (v:=4971) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827238400=1909226313 :=
  positive_midpoint (a:=44826992640) (b:=44827238400) (c:=44827484160) (lo:=1909216272) (mid:=1909226313) (hi:=1909236245) (u:=10041) (v:=9932) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827115520=1909221286 :=
  positive_midpoint (a:=44826992640) (b:=44827115520) (c:=44827238400) (lo:=1909216272) (mid:=1909221286) (hi:=1909226313) (u:=5014) (v:=5027) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827361280=1909231291 :=
  positive_midpoint (a:=44827238400) (b:=44827361280) (c:=44827484160) (lo:=1909226313) (mid:=1909231291) (hi:=1909236245) (u:=4978) (v:=4954) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827975680=1909256424 :=
  positive_midpoint (a:=44827484160) (b:=44827975680) (c:=44828467200) (lo:=1909236245) (mid:=1909256424) (hi:=1909276534) (u:=20179) (v:=20110) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827729920=1909246378 :=
  positive_midpoint (a:=44827484160) (b:=44827729920) (c:=44827975680) (lo:=1909236245) (mid:=1909246378) (hi:=1909256424) (u:=10133) (v:=10046) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827607040=1909241351 :=
  positive_midpoint (a:=44827484160) (b:=44827607040) (c:=44827729920) (lo:=1909236245) (mid:=1909241351) (hi:=1909246378) (u:=5106) (v:=5027) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44827852800=1909251467 :=
  positive_midpoint (a:=44827729920) (b:=44827852800) (c:=44827975680) (lo:=1909246378) (mid:=1909251467) (hi:=1909256424) (u:=5089) (v:=4957) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828221440=1909266442 :=
  positive_midpoint (a:=44827975680) (b:=44828221440) (c:=44828467200) (lo:=1909256424) (mid:=1909266442) (hi:=1909276534) (u:=10018) (v:=10092) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828098560=1909261441 :=
  positive_midpoint (a:=44827975680) (b:=44828098560) (c:=44828221440) (lo:=1909256424) (mid:=1909261441) (hi:=1909266442) (u:=5017) (v:=5001) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828344320=1909271419 :=
  positive_midpoint (a:=44828221440) (b:=44828344320) (c:=44828467200) (lo:=1909266442) (mid:=1909271419) (hi:=1909276534) (u:=4977) (v:=5115) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829450240=1909316500 :=
  positive_midpoint (a:=44828467200) (b:=44829450240) (c:=44830384242) (lo:=1909276534) (mid:=1909316500) (hi:=1909354571) (u:=39966) (v:=38071) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828958720=1909296488 :=
  positive_midpoint (a:=44828467200) (b:=44828958720) (c:=44829450240) (lo:=1909276534) (mid:=1909296488) (hi:=1909316500) (u:=19954) (v:=20012) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828712960=1909286511 :=
  positive_midpoint (a:=44828467200) (b:=44828712960) (c:=44828958720) (lo:=1909276534) (mid:=1909286511) (hi:=1909296488) (u:=9977) (v:=9977) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828590080=1909281521 :=
  positive_midpoint (a:=44828467200) (b:=44828590080) (c:=44828712960) (lo:=1909276534) (mid:=1909281521) (hi:=1909286511) (u:=4987) (v:=4990) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44828835840=1909291504 :=
  positive_midpoint (a:=44828712960) (b:=44828835840) (c:=44828958720) (lo:=1909286511) (mid:=1909291504) (hi:=1909296488) (u:=4993) (v:=4984) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829204480=1909306507 :=
  positive_midpoint (a:=44828958720) (b:=44829204480) (c:=44829450240) (lo:=1909296488) (mid:=1909306507) (hi:=1909316500) (u:=10019) (v:=9993) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829081600=1909301546 :=
  positive_midpoint (a:=44828958720) (b:=44829081600) (c:=44829204480) (lo:=1909296488) (mid:=1909301546) (hi:=1909306507) (u:=5058) (v:=4961) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829327360=1909311494 :=
  positive_midpoint (a:=44829204480) (b:=44829327360) (c:=44829450240) (lo:=1909306507) (mid:=1909311494) (hi:=1909316500) (u:=4987) (v:=5006) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829941760=1909336354 :=
  positive_midpoint (a:=44829450240) (b:=44829941760) (c:=44830384242) (lo:=1909316500) (mid:=1909336354) (hi:=1909354571) (u:=19854) (v:=18217) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829696000=1909326442 :=
  positive_midpoint (a:=44829450240) (b:=44829696000) (c:=44829941760) (lo:=1909316500) (mid:=1909326442) (hi:=1909336354) (u:=9942) (v:=9912) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829573120=1909321429 :=
  positive_midpoint (a:=44829450240) (b:=44829573120) (c:=44829696000) (lo:=1909316500) (mid:=1909321429) (hi:=1909326442) (u:=4929) (v:=5013) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44829818880=1909331439 :=
  positive_midpoint (a:=44829696000) (b:=44829818880) (c:=44829941760) (lo:=1909326442) (mid:=1909331439) (hi:=1909336354) (u:=4997) (v:=4915) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44830187520=1909346508 :=
  positive_midpoint (a:=44829941760) (b:=44830187520) (c:=44830384242) (lo:=1909336354) (mid:=1909346508) (hi:=1909354571) (u:=10154) (v:=8063) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44830064640=1909341455 :=
  positive_midpoint (a:=44829941760) (b:=44830064640) (c:=44830187520) (lo:=1909336354) (mid:=1909341455) (hi:=1909346508) (u:=5101) (v:=5053) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44830310400=1909351518 :=
  positive_midpoint (a:=44830187520) (b:=44830310400) (c:=44830384242) (lo:=1909346508) (mid:=1909351518) (hi:=1909354571) (u:=5010) (v:=3053) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank223099FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44823150260:ℕ).primeCounting=1909059532 := c3 h0 h1
theorem rank223087FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44825561328:ℕ).primeCounting=1909157874 := c24 h0 h1
end ConfirmedCensus44822814720To45326131200
