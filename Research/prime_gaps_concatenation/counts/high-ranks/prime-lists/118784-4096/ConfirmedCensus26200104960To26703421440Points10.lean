module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c672 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272716048=1145087591 :=
  positive_midpoint (a:=26269286400) (b:=26272716048) (c:=26276290560) (lo:=1144944666) (mid:=1145087591) (hi:=1145236144) (u:=142925) (v:=148553) b640_672 b672_704 (c640 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c656 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271006720=1145016224 :=
  positive_midpoint (a:=26269286400) (b:=26271006720) (c:=26272716048) (lo:=1144944666) (mid:=1145016224) (hi:=1145087591) (u:=71558) (v:=71367) b640_656 b656_672 (c640 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c648 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270269440=1144985616 :=
  positive_midpoint (a:=26269286400) (b:=26270269440) (c:=26271006720) (lo:=1144944666) (mid:=1144985616) (hi:=1145016224) (u:=40950) (v:=30608) b640_648 b648_656 (c640 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c644 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269777920=1144965065 :=
  positive_midpoint (a:=26269286400) (b:=26269777920) (c:=26270269440) (lo:=1144944666) (mid:=1144965065) (hi:=1144985616) (u:=20399) (v:=20551) b640_644 b644_648 (c640 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c642 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269532160=1144954849 :=
  positive_midpoint (a:=26269286400) (b:=26269532160) (c:=26269777920) (lo:=1144944666) (mid:=1144954849) (hi:=1144965065) (u:=10183) (v:=10216) b640_642 b642_644 (c640 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c641 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269409280=1144949834 :=
  positive_midpoint (a:=26269286400) (b:=26269409280) (c:=26269532160) (lo:=1144944666) (mid:=1144949834) (hi:=1144954849) (u:=5168) (v:=5015) delta640 delta641 (c640 h0 h1) (c642 h0 h1) (by decide) (by decide)
theorem c643 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269655040=1144959927 :=
  positive_midpoint (a:=26269532160) (b:=26269655040) (c:=26269777920) (lo:=1144954849) (mid:=1144959927) (hi:=1144965065) (u:=5078) (v:=5138) delta642 delta643 (c642 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c646 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270023680=1144975396 :=
  positive_midpoint (a:=26269777920) (b:=26270023680) (c:=26270269440) (lo:=1144965065) (mid:=1144975396) (hi:=1144985616) (u:=10331) (v:=10220) b644_646 b646_648 (c644 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c645 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269900800=1144970234 :=
  positive_midpoint (a:=26269777920) (b:=26269900800) (c:=26270023680) (lo:=1144965065) (mid:=1144970234) (hi:=1144975396) (u:=5169) (v:=5162) delta644 delta645 (c644 h0 h1) (c646 h0 h1) (by decide) (by decide)
theorem c647 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270146560=1144980526 :=
  positive_midpoint (a:=26270023680) (b:=26270146560) (c:=26270269440) (lo:=1144975396) (mid:=1144980526) (hi:=1144985616) (u:=5130) (v:=5090) delta646 delta647 (c646 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c652 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270638080=1145000895 :=
  positive_midpoint (a:=26270269440) (b:=26270638080) (c:=26271006720) (lo:=1144985616) (mid:=1145000895) (hi:=1145016224) (u:=15279) (v:=15329) b648_652 b652_656 (c648 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c650 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270392320=1144990759 :=
  positive_midpoint (a:=26270269440) (b:=26270392320) (c:=26270638080) (lo:=1144985616) (mid:=1144990759) (hi:=1145000895) (u:=5143) (v:=10136) b648_650 b650_652 (c648 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c649 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270369388=1144989784 :=
  positive_midpoint (a:=26270269440) (b:=26270369388) (c:=26270392320) (lo:=1144985616) (mid:=1144989784) (hi:=1144990759) (u:=4168) (v:=975) delta648 delta649 (c648 h0 h1) (c650 h0 h1) (by decide) (by decide)
theorem c651 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270515200=1144995823 :=
  positive_midpoint (a:=26270392320) (b:=26270515200) (c:=26270638080) (lo:=1144990759) (mid:=1144995823) (hi:=1145000895) (u:=5064) (v:=5072) delta650 delta651 (c650 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c654 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270783474=1145006904 :=
  positive_midpoint (a:=26270638080) (b:=26270783474) (c:=26271006720) (lo:=1145000895) (mid:=1145006904) (hi:=1145016224) (u:=6009) (v:=9320) b652_654 b654_656 (c652 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c653 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270760960=1145005964 :=
  positive_midpoint (a:=26270638080) (b:=26270760960) (c:=26270783474) (lo:=1145000895) (mid:=1145005964) (hi:=1145006904) (u:=5069) (v:=940) delta652 delta653 (c652 h0 h1) (c654 h0 h1) (by decide) (by decide)
theorem c655 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26270883840=1145011142 :=
  positive_midpoint (a:=26270783474) (b:=26270883840) (c:=26271006720) (lo:=1145006904) (mid:=1145011142) (hi:=1145016224) (u:=4238) (v:=5082) delta654 delta655 (c654 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c664 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271866880=1145052025 :=
  positive_midpoint (a:=26271006720) (b:=26271866880) (c:=26272716048) (lo:=1145016224) (mid:=1145052025) (hi:=1145087591) (u:=35801) (v:=35566) b656_664 b664_672 (c656 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c660 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271473646=1145035655 :=
  positive_midpoint (a:=26271006720) (b:=26271473646) (c:=26271866880) (lo:=1145016224) (mid:=1145035655) (hi:=1145052025) (u:=19431) (v:=16370) b656_660 b660_664 (c656 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c658 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271252480=1145026520 :=
  positive_midpoint (a:=26271006720) (b:=26271252480) (c:=26271473646) (lo:=1145016224) (mid:=1145026520) (hi:=1145035655) (u:=10296) (v:=9135) b656_658 b658_660 (c656 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c657 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271129600=1145021411 :=
  positive_midpoint (a:=26271006720) (b:=26271129600) (c:=26271252480) (lo:=1145016224) (mid:=1145021411) (hi:=1145026520) (u:=5187) (v:=5109) delta656 delta657 (c656 h0 h1) (c658 h0 h1) (by decide) (by decide)
theorem c659 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271375360=1145031566 :=
  positive_midpoint (a:=26271252480) (b:=26271375360) (c:=26271473646) (lo:=1145026520) (mid:=1145031566) (hi:=1145035655) (u:=5046) (v:=4089) delta658 delta659 (c658 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c662 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271621120=1145041810 :=
  positive_midpoint (a:=26271473646) (b:=26271621120) (c:=26271866880) (lo:=1145035655) (mid:=1145041810) (hi:=1145052025) (u:=6155) (v:=10215) b660_662 b662_664 (c660 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c661 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271498240=1145036725 :=
  positive_midpoint (a:=26271473646) (b:=26271498240) (c:=26271621120) (lo:=1145035655) (mid:=1145036725) (hi:=1145041810) (u:=1070) (v:=5085) delta660 delta661 (c660 h0 h1) (c662 h0 h1) (by decide) (by decide)
theorem c663 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271744000=1145046842 :=
  positive_midpoint (a:=26271621120) (b:=26271744000) (c:=26271866880) (lo:=1145041810) (mid:=1145046842) (hi:=1145052025) (u:=5032) (v:=5183) delta662 delta663 (c662 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c668 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272301901=1145070363 :=
  positive_midpoint (a:=26271866880) (b:=26272301901) (c:=26272716048) (lo:=1145052025) (mid:=1145070363) (hi:=1145087591) (u:=18338) (v:=17228) b664_668 b668_672 (c664 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c666 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272112640=1145062327 :=
  positive_midpoint (a:=26271866880) (b:=26272112640) (c:=26272301901) (lo:=1145052025) (mid:=1145062327) (hi:=1145070363) (u:=10302) (v:=8036) b664_666 b666_668 (c664 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c665 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26271989760=1145057201 :=
  positive_midpoint (a:=26271866880) (b:=26271989760) (c:=26272112640) (lo:=1145052025) (mid:=1145057201) (hi:=1145062327) (u:=5176) (v:=5126) delta664 delta665 (c664 h0 h1) (c666 h0 h1) (by decide) (by decide)
theorem c667 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272235520=1145067552 :=
  positive_midpoint (a:=26272112640) (b:=26272235520) (c:=26272301901) (lo:=1145062327) (mid:=1145067552) (hi:=1145070363) (u:=5225) (v:=2811) delta666 delta667 (c666 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c670 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272481280=1145077840 :=
  positive_midpoint (a:=26272301901) (b:=26272481280) (c:=26272716048) (lo:=1145070363) (mid:=1145077840) (hi:=1145087591) (u:=7477) (v:=9751) b668_670 b670_672 (c668 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c669 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272358400=1145072724 :=
  positive_midpoint (a:=26272301901) (b:=26272358400) (c:=26272481280) (lo:=1145070363) (mid:=1145072724) (hi:=1145077840) (u:=2361) (v:=5116) delta668 delta669 (c668 h0 h1) (c670 h0 h1) (by decide) (by decide)
theorem c671 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272604160=1145082924 :=
  positive_midpoint (a:=26272481280) (b:=26272604160) (c:=26272716048) (lo:=1145077840) (mid:=1145082924) (hi:=1145087591) (u:=5084) (v:=4667) delta670 delta671 (c670 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c688 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274447360=1145159484 :=
  positive_midpoint (a:=26272716048) (b:=26274447360) (c:=26276290560) (lo:=1145087591) (mid:=1145159484) (hi:=1145236144) (u:=71893) (v:=76660) b672_688 b688_704 (c672 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c680 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273464320=1145118634 :=
  positive_midpoint (a:=26272716048) (b:=26273464320) (c:=26274447360) (lo:=1145087591) (mid:=1145118634) (hi:=1145159484) (u:=31043) (v:=40850) b672_680 b680_688 (c672 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c676 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272972800=1145098311 :=
  positive_midpoint (a:=26272716048) (b:=26272972800) (c:=26273464320) (lo:=1145087591) (mid:=1145098311) (hi:=1145118634) (u:=10720) (v:=20323) b672_676 b676_680 (c672 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c674 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272849920=1145093123 :=
  positive_midpoint (a:=26272716048) (b:=26272849920) (c:=26272972800) (lo:=1145087591) (mid:=1145093123) (hi:=1145098311) (u:=5532) (v:=5188) b672_674 b674_676 (c672 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c673 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272727040=1145088031 :=
  positive_midpoint (a:=26272716048) (b:=26272727040) (c:=26272849920) (lo:=1145087591) (mid:=1145088031) (hi:=1145093123) (u:=440) (v:=5092) delta672 delta673 (c672 h0 h1) (c674 h0 h1) (by decide) (by decide)
theorem c675 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26272854099=1145093283 :=
  positive_midpoint (a:=26272849920) (b:=26272854099) (c:=26272972800) (lo:=1145093123) (mid:=1145093283) (hi:=1145098311) (u:=160) (v:=5028) delta674 delta675 (c674 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c678 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273218560=1145108457 :=
  positive_midpoint (a:=26272972800) (b:=26273218560) (c:=26273464320) (lo:=1145098311) (mid:=1145108457) (hi:=1145118634) (u:=10146) (v:=10177) b676_678 b678_680 (c676 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c677 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273095680=1145103424 :=
  positive_midpoint (a:=26272972800) (b:=26273095680) (c:=26273218560) (lo:=1145098311) (mid:=1145103424) (hi:=1145108457) (u:=5113) (v:=5033) delta676 delta677 (c676 h0 h1) (c678 h0 h1) (by decide) (by decide)
theorem c679 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273341440=1145113597 :=
  positive_midpoint (a:=26273218560) (b:=26273341440) (c:=26273464320) (lo:=1145108457) (mid:=1145113597) (hi:=1145118634) (u:=5140) (v:=5037) delta678 delta679 (c678 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c684 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273955840=1145139064 :=
  positive_midpoint (a:=26273464320) (b:=26273955840) (c:=26274447360) (lo:=1145118634) (mid:=1145139064) (hi:=1145159484) (u:=20430) (v:=20420) b680_684 b684_688 (c680 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c682 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273710080=1145128854 :=
  positive_midpoint (a:=26273464320) (b:=26273710080) (c:=26273955840) (lo:=1145118634) (mid:=1145128854) (hi:=1145139064) (u:=10220) (v:=10210) b680_682 b682_684 (c680 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c681 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273587200=1145123689 :=
  positive_midpoint (a:=26273464320) (b:=26273587200) (c:=26273710080) (lo:=1145118634) (mid:=1145123689) (hi:=1145128854) (u:=5055) (v:=5165) delta680 delta681 (c680 h0 h1) (c682 h0 h1) (by decide) (by decide)
theorem c683 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26273832960=1145133939 :=
  positive_midpoint (a:=26273710080) (b:=26273832960) (c:=26273955840) (lo:=1145128854) (mid:=1145133939) (hi:=1145139064) (u:=5085) (v:=5125) delta682 delta683 (c682 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c686 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274201600=1145149296 :=
  positive_midpoint (a:=26273955840) (b:=26274201600) (c:=26274447360) (lo:=1145139064) (mid:=1145149296) (hi:=1145159484) (u:=10232) (v:=10188) b684_686 b686_688 (c684 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c685 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274078720=1145144216 :=
  positive_midpoint (a:=26273955840) (b:=26274078720) (c:=26274201600) (lo:=1145139064) (mid:=1145144216) (hi:=1145149296) (u:=5152) (v:=5080) delta684 delta685 (c684 h0 h1) (c686 h0 h1) (by decide) (by decide)
theorem c687 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274324480=1145154329 :=
  positive_midpoint (a:=26274201600) (b:=26274324480) (c:=26274447360) (lo:=1145149296) (mid:=1145154329) (hi:=1145159484) (u:=5033) (v:=5155) delta686 delta687 (c686 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c696 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275307520=1145195289 :=
  positive_midpoint (a:=26274447360) (b:=26275307520) (c:=26276290560) (lo:=1145159484) (mid:=1145195289) (hi:=1145236144) (u:=35805) (v:=40855) b688_696 b696_704 (c688 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c692 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274925051=1145179366 :=
  positive_midpoint (a:=26274447360) (b:=26274925051) (c:=26275307520) (lo:=1145159484) (mid:=1145179366) (hi:=1145195289) (u:=19882) (v:=15923) b688_692 b692_696 (c688 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c690 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274693120=1145169796 :=
  positive_midpoint (a:=26274447360) (b:=26274693120) (c:=26274925051) (lo:=1145159484) (mid:=1145169796) (hi:=1145179366) (u:=10312) (v:=9570) b688_690 b690_692 (c688 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c689 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274570240=1145164603 :=
  positive_midpoint (a:=26274447360) (b:=26274570240) (c:=26274693120) (lo:=1145159484) (mid:=1145164603) (hi:=1145169796) (u:=5119) (v:=5193) delta688 delta689 (c688 h0 h1) (c690 h0 h1) (by decide) (by decide)
theorem c691 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274816000=1145174922 :=
  positive_midpoint (a:=26274693120) (b:=26274816000) (c:=26274925051) (lo:=1145169796) (mid:=1145174922) (hi:=1145179366) (u:=5126) (v:=4444) delta690 delta691 (c690 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c694 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275061760=1145185081 :=
  positive_midpoint (a:=26274925051) (b:=26275061760) (c:=26275307520) (lo:=1145179366) (mid:=1145185081) (hi:=1145195289) (u:=5715) (v:=10208) b692_694 b694_696 (c692 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c693 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26274938880=1145179968 :=
  positive_midpoint (a:=26274925051) (b:=26274938880) (c:=26275061760) (lo:=1145179366) (mid:=1145179968) (hi:=1145185081) (u:=602) (v:=5113) delta692 delta693 (c692 h0 h1) (c694 h0 h1) (by decide) (by decide)
theorem c695 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275184640=1145190185 :=
  positive_midpoint (a:=26275061760) (b:=26275184640) (c:=26275307520) (lo:=1145185081) (mid:=1145190185) (hi:=1145195289) (u:=5104) (v:=5104) delta694 delta695 (c694 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c700 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275799040=1145215794 :=
  positive_midpoint (a:=26275307520) (b:=26275799040) (c:=26276290560) (lo:=1145195289) (mid:=1145215794) (hi:=1145236144) (u:=20505) (v:=20350) b696_700 b700_704 (c696 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c698 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275553280=1145205446 :=
  positive_midpoint (a:=26275307520) (b:=26275553280) (c:=26275799040) (lo:=1145195289) (mid:=1145205446) (hi:=1145215794) (u:=10157) (v:=10348) b696_698 b698_700 (c696 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c697 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275430400=1145200424 :=
  positive_midpoint (a:=26275307520) (b:=26275430400) (c:=26275553280) (lo:=1145195289) (mid:=1145200424) (hi:=1145205446) (u:=5135) (v:=5022) delta696 delta697 (c696 h0 h1) (c698 h0 h1) (by decide) (by decide)
theorem c699 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275676160=1145210592 :=
  positive_midpoint (a:=26275553280) (b:=26275676160) (c:=26275799040) (lo:=1145205446) (mid:=1145210592) (hi:=1145215794) (u:=5146) (v:=5202) delta698 delta699 (c698 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c702 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26276044800=1145226035 :=
  positive_midpoint (a:=26275799040) (b:=26276044800) (c:=26276290560) (lo:=1145215794) (mid:=1145226035) (hi:=1145236144) (u:=10241) (v:=10109) b700_702 b702_704 (c700 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c701 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26275921920=1145220993 :=
  positive_midpoint (a:=26275799040) (b:=26275921920) (c:=26276044800) (lo:=1145215794) (mid:=1145220993) (hi:=1145226035) (u:=5199) (v:=5042) delta700 delta701 (c700 h0 h1) (c702 h0 h1) (by decide) (by decide)
theorem c703 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26276167680=1145231101 :=
  positive_midpoint (a:=26276044800) (b:=26276167680) (c:=26276290560) (lo:=1145226035) (mid:=1145231101) (hi:=1145236144) (u:=5066) (v:=5043) delta702 delta703 (c702 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem rank380657FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26270369387:ℕ).primeCounting=1144989784 := c649 h0 h1
theorem rank380651FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26270783473:ℕ).primeCounting=1145006904 := c654 h0 h1
theorem rank380641FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26271473645:ℕ).primeCounting=1145035655 := c660 h0 h1
theorem rank380629FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26272301900:ℕ).primeCounting=1145070363 := c668 h0 h1
theorem rank380623FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26272716047:ℕ).primeCounting=1145087591 := c672 h0 h1
theorem rank380621FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26272854098:ℕ).primeCounting=1145093283 := c675 h0 h1
theorem rank380591FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26274925050:ℕ).primeCounting=1145179366 := c692 h0 h1
end ConfirmedCensus26200104960To26703421440
