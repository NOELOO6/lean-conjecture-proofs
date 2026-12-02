module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c800 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790543360=1166663634 :=
  positive_midpoint (a:=26787102720) (b:=26790543360) (c:=26794229760) (lo:=1166520303) (mid:=1166663634) (hi:=1166817604) (u:=143331) (v:=153970) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788751939=1166589107 :=
  positive_midpoint (a:=26787102720) (b:=26788751939) (c:=26790543360) (lo:=1166520303) (mid:=1166589107) (hi:=1166663634) (u:=68804) (v:=74527) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788034321=1166559095 :=
  positive_midpoint (a:=26787102720) (b:=26788034321) (c:=26788751939) (lo:=1166520303) (mid:=1166559095) (hi:=1166589107) (u:=38792) (v:=30012) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787594240=1166540801 :=
  positive_midpoint (a:=26787102720) (b:=26787594240) (c:=26788034321) (lo:=1166520303) (mid:=1166540801) (hi:=1166559095) (u:=20498) (v:=18294) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787348480=1166530588 :=
  positive_midpoint (a:=26787102720) (b:=26787348480) (c:=26787594240) (lo:=1166520303) (mid:=1166530588) (hi:=1166540801) (u:=10285) (v:=10213) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787225600=1166525488 :=
  positive_midpoint (a:=26787102720) (b:=26787225600) (c:=26787348480) (lo:=1166520303) (mid:=1166525488) (hi:=1166530588) (u:=5185) (v:=5100) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787471360=1166535697 :=
  positive_midpoint (a:=26787348480) (b:=26787471360) (c:=26787594240) (lo:=1166530588) (mid:=1166535697) (hi:=1166540801) (u:=5109) (v:=5104) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787840000=1166551081 :=
  positive_midpoint (a:=26787594240) (b:=26787840000) (c:=26788034321) (lo:=1166540801) (mid:=1166551081) (hi:=1166559095) (u:=10280) (v:=8014) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787717120=1166545936 :=
  positive_midpoint (a:=26787594240) (b:=26787717120) (c:=26787840000) (lo:=1166540801) (mid:=1166545936) (hi:=1166551081) (u:=5135) (v:=5145) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787962880=1166556126 :=
  positive_midpoint (a:=26787840000) (b:=26787962880) (c:=26788034321) (lo:=1166551081) (mid:=1166556126) (hi:=1166559095) (u:=5045) (v:=2969) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788331520=1166571461 :=
  positive_midpoint (a:=26788034321) (b:=26788331520) (c:=26788751939) (lo:=1166559095) (mid:=1166571461) (hi:=1166589107) (u:=12366) (v:=17646) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788208640=1166566356 :=
  positive_midpoint (a:=26788034321) (b:=26788208640) (c:=26788331520) (lo:=1166559095) (mid:=1166566356) (hi:=1166571461) (u:=7261) (v:=5105) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788085760=1166561207 :=
  positive_midpoint (a:=26788034321) (b:=26788085760) (c:=26788208640) (lo:=1166559095) (mid:=1166561207) (hi:=1166566356) (u:=2112) (v:=5149) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788321364=1166571049 :=
  positive_midpoint (a:=26788208640) (b:=26788321364) (c:=26788331520) (lo:=1166566356) (mid:=1166571049) (hi:=1166571461) (u:=4693) (v:=412) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788577280=1166581807 :=
  positive_midpoint (a:=26788331520) (b:=26788577280) (c:=26788751939) (lo:=1166571461) (mid:=1166581807) (hi:=1166589107) (u:=10346) (v:=7300) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788454400=1166576645 :=
  positive_midpoint (a:=26788331520) (b:=26788454400) (c:=26788577280) (lo:=1166571461) (mid:=1166576645) (hi:=1166581807) (u:=5184) (v:=5162) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788700160=1166586943 :=
  positive_midpoint (a:=26788577280) (b:=26788700160) (c:=26788751939) (lo:=1166581807) (mid:=1166586943) (hi:=1166589107) (u:=5136) (v:=2164) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789683200=1166627723 :=
  positive_midpoint (a:=26788751939) (b:=26789683200) (c:=26790543360) (lo:=1166589107) (mid:=1166627723) (hi:=1166663634) (u:=38616) (v:=35911) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789191680=1166607192 :=
  positive_midpoint (a:=26788751939) (b:=26789191680) (c:=26789683200) (lo:=1166589107) (mid:=1166607192) (hi:=1166627723) (u:=18085) (v:=20531) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788945920=1166597104 :=
  positive_midpoint (a:=26788751939) (b:=26788945920) (c:=26789191680) (lo:=1166589107) (mid:=1166597104) (hi:=1166607192) (u:=7997) (v:=10088) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26788823040=1166592067 :=
  positive_midpoint (a:=26788751939) (b:=26788823040) (c:=26788945920) (lo:=1166589107) (mid:=1166592067) (hi:=1166597104) (u:=2960) (v:=5037) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789068800=1166602142 :=
  positive_midpoint (a:=26788945920) (b:=26789068800) (c:=26789191680) (lo:=1166597104) (mid:=1166602142) (hi:=1166607192) (u:=5038) (v:=5050) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789437440=1166617535 :=
  positive_midpoint (a:=26789191680) (b:=26789437440) (c:=26789683200) (lo:=1166607192) (mid:=1166617535) (hi:=1166627723) (u:=10343) (v:=10188) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789314560=1166612367 :=
  positive_midpoint (a:=26789191680) (b:=26789314560) (c:=26789437440) (lo:=1166607192) (mid:=1166612367) (hi:=1166617535) (u:=5175) (v:=5168) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789560320=1166622639 :=
  positive_midpoint (a:=26789437440) (b:=26789560320) (c:=26789683200) (lo:=1166617535) (mid:=1166622639) (hi:=1166627723) (u:=5104) (v:=5084) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790051840=1166643103 :=
  positive_midpoint (a:=26789683200) (b:=26790051840) (c:=26790543360) (lo:=1166627723) (mid:=1166643103) (hi:=1166663634) (u:=15380) (v:=20531) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789928960=1166637966 :=
  positive_midpoint (a:=26789683200) (b:=26789928960) (c:=26790051840) (lo:=1166627723) (mid:=1166637966) (hi:=1166643103) (u:=10243) (v:=5137) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26789806080=1166632913 :=
  positive_midpoint (a:=26789683200) (b:=26789806080) (c:=26789928960) (lo:=1166627723) (mid:=1166632913) (hi:=1166637966) (u:=5190) (v:=5053) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790043749=1166642757 :=
  positive_midpoint (a:=26789928960) (b:=26790043749) (c:=26790051840) (lo:=1166637966) (mid:=1166642757) (hi:=1166643103) (u:=4791) (v:=346) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790297600=1166653394 :=
  positive_midpoint (a:=26790051840) (b:=26790297600) (c:=26790543360) (lo:=1166643103) (mid:=1166653394) (hi:=1166663634) (u:=10291) (v:=10240) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790174720=1166648249 :=
  positive_midpoint (a:=26790051840) (b:=26790174720) (c:=26790297600) (lo:=1166643103) (mid:=1166648249) (hi:=1166653394) (u:=5146) (v:=5145) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790420480=1166658541 :=
  positive_midpoint (a:=26790297600) (b:=26790420480) (c:=26790543360) (lo:=1166653394) (mid:=1166658541) (hi:=1166663634) (u:=5147) (v:=5093) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792509440=1166745496 :=
  positive_midpoint (a:=26790543360) (b:=26792509440) (c:=26794229760) (lo:=1166663634) (mid:=1166745496) (hi:=1166817604) (u:=81862) (v:=72108) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791526400=1166704576 :=
  positive_midpoint (a:=26790543360) (b:=26791526400) (c:=26792509440) (lo:=1166663634) (mid:=1166704576) (hi:=1166745496) (u:=40942) (v:=40920) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791034880=1166684110 :=
  positive_midpoint (a:=26790543360) (b:=26791034880) (c:=26791526400) (lo:=1166663634) (mid:=1166684110) (hi:=1166704576) (u:=20476) (v:=20466) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790789120=1166673829 :=
  positive_midpoint (a:=26790543360) (b:=26790789120) (c:=26791034880) (lo:=1166663634) (mid:=1166673829) (hi:=1166684110) (u:=10195) (v:=10281) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790666240=1166668753 :=
  positive_midpoint (a:=26790543360) (b:=26790666240) (c:=26790789120) (lo:=1166663634) (mid:=1166668753) (hi:=1166673829) (u:=5119) (v:=5076) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26790912000=1166678916 :=
  positive_midpoint (a:=26790789120) (b:=26790912000) (c:=26791034880) (lo:=1166673829) (mid:=1166678916) (hi:=1166684110) (u:=5087) (v:=5194) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791280640=1166694362 :=
  positive_midpoint (a:=26791034880) (b:=26791280640) (c:=26791526400) (lo:=1166684110) (mid:=1166694362) (hi:=1166704576) (u:=10252) (v:=10214) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791157760=1166689209 :=
  positive_midpoint (a:=26791034880) (b:=26791157760) (c:=26791280640) (lo:=1166684110) (mid:=1166689209) (hi:=1166694362) (u:=5099) (v:=5153) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791403520=1166699443 :=
  positive_midpoint (a:=26791280640) (b:=26791403520) (c:=26791526400) (lo:=1166694362) (mid:=1166699443) (hi:=1166704576) (u:=5081) (v:=5133) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792017920=1166725025 :=
  positive_midpoint (a:=26791526400) (b:=26792017920) (c:=26792509440) (lo:=1166704576) (mid:=1166725025) (hi:=1166745496) (u:=20449) (v:=20471) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791772160=1166714801 :=
  positive_midpoint (a:=26791526400) (b:=26791772160) (c:=26792017920) (lo:=1166704576) (mid:=1166714801) (hi:=1166725025) (u:=10225) (v:=10224) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791649280=1166709692 :=
  positive_midpoint (a:=26791526400) (b:=26791649280) (c:=26791772160) (lo:=1166704576) (mid:=1166709692) (hi:=1166714801) (u:=5116) (v:=5109) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26791895040=1166719968 :=
  positive_midpoint (a:=26791772160) (b:=26791895040) (c:=26792017920) (lo:=1166714801) (mid:=1166719968) (hi:=1166725025) (u:=5167) (v:=5057) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792263680=1166735199 :=
  positive_midpoint (a:=26792017920) (b:=26792263680) (c:=26792509440) (lo:=1166725025) (mid:=1166735199) (hi:=1166745496) (u:=10174) (v:=10297) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792140800=1166730129 :=
  positive_midpoint (a:=26792017920) (b:=26792140800) (c:=26792263680) (lo:=1166725025) (mid:=1166730129) (hi:=1166735199) (u:=5104) (v:=5070) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792386560=1166740310 :=
  positive_midpoint (a:=26792263680) (b:=26792386560) (c:=26792509440) (lo:=1166735199) (mid:=1166740310) (hi:=1166745496) (u:=5111) (v:=5186) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793246720=1166776381 :=
  positive_midpoint (a:=26792509440) (b:=26793246720) (c:=26794229760) (lo:=1166745496) (mid:=1166776381) (hi:=1166817604) (u:=30885) (v:=41223) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793000960=1166766172 :=
  positive_midpoint (a:=26792509440) (b:=26793000960) (c:=26793246720) (lo:=1166745496) (mid:=1166766172) (hi:=1166776381) (u:=20676) (v:=10209) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792755200=1166755770 :=
  positive_midpoint (a:=26792509440) (b:=26792755200) (c:=26793000960) (lo:=1166745496) (mid:=1166755770) (hi:=1166766172) (u:=10274) (v:=10402) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792632320=1166750564 :=
  positive_midpoint (a:=26792509440) (b:=26792632320) (c:=26792755200) (lo:=1166745496) (mid:=1166750564) (hi:=1166755770) (u:=5068) (v:=5206) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26792878080=1166760915 :=
  positive_midpoint (a:=26792755200) (b:=26792878080) (c:=26793000960) (lo:=1166755770) (mid:=1166760915) (hi:=1166766172) (u:=5145) (v:=5257) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793123840=1166771289 :=
  positive_midpoint (a:=26793000960) (b:=26793123840) (c:=26793246720) (lo:=1166766172) (mid:=1166771289) (hi:=1166776381) (u:=5117) (v:=5092) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793058455=1166768587 :=
  positive_midpoint (a:=26793000960) (b:=26793058455) (c:=26793123840) (lo:=1166766172) (mid:=1166768587) (hi:=1166771289) (u:=2415) (v:=2702) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793202029=1166774509 :=
  positive_midpoint (a:=26793123840) (b:=26793202029) (c:=26793246720) (lo:=1166771289) (mid:=1166774509) (hi:=1166776381) (u:=3220) (v:=1872) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793738240=1166796957 :=
  positive_midpoint (a:=26793246720) (b:=26793738240) (c:=26794229760) (lo:=1166776381) (mid:=1166796957) (hi:=1166817604) (u:=20576) (v:=20647) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793492480=1166786651 :=
  positive_midpoint (a:=26793246720) (b:=26793492480) (c:=26793738240) (lo:=1166776381) (mid:=1166786651) (hi:=1166796957) (u:=10270) (v:=10306) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793369600=1166781489 :=
  positive_midpoint (a:=26793246720) (b:=26793369600) (c:=26793492480) (lo:=1166776381) (mid:=1166781489) (hi:=1166786651) (u:=5108) (v:=5162) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793615360=1166791796 :=
  positive_midpoint (a:=26793492480) (b:=26793615360) (c:=26793738240) (lo:=1166786651) (mid:=1166791796) (hi:=1166796957) (u:=5145) (v:=5161) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793984000=1166807339 :=
  positive_midpoint (a:=26793738240) (b:=26793984000) (c:=26794229760) (lo:=1166796957) (mid:=1166807339) (hi:=1166817604) (u:=10382) (v:=10265) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26793861120=1166802159 :=
  positive_midpoint (a:=26793738240) (b:=26793861120) (c:=26793984000) (lo:=1166796957) (mid:=1166802159) (hi:=1166807339) (u:=5202) (v:=5180) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26794106880=1166812485 :=
  positive_midpoint (a:=26793984000) (b:=26794106880) (c:=26794229760) (lo:=1166807339) (mid:=1166812485) (hi:=1166817604) (u:=5146) (v:=5119) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank373301FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26788034320:ℕ).primeCounting=1166559095 := c776 h0 h1
theorem rank373297FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26788321363:ℕ).primeCounting=1166571049 := c779 h0 h1
theorem rank373291FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26788751938:ℕ).primeCounting=1166589107 := c784 h0 h1
theorem rank373273FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26790043748:ℕ).primeCounting=1166642757 := c795 h0 h1
theorem rank373231FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26793058454:ℕ).primeCounting=1166768587 := c821 h0 h1
theorem rank373229FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26793202028:ℕ).primeCounting=1166774509 := c823 h0 h1
end ConfirmedCensus26703421440To27206737920
