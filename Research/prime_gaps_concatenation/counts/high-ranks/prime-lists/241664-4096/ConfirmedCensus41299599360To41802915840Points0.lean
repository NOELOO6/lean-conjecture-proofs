module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c32 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303285760=1765304355 :=
  positive_midpoint (a:=41299599360) (b:=41303285760) (c:=41306972160) (lo:=1765153476) (mid:=1765304355) (hi:=1765455386) (u:=150879) (v:=151031) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301442560=1765228980 :=
  positive_midpoint (a:=41299599360) (b:=41301442560) (c:=41303285760) (lo:=1765153476) (mid:=1765228980) (hi:=1765304355) (u:=75504) (v:=75375) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300459520=1765188723 :=
  positive_midpoint (a:=41299599360) (b:=41300459520) (c:=41301442560) (lo:=1765153476) (mid:=1765188723) (hi:=1765228980) (u:=35247) (v:=40257) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300090880=1765173616 :=
  positive_midpoint (a:=41299599360) (b:=41300090880) (c:=41300459520) (lo:=1765153476) (mid:=1765173616) (hi:=1765188723) (u:=20140) (v:=15107) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41299845120=1765163548 :=
  positive_midpoint (a:=41299599360) (b:=41299845120) (c:=41300090880) (lo:=1765153476) (mid:=1765163548) (hi:=1765173616) (u:=10072) (v:=10068) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41299722240=1765158517 :=
  positive_midpoint (a:=41299599360) (b:=41299722240) (c:=41299845120) (lo:=1765153476) (mid:=1765158517) (hi:=1765163548) (u:=5041) (v:=5031) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41299968000=1765168588 :=
  positive_midpoint (a:=41299845120) (b:=41299968000) (c:=41300090880) (lo:=1765163548) (mid:=1765168588) (hi:=1765173616) (u:=5040) (v:=5028) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300298602=1765182171 :=
  positive_midpoint (a:=41300090880) (b:=41300298602) (c:=41300459520) (lo:=1765173616) (mid:=1765182171) (hi:=1765188723) (u:=8555) (v:=6552) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300213760=1765178733 :=
  positive_midpoint (a:=41300090880) (b:=41300213760) (c:=41300298602) (lo:=1765173616) (mid:=1765178733) (hi:=1765182171) (u:=5117) (v:=3438) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300336640=1765183736 :=
  positive_midpoint (a:=41300298602) (b:=41300336640) (c:=41300459520) (lo:=1765182171) (mid:=1765183736) (hi:=1765188723) (u:=1565) (v:=4987) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300951040=1765208773 :=
  positive_midpoint (a:=41300459520) (b:=41300951040) (c:=41301442560) (lo:=1765188723) (mid:=1765208773) (hi:=1765228980) (u:=20050) (v:=20207) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300705280=1765198751 :=
  positive_midpoint (a:=41300459520) (b:=41300705280) (c:=41300951040) (lo:=1765188723) (mid:=1765198751) (hi:=1765208773) (u:=10028) (v:=10022) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300582400=1765193742 :=
  positive_midpoint (a:=41300459520) (b:=41300582400) (c:=41300705280) (lo:=1765188723) (mid:=1765193742) (hi:=1765198751) (u:=5019) (v:=5009) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41300828160=1765203749 :=
  positive_midpoint (a:=41300705280) (b:=41300828160) (c:=41300951040) (lo:=1765198751) (mid:=1765203749) (hi:=1765208773) (u:=4998) (v:=5024) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301196800=1765218858 :=
  positive_midpoint (a:=41300951040) (b:=41301196800) (c:=41301442560) (lo:=1765208773) (mid:=1765218858) (hi:=1765228980) (u:=10085) (v:=10122) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301073920=1765213812 :=
  positive_midpoint (a:=41300951040) (b:=41301073920) (c:=41301196800) (lo:=1765208773) (mid:=1765213812) (hi:=1765218858) (u:=5039) (v:=5046) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301319680=1765223906 :=
  positive_midpoint (a:=41301196800) (b:=41301319680) (c:=41301442560) (lo:=1765218858) (mid:=1765223906) (hi:=1765228980) (u:=5048) (v:=5074) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302302720=1765264075 :=
  positive_midpoint (a:=41301442560) (b:=41302302720) (c:=41303285760) (lo:=1765228980) (mid:=1765264075) (hi:=1765304355) (u:=35095) (v:=40280) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301934080=1765249048 :=
  positive_midpoint (a:=41301442560) (b:=41301934080) (c:=41302302720) (lo:=1765228980) (mid:=1765249048) (hi:=1765264075) (u:=20068) (v:=15027) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301688320=1765239048 :=
  positive_midpoint (a:=41301442560) (b:=41301688320) (c:=41301934080) (lo:=1765228980) (mid:=1765239048) (hi:=1765249048) (u:=10068) (v:=10000) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301565440=1765234019 :=
  positive_midpoint (a:=41301442560) (b:=41301565440) (c:=41301688320) (lo:=1765228980) (mid:=1765234019) (hi:=1765239048) (u:=5039) (v:=5029) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41301811200=1765244049 :=
  positive_midpoint (a:=41301688320) (b:=41301811200) (c:=41301934080) (lo:=1765239048) (mid:=1765244049) (hi:=1765249048) (u:=5001) (v:=4999) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302056960=1765254088 :=
  positive_midpoint (a:=41301934080) (b:=41302056960) (c:=41302302720) (lo:=1765249048) (mid:=1765254088) (hi:=1765264075) (u:=5040) (v:=9987) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302004387=1765251905 :=
  positive_midpoint (a:=41301934080) (b:=41302004387) (c:=41302056960) (lo:=1765249048) (mid:=1765251905) (hi:=1765254088) (u:=2857) (v:=2183) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302179840=1765259073 :=
  positive_midpoint (a:=41302056960) (b:=41302179840) (c:=41302302720) (lo:=1765254088) (mid:=1765259073) (hi:=1765264075) (u:=4985) (v:=5002) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302794240=1765284231 :=
  positive_midpoint (a:=41302302720) (b:=41302794240) (c:=41303285760) (lo:=1765264075) (mid:=1765284231) (hi:=1765304355) (u:=20156) (v:=20124) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302548480=1765274230 :=
  positive_midpoint (a:=41302302720) (b:=41302548480) (c:=41302794240) (lo:=1765264075) (mid:=1765274230) (hi:=1765284231) (u:=10155) (v:=10001) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302425600=1765269163 :=
  positive_midpoint (a:=41302302720) (b:=41302425600) (c:=41302548480) (lo:=1765264075) (mid:=1765269163) (hi:=1765274230) (u:=5088) (v:=5067) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302671360=1765279224 :=
  positive_midpoint (a:=41302548480) (b:=41302671360) (c:=41302794240) (lo:=1765274230) (mid:=1765279224) (hi:=1765284231) (u:=4994) (v:=5007) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303040000=1765294288 :=
  positive_midpoint (a:=41302794240) (b:=41303040000) (c:=41303285760) (lo:=1765284231) (mid:=1765294288) (hi:=1765304355) (u:=10057) (v:=10067) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41302917120=1765289232 :=
  positive_midpoint (a:=41302794240) (b:=41302917120) (c:=41303040000) (lo:=1765284231) (mid:=1765289232) (hi:=1765294288) (u:=5001) (v:=5056) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303162880=1765299302 :=
  positive_midpoint (a:=41303040000) (b:=41303162880) (c:=41303285760) (lo:=1765294288) (mid:=1765299302) (hi:=1765304355) (u:=5014) (v:=5053) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305128960=1765380014 :=
  positive_midpoint (a:=41303285760) (b:=41305128960) (c:=41306972160) (lo:=1765304355) (mid:=1765380014) (hi:=1765455386) (u:=75659) (v:=75372) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304268800=1765344565 :=
  positive_midpoint (a:=41303285760) (b:=41304268800) (c:=41305128960) (lo:=1765304355) (mid:=1765344565) (hi:=1765380014) (u:=40210) (v:=35449) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303777280=1765324565 :=
  positive_midpoint (a:=41303285760) (b:=41303777280) (c:=41304268800) (lo:=1765304355) (mid:=1765324565) (hi:=1765344565) (u:=20210) (v:=20000) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303531520=1765314453 :=
  positive_midpoint (a:=41303285760) (b:=41303531520) (c:=41303777280) (lo:=1765304355) (mid:=1765314453) (hi:=1765324565) (u:=10098) (v:=10112) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303408640=1765309400 :=
  positive_midpoint (a:=41303285760) (b:=41303408640) (c:=41303531520) (lo:=1765304355) (mid:=1765309400) (hi:=1765314453) (u:=5045) (v:=5053) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303654400=1765319527 :=
  positive_midpoint (a:=41303531520) (b:=41303654400) (c:=41303777280) (lo:=1765314453) (mid:=1765319527) (hi:=1765324565) (u:=5074) (v:=5038) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304023040=1765334568 :=
  positive_midpoint (a:=41303777280) (b:=41304023040) (c:=41304268800) (lo:=1765324565) (mid:=1765334568) (hi:=1765344565) (u:=10003) (v:=9997) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41303900160=1765329616 :=
  positive_midpoint (a:=41303777280) (b:=41303900160) (c:=41304023040) (lo:=1765324565) (mid:=1765329616) (hi:=1765334568) (u:=5051) (v:=4952) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304145920=1765339567 :=
  positive_midpoint (a:=41304023040) (b:=41304145920) (c:=41304268800) (lo:=1765334568) (mid:=1765339567) (hi:=1765344565) (u:=4999) (v:=4998) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304760320=1765364913 :=
  positive_midpoint (a:=41304268800) (b:=41304760320) (c:=41305128960) (lo:=1765344565) (mid:=1765364913) (hi:=1765380014) (u:=20348) (v:=15101) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304514560=1765354778 :=
  positive_midpoint (a:=41304268800) (b:=41304514560) (c:=41304760320) (lo:=1765344565) (mid:=1765354778) (hi:=1765364913) (u:=10213) (v:=10135) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304391680=1765349678 :=
  positive_midpoint (a:=41304268800) (b:=41304391680) (c:=41304514560) (lo:=1765344565) (mid:=1765349678) (hi:=1765354778) (u:=5113) (v:=5100) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304637440=1765359844 :=
  positive_midpoint (a:=41304514560) (b:=41304637440) (c:=41304760320) (lo:=1765354778) (mid:=1765359844) (hi:=1765364913) (u:=5066) (v:=5069) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305006080=1765374955 :=
  positive_midpoint (a:=41304760320) (b:=41305006080) (c:=41305128960) (lo:=1765364913) (mid:=1765374955) (hi:=1765380014) (u:=10042) (v:=5059) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41304883200=1765369949 :=
  positive_midpoint (a:=41304760320) (b:=41304883200) (c:=41305006080) (lo:=1765364913) (mid:=1765369949) (hi:=1765374955) (u:=5036) (v:=5006) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305075155=1765377789 :=
  positive_midpoint (a:=41305006080) (b:=41305075155) (c:=41305128960) (lo:=1765374955) (mid:=1765377789) (hi:=1765380014) (u:=2834) (v:=2225) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306112000=1765420313 :=
  positive_midpoint (a:=41305128960) (b:=41306112000) (c:=41306972160) (lo:=1765380014) (mid:=1765420313) (hi:=1765455386) (u:=40299) (v:=35073) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305620480=1765400117 :=
  positive_midpoint (a:=41305128960) (b:=41305620480) (c:=41306112000) (lo:=1765380014) (mid:=1765400117) (hi:=1765420313) (u:=20103) (v:=20196) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305374720=1765390041 :=
  positive_midpoint (a:=41305128960) (b:=41305374720) (c:=41305620480) (lo:=1765380014) (mid:=1765390041) (hi:=1765400117) (u:=10027) (v:=10076) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305251840=1765385085 :=
  positive_midpoint (a:=41305128960) (b:=41305251840) (c:=41305374720) (lo:=1765380014) (mid:=1765385085) (hi:=1765390041) (u:=5071) (v:=4956) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305497600=1765395036 :=
  positive_midpoint (a:=41305374720) (b:=41305497600) (c:=41305620480) (lo:=1765390041) (mid:=1765395036) (hi:=1765400117) (u:=4995) (v:=5081) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305866240=1765410218 :=
  positive_midpoint (a:=41305620480) (b:=41305866240) (c:=41306112000) (lo:=1765400117) (mid:=1765410218) (hi:=1765420313) (u:=10101) (v:=10095) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305743360=1765405139 :=
  positive_midpoint (a:=41305620480) (b:=41305743360) (c:=41305866240) (lo:=1765400117) (mid:=1765405139) (hi:=1765410218) (u:=5022) (v:=5079) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41305989120=1765415296 :=
  positive_midpoint (a:=41305866240) (b:=41305989120) (c:=41306112000) (lo:=1765410218) (mid:=1765415296) (hi:=1765420313) (u:=5078) (v:=5017) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306480640=1765435298 :=
  positive_midpoint (a:=41306112000) (b:=41306480640) (c:=41306972160) (lo:=1765420313) (mid:=1765435298) (hi:=1765455386) (u:=14985) (v:=20088) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306357760=1765430283 :=
  positive_midpoint (a:=41306112000) (b:=41306357760) (c:=41306480640) (lo:=1765420313) (mid:=1765430283) (hi:=1765435298) (u:=9970) (v:=5015) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306234880=1765425267 :=
  positive_midpoint (a:=41306112000) (b:=41306234880) (c:=41306357760) (lo:=1765420313) (mid:=1765425267) (hi:=1765430283) (u:=4954) (v:=5016) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306440088=1765433615 :=
  positive_midpoint (a:=41306357760) (b:=41306440088) (c:=41306480640) (lo:=1765430283) (mid:=1765433615) (hi:=1765435298) (u:=3332) (v:=1683) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306726400=1765445283 :=
  positive_midpoint (a:=41306480640) (b:=41306726400) (c:=41306972160) (lo:=1765435298) (mid:=1765445283) (hi:=1765455386) (u:=9985) (v:=10103) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306603520=1765440221 :=
  positive_midpoint (a:=41306480640) (b:=41306603520) (c:=41306726400) (lo:=1765435298) (mid:=1765440221) (hi:=1765445283) (u:=4923) (v:=5062) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306849280=1765450277 :=
  positive_midpoint (a:=41306726400) (b:=41306849280) (c:=41306972160) (lo:=1765445283) (mid:=1765450277) (hi:=1765455386) (u:=4994) (v:=5109) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank242129FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41300298601:ℕ).primeCounting=1765182171 := c6 h0 h1
theorem rank242119FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41302004386:ℕ).primeCounting=1765251905 := c21 h0 h1
theorem rank242101FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41305075154:ℕ).primeCounting=1765377789 := c47 h0 h1
theorem rank242093FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41306440087:ℕ).primeCounting=1765433615 := c59 h0 h1
end ConfirmedCensus41299599360To41802915840
