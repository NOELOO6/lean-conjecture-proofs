module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44319498240To44822814720Boundaries
import ConfirmedCensus44319498240To44822814720Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44319498240To44822814720
theorem c32 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323184640=1888668419 :=
  positive_midpoint (a:=44319498240) (b:=44323184640) (c:=44326748160) (lo:=1888518244) (mid:=1888668419) (hi:=1888813657) (u:=150175) (v:=145238) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321341440=1888593253 :=
  positive_midpoint (a:=44319498240) (b:=44321341440) (c:=44323184640) (lo:=1888518244) (mid:=1888593253) (hi:=1888668419) (u:=75009) (v:=75166) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320481280=1888558322 :=
  positive_midpoint (a:=44319498240) (b:=44320481280) (c:=44321341440) (lo:=1888518244) (mid:=1888558322) (hi:=1888593253) (u:=40078) (v:=34931) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44319989760=1888538251 :=
  positive_midpoint (a:=44319498240) (b:=44319989760) (c:=44320481280) (lo:=1888518244) (mid:=1888538251) (hi:=1888558322) (u:=20007) (v:=20071) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44319744000=1888528318 :=
  positive_midpoint (a:=44319498240) (b:=44319744000) (c:=44319989760) (lo:=1888518244) (mid:=1888528318) (hi:=1888538251) (u:=10074) (v:=9933) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44319621120=1888523255 :=
  positive_midpoint (a:=44319498240) (b:=44319621120) (c:=44319744000) (lo:=1888518244) (mid:=1888523255) (hi:=1888528318) (u:=5011) (v:=5063) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44319866880=1888533272 :=
  positive_midpoint (a:=44319744000) (b:=44319866880) (c:=44319989760) (lo:=1888528318) (mid:=1888533272) (hi:=1888538251) (u:=4954) (v:=4979) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320235520=1888548301 :=
  positive_midpoint (a:=44319989760) (b:=44320235520) (c:=44320481280) (lo:=1888538251) (mid:=1888548301) (hi:=1888558322) (u:=10050) (v:=10021) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320112640=1888543209 :=
  positive_midpoint (a:=44319989760) (b:=44320112640) (c:=44320235520) (lo:=1888538251) (mid:=1888543209) (hi:=1888548301) (u:=4958) (v:=5092) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320358400=1888553333 :=
  positive_midpoint (a:=44320235520) (b:=44320358400) (c:=44320481280) (lo:=1888548301) (mid:=1888553333) (hi:=1888558322) (u:=5032) (v:=4989) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320849920=1888573276 :=
  positive_midpoint (a:=44320481280) (b:=44320849920) (c:=44321341440) (lo:=1888558322) (mid:=1888573276) (hi:=1888593253) (u:=14954) (v:=19977) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320604160=1888563321 :=
  positive_midpoint (a:=44320481280) (b:=44320604160) (c:=44320849920) (lo:=1888558322) (mid:=1888563321) (hi:=1888573276) (u:=4999) (v:=9955) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320543902=1888560848 :=
  positive_midpoint (a:=44320481280) (b:=44320543902) (c:=44320604160) (lo:=1888558322) (mid:=1888560848) (hi:=1888563321) (u:=2526) (v:=2473) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320727040=1888568329 :=
  positive_midpoint (a:=44320604160) (b:=44320727040) (c:=44320849920) (lo:=1888563321) (mid:=1888568329) (hi:=1888573276) (u:=5008) (v:=4947) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321095680=1888583208 :=
  positive_midpoint (a:=44320849920) (b:=44321095680) (c:=44321341440) (lo:=1888573276) (mid:=1888583208) (hi:=1888593253) (u:=9932) (v:=10045) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44320972800=1888578252 :=
  positive_midpoint (a:=44320849920) (b:=44320972800) (c:=44321095680) (lo:=1888573276) (mid:=1888578252) (hi:=1888583208) (u:=4976) (v:=4956) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321218560=1888588256 :=
  positive_midpoint (a:=44321095680) (b:=44321218560) (c:=44321341440) (lo:=1888583208) (mid:=1888588256) (hi:=1888593253) (u:=5048) (v:=4997) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322324480=1888633281 :=
  positive_midpoint (a:=44321341440) (b:=44322324480) (c:=44323184640) (lo:=1888593253) (mid:=1888633281) (hi:=1888668419) (u:=40028) (v:=35138) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321832960=1888613290 :=
  positive_midpoint (a:=44321341440) (b:=44321832960) (c:=44322324480) (lo:=1888593253) (mid:=1888613290) (hi:=1888633281) (u:=20037) (v:=19991) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321587200=1888603182 :=
  positive_midpoint (a:=44321341440) (b:=44321587200) (c:=44321832960) (lo:=1888593253) (mid:=1888603182) (hi:=1888613290) (u:=9929) (v:=10108) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321464320=1888598265 :=
  positive_midpoint (a:=44321341440) (b:=44321464320) (c:=44321587200) (lo:=1888593253) (mid:=1888598265) (hi:=1888603182) (u:=5012) (v:=4917) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321710080=1888608266 :=
  positive_midpoint (a:=44321587200) (b:=44321710080) (c:=44321832960) (lo:=1888603182) (mid:=1888608266) (hi:=1888613290) (u:=5084) (v:=5024) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322078720=1888623292 :=
  positive_midpoint (a:=44321832960) (b:=44322078720) (c:=44322324480) (lo:=1888613290) (mid:=1888623292) (hi:=1888633281) (u:=10002) (v:=9989) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44321955840=1888618312 :=
  positive_midpoint (a:=44321832960) (b:=44321955840) (c:=44322078720) (lo:=1888613290) (mid:=1888618312) (hi:=1888623292) (u:=5022) (v:=4980) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322201600=1888628282 :=
  positive_midpoint (a:=44322078720) (b:=44322201600) (c:=44322324480) (lo:=1888623292) (mid:=1888628282) (hi:=1888633281) (u:=4990) (v:=4999) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322693120=1888648462 :=
  positive_midpoint (a:=44322324480) (b:=44322693120) (c:=44323184640) (lo:=1888633281) (mid:=1888648462) (hi:=1888668419) (u:=15181) (v:=19957) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322508300=1888640870 :=
  positive_midpoint (a:=44322324480) (b:=44322508300) (c:=44322693120) (lo:=1888633281) (mid:=1888640870) (hi:=1888648462) (u:=7589) (v:=7592) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322447360=1888638299 :=
  positive_midpoint (a:=44322324480) (b:=44322447360) (c:=44322508300) (lo:=1888633281) (mid:=1888638299) (hi:=1888640870) (u:=5018) (v:=2571) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322570240=1888643415 :=
  positive_midpoint (a:=44322508300) (b:=44322570240) (c:=44322693120) (lo:=1888640870) (mid:=1888643415) (hi:=1888648462) (u:=2545) (v:=5047) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322938880=1888658439 :=
  positive_midpoint (a:=44322693120) (b:=44322938880) (c:=44323184640) (lo:=1888648462) (mid:=1888658439) (hi:=1888668419) (u:=9977) (v:=9980) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44322816000=1888653456 :=
  positive_midpoint (a:=44322693120) (b:=44322816000) (c:=44322938880) (lo:=1888648462) (mid:=1888653456) (hi:=1888658439) (u:=4994) (v:=4983) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323061760=1888663480 :=
  positive_midpoint (a:=44322938880) (b:=44323061760) (c:=44323184640) (lo:=1888658439) (mid:=1888663480) (hi:=1888668419) (u:=5041) (v:=4939) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324904960=1888738393 :=
  positive_midpoint (a:=44323184640) (b:=44324904960) (c:=44326748160) (lo:=1888668419) (mid:=1888738393) (hi:=1888813657) (u:=69974) (v:=75264) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324044800=1888703513 :=
  positive_midpoint (a:=44323184640) (b:=44324044800) (c:=44324904960) (lo:=1888668419) (mid:=1888703513) (hi:=1888738393) (u:=35094) (v:=34880) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323676160=1888688395 :=
  positive_midpoint (a:=44323184640) (b:=44323676160) (c:=44324044800) (lo:=1888668419) (mid:=1888688395) (hi:=1888703513) (u:=19976) (v:=15118) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323430400=1888678487 :=
  positive_midpoint (a:=44323184640) (b:=44323430400) (c:=44323676160) (lo:=1888668419) (mid:=1888678487) (hi:=1888688395) (u:=10068) (v:=9908) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323307520=1888673451 :=
  positive_midpoint (a:=44323184640) (b:=44323307520) (c:=44323430400) (lo:=1888668419) (mid:=1888673451) (hi:=1888678487) (u:=5032) (v:=5036) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323553280=1888683392 :=
  positive_midpoint (a:=44323430400) (b:=44323553280) (c:=44323676160) (lo:=1888678487) (mid:=1888683392) (hi:=1888688395) (u:=4905) (v:=5003) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323799040=1888693519 :=
  positive_midpoint (a:=44323676160) (b:=44323799040) (c:=44324044800) (lo:=1888688395) (mid:=1888693519) (hi:=1888703513) (u:=5124) (v:=9994) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323687022=1888688857 :=
  positive_midpoint (a:=44323676160) (b:=44323687022) (c:=44323799040) (lo:=1888688395) (mid:=1888688857) (hi:=1888693519) (u:=462) (v:=4662) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44323921920=1888698569 :=
  positive_midpoint (a:=44323799040) (b:=44323921920) (c:=44324044800) (lo:=1888693519) (mid:=1888698569) (hi:=1888703513) (u:=5050) (v:=4944) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324413440=1888718397 :=
  positive_midpoint (a:=44324044800) (b:=44324413440) (c:=44324904960) (lo:=1888703513) (mid:=1888718397) (hi:=1888738393) (u:=14884) (v:=19996) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324167680=1888708497 :=
  positive_midpoint (a:=44324044800) (b:=44324167680) (c:=44324413440) (lo:=1888703513) (mid:=1888708497) (hi:=1888718397) (u:=4984) (v:=9900) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324079943=1888704940 :=
  positive_midpoint (a:=44324044800) (b:=44324079943) (c:=44324167680) (lo:=1888703513) (mid:=1888704940) (hi:=1888708497) (u:=1427) (v:=3557) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324290560=1888713414 :=
  positive_midpoint (a:=44324167680) (b:=44324290560) (c:=44324413440) (lo:=1888708497) (mid:=1888713414) (hi:=1888718397) (u:=4917) (v:=4983) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324659200=1888728494 :=
  positive_midpoint (a:=44324413440) (b:=44324659200) (c:=44324904960) (lo:=1888718397) (mid:=1888728494) (hi:=1888738393) (u:=10097) (v:=9899) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324536320=1888723420 :=
  positive_midpoint (a:=44324413440) (b:=44324536320) (c:=44324659200) (lo:=1888718397) (mid:=1888723420) (hi:=1888728494) (u:=5023) (v:=5074) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44324782080=1888733429 :=
  positive_midpoint (a:=44324659200) (b:=44324782080) (c:=44324904960) (lo:=1888728494) (mid:=1888733429) (hi:=1888738393) (u:=4935) (v:=4964) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325888000=1888778562 :=
  positive_midpoint (a:=44324904960) (b:=44325888000) (c:=44326748160) (lo:=1888738393) (mid:=1888778562) (hi:=1888813657) (u:=40169) (v:=35095) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325396480=1888758523 :=
  positive_midpoint (a:=44324904960) (b:=44325396480) (c:=44325888000) (lo:=1888738393) (mid:=1888758523) (hi:=1888778562) (u:=20130) (v:=20039) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325150720=1888748414 :=
  positive_midpoint (a:=44324904960) (b:=44325150720) (c:=44325396480) (lo:=1888738393) (mid:=1888748414) (hi:=1888758523) (u:=10021) (v:=10109) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325027840=1888743365 :=
  positive_midpoint (a:=44324904960) (b:=44325027840) (c:=44325150720) (lo:=1888738393) (mid:=1888743365) (hi:=1888748414) (u:=4972) (v:=5049) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325273600=1888753481 :=
  positive_midpoint (a:=44325150720) (b:=44325273600) (c:=44325396480) (lo:=1888748414) (mid:=1888753481) (hi:=1888758523) (u:=5067) (v:=5042) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325642240=1888768491 :=
  positive_midpoint (a:=44325396480) (b:=44325642240) (c:=44325888000) (lo:=1888758523) (mid:=1888768491) (hi:=1888778562) (u:=9968) (v:=10071) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325519360=1888763477 :=
  positive_midpoint (a:=44325396480) (b:=44325519360) (c:=44325642240) (lo:=1888758523) (mid:=1888763477) (hi:=1888768491) (u:=4954) (v:=5014) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44325765120=1888773485 :=
  positive_midpoint (a:=44325642240) (b:=44325765120) (c:=44325888000) (lo:=1888768491) (mid:=1888773485) (hi:=1888778562) (u:=4994) (v:=5077) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326256640=1888793608 :=
  positive_midpoint (a:=44325888000) (b:=44326256640) (c:=44326748160) (lo:=1888778562) (mid:=1888793608) (hi:=1888813657) (u:=15046) (v:=20049) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326044655=1888785008 :=
  positive_midpoint (a:=44325888000) (b:=44326044655) (c:=44326256640) (lo:=1888778562) (mid:=1888785008) (hi:=1888793608) (u:=6446) (v:=8600) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326010880=1888783621 :=
  positive_midpoint (a:=44325888000) (b:=44326010880) (c:=44326044655) (lo:=1888778562) (mid:=1888783621) (hi:=1888785008) (u:=5059) (v:=1387) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326133760=1888788637 :=
  positive_midpoint (a:=44326044655) (b:=44326133760) (c:=44326256640) (lo:=1888785008) (mid:=1888788637) (hi:=1888793608) (u:=3629) (v:=4971) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326502400=1888803616 :=
  positive_midpoint (a:=44326256640) (b:=44326502400) (c:=44326748160) (lo:=1888793608) (mid:=1888803616) (hi:=1888813657) (u:=10008) (v:=10041) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326379520=1888798668 :=
  positive_midpoint (a:=44326256640) (b:=44326379520) (c:=44326502400) (lo:=1888793608) (mid:=1888798668) (hi:=1888803616) (u:=5060) (v:=4948) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326625280=1888808619 :=
  positive_midpoint (a:=44326502400) (b:=44326625280) (c:=44326748160) (lo:=1888803616) (mid:=1888808619) (hi:=1888813657) (u:=5003) (v:=5038) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank225629FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44320543901:ℕ).primeCounting=1888560848 := c9 h0 h1
theorem rank225619FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44322508299:ℕ).primeCounting=1888640870 := c26 h0 h1
theorem rank225613FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44323687021:ℕ).primeCounting=1888688857 := c37 h0 h1
theorem rank225611FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44324079942:ℕ).primeCounting=1888704940 := c41 h0 h1
theorem rank225601FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44326044654:ℕ).primeCounting=1888785008 := c58 h0 h1
end ConfirmedCensus44319498240To44822814720
