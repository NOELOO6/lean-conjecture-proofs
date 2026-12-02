module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c96 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827240960=1868433023 :=
  positive_midpoint (a:=43823431680) (b:=43827240960) (c:=43831173120) (lo:=1868277479) (mid:=1868433023) (hi:=1868593509) (u:=155544) (v:=160486) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825274880=1868352699 :=
  positive_midpoint (a:=43823431680) (b:=43825274880) (c:=43827240960) (lo:=1868277479) (mid:=1868352699) (hi:=1868433023) (u:=75220) (v:=80324) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824414720=1868317538 :=
  positive_midpoint (a:=43823431680) (b:=43824414720) (c:=43825274880) (lo:=1868277479) (mid:=1868317538) (hi:=1868352699) (u:=40059) (v:=35161) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823923200=1868297475 :=
  positive_midpoint (a:=43823431680) (b:=43823923200) (c:=43824414720) (lo:=1868277479) (mid:=1868297475) (hi:=1868317538) (u:=19996) (v:=20063) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823677440=1868287538 :=
  positive_midpoint (a:=43823431680) (b:=43823677440) (c:=43823923200) (lo:=1868277479) (mid:=1868287538) (hi:=1868297475) (u:=10059) (v:=9937) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823554560=1868282510 :=
  positive_midpoint (a:=43823431680) (b:=43823554560) (c:=43823677440) (lo:=1868277479) (mid:=1868282510) (hi:=1868287538) (u:=5031) (v:=5028) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823800320=1868292459 :=
  positive_midpoint (a:=43823677440) (b:=43823800320) (c:=43823923200) (lo:=1868287538) (mid:=1868292459) (hi:=1868297475) (u:=4921) (v:=5016) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824168960=1868307584 :=
  positive_midpoint (a:=43823923200) (b:=43824168960) (c:=43824414720) (lo:=1868297475) (mid:=1868307584) (hi:=1868317538) (u:=10109) (v:=9954) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824046080=1868302528 :=
  positive_midpoint (a:=43823923200) (b:=43824046080) (c:=43824168960) (lo:=1868297475) (mid:=1868302528) (hi:=1868307584) (u:=5053) (v:=5056) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824291840=1868312516 :=
  positive_midpoint (a:=43824168960) (b:=43824291840) (c:=43824414720) (lo:=1868307584) (mid:=1868312516) (hi:=1868317538) (u:=4932) (v:=5022) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824858337=1868335582 :=
  positive_midpoint (a:=43824414720) (b:=43824858337) (c:=43825274880) (lo:=1868317538) (mid:=1868335582) (hi:=1868352699) (u:=18044) (v:=17117) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824660480=1868327517 :=
  positive_midpoint (a:=43824414720) (b:=43824660480) (c:=43824858337) (lo:=1868317538) (mid:=1868327517) (hi:=1868335582) (u:=9979) (v:=8065) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824537600=1868322506 :=
  positive_midpoint (a:=43824414720) (b:=43824537600) (c:=43824660480) (lo:=1868317538) (mid:=1868322506) (hi:=1868327517) (u:=4968) (v:=5011) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824783360=1868332608 :=
  positive_midpoint (a:=43824660480) (b:=43824783360) (c:=43824858337) (lo:=1868327517) (mid:=1868332608) (hi:=1868335582) (u:=5091) (v:=2974) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825029120=1868342617 :=
  positive_midpoint (a:=43824858337) (b:=43825029120) (c:=43825274880) (lo:=1868335582) (mid:=1868342617) (hi:=1868352699) (u:=7035) (v:=10082) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43824906240=1868337543 :=
  positive_midpoint (a:=43824858337) (b:=43824906240) (c:=43825029120) (lo:=1868335582) (mid:=1868337543) (hi:=1868342617) (u:=1961) (v:=5074) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825152000=1868347727 :=
  positive_midpoint (a:=43825029120) (b:=43825152000) (c:=43825274880) (lo:=1868342617) (mid:=1868347727) (hi:=1868352699) (u:=5110) (v:=4972) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826257920=1868392704 :=
  positive_midpoint (a:=43825274880) (b:=43826257920) (c:=43827240960) (lo:=1868352699) (mid:=1868392704) (hi:=1868433023) (u:=40005) (v:=40319) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825766400=1868372783 :=
  positive_midpoint (a:=43825274880) (b:=43825766400) (c:=43826257920) (lo:=1868352699) (mid:=1868372783) (hi:=1868392704) (u:=20084) (v:=19921) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825520640=1868362753 :=
  positive_midpoint (a:=43825274880) (b:=43825520640) (c:=43825766400) (lo:=1868352699) (mid:=1868362753) (hi:=1868372783) (u:=10054) (v:=10030) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825397760=1868357753 :=
  positive_midpoint (a:=43825274880) (b:=43825397760) (c:=43825520640) (lo:=1868352699) (mid:=1868357753) (hi:=1868362753) (u:=5054) (v:=5000) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825643520=1868367751 :=
  positive_midpoint (a:=43825520640) (b:=43825643520) (c:=43825766400) (lo:=1868362753) (mid:=1868367751) (hi:=1868372783) (u:=4998) (v:=5032) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826012160=1868382774 :=
  positive_midpoint (a:=43825766400) (b:=43826012160) (c:=43826257920) (lo:=1868372783) (mid:=1868382774) (hi:=1868392704) (u:=9991) (v:=9930) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43825889280=1868377701 :=
  positive_midpoint (a:=43825766400) (b:=43825889280) (c:=43826012160) (lo:=1868372783) (mid:=1868377701) (hi:=1868382774) (u:=4918) (v:=5073) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826135040=1868387764 :=
  positive_midpoint (a:=43826012160) (b:=43826135040) (c:=43826257920) (lo:=1868382774) (mid:=1868387764) (hi:=1868392704) (u:=4990) (v:=4940) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826749440=1868412897 :=
  positive_midpoint (a:=43826257920) (b:=43826749440) (c:=43827240960) (lo:=1868392704) (mid:=1868412897) (hi:=1868433023) (u:=20193) (v:=20126) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826503680=1868402718 :=
  positive_midpoint (a:=43826257920) (b:=43826503680) (c:=43826749440) (lo:=1868392704) (mid:=1868402718) (hi:=1868412897) (u:=10014) (v:=10179) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826380800=1868397641 :=
  positive_midpoint (a:=43826257920) (b:=43826380800) (c:=43826503680) (lo:=1868392704) (mid:=1868397641) (hi:=1868402718) (u:=4937) (v:=5077) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826626560=1868407810 :=
  positive_midpoint (a:=43826503680) (b:=43826626560) (c:=43826749440) (lo:=1868402718) (mid:=1868407810) (hi:=1868412897) (u:=5092) (v:=5087) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826995200=1868422975 :=
  positive_midpoint (a:=43826749440) (b:=43826995200) (c:=43827240960) (lo:=1868412897) (mid:=1868422975) (hi:=1868433023) (u:=10078) (v:=10048) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43826872320=1868417943 :=
  positive_midpoint (a:=43826749440) (b:=43826872320) (c:=43826995200) (lo:=1868412897) (mid:=1868417943) (hi:=1868422975) (u:=5046) (v:=5032) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827118080=1868427957 :=
  positive_midpoint (a:=43826995200) (b:=43827118080) (c:=43827240960) (lo:=1868422975) (mid:=1868427957) (hi:=1868433023) (u:=4982) (v:=5066) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829207040=1868513203 :=
  positive_midpoint (a:=43827240960) (b:=43829207040) (c:=43831173120) (lo:=1868433023) (mid:=1868513203) (hi:=1868593509) (u:=80180) (v:=80306) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828224000=1868473103 :=
  positive_midpoint (a:=43827240960) (b:=43828224000) (c:=43829207040) (lo:=1868433023) (mid:=1868473103) (hi:=1868513203) (u:=40080) (v:=40100) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827732480=1868452937 :=
  positive_midpoint (a:=43827240960) (b:=43827732480) (c:=43828224000) (lo:=1868433023) (mid:=1868452937) (hi:=1868473103) (u:=19914) (v:=20166) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827486720=1868442953 :=
  positive_midpoint (a:=43827240960) (b:=43827486720) (c:=43827732480) (lo:=1868433023) (mid:=1868442953) (hi:=1868452937) (u:=9930) (v:=9984) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827363840=1868438003 :=
  positive_midpoint (a:=43827240960) (b:=43827363840) (c:=43827486720) (lo:=1868433023) (mid:=1868438003) (hi:=1868442953) (u:=4980) (v:=4950) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827609600=1868447982 :=
  positive_midpoint (a:=43827486720) (b:=43827609600) (c:=43827732480) (lo:=1868442953) (mid:=1868447982) (hi:=1868452937) (u:=5029) (v:=4955) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827978240=1868462969 :=
  positive_midpoint (a:=43827732480) (b:=43827978240) (c:=43828224000) (lo:=1868452937) (mid:=1868462969) (hi:=1868473103) (u:=10032) (v:=10134) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43827855360=1868457981 :=
  positive_midpoint (a:=43827732480) (b:=43827855360) (c:=43827978240) (lo:=1868452937) (mid:=1868457981) (hi:=1868462969) (u:=5044) (v:=4988) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828101120=1868468036 :=
  positive_midpoint (a:=43827978240) (b:=43828101120) (c:=43828224000) (lo:=1868462969) (mid:=1868468036) (hi:=1868473103) (u:=5067) (v:=5067) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828715520=1868493167 :=
  positive_midpoint (a:=43828224000) (b:=43828715520) (c:=43829207040) (lo:=1868473103) (mid:=1868493167) (hi:=1868513203) (u:=20064) (v:=20036) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828469760=1868483211 :=
  positive_midpoint (a:=43828224000) (b:=43828469760) (c:=43828715520) (lo:=1868473103) (mid:=1868483211) (hi:=1868493167) (u:=10108) (v:=9956) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828346880=1868478157 :=
  positive_midpoint (a:=43828224000) (b:=43828346880) (c:=43828469760) (lo:=1868473103) (mid:=1868478157) (hi:=1868483211) (u:=5054) (v:=5054) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828592640=1868488172 :=
  positive_midpoint (a:=43828469760) (b:=43828592640) (c:=43828715520) (lo:=1868483211) (mid:=1868488172) (hi:=1868493167) (u:=4961) (v:=4995) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828961280=1868503160 :=
  positive_midpoint (a:=43828715520) (b:=43828961280) (c:=43829207040) (lo:=1868493167) (mid:=1868503160) (hi:=1868513203) (u:=9993) (v:=10043) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43828838400=1868498199 :=
  positive_midpoint (a:=43828715520) (b:=43828838400) (c:=43828961280) (lo:=1868493167) (mid:=1868498199) (hi:=1868503160) (u:=5032) (v:=4961) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829084160=1868508205 :=
  positive_midpoint (a:=43828961280) (b:=43829084160) (c:=43829207040) (lo:=1868503160) (mid:=1868508205) (hi:=1868513203) (u:=5045) (v:=4998) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830190080=1868553381 :=
  positive_midpoint (a:=43829207040) (b:=43830190080) (c:=43831173120) (lo:=1868513203) (mid:=1868553381) (hi:=1868593509) (u:=40178) (v:=40128) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829698560=1868533403 :=
  positive_midpoint (a:=43829207040) (b:=43829698560) (c:=43830190080) (lo:=1868513203) (mid:=1868533403) (hi:=1868553381) (u:=20200) (v:=19978) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829452800=1868523331 :=
  positive_midpoint (a:=43829207040) (b:=43829452800) (c:=43829698560) (lo:=1868513203) (mid:=1868523331) (hi:=1868533403) (u:=10128) (v:=10072) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829329920=1868518270 :=
  positive_midpoint (a:=43829207040) (b:=43829329920) (c:=43829452800) (lo:=1868513203) (mid:=1868518270) (hi:=1868523331) (u:=5067) (v:=5061) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829575680=1868528372 :=
  positive_midpoint (a:=43829452800) (b:=43829575680) (c:=43829698560) (lo:=1868523331) (mid:=1868528372) (hi:=1868533403) (u:=5041) (v:=5031) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829944320=1868543385 :=
  positive_midpoint (a:=43829698560) (b:=43829944320) (c:=43830190080) (lo:=1868533403) (mid:=1868543385) (hi:=1868553381) (u:=9982) (v:=9996) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43829821440=1868538408 :=
  positive_midpoint (a:=43829698560) (b:=43829821440) (c:=43829944320) (lo:=1868533403) (mid:=1868538408) (hi:=1868543385) (u:=5005) (v:=4977) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830067200=1868548338 :=
  positive_midpoint (a:=43829944320) (b:=43830067200) (c:=43830190080) (lo:=1868543385) (mid:=1868548338) (hi:=1868553381) (u:=4953) (v:=5043) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830681600=1868573470 :=
  positive_midpoint (a:=43830190080) (b:=43830681600) (c:=43831173120) (lo:=1868553381) (mid:=1868573470) (hi:=1868593509) (u:=20089) (v:=20039) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830435840=1868563505 :=
  positive_midpoint (a:=43830190080) (b:=43830435840) (c:=43830681600) (lo:=1868553381) (mid:=1868563505) (hi:=1868573470) (u:=10124) (v:=9965) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830312960=1868558457 :=
  positive_midpoint (a:=43830190080) (b:=43830312960) (c:=43830435840) (lo:=1868553381) (mid:=1868558457) (hi:=1868563505) (u:=5076) (v:=5048) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830558720=1868568481 :=
  positive_midpoint (a:=43830435840) (b:=43830558720) (c:=43830681600) (lo:=1868563505) (mid:=1868568481) (hi:=1868573470) (u:=4976) (v:=4989) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830927360=1868583463 :=
  positive_midpoint (a:=43830681600) (b:=43830927360) (c:=43831173120) (lo:=1868573470) (mid:=1868583463) (hi:=1868593509) (u:=9993) (v:=10046) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43830804480=1868578533 :=
  positive_midpoint (a:=43830681600) (b:=43830804480) (c:=43830927360) (lo:=1868573470) (mid:=1868578533) (hi:=1868583463) (u:=5063) (v:=4930) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831050240=1868588512 :=
  positive_midpoint (a:=43830927360) (b:=43831050240) (c:=43831173120) (lo:=1868583463) (mid:=1868588512) (hi:=1868593509) (u:=5049) (v:=4997) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank228181FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43824858336:ℕ).primeCounting=1868335582 := c76 h0 h1
end ConfirmedCensus43816181760To44319498240
