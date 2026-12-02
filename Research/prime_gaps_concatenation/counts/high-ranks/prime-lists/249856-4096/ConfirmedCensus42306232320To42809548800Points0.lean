module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42306232320To42809548800Boundaries
import ConfirmedCensus42306232320To42809548800Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42306232320To42809548800
theorem c32 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310164480=1806477590 :=
  positive_midpoint (a:=42306232320) (b:=42310164480) (c:=42313850880) (lo:=1806317230) (mid:=1806477590) (hi:=1806628264) (u:=160360) (v:=150674) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308198400=1806397357 :=
  positive_midpoint (a:=42306232320) (b:=42308198400) (c:=42310164480) (lo:=1806317230) (mid:=1806397357) (hi:=1806477590) (u:=80127) (v:=80233) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307215360=1806357383 :=
  positive_midpoint (a:=42306232320) (b:=42307215360) (c:=42308198400) (lo:=1806317230) (mid:=1806357383) (hi:=1806397357) (u:=40153) (v:=39974) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306723840=1806337389 :=
  positive_midpoint (a:=42306232320) (b:=42306723840) (c:=42307215360) (lo:=1806317230) (mid:=1806337389) (hi:=1806357383) (u:=20159) (v:=19994) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306478080=1806327270 :=
  positive_midpoint (a:=42306232320) (b:=42306478080) (c:=42306723840) (lo:=1806317230) (mid:=1806327270) (hi:=1806337389) (u:=10040) (v:=10119) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306355200=1806322234 :=
  positive_midpoint (a:=42306232320) (b:=42306355200) (c:=42306478080) (lo:=1806317230) (mid:=1806322234) (hi:=1806327270) (u:=5004) (v:=5036) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306600960=1806332336 :=
  positive_midpoint (a:=42306478080) (b:=42306600960) (c:=42306723840) (lo:=1806327270) (mid:=1806332336) (hi:=1806337389) (u:=5066) (v:=5053) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306969600=1806347358 :=
  positive_midpoint (a:=42306723840) (b:=42306969600) (c:=42307215360) (lo:=1806337389) (mid:=1806347358) (hi:=1806357383) (u:=9969) (v:=10025) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306846720=1806342329 :=
  positive_midpoint (a:=42306723840) (b:=42306846720) (c:=42306969600) (lo:=1806337389) (mid:=1806342329) (hi:=1806347358) (u:=4940) (v:=5029) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307092480=1806352309 :=
  positive_midpoint (a:=42306969600) (b:=42307092480) (c:=42307215360) (lo:=1806347358) (mid:=1806352309) (hi:=1806357383) (u:=4951) (v:=5074) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307706880=1806377374 :=
  positive_midpoint (a:=42307215360) (b:=42307706880) (c:=42308198400) (lo:=1806357383) (mid:=1806377374) (hi:=1806397357) (u:=19991) (v:=19983) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307461120=1806367350 :=
  positive_midpoint (a:=42307215360) (b:=42307461120) (c:=42307706880) (lo:=1806357383) (mid:=1806367350) (hi:=1806377374) (u:=9967) (v:=10024) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307338240=1806362428 :=
  positive_midpoint (a:=42307215360) (b:=42307338240) (c:=42307461120) (lo:=1806357383) (mid:=1806362428) (hi:=1806367350) (u:=5045) (v:=4922) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307584000=1806372348 :=
  positive_midpoint (a:=42307461120) (b:=42307584000) (c:=42307706880) (lo:=1806367350) (mid:=1806372348) (hi:=1806377374) (u:=4998) (v:=5026) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307952640=1806387386 :=
  positive_midpoint (a:=42307706880) (b:=42307952640) (c:=42308198400) (lo:=1806377374) (mid:=1806387386) (hi:=1806397357) (u:=10012) (v:=9971) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42307829760=1806382380 :=
  positive_midpoint (a:=42307706880) (b:=42307829760) (c:=42307952640) (lo:=1806377374) (mid:=1806382380) (hi:=1806387386) (u:=5006) (v:=5006) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308075520=1806392360 :=
  positive_midpoint (a:=42307952640) (b:=42308075520) (c:=42308198400) (lo:=1806387386) (mid:=1806392360) (hi:=1806397357) (u:=4974) (v:=4997) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309181440=1806437337 :=
  positive_midpoint (a:=42308198400) (b:=42309181440) (c:=42310164480) (lo:=1806397357) (mid:=1806437337) (hi:=1806477590) (u:=39980) (v:=40253) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308689920=1806417277 :=
  positive_midpoint (a:=42308198400) (b:=42308689920) (c:=42309181440) (lo:=1806397357) (mid:=1806417277) (hi:=1806437337) (u:=19920) (v:=20060) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308444160=1806407404 :=
  positive_midpoint (a:=42308198400) (b:=42308444160) (c:=42308689920) (lo:=1806397357) (mid:=1806407404) (hi:=1806417277) (u:=10047) (v:=9873) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308321280=1806402418 :=
  positive_midpoint (a:=42308198400) (b:=42308321280) (c:=42308444160) (lo:=1806397357) (mid:=1806402418) (hi:=1806407404) (u:=5061) (v:=4986) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308567040=1806412401 :=
  positive_midpoint (a:=42308444160) (b:=42308567040) (c:=42308689920) (lo:=1806407404) (mid:=1806412401) (hi:=1806417277) (u:=4997) (v:=4876) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308935680=1806427268 :=
  positive_midpoint (a:=42308689920) (b:=42308935680) (c:=42309181440) (lo:=1806417277) (mid:=1806427268) (hi:=1806437337) (u:=9991) (v:=10069) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42308812800=1806422320 :=
  positive_midpoint (a:=42308689920) (b:=42308812800) (c:=42308935680) (lo:=1806417277) (mid:=1806422320) (hi:=1806427268) (u:=5043) (v:=4948) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309058560=1806432383 :=
  positive_midpoint (a:=42308935680) (b:=42309058560) (c:=42309181440) (lo:=1806427268) (mid:=1806432383) (hi:=1806437337) (u:=5115) (v:=4954) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309672960=1806457385 :=
  positive_midpoint (a:=42309181440) (b:=42309672960) (c:=42310164480) (lo:=1806437337) (mid:=1806457385) (hi:=1806477590) (u:=20048) (v:=20205) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309427200=1806447416 :=
  positive_midpoint (a:=42309181440) (b:=42309427200) (c:=42309672960) (lo:=1806437337) (mid:=1806447416) (hi:=1806457385) (u:=10079) (v:=9969) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309304320=1806442365 :=
  positive_midpoint (a:=42309181440) (b:=42309304320) (c:=42309427200) (lo:=1806437337) (mid:=1806442365) (hi:=1806447416) (u:=5028) (v:=5051) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309550080=1806452435 :=
  positive_midpoint (a:=42309427200) (b:=42309550080) (c:=42309672960) (lo:=1806447416) (mid:=1806452435) (hi:=1806457385) (u:=5019) (v:=4950) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309918720=1806467540 :=
  positive_midpoint (a:=42309672960) (b:=42309918720) (c:=42310164480) (lo:=1806457385) (mid:=1806467540) (hi:=1806477590) (u:=10155) (v:=10050) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42309795840=1806462490 :=
  positive_midpoint (a:=42309672960) (b:=42309795840) (c:=42309918720) (lo:=1806457385) (mid:=1806462490) (hi:=1806467540) (u:=5105) (v:=5050) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310041600=1806472546 :=
  positive_midpoint (a:=42309918720) (b:=42310041600) (c:=42310164480) (lo:=1806467540) (mid:=1806472546) (hi:=1806477590) (u:=5006) (v:=5044) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312102531=1806556669 :=
  positive_midpoint (a:=42310164480) (b:=42312102531) (c:=42313850880) (lo:=1806477590) (mid:=1806556669) (hi:=1806628264) (u:=79079) (v:=71595) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311147520=1806517579 :=
  positive_midpoint (a:=42310164480) (b:=42311147520) (c:=42312102531) (lo:=1806477590) (mid:=1806517579) (hi:=1806556669) (u:=39989) (v:=39090) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310656000=1806497527 :=
  positive_midpoint (a:=42310164480) (b:=42310656000) (c:=42311147520) (lo:=1806477590) (mid:=1806497527) (hi:=1806517579) (u:=19937) (v:=20052) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310410240=1806487533 :=
  positive_midpoint (a:=42310164480) (b:=42310410240) (c:=42310656000) (lo:=1806477590) (mid:=1806487533) (hi:=1806497527) (u:=9943) (v:=9994) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310287360=1806482490 :=
  positive_midpoint (a:=42310164480) (b:=42310287360) (c:=42310410240) (lo:=1806477590) (mid:=1806482490) (hi:=1806487533) (u:=4900) (v:=5043) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310533120=1806492557 :=
  positive_midpoint (a:=42310410240) (b:=42310533120) (c:=42310656000) (lo:=1806487533) (mid:=1806492557) (hi:=1806497527) (u:=5024) (v:=4970) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310901760=1806507542 :=
  positive_midpoint (a:=42310656000) (b:=42310901760) (c:=42311147520) (lo:=1806497527) (mid:=1806507542) (hi:=1806517579) (u:=10015) (v:=10037) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42310778880=1806502516 :=
  positive_midpoint (a:=42310656000) (b:=42310778880) (c:=42310901760) (lo:=1806497527) (mid:=1806502516) (hi:=1806507542) (u:=4989) (v:=5026) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311024640=1806512561 :=
  positive_midpoint (a:=42310901760) (b:=42311024640) (c:=42311147520) (lo:=1806507542) (mid:=1806512561) (hi:=1806517579) (u:=5019) (v:=5018) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311639040=1806537758 :=
  positive_midpoint (a:=42311147520) (b:=42311639040) (c:=42312102531) (lo:=1806517579) (mid:=1806537758) (hi:=1806556669) (u:=20179) (v:=18911) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311393280=1806527625 :=
  positive_midpoint (a:=42311147520) (b:=42311393280) (c:=42311639040) (lo:=1806517579) (mid:=1806527625) (hi:=1806537758) (u:=10046) (v:=10133) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311270400=1806522519 :=
  positive_midpoint (a:=42311147520) (b:=42311270400) (c:=42311393280) (lo:=1806517579) (mid:=1806522519) (hi:=1806527625) (u:=4940) (v:=5106) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311516160=1806532646 :=
  positive_midpoint (a:=42311393280) (b:=42311516160) (c:=42311639040) (lo:=1806527625) (mid:=1806532646) (hi:=1806537758) (u:=5021) (v:=5112) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311884800=1806547780 :=
  positive_midpoint (a:=42311639040) (b:=42311884800) (c:=42312102531) (lo:=1806537758) (mid:=1806547780) (hi:=1806556669) (u:=10022) (v:=8889) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42311761920=1806542794 :=
  positive_midpoint (a:=42311639040) (b:=42311761920) (c:=42311884800) (lo:=1806537758) (mid:=1806542794) (hi:=1806547780) (u:=5036) (v:=4986) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312007680=1806552772 :=
  positive_midpoint (a:=42311884800) (b:=42312007680) (c:=42312102531) (lo:=1806547780) (mid:=1806552772) (hi:=1806556669) (u:=4992) (v:=3897) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312990720=1806593057 :=
  positive_midpoint (a:=42312102531) (b:=42312990720) (c:=42313850880) (lo:=1806556669) (mid:=1806593057) (hi:=1806628264) (u:=36388) (v:=35207) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312499200=1806572869 :=
  positive_midpoint (a:=42312102531) (b:=42312499200) (c:=42312990720) (lo:=1806556669) (mid:=1806572869) (hi:=1806593057) (u:=16200) (v:=20188) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312253440=1806562840 :=
  positive_midpoint (a:=42312102531) (b:=42312253440) (c:=42312499200) (lo:=1806556669) (mid:=1806562840) (hi:=1806572869) (u:=6171) (v:=10029) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312130560=1806557835 :=
  positive_midpoint (a:=42312102531) (b:=42312130560) (c:=42312253440) (lo:=1806556669) (mid:=1806557835) (hi:=1806562840) (u:=1166) (v:=5005) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312376320=1806567874 :=
  positive_midpoint (a:=42312253440) (b:=42312376320) (c:=42312499200) (lo:=1806562840) (mid:=1806567874) (hi:=1806572869) (u:=5034) (v:=4995) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312744960=1806582990 :=
  positive_midpoint (a:=42312499200) (b:=42312744960) (c:=42312990720) (lo:=1806572869) (mid:=1806582990) (hi:=1806593057) (u:=10121) (v:=10067) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312622080=1806577889 :=
  positive_midpoint (a:=42312499200) (b:=42312622080) (c:=42312744960) (lo:=1806572869) (mid:=1806577889) (hi:=1806582990) (u:=5020) (v:=5101) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42312867840=1806588104 :=
  positive_midpoint (a:=42312744960) (b:=42312867840) (c:=42312990720) (lo:=1806582990) (mid:=1806588104) (hi:=1806593057) (u:=5114) (v:=4953) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313359360=1806608048 :=
  positive_midpoint (a:=42312990720) (b:=42313359360) (c:=42313850880) (lo:=1806593057) (mid:=1806608048) (hi:=1806628264) (u:=14991) (v:=20216) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313176747=1806600576 :=
  positive_midpoint (a:=42312990720) (b:=42313176747) (c:=42313359360) (lo:=1806593057) (mid:=1806600576) (hi:=1806608048) (u:=7519) (v:=7472) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313113600=1806598036 :=
  positive_midpoint (a:=42312990720) (b:=42313113600) (c:=42313176747) (lo:=1806593057) (mid:=1806598036) (hi:=1806600576) (u:=4979) (v:=2540) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313236480=1806603047 :=
  positive_midpoint (a:=42313176747) (b:=42313236480) (c:=42313359360) (lo:=1806600576) (mid:=1806603047) (hi:=1806608048) (u:=2471) (v:=5001) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313605120=1806618110 :=
  positive_midpoint (a:=42313359360) (b:=42313605120) (c:=42313850880) (lo:=1806608048) (mid:=1806618110) (hi:=1806628264) (u:=10062) (v:=10154) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313482240=1806613124 :=
  positive_midpoint (a:=42313359360) (b:=42313482240) (c:=42313605120) (lo:=1806608048) (mid:=1806613124) (hi:=1806618110) (u:=5076) (v:=4986) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313728000=1806623203 :=
  positive_midpoint (a:=42313605120) (b:=42313728000) (c:=42313850880) (lo:=1806618110) (mid:=1806623203) (hi:=1806628264) (u:=5093) (v:=5061) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank236339FromCounts (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : (42312102530:ℕ).primeCounting=1806556669 := c48 h0 h1
theorem rank236333FromCounts (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : (42313176746:ℕ).primeCounting=1806600576 := c58 h0 h1
end ConfirmedCensus42306232320To42809548800
