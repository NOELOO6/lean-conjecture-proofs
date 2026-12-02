module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c800 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315233280=1313071976 :=
  positive_midpoint (a:=30311669760) (b:=30315233280) (c:=30318919680) (lo:=1312924366) (mid:=1313071976) (hi:=1313224586) (u:=147610) (v:=152610) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313390080=1312995590 :=
  positive_midpoint (a:=30311669760) (b:=30313390080) (c:=30315233280) (lo:=1312924366) (mid:=1312995590) (hi:=1313071976) (u:=71224) (v:=76386) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312529920=1312959916 :=
  positive_midpoint (a:=30311669760) (b:=30312529920) (c:=30313390080) (lo:=1312924366) (mid:=1312959916) (hi:=1312995590) (u:=35550) (v:=35674) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312161280=1312944595 :=
  positive_midpoint (a:=30311669760) (b:=30312161280) (c:=30312529920) (lo:=1312924366) (mid:=1312944595) (hi:=1312959916) (u:=20229) (v:=15321) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30311915520=1312934410 :=
  positive_midpoint (a:=30311669760) (b:=30311915520) (c:=30312161280) (lo:=1312924366) (mid:=1312934410) (hi:=1312944595) (u:=10044) (v:=10185) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30311792640=1312929435 :=
  positive_midpoint (a:=30311669760) (b:=30311792640) (c:=30311915520) (lo:=1312924366) (mid:=1312929435) (hi:=1312934410) (u:=5069) (v:=4975) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312038400=1312939564 :=
  positive_midpoint (a:=30311915520) (b:=30312038400) (c:=30312161280) (lo:=1312934410) (mid:=1312939564) (hi:=1312944595) (u:=5154) (v:=5031) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312307707=1312950703 :=
  positive_midpoint (a:=30312161280) (b:=30312307707) (c:=30312529920) (lo:=1312944595) (mid:=1312950703) (hi:=1312959916) (u:=6108) (v:=9213) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312284160=1312949697 :=
  positive_midpoint (a:=30312161280) (b:=30312284160) (c:=30312307707) (lo:=1312944595) (mid:=1312949697) (hi:=1312950703) (u:=5102) (v:=1006) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312407040=1312954831 :=
  positive_midpoint (a:=30312307707) (b:=30312407040) (c:=30312529920) (lo:=1312950703) (mid:=1312954831) (hi:=1312959916) (u:=4128) (v:=5085) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313021440=1312980271 :=
  positive_midpoint (a:=30312529920) (b:=30313021440) (c:=30313390080) (lo:=1312959916) (mid:=1312980271) (hi:=1312995590) (u:=20355) (v:=15319) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312775680=1312970161 :=
  positive_midpoint (a:=30312529920) (b:=30312775680) (c:=30313021440) (lo:=1312959916) (mid:=1312970161) (hi:=1312980271) (u:=10245) (v:=10110) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312652800=1312965040 :=
  positive_midpoint (a:=30312529920) (b:=30312652800) (c:=30312775680) (lo:=1312959916) (mid:=1312965040) (hi:=1312970161) (u:=5124) (v:=5121) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30312898560=1312975250 :=
  positive_midpoint (a:=30312775680) (b:=30312898560) (c:=30313021440) (lo:=1312970161) (mid:=1312975250) (hi:=1312980271) (u:=5089) (v:=5021) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313144320=1312985393 :=
  positive_midpoint (a:=30313021440) (b:=30313144320) (c:=30313390080) (lo:=1312980271) (mid:=1312985393) (hi:=1312995590) (u:=5122) (v:=10197) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313042793=1312981134 :=
  positive_midpoint (a:=30313021440) (b:=30313042793) (c:=30313144320) (lo:=1312980271) (mid:=1312981134) (hi:=1312985393) (u:=863) (v:=4259) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313267200=1312990511 :=
  positive_midpoint (a:=30313144320) (b:=30313267200) (c:=30313390080) (lo:=1312985393) (mid:=1312990511) (hi:=1312995590) (u:=5118) (v:=5079) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314373120=1313036182 :=
  positive_midpoint (a:=30313390080) (b:=30314373120) (c:=30315233280) (lo:=1312995590) (mid:=1313036182) (hi:=1313071976) (u:=40592) (v:=35794) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313881600=1313015833 :=
  positive_midpoint (a:=30313390080) (b:=30313881600) (c:=30314373120) (lo:=1312995590) (mid:=1313015833) (hi:=1313036182) (u:=20243) (v:=20349) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313635840=1313005684 :=
  positive_midpoint (a:=30313390080) (b:=30313635840) (c:=30313881600) (lo:=1312995590) (mid:=1313005684) (hi:=1313015833) (u:=10094) (v:=10149) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313512960=1313000689 :=
  positive_midpoint (a:=30313390080) (b:=30313512960) (c:=30313635840) (lo:=1312995590) (mid:=1313000689) (hi:=1313005684) (u:=5099) (v:=4995) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30313758720=1313010805 :=
  positive_midpoint (a:=30313635840) (b:=30313758720) (c:=30313881600) (lo:=1313005684) (mid:=1313010805) (hi:=1313015833) (u:=5121) (v:=5028) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314127360=1313026000 :=
  positive_midpoint (a:=30313881600) (b:=30314127360) (c:=30314373120) (lo:=1313015833) (mid:=1313026000) (hi:=1313036182) (u:=10167) (v:=10182) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314004480=1313020888 :=
  positive_midpoint (a:=30313881600) (b:=30314004480) (c:=30314127360) (lo:=1313015833) (mid:=1313020888) (hi:=1313026000) (u:=5055) (v:=5112) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314250240=1313030993 :=
  positive_midpoint (a:=30314127360) (b:=30314250240) (c:=30314373120) (lo:=1313026000) (mid:=1313030993) (hi:=1313036182) (u:=4993) (v:=5189) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314741760=1313051523 :=
  positive_midpoint (a:=30314373120) (b:=30314741760) (c:=30315233280) (lo:=1313036182) (mid:=1313051523) (hi:=1313071976) (u:=15341) (v:=20453) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314618880=1313046514 :=
  positive_midpoint (a:=30314373120) (b:=30314618880) (c:=30314741760) (lo:=1313036182) (mid:=1313046514) (hi:=1313051523) (u:=10332) (v:=5009) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314496000=1313041274 :=
  positive_midpoint (a:=30314373120) (b:=30314496000) (c:=30314618880) (lo:=1313036182) (mid:=1313041274) (hi:=1313046514) (u:=5092) (v:=5240) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314696869=1313049697 :=
  positive_midpoint (a:=30314618880) (b:=30314696869) (c:=30314741760) (lo:=1313046514) (mid:=1313049697) (hi:=1313051523) (u:=3183) (v:=1826) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314987520=1313061655 :=
  positive_midpoint (a:=30314741760) (b:=30314987520) (c:=30315233280) (lo:=1313051523) (mid:=1313061655) (hi:=1313071976) (u:=10132) (v:=10321) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30314864640=1313056593 :=
  positive_midpoint (a:=30314741760) (b:=30314864640) (c:=30314987520) (lo:=1313051523) (mid:=1313056593) (hi:=1313061655) (u:=5070) (v:=5062) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315110400=1313066842 :=
  positive_midpoint (a:=30314987520) (b:=30315110400) (c:=30315233280) (lo:=1313061655) (mid:=1313066842) (hi:=1313071976) (u:=5187) (v:=5134) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316953600=1313143085 :=
  positive_midpoint (a:=30315233280) (b:=30316953600) (c:=30318919680) (lo:=1313071976) (mid:=1313143085) (hi:=1313224586) (u:=71109) (v:=81501) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315970560=1313102352 :=
  positive_midpoint (a:=30315233280) (b:=30315970560) (c:=30316953600) (lo:=1313071976) (mid:=1313102352) (hi:=1313143085) (u:=30376) (v:=40733) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315601920=1313087224 :=
  positive_midpoint (a:=30315233280) (b:=30315601920) (c:=30315970560) (lo:=1313071976) (mid:=1313087224) (hi:=1313102352) (u:=15248) (v:=15128) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315356160=1313077092 :=
  positive_midpoint (a:=30315233280) (b:=30315356160) (c:=30315601920) (lo:=1313071976) (mid:=1313077092) (hi:=1313087224) (u:=5116) (v:=10132) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315248267=1313072610 :=
  positive_midpoint (a:=30315233280) (b:=30315248267) (c:=30315356160) (lo:=1313071976) (mid:=1313072610) (hi:=1313077092) (u:=634) (v:=4482) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315479040=1313082200 :=
  positive_midpoint (a:=30315356160) (b:=30315479040) (c:=30315601920) (lo:=1313077092) (mid:=1313082200) (hi:=1313087224) (u:=5108) (v:=5024) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315724800=1313092253 :=
  positive_midpoint (a:=30315601920) (b:=30315724800) (c:=30315970560) (lo:=1313087224) (mid:=1313092253) (hi:=1313102352) (u:=5029) (v:=10099) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315615877=1313087802 :=
  positive_midpoint (a:=30315601920) (b:=30315615877) (c:=30315724800) (lo:=1313087224) (mid:=1313087802) (hi:=1313092253) (u:=578) (v:=4451) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30315847680=1313097267 :=
  positive_midpoint (a:=30315724800) (b:=30315847680) (c:=30315970560) (lo:=1313092253) (mid:=1313097267) (hi:=1313102352) (u:=5014) (v:=5085) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316462080=1313122657 :=
  positive_midpoint (a:=30315970560) (b:=30316462080) (c:=30316953600) (lo:=1313102352) (mid:=1313122657) (hi:=1313143085) (u:=20305) (v:=20428) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316216320=1313112423 :=
  positive_midpoint (a:=30315970560) (b:=30316216320) (c:=30316462080) (lo:=1313102352) (mid:=1313112423) (hi:=1313122657) (u:=10071) (v:=10234) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316093440=1313107389 :=
  positive_midpoint (a:=30315970560) (b:=30316093440) (c:=30316216320) (lo:=1313102352) (mid:=1313107389) (hi:=1313112423) (u:=5037) (v:=5034) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316339200=1313117514 :=
  positive_midpoint (a:=30316216320) (b:=30316339200) (c:=30316462080) (lo:=1313112423) (mid:=1313117514) (hi:=1313122657) (u:=5091) (v:=5143) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316707840=1313132867 :=
  positive_midpoint (a:=30316462080) (b:=30316707840) (c:=30316953600) (lo:=1313122657) (mid:=1313132867) (hi:=1313143085) (u:=10210) (v:=10218) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316584960=1313127796 :=
  positive_midpoint (a:=30316462080) (b:=30316584960) (c:=30316707840) (lo:=1313122657) (mid:=1313127796) (hi:=1313132867) (u:=5139) (v:=5071) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30316830720=1313137931 :=
  positive_midpoint (a:=30316707840) (b:=30316830720) (c:=30316953600) (lo:=1313132867) (mid:=1313137931) (hi:=1313143085) (u:=5064) (v:=5154) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317936640=1313183793 :=
  positive_midpoint (a:=30316953600) (b:=30317936640) (c:=30318919680) (lo:=1313143085) (mid:=1313183793) (hi:=1313224586) (u:=40708) (v:=40793) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317445120=1313163402 :=
  positive_midpoint (a:=30316953600) (b:=30317445120) (c:=30317936640) (lo:=1313143085) (mid:=1313163402) (hi:=1313183793) (u:=20317) (v:=20391) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317199360=1313153315 :=
  positive_midpoint (a:=30316953600) (b:=30317199360) (c:=30317445120) (lo:=1313143085) (mid:=1313153315) (hi:=1313163402) (u:=10230) (v:=10087) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317076480=1313148189 :=
  positive_midpoint (a:=30316953600) (b:=30317076480) (c:=30317199360) (lo:=1313143085) (mid:=1313148189) (hi:=1313153315) (u:=5104) (v:=5126) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317322240=1313158379 :=
  positive_midpoint (a:=30317199360) (b:=30317322240) (c:=30317445120) (lo:=1313153315) (mid:=1313158379) (hi:=1313163402) (u:=5064) (v:=5023) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317690880=1313173598 :=
  positive_midpoint (a:=30317445120) (b:=30317690880) (c:=30317936640) (lo:=1313163402) (mid:=1313173598) (hi:=1313183793) (u:=10196) (v:=10195) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317568000=1313168478 :=
  positive_midpoint (a:=30317445120) (b:=30317568000) (c:=30317690880) (lo:=1313163402) (mid:=1313168478) (hi:=1313173598) (u:=5076) (v:=5120) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30317813760=1313178678 :=
  positive_midpoint (a:=30317690880) (b:=30317813760) (c:=30317936640) (lo:=1313173598) (mid:=1313178678) (hi:=1313183793) (u:=5080) (v:=5115) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318428160=1313204063 :=
  positive_midpoint (a:=30317936640) (b:=30318428160) (c:=30318919680) (lo:=1313183793) (mid:=1313204063) (hi:=1313224586) (u:=20270) (v:=20523) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318182400=1313193903 :=
  positive_midpoint (a:=30317936640) (b:=30318182400) (c:=30318428160) (lo:=1313183793) (mid:=1313193903) (hi:=1313204063) (u:=10110) (v:=10160) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318059520=1313188730 :=
  positive_midpoint (a:=30317936640) (b:=30318059520) (c:=30318182400) (lo:=1313183793) (mid:=1313188730) (hi:=1313193903) (u:=4937) (v:=5173) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318305280=1313199012 :=
  positive_midpoint (a:=30318182400) (b:=30318305280) (c:=30318428160) (lo:=1313193903) (mid:=1313199012) (hi:=1313204063) (u:=5109) (v:=5051) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318673920=1313214327 :=
  positive_midpoint (a:=30318428160) (b:=30318673920) (c:=30318919680) (lo:=1313204063) (mid:=1313214327) (hi:=1313224586) (u:=10264) (v:=10259) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318551040=1313209233 :=
  positive_midpoint (a:=30318428160) (b:=30318551040) (c:=30318673920) (lo:=1313204063) (mid:=1313209233) (hi:=1313214327) (u:=5170) (v:=5094) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318796800=1313219431 :=
  positive_midpoint (a:=30318673920) (b:=30318796800) (c:=30318919680) (lo:=1313214327) (mid:=1313219431) (hi:=1313224586) (u:=5104) (v:=5155) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank329899FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30312307706:ℕ).primeCounting=1312950703 := c774 h0 h1
theorem rank329891FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30313042792:ℕ).primeCounting=1312981134 := c781 h0 h1
theorem rank329873FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30314696868:ℕ).primeCounting=1313049697 := c795 h0 h1
theorem rank329867FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30315248266:ℕ).primeCounting=1313072610 := c801 h0 h1
theorem rank329863FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30315615876:ℕ).primeCounting=1313087802 := c805 h0 h1
end ConfirmedCensus30226636800To30729953280
