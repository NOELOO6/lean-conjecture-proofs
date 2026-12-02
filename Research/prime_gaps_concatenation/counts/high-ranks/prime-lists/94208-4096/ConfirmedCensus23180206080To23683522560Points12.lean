module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c800 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263150080=1019335388 :=
  positive_midpoint (a:=23260200960) (b:=23263150080) (c:=23266467840) (lo:=1019211892) (mid:=1019335388) (hi:=1019474028) (u:=123496) (v:=138640) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261552640=1019268517 :=
  positive_midpoint (a:=23260200960) (b:=23261552640) (c:=23263150080) (lo:=1019211892) (mid:=1019268517) (hi:=1019335388) (u:=56625) (v:=66871) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260844788=1019238748 :=
  positive_midpoint (a:=23260200960) (b:=23260844788) (c:=23261552640) (lo:=1019211892) (mid:=1019238748) (hi:=1019268517) (u:=26856) (v:=29769) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260569600=1019227347 :=
  positive_midpoint (a:=23260200960) (b:=23260569600) (c:=23260844788) (lo:=1019211892) (mid:=1019227347) (hi:=1019238748) (u:=15455) (v:=11401) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260323840=1019217055 :=
  positive_midpoint (a:=23260200960) (b:=23260323840) (c:=23260569600) (lo:=1019211892) (mid:=1019217055) (hi:=1019227347) (u:=5163) (v:=10292) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260303734=1019216220 :=
  positive_midpoint (a:=23260200960) (b:=23260303734) (c:=23260323840) (lo:=1019211892) (mid:=1019216220) (hi:=1019217055) (u:=4328) (v:=835) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260446720=1019222254 :=
  positive_midpoint (a:=23260323840) (b:=23260446720) (c:=23260569600) (lo:=1019217055) (mid:=1019222254) (hi:=1019227347) (u:=5199) (v:=5093) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260692480=1019232413 :=
  positive_midpoint (a:=23260569600) (b:=23260692480) (c:=23260844788) (lo:=1019227347) (mid:=1019232413) (hi:=1019238748) (u:=5066) (v:=6335) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260628363=1019229756 :=
  positive_midpoint (a:=23260569600) (b:=23260628363) (c:=23260692480) (lo:=1019227347) (mid:=1019229756) (hi:=1019232413) (u:=2409) (v:=2657) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260815360=1019237546 :=
  positive_midpoint (a:=23260692480) (b:=23260815360) (c:=23260844788) (lo:=1019232413) (mid:=1019237546) (hi:=1019238748) (u:=5133) (v:=1202) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261184000=1019253080 :=
  positive_midpoint (a:=23260844788) (b:=23261184000) (c:=23261552640) (lo:=1019238748) (mid:=1019253080) (hi:=1019268517) (u:=14332) (v:=15437) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261061120=1019247871 :=
  positive_midpoint (a:=23260844788) (b:=23261061120) (c:=23261184000) (lo:=1019238748) (mid:=1019247871) (hi:=1019253080) (u:=9123) (v:=5209) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260938240=1019242700 :=
  positive_midpoint (a:=23260844788) (b:=23260938240) (c:=23261061120) (lo:=1019238748) (mid:=1019242700) (hi:=1019247871) (u:=3952) (v:=5171) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261169433=1019252452 :=
  positive_midpoint (a:=23261061120) (b:=23261169433) (c:=23261184000) (lo:=1019247871) (mid:=1019252452) (hi:=1019253080) (u:=4581) (v:=628) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261306880=1019258267 :=
  positive_midpoint (a:=23261184000) (b:=23261306880) (c:=23261552640) (lo:=1019253080) (mid:=1019258267) (hi:=1019268517) (u:=5187) (v:=10250) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261277649=1019257043 :=
  positive_midpoint (a:=23261184000) (b:=23261277649) (c:=23261306880) (lo:=1019253080) (mid:=1019257043) (hi:=1019258267) (u:=3963) (v:=1224) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261429760=1019263367 :=
  positive_midpoint (a:=23261306880) (b:=23261429760) (c:=23261552640) (lo:=1019258267) (mid:=1019263367) (hi:=1019268517) (u:=5100) (v:=5150) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262251647=1019297770 :=
  positive_midpoint (a:=23261552640) (b:=23262251647) (c:=23263150080) (lo:=1019268517) (mid:=1019297770) (hi:=1019335388) (u:=29253) (v:=37618) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261921280=1019283954 :=
  positive_midpoint (a:=23261552640) (b:=23261921280) (c:=23262251647) (lo:=1019268517) (mid:=1019283954) (hi:=1019297770) (u:=15437) (v:=13816) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261798400=1019278806 :=
  positive_midpoint (a:=23261552640) (b:=23261798400) (c:=23261921280) (lo:=1019268517) (mid:=1019278806) (hi:=1019283954) (u:=10289) (v:=5148) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261675520=1019273715 :=
  positive_midpoint (a:=23261552640) (b:=23261675520) (c:=23261798400) (lo:=1019268517) (mid:=1019273715) (hi:=1019278806) (u:=5198) (v:=5091) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261818749=1019279660 :=
  positive_midpoint (a:=23261798400) (b:=23261818749) (c:=23261921280) (lo:=1019278806) (mid:=1019279660) (hi:=1019283954) (u:=854) (v:=4294) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262044160=1019289115 :=
  positive_midpoint (a:=23261921280) (b:=23262044160) (c:=23262251647) (lo:=1019283954) (mid:=1019289115) (hi:=1019297770) (u:=5161) (v:=8655) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23261926972=1019284198 :=
  positive_midpoint (a:=23261921280) (b:=23261926972) (c:=23262044160) (lo:=1019283954) (mid:=1019284198) (hi:=1019289115) (u:=244) (v:=4917) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262167040=1019294244 :=
  positive_midpoint (a:=23262044160) (b:=23262167040) (c:=23262251647) (lo:=1019289115) (mid:=1019294244) (hi:=1019297770) (u:=5129) (v:=3526) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262658560=1019314638 :=
  positive_midpoint (a:=23262251647) (b:=23262658560) (c:=23263150080) (lo:=1019297770) (mid:=1019314638) (hi:=1019335388) (u:=16868) (v:=20750) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262412800=1019304430 :=
  positive_midpoint (a:=23262251647) (b:=23262412800) (c:=23262658560) (lo:=1019297770) (mid:=1019304430) (hi:=1019314638) (u:=6660) (v:=10208) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262289920=1019299305 :=
  positive_midpoint (a:=23262251647) (b:=23262289920) (c:=23262412800) (lo:=1019297770) (mid:=1019299305) (hi:=1019304430) (u:=1535) (v:=5125) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262535680=1019309513 :=
  positive_midpoint (a:=23262412800) (b:=23262535680) (c:=23262658560) (lo:=1019304430) (mid:=1019309513) (hi:=1019314638) (u:=5083) (v:=5125) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262904320=1019325031 :=
  positive_midpoint (a:=23262658560) (b:=23262904320) (c:=23263150080) (lo:=1019314638) (mid:=1019325031) (hi:=1019335388) (u:=10393) (v:=10357) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23262781440=1019319809 :=
  positive_midpoint (a:=23262658560) (b:=23262781440) (c:=23262904320) (lo:=1019314638) (mid:=1019319809) (hi:=1019325031) (u:=5171) (v:=5222) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263027200=1019330233 :=
  positive_midpoint (a:=23262904320) (b:=23263027200) (c:=23263150080) (lo:=1019325031) (mid:=1019330233) (hi:=1019335388) (u:=5202) (v:=5155) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264870400=1019407313 :=
  positive_midpoint (a:=23263150080) (b:=23264870400) (c:=23266467840) (lo:=1019335388) (mid:=1019407313) (hi:=1019474028) (u:=71925) (v:=66715) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263887360=1019366012 :=
  positive_midpoint (a:=23263150080) (b:=23263887360) (c:=23264870400) (lo:=1019335388) (mid:=1019366012) (hi:=1019407313) (u:=30624) (v:=41301) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263641600=1019355839 :=
  positive_midpoint (a:=23263150080) (b:=23263641600) (c:=23263887360) (lo:=1019335388) (mid:=1019355839) (hi:=1019366012) (u:=20451) (v:=10173) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263395840=1019345521 :=
  positive_midpoint (a:=23263150080) (b:=23263395840) (c:=23263641600) (lo:=1019335388) (mid:=1019345521) (hi:=1019355839) (u:=10133) (v:=10318) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263272960=1019340405 :=
  positive_midpoint (a:=23263150080) (b:=23263272960) (c:=23263395840) (lo:=1019335388) (mid:=1019340405) (hi:=1019345521) (u:=5017) (v:=5116) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263518720=1019350777 :=
  positive_midpoint (a:=23263395840) (b:=23263518720) (c:=23263641600) (lo:=1019345521) (mid:=1019350777) (hi:=1019355839) (u:=5256) (v:=5062) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263766916=1019361090 :=
  positive_midpoint (a:=23263641600) (b:=23263766916) (c:=23263887360) (lo:=1019355839) (mid:=1019361090) (hi:=1019366012) (u:=5251) (v:=4922) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263764480=1019360984 :=
  positive_midpoint (a:=23263641600) (b:=23263764480) (c:=23263766916) (lo:=1019355839) (mid:=1019360984) (hi:=1019361090) (u:=5145) (v:=106) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23263875157=1019365529 :=
  positive_midpoint (a:=23263766916) (b:=23263875157) (c:=23263887360) (lo:=1019361090) (mid:=1019365529) (hi:=1019366012) (u:=4439) (v:=483) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264378880=1019386658 :=
  positive_midpoint (a:=23263887360) (b:=23264378880) (c:=23264870400) (lo:=1019366012) (mid:=1019386658) (hi:=1019407313) (u:=20646) (v:=20655) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264133120=1019376308 :=
  positive_midpoint (a:=23263887360) (b:=23264133120) (c:=23264378880) (lo:=1019366012) (mid:=1019376308) (hi:=1019386658) (u:=10296) (v:=10350) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264010240=1019371090 :=
  positive_midpoint (a:=23263887360) (b:=23264010240) (c:=23264133120) (lo:=1019366012) (mid:=1019371090) (hi:=1019376308) (u:=5078) (v:=5218) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264256000=1019381504 :=
  positive_midpoint (a:=23264133120) (b:=23264256000) (c:=23264378880) (lo:=1019376308) (mid:=1019381504) (hi:=1019386658) (u:=5196) (v:=5154) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264624640=1019396969 :=
  positive_midpoint (a:=23264378880) (b:=23264624640) (c:=23264870400) (lo:=1019386658) (mid:=1019396969) (hi:=1019407313) (u:=10311) (v:=10344) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264501760=1019391817 :=
  positive_midpoint (a:=23264378880) (b:=23264501760) (c:=23264624640) (lo:=1019386658) (mid:=1019391817) (hi:=1019396969) (u:=5159) (v:=5152) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264747520=1019402057 :=
  positive_midpoint (a:=23264624640) (b:=23264747520) (c:=23264870400) (lo:=1019396969) (mid:=1019402057) (hi:=1019407313) (u:=5088) (v:=5256) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265607680=1019438184 :=
  positive_midpoint (a:=23264870400) (b:=23265607680) (c:=23266467840) (lo:=1019407313) (mid:=1019438184) (hi:=1019474028) (u:=30871) (v:=35844) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265239040=1019422747 :=
  positive_midpoint (a:=23264870400) (b:=23265239040) (c:=23265607680) (lo:=1019407313) (mid:=1019422747) (hi:=1019438184) (u:=15434) (v:=15437) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265116160=1019417548 :=
  positive_midpoint (a:=23264870400) (b:=23265116160) (c:=23265239040) (lo:=1019407313) (mid:=1019417548) (hi:=1019422747) (u:=10235) (v:=5199) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23264993280=1019412478 :=
  positive_midpoint (a:=23264870400) (b:=23264993280) (c:=23265116160) (lo:=1019407313) (mid:=1019412478) (hi:=1019417548) (u:=5165) (v:=5070) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265174129=1019420034 :=
  positive_midpoint (a:=23265116160) (b:=23265174129) (c:=23265239040) (lo:=1019417548) (mid:=1019420034) (hi:=1019422747) (u:=2486) (v:=2713) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265390638=1019429053 :=
  positive_midpoint (a:=23265239040) (b:=23265390638) (c:=23265607680) (lo:=1019422747) (mid:=1019429053) (hi:=1019438184) (u:=6306) (v:=9131) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265361920=1019427824 :=
  positive_midpoint (a:=23265239040) (b:=23265361920) (c:=23265390638) (lo:=1019422747) (mid:=1019427824) (hi:=1019429053) (u:=5077) (v:=1229) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265484800=1019433042 :=
  positive_midpoint (a:=23265390638) (b:=23265484800) (c:=23265607680) (lo:=1019429053) (mid:=1019433042) (hi:=1019438184) (u:=3989) (v:=5142) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265976320=1019453466 :=
  positive_midpoint (a:=23265607680) (b:=23265976320) (c:=23266467840) (lo:=1019438184) (mid:=1019453466) (hi:=1019474028) (u:=15282) (v:=20562) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265730560=1019443275 :=
  positive_midpoint (a:=23265607680) (b:=23265730560) (c:=23265976320) (lo:=1019438184) (mid:=1019443275) (hi:=1019453466) (u:=5091) (v:=10191) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265715410=1019442620 :=
  positive_midpoint (a:=23265607680) (b:=23265715410) (c:=23265730560) (lo:=1019438184) (mid:=1019442620) (hi:=1019443275) (u:=4436) (v:=655) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23265853440=1019448356 :=
  positive_midpoint (a:=23265730560) (b:=23265853440) (c:=23265976320) (lo:=1019443275) (mid:=1019448356) (hi:=1019453466) (u:=5081) (v:=5110) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23266222080=1019463762 :=
  positive_midpoint (a:=23265976320) (b:=23266222080) (c:=23266467840) (lo:=1019453466) (mid:=1019463762) (hi:=1019474028) (u:=10296) (v:=10266) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23266099200=1019458578 :=
  positive_midpoint (a:=23265976320) (b:=23266099200) (c:=23266222080) (lo:=1019453466) (mid:=1019458578) (hi:=1019463762) (u:=5112) (v:=5184) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23266344960=1019468906 :=
  positive_midpoint (a:=23266222080) (b:=23266344960) (c:=23266467840) (lo:=1019463762) (mid:=1019468906) (hi:=1019474028) (u:=5144) (v:=5122) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank429917FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23260303733:ℕ).primeCounting=1019216220 := c769 h0 h1
theorem rank429911FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23260628362:ℕ).primeCounting=1019229756 := c773 h0 h1
theorem rank429907FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23260844787:ℕ).primeCounting=1019238748 := c776 h0 h1
theorem rank429901FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23261169432:ℕ).primeCounting=1019252452 := c779 h0 h1
theorem rank429899FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23261277648:ℕ).primeCounting=1019257043 := c781 h0 h1
theorem rank429889FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23261818748:ℕ).primeCounting=1019279660 := c787 h0 h1
theorem rank429887FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23261926971:ℕ).primeCounting=1019284198 := c789 h0 h1
theorem rank429881FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23262251646:ℕ).primeCounting=1019297770 := c792 h0 h1
theorem rank429853FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23263766915:ℕ).primeCounting=1019361090 := c806 h0 h1
theorem rank429851FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23263875156:ℕ).primeCounting=1019365529 := c807 h0 h1
theorem rank429827FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23265174128:ℕ).primeCounting=1019420034 := c819 h0 h1
theorem rank429823FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23265390637:ℕ).primeCounting=1019429053 := c822 h0 h1
theorem rank429817FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23265715409:ℕ).primeCounting=1019442620 := c825 h0 h1
end ConfirmedCensus23180206080To23683522560
