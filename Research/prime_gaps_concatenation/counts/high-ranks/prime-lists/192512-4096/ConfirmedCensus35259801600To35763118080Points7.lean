module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c480 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315220480=1519570253 :=
  positive_midpoint (a:=35311607279) (b:=35315220480) (c:=35318784000) (lo:=1519421287) (mid:=1519570253) (hi:=1519717075) (u:=148966) (v:=146822) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313254400=1519489089 :=
  positive_midpoint (a:=35311607279) (b:=35313254400) (c:=35315220480) (lo:=1519421287) (mid:=1519489089) (hi:=1519570253) (u:=67802) (v:=81164) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312517120=1519458814 :=
  positive_midpoint (a:=35311607279) (b:=35312517120) (c:=35313254400) (lo:=1519421287) (mid:=1519458814) (hi:=1519489089) (u:=37527) (v:=30275) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312025600=1519438620 :=
  positive_midpoint (a:=35311607279) (b:=35312025600) (c:=35312517120) (lo:=1519421287) (mid:=1519438620) (hi:=1519458814) (u:=17333) (v:=20194) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311779840=1519428384 :=
  positive_midpoint (a:=35311607279) (b:=35311779840) (c:=35312025600) (lo:=1519421287) (mid:=1519428384) (hi:=1519438620) (u:=7097) (v:=10236) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311656960=1519423284 :=
  positive_midpoint (a:=35311607279) (b:=35311656960) (c:=35311779840) (lo:=1519421287) (mid:=1519423284) (hi:=1519428384) (u:=1997) (v:=5100) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311902720=1519433417 :=
  positive_midpoint (a:=35311779840) (b:=35311902720) (c:=35312025600) (lo:=1519428384) (mid:=1519433417) (hi:=1519438620) (u:=5033) (v:=5203) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312271360=1519448685 :=
  positive_midpoint (a:=35312025600) (b:=35312271360) (c:=35312517120) (lo:=1519438620) (mid:=1519448685) (hi:=1519458814) (u:=10065) (v:=10129) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312148480=1519443670 :=
  positive_midpoint (a:=35312025600) (b:=35312148480) (c:=35312271360) (lo:=1519438620) (mid:=1519443670) (hi:=1519448685) (u:=5050) (v:=5015) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312394240=1519453733 :=
  positive_midpoint (a:=35312271360) (b:=35312394240) (c:=35312517120) (lo:=1519448685) (mid:=1519453733) (hi:=1519458814) (u:=5048) (v:=5081) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312885760=1519473907 :=
  positive_midpoint (a:=35312517120) (b:=35312885760) (c:=35313254400) (lo:=1519458814) (mid:=1519473907) (hi:=1519489089) (u:=15093) (v:=15182) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312762880=1519468921 :=
  positive_midpoint (a:=35312517120) (b:=35312762880) (c:=35312885760) (lo:=1519458814) (mid:=1519468921) (hi:=1519473907) (u:=10107) (v:=4986) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312640000=1519463924 :=
  positive_midpoint (a:=35312517120) (b:=35312640000) (c:=35312762880) (lo:=1519458814) (mid:=1519463924) (hi:=1519468921) (u:=5110) (v:=4997) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35312854233=1519472611 :=
  positive_midpoint (a:=35312762880) (b:=35312854233) (c:=35312885760) (lo:=1519468921) (mid:=1519472611) (hi:=1519473907) (u:=3690) (v:=1296) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313103634=1519482829 :=
  positive_midpoint (a:=35312885760) (b:=35313103634) (c:=35313254400) (lo:=1519473907) (mid:=1519482829) (hi:=1519489089) (u:=8922) (v:=6260) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313008640=1519479022 :=
  positive_midpoint (a:=35312885760) (b:=35313008640) (c:=35313103634) (lo:=1519473907) (mid:=1519479022) (hi:=1519482829) (u:=5115) (v:=3807) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313131520=1519483973 :=
  positive_midpoint (a:=35313103634) (b:=35313131520) (c:=35313254400) (lo:=1519482829) (mid:=1519483973) (hi:=1519489089) (u:=1144) (v:=5116) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314237440=1519529672 :=
  positive_midpoint (a:=35313254400) (b:=35314237440) (c:=35315220480) (lo:=1519489089) (mid:=1519529672) (hi:=1519570253) (u:=40583) (v:=40581) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313745920=1519509335 :=
  positive_midpoint (a:=35313254400) (b:=35313745920) (c:=35314237440) (lo:=1519489089) (mid:=1519509335) (hi:=1519529672) (u:=20246) (v:=20337) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313500160=1519499310 :=
  positive_midpoint (a:=35313254400) (b:=35313500160) (c:=35313745920) (lo:=1519489089) (mid:=1519499310) (hi:=1519509335) (u:=10221) (v:=10025) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313377280=1519494096 :=
  positive_midpoint (a:=35313254400) (b:=35313377280) (c:=35313500160) (lo:=1519489089) (mid:=1519494096) (hi:=1519499310) (u:=5007) (v:=5214) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313623040=1519504337 :=
  positive_midpoint (a:=35313500160) (b:=35313623040) (c:=35313745920) (lo:=1519499310) (mid:=1519504337) (hi:=1519509335) (u:=5027) (v:=4998) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313991680=1519519496 :=
  positive_midpoint (a:=35313745920) (b:=35313991680) (c:=35314237440) (lo:=1519509335) (mid:=1519519496) (hi:=1519529672) (u:=10161) (v:=10176) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35313868800=1519514402 :=
  positive_midpoint (a:=35313745920) (b:=35313868800) (c:=35313991680) (lo:=1519509335) (mid:=1519514402) (hi:=1519519496) (u:=5067) (v:=5094) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314114560=1519524629 :=
  positive_midpoint (a:=35313991680) (b:=35314114560) (c:=35314237440) (lo:=1519519496) (mid:=1519524629) (hi:=1519529672) (u:=5133) (v:=5043) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314728960=1519550056 :=
  positive_midpoint (a:=35314237440) (b:=35314728960) (c:=35315220480) (lo:=1519529672) (mid:=1519550056) (hi:=1519570253) (u:=20384) (v:=20197) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314483200=1519539835 :=
  positive_midpoint (a:=35314237440) (b:=35314483200) (c:=35314728960) (lo:=1519529672) (mid:=1519539835) (hi:=1519550056) (u:=10163) (v:=10221) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314360320=1519534774 :=
  positive_midpoint (a:=35314237440) (b:=35314360320) (c:=35314483200) (lo:=1519529672) (mid:=1519534774) (hi:=1519539835) (u:=5102) (v:=5061) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314606080=1519544952 :=
  positive_midpoint (a:=35314483200) (b:=35314606080) (c:=35314728960) (lo:=1519539835) (mid:=1519544952) (hi:=1519550056) (u:=5117) (v:=5104) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314974720=1519560170 :=
  positive_midpoint (a:=35314728960) (b:=35314974720) (c:=35315220480) (lo:=1519550056) (mid:=1519560170) (hi:=1519570253) (u:=10114) (v:=10083) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35314851840=1519555152 :=
  positive_midpoint (a:=35314728960) (b:=35314851840) (c:=35314974720) (lo:=1519550056) (mid:=1519555152) (hi:=1519560170) (u:=5096) (v:=5018) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315097600=1519565240 :=
  positive_midpoint (a:=35314974720) (b:=35315097600) (c:=35315220480) (lo:=1519560170) (mid:=1519565240) (hi:=1519570253) (u:=5070) (v:=5013) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316940800=1519641048 :=
  positive_midpoint (a:=35315220480) (b:=35316940800) (c:=35318784000) (lo:=1519570253) (mid:=1519641048) (hi:=1519717075) (u:=70795) (v:=76027) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315957760=1519600510 :=
  positive_midpoint (a:=35315220480) (b:=35315957760) (c:=35316940800) (lo:=1519570253) (mid:=1519600510) (hi:=1519641048) (u:=30257) (v:=40538) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315589120=1519585403 :=
  positive_midpoint (a:=35315220480) (b:=35315589120) (c:=35315957760) (lo:=1519570253) (mid:=1519585403) (hi:=1519600510) (u:=15150) (v:=15107) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315348404=1519575525 :=
  positive_midpoint (a:=35315220480) (b:=35315348404) (c:=35315589120) (lo:=1519570253) (mid:=1519575525) (hi:=1519585403) (u:=5272) (v:=9878) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315343360=1519575315 :=
  positive_midpoint (a:=35315220480) (b:=35315343360) (c:=35315348404) (lo:=1519570253) (mid:=1519575315) (hi:=1519575525) (u:=5062) (v:=210) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315466240=1519580368 :=
  positive_midpoint (a:=35315348404) (b:=35315466240) (c:=35315589120) (lo:=1519575525) (mid:=1519580368) (hi:=1519585403) (u:=4843) (v:=5035) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315834880=1519595465 :=
  positive_midpoint (a:=35315589120) (b:=35315834880) (c:=35315957760) (lo:=1519585403) (mid:=1519595465) (hi:=1519600510) (u:=10062) (v:=5045) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315712000=1519590432 :=
  positive_midpoint (a:=35315589120) (b:=35315712000) (c:=35315834880) (lo:=1519585403) (mid:=1519590432) (hi:=1519595465) (u:=5029) (v:=5033) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35315847281=1519595968 :=
  positive_midpoint (a:=35315834880) (b:=35315847281) (c:=35315957760) (lo:=1519595465) (mid:=1519595968) (hi:=1519600510) (u:=503) (v:=4542) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316449280=1519620714 :=
  positive_midpoint (a:=35315957760) (b:=35316449280) (c:=35316940800) (lo:=1519600510) (mid:=1519620714) (hi:=1519641048) (u:=20204) (v:=20334) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316203520=1519610633 :=
  positive_midpoint (a:=35315957760) (b:=35316203520) (c:=35316449280) (lo:=1519600510) (mid:=1519610633) (hi:=1519620714) (u:=10123) (v:=10081) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316080640=1519605595 :=
  positive_midpoint (a:=35315957760) (b:=35316080640) (c:=35316203520) (lo:=1519600510) (mid:=1519605595) (hi:=1519610633) (u:=5085) (v:=5038) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316326400=1519615690 :=
  positive_midpoint (a:=35316203520) (b:=35316326400) (c:=35316449280) (lo:=1519610633) (mid:=1519615690) (hi:=1519620714) (u:=5057) (v:=5024) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316695040=1519630825 :=
  positive_midpoint (a:=35316449280) (b:=35316695040) (c:=35316940800) (lo:=1519620714) (mid:=1519630825) (hi:=1519641048) (u:=10111) (v:=10223) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316572160=1519625791 :=
  positive_midpoint (a:=35316449280) (b:=35316572160) (c:=35316695040) (lo:=1519620714) (mid:=1519625791) (hi:=1519630825) (u:=5077) (v:=5034) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35316817920=1519635896 :=
  positive_midpoint (a:=35316695040) (b:=35316817920) (c:=35316940800) (lo:=1519630825) (mid:=1519635896) (hi:=1519641048) (u:=5071) (v:=5152) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317923840=1519681526 :=
  positive_midpoint (a:=35316940800) (b:=35317923840) (c:=35318784000) (lo:=1519641048) (mid:=1519681526) (hi:=1519717075) (u:=40478) (v:=35549) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317432320=1519661405 :=
  positive_midpoint (a:=35316940800) (b:=35317432320) (c:=35317923840) (lo:=1519641048) (mid:=1519661405) (hi:=1519681526) (u:=20357) (v:=20121) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317186560=1519651225 :=
  positive_midpoint (a:=35316940800) (b:=35317186560) (c:=35317432320) (lo:=1519641048) (mid:=1519651225) (hi:=1519661405) (u:=10177) (v:=10180) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317063680=1519646142 :=
  positive_midpoint (a:=35316940800) (b:=35317063680) (c:=35317186560) (lo:=1519641048) (mid:=1519646142) (hi:=1519651225) (u:=5094) (v:=5083) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317309440=1519656285 :=
  positive_midpoint (a:=35317186560) (b:=35317309440) (c:=35317432320) (lo:=1519651225) (mid:=1519656285) (hi:=1519661405) (u:=5060) (v:=5120) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317678080=1519671439 :=
  positive_midpoint (a:=35317432320) (b:=35317678080) (c:=35317923840) (lo:=1519661405) (mid:=1519671439) (hi:=1519681526) (u:=10034) (v:=10087) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317555200=1519666422 :=
  positive_midpoint (a:=35317432320) (b:=35317555200) (c:=35317678080) (lo:=1519661405) (mid:=1519666422) (hi:=1519671439) (u:=5017) (v:=5017) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35317800960=1519676489 :=
  positive_midpoint (a:=35317678080) (b:=35317800960) (c:=35317923840) (lo:=1519671439) (mid:=1519676489) (hi:=1519681526) (u:=5050) (v:=5037) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318341875=1519698778 :=
  positive_midpoint (a:=35317923840) (b:=35318341875) (c:=35318784000) (lo:=1519681526) (mid:=1519698778) (hi:=1519717075) (u:=17252) (v:=18297) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318169600=1519691714 :=
  positive_midpoint (a:=35317923840) (b:=35318169600) (c:=35318341875) (lo:=1519681526) (mid:=1519691714) (hi:=1519698778) (u:=10188) (v:=7064) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318046720=1519686605 :=
  positive_midpoint (a:=35317923840) (b:=35318046720) (c:=35318169600) (lo:=1519681526) (mid:=1519686605) (hi:=1519691714) (u:=5079) (v:=5109) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318292480=1519696743 :=
  positive_midpoint (a:=35318169600) (b:=35318292480) (c:=35318341875) (lo:=1519691714) (mid:=1519696743) (hi:=1519698778) (u:=5029) (v:=2035) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318538240=1519706969 :=
  positive_midpoint (a:=35318341875) (b:=35318538240) (c:=35318784000) (lo:=1519698778) (mid:=1519706969) (hi:=1519717075) (u:=8191) (v:=10106) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318415360=1519701832 :=
  positive_midpoint (a:=35318341875) (b:=35318415360) (c:=35318538240) (lo:=1519698778) (mid:=1519701832) (hi:=1519706969) (u:=3054) (v:=5137) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318661120=1519711955 :=
  positive_midpoint (a:=35318538240) (b:=35318661120) (c:=35318784000) (lo:=1519706969) (mid:=1519711955) (hi:=1519717075) (u:=4986) (v:=5120) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank283193FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35311607278:ℕ).primeCounting=1519421287 := c448 h0 h1
theorem rank283183FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35312854232:ℕ).primeCounting=1519472611 := c459 h0 h1
theorem rank283181FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35313103633:ℕ).primeCounting=1519482829 := c462 h0 h1
theorem rank283163FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35315348403:ℕ).primeCounting=1519575525 := c482 h0 h1
theorem rank283159FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35315847280:ℕ).primeCounting=1519595968 := c487 h0 h1
theorem rank283139FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35318341874:ℕ).primeCounting=1519698778 := c508 h0 h1
end ConfirmedCensus35259801600To35763118080
