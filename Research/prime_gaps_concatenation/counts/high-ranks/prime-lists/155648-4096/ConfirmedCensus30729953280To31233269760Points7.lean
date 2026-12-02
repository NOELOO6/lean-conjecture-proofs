module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c480 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783160320=1332454825 :=
  positive_midpoint (a:=30779596800) (b:=30783160320) (c:=30786846720) (lo:=1332307394) (mid:=1332454825) (hi:=1332607216) (u:=147431) (v:=152391) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781440000=1332383591 :=
  positive_midpoint (a:=30779596800) (b:=30781440000) (c:=30783160320) (lo:=1332307394) (mid:=1332383591) (hi:=1332454825) (u:=76197) (v:=71234) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780456960=1332342942 :=
  positive_midpoint (a:=30779596800) (b:=30780456960) (c:=30781440000) (lo:=1332307394) (mid:=1332342942) (hi:=1332383591) (u:=35548) (v:=40649) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779965440=1332322479 :=
  positive_midpoint (a:=30779596800) (b:=30779965440) (c:=30780456960) (lo:=1332307394) (mid:=1332322479) (hi:=1332342942) (u:=15085) (v:=20463) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779743236=1332313354 :=
  positive_midpoint (a:=30779596800) (b:=30779743236) (c:=30779965440) (lo:=1332307394) (mid:=1332313354) (hi:=1332322479) (u:=5960) (v:=9125) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779719680=1332312413 :=
  positive_midpoint (a:=30779596800) (b:=30779719680) (c:=30779743236) (lo:=1332307394) (mid:=1332312413) (hi:=1332313354) (u:=5019) (v:=941) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779842560=1332317429 :=
  positive_midpoint (a:=30779743236) (b:=30779842560) (c:=30779965440) (lo:=1332313354) (mid:=1332317429) (hi:=1332322479) (u:=4075) (v:=5050) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780211200=1332332667 :=
  positive_midpoint (a:=30779965440) (b:=30780211200) (c:=30780456960) (lo:=1332322479) (mid:=1332332667) (hi:=1332342942) (u:=10188) (v:=10275) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780088320=1332327598 :=
  positive_midpoint (a:=30779965440) (b:=30780088320) (c:=30780211200) (lo:=1332322479) (mid:=1332327598) (hi:=1332332667) (u:=5119) (v:=5069) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780334080=1332337791 :=
  positive_midpoint (a:=30780211200) (b:=30780334080) (c:=30780456960) (lo:=1332332667) (mid:=1332337791) (hi:=1332342942) (u:=5124) (v:=5151) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780948480=1332363278 :=
  positive_midpoint (a:=30780456960) (b:=30780948480) (c:=30781440000) (lo:=1332342942) (mid:=1332363278) (hi:=1332383591) (u:=20336) (v:=20313) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780702720=1332353066 :=
  positive_midpoint (a:=30780456960) (b:=30780702720) (c:=30780948480) (lo:=1332342942) (mid:=1332353066) (hi:=1332363278) (u:=10124) (v:=10212) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780579840=1332348005 :=
  positive_midpoint (a:=30780456960) (b:=30780579840) (c:=30780702720) (lo:=1332342942) (mid:=1332348005) (hi:=1332353066) (u:=5063) (v:=5061) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30780825600=1332358184 :=
  positive_midpoint (a:=30780702720) (b:=30780825600) (c:=30780948480) (lo:=1332353066) (mid:=1332358184) (hi:=1332363278) (u:=5118) (v:=5094) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781194240=1332373475 :=
  positive_midpoint (a:=30780948480) (b:=30781194240) (c:=30781440000) (lo:=1332363278) (mid:=1332373475) (hi:=1332383591) (u:=10197) (v:=10116) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781071360=1332368339 :=
  positive_midpoint (a:=30780948480) (b:=30781071360) (c:=30781194240) (lo:=1332363278) (mid:=1332368339) (hi:=1332373475) (u:=5061) (v:=5136) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781317120=1332378507 :=
  positive_midpoint (a:=30781194240) (b:=30781317120) (c:=30781440000) (lo:=1332373475) (mid:=1332378507) (hi:=1332383591) (u:=5032) (v:=5084) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782177280=1332414241 :=
  positive_midpoint (a:=30781440000) (b:=30782177280) (c:=30783160320) (lo:=1332383591) (mid:=1332414241) (hi:=1332454825) (u:=30650) (v:=40584) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781685760=1332393740 :=
  positive_midpoint (a:=30781440000) (b:=30781685760) (c:=30782177280) (lo:=1332383591) (mid:=1332393740) (hi:=1332414241) (u:=10149) (v:=20501) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781562880=1332388653 :=
  positive_midpoint (a:=30781440000) (b:=30781562880) (c:=30781685760) (lo:=1332383591) (mid:=1332388653) (hi:=1332393740) (u:=5062) (v:=5087) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781448637=1332383944 :=
  positive_midpoint (a:=30781440000) (b:=30781448637) (c:=30781562880) (lo:=1332383591) (mid:=1332383944) (hi:=1332388653) (u:=353) (v:=4709) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781638138=1332391802 :=
  positive_midpoint (a:=30781562880) (b:=30781638138) (c:=30781685760) (lo:=1332388653) (mid:=1332391802) (hi:=1332393740) (u:=3149) (v:=1938) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781931520=1332404054 :=
  positive_midpoint (a:=30781685760) (b:=30781931520) (c:=30782177280) (lo:=1332393740) (mid:=1332404054) (hi:=1332414241) (u:=10314) (v:=10187) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30781808640=1332398912 :=
  positive_midpoint (a:=30781685760) (b:=30781808640) (c:=30781931520) (lo:=1332393740) (mid:=1332398912) (hi:=1332404054) (u:=5172) (v:=5142) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782054400=1332409129 :=
  positive_midpoint (a:=30781931520) (b:=30782054400) (c:=30782177280) (lo:=1332404054) (mid:=1332409129) (hi:=1332414241) (u:=5075) (v:=5112) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782668800=1332434519 :=
  positive_midpoint (a:=30782177280) (b:=30782668800) (c:=30783160320) (lo:=1332414241) (mid:=1332434519) (hi:=1332454825) (u:=20278) (v:=20306) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782423040=1332424360 :=
  positive_midpoint (a:=30782177280) (b:=30782423040) (c:=30782668800) (lo:=1332414241) (mid:=1332424360) (hi:=1332434519) (u:=10119) (v:=10159) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782300160=1332419296 :=
  positive_midpoint (a:=30782177280) (b:=30782300160) (c:=30782423040) (lo:=1332414241) (mid:=1332419296) (hi:=1332424360) (u:=5055) (v:=5064) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782545920=1332429404 :=
  positive_midpoint (a:=30782423040) (b:=30782545920) (c:=30782668800) (lo:=1332424360) (mid:=1332429404) (hi:=1332434519) (u:=5044) (v:=5115) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782914560=1332444657 :=
  positive_midpoint (a:=30782668800) (b:=30782914560) (c:=30783160320) (lo:=1332434519) (mid:=1332444657) (hi:=1332454825) (u:=10138) (v:=10168) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30782791680=1332439600 :=
  positive_midpoint (a:=30782668800) (b:=30782791680) (c:=30782914560) (lo:=1332434519) (mid:=1332439600) (hi:=1332444657) (u:=5081) (v:=5057) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783037440=1332449767 :=
  positive_midpoint (a:=30782914560) (b:=30783037440) (c:=30783160320) (lo:=1332444657) (mid:=1332449767) (hi:=1332454825) (u:=5110) (v:=5058) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784880640=1332525989 :=
  positive_midpoint (a:=30783160320) (b:=30784880640) (c:=30786846720) (lo:=1332454825) (mid:=1332525989) (hi:=1332607216) (u:=71164) (v:=81227) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784020480=1332490384 :=
  positive_midpoint (a:=30783160320) (b:=30784020480) (c:=30784880640) (lo:=1332454825) (mid:=1332490384) (hi:=1332525989) (u:=35559) (v:=35605) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783651840=1332475157 :=
  positive_midpoint (a:=30783160320) (b:=30783651840) (c:=30784020480) (lo:=1332454825) (mid:=1332475157) (hi:=1332490384) (u:=20332) (v:=15227) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783406080=1332465034 :=
  positive_midpoint (a:=30783160320) (b:=30783406080) (c:=30783651840) (lo:=1332454825) (mid:=1332465034) (hi:=1332475157) (u:=10209) (v:=10123) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783283200=1332459867 :=
  positive_midpoint (a:=30783160320) (b:=30783283200) (c:=30783406080) (lo:=1332454825) (mid:=1332459867) (hi:=1332465034) (u:=5042) (v:=5167) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783528960=1332470052 :=
  positive_midpoint (a:=30783406080) (b:=30783528960) (c:=30783651840) (lo:=1332465034) (mid:=1332470052) (hi:=1332475157) (u:=5018) (v:=5105) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783774720=1332480254 :=
  positive_midpoint (a:=30783651840) (b:=30783774720) (c:=30784020480) (lo:=1332475157) (mid:=1332480254) (hi:=1332490384) (u:=5097) (v:=10130) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783722799=1332478080 :=
  positive_midpoint (a:=30783651840) (b:=30783722799) (c:=30783774720) (lo:=1332475157) (mid:=1332478080) (hi:=1332480254) (u:=2923) (v:=2174) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30783897600=1332485314 :=
  positive_midpoint (a:=30783774720) (b:=30783897600) (c:=30784020480) (lo:=1332480254) (mid:=1332485314) (hi:=1332490384) (u:=5060) (v:=5070) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784480928=1332509470 :=
  positive_midpoint (a:=30784020480) (b:=30784480928) (c:=30784880640) (lo:=1332490384) (mid:=1332509470) (hi:=1332525989) (u:=19086) (v:=16519) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784266240=1332500603 :=
  positive_midpoint (a:=30784020480) (b:=30784266240) (c:=30784480928) (lo:=1332490384) (mid:=1332500603) (hi:=1332509470) (u:=10219) (v:=8867) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784143360=1332495464 :=
  positive_midpoint (a:=30784020480) (b:=30784143360) (c:=30784266240) (lo:=1332490384) (mid:=1332495464) (hi:=1332500603) (u:=5080) (v:=5139) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784389120=1332505678 :=
  positive_midpoint (a:=30784266240) (b:=30784389120) (c:=30784480928) (lo:=1332500603) (mid:=1332505678) (hi:=1332509470) (u:=5075) (v:=3792) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784634880=1332515793 :=
  positive_midpoint (a:=30784480928) (b:=30784634880) (c:=30784880640) (lo:=1332509470) (mid:=1332515793) (hi:=1332525989) (u:=6323) (v:=10196) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784512000=1332510773 :=
  positive_midpoint (a:=30784480928) (b:=30784512000) (c:=30784634880) (lo:=1332509470) (mid:=1332510773) (hi:=1332515793) (u:=1303) (v:=5020) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30784757760=1332520964 :=
  positive_midpoint (a:=30784634880) (b:=30784757760) (c:=30784880640) (lo:=1332515793) (mid:=1332520964) (hi:=1332525989) (u:=5171) (v:=5025) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785863680=1332566482 :=
  positive_midpoint (a:=30784880640) (b:=30785863680) (c:=30786846720) (lo:=1332525989) (mid:=1332566482) (hi:=1332607216) (u:=40493) (v:=40734) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785372160=1332546176 :=
  positive_midpoint (a:=30784880640) (b:=30785372160) (c:=30785863680) (lo:=1332525989) (mid:=1332546176) (hi:=1332566482) (u:=20187) (v:=20306) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785126400=1332536149 :=
  positive_midpoint (a:=30784880640) (b:=30785126400) (c:=30785372160) (lo:=1332525989) (mid:=1332536149) (hi:=1332546176) (u:=10160) (v:=10027) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785003520=1332531010 :=
  positive_midpoint (a:=30784880640) (b:=30785003520) (c:=30785126400) (lo:=1332525989) (mid:=1332531010) (hi:=1332536149) (u:=5021) (v:=5139) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785249280=1332541119 :=
  positive_midpoint (a:=30785126400) (b:=30785249280) (c:=30785372160) (lo:=1332536149) (mid:=1332541119) (hi:=1332546176) (u:=4970) (v:=5057) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785617920=1332556293 :=
  positive_midpoint (a:=30785372160) (b:=30785617920) (c:=30785863680) (lo:=1332546176) (mid:=1332556293) (hi:=1332566482) (u:=10117) (v:=10189) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785495040=1332551336 :=
  positive_midpoint (a:=30785372160) (b:=30785495040) (c:=30785617920) (lo:=1332546176) (mid:=1332551336) (hi:=1332556293) (u:=5160) (v:=4957) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785740800=1332561377 :=
  positive_midpoint (a:=30785617920) (b:=30785740800) (c:=30785863680) (lo:=1332556293) (mid:=1332561377) (hi:=1332566482) (u:=5084) (v:=5105) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786355200=1332586883 :=
  positive_midpoint (a:=30785863680) (b:=30786355200) (c:=30786846720) (lo:=1332566482) (mid:=1332586883) (hi:=1332607216) (u:=20401) (v:=20333) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786109440=1332576659 :=
  positive_midpoint (a:=30785863680) (b:=30786109440) (c:=30786355200) (lo:=1332566482) (mid:=1332576659) (hi:=1332586883) (u:=10177) (v:=10224) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30785986560=1332571601 :=
  positive_midpoint (a:=30785863680) (b:=30785986560) (c:=30786109440) (lo:=1332566482) (mid:=1332571601) (hi:=1332576659) (u:=5119) (v:=5058) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786232320=1332581767 :=
  positive_midpoint (a:=30786109440) (b:=30786232320) (c:=30786355200) (lo:=1332576659) (mid:=1332581767) (hi:=1332586883) (u:=5108) (v:=5116) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786600960=1332597102 :=
  positive_midpoint (a:=30786355200) (b:=30786600960) (c:=30786846720) (lo:=1332586883) (mid:=1332597102) (hi:=1332607216) (u:=10219) (v:=10114) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786478080=1332591996 :=
  positive_midpoint (a:=30786355200) (b:=30786478080) (c:=30786600960) (lo:=1332586883) (mid:=1332591996) (hi:=1332597102) (u:=5113) (v:=5106) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786723840=1332602131 :=
  positive_midpoint (a:=30786600960) (b:=30786723840) (c:=30786846720) (lo:=1332597102) (mid:=1332602131) (hi:=1332607216) (u:=5029) (v:=5085) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank324889FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30779743235:ℕ).primeCounting=1332313354 := c450 h0 h1
theorem rank324871FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30781448636:ℕ).primeCounting=1332383944 := c465 h0 h1
theorem rank324869FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30781638137:ℕ).primeCounting=1332391802 := c467 h0 h1
theorem rank324847FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30783722798:ℕ).primeCounting=1332478080 := c485 h0 h1
theorem rank324839FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30784480927:ℕ).primeCounting=1332509470 := c492 h0 h1
end ConfirmedCensus30729953280To31233269760
