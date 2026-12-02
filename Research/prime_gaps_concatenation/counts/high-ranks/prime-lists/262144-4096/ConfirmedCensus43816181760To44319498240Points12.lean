module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c800 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910799360=1871842749 :=
  positive_midpoint (a:=43906990080) (b:=43910799360) (c:=43914485760) (lo:=1871687145) (mid:=1871842749) (hi:=1871993179) (u:=155604) (v:=150430) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908956160=1871767645 :=
  positive_midpoint (a:=43906990080) (b:=43908956160) (c:=43910799360) (lo:=1871687145) (mid:=1871767645) (hi:=1871842749) (u:=80500) (v:=75104) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907973120=1871727443 :=
  positive_midpoint (a:=43906990080) (b:=43907973120) (c:=43908956160) (lo:=1871687145) (mid:=1871727443) (hi:=1871767645) (u:=40298) (v:=40202) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907481600=1871707285 :=
  positive_midpoint (a:=43906990080) (b:=43907481600) (c:=43907973120) (lo:=1871687145) (mid:=1871707285) (hi:=1871727443) (u:=20140) (v:=20158) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907235840=1871697180 :=
  positive_midpoint (a:=43906990080) (b:=43907235840) (c:=43907481600) (lo:=1871687145) (mid:=1871697180) (hi:=1871707285) (u:=10035) (v:=10105) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907112960=1871692229 :=
  positive_midpoint (a:=43906990080) (b:=43907112960) (c:=43907235840) (lo:=1871687145) (mid:=1871692229) (hi:=1871697180) (u:=5084) (v:=4951) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907358720=1871702263 :=
  positive_midpoint (a:=43907235840) (b:=43907358720) (c:=43907481600) (lo:=1871697180) (mid:=1871702263) (hi:=1871707285) (u:=5083) (v:=5022) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907727360=1871717334 :=
  positive_midpoint (a:=43907481600) (b:=43907727360) (c:=43907973120) (lo:=1871707285) (mid:=1871717334) (hi:=1871727443) (u:=10049) (v:=10109) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907604480=1871712259 :=
  positive_midpoint (a:=43907481600) (b:=43907604480) (c:=43907727360) (lo:=1871707285) (mid:=1871712259) (hi:=1871717334) (u:=4974) (v:=5075) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43907850240=1871722390 :=
  positive_midpoint (a:=43907727360) (b:=43907850240) (c:=43907973120) (lo:=1871717334) (mid:=1871722390) (hi:=1871727443) (u:=5056) (v:=5053) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908464640=1871747544 :=
  positive_midpoint (a:=43907973120) (b:=43908464640) (c:=43908956160) (lo:=1871727443) (mid:=1871747544) (hi:=1871767645) (u:=20101) (v:=20101) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908218880=1871737474 :=
  positive_midpoint (a:=43907973120) (b:=43908218880) (c:=43908464640) (lo:=1871727443) (mid:=1871737474) (hi:=1871747544) (u:=10031) (v:=10070) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908096000=1871732478 :=
  positive_midpoint (a:=43907973120) (b:=43908096000) (c:=43908218880) (lo:=1871727443) (mid:=1871732478) (hi:=1871737474) (u:=5035) (v:=4996) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908341760=1871742508 :=
  positive_midpoint (a:=43908218880) (b:=43908341760) (c:=43908464640) (lo:=1871737474) (mid:=1871742508) (hi:=1871747544) (u:=5034) (v:=5036) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908710400=1871757590 :=
  positive_midpoint (a:=43908464640) (b:=43908710400) (c:=43908956160) (lo:=1871747544) (mid:=1871757590) (hi:=1871767645) (u:=10046) (v:=10055) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908587520=1871752591 :=
  positive_midpoint (a:=43908464640) (b:=43908587520) (c:=43908710400) (lo:=1871747544) (mid:=1871752591) (hi:=1871757590) (u:=5047) (v:=4999) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43908833280=1871762583 :=
  positive_midpoint (a:=43908710400) (b:=43908833280) (c:=43908956160) (lo:=1871757590) (mid:=1871762583) (hi:=1871767645) (u:=4993) (v:=5062) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909816320=1871802587 :=
  positive_midpoint (a:=43908956160) (b:=43909816320) (c:=43910799360) (lo:=1871767645) (mid:=1871802587) (hi:=1871842749) (u:=34942) (v:=40162) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909324800=1871782669 :=
  positive_midpoint (a:=43908956160) (b:=43909324800) (c:=43909816320) (lo:=1871767645) (mid:=1871782669) (hi:=1871802587) (u:=15024) (v:=19918) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909143201=1871775275 :=
  positive_midpoint (a:=43908956160) (b:=43909143201) (c:=43909324800) (lo:=1871767645) (mid:=1871775275) (hi:=1871782669) (u:=7630) (v:=7394) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909079040=1871772615 :=
  positive_midpoint (a:=43908956160) (b:=43909079040) (c:=43909143201) (lo:=1871767645) (mid:=1871772615) (hi:=1871775275) (u:=4970) (v:=2660) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909201920=1871777684 :=
  positive_midpoint (a:=43909143201) (b:=43909201920) (c:=43909324800) (lo:=1871775275) (mid:=1871777684) (hi:=1871782669) (u:=2409) (v:=4985) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909570560=1871792738 :=
  positive_midpoint (a:=43909324800) (b:=43909570560) (c:=43909816320) (lo:=1871782669) (mid:=1871792738) (hi:=1871802587) (u:=10069) (v:=9849) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909447680=1871787694 :=
  positive_midpoint (a:=43909324800) (b:=43909447680) (c:=43909570560) (lo:=1871782669) (mid:=1871787694) (hi:=1871792738) (u:=5025) (v:=5044) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909693440=1871797684 :=
  positive_midpoint (a:=43909570560) (b:=43909693440) (c:=43909816320) (lo:=1871792738) (mid:=1871797684) (hi:=1871802587) (u:=4946) (v:=4903) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910307840=1871822673 :=
  positive_midpoint (a:=43909816320) (b:=43910307840) (c:=43910799360) (lo:=1871802587) (mid:=1871822673) (hi:=1871842749) (u:=20086) (v:=20076) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910062080=1871812655 :=
  positive_midpoint (a:=43909816320) (b:=43910062080) (c:=43910307840) (lo:=1871802587) (mid:=1871812655) (hi:=1871822673) (u:=10068) (v:=10018) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43909939200=1871807655 :=
  positive_midpoint (a:=43909816320) (b:=43909939200) (c:=43910062080) (lo:=1871802587) (mid:=1871807655) (hi:=1871812655) (u:=5068) (v:=5000) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910184960=1871817686 :=
  positive_midpoint (a:=43910062080) (b:=43910184960) (c:=43910307840) (lo:=1871812655) (mid:=1871817686) (hi:=1871822673) (u:=5031) (v:=4987) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910553600=1871832722 :=
  positive_midpoint (a:=43910307840) (b:=43910553600) (c:=43910799360) (lo:=1871822673) (mid:=1871832722) (hi:=1871842749) (u:=10049) (v:=10027) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910430720=1871827719 :=
  positive_midpoint (a:=43910307840) (b:=43910430720) (c:=43910553600) (lo:=1871822673) (mid:=1871827719) (hi:=1871832722) (u:=5046) (v:=5003) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910676480=1871837725 :=
  positive_midpoint (a:=43910553600) (b:=43910676480) (c:=43910799360) (lo:=1871832722) (mid:=1871837725) (hi:=1871842749) (u:=5003) (v:=5024) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912642560=1871918027 :=
  positive_midpoint (a:=43910799360) (b:=43912642560) (c:=43914485760) (lo:=1871842749) (mid:=1871918027) (hi:=1871993179) (u:=75278) (v:=75152) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911782400=1871882869 :=
  positive_midpoint (a:=43910799360) (b:=43911782400) (c:=43912642560) (lo:=1871842749) (mid:=1871882869) (hi:=1871918027) (u:=40120) (v:=35158) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911290880=1871862684 :=
  positive_midpoint (a:=43910799360) (b:=43911290880) (c:=43911782400) (lo:=1871842749) (mid:=1871862684) (hi:=1871882869) (u:=19935) (v:=20185) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911045120=1871852709 :=
  positive_midpoint (a:=43910799360) (b:=43911045120) (c:=43911290880) (lo:=1871842749) (mid:=1871852709) (hi:=1871862684) (u:=9960) (v:=9975) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43910922240=1871847718 :=
  positive_midpoint (a:=43910799360) (b:=43910922240) (c:=43911045120) (lo:=1871842749) (mid:=1871847718) (hi:=1871852709) (u:=4969) (v:=4991) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911168000=1871857697 :=
  positive_midpoint (a:=43911045120) (b:=43911168000) (c:=43911290880) (lo:=1871852709) (mid:=1871857697) (hi:=1871862684) (u:=4988) (v:=4987) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911536640=1871872777 :=
  positive_midpoint (a:=43911290880) (b:=43911536640) (c:=43911782400) (lo:=1871862684) (mid:=1871872777) (hi:=1871882869) (u:=10093) (v:=10092) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911413760=1871867711 :=
  positive_midpoint (a:=43911290880) (b:=43911413760) (c:=43911536640) (lo:=1871862684) (mid:=1871867711) (hi:=1871872777) (u:=5027) (v:=5066) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911659520=1871877778 :=
  positive_midpoint (a:=43911536640) (b:=43911659520) (c:=43911782400) (lo:=1871872777) (mid:=1871877778) (hi:=1871882869) (u:=5001) (v:=5091) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912151040=1871897975 :=
  positive_midpoint (a:=43911782400) (b:=43912151040) (c:=43912642560) (lo:=1871882869) (mid:=1871897975) (hi:=1871918027) (u:=15106) (v:=20052) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911905280=1871887837 :=
  positive_midpoint (a:=43911782400) (b:=43911905280) (c:=43912151040) (lo:=1871882869) (mid:=1871887837) (hi:=1871897975) (u:=4968) (v:=10138) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43911842585=1871885300 :=
  positive_midpoint (a:=43911782400) (b:=43911842585) (c:=43911905280) (lo:=1871882869) (mid:=1871885300) (hi:=1871887837) (u:=2431) (v:=2537) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912028160=1871892902 :=
  positive_midpoint (a:=43911905280) (b:=43912028160) (c:=43912151040) (lo:=1871887837) (mid:=1871892902) (hi:=1871897975) (u:=5065) (v:=5073) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912396800=1871907995 :=
  positive_midpoint (a:=43912151040) (b:=43912396800) (c:=43912642560) (lo:=1871897975) (mid:=1871907995) (hi:=1871918027) (u:=10020) (v:=10032) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912273920=1871903059 :=
  positive_midpoint (a:=43912151040) (b:=43912273920) (c:=43912396800) (lo:=1871897975) (mid:=1871903059) (hi:=1871907995) (u:=5084) (v:=4936) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912519680=1871913000 :=
  positive_midpoint (a:=43912396800) (b:=43912519680) (c:=43912642560) (lo:=1871907995) (mid:=1871913000) (hi:=1871918027) (u:=5005) (v:=5027) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913625600=1871958000 :=
  positive_midpoint (a:=43912642560) (b:=43913625600) (c:=43914485760) (lo:=1871918027) (mid:=1871958000) (hi:=1871993179) (u:=39973) (v:=35179) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913134080=1871938013 :=
  positive_midpoint (a:=43912642560) (b:=43913134080) (c:=43913625600) (lo:=1871918027) (mid:=1871938013) (hi:=1871958000) (u:=19986) (v:=19987) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912888320=1871928049 :=
  positive_midpoint (a:=43912642560) (b:=43912888320) (c:=43913134080) (lo:=1871918027) (mid:=1871928049) (hi:=1871938013) (u:=10022) (v:=9964) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43912765440=1871922950 :=
  positive_midpoint (a:=43912642560) (b:=43912765440) (c:=43912888320) (lo:=1871918027) (mid:=1871922950) (hi:=1871928049) (u:=4923) (v:=5099) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913011200=1871933059 :=
  positive_midpoint (a:=43912888320) (b:=43913011200) (c:=43913134080) (lo:=1871928049) (mid:=1871933059) (hi:=1871938013) (u:=5010) (v:=4954) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913379840=1871948028 :=
  positive_midpoint (a:=43913134080) (b:=43913379840) (c:=43913625600) (lo:=1871938013) (mid:=1871948028) (hi:=1871958000) (u:=10015) (v:=9972) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913256960=1871943047 :=
  positive_midpoint (a:=43913134080) (b:=43913256960) (c:=43913379840) (lo:=1871938013) (mid:=1871943047) (hi:=1871948028) (u:=5034) (v:=4981) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913502720=1871953035 :=
  positive_midpoint (a:=43913379840) (b:=43913502720) (c:=43913625600) (lo:=1871948028) (mid:=1871953035) (hi:=1871958000) (u:=5007) (v:=4965) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913994240=1871973056 :=
  positive_midpoint (a:=43913625600) (b:=43913994240) (c:=43914485760) (lo:=1871958000) (mid:=1871973056) (hi:=1871993179) (u:=15056) (v:=20123) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913770920=1871963916 :=
  positive_midpoint (a:=43913625600) (b:=43913770920) (c:=43913994240) (lo:=1871958000) (mid:=1871963916) (hi:=1871973056) (u:=5916) (v:=9140) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913748480=1871962974 :=
  positive_midpoint (a:=43913625600) (b:=43913748480) (c:=43913770920) (lo:=1871958000) (mid:=1871962974) (hi:=1871963916) (u:=4974) (v:=942) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43913871360=1871967998 :=
  positive_midpoint (a:=43913770920) (b:=43913871360) (c:=43913994240) (lo:=1871963916) (mid:=1871967998) (hi:=1871973056) (u:=4082) (v:=5058) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43914240000=1871983065 :=
  positive_midpoint (a:=43913994240) (b:=43914240000) (c:=43914485760) (lo:=1871973056) (mid:=1871983065) (hi:=1871993179) (u:=10009) (v:=10114) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43914117120=1871978078 :=
  positive_midpoint (a:=43913994240) (b:=43914117120) (c:=43914240000) (lo:=1871973056) (mid:=1871978078) (hi:=1871983065) (u:=5022) (v:=4987) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43914362880=1871988086 :=
  positive_midpoint (a:=43914240000) (b:=43914362880) (c:=43914485760) (lo:=1871983065) (mid:=1871988086) (hi:=1871993179) (u:=5021) (v:=5093) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank227743FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43909143200:ℕ).primeCounting=1871775275 := c786 h0 h1
theorem rank227729FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43911842584:ℕ).primeCounting=1871885300 := c809 h0 h1
theorem rank227719FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43913770919:ℕ).primeCounting=1871963916 := c826 h0 h1
end ConfirmedCensus43816181760To44319498240
