module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c96 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176524800=931751693 :=
  positive_midpoint (a:=21173329920) (b:=21176524800) (c:=21179842560) (lo:=931617469) (mid:=931751693) (hi:=931891131) (u:=134224) (v:=139438) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174927360=931684444 :=
  positive_midpoint (a:=21173329920) (b:=21174927360) (c:=21176524800) (lo:=931617469) (mid:=931684444) (hi:=931751693) (u:=66975) (v:=67249) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174190080=931653448 :=
  positive_midpoint (a:=21173329920) (b:=21174190080) (c:=21174927360) (lo:=931617469) (mid:=931653448) (hi:=931684444) (u:=35979) (v:=30996) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173698560=931632858 :=
  positive_midpoint (a:=21173329920) (b:=21173698560) (c:=21174190080) (lo:=931617469) (mid:=931632858) (hi:=931653448) (u:=15389) (v:=20590) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173476410=931623583 :=
  positive_midpoint (a:=21173329920) (b:=21173476410) (c:=21173698560) (lo:=931617469) (mid:=931623583) (hi:=931632858) (u:=6114) (v:=9275) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173452800=931622610 :=
  positive_midpoint (a:=21173329920) (b:=21173452800) (c:=21173476410) (lo:=931617469) (mid:=931622610) (hi:=931623583) (u:=5141) (v:=973) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173575680=931627753 :=
  positive_midpoint (a:=21173476410) (b:=21173575680) (c:=21173698560) (lo:=931623583) (mid:=931627753) (hi:=931632858) (u:=4170) (v:=5105) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173944320=931643166 :=
  positive_midpoint (a:=21173698560) (b:=21173944320) (c:=21174190080) (lo:=931632858) (mid:=931643166) (hi:=931653448) (u:=10308) (v:=10282) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173821440=931637961 :=
  positive_midpoint (a:=21173698560) (b:=21173821440) (c:=21173944320) (lo:=931632858) (mid:=931637961) (hi:=931643166) (u:=5103) (v:=5205) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174067200=931648335 :=
  positive_midpoint (a:=21173944320) (b:=21174067200) (c:=21174190080) (lo:=931643166) (mid:=931648335) (hi:=931653448) (u:=5169) (v:=5113) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174558720=931668850 :=
  positive_midpoint (a:=21174190080) (b:=21174558720) (c:=21174927360) (lo:=931653448) (mid:=931668850) (hi:=931684444) (u:=15402) (v:=15594) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174312960=931658595 :=
  positive_midpoint (a:=21174190080) (b:=21174312960) (c:=21174558720) (lo:=931653448) (mid:=931658595) (hi:=931668850) (u:=5147) (v:=10255) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174193740=931653602 :=
  positive_midpoint (a:=21174190080) (b:=21174193740) (c:=21174312960) (lo:=931653448) (mid:=931653602) (hi:=931658595) (u:=154) (v:=4993) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174435840=931663734 :=
  positive_midpoint (a:=21174312960) (b:=21174435840) (c:=21174558720) (lo:=931658595) (mid:=931663734) (hi:=931668850) (u:=5139) (v:=5116) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174731770=931676197 :=
  positive_midpoint (a:=21174558720) (b:=21174731770) (c:=21174927360) (lo:=931668850) (mid:=931676197) (hi:=931684444) (u:=7347) (v:=8247) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174681600=931674064 :=
  positive_midpoint (a:=21174558720) (b:=21174681600) (c:=21174731770) (lo:=931668850) (mid:=931674064) (hi:=931676197) (u:=5214) (v:=2133) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21174804480=931679280 :=
  positive_midpoint (a:=21174731770) (b:=21174804480) (c:=21174927360) (lo:=931676197) (mid:=931679280) (hi:=931684444) (u:=3083) (v:=5164) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175541760=931710355 :=
  positive_midpoint (a:=21174927360) (b:=21175541760) (c:=21176524800) (lo:=931684444) (mid:=931710355) (hi:=931751693) (u:=25911) (v:=41338) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175269826=931698826 :=
  positive_midpoint (a:=21174927360) (b:=21175269826) (c:=21175541760) (lo:=931684444) (mid:=931698826) (hi:=931710355) (u:=14382) (v:=11529) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175090471=931691263 :=
  positive_midpoint (a:=21174927360) (b:=21175090471) (c:=21175269826) (lo:=931684444) (mid:=931691263) (hi:=931698826) (u:=6819) (v:=7563) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175050240=931689541 :=
  positive_midpoint (a:=21174927360) (b:=21175050240) (c:=21175090471) (lo:=931684444) (mid:=931689541) (hi:=931691263) (u:=5097) (v:=1722) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175173120=931694701 :=
  positive_midpoint (a:=21175090471) (b:=21175173120) (c:=21175269826) (lo:=931691263) (mid:=931694701) (hi:=931698826) (u:=3438) (v:=4125) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175359505=931702630 :=
  positive_midpoint (a:=21175269826) (b:=21175359505) (c:=21175541760) (lo:=931698826) (mid:=931702630) (hi:=931710355) (u:=3804) (v:=7725) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175296000=931699967 :=
  positive_midpoint (a:=21175269826) (b:=21175296000) (c:=21175359505) (lo:=931698826) (mid:=931699967) (hi:=931702630) (u:=1141) (v:=2663) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175418880=931705195 :=
  positive_midpoint (a:=21175359505) (b:=21175418880) (c:=21175541760) (lo:=931702630) (mid:=931705195) (hi:=931710355) (u:=2565) (v:=5160) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176033280=931731044 :=
  positive_midpoint (a:=21175541760) (b:=21176033280) (c:=21176524800) (lo:=931710355) (mid:=931731044) (hi:=931751693) (u:=20689) (v:=20649) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175787520=931720651 :=
  positive_midpoint (a:=21175541760) (b:=21175787520) (c:=21176033280) (lo:=931710355) (mid:=931720651) (hi:=931731044) (u:=10296) (v:=10393) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175664640=931715537 :=
  positive_midpoint (a:=21175541760) (b:=21175664640) (c:=21175787520) (lo:=931710355) (mid:=931715537) (hi:=931720651) (u:=5182) (v:=5114) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21175910400=931725753 :=
  positive_midpoint (a:=21175787520) (b:=21175910400) (c:=21176033280) (lo:=931720651) (mid:=931725753) (hi:=931731044) (u:=5102) (v:=5291) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176279040=931741338 :=
  positive_midpoint (a:=21176033280) (b:=21176279040) (c:=21176524800) (lo:=931731044) (mid:=931741338) (hi:=931751693) (u:=10294) (v:=10355) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176156160=931736181 :=
  positive_midpoint (a:=21176033280) (b:=21176156160) (c:=21176279040) (lo:=931731044) (mid:=931736181) (hi:=931741338) (u:=5137) (v:=5157) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176401920=931746552 :=
  positive_midpoint (a:=21176279040) (b:=21176401920) (c:=21176524800) (lo:=931741338) (mid:=931746552) (hi:=931751693) (u:=5214) (v:=5141) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178245120=931823832 :=
  positive_midpoint (a:=21176524800) (b:=21178245120) (c:=21179842560) (lo:=931751693) (mid:=931823832) (hi:=931891131) (u:=72139) (v:=67299) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177507840=931792950 :=
  positive_midpoint (a:=21176524800) (b:=21177507840) (c:=21178245120) (lo:=931751693) (mid:=931792950) (hi:=931823832) (u:=41257) (v:=30882) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177016320=931772447 :=
  positive_midpoint (a:=21176524800) (b:=21177016320) (c:=21177507840) (lo:=931751693) (mid:=931772447) (hi:=931792950) (u:=20754) (v:=20503) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176770560=931762041 :=
  positive_midpoint (a:=21176524800) (b:=21176770560) (c:=21177016320) (lo:=931751693) (mid:=931762041) (hi:=931772447) (u:=10348) (v:=10406) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176647680=931756874 :=
  positive_midpoint (a:=21176524800) (b:=21176647680) (c:=21176770560) (lo:=931751693) (mid:=931756874) (hi:=931762041) (u:=5181) (v:=5167) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21176893440=931767258 :=
  positive_midpoint (a:=21176770560) (b:=21176893440) (c:=21177016320) (lo:=931762041) (mid:=931767258) (hi:=931772447) (u:=5217) (v:=5189) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177262080=931782709 :=
  positive_midpoint (a:=21177016320) (b:=21177262080) (c:=21177507840) (lo:=931772447) (mid:=931782709) (hi:=931792950) (u:=10262) (v:=10241) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177139200=931777561 :=
  positive_midpoint (a:=21177016320) (b:=21177139200) (c:=21177262080) (lo:=931772447) (mid:=931777561) (hi:=931782709) (u:=5114) (v:=5148) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177384960=931787845 :=
  positive_midpoint (a:=21177262080) (b:=21177384960) (c:=21177507840) (lo:=931782709) (mid:=931787845) (hi:=931792950) (u:=5136) (v:=5105) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177876480=931808432 :=
  positive_midpoint (a:=21177507840) (b:=21177876480) (c:=21178245120) (lo:=931792950) (mid:=931808432) (hi:=931823832) (u:=15482) (v:=15400) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177753600=931803262 :=
  positive_midpoint (a:=21177507840) (b:=21177753600) (c:=21177876480) (lo:=931792950) (mid:=931803262) (hi:=931808432) (u:=10312) (v:=5170) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177630720=931798109 :=
  positive_midpoint (a:=21177507840) (b:=21177630720) (c:=21177753600) (lo:=931792950) (mid:=931798109) (hi:=931803262) (u:=5159) (v:=5153) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177781120=931804452 :=
  positive_midpoint (a:=21177753600) (b:=21177781120) (c:=21177876480) (lo:=931803262) (mid:=931804452) (hi:=931808432) (u:=1190) (v:=3980) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177999360=931813497 :=
  positive_midpoint (a:=21177876480) (b:=21177999360) (c:=21178245120) (lo:=931808432) (mid:=931813497) (hi:=931823832) (u:=5065) (v:=10335) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21177960521=931811869 :=
  positive_midpoint (a:=21177876480) (b:=21177960521) (c:=21177999360) (lo:=931808432) (mid:=931811869) (hi:=931813497) (u:=3437) (v:=1628) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178122240=931818666 :=
  positive_midpoint (a:=21177999360) (b:=21178122240) (c:=21178245120) (lo:=931813497) (mid:=931818666) (hi:=931823832) (u:=5169) (v:=5166) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179126700=931860866 :=
  positive_midpoint (a:=21178245120) (b:=21179126700) (c:=21179842560) (lo:=931823832) (mid:=931860866) (hi:=931891131) (u:=37034) (v:=30265) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178736640=931844521 :=
  positive_midpoint (a:=21178245120) (b:=21178736640) (c:=21179126700) (lo:=931823832) (mid:=931844521) (hi:=931860866) (u:=20689) (v:=16345) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178490880=931834202 :=
  positive_midpoint (a:=21178245120) (b:=21178490880) (c:=21178736640) (lo:=931823832) (mid:=931834202) (hi:=931844521) (u:=10370) (v:=10319) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178368000=931829058 :=
  positive_midpoint (a:=21178245120) (b:=21178368000) (c:=21178490880) (lo:=931823832) (mid:=931829058) (hi:=931834202) (u:=5226) (v:=5144) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178613760=931839371 :=
  positive_midpoint (a:=21178490880) (b:=21178613760) (c:=21178736640) (lo:=931834202) (mid:=931839371) (hi:=931844521) (u:=5169) (v:=5150) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178982400=931854849 :=
  positive_midpoint (a:=21178736640) (b:=21178982400) (c:=21179126700) (lo:=931844521) (mid:=931854849) (hi:=931860866) (u:=10328) (v:=6017) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21178859520=931849717 :=
  positive_midpoint (a:=21178736640) (b:=21178859520) (c:=21178982400) (lo:=931844521) (mid:=931849717) (hi:=931854849) (u:=5196) (v:=5132) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179105280=931859978 :=
  positive_midpoint (a:=21178982400) (b:=21179105280) (c:=21179126700) (lo:=931854849) (mid:=931859978) (hi:=931860866) (u:=5129) (v:=888) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179473920=931875636 :=
  positive_midpoint (a:=21179126700) (b:=21179473920) (c:=21179842560) (lo:=931860866) (mid:=931875636) (hi:=931891131) (u:=14770) (v:=15495) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179306124=931868472 :=
  positive_midpoint (a:=21179126700) (b:=21179306124) (c:=21179473920) (lo:=931860866) (mid:=931868472) (hi:=931875636) (u:=7606) (v:=7164) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179228160=931865137 :=
  positive_midpoint (a:=21179126700) (b:=21179228160) (c:=21179306124) (lo:=931860866) (mid:=931865137) (hi:=931868472) (u:=4271) (v:=3335) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179351040=931870407 :=
  positive_midpoint (a:=21179306124) (b:=21179351040) (c:=21179473920) (lo:=931868472) (mid:=931870407) (hi:=931875636) (u:=1935) (v:=5229) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179664981=931883644 :=
  positive_midpoint (a:=21179473920) (b:=21179664981) (c:=21179842560) (lo:=931875636) (mid:=931883644) (hi:=931891131) (u:=8008) (v:=7487) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179596800=931880790 :=
  positive_midpoint (a:=21179473920) (b:=21179596800) (c:=21179664981) (lo:=931875636) (mid:=931880790) (hi:=931883644) (u:=5154) (v:=2854) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179719680=931885964 :=
  positive_midpoint (a:=21179664981) (b:=21179719680) (c:=21179842560) (lo:=931883644) (mid:=931885964) (hi:=931891131) (u:=2320) (v:=5167) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank472289FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21173476409:ℕ).primeCounting=931623583 := c66 h0 h1
theorem rank472273FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21174193739:ℕ).primeCounting=931653602 := c73 h0 h1
theorem rank472261FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21174731769:ℕ).primeCounting=931676197 := c78 h0 h1
theorem rank472253FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21175090470:ℕ).primeCounting=931691263 := c82 h0 h1
theorem rank472249FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21175269825:ℕ).primeCounting=931698826 := c84 h0 h1
theorem rank472247FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21175359504:ℕ).primeCounting=931702630 := c86 h0 h1
theorem rank472193FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21177781119:ℕ).primeCounting=931804452 := c107 h0 h1
theorem rank472189FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21177960520:ℕ).primeCounting=931811869 := c109 h0 h1
theorem rank472163FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21179126699:ℕ).primeCounting=931860866 := c120 h0 h1
theorem rank472159FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21179306123:ℕ).primeCounting=931868472 := c122 h0 h1
theorem rank472151FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21179664980:ℕ).primeCounting=931883644 := c126 h0 h1
end ConfirmedCensus21166940160To21670256640
