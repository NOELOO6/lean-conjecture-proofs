module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c96 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814220800=1786203257 :=
  positive_midpoint (a:=41810534400) (b:=41814220800) (c:=41817907200) (lo:=1786052269) (mid:=1786203257) (hi:=1786353723) (u:=150988) (v:=150466) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812254720=1786122728 :=
  positive_midpoint (a:=41810534400) (b:=41812254720) (c:=41814220800) (lo:=1786052269) (mid:=1786122728) (hi:=1786203257) (u:=70459) (v:=80529) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811394560=1786087464 :=
  positive_midpoint (a:=41810534400) (b:=41811394560) (c:=41812254720) (lo:=1786052269) (mid:=1786087464) (hi:=1786122728) (u:=35195) (v:=35264) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811025920=1786072439 :=
  positive_midpoint (a:=41810534400) (b:=41811025920) (c:=41811394560) (lo:=1786052269) (mid:=1786072439) (hi:=1786087464) (u:=20170) (v:=15025) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810780160=1786062276 :=
  positive_midpoint (a:=41810534400) (b:=41810780160) (c:=41811025920) (lo:=1786052269) (mid:=1786062276) (hi:=1786072439) (u:=10007) (v:=10163) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810657280=1786057242 :=
  positive_midpoint (a:=41810534400) (b:=41810657280) (c:=41810780160) (lo:=1786052269) (mid:=1786057242) (hi:=1786062276) (u:=4973) (v:=5034) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810903040=1786067368 :=
  positive_midpoint (a:=41810780160) (b:=41810903040) (c:=41811025920) (lo:=1786062276) (mid:=1786067368) (hi:=1786072439) (u:=5092) (v:=5071) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811148800=1786077409 :=
  positive_midpoint (a:=41811025920) (b:=41811148800) (c:=41811394560) (lo:=1786072439) (mid:=1786077409) (hi:=1786087464) (u:=4970) (v:=10055) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811089138=1786074986 :=
  positive_midpoint (a:=41811025920) (b:=41811089138) (c:=41811148800) (lo:=1786072439) (mid:=1786074986) (hi:=1786077409) (u:=2547) (v:=2423) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811271680=1786082460 :=
  positive_midpoint (a:=41811148800) (b:=41811271680) (c:=41811394560) (lo:=1786077409) (mid:=1786082460) (hi:=1786087464) (u:=5051) (v:=5004) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811788416=1786103536 :=
  positive_midpoint (a:=41811394560) (b:=41811788416) (c:=41812254720) (lo:=1786087464) (mid:=1786103536) (hi:=1786122728) (u:=16072) (v:=19192) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811640320=1786097494 :=
  positive_midpoint (a:=41811394560) (b:=41811640320) (c:=41811788416) (lo:=1786087464) (mid:=1786097494) (hi:=1786103536) (u:=10030) (v:=6042) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811517440=1786092487 :=
  positive_midpoint (a:=41811394560) (b:=41811517440) (c:=41811640320) (lo:=1786087464) (mid:=1786092487) (hi:=1786097494) (u:=5023) (v:=5007) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811763200=1786102495 :=
  positive_midpoint (a:=41811640320) (b:=41811763200) (c:=41811788416) (lo:=1786097494) (mid:=1786102495) (hi:=1786103536) (u:=5001) (v:=1041) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812008960=1786112596 :=
  positive_midpoint (a:=41811788416) (b:=41812008960) (c:=41812254720) (lo:=1786103536) (mid:=1786112596) (hi:=1786122728) (u:=9060) (v:=10132) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41811886080=1786107589 :=
  positive_midpoint (a:=41811788416) (b:=41811886080) (c:=41812008960) (lo:=1786103536) (mid:=1786107589) (hi:=1786112596) (u:=4053) (v:=5007) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812131840=1786117665 :=
  positive_midpoint (a:=41812008960) (b:=41812131840) (c:=41812254720) (lo:=1786112596) (mid:=1786117665) (hi:=1786122728) (u:=5069) (v:=5063) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813237760=1786162895 :=
  positive_midpoint (a:=41812254720) (b:=41813237760) (c:=41814220800) (lo:=1786122728) (mid:=1786162895) (hi:=1786203257) (u:=40167) (v:=40362) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812746240=1786142862 :=
  positive_midpoint (a:=41812254720) (b:=41812746240) (c:=41813237760) (lo:=1786122728) (mid:=1786142862) (hi:=1786162895) (u:=20134) (v:=20033) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812500480=1786132789 :=
  positive_midpoint (a:=41812254720) (b:=41812500480) (c:=41812746240) (lo:=1786122728) (mid:=1786132789) (hi:=1786142862) (u:=10061) (v:=10073) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812377600=1786127779 :=
  positive_midpoint (a:=41812254720) (b:=41812377600) (c:=41812500480) (lo:=1786122728) (mid:=1786127779) (hi:=1786132789) (u:=5051) (v:=5010) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812623360=1786137804 :=
  positive_midpoint (a:=41812500480) (b:=41812623360) (c:=41812746240) (lo:=1786132789) (mid:=1786137804) (hi:=1786142862) (u:=5015) (v:=5058) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812992000=1786152807 :=
  positive_midpoint (a:=41812746240) (b:=41812992000) (c:=41813237760) (lo:=1786142862) (mid:=1786152807) (hi:=1786162895) (u:=9945) (v:=10088) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41812869120=1786147835 :=
  positive_midpoint (a:=41812746240) (b:=41812869120) (c:=41812992000) (lo:=1786142862) (mid:=1786147835) (hi:=1786152807) (u:=4973) (v:=4972) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813114880=1786157914 :=
  positive_midpoint (a:=41812992000) (b:=41813114880) (c:=41813237760) (lo:=1786152807) (mid:=1786157914) (hi:=1786162895) (u:=5107) (v:=4981) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813729280=1786183143 :=
  positive_midpoint (a:=41813237760) (b:=41813729280) (c:=41814220800) (lo:=1786162895) (mid:=1786183143) (hi:=1786203257) (u:=20248) (v:=20114) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813483520=1786173058 :=
  positive_midpoint (a:=41813237760) (b:=41813483520) (c:=41813729280) (lo:=1786162895) (mid:=1786173058) (hi:=1786183143) (u:=10163) (v:=10085) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813360640=1786168004 :=
  positive_midpoint (a:=41813237760) (b:=41813360640) (c:=41813483520) (lo:=1786162895) (mid:=1786168004) (hi:=1786173058) (u:=5109) (v:=5054) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813606400=1786178127 :=
  positive_midpoint (a:=41813483520) (b:=41813606400) (c:=41813729280) (lo:=1786173058) (mid:=1786178127) (hi:=1786183143) (u:=5069) (v:=5016) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813975040=1786193158 :=
  positive_midpoint (a:=41813729280) (b:=41813975040) (c:=41814220800) (lo:=1786183143) (mid:=1786193158) (hi:=1786203257) (u:=10015) (v:=10099) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41813852160=1786188165 :=
  positive_midpoint (a:=41813729280) (b:=41813852160) (c:=41813975040) (lo:=1786183143) (mid:=1786188165) (hi:=1786193158) (u:=5022) (v:=4993) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814097920=1786198302 :=
  positive_midpoint (a:=41813975040) (b:=41814097920) (c:=41814220800) (lo:=1786193158) (mid:=1786198302) (hi:=1786203257) (u:=5144) (v:=4955) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816064000=1786278499 :=
  positive_midpoint (a:=41814220800) (b:=41816064000) (c:=41817907200) (lo:=1786203257) (mid:=1786278499) (hi:=1786353723) (u:=75242) (v:=75224) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815203840=1786243447 :=
  positive_midpoint (a:=41814220800) (b:=41815203840) (c:=41816064000) (lo:=1786203257) (mid:=1786243447) (hi:=1786278499) (u:=40190) (v:=35052) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814712320=1786223330 :=
  positive_midpoint (a:=41814220800) (b:=41814712320) (c:=41815203840) (lo:=1786203257) (mid:=1786223330) (hi:=1786243447) (u:=20073) (v:=20117) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814466560=1786213237 :=
  positive_midpoint (a:=41814220800) (b:=41814466560) (c:=41814712320) (lo:=1786203257) (mid:=1786213237) (hi:=1786223330) (u:=9980) (v:=10093) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814343680=1786208312 :=
  positive_midpoint (a:=41814220800) (b:=41814343680) (c:=41814466560) (lo:=1786203257) (mid:=1786208312) (hi:=1786213237) (u:=5055) (v:=4925) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814589440=1786218253 :=
  positive_midpoint (a:=41814466560) (b:=41814589440) (c:=41814712320) (lo:=1786213237) (mid:=1786218253) (hi:=1786223330) (u:=5016) (v:=5077) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814958080=1786233328 :=
  positive_midpoint (a:=41814712320) (b:=41814958080) (c:=41815203840) (lo:=1786223330) (mid:=1786233328) (hi:=1786243447) (u:=9998) (v:=10119) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41814835200=1786228345 :=
  positive_midpoint (a:=41814712320) (b:=41814835200) (c:=41814958080) (lo:=1786223330) (mid:=1786228345) (hi:=1786233328) (u:=5015) (v:=4983) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815080960=1786238373 :=
  positive_midpoint (a:=41814958080) (b:=41815080960) (c:=41815203840) (lo:=1786233328) (mid:=1786238373) (hi:=1786243447) (u:=5045) (v:=5074) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815572480=1786258435 :=
  positive_midpoint (a:=41815203840) (b:=41815572480) (c:=41816064000) (lo:=1786243447) (mid:=1786258435) (hi:=1786278499) (u:=14988) (v:=20064) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815326720=1786248417 :=
  positive_midpoint (a:=41815203840) (b:=41815326720) (c:=41815572480) (lo:=1786243447) (mid:=1786248417) (hi:=1786258435) (u:=4970) (v:=10018) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815285160=1786246747 :=
  positive_midpoint (a:=41815203840) (b:=41815285160) (c:=41815326720) (lo:=1786243447) (mid:=1786246747) (hi:=1786248417) (u:=3300) (v:=1670) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815449600=1786253440 :=
  positive_midpoint (a:=41815326720) (b:=41815449600) (c:=41815572480) (lo:=1786248417) (mid:=1786253440) (hi:=1786258435) (u:=5023) (v:=4995) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815818240=1786268584 :=
  positive_midpoint (a:=41815572480) (b:=41815818240) (c:=41816064000) (lo:=1786258435) (mid:=1786268584) (hi:=1786278499) (u:=10149) (v:=9915) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815695360=1786263455 :=
  positive_midpoint (a:=41815572480) (b:=41815695360) (c:=41815818240) (lo:=1786258435) (mid:=1786263455) (hi:=1786268584) (u:=5020) (v:=5129) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41815941120=1786273623 :=
  positive_midpoint (a:=41815818240) (b:=41815941120) (c:=41816064000) (lo:=1786268584) (mid:=1786273623) (hi:=1786278499) (u:=5039) (v:=4876) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817033751=1786317998 :=
  positive_midpoint (a:=41816064000) (b:=41817033751) (c:=41817907200) (lo:=1786278499) (mid:=1786317998) (hi:=1786353723) (u:=39499) (v:=35725) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816555520=1786298507 :=
  positive_midpoint (a:=41816064000) (b:=41816555520) (c:=41817033751) (lo:=1786278499) (mid:=1786298507) (hi:=1786317998) (u:=20008) (v:=19491) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816309760=1786288384 :=
  positive_midpoint (a:=41816064000) (b:=41816309760) (c:=41816555520) (lo:=1786278499) (mid:=1786288384) (hi:=1786298507) (u:=9885) (v:=10123) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816186880=1786283438 :=
  positive_midpoint (a:=41816064000) (b:=41816186880) (c:=41816309760) (lo:=1786278499) (mid:=1786283438) (hi:=1786288384) (u:=4939) (v:=4946) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816432640=1786293445 :=
  positive_midpoint (a:=41816309760) (b:=41816432640) (c:=41816555520) (lo:=1786288384) (mid:=1786293445) (hi:=1786298507) (u:=5061) (v:=5062) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816801280=1786308476 :=
  positive_midpoint (a:=41816555520) (b:=41816801280) (c:=41817033751) (lo:=1786298507) (mid:=1786308476) (hi:=1786317998) (u:=9969) (v:=9522) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816678400=1786303509 :=
  positive_midpoint (a:=41816555520) (b:=41816678400) (c:=41816801280) (lo:=1786298507) (mid:=1786303509) (hi:=1786308476) (u:=5002) (v:=4967) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41816924160=1786313596 :=
  positive_midpoint (a:=41816801280) (b:=41816924160) (c:=41817033751) (lo:=1786308476) (mid:=1786313596) (hi:=1786317998) (u:=5120) (v:=4402) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817415680=1786333612 :=
  positive_midpoint (a:=41817033751) (b:=41817415680) (c:=41817907200) (lo:=1786317998) (mid:=1786333612) (hi:=1786353723) (u:=15614) (v:=20111) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817169920=1786323438 :=
  positive_midpoint (a:=41817033751) (b:=41817169920) (c:=41817415680) (lo:=1786317998) (mid:=1786323438) (hi:=1786333612) (u:=5440) (v:=10174) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817047040=1786318550 :=
  positive_midpoint (a:=41817033751) (b:=41817047040) (c:=41817169920) (lo:=1786317998) (mid:=1786318550) (hi:=1786323438) (u:=552) (v:=4888) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817292800=1786328602 :=
  positive_midpoint (a:=41817169920) (b:=41817292800) (c:=41817415680) (lo:=1786323438) (mid:=1786328602) (hi:=1786333612) (u:=5164) (v:=5010) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817661440=1786343692 :=
  positive_midpoint (a:=41817415680) (b:=41817661440) (c:=41817907200) (lo:=1786333612) (mid:=1786343692) (hi:=1786353723) (u:=10080) (v:=10031) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817538560=1786338660 :=
  positive_midpoint (a:=41817415680) (b:=41817538560) (c:=41817661440) (lo:=1786333612) (mid:=1786338660) (hi:=1786343692) (u:=5048) (v:=5032) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817784320=1786348641 :=
  positive_midpoint (a:=41817661440) (b:=41817784320) (c:=41817907200) (lo:=1786343692) (mid:=1786348641) (hi:=1786353723) (u:=4949) (v:=5082) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank239171FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41811089137:ℕ).primeCounting=1786074986 := c69 h0 h1
theorem rank239167FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41811788415:ℕ).primeCounting=1786103536 := c76 h0 h1
theorem rank239147FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41815285159:ℕ).primeCounting=1786246747 := c105 h0 h1
theorem rank239137FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41817033750:ℕ).primeCounting=1786317998 := c120 h0 h1
end ConfirmedCensus41802915840To42306232320
