module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c96 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820853760=1827341843 :=
  positive_midpoint (a:=42817167360) (b:=42820853760) (c:=42824785920) (lo:=1827191350) (mid:=1827341843) (hi:=1827502725) (u:=150493) (v:=160882) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818887680=1827261747 :=
  positive_midpoint (a:=42817167360) (b:=42818887680) (c:=42820853760) (lo:=1827191350) (mid:=1827261747) (hi:=1827341843) (u:=70397) (v:=80096) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817904640=1827221555 :=
  positive_midpoint (a:=42817167360) (b:=42817904640) (c:=42818887680) (lo:=1827191350) (mid:=1827221555) (hi:=1827261747) (u:=30205) (v:=40192) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817536000=1827206500 :=
  positive_midpoint (a:=42817167360) (b:=42817536000) (c:=42817904640) (lo:=1827191350) (mid:=1827206500) (hi:=1827221555) (u:=15150) (v:=15055) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817290240=1827196353 :=
  positive_midpoint (a:=42817167360) (b:=42817290240) (c:=42817536000) (lo:=1827191350) (mid:=1827196353) (hi:=1827206500) (u:=5003) (v:=10147) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817200526=1827192674 :=
  positive_midpoint (a:=42817167360) (b:=42817200526) (c:=42817290240) (lo:=1827191350) (mid:=1827192674) (hi:=1827196353) (u:=1324) (v:=3679) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817413120=1827201426 :=
  positive_midpoint (a:=42817290240) (b:=42817413120) (c:=42817536000) (lo:=1827196353) (mid:=1827201426) (hi:=1827206500) (u:=5073) (v:=5074) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817658880=1827211471 :=
  positive_midpoint (a:=42817536000) (b:=42817658880) (c:=42817904640) (lo:=1827206500) (mid:=1827211471) (hi:=1827221555) (u:=4971) (v:=10084) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817567192=1827207774 :=
  positive_midpoint (a:=42817536000) (b:=42817567192) (c:=42817658880) (lo:=1827206500) (mid:=1827207774) (hi:=1827211471) (u:=1274) (v:=3697) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817781760=1827216491 :=
  positive_midpoint (a:=42817658880) (b:=42817781760) (c:=42817904640) (lo:=1827211471) (mid:=1827216491) (hi:=1827221555) (u:=5020) (v:=5064) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818396160=1827241675 :=
  positive_midpoint (a:=42817904640) (b:=42818396160) (c:=42818887680) (lo:=1827221555) (mid:=1827241675) (hi:=1827261747) (u:=20120) (v:=20072) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818150400=1827231577 :=
  positive_midpoint (a:=42817904640) (b:=42818150400) (c:=42818396160) (lo:=1827221555) (mid:=1827231577) (hi:=1827241675) (u:=10022) (v:=10098) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818027520=1827226566 :=
  positive_midpoint (a:=42817904640) (b:=42818027520) (c:=42818150400) (lo:=1827221555) (mid:=1827226566) (hi:=1827231577) (u:=5011) (v:=5011) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818273280=1827236654 :=
  positive_midpoint (a:=42818150400) (b:=42818273280) (c:=42818396160) (lo:=1827231577) (mid:=1827236654) (hi:=1827241675) (u:=5077) (v:=5021) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818641920=1827251747 :=
  positive_midpoint (a:=42818396160) (b:=42818641920) (c:=42818887680) (lo:=1827241675) (mid:=1827251747) (hi:=1827261747) (u:=10072) (v:=10000) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818519040=1827246681 :=
  positive_midpoint (a:=42818396160) (b:=42818519040) (c:=42818641920) (lo:=1827241675) (mid:=1827246681) (hi:=1827251747) (u:=5006) (v:=5066) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42818764800=1827256786 :=
  positive_midpoint (a:=42818641920) (b:=42818764800) (c:=42818887680) (lo:=1827251747) (mid:=1827256786) (hi:=1827261747) (u:=5039) (v:=4961) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819870720=1827301827 :=
  positive_midpoint (a:=42818887680) (b:=42819870720) (c:=42820853760) (lo:=1827261747) (mid:=1827301827) (hi:=1827341843) (u:=40080) (v:=40016) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819379200=1827281785 :=
  positive_midpoint (a:=42818887680) (b:=42819379200) (c:=42819870720) (lo:=1827261747) (mid:=1827281785) (hi:=1827301827) (u:=20038) (v:=20042) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819133440=1827271722 :=
  positive_midpoint (a:=42818887680) (b:=42819133440) (c:=42819379200) (lo:=1827261747) (mid:=1827271722) (hi:=1827281785) (u:=9975) (v:=10063) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819010560=1827266723 :=
  positive_midpoint (a:=42818887680) (b:=42819010560) (c:=42819133440) (lo:=1827261747) (mid:=1827266723) (hi:=1827271722) (u:=4976) (v:=4999) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819256320=1827276740 :=
  positive_midpoint (a:=42819133440) (b:=42819256320) (c:=42819379200) (lo:=1827271722) (mid:=1827276740) (hi:=1827281785) (u:=5018) (v:=5045) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819624960=1827291708 :=
  positive_midpoint (a:=42819379200) (b:=42819624960) (c:=42819870720) (lo:=1827281785) (mid:=1827291708) (hi:=1827301827) (u:=9923) (v:=10119) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819502080=1827286690 :=
  positive_midpoint (a:=42819379200) (b:=42819502080) (c:=42819624960) (lo:=1827281785) (mid:=1827286690) (hi:=1827291708) (u:=4905) (v:=5018) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819747840=1827296783 :=
  positive_midpoint (a:=42819624960) (b:=42819747840) (c:=42819870720) (lo:=1827291708) (mid:=1827296783) (hi:=1827301827) (u:=5075) (v:=5044) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820362240=1827321799 :=
  positive_midpoint (a:=42819870720) (b:=42820362240) (c:=42820853760) (lo:=1827301827) (mid:=1827321799) (hi:=1827341843) (u:=19972) (v:=20044) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820116480=1827311835 :=
  positive_midpoint (a:=42819870720) (b:=42820116480) (c:=42820362240) (lo:=1827301827) (mid:=1827311835) (hi:=1827321799) (u:=10008) (v:=9964) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42819993600=1827306815 :=
  positive_midpoint (a:=42819870720) (b:=42819993600) (c:=42820116480) (lo:=1827301827) (mid:=1827306815) (hi:=1827311835) (u:=4988) (v:=5020) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820239360=1827316796 :=
  positive_midpoint (a:=42820116480) (b:=42820239360) (c:=42820362240) (lo:=1827311835) (mid:=1827316796) (hi:=1827321799) (u:=4961) (v:=5003) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820608000=1827331754 :=
  positive_midpoint (a:=42820362240) (b:=42820608000) (c:=42820853760) (lo:=1827321799) (mid:=1827331754) (hi:=1827341843) (u:=9955) (v:=10089) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820485120=1827326789 :=
  positive_midpoint (a:=42820362240) (b:=42820485120) (c:=42820608000) (lo:=1827321799) (mid:=1827326789) (hi:=1827331754) (u:=4990) (v:=4965) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820730880=1827336781 :=
  positive_midpoint (a:=42820608000) (b:=42820730880) (c:=42820853760) (lo:=1827331754) (mid:=1827336781) (hi:=1827341843) (u:=5027) (v:=5062) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822819840=1827422216 :=
  positive_midpoint (a:=42820853760) (b:=42822819840) (c:=42824785920) (lo:=1827341843) (mid:=1827422216) (hi:=1827502725) (u:=80373) (v:=80509) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821836800=1827382102 :=
  positive_midpoint (a:=42820853760) (b:=42821836800) (c:=42822819840) (lo:=1827341843) (mid:=1827382102) (hi:=1827422216) (u:=40259) (v:=40114) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821345280=1827362044 :=
  positive_midpoint (a:=42820853760) (b:=42821345280) (c:=42821836800) (lo:=1827341843) (mid:=1827362044) (hi:=1827382102) (u:=20201) (v:=20058) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821099520=1827351987 :=
  positive_midpoint (a:=42820853760) (b:=42821099520) (c:=42821345280) (lo:=1827341843) (mid:=1827351987) (hi:=1827362044) (u:=10144) (v:=10057) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42820976640=1827346958 :=
  positive_midpoint (a:=42820853760) (b:=42820976640) (c:=42821099520) (lo:=1827341843) (mid:=1827346958) (hi:=1827351987) (u:=5115) (v:=5029) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821222400=1827357023 :=
  positive_midpoint (a:=42821099520) (b:=42821222400) (c:=42821345280) (lo:=1827351987) (mid:=1827357023) (hi:=1827362044) (u:=5036) (v:=5021) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821591040=1827372145 :=
  positive_midpoint (a:=42821345280) (b:=42821591040) (c:=42821836800) (lo:=1827362044) (mid:=1827372145) (hi:=1827382102) (u:=10101) (v:=9957) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821468160=1827367081 :=
  positive_midpoint (a:=42821345280) (b:=42821468160) (c:=42821591040) (lo:=1827362044) (mid:=1827367081) (hi:=1827372145) (u:=5037) (v:=5064) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821713920=1827377168 :=
  positive_midpoint (a:=42821591040) (b:=42821713920) (c:=42821836800) (lo:=1827372145) (mid:=1827377168) (hi:=1827382102) (u:=5023) (v:=4934) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822328320=1827402207 :=
  positive_midpoint (a:=42821836800) (b:=42822328320) (c:=42822819840) (lo:=1827382102) (mid:=1827402207) (hi:=1827422216) (u:=20105) (v:=20009) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822082560=1827392200 :=
  positive_midpoint (a:=42821836800) (b:=42822082560) (c:=42822328320) (lo:=1827382102) (mid:=1827392200) (hi:=1827402207) (u:=10098) (v:=10007) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42821959680=1827387181 :=
  positive_midpoint (a:=42821836800) (b:=42821959680) (c:=42822082560) (lo:=1827382102) (mid:=1827387181) (hi:=1827392200) (u:=5079) (v:=5019) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822205440=1827397235 :=
  positive_midpoint (a:=42822082560) (b:=42822205440) (c:=42822328320) (lo:=1827392200) (mid:=1827397235) (hi:=1827402207) (u:=5035) (v:=4972) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822574080=1827412254 :=
  positive_midpoint (a:=42822328320) (b:=42822574080) (c:=42822819840) (lo:=1827402207) (mid:=1827412254) (hi:=1827422216) (u:=10047) (v:=9962) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822451200=1827407232 :=
  positive_midpoint (a:=42822328320) (b:=42822451200) (c:=42822574080) (lo:=1827402207) (mid:=1827407232) (hi:=1827412254) (u:=5025) (v:=5022) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822696960=1827417227 :=
  positive_midpoint (a:=42822574080) (b:=42822696960) (c:=42822819840) (lo:=1827412254) (mid:=1827417227) (hi:=1827422216) (u:=4973) (v:=4989) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823802880=1827462582 :=
  positive_midpoint (a:=42822819840) (b:=42823802880) (c:=42824785920) (lo:=1827422216) (mid:=1827462582) (hi:=1827502725) (u:=40366) (v:=40143) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823311360=1827442350 :=
  positive_midpoint (a:=42822819840) (b:=42823311360) (c:=42823802880) (lo:=1827422216) (mid:=1827442350) (hi:=1827462582) (u:=20134) (v:=20232) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823065600=1827432252 :=
  positive_midpoint (a:=42822819840) (b:=42823065600) (c:=42823311360) (lo:=1827422216) (mid:=1827432252) (hi:=1827442350) (u:=10036) (v:=10098) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42822942720=1827427207 :=
  positive_midpoint (a:=42822819840) (b:=42822942720) (c:=42823065600) (lo:=1827422216) (mid:=1827427207) (hi:=1827432252) (u:=4991) (v:=5045) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823188480=1827437391 :=
  positive_midpoint (a:=42823065600) (b:=42823188480) (c:=42823311360) (lo:=1827432252) (mid:=1827437391) (hi:=1827442350) (u:=5139) (v:=4959) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823557120=1827452516 :=
  positive_midpoint (a:=42823311360) (b:=42823557120) (c:=42823802880) (lo:=1827442350) (mid:=1827452516) (hi:=1827462582) (u:=10166) (v:=10066) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823434240=1827447396 :=
  positive_midpoint (a:=42823311360) (b:=42823434240) (c:=42823557120) (lo:=1827442350) (mid:=1827447396) (hi:=1827452516) (u:=5046) (v:=5120) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823680000=1827457528 :=
  positive_midpoint (a:=42823557120) (b:=42823680000) (c:=42823802880) (lo:=1827452516) (mid:=1827457528) (hi:=1827462582) (u:=5012) (v:=5054) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824294400=1827482699 :=
  positive_midpoint (a:=42823802880) (b:=42824294400) (c:=42824785920) (lo:=1827462582) (mid:=1827482699) (hi:=1827502725) (u:=20117) (v:=20026) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824048640=1827472663 :=
  positive_midpoint (a:=42823802880) (b:=42824048640) (c:=42824294400) (lo:=1827462582) (mid:=1827472663) (hi:=1827482699) (u:=10081) (v:=10036) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42823925760=1827467644 :=
  positive_midpoint (a:=42823802880) (b:=42823925760) (c:=42824048640) (lo:=1827462582) (mid:=1827467644) (hi:=1827472663) (u:=5062) (v:=5019) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824171520=1827477638 :=
  positive_midpoint (a:=42824048640) (b:=42824171520) (c:=42824294400) (lo:=1827472663) (mid:=1827477638) (hi:=1827482699) (u:=4975) (v:=5061) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824540160=1827492724 :=
  positive_midpoint (a:=42824294400) (b:=42824540160) (c:=42824785920) (lo:=1827482699) (mid:=1827492724) (hi:=1827502725) (u:=10025) (v:=10001) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824417280=1827487777 :=
  positive_midpoint (a:=42824294400) (b:=42824417280) (c:=42824540160) (lo:=1827482699) (mid:=1827487777) (hi:=1827492724) (u:=5078) (v:=4947) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824663040=1827497737 :=
  positive_midpoint (a:=42824540160) (b:=42824663040) (c:=42824785920) (lo:=1827492724) (mid:=1827497737) (hi:=1827502725) (u:=5013) (v:=4988) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank233551FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42817200525:ℕ).primeCounting=1827192674 := c65 h0 h1
theorem rank233549FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42817567191:ℕ).primeCounting=1827207774 := c69 h0 h1
end ConfirmedCensus42809548800To43312865280
