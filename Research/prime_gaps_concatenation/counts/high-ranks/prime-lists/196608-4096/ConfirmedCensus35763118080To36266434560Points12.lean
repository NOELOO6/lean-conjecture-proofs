module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35763118080To36266434560Boundaries
import ConfirmedCensus35763118080To36266434560Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35763118080To36266434560
theorem c800 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855032320=1541790343 :=
  positive_midpoint (a:=35851591680) (b:=35855032320) (c:=35858595840) (lo:=1541648830) (mid:=1541790343) (hi:=1541937231) (u:=141513) (v:=146888) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853434880=1541724642 :=
  positive_midpoint (a:=35851591680) (b:=35853434880) (c:=35855032320) (lo:=1541648830) (mid:=1541724642) (hi:=1541790343) (u:=75812) (v:=65701) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852574720=1541689097 :=
  positive_midpoint (a:=35851591680) (b:=35852574720) (c:=35853434880) (lo:=1541648830) (mid:=1541689097) (hi:=1541724642) (u:=40267) (v:=35545) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852083200=1541668954 :=
  positive_midpoint (a:=35851591680) (b:=35852083200) (c:=35852574720) (lo:=1541648830) (mid:=1541668954) (hi:=1541689097) (u:=20124) (v:=20143) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35851837440=1541658868 :=
  positive_midpoint (a:=35851591680) (b:=35851837440) (c:=35852083200) (lo:=1541648830) (mid:=1541658868) (hi:=1541668954) (u:=10038) (v:=10086) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35851714560=1541653876 :=
  positive_midpoint (a:=35851591680) (b:=35851714560) (c:=35851837440) (lo:=1541648830) (mid:=1541653876) (hi:=1541658868) (u:=5046) (v:=4992) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35851960320=1541663904 :=
  positive_midpoint (a:=35851837440) (b:=35851960320) (c:=35852083200) (lo:=1541658868) (mid:=1541663904) (hi:=1541668954) (u:=5036) (v:=5050) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852328960=1541679095 :=
  positive_midpoint (a:=35852083200) (b:=35852328960) (c:=35852574720) (lo:=1541668954) (mid:=1541679095) (hi:=1541689097) (u:=10141) (v:=10002) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852206080=1541673923 :=
  positive_midpoint (a:=35852083200) (b:=35852206080) (c:=35852328960) (lo:=1541668954) (mid:=1541673923) (hi:=1541679095) (u:=4969) (v:=5172) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852451840=1541684048 :=
  positive_midpoint (a:=35852328960) (b:=35852451840) (c:=35852574720) (lo:=1541679095) (mid:=1541684048) (hi:=1541689097) (u:=4953) (v:=5049) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852959842=1541705110 :=
  positive_midpoint (a:=35852574720) (b:=35852959842) (c:=35853434880) (lo:=1541689097) (mid:=1541705110) (hi:=1541724642) (u:=16013) (v:=19532) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852820480=1541699322 :=
  positive_midpoint (a:=35852574720) (b:=35852820480) (c:=35852959842) (lo:=1541689097) (mid:=1541699322) (hi:=1541705110) (u:=10225) (v:=5788) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852697600=1541694228 :=
  positive_midpoint (a:=35852574720) (b:=35852697600) (c:=35852820480) (lo:=1541689097) (mid:=1541694228) (hi:=1541699322) (u:=5131) (v:=5094) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35852943360=1541704393 :=
  positive_midpoint (a:=35852820480) (b:=35852943360) (c:=35852959842) (lo:=1541699322) (mid:=1541704393) (hi:=1541705110) (u:=5071) (v:=717) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853189120=1541714642 :=
  positive_midpoint (a:=35852959842) (b:=35853189120) (c:=35853434880) (lo:=1541705110) (mid:=1541714642) (hi:=1541724642) (u:=9532) (v:=10000) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853066240=1541709497 :=
  positive_midpoint (a:=35852959842) (b:=35853066240) (c:=35853189120) (lo:=1541705110) (mid:=1541709497) (hi:=1541714642) (u:=4387) (v:=5145) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853312000=1541719655 :=
  positive_midpoint (a:=35853189120) (b:=35853312000) (c:=35853434880) (lo:=1541714642) (mid:=1541719655) (hi:=1541724642) (u:=5013) (v:=4987) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854172160=1541754884 :=
  positive_midpoint (a:=35853434880) (b:=35854172160) (c:=35855032320) (lo:=1541724642) (mid:=1541754884) (hi:=1541790343) (u:=30242) (v:=35459) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853803520=1541739791 :=
  positive_midpoint (a:=35853434880) (b:=35853803520) (c:=35854172160) (lo:=1541724642) (mid:=1541739791) (hi:=1541754884) (u:=15149) (v:=15093) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853680640=1541734739 :=
  positive_midpoint (a:=35853434880) (b:=35853680640) (c:=35853803520) (lo:=1541724642) (mid:=1541734739) (hi:=1541739791) (u:=10097) (v:=5052) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853557760=1541729759 :=
  positive_midpoint (a:=35853434880) (b:=35853557760) (c:=35853680640) (lo:=1541724642) (mid:=1541729759) (hi:=1541734739) (u:=5117) (v:=4980) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853731119=1541736831 :=
  positive_midpoint (a:=35853680640) (b:=35853731119) (c:=35853803520) (lo:=1541734739) (mid:=1541736831) (hi:=1541739791) (u:=2092) (v:=2960) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853988219=1541747329 :=
  positive_midpoint (a:=35853803520) (b:=35853988219) (c:=35854172160) (lo:=1541739791) (mid:=1541747329) (hi:=1541754884) (u:=7538) (v:=7555) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35853926400=1541744787 :=
  positive_midpoint (a:=35853803520) (b:=35853926400) (c:=35853988219) (lo:=1541739791) (mid:=1541744787) (hi:=1541747329) (u:=4996) (v:=2542) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854049280=1541749805 :=
  positive_midpoint (a:=35853988219) (b:=35854049280) (c:=35854172160) (lo:=1541747329) (mid:=1541749805) (hi:=1541754884) (u:=2476) (v:=5079) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854663680=1541775120 :=
  positive_midpoint (a:=35854172160) (b:=35854663680) (c:=35855032320) (lo:=1541754884) (mid:=1541775120) (hi:=1541790343) (u:=20236) (v:=15223) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854417920=1541765015 :=
  positive_midpoint (a:=35854172160) (b:=35854417920) (c:=35854663680) (lo:=1541754884) (mid:=1541765015) (hi:=1541775120) (u:=10131) (v:=10105) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854295040=1541759993 :=
  positive_midpoint (a:=35854172160) (b:=35854295040) (c:=35854417920) (lo:=1541754884) (mid:=1541759993) (hi:=1541765015) (u:=5109) (v:=5022) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854540800=1541770040 :=
  positive_midpoint (a:=35854417920) (b:=35854540800) (c:=35854663680) (lo:=1541765015) (mid:=1541770040) (hi:=1541775120) (u:=5025) (v:=5080) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854786560=1541780229 :=
  positive_midpoint (a:=35854663680) (b:=35854786560) (c:=35855032320) (lo:=1541775120) (mid:=1541780229) (hi:=1541790343) (u:=5109) (v:=10114) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854759541=1541779100 :=
  positive_midpoint (a:=35854663680) (b:=35854759541) (c:=35854786560) (lo:=1541775120) (mid:=1541779100) (hi:=1541780229) (u:=3980) (v:=1129) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35854909440=1541785221 :=
  positive_midpoint (a:=35854786560) (b:=35854909440) (c:=35855032320) (lo:=1541780229) (mid:=1541785221) (hi:=1541790343) (u:=4992) (v:=5122) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856875520=1541866288 :=
  positive_midpoint (a:=35855032320) (b:=35856875520) (c:=35858595840) (lo:=1541790343) (mid:=1541866288) (hi:=1541937231) (u:=75945) (v:=70943) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856015360=1541830814 :=
  positive_midpoint (a:=35855032320) (b:=35856015360) (c:=35856875520) (lo:=1541790343) (mid:=1541830814) (hi:=1541866288) (u:=40471) (v:=35474) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855523840=1541810632 :=
  positive_midpoint (a:=35855032320) (b:=35855523840) (c:=35856015360) (lo:=1541790343) (mid:=1541810632) (hi:=1541830814) (u:=20289) (v:=20182) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855278080=1541800412 :=
  positive_midpoint (a:=35855032320) (b:=35855278080) (c:=35855523840) (lo:=1541790343) (mid:=1541800412) (hi:=1541810632) (u:=10069) (v:=10220) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855155200=1541795361 :=
  positive_midpoint (a:=35855032320) (b:=35855155200) (c:=35855278080) (lo:=1541790343) (mid:=1541795361) (hi:=1541800412) (u:=5018) (v:=5051) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855400960=1541805540 :=
  positive_midpoint (a:=35855278080) (b:=35855400960) (c:=35855523840) (lo:=1541800412) (mid:=1541805540) (hi:=1541810632) (u:=5128) (v:=5092) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855769600=1541820700 :=
  positive_midpoint (a:=35855523840) (b:=35855769600) (c:=35856015360) (lo:=1541810632) (mid:=1541820700) (hi:=1541830814) (u:=10068) (v:=10114) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855646720=1541815681 :=
  positive_midpoint (a:=35855523840) (b:=35855646720) (c:=35855769600) (lo:=1541810632) (mid:=1541815681) (hi:=1541820700) (u:=5049) (v:=5019) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35855892480=1541825753 :=
  positive_midpoint (a:=35855769600) (b:=35855892480) (c:=35856015360) (lo:=1541820700) (mid:=1541825753) (hi:=1541830814) (u:=5053) (v:=5061) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856384000=1541846057 :=
  positive_midpoint (a:=35856015360) (b:=35856384000) (c:=35856875520) (lo:=1541830814) (mid:=1541846057) (hi:=1541866288) (u:=15243) (v:=20231) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856261120=1541840927 :=
  positive_midpoint (a:=35856015360) (b:=35856261120) (c:=35856384000) (lo:=1541830814) (mid:=1541840927) (hi:=1541846057) (u:=10113) (v:=5130) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856138240=1541835953 :=
  positive_midpoint (a:=35856015360) (b:=35856138240) (c:=35856261120) (lo:=1541830814) (mid:=1541835953) (hi:=1541840927) (u:=5139) (v:=4974) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856302283=1541842614 :=
  positive_midpoint (a:=35856261120) (b:=35856302283) (c:=35856384000) (lo:=1541840927) (mid:=1541842614) (hi:=1541846057) (u:=1687) (v:=3443) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856629760=1541856187 :=
  positive_midpoint (a:=35856384000) (b:=35856629760) (c:=35856875520) (lo:=1541846057) (mid:=1541856187) (hi:=1541866288) (u:=10130) (v:=10101) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856506880=1541851054 :=
  positive_midpoint (a:=35856384000) (b:=35856506880) (c:=35856629760) (lo:=1541846057) (mid:=1541851054) (hi:=1541856187) (u:=4997) (v:=5133) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856752640=1541861245 :=
  positive_midpoint (a:=35856629760) (b:=35856752640) (c:=35856875520) (lo:=1541856187) (mid:=1541861245) (hi:=1541866288) (u:=5058) (v:=5043) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857735680=1541901738 :=
  positive_midpoint (a:=35856875520) (b:=35857735680) (c:=35858595840) (lo:=1541866288) (mid:=1541901738) (hi:=1541937231) (u:=35450) (v:=35493) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857367040=1541886591 :=
  positive_midpoint (a:=35856875520) (b:=35857367040) (c:=35857735680) (lo:=1541866288) (mid:=1541886591) (hi:=1541901738) (u:=20303) (v:=15147) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857121280=1541876404 :=
  positive_midpoint (a:=35856875520) (b:=35857121280) (c:=35857367040) (lo:=1541866288) (mid:=1541876404) (hi:=1541886591) (u:=10116) (v:=10187) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35856998400=1541871378 :=
  positive_midpoint (a:=35856875520) (b:=35856998400) (c:=35857121280) (lo:=1541866288) (mid:=1541871378) (hi:=1541876404) (u:=5090) (v:=5026) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857244160=1541881531 :=
  positive_midpoint (a:=35857121280) (b:=35857244160) (c:=35857367040) (lo:=1541876404) (mid:=1541881531) (hi:=1541886591) (u:=5127) (v:=5060) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857588004=1541895658 :=
  positive_midpoint (a:=35857367040) (b:=35857588004) (c:=35857735680) (lo:=1541886591) (mid:=1541895658) (hi:=1541901738) (u:=9067) (v:=6080) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857489920=1541891617 :=
  positive_midpoint (a:=35857367040) (b:=35857489920) (c:=35857588004) (lo:=1541886591) (mid:=1541891617) (hi:=1541895658) (u:=5026) (v:=4041) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857612800=1541896700 :=
  positive_midpoint (a:=35857588004) (b:=35857612800) (c:=35857735680) (lo:=1541895658) (mid:=1541896700) (hi:=1541901738) (u:=1042) (v:=5038) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35858104320=1541916921 :=
  positive_midpoint (a:=35857735680) (b:=35858104320) (c:=35858595840) (lo:=1541901738) (mid:=1541916921) (hi:=1541937231) (u:=15183) (v:=20310) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857858560=1541906773 :=
  positive_midpoint (a:=35857735680) (b:=35857858560) (c:=35858104320) (lo:=1541901738) (mid:=1541906773) (hi:=1541916921) (u:=5035) (v:=10148) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857845159=1541906226 :=
  positive_midpoint (a:=35857735680) (b:=35857845159) (c:=35857858560) (lo:=1541901738) (mid:=1541906226) (hi:=1541906773) (u:=4488) (v:=547) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35857981440=1541911902 :=
  positive_midpoint (a:=35857858560) (b:=35857981440) (c:=35858104320) (lo:=1541906773) (mid:=1541911902) (hi:=1541916921) (u:=5129) (v:=5019) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35858350080=1541927083 :=
  positive_midpoint (a:=35858104320) (b:=35858350080) (c:=35858595840) (lo:=1541916921) (mid:=1541927083) (hi:=1541937231) (u:=10162) (v:=10148) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35858227200=1541921977 :=
  positive_midpoint (a:=35858104320) (b:=35858227200) (c:=35858350080) (lo:=1541916921) (mid:=1541921977) (hi:=1541927083) (u:=5056) (v:=5106) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35858472960=1541932155 :=
  positive_midpoint (a:=35858350080) (b:=35858472960) (c:=35858595840) (lo:=1541927083) (mid:=1541932155) (hi:=1541937231) (u:=5072) (v:=5076) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank278917FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35852959841:ℕ).primeCounting=1541705110 := c780 h0 h1
theorem rank278911FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35853731118:ℕ).primeCounting=1541736831 := c787 h0 h1
theorem rank278909FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35853988218:ℕ).primeCounting=1541747329 := c790 h0 h1
theorem rank278903FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35854759540:ℕ).primeCounting=1541779100 := c797 h0 h1
theorem rank278891FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35856302282:ℕ).primeCounting=1541842614 := c811 h0 h1
theorem rank278881FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35857588003:ℕ).primeCounting=1541895658 := c822 h0 h1
theorem rank278879FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35857845158:ℕ).primeCounting=1541906226 := c825 h0 h1
end ConfirmedCensus35763118080To36266434560
