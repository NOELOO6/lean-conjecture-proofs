module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c800 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247672320=934743434 :=
  positive_midpoint (a:=21244477440) (b:=21247672320) (c:=21250744320) (lo:=934608965) (mid:=934743434) (hi:=934872571) (u:=134469) (v:=129137) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246320640=934686520 :=
  positive_midpoint (a:=21244477440) (b:=21246320640) (c:=21247672320) (lo:=934608965) (mid:=934686520) (hi:=934743434) (u:=77555) (v:=56914) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245450818=934650067 :=
  positive_midpoint (a:=21244477440) (b:=21245450818) (c:=21246320640) (lo:=934608965) (mid:=934650067) (hi:=934686520) (u:=41102) (v:=36453) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21244968960=934629669 :=
  positive_midpoint (a:=21244477440) (b:=21244968960) (c:=21245450818) (lo:=934608965) (mid:=934629669) (hi:=934650067) (u:=20704) (v:=20398) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21244723200=934619309 :=
  positive_midpoint (a:=21244477440) (b:=21244723200) (c:=21244968960) (lo:=934608965) (mid:=934619309) (hi:=934629669) (u:=10344) (v:=10360) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21244600320=934614066 :=
  positive_midpoint (a:=21244477440) (b:=21244600320) (c:=21244723200) (lo:=934608965) (mid:=934614066) (hi:=934619309) (u:=5101) (v:=5243) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21244846080=934624447 :=
  positive_midpoint (a:=21244723200) (b:=21244846080) (c:=21244968960) (lo:=934619309) (mid:=934624447) (hi:=934629669) (u:=5138) (v:=5222) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245214720=934640072 :=
  positive_midpoint (a:=21244968960) (b:=21245214720) (c:=21245450818) (lo:=934629669) (mid:=934640072) (hi:=934650067) (u:=10403) (v:=9995) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245091840=934634797 :=
  positive_midpoint (a:=21244968960) (b:=21245091840) (c:=21245214720) (lo:=934629669) (mid:=934634797) (hi:=934640072) (u:=5128) (v:=5275) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245337600=934645283 :=
  positive_midpoint (a:=21245214720) (b:=21245337600) (c:=21245450818) (lo:=934640072) (mid:=934645283) (hi:=934650067) (u:=5211) (v:=4784) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245829120=934665954 :=
  positive_midpoint (a:=21245450818) (b:=21245829120) (c:=21246320640) (lo:=934650067) (mid:=934665954) (hi:=934686520) (u:=15887) (v:=20566) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245583360=934655581 :=
  positive_midpoint (a:=21245450818) (b:=21245583360) (c:=21245829120) (lo:=934650067) (mid:=934655581) (hi:=934665954) (u:=5514) (v:=10373) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245460480=934650454 :=
  positive_midpoint (a:=21245450818) (b:=21245460480) (c:=21245583360) (lo:=934650067) (mid:=934650454) (hi:=934655581) (u:=387) (v:=5127) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245706240=934660721 :=
  positive_midpoint (a:=21245583360) (b:=21245706240) (c:=21245829120) (lo:=934655581) (mid:=934660721) (hi:=934665954) (u:=5140) (v:=5233) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246074880=934676225 :=
  positive_midpoint (a:=21245829120) (b:=21246074880) (c:=21246320640) (lo:=934665954) (mid:=934676225) (hi:=934686520) (u:=10271) (v:=10295) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21245952000=934671066 :=
  positive_midpoint (a:=21245829120) (b:=21245952000) (c:=21246074880) (lo:=934665954) (mid:=934671066) (hi:=934676225) (u:=5112) (v:=5159) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246197760=934681355 :=
  positive_midpoint (a:=21246074880) (b:=21246197760) (c:=21246320640) (lo:=934676225) (mid:=934681355) (hi:=934686520) (u:=5130) (v:=5165) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247057920=934717710 :=
  positive_midpoint (a:=21246320640) (b:=21247057920) (c:=21247672320) (lo:=934686520) (mid:=934717710) (hi:=934743434) (u:=31190) (v:=25724) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246624443=934699311 :=
  positive_midpoint (a:=21246320640) (b:=21246624443) (c:=21247057920) (lo:=934686520) (mid:=934699311) (hi:=934717710) (u:=12791) (v:=18399) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246443520=934691680 :=
  positive_midpoint (a:=21246320640) (b:=21246443520) (c:=21246624443) (lo:=934686520) (mid:=934691680) (hi:=934699311) (u:=5160) (v:=7631) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246353595=934687920 :=
  positive_midpoint (a:=21246320640) (b:=21246353595) (c:=21246443520) (lo:=934686520) (mid:=934687920) (hi:=934691680) (u:=1400) (v:=3760) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246566400=934696878 :=
  positive_midpoint (a:=21246443520) (b:=21246566400) (c:=21246624443) (lo:=934691680) (mid:=934696878) (hi:=934699311) (u:=5198) (v:=2433) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246812160=934707369 :=
  positive_midpoint (a:=21246624443) (b:=21246812160) (c:=21247057920) (lo:=934699311) (mid:=934707369) (hi:=934717710) (u:=8058) (v:=10341) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246689280=934702104 :=
  positive_midpoint (a:=21246624443) (b:=21246689280) (c:=21246812160) (lo:=934699311) (mid:=934702104) (hi:=934707369) (u:=2793) (v:=5265) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21246935040=934712510 :=
  positive_midpoint (a:=21246812160) (b:=21246935040) (c:=21247057920) (lo:=934707369) (mid:=934712510) (hi:=934717710) (u:=5141) (v:=5200) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247303680=934727954 :=
  positive_midpoint (a:=21247057920) (b:=21247303680) (c:=21247672320) (lo:=934717710) (mid:=934727954) (hi:=934743434) (u:=10244) (v:=15480) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247166160=934722173 :=
  positive_midpoint (a:=21247057920) (b:=21247166160) (c:=21247303680) (lo:=934717710) (mid:=934722173) (hi:=934727954) (u:=4463) (v:=5781) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247075872=934718422 :=
  positive_midpoint (a:=21247057920) (b:=21247075872) (c:=21247166160) (lo:=934717710) (mid:=934718422) (hi:=934722173) (u:=712) (v:=3751) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247180800=934722745 :=
  positive_midpoint (a:=21247166160) (b:=21247180800) (c:=21247303680) (lo:=934722173) (mid:=934722745) (hi:=934727954) (u:=572) (v:=5209) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247426560=934733175 :=
  positive_midpoint (a:=21247303680) (b:=21247426560) (c:=21247672320) (lo:=934727954) (mid:=934733175) (hi:=934743434) (u:=5221) (v:=10259) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247346738=934729784 :=
  positive_midpoint (a:=21247303680) (b:=21247346738) (c:=21247426560) (lo:=934727954) (mid:=934729784) (hi:=934733175) (u:=1830) (v:=3391) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247549440=934738283 :=
  positive_midpoint (a:=21247426560) (b:=21247549440) (c:=21247672320) (lo:=934733175) (mid:=934738283) (hi:=934743434) (u:=5108) (v:=5151) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249269760=934810576 :=
  positive_midpoint (a:=21247672320) (b:=21249269760) (c:=21250744320) (lo:=934743434) (mid:=934810576) (hi:=934872571) (u:=67142) (v:=61995) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248520572=934778972 :=
  positive_midpoint (a:=21247672320) (b:=21248520572) (c:=21249269760) (lo:=934743434) (mid:=934778972) (hi:=934810576) (u:=35538) (v:=31604) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248163840=934764014 :=
  positive_midpoint (a:=21247672320) (b:=21248163840) (c:=21248520572) (lo:=934743434) (mid:=934764014) (hi:=934778972) (u:=20580) (v:=14958) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247918080=934753701 :=
  positive_midpoint (a:=21247672320) (b:=21247918080) (c:=21248163840) (lo:=934743434) (mid:=934753701) (hi:=934764014) (u:=10267) (v:=10313) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21247795200=934748599 :=
  positive_midpoint (a:=21247672320) (b:=21247795200) (c:=21247918080) (lo:=934743434) (mid:=934748599) (hi:=934753701) (u:=5165) (v:=5102) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248040960=934758873 :=
  positive_midpoint (a:=21247918080) (b:=21248040960) (c:=21248163840) (lo:=934753701) (mid:=934758873) (hi:=934764014) (u:=5172) (v:=5141) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248286720=934769139 :=
  positive_midpoint (a:=21248163840) (b:=21248286720) (c:=21248520572) (lo:=934764014) (mid:=934769139) (hi:=934778972) (u:=5125) (v:=9833) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248249676=934767606 :=
  positive_midpoint (a:=21248163840) (b:=21248249676) (c:=21248286720) (lo:=934764014) (mid:=934767606) (hi:=934769139) (u:=3592) (v:=1533) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248409600=934774297 :=
  positive_midpoint (a:=21248286720) (b:=21248409600) (c:=21248520572) (lo:=934769139) (mid:=934774297) (hi:=934778972) (u:=5158) (v:=4675) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248901120=934795037 :=
  positive_midpoint (a:=21248520572) (b:=21248901120) (c:=21249269760) (lo:=934778972) (mid:=934795037) (hi:=934810576) (u:=16065) (v:=15539) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248655360=934784760 :=
  positive_midpoint (a:=21248520572) (b:=21248655360) (c:=21248901120) (lo:=934778972) (mid:=934784760) (hi:=934795037) (u:=5788) (v:=10277) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248532480=934779460 :=
  positive_midpoint (a:=21248520572) (b:=21248532480) (c:=21248655360) (lo:=934778972) (mid:=934779460) (hi:=934784760) (u:=488) (v:=5300) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21248778240=934789891 :=
  positive_midpoint (a:=21248655360) (b:=21248778240) (c:=21248901120) (lo:=934784760) (mid:=934789891) (hi:=934795037) (u:=5131) (v:=5146) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249062386=934801776 :=
  positive_midpoint (a:=21248901120) (b:=21249062386) (c:=21249269760) (lo:=934795037) (mid:=934801776) (hi:=934810576) (u:=6739) (v:=8800) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249024000=934800197 :=
  positive_midpoint (a:=21248901120) (b:=21249024000) (c:=21249062386) (lo:=934795037) (mid:=934800197) (hi:=934801776) (u:=5160) (v:=1579) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249146880=934805303 :=
  positive_midpoint (a:=21249062386) (b:=21249146880) (c:=21249269760) (lo:=934801776) (mid:=934805303) (hi:=934810576) (u:=3527) (v:=5273) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249884160=934836388 :=
  positive_midpoint (a:=21249269760) (b:=21249884160) (c:=21250744320) (lo:=934810576) (mid:=934836388) (hi:=934872571) (u:=25812) (v:=36183) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249604227=934824595 :=
  positive_midpoint (a:=21249269760) (b:=21249604227) (c:=21249884160) (lo:=934810576) (mid:=934824595) (hi:=934836388) (u:=14019) (v:=11793) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249513918=934820785 :=
  positive_midpoint (a:=21249269760) (b:=21249513918) (c:=21249604227) (lo:=934810576) (mid:=934820785) (hi:=934824595) (u:=10209) (v:=3810) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249392640=934815679 :=
  positive_midpoint (a:=21249269760) (b:=21249392640) (c:=21249513918) (lo:=934810576) (mid:=934815679) (hi:=934820785) (u:=5103) (v:=5106) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249515520=934820863 :=
  positive_midpoint (a:=21249513918) (b:=21249515520) (c:=21249604227) (lo:=934820785) (mid:=934820863) (hi:=934824595) (u:=78) (v:=3732) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249761280=934831233 :=
  positive_midpoint (a:=21249604227) (b:=21249761280) (c:=21249884160) (lo:=934824595) (mid:=934831233) (hi:=934836388) (u:=6638) (v:=5155) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249638400=934826053 :=
  positive_midpoint (a:=21249604227) (b:=21249638400) (c:=21249761280) (lo:=934824595) (mid:=934826053) (hi:=934831233) (u:=1458) (v:=5180) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21249784846=934832185 :=
  positive_midpoint (a:=21249761280) (b:=21249784846) (c:=21249884160) (lo:=934831233) (mid:=934832185) (hi:=934836388) (u:=952) (v:=4203) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250375680=934857108 :=
  positive_midpoint (a:=21249884160) (b:=21250375680) (c:=21250744320) (lo:=934836388) (mid:=934857108) (hi:=934872571) (u:=20720) (v:=15463) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250129920=934846769 :=
  positive_midpoint (a:=21249884160) (b:=21250129920) (c:=21250375680) (lo:=934836388) (mid:=934846769) (hi:=934857108) (u:=10381) (v:=10339) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250007040=934841584 :=
  positive_midpoint (a:=21249884160) (b:=21250007040) (c:=21250129920) (lo:=934836388) (mid:=934841584) (hi:=934846769) (u:=5196) (v:=5185) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250252800=934851917 :=
  positive_midpoint (a:=21250129920) (b:=21250252800) (c:=21250375680) (lo:=934846769) (mid:=934851917) (hi:=934857108) (u:=5148) (v:=5191) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250498560=934862238 :=
  positive_midpoint (a:=21250375680) (b:=21250498560) (c:=21250744320) (lo:=934857108) (mid:=934862238) (hi:=934872571) (u:=5130) (v:=10333) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250417040=934858820 :=
  positive_midpoint (a:=21250375680) (b:=21250417040) (c:=21250498560) (lo:=934857108) (mid:=934858820) (hi:=934862238) (u:=1712) (v:=3418) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250621440=934867376 :=
  positive_midpoint (a:=21250498560) (b:=21250621440) (c:=21250744320) (lo:=934862238) (mid:=934867376) (hi:=934872571) (u:=5138) (v:=5195) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank470689FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21245450817:ℕ).primeCounting=934650067 := c776 h0 h1
theorem rank470669FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21246353594:ℕ).primeCounting=934687920 := c785 h0 h1
theorem rank470663FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21246624442:ℕ).primeCounting=934699311 := c788 h0 h1
theorem rank470653FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21247075871:ℕ).primeCounting=934718422 := c793 h0 h1
theorem rank470651FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21247166159:ℕ).primeCounting=934722173 := c794 h0 h1
theorem rank470647FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21247346737:ℕ).primeCounting=934729784 := c797 h0 h1
theorem rank470627FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21248249675:ℕ).primeCounting=934767606 := c805 h0 h1
theorem rank470621FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21248520571:ℕ).primeCounting=934778972 := c808 h0 h1
theorem rank470609FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21249062385:ℕ).primeCounting=934801776 := c814 h0 h1
theorem rank470599FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21249513917:ℕ).primeCounting=934820785 := c818 h0 h1
theorem rank470597FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21249604226:ℕ).primeCounting=934824595 := c820 h0 h1
theorem rank470593FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21249784845:ℕ).primeCounting=934832185 := c823 h0 h1
theorem rank470579FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21250417039:ℕ).primeCounting=934858820 := c829 h0 h1
end ConfirmedCensus21166940160To21670256640
