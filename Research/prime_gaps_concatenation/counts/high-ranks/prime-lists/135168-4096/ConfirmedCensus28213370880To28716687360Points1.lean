module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c96 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223569920=1226280170 :=
  positive_midpoint (a:=28220252160) (b:=28223569920) (c:=28227010560) (lo:=1226142434) (mid:=1226280170) (hi:=1226423211) (u:=137736) (v:=143041) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221972480=1226213689 :=
  positive_midpoint (a:=28220252160) (b:=28221972480) (c:=28223569920) (lo:=1226142434) (mid:=1226213689) (hi:=1226280170) (u:=71255) (v:=66481) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221112320=1226178006 :=
  positive_midpoint (a:=28220252160) (b:=28221112320) (c:=28221972480) (lo:=1226142434) (mid:=1226178006) (hi:=1226213689) (u:=35572) (v:=35683) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220620800=1226157643 :=
  positive_midpoint (a:=28220252160) (b:=28220620800) (c:=28221112320) (lo:=1226142434) (mid:=1226157643) (hi:=1226178006) (u:=15209) (v:=20363) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220446843=1226150430 :=
  positive_midpoint (a:=28220252160) (b:=28220446843) (c:=28220620800) (lo:=1226142434) (mid:=1226150430) (hi:=1226157643) (u:=7996) (v:=7213) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220375040=1226147478 :=
  positive_midpoint (a:=28220252160) (b:=28220375040) (c:=28220446843) (lo:=1226142434) (mid:=1226147478) (hi:=1226150430) (u:=5044) (v:=2952) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220497920=1226152547 :=
  positive_midpoint (a:=28220446843) (b:=28220497920) (c:=28220620800) (lo:=1226150430) (mid:=1226152547) (hi:=1226157643) (u:=2117) (v:=5096) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220866560=1226167798 :=
  positive_midpoint (a:=28220620800) (b:=28220866560) (c:=28221112320) (lo:=1226157643) (mid:=1226167798) (hi:=1226178006) (u:=10155) (v:=10208) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220743680=1226162820 :=
  positive_midpoint (a:=28220620800) (b:=28220743680) (c:=28220866560) (lo:=1226157643) (mid:=1226162820) (hi:=1226167798) (u:=5177) (v:=4978) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220989440=1226172862 :=
  positive_midpoint (a:=28220866560) (b:=28220989440) (c:=28221112320) (lo:=1226167798) (mid:=1226172862) (hi:=1226178006) (u:=5064) (v:=5144) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221603840=1226198435 :=
  positive_midpoint (a:=28221112320) (b:=28221603840) (c:=28221972480) (lo:=1226178006) (mid:=1226198435) (hi:=1226213689) (u:=20429) (v:=15254) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221358080=1226188192 :=
  positive_midpoint (a:=28221112320) (b:=28221358080) (c:=28221603840) (lo:=1226178006) (mid:=1226188192) (hi:=1226198435) (u:=10186) (v:=10243) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221235200=1226183110 :=
  positive_midpoint (a:=28221112320) (b:=28221235200) (c:=28221358080) (lo:=1226178006) (mid:=1226183110) (hi:=1226188192) (u:=5104) (v:=5082) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221480960=1226193299 :=
  positive_midpoint (a:=28221358080) (b:=28221480960) (c:=28221603840) (lo:=1226188192) (mid:=1226193299) (hi:=1226198435) (u:=5107) (v:=5136) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221726720=1226203556 :=
  positive_midpoint (a:=28221603840) (b:=28221726720) (c:=28221972480) (lo:=1226198435) (mid:=1226203556) (hi:=1226213689) (u:=5121) (v:=10133) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221721130=1226203309 :=
  positive_midpoint (a:=28221603840) (b:=28221721130) (c:=28221726720) (lo:=1226198435) (mid:=1226203309) (hi:=1226203556) (u:=4874) (v:=247) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28221849600=1226208584 :=
  positive_midpoint (a:=28221726720) (b:=28221849600) (c:=28221972480) (lo:=1226203556) (mid:=1226208584) (hi:=1226213689) (u:=5028) (v:=5105) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222832640=1226249542 :=
  positive_midpoint (a:=28221972480) (b:=28222832640) (c:=28223569920) (lo:=1226213689) (mid:=1226249542) (hi:=1226280170) (u:=35853) (v:=30628) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222358317=1226229812 :=
  positive_midpoint (a:=28221972480) (b:=28222358317) (c:=28222832640) (lo:=1226213689) (mid:=1226229812) (hi:=1226249542) (u:=16123) (v:=19730) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222218240=1226223921 :=
  positive_midpoint (a:=28221972480) (b:=28222218240) (c:=28222358317) (lo:=1226213689) (mid:=1226223921) (hi:=1226229812) (u:=10232) (v:=5891) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222095360=1226218809 :=
  positive_midpoint (a:=28221972480) (b:=28222095360) (c:=28222218240) (lo:=1226213689) (mid:=1226218809) (hi:=1226223921) (u:=5120) (v:=5112) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222341120=1226229060 :=
  positive_midpoint (a:=28222218240) (b:=28222341120) (c:=28222358317) (lo:=1226223921) (mid:=1226229060) (hi:=1226229812) (u:=5139) (v:=752) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222586880=1226239223 :=
  positive_midpoint (a:=28222358317) (b:=28222586880) (c:=28222832640) (lo:=1226229812) (mid:=1226239223) (hi:=1226249542) (u:=9411) (v:=10319) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222464000=1226234181 :=
  positive_midpoint (a:=28222358317) (b:=28222464000) (c:=28222586880) (lo:=1226229812) (mid:=1226234181) (hi:=1226239223) (u:=4369) (v:=5042) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222709760=1226244342 :=
  positive_midpoint (a:=28222586880) (b:=28222709760) (c:=28222832640) (lo:=1226239223) (mid:=1226244342) (hi:=1226249542) (u:=5119) (v:=5200) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223201280=1226264822 :=
  positive_midpoint (a:=28222832640) (b:=28223201280) (c:=28223569920) (lo:=1226249542) (mid:=1226264822) (hi:=1226280170) (u:=15280) (v:=15348) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222955520=1226254633 :=
  positive_midpoint (a:=28222832640) (b:=28222955520) (c:=28223201280) (lo:=1226249542) (mid:=1226254633) (hi:=1226264822) (u:=5091) (v:=10189) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28222836226=1226249688 :=
  positive_midpoint (a:=28222832640) (b:=28222836226) (c:=28222955520) (lo:=1226249542) (mid:=1226249688) (hi:=1226254633) (u:=146) (v:=4945) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223078400=1226259740 :=
  positive_midpoint (a:=28222955520) (b:=28223078400) (c:=28223201280) (lo:=1226254633) (mid:=1226259740) (hi:=1226264822) (u:=5107) (v:=5082) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223324160=1226269900 :=
  positive_midpoint (a:=28223201280) (b:=28223324160) (c:=28223569920) (lo:=1226264822) (mid:=1226269900) (hi:=1226280170) (u:=5078) (v:=10270) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223314151=1226269483 :=
  positive_midpoint (a:=28223201280) (b:=28223314151) (c:=28223324160) (lo:=1226264822) (mid:=1226269483) (hi:=1226269900) (u:=4661) (v:=417) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223447040=1226275028 :=
  positive_midpoint (a:=28223324160) (b:=28223447040) (c:=28223569920) (lo:=1226269900) (mid:=1226275028) (hi:=1226280170) (u:=5128) (v:=5142) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225167360=1226346590 :=
  positive_midpoint (a:=28223569920) (b:=28225167360) (c:=28227010560) (lo:=1226280170) (mid:=1226346590) (hi:=1226423211) (u:=66420) (v:=76621) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224307200=1226310626 :=
  positive_midpoint (a:=28223569920) (b:=28224307200) (c:=28225167360) (lo:=1226280170) (mid:=1226310626) (hi:=1226346590) (u:=30456) (v:=35964) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223938560=1226295360 :=
  positive_midpoint (a:=28223569920) (b:=28223938560) (c:=28224307200) (lo:=1226280170) (mid:=1226295360) (hi:=1226310626) (u:=15190) (v:=15266) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223692800=1226285226 :=
  positive_midpoint (a:=28223569920) (b:=28223692800) (c:=28223938560) (lo:=1226280170) (mid:=1226285226) (hi:=1226295360) (u:=5056) (v:=10134) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223632777=1226282751 :=
  positive_midpoint (a:=28223569920) (b:=28223632777) (c:=28223692800) (lo:=1226280170) (mid:=1226282751) (hi:=1226285226) (u:=2581) (v:=2475) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28223815680=1226290238 :=
  positive_midpoint (a:=28223692800) (b:=28223815680) (c:=28223938560) (lo:=1226285226) (mid:=1226290238) (hi:=1226295360) (u:=5012) (v:=5122) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224110729=1226302461 :=
  positive_midpoint (a:=28223938560) (b:=28224110729) (c:=28224307200) (lo:=1226295360) (mid:=1226302461) (hi:=1226310626) (u:=7101) (v:=8165) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224061440=1226300415 :=
  positive_midpoint (a:=28223938560) (b:=28224061440) (c:=28224110729) (lo:=1226295360) (mid:=1226300415) (hi:=1226302461) (u:=5055) (v:=2046) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224184320=1226305501 :=
  positive_midpoint (a:=28224110729) (b:=28224184320) (c:=28224307200) (lo:=1226302461) (mid:=1226305501) (hi:=1226310626) (u:=3040) (v:=5125) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224675840=1226326139 :=
  positive_midpoint (a:=28224307200) (b:=28224675840) (c:=28225167360) (lo:=1226310626) (mid:=1226326139) (hi:=1226346590) (u:=15513) (v:=20451) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224552960=1226320989 :=
  positive_midpoint (a:=28224307200) (b:=28224552960) (c:=28224675840) (lo:=1226310626) (mid:=1226320989) (hi:=1226326139) (u:=10363) (v:=5150) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224430080=1226315868 :=
  positive_midpoint (a:=28224307200) (b:=28224430080) (c:=28224552960) (lo:=1226310626) (mid:=1226315868) (hi:=1226320989) (u:=5242) (v:=5121) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224588698=1226322465 :=
  positive_midpoint (a:=28224552960) (b:=28224588698) (c:=28224675840) (lo:=1226320989) (mid:=1226322465) (hi:=1226326139) (u:=1476) (v:=3674) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224921600=1226336392 :=
  positive_midpoint (a:=28224675840) (b:=28224921600) (c:=28225167360) (lo:=1226326139) (mid:=1226336392) (hi:=1226346590) (u:=10253) (v:=10198) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28224798720=1226331252 :=
  positive_midpoint (a:=28224675840) (b:=28224798720) (c:=28224921600) (lo:=1226326139) (mid:=1226331252) (hi:=1226336392) (u:=5113) (v:=5140) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225044480=1226341477 :=
  positive_midpoint (a:=28224921600) (b:=28225044480) (c:=28225167360) (lo:=1226336392) (mid:=1226341477) (hi:=1226346590) (u:=5085) (v:=5113) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226150400=1226387379 :=
  positive_midpoint (a:=28225167360) (b:=28226150400) (c:=28227010560) (lo:=1226346590) (mid:=1226387379) (hi:=1226423211) (u:=40789) (v:=35832) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225658880=1226367047 :=
  positive_midpoint (a:=28225167360) (b:=28225658880) (c:=28226150400) (lo:=1226346590) (mid:=1226367047) (hi:=1226387379) (u:=20457) (v:=20332) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225413120=1226356852 :=
  positive_midpoint (a:=28225167360) (b:=28225413120) (c:=28225658880) (lo:=1226346590) (mid:=1226356852) (hi:=1226367047) (u:=10262) (v:=10195) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225290240=1226351790 :=
  positive_midpoint (a:=28225167360) (b:=28225290240) (c:=28225413120) (lo:=1226346590) (mid:=1226351790) (hi:=1226356852) (u:=5200) (v:=5062) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225536000=1226361867 :=
  positive_midpoint (a:=28225413120) (b:=28225536000) (c:=28225658880) (lo:=1226356852) (mid:=1226361867) (hi:=1226367047) (u:=5015) (v:=5180) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225904640=1226377270 :=
  positive_midpoint (a:=28225658880) (b:=28225904640) (c:=28226150400) (lo:=1226367047) (mid:=1226377270) (hi:=1226387379) (u:=10223) (v:=10109) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28225781760=1226372146 :=
  positive_midpoint (a:=28225658880) (b:=28225781760) (c:=28225904640) (lo:=1226367047) (mid:=1226372146) (hi:=1226377270) (u:=5099) (v:=5124) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226027520=1226382337 :=
  positive_midpoint (a:=28225904640) (b:=28226027520) (c:=28226150400) (lo:=1226377270) (mid:=1226382337) (hi:=1226387379) (u:=5067) (v:=5042) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226641920=1226407822 :=
  positive_midpoint (a:=28226150400) (b:=28226641920) (c:=28227010560) (lo:=1226387379) (mid:=1226407822) (hi:=1226423211) (u:=20443) (v:=15389) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226396160=1226397611 :=
  positive_midpoint (a:=28226150400) (b:=28226396160) (c:=28226641920) (lo:=1226387379) (mid:=1226397611) (hi:=1226407822) (u:=10232) (v:=10211) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226273280=1226392522 :=
  positive_midpoint (a:=28226150400) (b:=28226273280) (c:=28226396160) (lo:=1226387379) (mid:=1226392522) (hi:=1226397611) (u:=5143) (v:=5089) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226519040=1226402706 :=
  positive_midpoint (a:=28226396160) (b:=28226519040) (c:=28226641920) (lo:=1226397611) (mid:=1226402706) (hi:=1226407822) (u:=5095) (v:=5116) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226887680=1226418070 :=
  positive_midpoint (a:=28226641920) (b:=28226887680) (c:=28227010560) (lo:=1226407822) (mid:=1226418070) (hi:=1226423211) (u:=10248) (v:=5141) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226764800=1226412862 :=
  positive_midpoint (a:=28226641920) (b:=28226764800) (c:=28226887680) (lo:=1226407822) (mid:=1226412862) (hi:=1226418070) (u:=5040) (v:=5208) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28226978782=1226421858 :=
  positive_midpoint (a:=28226887680) (b:=28226978782) (c:=28227010560) (lo:=1226418070) (mid:=1226421858) (hi:=1226423211) (u:=3788) (v:=1353) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank354353FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28220446842:ℕ).primeCounting=1226150430 := c66 h0 h1
theorem rank354337FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28221721129:ℕ).primeCounting=1226203309 := c77 h0 h1
theorem rank354329FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28222358316:ℕ).primeCounting=1226229812 := c84 h0 h1
theorem rank354323FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28222836225:ℕ).primeCounting=1226249688 := c89 h0 h1
theorem rank354317FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28223314150:ℕ).primeCounting=1226269483 := c93 h0 h1
theorem rank354313FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28223632776:ℕ).primeCounting=1226282751 := c97 h0 h1
theorem rank354307FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28224110728:ℕ).primeCounting=1226302461 := c102 h0 h1
theorem rank354301FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28224588697:ℕ).primeCounting=1226322465 := c107 h0 h1
theorem rank354271FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28226978781:ℕ).primeCounting=1226421858 := c127 h0 h1
end ConfirmedCensus28213370880To28716687360
