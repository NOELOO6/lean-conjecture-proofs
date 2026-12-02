module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c96 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666572923=868145169 :=
  positive_midpoint (a:=19663401887) (b:=19666572923) (c:=19669822362) (lo:=868011374) (mid:=868145169) (hi:=868282051) (u:=133795) (v:=136882) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665025949=868079773 :=
  positive_midpoint (a:=19663401887) (b:=19665025949) (c:=19666572923) (lo:=868011374) (mid:=868079773) (hi:=868145169) (u:=68399) (v:=65396) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664240640=868046578 :=
  positive_midpoint (a:=19663401887) (b:=19664240640) (c:=19665025949) (lo:=868011374) (mid:=868046578) (hi:=868079773) (u:=35204) (v:=33195) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663788544=868027635 :=
  positive_midpoint (a:=19663401887) (b:=19663788544) (c:=19664240640) (lo:=868011374) (mid:=868027635) (hi:=868046578) (u:=16261) (v:=18943) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663626240=868020784 :=
  positive_midpoint (a:=19663401887) (b:=19663626240) (c:=19663788544) (lo:=868011374) (mid:=868020784) (hi:=868027635) (u:=9410) (v:=6851) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663503360=868015609 :=
  positive_midpoint (a:=19663401887) (b:=19663503360) (c:=19663626240) (lo:=868011374) (mid:=868015609) (hi:=868020784) (u:=4235) (v:=5175) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663749120=868025973 :=
  positive_midpoint (a:=19663626240) (b:=19663749120) (c:=19663788544) (lo:=868020784) (mid:=868025973) (hi:=868027635) (u:=5189) (v:=1662) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663994880=868036332 :=
  positive_midpoint (a:=19663788544) (b:=19663994880) (c:=19664240640) (lo:=868027635) (mid:=868036332) (hi:=868046578) (u:=8697) (v:=10246) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663872000=868031178 :=
  positive_midpoint (a:=19663788544) (b:=19663872000) (c:=19663994880) (lo:=868027635) (mid:=868031178) (hi:=868036332) (u:=3543) (v:=5154) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664117760=868041470 :=
  positive_midpoint (a:=19663994880) (b:=19664117760) (c:=19664240640) (lo:=868036332) (mid:=868041470) (hi:=868046578) (u:=5138) (v:=5108) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664609280=868062138 :=
  positive_midpoint (a:=19664240640) (b:=19664609280) (c:=19665025949) (lo:=868046578) (mid:=868062138) (hi:=868079773) (u:=15560) (v:=17635) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664484565=868056859 :=
  positive_midpoint (a:=19664240640) (b:=19664484565) (c:=19664609280) (lo:=868046578) (mid:=868056859) (hi:=868062138) (u:=10281) (v:=5279) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664363520=868051713 :=
  positive_midpoint (a:=19664240640) (b:=19664363520) (c:=19664484565) (lo:=868046578) (mid:=868051713) (hi:=868056859) (u:=5135) (v:=5146) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664486400=868056942 :=
  positive_midpoint (a:=19664484565) (b:=19664486400) (c:=19664609280) (lo:=868056859) (mid:=868056942) (hi:=868062138) (u:=83) (v:=5196) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664855040=868072522 :=
  positive_midpoint (a:=19664609280) (b:=19664855040) (c:=19665025949) (lo:=868062138) (mid:=868072522) (hi:=868079773) (u:=10384) (v:=7251) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664732160=868067351 :=
  positive_midpoint (a:=19664609280) (b:=19664732160) (c:=19664855040) (lo:=868062138) (mid:=868067351) (hi:=868072522) (u:=5213) (v:=5171) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19664977920=868077731 :=
  positive_midpoint (a:=19664855040) (b:=19664977920) (c:=19665025949) (lo:=868072522) (mid:=868077731) (hi:=868079773) (u:=5209) (v:=2042) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665722057=868109415 :=
  positive_midpoint (a:=19665025949) (b:=19665722057) (c:=19666572923) (lo:=868079773) (mid:=868109415) (hi:=868145169) (u:=29642) (v:=35754) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665346560=868093393 :=
  positive_midpoint (a:=19665025949) (b:=19665346560) (c:=19665722057) (lo:=868079773) (mid:=868093393) (hi:=868109415) (u:=13620) (v:=16022) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665180635=868086380 :=
  positive_midpoint (a:=19665025949) (b:=19665180635) (c:=19665346560) (lo:=868079773) (mid:=868086380) (hi:=868093393) (u:=6607) (v:=7013) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665100800=868082954 :=
  positive_midpoint (a:=19665025949) (b:=19665100800) (c:=19665180635) (lo:=868079773) (mid:=868082954) (hi:=868086380) (u:=3181) (v:=3426) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665223680=868088209 :=
  positive_midpoint (a:=19665180635) (b:=19665223680) (c:=19665346560) (lo:=868086380) (mid:=868088209) (hi:=868093393) (u:=1829) (v:=5184) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665592320=868103834 :=
  positive_midpoint (a:=19665346560) (b:=19665592320) (c:=19665722057) (lo:=868093393) (mid:=868103834) (hi:=868109415) (u:=10441) (v:=5581) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665469440=868098580 :=
  positive_midpoint (a:=19665346560) (b:=19665469440) (c:=19665592320) (lo:=868093393) (mid:=868098580) (hi:=868103834) (u:=5187) (v:=5254) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665715200=868109111 :=
  positive_midpoint (a:=19665592320) (b:=19665715200) (c:=19665722057) (lo:=868103834) (mid:=868109111) (hi:=868109415) (u:=5277) (v:=304) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666108805=868125750 :=
  positive_midpoint (a:=19665722057) (b:=19666108805) (c:=19666572923) (lo:=868109415) (mid:=868125750) (hi:=868145169) (u:=16335) (v:=19419) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665960960=868119542 :=
  positive_midpoint (a:=19665722057) (b:=19665960960) (c:=19666108805) (lo:=868109415) (mid:=868119542) (hi:=868125750) (u:=10127) (v:=6208) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19665838080=868114327 :=
  positive_midpoint (a:=19665722057) (b:=19665838080) (c:=19665960960) (lo:=868109415) (mid:=868114327) (hi:=868119542) (u:=4912) (v:=5215) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666083840=868124670 :=
  positive_midpoint (a:=19665960960) (b:=19666083840) (c:=19666108805) (lo:=868119542) (mid:=868124670) (hi:=868125750) (u:=5128) (v:=1080) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666329600=868135071 :=
  positive_midpoint (a:=19666108805) (b:=19666329600) (c:=19666572923) (lo:=868125750) (mid:=868135071) (hi:=868145169) (u:=9321) (v:=10098) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666206720=868129874 :=
  positive_midpoint (a:=19666108805) (b:=19666206720) (c:=19666329600) (lo:=868125750) (mid:=868129874) (hi:=868135071) (u:=4124) (v:=5197) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666452480=868140141 :=
  positive_midpoint (a:=19666329600) (b:=19666452480) (c:=19666572923) (lo:=868135071) (mid:=868140141) (hi:=868145169) (u:=5070) (v:=5028) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668049920=868207657 :=
  positive_midpoint (a:=19666572923) (b:=19668049920) (c:=19669822362) (lo:=868145169) (mid:=868207657) (hi:=868282051) (u:=62488) (v:=74394) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667312640=868176523 :=
  positive_midpoint (a:=19666572923) (b:=19667312640) (c:=19668049920) (lo:=868145169) (mid:=868176523) (hi:=868207657) (u:=31354) (v:=31134) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666821120=868155739 :=
  positive_midpoint (a:=19666572923) (b:=19666821120) (c:=19667312640) (lo:=868145169) (mid:=868155739) (hi:=868176523) (u:=10570) (v:=20784) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666698240=868150529 :=
  positive_midpoint (a:=19666572923) (b:=19666698240) (c:=19666821120) (lo:=868145169) (mid:=868150529) (hi:=868155739) (u:=5360) (v:=5210) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666575360=868145273 :=
  positive_midpoint (a:=19666572923) (b:=19666575360) (c:=19666698240) (lo:=868145169) (mid:=868145273) (hi:=868150529) (u:=104) (v:=5256) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666804990=868155027 :=
  positive_midpoint (a:=19666698240) (b:=19666804990) (c:=19666821120) (lo:=868150529) (mid:=868155027) (hi:=868155739) (u:=4498) (v:=712) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667066880=868166130 :=
  positive_midpoint (a:=19666821120) (b:=19667066880) (c:=19667312640) (lo:=868155739) (mid:=868166130) (hi:=868176523) (u:=10391) (v:=10393) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19666944000=868160972 :=
  positive_midpoint (a:=19666821120) (b:=19666944000) (c:=19667066880) (lo:=868155739) (mid:=868160972) (hi:=868166130) (u:=5233) (v:=5158) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667189760=868171353 :=
  positive_midpoint (a:=19667066880) (b:=19667189760) (c:=19667312640) (lo:=868166130) (mid:=868171353) (hi:=868176523) (u:=5223) (v:=5170) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667681280=868192175 :=
  positive_midpoint (a:=19667312640) (b:=19667681280) (c:=19668049920) (lo:=868176523) (mid:=868192175) (hi:=868207657) (u:=15652) (v:=15482) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667558400=868187055 :=
  positive_midpoint (a:=19667312640) (b:=19667558400) (c:=19667681280) (lo:=868176523) (mid:=868187055) (hi:=868192175) (u:=10532) (v:=5120) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667435520=868181825 :=
  positive_midpoint (a:=19667312640) (b:=19667435520) (c:=19667558400) (lo:=868176523) (mid:=868181825) (hi:=868187055) (u:=5302) (v:=5230) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667578587=868187930 :=
  positive_midpoint (a:=19667558400) (b:=19667578587) (c:=19667681280) (lo:=868187055) (mid:=868187930) (hi:=868192175) (u:=875) (v:=4245) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667927040=868202468 :=
  positive_midpoint (a:=19667681280) (b:=19667927040) (c:=19668049920) (lo:=868192175) (mid:=868202468) (hi:=868207657) (u:=10293) (v:=5189) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19667804160=868197254 :=
  positive_midpoint (a:=19667681280) (b:=19667804160) (c:=19667927040) (lo:=868192175) (mid:=868197254) (hi:=868202468) (u:=5079) (v:=5214) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668042775=868207367 :=
  positive_midpoint (a:=19667927040) (b:=19668042775) (c:=19668049920) (lo:=868202468) (mid:=868207367) (hi:=868207657) (u:=4899) (v:=290) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668910080=868243725 :=
  positive_midpoint (a:=19668049920) (b:=19668910080) (c:=19669822362) (lo:=868207657) (mid:=868243725) (hi:=868282051) (u:=36068) (v:=38326) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668418560=868223136 :=
  positive_midpoint (a:=19668049920) (b:=19668418560) (c:=19668910080) (lo:=868207657) (mid:=868223136) (hi:=868243725) (u:=15479) (v:=20589) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668274876=868217112 :=
  positive_midpoint (a:=19668049920) (b:=19668274876) (c:=19668418560) (lo:=868207657) (mid:=868217112) (hi:=868223136) (u:=9455) (v:=6024) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668172800=868212836 :=
  positive_midpoint (a:=19668049920) (b:=19668172800) (c:=19668274876) (lo:=868207657) (mid:=868212836) (hi:=868217112) (u:=5179) (v:=4276) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668295680=868217941 :=
  positive_midpoint (a:=19668274876) (b:=19668295680) (c:=19668418560) (lo:=868217112) (mid:=868217941) (hi:=868223136) (u:=829) (v:=5195) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668664320=868233412 :=
  positive_midpoint (a:=19668418560) (b:=19668664320) (c:=19668910080) (lo:=868223136) (mid:=868233412) (hi:=868243725) (u:=10276) (v:=10313) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668541440=868228295 :=
  positive_midpoint (a:=19668418560) (b:=19668541440) (c:=19668664320) (lo:=868223136) (mid:=868228295) (hi:=868233412) (u:=5159) (v:=5117) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19668787200=868238576 :=
  positive_midpoint (a:=19668664320) (b:=19668787200) (c:=19668910080) (lo:=868233412) (mid:=868238576) (hi:=868243725) (u:=5164) (v:=5149) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669401600=868264470 :=
  positive_midpoint (a:=19668910080) (b:=19669401600) (c:=19669822362) (lo:=868243725) (mid:=868264470) (hi:=868282051) (u:=20745) (v:=17581) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669155840=868254138 :=
  positive_midpoint (a:=19668910080) (b:=19669155840) (c:=19669401600) (lo:=868243725) (mid:=868254138) (hi:=868264470) (u:=10413) (v:=10332) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669032960=868248940 :=
  positive_midpoint (a:=19668910080) (b:=19669032960) (c:=19669155840) (lo:=868243725) (mid:=868248940) (hi:=868254138) (u:=5215) (v:=5198) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669278720=868259286 :=
  positive_midpoint (a:=19669155840) (b:=19669278720) (c:=19669401600) (lo:=868254138) (mid:=868259286) (hi:=868264470) (u:=5148) (v:=5184) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669647360=868274687 :=
  positive_midpoint (a:=19669401600) (b:=19669647360) (c:=19669822362) (lo:=868264470) (mid:=868274687) (hi:=868282051) (u:=10217) (v:=7364) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669524480=868269584 :=
  positive_midpoint (a:=19669401600) (b:=19669524480) (c:=19669647360) (lo:=868264470) (mid:=868269584) (hi:=868274687) (u:=5114) (v:=5103) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669770240=868279855 :=
  positive_midpoint (a:=19669647360) (b:=19669770240) (c:=19669822362) (lo:=868274687) (mid:=868279855) (hi:=868282051) (u:=5168) (v:=2196) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank508559FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19663401886:ℕ).primeCounting=868011374 := c64 h0 h1
theorem rank508549FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19663788543:ℕ).primeCounting=868027635 := c68 h0 h1
theorem rank508531FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19664484564:ℕ).primeCounting=868056859 := c74 h0 h1
theorem rank508517FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19665025948:ℕ).primeCounting=868079773 := c80 h0 h1
theorem rank508513FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19665180634:ℕ).primeCounting=868086380 := c82 h0 h1
theorem rank508499FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19665722056:ℕ).primeCounting=868109415 := c88 h0 h1
theorem rank508489FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19666108804:ℕ).primeCounting=868125750 := c92 h0 h1
theorem rank508477FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19666572922:ℕ).primeCounting=868145169 := c96 h0 h1
theorem rank508471FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19666804989:ℕ).primeCounting=868155027 := c99 h0 h1
theorem rank508451FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19667578586:ℕ).primeCounting=868187930 := c107 h0 h1
theorem rank508439FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19668042774:ℕ).primeCounting=868207367 := c111 h0 h1
theorem rank508433FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19668274875:ℕ).primeCounting=868217112 := c114 h0 h1
end ConfirmedCensus19656990720To20160307200
