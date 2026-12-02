module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c672 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226170880=891740427 :=
  positive_midpoint (a:=20222730240) (b:=20226170880) (c:=20229120000) (lo:=891595018) (mid:=891740427) (hi:=891864816) (u:=145409) (v:=124389) b640_672 b672_704 (c640 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c656 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224573440=891673039 :=
  positive_midpoint (a:=20222730240) (b:=20224573440) (c:=20226170880) (lo:=891595018) (mid:=891673039) (hi:=891740427) (u:=78021) (v:=67388) b640_656 b656_672 (c640 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c648 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223632933=891633194 :=
  positive_midpoint (a:=20222730240) (b:=20223632933) (c:=20224573440) (lo:=891595018) (mid:=891633194) (hi:=891673039) (u:=38176) (v:=39845) b640_648 b648_656 (c640 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c644 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223221760=891615779 :=
  positive_midpoint (a:=20222730240) (b:=20223221760) (c:=20223632933) (lo:=891595018) (mid:=891615779) (hi:=891633194) (u:=20761) (v:=17415) b640_644 b644_648 (c640 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c642 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20222976000=891605382 :=
  positive_midpoint (a:=20222730240) (b:=20222976000) (c:=20223221760) (lo:=891595018) (mid:=891605382) (hi:=891615779) (u:=10364) (v:=10397) b640_642 b642_644 (c640 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c641 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20222853120=891600212 :=
  positive_midpoint (a:=20222730240) (b:=20222853120) (c:=20222976000) (lo:=891595018) (mid:=891600212) (hi:=891605382) (u:=5194) (v:=5170) delta640 delta641 (c640 h0 h1) (c642 h0 h1) (by decide) (by decide)
theorem c643 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223098880=891610578 :=
  positive_midpoint (a:=20222976000) (b:=20223098880) (c:=20223221760) (lo:=891605382) (mid:=891610578) (hi:=891615779) (u:=5196) (v:=5201) delta642 delta643 (c642 h0 h1) (c644 h0 h1) (by decide) (by decide)
theorem c646 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223467520=891626224 :=
  positive_midpoint (a:=20223221760) (b:=20223467520) (c:=20223632933) (lo:=891615779) (mid:=891626224) (hi:=891633194) (u:=10445) (v:=6970) b644_646 b646_648 (c644 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c645 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223344640=891620985 :=
  positive_midpoint (a:=20223221760) (b:=20223344640) (c:=20223467520) (lo:=891615779) (mid:=891620985) (hi:=891626224) (u:=5206) (v:=5239) delta644 delta645 (c644 h0 h1) (c646 h0 h1) (by decide) (by decide)
theorem c647 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223590400=891631410 :=
  positive_midpoint (a:=20223467520) (b:=20223590400) (c:=20223632933) (lo:=891626224) (mid:=891631410) (hi:=891633194) (u:=5186) (v:=1784) delta646 delta647 (c646 h0 h1) (c648 h0 h1) (by decide) (by decide)
theorem c652 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224081920=891652174 :=
  positive_midpoint (a:=20223632933) (b:=20224081920) (c:=20224573440) (lo:=891633194) (mid:=891652174) (hi:=891673039) (u:=18980) (v:=20865) b648_652 b652_656 (c648 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c650 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223836160=891641783 :=
  positive_midpoint (a:=20223632933) (b:=20223836160) (c:=20224081920) (lo:=891633194) (mid:=891641783) (hi:=891652174) (u:=8589) (v:=10391) b648_650 b650_652 (c648 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c649 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223713280=891636612 :=
  positive_midpoint (a:=20223632933) (b:=20223713280) (c:=20223836160) (lo:=891633194) (mid:=891636612) (hi:=891641783) (u:=3418) (v:=5171) delta648 delta649 (c648 h0 h1) (c650 h0 h1) (by decide) (by decide)
theorem c651 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20223959040=891646948 :=
  positive_midpoint (a:=20223836160) (b:=20223959040) (c:=20224081920) (lo:=891641783) (mid:=891646948) (hi:=891652174) (u:=5165) (v:=5226) delta650 delta651 (c650 h0 h1) (c652 h0 h1) (by decide) (by decide)
theorem c654 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224327680=891662622 :=
  positive_midpoint (a:=20224081920) (b:=20224327680) (c:=20224573440) (lo:=891652174) (mid:=891662622) (hi:=891673039) (u:=10448) (v:=10417) b652_654 b654_656 (c652 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c653 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224204800=891657422 :=
  positive_midpoint (a:=20224081920) (b:=20224204800) (c:=20224327680) (lo:=891652174) (mid:=891657422) (hi:=891662622) (u:=5248) (v:=5200) delta652 delta653 (c652 h0 h1) (c654 h0 h1) (by decide) (by decide)
theorem c655 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224450560=891667817 :=
  positive_midpoint (a:=20224327680) (b:=20224450560) (c:=20224573440) (lo:=891662622) (mid:=891667817) (hi:=891673039) (u:=5195) (v:=5222) delta654 delta655 (c654 h0 h1) (c656 h0 h1) (by decide) (by decide)
theorem c664 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225310720=891704112 :=
  positive_midpoint (a:=20224573440) (b:=20225310720) (c:=20226170880) (lo:=891673039) (mid:=891704112) (hi:=891740427) (u:=31073) (v:=36315) b656_664 b664_672 (c656 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c660 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224859994=891684950 :=
  positive_midpoint (a:=20224573440) (b:=20224859994) (c:=20225310720) (lo:=891673039) (mid:=891684950) (hi:=891704112) (u:=11911) (v:=19162) b656_660 b660_664 (c656 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c658 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224778185=891681611 :=
  positive_midpoint (a:=20224573440) (b:=20224778185) (c:=20224859994) (lo:=891673039) (mid:=891681611) (hi:=891684950) (u:=8572) (v:=3339) b656_658 b658_660 (c656 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c657 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224696320=891678199 :=
  positive_midpoint (a:=20224573440) (b:=20224696320) (c:=20224778185) (lo:=891673039) (mid:=891678199) (hi:=891681611) (u:=5160) (v:=3412) delta656 delta657 (c656 h0 h1) (c658 h0 h1) (by decide) (by decide)
theorem c659 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224819200=891683304 :=
  positive_midpoint (a:=20224778185) (b:=20224819200) (c:=20224859994) (lo:=891681611) (mid:=891683304) (hi:=891684950) (u:=1693) (v:=1646) delta658 delta659 (c658 h0 h1) (c660 h0 h1) (by decide) (by decide)
theorem c662 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225064960=891693645 :=
  positive_midpoint (a:=20224859994) (b:=20225064960) (c:=20225310720) (lo:=891684950) (mid:=891693645) (hi:=891704112) (u:=8695) (v:=10467) b660_662 b662_664 (c660 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c661 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20224942080=891688395 :=
  positive_midpoint (a:=20224859994) (b:=20224942080) (c:=20225064960) (lo:=891684950) (mid:=891688395) (hi:=891693645) (u:=3445) (v:=5250) delta660 delta661 (c660 h0 h1) (c662 h0 h1) (by decide) (by decide)
theorem c663 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225187840=891698913 :=
  positive_midpoint (a:=20225064960) (b:=20225187840) (c:=20225310720) (lo:=891693645) (mid:=891698913) (hi:=891704112) (u:=5268) (v:=5199) delta662 delta663 (c662 h0 h1) (c664 h0 h1) (by decide) (by decide)
theorem c668 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225802240=891724842 :=
  positive_midpoint (a:=20225310720) (b:=20225802240) (c:=20226170880) (lo:=891704112) (mid:=891724842) (hi:=891740427) (u:=20730) (v:=15585) b664_668 b668_672 (c664 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c666 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225556480=891714558 :=
  positive_midpoint (a:=20225310720) (b:=20225556480) (c:=20225802240) (lo:=891704112) (mid:=891714558) (hi:=891724842) (u:=10446) (v:=10284) b664_666 b666_668 (c664 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c665 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225433600=891709360 :=
  positive_midpoint (a:=20225310720) (b:=20225433600) (c:=20225556480) (lo:=891704112) (mid:=891709360) (hi:=891714558) (u:=5248) (v:=5198) delta664 delta665 (c664 h0 h1) (c666 h0 h1) (by decide) (by decide)
theorem c667 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225679360=891719620 :=
  positive_midpoint (a:=20225556480) (b:=20225679360) (c:=20225802240) (lo:=891714558) (mid:=891719620) (hi:=891724842) (u:=5062) (v:=5222) delta666 delta667 (c666 h0 h1) (c668 h0 h1) (by decide) (by decide)
theorem c670 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226005385=891733464 :=
  positive_midpoint (a:=20225802240) (b:=20226005385) (c:=20226170880) (lo:=891724842) (mid:=891733464) (hi:=891740427) (u:=8622) (v:=6963) b668_670 b670_672 (c668 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c669 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20225925120=891730047 :=
  positive_midpoint (a:=20225802240) (b:=20225925120) (c:=20226005385) (lo:=891724842) (mid:=891730047) (hi:=891733464) (u:=5205) (v:=3417) delta668 delta669 (c668 h0 h1) (c670 h0 h1) (by decide) (by decide)
theorem c671 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226048000=891735271 :=
  positive_midpoint (a:=20226005385) (b:=20226048000) (c:=20226170880) (lo:=891733464) (mid:=891735271) (hi:=891740427) (u:=1807) (v:=5156) delta670 delta671 (c670 h0 h1) (c672 h0 h1) (by decide) (by decide)
theorem c688 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227645440=891802659 :=
  positive_midpoint (a:=20226170880) (b:=20227645440) (c:=20229120000) (lo:=891740427) (mid:=891802659) (hi:=891864816) (u:=62232) (v:=62157) b672_688 b688_704 (c672 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c680 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227031040=891776807 :=
  positive_midpoint (a:=20226170880) (b:=20227031040) (c:=20227645440) (lo:=891740427) (mid:=891776807) (hi:=891802659) (u:=36380) (v:=25852) b672_680 b680_688 (c672 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c676 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226539520=891755860 :=
  positive_midpoint (a:=20226170880) (b:=20226539520) (c:=20227031040) (lo:=891740427) (mid:=891755860) (hi:=891776807) (u:=15433) (v:=20947) b672_676 b676_680 (c672 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c674 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226293760=891745541 :=
  positive_midpoint (a:=20226170880) (b:=20226293760) (c:=20226539520) (lo:=891740427) (mid:=891745541) (hi:=891755860) (u:=5114) (v:=10319) b672_674 b674_676 (c672 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c673 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226250842=891743772 :=
  positive_midpoint (a:=20226170880) (b:=20226250842) (c:=20226293760) (lo:=891740427) (mid:=891743772) (hi:=891745541) (u:=3345) (v:=1769) delta672 delta673 (c672 h0 h1) (c674 h0 h1) (by decide) (by decide)
theorem c675 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226416640=891750726 :=
  positive_midpoint (a:=20226293760) (b:=20226416640) (c:=20226539520) (lo:=891745541) (mid:=891750726) (hi:=891755860) (u:=5185) (v:=5134) delta674 delta675 (c674 h0 h1) (c676 h0 h1) (by decide) (by decide)
theorem c678 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226785280=891766271 :=
  positive_midpoint (a:=20226539520) (b:=20226785280) (c:=20227031040) (lo:=891755860) (mid:=891766271) (hi:=891776807) (u:=10411) (v:=10536) b676_678 b678_680 (c676 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c677 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226662400=891761099 :=
  positive_midpoint (a:=20226539520) (b:=20226662400) (c:=20226785280) (lo:=891755860) (mid:=891761099) (hi:=891766271) (u:=5239) (v:=5172) delta676 delta677 (c676 h0 h1) (c678 h0 h1) (by decide) (by decide)
theorem c679 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20226908160=891771495 :=
  positive_midpoint (a:=20226785280) (b:=20226908160) (c:=20227031040) (lo:=891766271) (mid:=891771495) (hi:=891776807) (u:=5224) (v:=5312) delta678 delta679 (c678 h0 h1) (c680 h0 h1) (by decide) (by decide)
theorem c684 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227276800=891787130 :=
  positive_midpoint (a:=20227031040) (b:=20227276800) (c:=20227645440) (lo:=891776807) (mid:=891787130) (hi:=891802659) (u:=10323) (v:=15529) b680_684 b684_688 (c680 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c682 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227153920=891781978 :=
  positive_midpoint (a:=20227031040) (b:=20227153920) (c:=20227276800) (lo:=891776807) (mid:=891781978) (hi:=891787130) (u:=5171) (v:=5152) b680_682 b682_684 (c680 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c681 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227069078=891778416 :=
  positive_midpoint (a:=20227031040) (b:=20227069078) (c:=20227153920) (lo:=891776807) (mid:=891778416) (hi:=891781978) (u:=1609) (v:=3562) delta680 delta681 (c680 h0 h1) (c682 h0 h1) (by decide) (by decide)
theorem c683 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227232733=891785253 :=
  positive_midpoint (a:=20227153920) (b:=20227232733) (c:=20227276800) (lo:=891781978) (mid:=891785253) (hi:=891787130) (u:=3275) (v:=1877) delta682 delta683 (c682 h0 h1) (c684 h0 h1) (by decide) (by decide)
theorem c686 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227399680=891792302 :=
  positive_midpoint (a:=20227276800) (b:=20227399680) (c:=20227645440) (lo:=891787130) (mid:=891792302) (hi:=891802659) (u:=5172) (v:=10357) b684_686 b686_688 (c684 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c685 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227314562=891788691 :=
  positive_midpoint (a:=20227276800) (b:=20227314562) (c:=20227399680) (lo:=891787130) (mid:=891788691) (hi:=891792302) (u:=1561) (v:=3611) delta684 delta685 (c684 h0 h1) (c686 h0 h1) (by decide) (by decide)
theorem c687 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227522560=891797484 :=
  positive_midpoint (a:=20227399680) (b:=20227522560) (c:=20227645440) (lo:=891792302) (mid:=891797484) (hi:=891802659) (u:=5182) (v:=5175) delta686 delta687 (c686 h0 h1) (c688 h0 h1) (by decide) (by decide)
theorem c696 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228382720=891833678 :=
  positive_midpoint (a:=20227645440) (b:=20228382720) (c:=20229120000) (lo:=891802659) (mid:=891833678) (hi:=891864816) (u:=31019) (v:=31138) b688_696 b696_704 (c688 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c692 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228014080=891818225 :=
  positive_midpoint (a:=20227645440) (b:=20228014080) (c:=20228382720) (lo:=891802659) (mid:=891818225) (hi:=891833678) (u:=15566) (v:=15453) b688_692 b692_696 (c688 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c690 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227805547=891809454 :=
  positive_midpoint (a:=20227645440) (b:=20227805547) (c:=20228014080) (lo:=891802659) (mid:=891809454) (hi:=891818225) (u:=6795) (v:=8771) b688_690 b690_692 (c688 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c689 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227768320=891807830 :=
  positive_midpoint (a:=20227645440) (b:=20227768320) (c:=20227805547) (lo:=891802659) (mid:=891807830) (hi:=891809454) (u:=5171) (v:=1624) delta688 delta689 (c688 h0 h1) (c690 h0 h1) (by decide) (by decide)
theorem c691 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20227891200=891813062 :=
  positive_midpoint (a:=20227805547) (b:=20227891200) (c:=20228014080) (lo:=891809454) (mid:=891813062) (hi:=891818225) (u:=3608) (v:=5163) delta690 delta691 (c690 h0 h1) (c692 h0 h1) (by decide) (by decide)
theorem c694 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228214719=891826625 :=
  positive_midpoint (a:=20228014080) (b:=20228214719) (c:=20228382720) (lo:=891818225) (mid:=891826625) (hi:=891833678) (u:=8400) (v:=7053) b692_694 b694_696 (c692 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c693 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228136960=891823431 :=
  positive_midpoint (a:=20228014080) (b:=20228136960) (c:=20228214719) (lo:=891818225) (mid:=891823431) (hi:=891826625) (u:=5206) (v:=3194) delta692 delta693 (c692 h0 h1) (c694 h0 h1) (by decide) (by decide)
theorem c695 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228259840=891828563 :=
  positive_midpoint (a:=20228214719) (b:=20228259840) (c:=20228382720) (lo:=891826625) (mid:=891828563) (hi:=891833678) (u:=1938) (v:=5115) delta694 delta695 (c694 h0 h1) (c696 h0 h1) (by decide) (by decide)
theorem c700 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228751360=891849315 :=
  positive_midpoint (a:=20228382720) (b:=20228751360) (c:=20229120000) (lo:=891833678) (mid:=891849315) (hi:=891864816) (u:=15637) (v:=15501) b696_700 b700_704 (c696 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c698 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228505600=891838912 :=
  positive_midpoint (a:=20228382720) (b:=20228505600) (c:=20228751360) (lo:=891833678) (mid:=891838912) (hi:=891849315) (u:=5234) (v:=10403) b696_698 b698_700 (c696 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c697 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228460230=891836961 :=
  positive_midpoint (a:=20228382720) (b:=20228460230) (c:=20228505600) (lo:=891833678) (mid:=891836961) (hi:=891838912) (u:=3283) (v:=1951) delta696 delta697 (c696 h0 h1) (c698 h0 h1) (by decide) (by decide)
theorem c699 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228628480=891844164 :=
  positive_midpoint (a:=20228505600) (b:=20228628480) (c:=20228751360) (lo:=891838912) (mid:=891844164) (hi:=891849315) (u:=5252) (v:=5151) delta698 delta699 (c698 h0 h1) (c700 h0 h1) (by decide) (by decide)
theorem c702 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228951271=891857725 :=
  positive_midpoint (a:=20228751360) (b:=20228951271) (c:=20229120000) (lo:=891849315) (mid:=891857725) (hi:=891864816) (u:=8410) (v:=7091) b700_702 b702_704 (c700 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c701 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228874240=891854512 :=
  positive_midpoint (a:=20228751360) (b:=20228874240) (c:=20228951271) (lo:=891849315) (mid:=891854512) (hi:=891857725) (u:=5197) (v:=3213) delta700 delta701 (c700 h0 h1) (c702 h0 h1) (by decide) (by decide)
theorem c703 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20228997120=891859645 :=
  positive_midpoint (a:=20228951271) (b:=20228997120) (c:=20229120000) (lo:=891857725) (mid:=891859645) (hi:=891864816) (u:=1920) (v:=5171) delta702 delta703 (c702 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem rank494471FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20223632932:ℕ).primeCounting=891633194 := c648 h0 h1
theorem rank494443FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20224778184:ℕ).primeCounting=891681611 := c658 h0 h1
theorem rank494441FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20224859993:ℕ).primeCounting=891684950 := c660 h0 h1
theorem rank494413FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20226005384:ℕ).primeCounting=891733464 := c670 h0 h1
theorem rank494407FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20226250841:ℕ).primeCounting=891743772 := c673 h0 h1
theorem rank494387FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20227069077:ℕ).primeCounting=891778416 := c681 h0 h1
theorem rank494383FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20227232732:ℕ).primeCounting=891785253 := c683 h0 h1
theorem rank494381FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20227314561:ℕ).primeCounting=891788691 := c685 h0 h1
theorem rank494369FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20227805546:ℕ).primeCounting=891809454 := c690 h0 h1
theorem rank494359FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20228214718:ℕ).primeCounting=891826625 := c694 h0 h1
theorem rank494353FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20228460229:ℕ).primeCounting=891836961 := c697 h0 h1
theorem rank494341FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20228951270:ℕ).primeCounting=891857725 := c702 h0 h1
end ConfirmedCensus20160307200To20663623680
