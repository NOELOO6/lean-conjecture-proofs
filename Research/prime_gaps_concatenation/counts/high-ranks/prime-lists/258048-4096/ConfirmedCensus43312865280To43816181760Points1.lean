module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c96 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323924480=1847886133 :=
  positive_midpoint (a:=43320238080) (b:=43323924480) (c:=43327610880) (lo:=1847735462) (mid:=1847886133) (hi:=1848036177) (u:=150671) (v:=150044) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322081280=1847810665 :=
  positive_midpoint (a:=43320238080) (b:=43322081280) (c:=43323924480) (lo:=1847735462) (mid:=1847810665) (hi:=1847886133) (u:=75203) (v:=75468) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321221120=1847775532 :=
  positive_midpoint (a:=43320238080) (b:=43321221120) (c:=43322081280) (lo:=1847735462) (mid:=1847775532) (hi:=1847810665) (u:=40070) (v:=35133) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320729600=1847755425 :=
  positive_midpoint (a:=43320238080) (b:=43320729600) (c:=43321221120) (lo:=1847735462) (mid:=1847755425) (hi:=1847775532) (u:=19963) (v:=20107) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320483840=1847745508 :=
  positive_midpoint (a:=43320238080) (b:=43320483840) (c:=43320729600) (lo:=1847735462) (mid:=1847745508) (hi:=1847755425) (u:=10046) (v:=9917) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320360960=1847740448 :=
  positive_midpoint (a:=43320238080) (b:=43320360960) (c:=43320483840) (lo:=1847735462) (mid:=1847740448) (hi:=1847745508) (u:=4986) (v:=5060) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320606720=1847750483 :=
  positive_midpoint (a:=43320483840) (b:=43320606720) (c:=43320729600) (lo:=1847745508) (mid:=1847750483) (hi:=1847755425) (u:=4975) (v:=4942) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320975360=1847765458 :=
  positive_midpoint (a:=43320729600) (b:=43320975360) (c:=43321221120) (lo:=1847755425) (mid:=1847765458) (hi:=1847775532) (u:=10033) (v:=10074) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320852480=1847760383 :=
  positive_midpoint (a:=43320729600) (b:=43320852480) (c:=43320975360) (lo:=1847755425) (mid:=1847760383) (hi:=1847765458) (u:=4958) (v:=5075) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321098240=1847770498 :=
  positive_midpoint (a:=43320975360) (b:=43321098240) (c:=43321221120) (lo:=1847765458) (mid:=1847770498) (hi:=1847775532) (u:=5040) (v:=5034) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321589760=1847790646 :=
  positive_midpoint (a:=43321221120) (b:=43321589760) (c:=43322081280) (lo:=1847775532) (mid:=1847790646) (hi:=1847810665) (u:=15114) (v:=20019) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321362197=1847781254 :=
  positive_midpoint (a:=43321221120) (b:=43321362197) (c:=43321589760) (lo:=1847775532) (mid:=1847781254) (hi:=1847790646) (u:=5722) (v:=9392) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321344000=1847780567 :=
  positive_midpoint (a:=43321221120) (b:=43321344000) (c:=43321362197) (lo:=1847775532) (mid:=1847780567) (hi:=1847781254) (u:=5035) (v:=687) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321466880=1847785596 :=
  positive_midpoint (a:=43321362197) (b:=43321466880) (c:=43321589760) (lo:=1847781254) (mid:=1847785596) (hi:=1847790646) (u:=4342) (v:=5050) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321835520=1847800651 :=
  positive_midpoint (a:=43321589760) (b:=43321835520) (c:=43322081280) (lo:=1847790646) (mid:=1847800651) (hi:=1847810665) (u:=10005) (v:=10014) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321712640=1847795620 :=
  positive_midpoint (a:=43321589760) (b:=43321712640) (c:=43321835520) (lo:=1847790646) (mid:=1847795620) (hi:=1847800651) (u:=4974) (v:=5031) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43321958400=1847805663 :=
  positive_midpoint (a:=43321835520) (b:=43321958400) (c:=43322081280) (lo:=1847800651) (mid:=1847805663) (hi:=1847810665) (u:=5012) (v:=5002) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322941440=1847846014 :=
  positive_midpoint (a:=43322081280) (b:=43322941440) (c:=43323924480) (lo:=1847810665) (mid:=1847846014) (hi:=1847886133) (u:=35349) (v:=40119) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322488271=1847827375 :=
  positive_midpoint (a:=43322081280) (b:=43322488271) (c:=43322941440) (lo:=1847810665) (mid:=1847827375) (hi:=1847846014) (u:=16710) (v:=18639) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322327040=1847820719 :=
  positive_midpoint (a:=43322081280) (b:=43322327040) (c:=43322488271) (lo:=1847810665) (mid:=1847820719) (hi:=1847827375) (u:=10054) (v:=6656) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322204160=1847815648 :=
  positive_midpoint (a:=43322081280) (b:=43322204160) (c:=43322327040) (lo:=1847810665) (mid:=1847815648) (hi:=1847820719) (u:=4983) (v:=5071) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322449920=1847825814 :=
  positive_midpoint (a:=43322327040) (b:=43322449920) (c:=43322488271) (lo:=1847820719) (mid:=1847825814) (hi:=1847827375) (u:=5095) (v:=1561) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322695680=1847835837 :=
  positive_midpoint (a:=43322488271) (b:=43322695680) (c:=43322941440) (lo:=1847827375) (mid:=1847835837) (hi:=1847846014) (u:=8462) (v:=10177) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322572800=1847830790 :=
  positive_midpoint (a:=43322488271) (b:=43322572800) (c:=43322695680) (lo:=1847827375) (mid:=1847830790) (hi:=1847835837) (u:=3415) (v:=5047) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43322818560=1847840908 :=
  positive_midpoint (a:=43322695680) (b:=43322818560) (c:=43322941440) (lo:=1847835837) (mid:=1847840908) (hi:=1847846014) (u:=5071) (v:=5106) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323432960=1847866095 :=
  positive_midpoint (a:=43322941440) (b:=43323432960) (c:=43323924480) (lo:=1847846014) (mid:=1847866095) (hi:=1847886133) (u:=20081) (v:=20038) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323187200=1847856020 :=
  positive_midpoint (a:=43322941440) (b:=43323187200) (c:=43323432960) (lo:=1847846014) (mid:=1847856020) (hi:=1847866095) (u:=10006) (v:=10075) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323064320=1847851016 :=
  positive_midpoint (a:=43322941440) (b:=43323064320) (c:=43323187200) (lo:=1847846014) (mid:=1847851016) (hi:=1847856020) (u:=5002) (v:=5004) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323310080=1847861038 :=
  positive_midpoint (a:=43323187200) (b:=43323310080) (c:=43323432960) (lo:=1847856020) (mid:=1847861038) (hi:=1847866095) (u:=5018) (v:=5057) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323678720=1847876135 :=
  positive_midpoint (a:=43323432960) (b:=43323678720) (c:=43323924480) (lo:=1847866095) (mid:=1847876135) (hi:=1847886133) (u:=10040) (v:=9998) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323555840=1847871131 :=
  positive_midpoint (a:=43323432960) (b:=43323555840) (c:=43323678720) (lo:=1847866095) (mid:=1847871131) (hi:=1847876135) (u:=5036) (v:=5004) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323801600=1847881158 :=
  positive_midpoint (a:=43323678720) (b:=43323801600) (c:=43323924480) (lo:=1847876135) (mid:=1847881158) (hi:=1847886133) (u:=5023) (v:=4975) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325767680=1847961014 :=
  positive_midpoint (a:=43323924480) (b:=43325767680) (c:=43327610880) (lo:=1847886133) (mid:=1847961014) (hi:=1848036177) (u:=74881) (v:=75163) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324784640=1847920867 :=
  positive_midpoint (a:=43323924480) (b:=43324784640) (c:=43325767680) (lo:=1847886133) (mid:=1847920867) (hi:=1847961014) (u:=34734) (v:=40147) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324293120=1847901001 :=
  positive_midpoint (a:=43323924480) (b:=43324293120) (c:=43324784640) (lo:=1847886133) (mid:=1847901001) (hi:=1847920867) (u:=14868) (v:=19866) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324047360=1847891029 :=
  positive_midpoint (a:=43323924480) (b:=43324047360) (c:=43324293120) (lo:=1847886133) (mid:=1847891029) (hi:=1847901001) (u:=4896) (v:=9972) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43323989793=1847888740 :=
  positive_midpoint (a:=43323924480) (b:=43323989793) (c:=43324047360) (lo:=1847886133) (mid:=1847888740) (hi:=1847891029) (u:=2607) (v:=2289) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324170240=1847895985 :=
  positive_midpoint (a:=43324047360) (b:=43324170240) (c:=43324293120) (lo:=1847891029) (mid:=1847895985) (hi:=1847901001) (u:=4956) (v:=5016) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324538880=1847910950 :=
  positive_midpoint (a:=43324293120) (b:=43324538880) (c:=43324784640) (lo:=1847901001) (mid:=1847910950) (hi:=1847920867) (u:=9949) (v:=9917) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324416000=1847906005 :=
  positive_midpoint (a:=43324293120) (b:=43324416000) (c:=43324538880) (lo:=1847901001) (mid:=1847906005) (hi:=1847910950) (u:=5004) (v:=4945) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324661760=1847915937 :=
  positive_midpoint (a:=43324538880) (b:=43324661760) (c:=43324784640) (lo:=1847910950) (mid:=1847915937) (hi:=1847920867) (u:=4987) (v:=4930) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325276160=1847940999 :=
  positive_midpoint (a:=43324784640) (b:=43325276160) (c:=43325767680) (lo:=1847920867) (mid:=1847940999) (hi:=1847961014) (u:=20132) (v:=20015) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325030400=1847930991 :=
  positive_midpoint (a:=43324784640) (b:=43325030400) (c:=43325276160) (lo:=1847920867) (mid:=1847930991) (hi:=1847940999) (u:=10124) (v:=10008) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43324907520=1847925989 :=
  positive_midpoint (a:=43324784640) (b:=43324907520) (c:=43325030400) (lo:=1847920867) (mid:=1847925989) (hi:=1847930991) (u:=5122) (v:=5002) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325153280=1847936026 :=
  positive_midpoint (a:=43325030400) (b:=43325153280) (c:=43325276160) (lo:=1847930991) (mid:=1847936026) (hi:=1847940999) (u:=5035) (v:=4973) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325521920=1847951002 :=
  positive_midpoint (a:=43325276160) (b:=43325521920) (c:=43325767680) (lo:=1847940999) (mid:=1847951002) (hi:=1847961014) (u:=10003) (v:=10012) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325399040=1847946038 :=
  positive_midpoint (a:=43325276160) (b:=43325399040) (c:=43325521920) (lo:=1847940999) (mid:=1847946038) (hi:=1847951002) (u:=5039) (v:=4964) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325644800=1847956050 :=
  positive_midpoint (a:=43325521920) (b:=43325644800) (c:=43325767680) (lo:=1847951002) (mid:=1847956050) (hi:=1847961014) (u:=5048) (v:=4964) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326627840=1847996185 :=
  positive_midpoint (a:=43325767680) (b:=43326627840) (c:=43327610880) (lo:=1847961014) (mid:=1847996185) (hi:=1848036177) (u:=35171) (v:=39992) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326242272=1847980339 :=
  positive_midpoint (a:=43325767680) (b:=43326242272) (c:=43326627840) (lo:=1847961014) (mid:=1847980339) (hi:=1847996185) (u:=19325) (v:=15846) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326013440=1847971097 :=
  positive_midpoint (a:=43325767680) (b:=43326013440) (c:=43326242272) (lo:=1847961014) (mid:=1847971097) (hi:=1847980339) (u:=10083) (v:=9242) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43325890560=1847966020 :=
  positive_midpoint (a:=43325767680) (b:=43325890560) (c:=43326013440) (lo:=1847961014) (mid:=1847966020) (hi:=1847971097) (u:=5006) (v:=5077) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326136320=1847976071 :=
  positive_midpoint (a:=43326013440) (b:=43326136320) (c:=43326242272) (lo:=1847971097) (mid:=1847976071) (hi:=1847980339) (u:=4974) (v:=4268) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326382080=1847986116 :=
  positive_midpoint (a:=43326242272) (b:=43326382080) (c:=43326627840) (lo:=1847980339) (mid:=1847986116) (hi:=1847996185) (u:=5777) (v:=10069) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326259200=1847981038 :=
  positive_midpoint (a:=43326242272) (b:=43326259200) (c:=43326382080) (lo:=1847980339) (mid:=1847981038) (hi:=1847986116) (u:=699) (v:=5078) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326504960=1847991124 :=
  positive_midpoint (a:=43326382080) (b:=43326504960) (c:=43326627840) (lo:=1847986116) (mid:=1847991124) (hi:=1847996185) (u:=5008) (v:=5061) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327119360=1848016240 :=
  positive_midpoint (a:=43326627840) (b:=43327119360) (c:=43327610880) (lo:=1847996185) (mid:=1848016240) (hi:=1848036177) (u:=20055) (v:=19937) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326873600=1848006174 :=
  positive_midpoint (a:=43326627840) (b:=43326873600) (c:=43327119360) (lo:=1847996185) (mid:=1848006174) (hi:=1848016240) (u:=9989) (v:=10066) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326750720=1848001167 :=
  positive_midpoint (a:=43326627840) (b:=43326750720) (c:=43326873600) (lo:=1847996185) (mid:=1848001167) (hi:=1848006174) (u:=4982) (v:=5007) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43326996480=1848011274 :=
  positive_midpoint (a:=43326873600) (b:=43326996480) (c:=43327119360) (lo:=1848006174) (mid:=1848011274) (hi:=1848016240) (u:=5100) (v:=4966) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327365120=1848026182 :=
  positive_midpoint (a:=43327119360) (b:=43327365120) (c:=43327610880) (lo:=1848016240) (mid:=1848026182) (hi:=1848036177) (u:=9942) (v:=9995) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327242240=1848021228 :=
  positive_midpoint (a:=43327119360) (b:=43327242240) (c:=43327365120) (lo:=1848016240) (mid:=1848021228) (hi:=1848026182) (u:=4988) (v:=4954) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327488000=1848031208 :=
  positive_midpoint (a:=43327365120) (b:=43327488000) (c:=43327610880) (lo:=1848026182) (mid:=1848031208) (hi:=1848036177) (u:=5026) (v:=4969) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank230833FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43321362196:ℕ).primeCounting=1847781254 := c74 h0 h1
theorem rank230827FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43322488270:ℕ).primeCounting=1847827375 := c84 h0 h1
theorem rank230819FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43323989792:ℕ).primeCounting=1847888740 := c97 h0 h1
theorem rank230807FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43326242271:ℕ).primeCounting=1847980339 := c116 h0 h1
end ConfirmedCensus43312865280To43816181760
