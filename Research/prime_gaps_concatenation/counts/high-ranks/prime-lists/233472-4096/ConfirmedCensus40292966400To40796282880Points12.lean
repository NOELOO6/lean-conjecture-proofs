module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c800 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385126400=1727727102 :=
  positive_midpoint (a:=40381317120) (b:=40385126400) (c:=40388444160) (lo:=1727570886) (mid:=1727727102) (hi:=1727863070) (u:=156216) (v:=135968) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383160320=1727646460 :=
  positive_midpoint (a:=40381317120) (b:=40383160320) (c:=40385126400) (lo:=1727570886) (mid:=1727646460) (hi:=1727727102) (u:=75574) (v:=80642) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382300160=1727610982 :=
  positive_midpoint (a:=40381317120) (b:=40382300160) (c:=40383160320) (lo:=1727570886) (mid:=1727610982) (hi:=1727646460) (u:=40096) (v:=35478) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381808640=1727590943 :=
  positive_midpoint (a:=40381317120) (b:=40381808640) (c:=40382300160) (lo:=1727570886) (mid:=1727590943) (hi:=1727610982) (u:=20057) (v:=20039) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381562880=1727580911 :=
  positive_midpoint (a:=40381317120) (b:=40381562880) (c:=40381808640) (lo:=1727570886) (mid:=1727580911) (hi:=1727590943) (u:=10025) (v:=10032) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381440000=1727575881 :=
  positive_midpoint (a:=40381317120) (b:=40381440000) (c:=40381562880) (lo:=1727570886) (mid:=1727575881) (hi:=1727580911) (u:=4995) (v:=5030) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381685760=1727585872 :=
  positive_midpoint (a:=40381562880) (b:=40381685760) (c:=40381808640) (lo:=1727580911) (mid:=1727585872) (hi:=1727590943) (u:=4961) (v:=5071) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382054400=1727600983 :=
  positive_midpoint (a:=40381808640) (b:=40382054400) (c:=40382300160) (lo:=1727590943) (mid:=1727600983) (hi:=1727610982) (u:=10040) (v:=9999) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381931520=1727595985 :=
  positive_midpoint (a:=40381808640) (b:=40381931520) (c:=40382054400) (lo:=1727590943) (mid:=1727595985) (hi:=1727600983) (u:=5042) (v:=4998) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382177280=1727605978 :=
  positive_midpoint (a:=40382054400) (b:=40382177280) (c:=40382300160) (lo:=1727600983) (mid:=1727605978) (hi:=1727610982) (u:=4995) (v:=5004) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382668800=1727626165 :=
  positive_midpoint (a:=40382300160) (b:=40382668800) (c:=40383160320) (lo:=1727610982) (mid:=1727626165) (hi:=1727646460) (u:=15183) (v:=20295) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382423040=1727616081 :=
  positive_midpoint (a:=40382300160) (b:=40382423040) (c:=40382668800) (lo:=1727610982) (mid:=1727616081) (hi:=1727626165) (u:=5099) (v:=10084) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382339996=1727612612 :=
  positive_midpoint (a:=40382300160) (b:=40382339996) (c:=40382423040) (lo:=1727610982) (mid:=1727612612) (hi:=1727616081) (u:=1630) (v:=3469) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382545920=1727621134 :=
  positive_midpoint (a:=40382423040) (b:=40382545920) (c:=40382668800) (lo:=1727616081) (mid:=1727621134) (hi:=1727626165) (u:=5053) (v:=5031) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382914560=1727636243 :=
  positive_midpoint (a:=40382668800) (b:=40382914560) (c:=40383160320) (lo:=1727626165) (mid:=1727636243) (hi:=1727646460) (u:=10078) (v:=10217) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40382791680=1727631219 :=
  positive_midpoint (a:=40382668800) (b:=40382791680) (c:=40382914560) (lo:=1727626165) (mid:=1727631219) (hi:=1727636243) (u:=5054) (v:=5024) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383037440=1727641340 :=
  positive_midpoint (a:=40382914560) (b:=40383037440) (c:=40383160320) (lo:=1727636243) (mid:=1727641340) (hi:=1727646460) (u:=5097) (v:=5120) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384143360=1727686868 :=
  positive_midpoint (a:=40383160320) (b:=40384143360) (c:=40385126400) (lo:=1727646460) (mid:=1727686868) (hi:=1727727102) (u:=40408) (v:=40234) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383651840=1727666643 :=
  positive_midpoint (a:=40383160320) (b:=40383651840) (c:=40384143360) (lo:=1727646460) (mid:=1727666643) (hi:=1727686868) (u:=20183) (v:=20225) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383406080=1727656570 :=
  positive_midpoint (a:=40383160320) (b:=40383406080) (c:=40383651840) (lo:=1727646460) (mid:=1727656570) (hi:=1727666643) (u:=10110) (v:=10073) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383283200=1727651463 :=
  positive_midpoint (a:=40383160320) (b:=40383283200) (c:=40383406080) (lo:=1727646460) (mid:=1727651463) (hi:=1727656570) (u:=5003) (v:=5107) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383528960=1727661673 :=
  positive_midpoint (a:=40383406080) (b:=40383528960) (c:=40383651840) (lo:=1727656570) (mid:=1727661673) (hi:=1727666643) (u:=5103) (v:=4970) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383897600=1727676794 :=
  positive_midpoint (a:=40383651840) (b:=40383897600) (c:=40384143360) (lo:=1727666643) (mid:=1727676794) (hi:=1727686868) (u:=10151) (v:=10074) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40383774720=1727671714 :=
  positive_midpoint (a:=40383651840) (b:=40383774720) (c:=40383897600) (lo:=1727666643) (mid:=1727671714) (hi:=1727676794) (u:=5071) (v:=5080) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384020480=1727681754 :=
  positive_midpoint (a:=40383897600) (b:=40384020480) (c:=40384143360) (lo:=1727676794) (mid:=1727681754) (hi:=1727686868) (u:=4960) (v:=5114) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384634880=1727706921 :=
  positive_midpoint (a:=40384143360) (b:=40384634880) (c:=40385126400) (lo:=1727686868) (mid:=1727706921) (hi:=1727727102) (u:=20053) (v:=20181) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384389120=1727696835 :=
  positive_midpoint (a:=40384143360) (b:=40384389120) (c:=40384634880) (lo:=1727686868) (mid:=1727696835) (hi:=1727706921) (u:=9967) (v:=10086) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384266240=1727691883 :=
  positive_midpoint (a:=40384143360) (b:=40384266240) (c:=40384389120) (lo:=1727686868) (mid:=1727691883) (hi:=1727696835) (u:=5015) (v:=4952) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384512000=1727701907 :=
  positive_midpoint (a:=40384389120) (b:=40384512000) (c:=40384634880) (lo:=1727696835) (mid:=1727701907) (hi:=1727706921) (u:=5072) (v:=5014) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384880640=1727717003 :=
  positive_midpoint (a:=40384634880) (b:=40384880640) (c:=40385126400) (lo:=1727706921) (mid:=1727717003) (hi:=1727727102) (u:=10082) (v:=10099) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40384757760=1727712028 :=
  positive_midpoint (a:=40384634880) (b:=40384757760) (c:=40384880640) (lo:=1727706921) (mid:=1727712028) (hi:=1727717003) (u:=5107) (v:=4975) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385003520=1727722020 :=
  positive_midpoint (a:=40384880640) (b:=40385003520) (c:=40385126400) (lo:=1727717003) (mid:=1727722020) (hi:=1727727102) (u:=5017) (v:=5082) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386723840=1727792435 :=
  positive_midpoint (a:=40385126400) (b:=40386723840) (c:=40388444160) (lo:=1727727102) (mid:=1727792435) (hi:=1727863070) (u:=65333) (v:=70635) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385986560=1727762112 :=
  positive_midpoint (a:=40385126400) (b:=40385986560) (c:=40386723840) (lo:=1727727102) (mid:=1727762112) (hi:=1727792435) (u:=35010) (v:=30323) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385601726=1727746493 :=
  positive_midpoint (a:=40385126400) (b:=40385601726) (c:=40385986560) (lo:=1727727102) (mid:=1727746493) (hi:=1727762112) (u:=19391) (v:=15619) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385372160=1727737084 :=
  positive_midpoint (a:=40385126400) (b:=40385372160) (c:=40385601726) (lo:=1727727102) (mid:=1727737084) (hi:=1727746493) (u:=9982) (v:=9409) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385249280=1727732089 :=
  positive_midpoint (a:=40385126400) (b:=40385249280) (c:=40385372160) (lo:=1727727102) (mid:=1727732089) (hi:=1727737084) (u:=4987) (v:=4995) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385495040=1727742056 :=
  positive_midpoint (a:=40385372160) (b:=40385495040) (c:=40385601726) (lo:=1727737084) (mid:=1727742056) (hi:=1727746493) (u:=4972) (v:=4437) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385740800=1727752039 :=
  positive_midpoint (a:=40385601726) (b:=40385740800) (c:=40385986560) (lo:=1727746493) (mid:=1727752039) (hi:=1727762112) (u:=5546) (v:=10073) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385617920=1727747114 :=
  positive_midpoint (a:=40385601726) (b:=40385617920) (c:=40385740800) (lo:=1727746493) (mid:=1727747114) (hi:=1727752039) (u:=621) (v:=4925) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40385863680=1727757095 :=
  positive_midpoint (a:=40385740800) (b:=40385863680) (c:=40385986560) (lo:=1727752039) (mid:=1727757095) (hi:=1727762112) (u:=5056) (v:=5017) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386355200=1727777187 :=
  positive_midpoint (a:=40385986560) (b:=40386355200) (c:=40386723840) (lo:=1727762112) (mid:=1727777187) (hi:=1727792435) (u:=15075) (v:=15248) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386232320=1727772167 :=
  positive_midpoint (a:=40385986560) (b:=40386232320) (c:=40386355200) (lo:=1727762112) (mid:=1727772167) (hi:=1727777187) (u:=10055) (v:=5020) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386109440=1727767158 :=
  positive_midpoint (a:=40385986560) (b:=40386109440) (c:=40386232320) (lo:=1727762112) (mid:=1727767158) (hi:=1727772167) (u:=5046) (v:=5009) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386254135=1727773015 :=
  positive_midpoint (a:=40386232320) (b:=40386254135) (c:=40386355200) (lo:=1727772167) (mid:=1727773015) (hi:=1727777187) (u:=848) (v:=4172) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386580348=1727786562 :=
  positive_midpoint (a:=40386355200) (b:=40386580348) (c:=40386723840) (lo:=1727777187) (mid:=1727786562) (hi:=1727792435) (u:=9375) (v:=5873) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386478080=1727782333 :=
  positive_midpoint (a:=40386355200) (b:=40386478080) (c:=40386580348) (lo:=1727777187) (mid:=1727782333) (hi:=1727786562) (u:=5146) (v:=4229) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386600960=1727787382 :=
  positive_midpoint (a:=40386580348) (b:=40386600960) (c:=40386723840) (lo:=1727786562) (mid:=1727787382) (hi:=1727792435) (u:=820) (v:=5053) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387559017=1727826646 :=
  positive_midpoint (a:=40386723840) (b:=40387559017) (c:=40388444160) (lo:=1727792435) (mid:=1727826646) (hi:=1727863070) (u:=34211) (v:=36424) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387215360=1727812479 :=
  positive_midpoint (a:=40386723840) (b:=40387215360) (c:=40387559017) (lo:=1727792435) (mid:=1727812479) (hi:=1727826646) (u:=20044) (v:=14167) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386969600=1727802424 :=
  positive_midpoint (a:=40386723840) (b:=40386969600) (c:=40387215360) (lo:=1727792435) (mid:=1727802424) (hi:=1727812479) (u:=9989) (v:=10055) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40386846720=1727797443 :=
  positive_midpoint (a:=40386723840) (b:=40386846720) (c:=40386969600) (lo:=1727792435) (mid:=1727797443) (hi:=1727802424) (u:=5008) (v:=4981) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387092480=1727807462 :=
  positive_midpoint (a:=40386969600) (b:=40387092480) (c:=40387215360) (lo:=1727802424) (mid:=1727807462) (hi:=1727812479) (u:=5038) (v:=5017) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387338240=1727817466 :=
  positive_midpoint (a:=40387215360) (b:=40387338240) (c:=40387559017) (lo:=1727812479) (mid:=1727817466) (hi:=1727826646) (u:=4987) (v:=9180) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387232788=1727813181 :=
  positive_midpoint (a:=40387215360) (b:=40387232788) (c:=40387338240) (lo:=1727812479) (mid:=1727813181) (hi:=1727817466) (u:=702) (v:=4285) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387461120=1727822584 :=
  positive_midpoint (a:=40387338240) (b:=40387461120) (c:=40387559017) (lo:=1727817466) (mid:=1727822584) (hi:=1727826646) (u:=5118) (v:=4062) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387952640=1727842823 :=
  positive_midpoint (a:=40387559017) (b:=40387952640) (c:=40388444160) (lo:=1727826646) (mid:=1727842823) (hi:=1727863070) (u:=16177) (v:=20247) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387706880=1727832726 :=
  positive_midpoint (a:=40387559017) (b:=40387706880) (c:=40387952640) (lo:=1727826646) (mid:=1727832726) (hi:=1727842823) (u:=6080) (v:=10097) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387584000=1727827655 :=
  positive_midpoint (a:=40387559017) (b:=40387584000) (c:=40387706880) (lo:=1727826646) (mid:=1727827655) (hi:=1727832726) (u:=1009) (v:=5071) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40387829760=1727837709 :=
  positive_midpoint (a:=40387706880) (b:=40387829760) (c:=40387952640) (lo:=1727832726) (mid:=1727837709) (hi:=1727842823) (u:=4983) (v:=5114) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40388198400=1727852982 :=
  positive_midpoint (a:=40387952640) (b:=40388198400) (c:=40388444160) (lo:=1727842823) (mid:=1727852982) (hi:=1727863070) (u:=10159) (v:=10088) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40388075520=1727847905 :=
  positive_midpoint (a:=40387952640) (b:=40388075520) (c:=40388198400) (lo:=1727842823) (mid:=1727847905) (hi:=1727852982) (u:=5082) (v:=5077) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40388321280=1727858001 :=
  positive_midpoint (a:=40388198400) (b:=40388321280) (c:=40388444160) (lo:=1727852982) (mid:=1727858001) (hi:=1727863070) (u:=5019) (v:=5069) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank247633FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40382339995:ℕ).primeCounting=1727612612 := c777 h0 h1
theorem rank247613FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40385601725:ℕ).primeCounting=1727746493 := c804 h0 h1
theorem rank247609FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40386254134:ℕ).primeCounting=1727773015 := c811 h0 h1
theorem rank247607FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40386580347:ℕ).primeCounting=1727786562 := c814 h0 h1
theorem rank247603FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40387232787:ℕ).primeCounting=1727813181 := c821 h0 h1
theorem rank247601FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40387559016:ℕ).primeCounting=1727826646 := c824 h0 h1
end ConfirmedCensus40292966400To40796282880
