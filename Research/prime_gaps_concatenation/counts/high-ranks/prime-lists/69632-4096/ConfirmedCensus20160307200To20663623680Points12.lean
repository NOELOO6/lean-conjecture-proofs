module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c800 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238827520=892273541 :=
  positive_midpoint (a:=20235632640) (b:=20238827520) (c:=20241899520) (lo:=892139045) (mid:=892273541) (hi:=892402972) (u:=134496) (v:=129431) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237230080=892206214 :=
  positive_midpoint (a:=20235632640) (b:=20237230080) (c:=20238827520) (lo:=892139045) (mid:=892206214) (hi:=892273541) (u:=67169) (v:=67327) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236492800=892175198 :=
  positive_midpoint (a:=20235632640) (b:=20236492800) (c:=20237230080) (lo:=892139045) (mid:=892175198) (hi:=892206214) (u:=36153) (v:=31016) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236074040=892157490 :=
  positive_midpoint (a:=20235632640) (b:=20236074040) (c:=20236492800) (lo:=892139045) (mid:=892157490) (hi:=892175198) (u:=18445) (v:=17708) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20235878400=892149259 :=
  positive_midpoint (a:=20235632640) (b:=20235878400) (c:=20236074040) (lo:=892139045) (mid:=892149259) (hi:=892157490) (u:=10214) (v:=8231) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20235755520=892144151 :=
  positive_midpoint (a:=20235632640) (b:=20235755520) (c:=20235878400) (lo:=892139045) (mid:=892144151) (hi:=892149259) (u:=5106) (v:=5108) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236001280=892154463 :=
  positive_midpoint (a:=20235878400) (b:=20236001280) (c:=20236074040) (lo:=892149259) (mid:=892154463) (hi:=892157490) (u:=5204) (v:=3027) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236247040=892164816 :=
  positive_midpoint (a:=20236074040) (b:=20236247040) (c:=20236492800) (lo:=892157490) (mid:=892164816) (hi:=892175198) (u:=7326) (v:=10382) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236124160=892159610 :=
  positive_midpoint (a:=20236074040) (b:=20236124160) (c:=20236247040) (lo:=892157490) (mid:=892159610) (hi:=892164816) (u:=2120) (v:=5206) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236369920=892169975 :=
  positive_midpoint (a:=20236247040) (b:=20236369920) (c:=20236492800) (lo:=892164816) (mid:=892169975) (hi:=892175198) (u:=5159) (v:=5223) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236893071=892192037 :=
  positive_midpoint (a:=20236492800) (b:=20236893071) (c:=20237230080) (lo:=892175198) (mid:=892192037) (hi:=892206214) (u:=16839) (v:=14177) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236738560=892185524 :=
  positive_midpoint (a:=20236492800) (b:=20236738560) (c:=20236893071) (lo:=892175198) (mid:=892185524) (hi:=892192037) (u:=10326) (v:=6513) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236615680=892180398 :=
  positive_midpoint (a:=20236492800) (b:=20236615680) (c:=20236738560) (lo:=892175198) (mid:=892180398) (hi:=892185524) (u:=5200) (v:=5126) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236861440=892190702 :=
  positive_midpoint (a:=20236738560) (b:=20236861440) (c:=20236893071) (lo:=892185524) (mid:=892190702) (hi:=892192037) (u:=5178) (v:=1335) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237107200=892201043 :=
  positive_midpoint (a:=20236893071) (b:=20237107200) (c:=20237230080) (lo:=892192037) (mid:=892201043) (hi:=892206214) (u:=9006) (v:=5171) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20236984320=892195823 :=
  positive_midpoint (a:=20236893071) (b:=20236984320) (c:=20237107200) (lo:=892192037) (mid:=892195823) (hi:=892201043) (u:=3786) (v:=5220) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237138793=892202383 :=
  positive_midpoint (a:=20237107200) (b:=20237138793) (c:=20237230080) (lo:=892201043) (mid:=892202383) (hi:=892206214) (u:=1340) (v:=3831) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238090240=892242417 :=
  positive_midpoint (a:=20237230080) (b:=20238090240) (c:=20238827520) (lo:=892206214) (mid:=892242417) (hi:=892273541) (u:=36203) (v:=31124) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237630255=892223010 :=
  positive_midpoint (a:=20237230080) (b:=20237630255) (c:=20238090240) (lo:=892206214) (mid:=892223010) (hi:=892242417) (u:=16796) (v:=19407) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237475840=892216575 :=
  positive_midpoint (a:=20237230080) (b:=20237475840) (c:=20237630255) (lo:=892206214) (mid:=892216575) (hi:=892223010) (u:=10361) (v:=6435) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237352960=892211319 :=
  positive_midpoint (a:=20237230080) (b:=20237352960) (c:=20237475840) (lo:=892206214) (mid:=892211319) (hi:=892216575) (u:=5105) (v:=5256) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237598720=892221657 :=
  positive_midpoint (a:=20237475840) (b:=20237598720) (c:=20237630255) (lo:=892216575) (mid:=892221657) (hi:=892223010) (u:=5082) (v:=1353) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237844480=892232072 :=
  positive_midpoint (a:=20237630255) (b:=20237844480) (c:=20238090240) (lo:=892223010) (mid:=892232072) (hi:=892242417) (u:=9062) (v:=10345) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237721600=892226861 :=
  positive_midpoint (a:=20237630255) (b:=20237721600) (c:=20237844480) (lo:=892223010) (mid:=892226861) (hi:=892232072) (u:=3851) (v:=5211) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20237967360=892237276 :=
  positive_midpoint (a:=20237844480) (b:=20237967360) (c:=20238090240) (lo:=892232072) (mid:=892237276) (hi:=892242417) (u:=5204) (v:=5141) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238531331=892261097 :=
  positive_midpoint (a:=20238090240) (b:=20238531331) (c:=20238827520) (lo:=892242417) (mid:=892261097) (hi:=892273541) (u:=18680) (v:=12444) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238336000=892252834 :=
  positive_midpoint (a:=20238090240) (b:=20238336000) (c:=20238531331) (lo:=892242417) (mid:=892252834) (hi:=892261097) (u:=10417) (v:=8263) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238213120=892247645 :=
  positive_midpoint (a:=20238090240) (b:=20238213120) (c:=20238336000) (lo:=892242417) (mid:=892247645) (hi:=892252834) (u:=5228) (v:=5189) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238458880=892258075 :=
  positive_midpoint (a:=20238336000) (b:=20238458880) (c:=20238531331) (lo:=892252834) (mid:=892258075) (hi:=892261097) (u:=5241) (v:=3022) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238704640=892268450 :=
  positive_midpoint (a:=20238531331) (b:=20238704640) (c:=20238827520) (lo:=892261097) (mid:=892268450) (hi:=892273541) (u:=7353) (v:=5091) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238581760=892263224 :=
  positive_midpoint (a:=20238531331) (b:=20238581760) (c:=20238704640) (lo:=892261097) (mid:=892263224) (hi:=892268450) (u:=2127) (v:=5226) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238777093=892271482 :=
  positive_midpoint (a:=20238704640) (b:=20238777093) (c:=20238827520) (lo:=892268450) (mid:=892271482) (hi:=892273541) (u:=3032) (v:=2059) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240302080=892335381 :=
  positive_midpoint (a:=20238827520) (b:=20240302080) (c:=20241899520) (lo:=892273541) (mid:=892335381) (hi:=892402972) (u:=61840) (v:=67591) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239564800=892304530 :=
  positive_midpoint (a:=20238827520) (b:=20239564800) (c:=20240302080) (lo:=892273541) (mid:=892304530) (hi:=892335381) (u:=30989) (v:=30851) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239196160=892289022 :=
  positive_midpoint (a:=20238827520) (b:=20239196160) (c:=20239564800) (lo:=892273541) (mid:=892289022) (hi:=892304530) (u:=15481) (v:=15508) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239073280=892283838 :=
  positive_midpoint (a:=20238827520) (b:=20239073280) (c:=20239196160) (lo:=892273541) (mid:=892283838) (hi:=892289022) (u:=10297) (v:=5184) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20238950400=892278732 :=
  positive_midpoint (a:=20238827520) (b:=20238950400) (c:=20239073280) (lo:=892273541) (mid:=892278732) (hi:=892283838) (u:=5191) (v:=5106) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239104784=892285167 :=
  positive_midpoint (a:=20239073280) (b:=20239104784) (c:=20239196160) (lo:=892283838) (mid:=892285167) (hi:=892289022) (u:=1329) (v:=3855) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239441920=892299280 :=
  positive_midpoint (a:=20239196160) (b:=20239441920) (c:=20239564800) (lo:=892289022) (mid:=892299280) (hi:=892304530) (u:=10258) (v:=5250) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239319040=892294162 :=
  positive_midpoint (a:=20239196160) (b:=20239319040) (c:=20239441920) (lo:=892289022) (mid:=892294162) (hi:=892299280) (u:=5140) (v:=5118) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239514414=892302392 :=
  positive_midpoint (a:=20239441920) (b:=20239514414) (c:=20239564800) (lo:=892299280) (mid:=892302392) (hi:=892304530) (u:=3112) (v:=2138) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239933440=892320021 :=
  positive_midpoint (a:=20239564800) (b:=20239933440) (c:=20240302080) (lo:=892304530) (mid:=892320021) (hi:=892335381) (u:=15491) (v:=15360) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239760200=892312741 :=
  positive_midpoint (a:=20239564800) (b:=20239760200) (c:=20239933440) (lo:=892304530) (mid:=892312741) (hi:=892320021) (u:=8211) (v:=7280) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239687680=892309702 :=
  positive_midpoint (a:=20239564800) (b:=20239687680) (c:=20239760200) (lo:=892304530) (mid:=892309702) (hi:=892312741) (u:=5172) (v:=3039) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20239810560=892314875 :=
  positive_midpoint (a:=20239760200) (b:=20239810560) (c:=20239933440) (lo:=892312741) (mid:=892314875) (hi:=892320021) (u:=2134) (v:=5146) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240087923=892326452 :=
  positive_midpoint (a:=20239933440) (b:=20240087923) (c:=20240302080) (lo:=892320021) (mid:=892326452) (hi:=892335381) (u:=6431) (v:=8929) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240056320=892325153 :=
  positive_midpoint (a:=20239933440) (b:=20240056320) (c:=20240087923) (lo:=892320021) (mid:=892325153) (hi:=892326452) (u:=5132) (v:=1299) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240179200=892330250 :=
  positive_midpoint (a:=20240087923) (b:=20240179200) (c:=20240302080) (lo:=892326452) (mid:=892330250) (hi:=892335381) (u:=3798) (v:=5131) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241162240=892371725 :=
  positive_midpoint (a:=20240302080) (b:=20241162240) (c:=20241899520) (lo:=892335381) (mid:=892371725) (hi:=892402972) (u:=36344) (v:=31247) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240793600=892356191 :=
  positive_midpoint (a:=20240302080) (b:=20240793600) (c:=20241162240) (lo:=892335381) (mid:=892356191) (hi:=892371725) (u:=20810) (v:=15534) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240547840=892345739 :=
  positive_midpoint (a:=20240302080) (b:=20240547840) (c:=20240793600) (lo:=892335381) (mid:=892345739) (hi:=892356191) (u:=10358) (v:=10452) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240424960=892340549 :=
  positive_midpoint (a:=20240302080) (b:=20240424960) (c:=20240547840) (lo:=892335381) (mid:=892340549) (hi:=892345739) (u:=5168) (v:=5190) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240670720=892350935 :=
  positive_midpoint (a:=20240547840) (b:=20240670720) (c:=20240793600) (lo:=892345739) (mid:=892350935) (hi:=892356191) (u:=5196) (v:=5256) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240916480=892361332 :=
  positive_midpoint (a:=20240793600) (b:=20240916480) (c:=20241162240) (lo:=892356191) (mid:=892361332) (hi:=892371725) (u:=5141) (v:=10393) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20240825340=892357470 :=
  positive_midpoint (a:=20240793600) (b:=20240825340) (c:=20240916480) (lo:=892356191) (mid:=892357470) (hi:=892361332) (u:=1279) (v:=3862) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241039360=892366472 :=
  positive_midpoint (a:=20240916480) (b:=20241039360) (c:=20241162240) (lo:=892361332) (mid:=892366472) (hi:=892371725) (u:=5140) (v:=5253) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241530880=892387352 :=
  positive_midpoint (a:=20241162240) (b:=20241530880) (c:=20241899520) (lo:=892371725) (mid:=892387352) (hi:=892402972) (u:=15627) (v:=15620) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241285120=892376944 :=
  positive_midpoint (a:=20241162240) (b:=20241285120) (c:=20241530880) (lo:=892371725) (mid:=892376944) (hi:=892387352) (u:=5219) (v:=10408) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241235040=892374809 :=
  positive_midpoint (a:=20241162240) (b:=20241235040) (c:=20241285120) (lo:=892371725) (mid:=892374809) (hi:=892376944) (u:=3084) (v:=2135) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241408000=892382141 :=
  positive_midpoint (a:=20241285120) (b:=20241408000) (c:=20241530880) (lo:=892376944) (mid:=892382141) (hi:=892387352) (u:=5197) (v:=5211) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241726701=892395667 :=
  positive_midpoint (a:=20241530880) (b:=20241726701) (c:=20241899520) (lo:=892387352) (mid:=892395667) (hi:=892402972) (u:=8315) (v:=7305) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241653760=892392546 :=
  positive_midpoint (a:=20241530880) (b:=20241653760) (c:=20241726701) (lo:=892387352) (mid:=892392546) (hi:=892395667) (u:=5194) (v:=3121) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241776640=892397772 :=
  positive_midpoint (a:=20241726701) (b:=20241776640) (c:=20241899520) (lo:=892395667) (mid:=892397772) (hi:=892402972) (u:=2105) (v:=5200) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank494167FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20236074039:ℕ).primeCounting=892157490 := c772 h0 h1
theorem rank494147FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20236893070:ℕ).primeCounting=892192037 := c780 h0 h1
theorem rank494141FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20237138792:ℕ).primeCounting=892202383 := c783 h0 h1
theorem rank494129FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20237630254:ℕ).primeCounting=892223010 := c788 h0 h1
theorem rank494107FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20238531330:ℕ).primeCounting=892261097 := c796 h0 h1
theorem rank494101FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20238777092:ℕ).primeCounting=892271482 := c799 h0 h1
theorem rank494093FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20239104783:ℕ).primeCounting=892285167 := c803 h0 h1
theorem rank494083FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20239514413:ℕ).primeCounting=892302392 := c807 h0 h1
theorem rank494077FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20239760199:ℕ).primeCounting=892312741 := c810 h0 h1
theorem rank494069FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20240087922:ℕ).primeCounting=892326452 := c814 h0 h1
theorem rank494051FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20240825339:ℕ).primeCounting=892357470 := c821 h0 h1
theorem rank494041FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20241235039:ℕ).primeCounting=892374809 := c825 h0 h1
theorem rank494029FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20241726700:ℕ).primeCounting=892395667 := c830 h0 h1
end ConfirmedCensus20160307200To20663623680
