module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c672 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804295680=1333329530 :=
  positive_midpoint (a:=30800855040) (b:=30804295680) (c:=30807859200) (lo:=1333187188) (mid:=1333329530) (hi:=1333476875) (u:=142342) (v:=147345) b640_672 b672_704 (c640 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c656 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802687227=1333262898 :=
  positive_midpoint (a:=30800855040) (b:=30802687227) (c:=30804295680) (lo:=1333187188) (mid:=1333262898) (hi:=1333329530) (u:=75710) (v:=66632) b640_656 b656_672 (c640 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c648 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801715200=1333222780 :=
  positive_midpoint (a:=30800855040) (b:=30801715200) (c:=30802687227) (lo:=1333187188) (mid:=1333222780) (hi:=1333262898) (u:=35592) (v:=40118) b640_648 b648_656 (c640 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c644 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801346560=1333207480 :=
  positive_midpoint (a:=30800855040) (b:=30801346560) (c:=30801715200) (lo:=1333187188) (mid:=1333207480) (hi:=1333222780) (u:=20292) (v:=15300) b640_644 b644_648 (c640 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c642 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801100800=1333197326 :=
  positive_midpoint (a:=30800855040) (b:=30801100800) (c:=30801346560) (lo:=1333187188) (mid:=1333197326) (hi:=1333207480) (u:=10138) (v:=10154) b640_642 b642_644 (c640 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c641 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30800977920=1333192298 :=
  positive_midpoint (a:=30800855040) (b:=30800977920) (c:=30801100800) (lo:=1333187188) (mid:=1333192298) (hi:=1333197326) (u:=5110) (v:=5028) delta640 delta641 (c640 h0 h1) (c642 h0 h1) (by decide) (by decide)
theorem c643 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801223680=1333202389 :=
  positive_midpoint (a:=30801100800) (b:=30801223680) (c:=30801346560) (lo:=1333197326) (mid:=1333202389) (hi:=1333207480) (u:=5063) (v:=5091) delta642 delta643 (c642 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c646 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801469440=1333212608 :=
  positive_midpoint (a:=30801346560) (b:=30801469440) (c:=30801715200) (lo:=1333207480) (mid:=1333212608) (hi:=1333222780) (u:=5128) (v:=10172) b644_646 b646_648 (c644 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c645 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801358956=1333207999 :=
  positive_midpoint (a:=30801346560) (b:=30801358956) (c:=30801469440) (lo:=1333207480) (mid:=1333207999) (hi:=1333212608) (u:=519) (v:=4609) delta644 delta645 (c644 h0 h1) (c646 h0 h1) (by decide) (by decide)
theorem c647 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801592320=1333217652 :=
  positive_midpoint (a:=30801469440) (b:=30801592320) (c:=30801715200) (lo:=1333212608) (mid:=1333217652) (hi:=1333222780) (u:=5044) (v:=5128) delta646 delta647 (c646 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c652 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802206720=1333243101 :=
  positive_midpoint (a:=30801715200) (b:=30802206720) (c:=30802687227) (lo:=1333222780) (mid:=1333243101) (hi:=1333262898) (u:=20321) (v:=19797) b648_652 b652_656 (c648 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c650 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801960960=1333233052 :=
  positive_midpoint (a:=30801715200) (b:=30801960960) (c:=30802206720) (lo:=1333222780) (mid:=1333233052) (hi:=1333243101) (u:=10272) (v:=10049) b648_650 b650_652 (c648 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c649 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30801838080=1333227944 :=
  positive_midpoint (a:=30801715200) (b:=30801838080) (c:=30801960960) (lo:=1333222780) (mid:=1333227944) (hi:=1333233052) (u:=5164) (v:=5108) delta648 delta649 (c648 h0 h1) (c650 h0 h1) (by decide) (by decide)
theorem c651 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802083840=1333238081 :=
  positive_midpoint (a:=30801960960) (b:=30802083840) (c:=30802206720) (lo:=1333233052) (mid:=1333238081) (hi:=1333243101) (u:=5029) (v:=5020) delta650 delta651 (c650 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c654 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802452480=1333253244 :=
  positive_midpoint (a:=30802206720) (b:=30802452480) (c:=30802687227) (lo:=1333243101) (mid:=1333253244) (hi:=1333262898) (u:=10143) (v:=9654) b652_654 b654_656 (c652 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c653 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802329600=1333248228 :=
  positive_midpoint (a:=30802206720) (b:=30802329600) (c:=30802452480) (lo:=1333243101) (mid:=1333248228) (hi:=1333253244) (u:=5127) (v:=5016) delta652 delta653 (c652 h0 h1) (c654 h0 h1) (by decide) (by decide)
theorem c655 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802575360=1333258314 :=
  positive_midpoint (a:=30802452480) (b:=30802575360) (c:=30802687227) (lo:=1333253244) (mid:=1333258314) (hi:=1333262898) (u:=5070) (v:=4584) delta654 delta655 (c654 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c664 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803435520=1333294119 :=
  positive_midpoint (a:=30802687227) (b:=30803435520) (c:=30804295680) (lo:=1333262898) (mid:=1333294119) (hi:=1333329530) (u:=31221) (v:=35411) b656_664 b664_672 (c656 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c660 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803066880=1333278692 :=
  positive_midpoint (a:=30802687227) (b:=30803066880) (c:=30803435520) (lo:=1333262898) (mid:=1333278692) (hi:=1333294119) (u:=15794) (v:=15427) b656_660 b660_664 (c656 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c658 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802821120=1333268494 :=
  positive_midpoint (a:=30802687227) (b:=30802821120) (c:=30803066880) (lo:=1333262898) (mid:=1333268494) (hi:=1333278692) (u:=5596) (v:=10198) b656_658 b658_660 (c656 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c657 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802698240=1333263378 :=
  positive_midpoint (a:=30802687227) (b:=30802698240) (c:=30802821120) (lo:=1333262898) (mid:=1333263378) (hi:=1333268494) (u:=480) (v:=5116) delta656 delta657 (c656 h0 h1) (c658 h0 h1) (by decide) (by decide)
theorem c659 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30802944000=1333273541 :=
  positive_midpoint (a:=30802821120) (b:=30802944000) (c:=30803066880) (lo:=1333268494) (mid:=1333273541) (hi:=1333278692) (u:=5047) (v:=5151) delta658 delta659 (c658 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c662 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803256521=1333286607 :=
  positive_midpoint (a:=30803066880) (b:=30803256521) (c:=30803435520) (lo:=1333278692) (mid:=1333286607) (hi:=1333294119) (u:=7915) (v:=7512) b660_662 b662_664 (c660 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c661 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803189760=1333283820 :=
  positive_midpoint (a:=30803066880) (b:=30803189760) (c:=30803256521) (lo:=1333278692) (mid:=1333283820) (hi:=1333286607) (u:=5128) (v:=2787) delta660 delta661 (c660 h0 h1) (c662 h0 h1) (by decide) (by decide)
theorem c663 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803312640=1333288907 :=
  positive_midpoint (a:=30803256521) (b:=30803312640) (c:=30803435520) (lo:=1333286607) (mid:=1333288907) (hi:=1333294119) (u:=2300) (v:=5212) delta662 delta663 (c662 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c668 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803804160=1333309381 :=
  positive_midpoint (a:=30803435520) (b:=30803804160) (c:=30804295680) (lo:=1333294119) (mid:=1333309381) (hi:=1333329530) (u:=15262) (v:=20149) b664_668 b668_672 (c664 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c666 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803636062=1333302370 :=
  positive_midpoint (a:=30803435520) (b:=30803636062) (c:=30803804160) (lo:=1333294119) (mid:=1333302370) (hi:=1333309381) (u:=8251) (v:=7011) b664_666 b666_668 (c664 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c665 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803558400=1333299137 :=
  positive_midpoint (a:=30803435520) (b:=30803558400) (c:=30803636062) (lo:=1333294119) (mid:=1333299137) (hi:=1333302370) (u:=5018) (v:=3233) delta664 delta665 (c664 h0 h1) (c666 h0 h1) (by decide) (by decide)
theorem c667 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803681280=1333304262 :=
  positive_midpoint (a:=30803636062) (b:=30803681280) (c:=30803804160) (lo:=1333302370) (mid:=1333304262) (hi:=1333309381) (u:=1892) (v:=5119) delta666 delta667 (c666 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c670 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804049920=1333319423 :=
  positive_midpoint (a:=30803804160) (b:=30804049920) (c:=30804295680) (lo:=1333309381) (mid:=1333319423) (hi:=1333329530) (u:=10042) (v:=10107) b668_670 b670_672 (c668 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c669 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30803927040=1333314399 :=
  positive_midpoint (a:=30803804160) (b:=30803927040) (c:=30804049920) (lo:=1333309381) (mid:=1333314399) (hi:=1333319423) (u:=5018) (v:=5024) delta668 delta669 (c668 h0 h1) (c670 h0 h1) (by decide) (by decide)
theorem c671 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804172800=1333324517 :=
  positive_midpoint (a:=30804049920) (b:=30804172800) (c:=30804295680) (lo:=1333319423) (mid:=1333324517) (hi:=1333329530) (u:=5094) (v:=5013) delta670 delta671 (c670 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c688 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806016000=1333400588 :=
  positive_midpoint (a:=30804295680) (b:=30806016000) (c:=30807859200) (lo:=1333329530) (mid:=1333400588) (hi:=1333476875) (u:=71058) (v:=76287) b672_688 b688_704 (c672 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c680 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805278720=1333370180 :=
  positive_midpoint (a:=30804295680) (b:=30805278720) (c:=30806016000) (lo:=1333329530) (mid:=1333370180) (hi:=1333400588) (u:=40650) (v:=30408) b672_680 b680_688 (c672 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c676 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804787200=1333349898 :=
  positive_midpoint (a:=30804295680) (b:=30804787200) (c:=30805278720) (lo:=1333329530) (mid:=1333349898) (hi:=1333370180) (u:=20368) (v:=20282) b672_676 b676_680 (c672 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c674 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804541440=1333339785 :=
  positive_midpoint (a:=30804295680) (b:=30804541440) (c:=30804787200) (lo:=1333329530) (mid:=1333339785) (hi:=1333349898) (u:=10255) (v:=10113) b672_674 b674_676 (c672 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c673 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804418560=1333334667 :=
  positive_midpoint (a:=30804295680) (b:=30804418560) (c:=30804541440) (lo:=1333329530) (mid:=1333334667) (hi:=1333339785) (u:=5137) (v:=5118) delta672 delta673 (c672 h0 h1) (c674 h0 h1) (by decide) (by decide)
theorem c675 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804664320=1333344799 :=
  positive_midpoint (a:=30804541440) (b:=30804664320) (c:=30804787200) (lo:=1333339785) (mid:=1333344799) (hi:=1333349898) (u:=5014) (v:=5099) delta674 delta675 (c674 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c678 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805032960=1333360043 :=
  positive_midpoint (a:=30804787200) (b:=30805032960) (c:=30805278720) (lo:=1333349898) (mid:=1333360043) (hi:=1333370180) (u:=10145) (v:=10137) b676_678 b678_680 (c676 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c677 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30804910080=1333355008 :=
  positive_midpoint (a:=30804787200) (b:=30804910080) (c:=30805032960) (lo:=1333349898) (mid:=1333355008) (hi:=1333360043) (u:=5110) (v:=5035) delta676 delta677 (c676 h0 h1) (c678 h0 h1) (by decide) (by decide)
theorem c679 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805155840=1333365113 :=
  positive_midpoint (a:=30805032960) (b:=30805155840) (c:=30805278720) (lo:=1333360043) (mid:=1333365113) (hi:=1333370180) (u:=5070) (v:=5067) delta678 delta679 (c678 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c684 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805533907=1333380633 :=
  positive_midpoint (a:=30805278720) (b:=30805533907) (c:=30806016000) (lo:=1333370180) (mid:=1333380633) (hi:=1333400588) (u:=10453) (v:=19955) b680_684 b684_688 (c680 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c682 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805401600=1333375211 :=
  positive_midpoint (a:=30805278720) (b:=30805401600) (c:=30805533907) (lo:=1333370180) (mid:=1333375211) (hi:=1333380633) (u:=5031) (v:=5422) b680_682 b682_684 (c680 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c681 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805344112=1333372874 :=
  positive_midpoint (a:=30805278720) (b:=30805344112) (c:=30805401600) (lo:=1333370180) (mid:=1333372874) (hi:=1333375211) (u:=2694) (v:=2337) delta680 delta681 (c680 h0 h1) (c682 h0 h1) (by decide) (by decide)
theorem c683 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805524480=1333380247 :=
  positive_midpoint (a:=30805401600) (b:=30805524480) (c:=30805533907) (lo:=1333375211) (mid:=1333380247) (hi:=1333380633) (u:=5036) (v:=386) delta682 delta683 (c682 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c686 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805770240=1333390423 :=
  positive_midpoint (a:=30805533907) (b:=30805770240) (c:=30806016000) (lo:=1333380633) (mid:=1333390423) (hi:=1333400588) (u:=9790) (v:=10165) b684_686 b686_688 (c684 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c685 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805647360=1333385405 :=
  positive_midpoint (a:=30805533907) (b:=30805647360) (c:=30805770240) (lo:=1333380633) (mid:=1333385405) (hi:=1333390423) (u:=4772) (v:=5018) delta684 delta685 (c684 h0 h1) (c686 h0 h1) (by decide) (by decide)
theorem c687 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30805893120=1333395452 :=
  positive_midpoint (a:=30805770240) (b:=30805893120) (c:=30806016000) (lo:=1333390423) (mid:=1333395452) (hi:=1333400588) (u:=5029) (v:=5136) delta686 delta687 (c686 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c696 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806999040=1333441234 :=
  positive_midpoint (a:=30806016000) (b:=30806999040) (c:=30807859200) (lo:=1333400588) (mid:=1333441234) (hi:=1333476875) (u:=40646) (v:=35641) b688_696 b696_704 (c688 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c692 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806507520=1333420986 :=
  positive_midpoint (a:=30806016000) (b:=30806507520) (c:=30806999040) (lo:=1333400588) (mid:=1333420986) (hi:=1333441234) (u:=20398) (v:=20248) b688_692 b692_696 (c688 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c690 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806261760=1333410737 :=
  positive_midpoint (a:=30806016000) (b:=30806261760) (c:=30806507520) (lo:=1333400588) (mid:=1333410737) (hi:=1333420986) (u:=10149) (v:=10249) b688_690 b690_692 (c688 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c689 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806138880=1333405659 :=
  positive_midpoint (a:=30806016000) (b:=30806138880) (c:=30806261760) (lo:=1333400588) (mid:=1333405659) (hi:=1333410737) (u:=5071) (v:=5078) delta688 delta689 (c688 h0 h1) (c690 h0 h1) (by decide) (by decide)
theorem c691 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806384640=1333415862 :=
  positive_midpoint (a:=30806261760) (b:=30806384640) (c:=30806507520) (lo:=1333410737) (mid:=1333415862) (hi:=1333420986) (u:=5125) (v:=5124) delta690 delta691 (c690 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c694 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806753280=1333431079 :=
  positive_midpoint (a:=30806507520) (b:=30806753280) (c:=30806999040) (lo:=1333420986) (mid:=1333431079) (hi:=1333441234) (u:=10093) (v:=10155) b692_694 b694_696 (c692 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c693 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806630400=1333426029 :=
  positive_midpoint (a:=30806507520) (b:=30806630400) (c:=30806753280) (lo:=1333420986) (mid:=1333426029) (hi:=1333431079) (u:=5043) (v:=5050) delta692 delta693 (c692 h0 h1) (c694 h0 h1) (by decide) (by decide)
theorem c695 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30806876160=1333436182 :=
  positive_midpoint (a:=30806753280) (b:=30806876160) (c:=30806999040) (lo:=1333431079) (mid:=1333436182) (hi:=1333441234) (u:=5103) (v:=5052) delta694 delta695 (c694 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c700 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807490560=1333461615 :=
  positive_midpoint (a:=30806999040) (b:=30807490560) (c:=30807859200) (lo:=1333441234) (mid:=1333461615) (hi:=1333476875) (u:=20381) (v:=15260) b696_700 b700_704 (c696 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c698 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807244800=1333451367 :=
  positive_midpoint (a:=30806999040) (b:=30807244800) (c:=30807490560) (lo:=1333441234) (mid:=1333451367) (hi:=1333461615) (u:=10133) (v:=10248) b696_698 b698_700 (c696 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c697 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807121920=1333446334 :=
  positive_midpoint (a:=30806999040) (b:=30807121920) (c:=30807244800) (lo:=1333441234) (mid:=1333446334) (hi:=1333451367) (u:=5100) (v:=5033) delta696 delta697 (c696 h0 h1) (c698 h0 h1) (by decide) (by decide)
theorem c699 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807367680=1333456449 :=
  positive_midpoint (a:=30807244800) (b:=30807367680) (c:=30807490560) (lo:=1333451367) (mid:=1333456449) (hi:=1333461615) (u:=5082) (v:=5166) delta698 delta699 (c698 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c702 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807736320=1333471843 :=
  positive_midpoint (a:=30807490560) (b:=30807736320) (c:=30807859200) (lo:=1333461615) (mid:=1333471843) (hi:=1333476875) (u:=10228) (v:=5032) b700_702 b702_704 (c700 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c701 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807613440=1333466753 :=
  positive_midpoint (a:=30807490560) (b:=30807613440) (c:=30807736320) (lo:=1333461615) (mid:=1333466753) (hi:=1333471843) (u:=5138) (v:=5090) delta700 delta701 (c700 h0 h1) (c702 h0 h1) (by decide) (by decide)
theorem c703 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807811629=1333474940 :=
  positive_midpoint (a:=30807736320) (b:=30807811629) (c:=30807859200) (lo:=1333471843) (mid:=1333474940) (hi:=1333476875) (u:=3097) (v:=1935) delta702 delta703 (c702 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem rank324661FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30801358955:ℕ).primeCounting=1333207999 := c645 h0 h1
theorem rank324647FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30802687226:ℕ).primeCounting=1333262898 := c656 h0 h1
theorem rank324641FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30803256520:ℕ).primeCounting=1333286607 := c662 h0 h1
theorem rank324637FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30803636061:ℕ).primeCounting=1333302370 := c666 h0 h1
theorem rank324619FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30805344111:ℕ).primeCounting=1333372874 := c681 h0 h1
theorem rank324617FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30805533906:ℕ).primeCounting=1333380633 := c684 h0 h1
theorem rank324593FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30807811628:ℕ).primeCounting=1333474940 := c703 h0 h1
end ConfirmedCensus30729953280To31233269760
