module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c800 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736616960=871100635 :=
  positive_midpoint (a:=19733544960) (b:=19736616960) (c:=19739790088) (lo:=870970882) (mid:=871100635) (hi:=871234640) (u:=129753) (v:=134005) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735142400=871038525 :=
  positive_midpoint (a:=19733544960) (b:=19735142400) (c:=19736616960) (lo:=870970882) (mid:=871038525) (hi:=871100635) (u:=67643) (v:=62110) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734336364=871004445 :=
  positive_midpoint (a:=19733544960) (b:=19734336364) (c:=19735142400) (lo:=870970882) (mid:=871004445) (hi:=871038525) (u:=33563) (v:=34080) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19733913600=870986478 :=
  positive_midpoint (a:=19733544960) (b:=19733913600) (c:=19734336364) (lo:=870970882) (mid:=870986478) (hi:=871004445) (u:=15596) (v:=17967) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19733790720=870981244 :=
  positive_midpoint (a:=19733544960) (b:=19733790720) (c:=19733913600) (lo:=870970882) (mid:=870981244) (hi:=870986478) (u:=10362) (v:=5234) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19733667840=870976100 :=
  positive_midpoint (a:=19733544960) (b:=19733667840) (c:=19733790720) (lo:=870970882) (mid:=870976100) (hi:=870981244) (u:=5218) (v:=5144) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19733869043=870984580 :=
  positive_midpoint (a:=19733790720) (b:=19733869043) (c:=19733913600) (lo:=870981244) (mid:=870984580) (hi:=870986478) (u:=3336) (v:=1898) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734159360=870996966 :=
  positive_midpoint (a:=19733913600) (b:=19734159360) (c:=19734336364) (lo:=870986478) (mid:=870996966) (hi:=871004445) (u:=10488) (v:=7479) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734036480=870991702 :=
  positive_midpoint (a:=19733913600) (b:=19734036480) (c:=19734159360) (lo:=870986478) (mid:=870991702) (hi:=870996966) (u:=5224) (v:=5264) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734282240=871002184 :=
  positive_midpoint (a:=19734159360) (b:=19734282240) (c:=19734336364) (lo:=870996966) (mid:=871002184) (hi:=871004445) (u:=5218) (v:=2261) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734650880=871017678 :=
  positive_midpoint (a:=19734336364) (b:=19734650880) (c:=19735142400) (lo:=871004445) (mid:=871017678) (hi:=871038525) (u:=13233) (v:=20847) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734414253=871007653 :=
  positive_midpoint (a:=19734336364) (b:=19734414253) (c:=19734650880) (lo:=871004445) (mid:=871007653) (hi:=871017678) (u:=3208) (v:=10025) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734405120=871007307 :=
  positive_midpoint (a:=19734336364) (b:=19734405120) (c:=19734414253) (lo:=871004445) (mid:=871007307) (hi:=871007653) (u:=2862) (v:=346) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734528000=871012488 :=
  positive_midpoint (a:=19734414253) (b:=19734528000) (c:=19734650880) (lo:=871007653) (mid:=871012488) (hi:=871017678) (u:=4835) (v:=5190) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734896640=871028146 :=
  positive_midpoint (a:=19734650880) (b:=19734896640) (c:=19735142400) (lo:=871017678) (mid:=871028146) (hi:=871038525) (u:=10468) (v:=10379) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19734773760=871022910 :=
  positive_midpoint (a:=19734650880) (b:=19734773760) (c:=19734896640) (lo:=871017678) (mid:=871022910) (hi:=871028146) (u:=5232) (v:=5236) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735019520=871033305 :=
  positive_midpoint (a:=19734896640) (b:=19735019520) (c:=19735142400) (lo:=871028146) (mid:=871033305) (hi:=871038525) (u:=5159) (v:=5220) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735972165=871073379 :=
  positive_midpoint (a:=19735142400) (b:=19735972165) (c:=19736616960) (lo:=871038525) (mid:=871073379) (hi:=871100635) (u:=34854) (v:=27256) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735582664=871057016 :=
  positive_midpoint (a:=19735142400) (b:=19735582664) (c:=19735972165) (lo:=871038525) (mid:=871057016) (hi:=871073379) (u:=18491) (v:=16363) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735388160=871048909 :=
  positive_midpoint (a:=19735142400) (b:=19735388160) (c:=19735582664) (lo:=871038525) (mid:=871048909) (hi:=871057016) (u:=10384) (v:=8107) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735265280=871043652 :=
  positive_midpoint (a:=19735142400) (b:=19735265280) (c:=19735388160) (lo:=871038525) (mid:=871043652) (hi:=871048909) (u:=5127) (v:=5257) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735511040=871054053 :=
  positive_midpoint (a:=19735388160) (b:=19735511040) (c:=19735582664) (lo:=871048909) (mid:=871054053) (hi:=871057016) (u:=5144) (v:=2963) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735756800=871064349 :=
  positive_midpoint (a:=19735582664) (b:=19735756800) (c:=19735972165) (lo:=871057016) (mid:=871064349) (hi:=871073379) (u:=7333) (v:=9030) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735633920=871059167 :=
  positive_midpoint (a:=19735582664) (b:=19735633920) (c:=19735756800) (lo:=871057016) (mid:=871059167) (hi:=871064349) (u:=2151) (v:=5182) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19735879680=871069485 :=
  positive_midpoint (a:=19735756800) (b:=19735879680) (c:=19735972165) (lo:=871064349) (mid:=871069485) (hi:=871073379) (u:=5136) (v:=3894) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736205873=871083264 :=
  positive_midpoint (a:=19735972165) (b:=19736205873) (c:=19736616960) (lo:=871073379) (mid:=871083264) (hi:=871100635) (u:=9885) (v:=17371) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736050067=871076758 :=
  positive_midpoint (a:=19735972165) (b:=19736050067) (c:=19736205873) (lo:=871073379) (mid:=871076758) (hi:=871083264) (u:=3379) (v:=6506) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736002560=871074710 :=
  positive_midpoint (a:=19735972165) (b:=19736002560) (c:=19736050067) (lo:=871073379) (mid:=871074710) (hi:=871076758) (u:=1331) (v:=2048) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736125440=871079866 :=
  positive_midpoint (a:=19736050067) (b:=19736125440) (c:=19736205873) (lo:=871076758) (mid:=871079866) (hi:=871083264) (u:=3108) (v:=3398) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736371200=871090297 :=
  positive_midpoint (a:=19736205873) (b:=19736371200) (c:=19736616960) (lo:=871083264) (mid:=871090297) (hi:=871100635) (u:=7033) (v:=10338) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736248320=871085028 :=
  positive_midpoint (a:=19736205873) (b:=19736248320) (c:=19736371200) (lo:=871083264) (mid:=871085028) (hi:=871090297) (u:=1764) (v:=5269) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736494080=871095471 :=
  positive_midpoint (a:=19736371200) (b:=19736494080) (c:=19736616960) (lo:=871090297) (mid:=871095471) (hi:=871100635) (u:=5174) (v:=5164) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738309493=871172153 :=
  positive_midpoint (a:=19736616960) (b:=19738309493) (c:=19739790088) (lo:=871100635) (mid:=871172153) (hi:=871234640) (u:=71518) (v:=62487) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737477120=871137133 :=
  positive_midpoint (a:=19736616960) (b:=19737477120) (c:=19738309493) (lo:=871100635) (mid:=871137133) (hi:=871172153) (u:=36498) (v:=35020) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736985600=871116313 :=
  positive_midpoint (a:=19736616960) (b:=19736985600) (c:=19737477120) (lo:=871100635) (mid:=871116313) (hi:=871137133) (u:=15678) (v:=20820) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736862720=871111075 :=
  positive_midpoint (a:=19736616960) (b:=19736862720) (c:=19736985600) (lo:=871100635) (mid:=871111075) (hi:=871116313) (u:=10440) (v:=5238) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736739840=871105854 :=
  positive_midpoint (a:=19736616960) (b:=19736739840) (c:=19736862720) (lo:=871100635) (mid:=871105854) (hi:=871111075) (u:=5219) (v:=5221) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19736984939=871116290 :=
  positive_midpoint (a:=19736862720) (b:=19736984939) (c:=19736985600) (lo:=871111075) (mid:=871116290) (hi:=871116313) (u:=5215) (v:=23) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737231360=871126690 :=
  positive_midpoint (a:=19736985600) (b:=19737231360) (c:=19737477120) (lo:=871116313) (mid:=871126690) (hi:=871137133) (u:=10377) (v:=10443) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737108480=871121505 :=
  positive_midpoint (a:=19736985600) (b:=19737108480) (c:=19737231360) (lo:=871116313) (mid:=871121505) (hi:=871126690) (u:=5192) (v:=5185) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737354240=871131882 :=
  positive_midpoint (a:=19737231360) (b:=19737354240) (c:=19737477120) (lo:=871126690) (mid:=871131882) (hi:=871137133) (u:=5192) (v:=5251) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737845760=871152625 :=
  positive_midpoint (a:=19737477120) (b:=19737845760) (c:=19738309493) (lo:=871137133) (mid:=871152625) (hi:=871172153) (u:=15492) (v:=19528) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737608237=871142600 :=
  positive_midpoint (a:=19737477120) (b:=19737608237) (c:=19737845760) (lo:=871137133) (mid:=871142600) (hi:=871152625) (u:=5467) (v:=10025) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737600000=871142257 :=
  positive_midpoint (a:=19737477120) (b:=19737600000) (c:=19737608237) (lo:=871137133) (mid:=871142257) (hi:=871142600) (u:=5124) (v:=343) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737722880=871147408 :=
  positive_midpoint (a:=19737608237) (b:=19737722880) (c:=19737845760) (lo:=871142600) (mid:=871147408) (hi:=871152625) (u:=4808) (v:=5217) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738091520=871162939 :=
  positive_midpoint (a:=19737845760) (b:=19738091520) (c:=19738309493) (lo:=871152625) (mid:=871162939) (hi:=871172153) (u:=10314) (v:=9214) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19737968640=871157794 :=
  positive_midpoint (a:=19737845760) (b:=19737968640) (c:=19738091520) (lo:=871152625) (mid:=871157794) (hi:=871162939) (u:=5169) (v:=5145) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738214400=871168136 :=
  positive_midpoint (a:=19738091520) (b:=19738214400) (c:=19738309493) (lo:=871162939) (mid:=871168136) (hi:=871172153) (u:=5197) (v:=4017) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739088726=871205046 :=
  positive_midpoint (a:=19738309493) (b:=19739088726) (c:=19739790088) (lo:=871172153) (mid:=871205046) (hi:=871234640) (u:=32893) (v:=29594) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738705920=871188850 :=
  positive_midpoint (a:=19738309493) (b:=19738705920) (c:=19739088726) (lo:=871172153) (mid:=871188850) (hi:=871205046) (u:=16697) (v:=16196) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738460160=871178442 :=
  positive_midpoint (a:=19738309493) (b:=19738460160) (c:=19738705920) (lo:=871172153) (mid:=871178442) (hi:=871188850) (u:=6289) (v:=10408) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738337280=871173293 :=
  positive_midpoint (a:=19738309493) (b:=19738337280) (c:=19738460160) (lo:=871172153) (mid:=871173293) (hi:=871178442) (u:=1140) (v:=5149) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738583040=871183643 :=
  positive_midpoint (a:=19738460160) (b:=19738583040) (c:=19738705920) (lo:=871178442) (mid:=871183643) (hi:=871188850) (u:=5201) (v:=5207) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738951680=871199216 :=
  positive_midpoint (a:=19738705920) (b:=19738951680) (c:=19739088726) (lo:=871188850) (mid:=871199216) (hi:=871205046) (u:=10366) (v:=5830) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19738828800=871194049 :=
  positive_midpoint (a:=19738705920) (b:=19738828800) (c:=19738951680) (lo:=871188850) (mid:=871194049) (hi:=871199216) (u:=5199) (v:=5167) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739074560=871204437 :=
  positive_midpoint (a:=19738951680) (b:=19739074560) (c:=19739088726) (lo:=871199216) (mid:=871204437) (hi:=871205046) (u:=5221) (v:=609) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739478365=871221478 :=
  positive_midpoint (a:=19739088726) (b:=19739478365) (c:=19739790088) (lo:=871205046) (mid:=871221478) (hi:=871234640) (u:=16432) (v:=13162) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739320320=871214768 :=
  positive_midpoint (a:=19739088726) (b:=19739320320) (c:=19739478365) (lo:=871205046) (mid:=871214768) (hi:=871221478) (u:=9722) (v:=6710) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739197440=871209624 :=
  positive_midpoint (a:=19739088726) (b:=19739197440) (c:=19739320320) (lo:=871205046) (mid:=871209624) (hi:=871214768) (u:=4578) (v:=5144) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739443200=871219989 :=
  positive_midpoint (a:=19739320320) (b:=19739443200) (c:=19739478365) (lo:=871214768) (mid:=871219989) (hi:=871221478) (u:=5221) (v:=1489) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739688960=871230467 :=
  positive_midpoint (a:=19739478365) (b:=19739688960) (c:=19739790088) (lo:=871221478) (mid:=871230467) (hi:=871234640) (u:=8989) (v:=4173) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739566080=871225219 :=
  positive_midpoint (a:=19739478365) (b:=19739566080) (c:=19739688960) (lo:=871221478) (mid:=871225219) (hi:=871230467) (u:=3741) (v:=5248) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739712156=871231413 :=
  positive_midpoint (a:=19739688960) (b:=19739712156) (c:=19739790088) (lo:=871230467) (mid:=871231413) (hi:=871234640) (u:=946) (v:=3227) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank506743FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19733869042:ℕ).primeCounting=870984580 := c771 h0 h1
theorem rank506731FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19734336363:ℕ).primeCounting=871004445 := c776 h0 h1
theorem rank506729FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19734414252:ℕ).primeCounting=871007653 := c778 h0 h1
theorem rank506699FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19735582663:ℕ).primeCounting=871057016 := c788 h0 h1
theorem rank506689FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19735972164:ℕ).primeCounting=871073379 := c792 h0 h1
theorem rank506687FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19736050066:ℕ).primeCounting=871076758 := c794 h0 h1
theorem rank506683FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19736205872:ℕ).primeCounting=871083264 := c796 h0 h1
theorem rank506663FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19736984938:ℕ).primeCounting=871116290 := c803 h0 h1
theorem rank506647FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19737608236:ℕ).primeCounting=871142600 := c810 h0 h1
theorem rank506629FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19738309492:ℕ).primeCounting=871172153 := c816 h0 h1
theorem rank506609FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19739088725:ℕ).primeCounting=871205046 := c824 h0 h1
theorem rank506599FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19739478364:ℕ).primeCounting=871221478 := c828 h0 h1
theorem rank506593FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19739712155:ℕ).primeCounting=871231413 := c831 h0 h1
end ConfirmedCensus19656990720To20160307200
