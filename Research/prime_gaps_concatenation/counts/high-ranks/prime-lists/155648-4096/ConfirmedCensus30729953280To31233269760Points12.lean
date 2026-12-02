module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c800 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818549760=1333919909 :=
  positive_midpoint (a:=30815026640) (b:=30818549760) (c:=30821990400) (lo:=1333773918) (mid:=1333919909) (hi:=1334062369) (u:=145991) (v:=142460) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816829440=1333848401 :=
  positive_midpoint (a:=30815026640) (b:=30816829440) (c:=30818549760) (lo:=1333773918) (mid:=1333848401) (hi:=1333919909) (u:=74483) (v:=71508) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815969280=1333812869 :=
  positive_midpoint (a:=30815026640) (b:=30815969280) (c:=30816829440) (lo:=1333773918) (mid:=1333812869) (hi:=1333848401) (u:=38951) (v:=35532) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815477760=1333792442 :=
  positive_midpoint (a:=30815026640) (b:=30815477760) (c:=30815969280) (lo:=1333773918) (mid:=1333792442) (hi:=1333812869) (u:=18524) (v:=20427) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815232000=1333782363 :=
  positive_midpoint (a:=30815026640) (b:=30815232000) (c:=30815477760) (lo:=1333773918) (mid:=1333782363) (hi:=1333792442) (u:=8445) (v:=10079) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815109120=1333777310 :=
  positive_midpoint (a:=30815026640) (b:=30815109120) (c:=30815232000) (lo:=1333773918) (mid:=1333777310) (hi:=1333782363) (u:=3392) (v:=5053) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815354880=1333787410 :=
  positive_midpoint (a:=30815232000) (b:=30815354880) (c:=30815477760) (lo:=1333782363) (mid:=1333787410) (hi:=1333792442) (u:=5047) (v:=5032) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815723520=1333802613 :=
  positive_midpoint (a:=30815477760) (b:=30815723520) (c:=30815969280) (lo:=1333792442) (mid:=1333802613) (hi:=1333812869) (u:=10171) (v:=10256) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815600640=1333797502 :=
  positive_midpoint (a:=30815477760) (b:=30815600640) (c:=30815723520) (lo:=1333792442) (mid:=1333797502) (hi:=1333802613) (u:=5060) (v:=5111) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815846400=1333807713 :=
  positive_midpoint (a:=30815723520) (b:=30815846400) (c:=30815969280) (lo:=1333802613) (mid:=1333807713) (hi:=1333812869) (u:=5100) (v:=5156) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816356090=1333828873 :=
  positive_midpoint (a:=30815969280) (b:=30816356090) (c:=30816829440) (lo:=1333812869) (mid:=1333828873) (hi:=1333848401) (u:=16004) (v:=19528) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816215040=1333823019 :=
  positive_midpoint (a:=30815969280) (b:=30816215040) (c:=30816356090) (lo:=1333812869) (mid:=1333823019) (hi:=1333828873) (u:=10150) (v:=5854) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816092160=1333817936 :=
  positive_midpoint (a:=30815969280) (b:=30816092160) (c:=30816215040) (lo:=1333812869) (mid:=1333817936) (hi:=1333823019) (u:=5067) (v:=5083) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816337920=1333828094 :=
  positive_midpoint (a:=30816215040) (b:=30816337920) (c:=30816356090) (lo:=1333823019) (mid:=1333828094) (hi:=1333828873) (u:=5075) (v:=779) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816583680=1333838250 :=
  positive_midpoint (a:=30816356090) (b:=30816583680) (c:=30816829440) (lo:=1333828873) (mid:=1333838250) (hi:=1333848401) (u:=9377) (v:=10151) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816460800=1333833155 :=
  positive_midpoint (a:=30816356090) (b:=30816460800) (c:=30816583680) (lo:=1333828873) (mid:=1333833155) (hi:=1333838250) (u:=4282) (v:=5095) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816706560=1333843338 :=
  positive_midpoint (a:=30816583680) (b:=30816706560) (c:=30816829440) (lo:=1333838250) (mid:=1333843338) (hi:=1333848401) (u:=5088) (v:=5063) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817566720=1333879139 :=
  positive_midpoint (a:=30816829440) (b:=30817566720) (c:=30818549760) (lo:=1333848401) (mid:=1333879139) (hi:=1333919909) (u:=30738) (v:=40770) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817198080=1333863736 :=
  positive_midpoint (a:=30816829440) (b:=30817198080) (c:=30817566720) (lo:=1333848401) (mid:=1333863736) (hi:=1333879139) (u:=15335) (v:=15403) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816952320=1333853527 :=
  positive_midpoint (a:=30816829440) (b:=30816952320) (c:=30817198080) (lo:=1333848401) (mid:=1333853527) (hi:=1333863736) (u:=5126) (v:=10209) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30816925889=1333852444 :=
  positive_midpoint (a:=30816829440) (b:=30816925889) (c:=30816952320) (lo:=1333848401) (mid:=1333852444) (hi:=1333853527) (u:=4043) (v:=1083) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817075200=1333858584 :=
  positive_midpoint (a:=30816952320) (b:=30817075200) (c:=30817198080) (lo:=1333853527) (mid:=1333858584) (hi:=1333863736) (u:=5057) (v:=5152) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817443840=1333873963 :=
  positive_midpoint (a:=30817198080) (b:=30817443840) (c:=30817566720) (lo:=1333863736) (mid:=1333873963) (hi:=1333879139) (u:=10227) (v:=5176) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817320960=1333868846 :=
  positive_midpoint (a:=30817198080) (b:=30817320960) (c:=30817443840) (lo:=1333863736) (mid:=1333868846) (hi:=1333873963) (u:=5110) (v:=5117) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817495709=1333876170 :=
  positive_midpoint (a:=30817443840) (b:=30817495709) (c:=30817566720) (lo:=1333873963) (mid:=1333876170) (hi:=1333879139) (u:=2207) (v:=2969) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818058240=1333899600 :=
  positive_midpoint (a:=30817566720) (b:=30818058240) (c:=30818549760) (lo:=1333879139) (mid:=1333899600) (hi:=1333919909) (u:=20461) (v:=20309) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817812480=1333889327 :=
  positive_midpoint (a:=30817566720) (b:=30817812480) (c:=30818058240) (lo:=1333879139) (mid:=1333889327) (hi:=1333899600) (u:=10188) (v:=10273) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817689600=1333884193 :=
  positive_midpoint (a:=30817566720) (b:=30817689600) (c:=30817812480) (lo:=1333879139) (mid:=1333884193) (hi:=1333889327) (u:=5054) (v:=5134) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30817935360=1333894443 :=
  positive_midpoint (a:=30817812480) (b:=30817935360) (c:=30818058240) (lo:=1333889327) (mid:=1333894443) (hi:=1333899600) (u:=5116) (v:=5157) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818304000=1333909731 :=
  positive_midpoint (a:=30818058240) (b:=30818304000) (c:=30818549760) (lo:=1333899600) (mid:=1333909731) (hi:=1333919909) (u:=10131) (v:=10178) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818181120=1333904622 :=
  positive_midpoint (a:=30818058240) (b:=30818181120) (c:=30818304000) (lo:=1333899600) (mid:=1333904622) (hi:=1333909731) (u:=5022) (v:=5109) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818426880=1333914821 :=
  positive_midpoint (a:=30818304000) (b:=30818426880) (c:=30818549760) (lo:=1333909731) (mid:=1333914821) (hi:=1333919909) (u:=5090) (v:=5088) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820270080=1333991144 :=
  positive_midpoint (a:=30818549760) (b:=30820270080) (c:=30821990400) (lo:=1333919909) (mid:=1333991144) (hi:=1334062369) (u:=71235) (v:=71225) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819409920=1333955703 :=
  positive_midpoint (a:=30818549760) (b:=30819409920) (c:=30820270080) (lo:=1333919909) (mid:=1333955703) (hi:=1333991144) (u:=35794) (v:=35441) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819041280=1333940450 :=
  positive_midpoint (a:=30818549760) (b:=30819041280) (c:=30819409920) (lo:=1333919909) (mid:=1333940450) (hi:=1333955703) (u:=20541) (v:=15253) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818795520=1333930130 :=
  positive_midpoint (a:=30818549760) (b:=30818795520) (c:=30819041280) (lo:=1333919909) (mid:=1333930130) (hi:=1333940450) (u:=10221) (v:=10320) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818672640=1333925038 :=
  positive_midpoint (a:=30818549760) (b:=30818672640) (c:=30818795520) (lo:=1333919909) (mid:=1333925038) (hi:=1333930130) (u:=5129) (v:=5092) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30818918400=1333935311 :=
  positive_midpoint (a:=30818795520) (b:=30818918400) (c:=30819041280) (lo:=1333930130) (mid:=1333935311) (hi:=1333940450) (u:=5181) (v:=5139) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819205296=1333947258 :=
  positive_midpoint (a:=30819041280) (b:=30819205296) (c:=30819409920) (lo:=1333940450) (mid:=1333947258) (hi:=1333955703) (u:=6808) (v:=8445) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819164160=1333945552 :=
  positive_midpoint (a:=30819041280) (b:=30819164160) (c:=30819205296) (lo:=1333940450) (mid:=1333945552) (hi:=1333947258) (u:=5102) (v:=1706) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819287040=1333950646 :=
  positive_midpoint (a:=30819205296) (b:=30819287040) (c:=30819409920) (lo:=1333947258) (mid:=1333950646) (hi:=1333955703) (u:=3388) (v:=5057) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819778560=1333970869 :=
  positive_midpoint (a:=30819409920) (b:=30819778560) (c:=30820270080) (lo:=1333955703) (mid:=1333970869) (hi:=1333991144) (u:=15166) (v:=20275) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819585231=1333962970 :=
  positive_midpoint (a:=30819409920) (b:=30819585231) (c:=30819778560) (lo:=1333955703) (mid:=1333962970) (hi:=1333970869) (u:=7267) (v:=7899) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819532800=1333960813 :=
  positive_midpoint (a:=30819409920) (b:=30819532800) (c:=30819585231) (lo:=1333955703) (mid:=1333960813) (hi:=1333962970) (u:=5110) (v:=2157) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819655680=1333965834 :=
  positive_midpoint (a:=30819585231) (b:=30819655680) (c:=30819778560) (lo:=1333962970) (mid:=1333965834) (hi:=1333970869) (u:=2864) (v:=5035) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820024320=1333981083 :=
  positive_midpoint (a:=30819778560) (b:=30820024320) (c:=30820270080) (lo:=1333970869) (mid:=1333981083) (hi:=1333991144) (u:=10214) (v:=10061) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30819901440=1333975996 :=
  positive_midpoint (a:=30819778560) (b:=30819901440) (c:=30820024320) (lo:=1333970869) (mid:=1333975996) (hi:=1333981083) (u:=5127) (v:=5087) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820147200=1333986069 :=
  positive_midpoint (a:=30820024320) (b:=30820147200) (c:=30820270080) (lo:=1333981083) (mid:=1333986069) (hi:=1333991144) (u:=4986) (v:=5075) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821253120=1334031946 :=
  positive_midpoint (a:=30820270080) (b:=30821253120) (c:=30821990400) (lo:=1333991144) (mid:=1334031946) (hi:=1334062369) (u:=40802) (v:=30423) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820761600=1334011557 :=
  positive_midpoint (a:=30820270080) (b:=30820761600) (c:=30821253120) (lo:=1333991144) (mid:=1334011557) (hi:=1334031946) (u:=20413) (v:=20389) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820515840=1334001339 :=
  positive_midpoint (a:=30820270080) (b:=30820515840) (c:=30820761600) (lo:=1333991144) (mid:=1334001339) (hi:=1334011557) (u:=10195) (v:=10218) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820392960=1333996227 :=
  positive_midpoint (a:=30820270080) (b:=30820392960) (c:=30820515840) (lo:=1333991144) (mid:=1333996227) (hi:=1334001339) (u:=5083) (v:=5112) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820638720=1334006422 :=
  positive_midpoint (a:=30820515840) (b:=30820638720) (c:=30820761600) (lo:=1334001339) (mid:=1334006422) (hi:=1334011557) (u:=5083) (v:=5135) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821007360=1334021680 :=
  positive_midpoint (a:=30820761600) (b:=30821007360) (c:=30821253120) (lo:=1334011557) (mid:=1334021680) (hi:=1334031946) (u:=10123) (v:=10266) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30820884480=1334016577 :=
  positive_midpoint (a:=30820761600) (b:=30820884480) (c:=30821007360) (lo:=1334011557) (mid:=1334016577) (hi:=1334021680) (u:=5020) (v:=5103) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821130240=1334026770 :=
  positive_midpoint (a:=30821007360) (b:=30821130240) (c:=30821253120) (lo:=1334021680) (mid:=1334026770) (hi:=1334031946) (u:=5090) (v:=5176) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821498880=1334042129 :=
  positive_midpoint (a:=30821253120) (b:=30821498880) (c:=30821990400) (lo:=1334031946) (mid:=1334042129) (hi:=1334062369) (u:=10183) (v:=20240) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821376000=1334037026 :=
  positive_midpoint (a:=30821253120) (b:=30821376000) (c:=30821498880) (lo:=1334031946) (mid:=1334037026) (hi:=1334042129) (u:=5080) (v:=5103) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821295050=1334033701 :=
  positive_midpoint (a:=30821253120) (b:=30821295050) (c:=30821376000) (lo:=1334031946) (mid:=1334033701) (hi:=1334037026) (u:=1755) (v:=3325) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821485041=1334041568 :=
  positive_midpoint (a:=30821376000) (b:=30821485041) (c:=30821498880) (lo:=1334037026) (mid:=1334041568) (hi:=1334042129) (u:=4542) (v:=561) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821744640=1334052325 :=
  positive_midpoint (a:=30821498880) (b:=30821744640) (c:=30821990400) (lo:=1334042129) (mid:=1334052325) (hi:=1334062369) (u:=10196) (v:=10044) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821621760=1334047211 :=
  positive_midpoint (a:=30821498880) (b:=30821621760) (c:=30821744640) (lo:=1334042129) (mid:=1334047211) (hi:=1334052325) (u:=5082) (v:=5114) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821867520=1334057376 :=
  positive_midpoint (a:=30821744640) (b:=30821867520) (c:=30821990400) (lo:=1334052325) (mid:=1334057376) (hi:=1334062369) (u:=5051) (v:=4993) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank324517FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30815026639:ℕ).primeCounting=1333773918 := c768 h0 h1
theorem rank324503FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30816356089:ℕ).primeCounting=1333828873 := c780 h0 h1
theorem rank324497FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30816925888:ℕ).primeCounting=1333852444 := c785 h0 h1
theorem rank324491FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30817495708:ℕ).primeCounting=1333876170 := c791 h0 h1
theorem rank324473FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30819205295:ℕ).primeCounting=1333947258 := c806 h0 h1
theorem rank324469FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30819585230:ℕ).primeCounting=1333962970 := c810 h0 h1
theorem rank324451FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30821295049:ℕ).primeCounting=1334033701 := c825 h0 h1
theorem rank324449FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30821485040:ℕ).primeCounting=1334041568 := c827 h0 h1
end ConfirmedCensus30729953280To31233269760
