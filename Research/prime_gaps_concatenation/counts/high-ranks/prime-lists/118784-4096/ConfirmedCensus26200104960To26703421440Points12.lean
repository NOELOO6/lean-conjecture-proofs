module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c800 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286735360=1145672483 :=
  positive_midpoint (a:=26283540480) (b:=26286735360) (c:=26290298880) (lo:=1145539093) (mid:=1145672483) (hi:=1145820830) (u:=133390) (v:=148347) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285015040=1145600486 :=
  positive_midpoint (a:=26283540480) (b:=26285015040) (c:=26286735360) (lo:=1145539093) (mid:=1145600486) (hi:=1145672483) (u:=61393) (v:=71997) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284277760=1145569636 :=
  positive_midpoint (a:=26283540480) (b:=26284277760) (c:=26285015040) (lo:=1145539093) (mid:=1145569636) (hi:=1145600486) (u:=30543) (v:=30850) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26283909120=1145554324 :=
  positive_midpoint (a:=26283540480) (b:=26283909120) (c:=26284277760) (lo:=1145539093) (mid:=1145554324) (hi:=1145569636) (u:=15231) (v:=15312) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26283786240=1145549183 :=
  positive_midpoint (a:=26283540480) (b:=26283786240) (c:=26283909120) (lo:=1145539093) (mid:=1145549183) (hi:=1145554324) (u:=10090) (v:=5141) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26283663360=1145544156 :=
  positive_midpoint (a:=26283540480) (b:=26283663360) (c:=26283786240) (lo:=1145539093) (mid:=1145544156) (hi:=1145549183) (u:=5063) (v:=5027) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26283902950=1145554066 :=
  positive_midpoint (a:=26283786240) (b:=26283902950) (c:=26283909120) (lo:=1145549183) (mid:=1145554066) (hi:=1145554324) (u:=4883) (v:=258) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284041119=1145559792 :=
  positive_midpoint (a:=26283909120) (b:=26284041119) (c:=26284277760) (lo:=1145554324) (mid:=1145559792) (hi:=1145569636) (u:=5468) (v:=9844) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284032000=1145559406 :=
  positive_midpoint (a:=26283909120) (b:=26284032000) (c:=26284041119) (lo:=1145554324) (mid:=1145559406) (hi:=1145559792) (u:=5082) (v:=386) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284154880=1145564481 :=
  positive_midpoint (a:=26284041119) (b:=26284154880) (c:=26284277760) (lo:=1145559792) (mid:=1145564481) (hi:=1145569636) (u:=4689) (v:=5155) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284646400=1145585088 :=
  positive_midpoint (a:=26284277760) (b:=26284646400) (c:=26285015040) (lo:=1145569636) (mid:=1145585088) (hi:=1145600486) (u:=15452) (v:=15398) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284455636=1145577154 :=
  positive_midpoint (a:=26284277760) (b:=26284455636) (c:=26284646400) (lo:=1145569636) (mid:=1145577154) (hi:=1145585088) (u:=7518) (v:=7934) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284400640=1145574821 :=
  positive_midpoint (a:=26284277760) (b:=26284400640) (c:=26284455636) (lo:=1145569636) (mid:=1145574821) (hi:=1145577154) (u:=5185) (v:=2333) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284523520=1145579953 :=
  positive_midpoint (a:=26284455636) (b:=26284523520) (c:=26284646400) (lo:=1145577154) (mid:=1145579953) (hi:=1145585088) (u:=2799) (v:=5135) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284870166=1145594403 :=
  positive_midpoint (a:=26284646400) (b:=26284870166) (c:=26285015040) (lo:=1145585088) (mid:=1145594403) (hi:=1145600486) (u:=9315) (v:=6083) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284769280=1145590174 :=
  positive_midpoint (a:=26284646400) (b:=26284769280) (c:=26284870166) (lo:=1145585088) (mid:=1145590174) (hi:=1145594403) (u:=5086) (v:=4229) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26284892160=1145595350 :=
  positive_midpoint (a:=26284870166) (b:=26284892160) (c:=26285015040) (lo:=1145594403) (mid:=1145595350) (hi:=1145600486) (u:=947) (v:=5136) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285875200=1145636494 :=
  positive_midpoint (a:=26285015040) (b:=26285875200) (c:=26286735360) (lo:=1145600486) (mid:=1145636494) (hi:=1145672483) (u:=36008) (v:=35989) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285383680=1145615937 :=
  positive_midpoint (a:=26285015040) (b:=26285383680) (c:=26285875200) (lo:=1145600486) (mid:=1145615937) (hi:=1145636494) (u:=15451) (v:=20557) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285260800=1145610757 :=
  positive_midpoint (a:=26285015040) (b:=26285260800) (c:=26285383680) (lo:=1145600486) (mid:=1145610757) (hi:=1145615937) (u:=10271) (v:=5180) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285137920=1145605648 :=
  positive_midpoint (a:=26285015040) (b:=26285137920) (c:=26285260800) (lo:=1145600486) (mid:=1145605648) (hi:=1145610757) (u:=5162) (v:=5109) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285284710=1145611754 :=
  positive_midpoint (a:=26285260800) (b:=26285284710) (c:=26285383680) (lo:=1145610757) (mid:=1145611754) (hi:=1145615937) (u:=997) (v:=4183) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285629440=1145626225 :=
  positive_midpoint (a:=26285383680) (b:=26285629440) (c:=26285875200) (lo:=1145615937) (mid:=1145626225) (hi:=1145636494) (u:=10288) (v:=10269) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285506560=1145621065 :=
  positive_midpoint (a:=26285383680) (b:=26285506560) (c:=26285629440) (lo:=1145615937) (mid:=1145621065) (hi:=1145626225) (u:=5128) (v:=5160) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285752320=1145631382 :=
  positive_midpoint (a:=26285629440) (b:=26285752320) (c:=26285875200) (lo:=1145626225) (mid:=1145631382) (hi:=1145636494) (u:=5157) (v:=5112) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286366720=1145657018 :=
  positive_midpoint (a:=26285875200) (b:=26286366720) (c:=26286735360) (lo:=1145636494) (mid:=1145657018) (hi:=1145672483) (u:=20524) (v:=15465) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286120960=1145646759 :=
  positive_midpoint (a:=26285875200) (b:=26286120960) (c:=26286366720) (lo:=1145636494) (mid:=1145646759) (hi:=1145657018) (u:=10265) (v:=10259) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26285998080=1145641652 :=
  positive_midpoint (a:=26285875200) (b:=26285998080) (c:=26286120960) (lo:=1145636494) (mid:=1145641652) (hi:=1145646759) (u:=5158) (v:=5107) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286243840=1145651943 :=
  positive_midpoint (a:=26286120960) (b:=26286243840) (c:=26286366720) (lo:=1145646759) (mid:=1145651943) (hi:=1145657018) (u:=5184) (v:=5075) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286528418=1145663777 :=
  positive_midpoint (a:=26286366720) (b:=26286528418) (c:=26286735360) (lo:=1145657018) (mid:=1145663777) (hi:=1145672483) (u:=6759) (v:=8706) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286489600=1145662137 :=
  positive_midpoint (a:=26286366720) (b:=26286489600) (c:=26286528418) (lo:=1145657018) (mid:=1145662137) (hi:=1145663777) (u:=5119) (v:=1640) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286612480=1145667295 :=
  positive_midpoint (a:=26286528418) (b:=26286612480) (c:=26286735360) (lo:=1145663777) (mid:=1145667295) (hi:=1145672483) (u:=3518) (v:=5188) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288578560=1145748985 :=
  positive_midpoint (a:=26286735360) (b:=26288578560) (c:=26290298880) (lo:=1145672483) (mid:=1145748985) (hi:=1145820830) (u:=76502) (v:=71845) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287595520=1145708188 :=
  positive_midpoint (a:=26286735360) (b:=26287595520) (c:=26288578560) (lo:=1145672483) (mid:=1145708188) (hi:=1145748985) (u:=35705) (v:=40797) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287104000=1145687766 :=
  positive_midpoint (a:=26286735360) (b:=26287104000) (c:=26287595520) (lo:=1145672483) (mid:=1145687766) (hi:=1145708188) (u:=15283) (v:=20422) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286943013=1145681109 :=
  positive_midpoint (a:=26286735360) (b:=26286943013) (c:=26287104000) (lo:=1145672483) (mid:=1145681109) (hi:=1145687766) (u:=8626) (v:=6657) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286858240=1145677600 :=
  positive_midpoint (a:=26286735360) (b:=26286858240) (c:=26286943013) (lo:=1145672483) (mid:=1145677600) (hi:=1145681109) (u:=5117) (v:=3509) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26286981120=1145682698 :=
  positive_midpoint (a:=26286943013) (b:=26286981120) (c:=26287104000) (lo:=1145681109) (mid:=1145682698) (hi:=1145687766) (u:=1589) (v:=5068) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287349760=1145697972 :=
  positive_midpoint (a:=26287104000) (b:=26287349760) (c:=26287595520) (lo:=1145687766) (mid:=1145697972) (hi:=1145708188) (u:=10206) (v:=10216) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287226880=1145692848 :=
  positive_midpoint (a:=26287104000) (b:=26287226880) (c:=26287349760) (lo:=1145687766) (mid:=1145692848) (hi:=1145697972) (u:=5082) (v:=5124) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287472640=1145703155 :=
  positive_midpoint (a:=26287349760) (b:=26287472640) (c:=26287595520) (lo:=1145697972) (mid:=1145703155) (hi:=1145708188) (u:=5183) (v:=5033) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288087040=1145728724 :=
  positive_midpoint (a:=26287595520) (b:=26288087040) (c:=26288578560) (lo:=1145708188) (mid:=1145728724) (hi:=1145748985) (u:=20536) (v:=20261) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287841280=1145718477 :=
  positive_midpoint (a:=26287595520) (b:=26287841280) (c:=26288087040) (lo:=1145708188) (mid:=1145718477) (hi:=1145728724) (u:=10289) (v:=10247) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287718400=1145713306 :=
  positive_midpoint (a:=26287595520) (b:=26287718400) (c:=26287841280) (lo:=1145708188) (mid:=1145713306) (hi:=1145718477) (u:=5118) (v:=5171) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26287964160=1145723625 :=
  positive_midpoint (a:=26287841280) (b:=26287964160) (c:=26288087040) (lo:=1145718477) (mid:=1145723625) (hi:=1145728724) (u:=5148) (v:=5099) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288332800=1145738826 :=
  positive_midpoint (a:=26288087040) (b:=26288332800) (c:=26288578560) (lo:=1145728724) (mid:=1145738826) (hi:=1145748985) (u:=10102) (v:=10159) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288209920=1145733736 :=
  positive_midpoint (a:=26288087040) (b:=26288209920) (c:=26288332800) (lo:=1145728724) (mid:=1145733736) (hi:=1145738826) (u:=5012) (v:=5090) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288455680=1145743906 :=
  positive_midpoint (a:=26288332800) (b:=26288455680) (c:=26288578560) (lo:=1145738826) (mid:=1145743906) (hi:=1145748985) (u:=5080) (v:=5079) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289438720=1145784857 :=
  positive_midpoint (a:=26288578560) (b:=26289438720) (c:=26290298880) (lo:=1145748985) (mid:=1145784857) (hi:=1145820830) (u:=35872) (v:=35973) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289070080=1145769504 :=
  positive_midpoint (a:=26288578560) (b:=26289070080) (c:=26289438720) (lo:=1145748985) (mid:=1145769504) (hi:=1145784857) (u:=20519) (v:=15353) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288824320=1145759291 :=
  positive_midpoint (a:=26288578560) (b:=26288824320) (c:=26289070080) (lo:=1145748985) (mid:=1145759291) (hi:=1145769504) (u:=10306) (v:=10213) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288701440=1145754102 :=
  positive_midpoint (a:=26288578560) (b:=26288701440) (c:=26288824320) (lo:=1145748985) (mid:=1145754102) (hi:=1145759291) (u:=5117) (v:=5189) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26288947200=1145764405 :=
  positive_midpoint (a:=26288824320) (b:=26288947200) (c:=26289070080) (lo:=1145759291) (mid:=1145764405) (hi:=1145769504) (u:=5114) (v:=5099) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289292635=1145778748 :=
  positive_midpoint (a:=26289070080) (b:=26289292635) (c:=26289438720) (lo:=1145769504) (mid:=1145778748) (hi:=1145784857) (u:=9244) (v:=6109) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289192960=1145774613 :=
  positive_midpoint (a:=26289070080) (b:=26289192960) (c:=26289292635) (lo:=1145769504) (mid:=1145774613) (hi:=1145778748) (u:=5109) (v:=4135) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289315840=1145779717 :=
  positive_midpoint (a:=26289292635) (b:=26289315840) (c:=26289438720) (lo:=1145778748) (mid:=1145779717) (hi:=1145784857) (u:=969) (v:=5140) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289807360=1145800188 :=
  positive_midpoint (a:=26289438720) (b:=26289807360) (c:=26290298880) (lo:=1145784857) (mid:=1145800188) (hi:=1145820830) (u:=15331) (v:=20642) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289684480=1145795065 :=
  positive_midpoint (a:=26289438720) (b:=26289684480) (c:=26289807360) (lo:=1145784857) (mid:=1145795065) (hi:=1145800188) (u:=10208) (v:=5123) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289561600=1145789968 :=
  positive_midpoint (a:=26289438720) (b:=26289561600) (c:=26289684480) (lo:=1145784857) (mid:=1145789968) (hi:=1145795065) (u:=5111) (v:=5097) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289707317=1145796001 :=
  positive_midpoint (a:=26289684480) (b:=26289707317) (c:=26289807360) (lo:=1145795065) (mid:=1145796001) (hi:=1145800188) (u:=936) (v:=4187) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26290053120=1145810464 :=
  positive_midpoint (a:=26289807360) (b:=26290053120) (c:=26290298880) (lo:=1145800188) (mid:=1145810464) (hi:=1145820830) (u:=10276) (v:=10366) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26289930240=1145805350 :=
  positive_midpoint (a:=26289807360) (b:=26289930240) (c:=26290053120) (lo:=1145800188) (mid:=1145805350) (hi:=1145810464) (u:=5162) (v:=5114) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26290176000=1145815632 :=
  positive_midpoint (a:=26290053120) (b:=26290176000) (c:=26290298880) (lo:=1145810464) (mid:=1145815632) (hi:=1145820830) (u:=5168) (v:=5198) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank380461FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26283902949:ℕ).primeCounting=1145554066 := c771 h0 h1
theorem rank380459FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26284041118:ℕ).primeCounting=1145559792 := c774 h0 h1
theorem rank380453FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26284455635:ℕ).primeCounting=1145577154 := c778 h0 h1
theorem rank380447FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26284870165:ℕ).primeCounting=1145594403 := c782 h0 h1
theorem rank380441FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26285284709:ℕ).primeCounting=1145611754 := c787 h0 h1
theorem rank380423FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26286528417:ℕ).primeCounting=1145663777 := c798 h0 h1
theorem rank380417FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26286943012:ℕ).primeCounting=1145681109 := c802 h0 h1
theorem rank380383FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26289292634:ℕ).primeCounting=1145778748 := c822 h0 h1
theorem rank380377FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26289707316:ℕ).primeCounting=1145796001 := c827 h0 h1
end ConfirmedCensus26200104960To26703421440
