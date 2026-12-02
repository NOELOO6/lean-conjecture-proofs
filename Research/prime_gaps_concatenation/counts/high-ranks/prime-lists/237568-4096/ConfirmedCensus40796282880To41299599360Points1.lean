module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c96 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807587840=1745024475 :=
  positive_midpoint (a:=40803778560) (b:=40807587840) (c:=40811274240) (lo:=1744868264) (mid:=1745024475) (hi:=1745175104) (u:=156211) (v:=150629) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805621760=1744943921 :=
  positive_midpoint (a:=40803778560) (b:=40805621760) (c:=40807587840) (lo:=1744868264) (mid:=1744943921) (hi:=1745024475) (u:=75657) (v:=80554) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804638720=1744903662 :=
  positive_midpoint (a:=40803778560) (b:=40804638720) (c:=40805621760) (lo:=1744868264) (mid:=1744903662) (hi:=1744943921) (u:=35398) (v:=40259) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804270080=1744888583 :=
  positive_midpoint (a:=40803778560) (b:=40804270080) (c:=40804638720) (lo:=1744868264) (mid:=1744888583) (hi:=1744903662) (u:=20319) (v:=15079) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804024320=1744878442 :=
  positive_midpoint (a:=40803778560) (b:=40804024320) (c:=40804270080) (lo:=1744868264) (mid:=1744878442) (hi:=1744888583) (u:=10178) (v:=10141) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803901440=1744873391 :=
  positive_midpoint (a:=40803778560) (b:=40803901440) (c:=40804024320) (lo:=1744868264) (mid:=1744873391) (hi:=1744878442) (u:=5127) (v:=5051) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804147200=1744883453 :=
  positive_midpoint (a:=40804024320) (b:=40804147200) (c:=40804270080) (lo:=1744878442) (mid:=1744883453) (hi:=1744888583) (u:=5011) (v:=5130) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804501553=1744898065 :=
  positive_midpoint (a:=40804270080) (b:=40804501553) (c:=40804638720) (lo:=1744888583) (mid:=1744898065) (hi:=1744903662) (u:=9482) (v:=5597) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804392960=1744893616 :=
  positive_midpoint (a:=40804270080) (b:=40804392960) (c:=40804501553) (lo:=1744888583) (mid:=1744893616) (hi:=1744898065) (u:=5033) (v:=4449) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804515840=1744898669 :=
  positive_midpoint (a:=40804501553) (b:=40804515840) (c:=40804638720) (lo:=1744898065) (mid:=1744898669) (hi:=1744903662) (u:=604) (v:=4993) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805130240=1744923811 :=
  positive_midpoint (a:=40804638720) (b:=40805130240) (c:=40805621760) (lo:=1744903662) (mid:=1744923811) (hi:=1744943921) (u:=20149) (v:=20110) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804884480=1744913734 :=
  positive_midpoint (a:=40804638720) (b:=40804884480) (c:=40805130240) (lo:=1744903662) (mid:=1744913734) (hi:=1744923811) (u:=10072) (v:=10077) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40804761600=1744908665 :=
  positive_midpoint (a:=40804638720) (b:=40804761600) (c:=40804884480) (lo:=1744903662) (mid:=1744908665) (hi:=1744913734) (u:=5003) (v:=5069) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805007360=1744918775 :=
  positive_midpoint (a:=40804884480) (b:=40805007360) (c:=40805130240) (lo:=1744913734) (mid:=1744918775) (hi:=1744923811) (u:=5041) (v:=5036) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805376000=1744933974 :=
  positive_midpoint (a:=40805130240) (b:=40805376000) (c:=40805621760) (lo:=1744923811) (mid:=1744933974) (hi:=1744943921) (u:=10163) (v:=9947) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805253120=1744928919 :=
  positive_midpoint (a:=40805130240) (b:=40805253120) (c:=40805376000) (lo:=1744923811) (mid:=1744928919) (hi:=1744933974) (u:=5108) (v:=5055) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805498880=1744938953 :=
  positive_midpoint (a:=40805376000) (b:=40805498880) (c:=40805621760) (lo:=1744933974) (mid:=1744938953) (hi:=1744943921) (u:=4979) (v:=4968) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806604800=1744984173 :=
  positive_midpoint (a:=40805621760) (b:=40806604800) (c:=40807587840) (lo:=1744943921) (mid:=1744984173) (hi:=1745024475) (u:=40252) (v:=40302) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806113280=1744964064 :=
  positive_midpoint (a:=40805621760) (b:=40806113280) (c:=40806604800) (lo:=1744943921) (mid:=1744964064) (hi:=1744984173) (u:=20143) (v:=20109) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805867520=1744953998 :=
  positive_midpoint (a:=40805621760) (b:=40805867520) (c:=40806113280) (lo:=1744943921) (mid:=1744953998) (hi:=1744964064) (u:=10077) (v:=10066) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805744640=1744948972 :=
  positive_midpoint (a:=40805621760) (b:=40805744640) (c:=40805867520) (lo:=1744943921) (mid:=1744948972) (hi:=1744953998) (u:=5051) (v:=5026) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40805990400=1744958953 :=
  positive_midpoint (a:=40805867520) (b:=40805990400) (c:=40806113280) (lo:=1744953998) (mid:=1744958953) (hi:=1744964064) (u:=4955) (v:=5111) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806359040=1744974033 :=
  positive_midpoint (a:=40806113280) (b:=40806359040) (c:=40806604800) (lo:=1744964064) (mid:=1744974033) (hi:=1744984173) (u:=9969) (v:=10140) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806236160=1744969082 :=
  positive_midpoint (a:=40806113280) (b:=40806236160) (c:=40806359040) (lo:=1744964064) (mid:=1744969082) (hi:=1744974033) (u:=5018) (v:=4951) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806481920=1744979047 :=
  positive_midpoint (a:=40806359040) (b:=40806481920) (c:=40806604800) (lo:=1744974033) (mid:=1744979047) (hi:=1744984173) (u:=5014) (v:=5126) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807096320=1745004287 :=
  positive_midpoint (a:=40806604800) (b:=40807096320) (c:=40807587840) (lo:=1744984173) (mid:=1745004287) (hi:=1745024475) (u:=20114) (v:=20188) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806850560=1744994189 :=
  positive_midpoint (a:=40806604800) (b:=40806850560) (c:=40807096320) (lo:=1744984173) (mid:=1744994189) (hi:=1745004287) (u:=10016) (v:=10098) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806727680=1744989248 :=
  positive_midpoint (a:=40806604800) (b:=40806727680) (c:=40806850560) (lo:=1744984173) (mid:=1744989248) (hi:=1744994189) (u:=5075) (v:=4941) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40806973440=1744999252 :=
  positive_midpoint (a:=40806850560) (b:=40806973440) (c:=40807096320) (lo:=1744994189) (mid:=1744999252) (hi:=1745004287) (u:=5063) (v:=5035) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807342080=1745014413 :=
  positive_midpoint (a:=40807096320) (b:=40807342080) (c:=40807587840) (lo:=1745004287) (mid:=1745014413) (hi:=1745024475) (u:=10126) (v:=10062) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807219200=1745009346 :=
  positive_midpoint (a:=40807096320) (b:=40807219200) (c:=40807342080) (lo:=1745004287) (mid:=1745009346) (hi:=1745014413) (u:=5059) (v:=5067) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807464960=1745019459 :=
  positive_midpoint (a:=40807342080) (b:=40807464960) (c:=40807587840) (lo:=1745014413) (mid:=1745019459) (hi:=1745024475) (u:=5046) (v:=5016) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809553920=1745104819 :=
  positive_midpoint (a:=40807587840) (b:=40809553920) (c:=40811274240) (lo:=1745024475) (mid:=1745104819) (hi:=1745175104) (u:=80344) (v:=70285) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808570880=1745064573 :=
  positive_midpoint (a:=40807587840) (b:=40808570880) (c:=40809553920) (lo:=1745024475) (mid:=1745064573) (hi:=1745104819) (u:=40098) (v:=40246) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808079360=1745044532 :=
  positive_midpoint (a:=40807587840) (b:=40808079360) (c:=40808570880) (lo:=1745024475) (mid:=1745044532) (hi:=1745064573) (u:=20057) (v:=20041) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807833600=1745034474 :=
  positive_midpoint (a:=40807587840) (b:=40807833600) (c:=40808079360) (lo:=1745024475) (mid:=1745034474) (hi:=1745044532) (u:=9999) (v:=10058) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807710720=1745029484 :=
  positive_midpoint (a:=40807587840) (b:=40807710720) (c:=40807833600) (lo:=1745024475) (mid:=1745029484) (hi:=1745034474) (u:=5009) (v:=4990) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40807956480=1745039451 :=
  positive_midpoint (a:=40807833600) (b:=40807956480) (c:=40808079360) (lo:=1745034474) (mid:=1745039451) (hi:=1745044532) (u:=4977) (v:=5081) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808325120=1745054551 :=
  positive_midpoint (a:=40808079360) (b:=40808325120) (c:=40808570880) (lo:=1745044532) (mid:=1745054551) (hi:=1745064573) (u:=10019) (v:=10022) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808202240=1745049546 :=
  positive_midpoint (a:=40808079360) (b:=40808202240) (c:=40808325120) (lo:=1745044532) (mid:=1745049546) (hi:=1745054551) (u:=5014) (v:=5005) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808448000=1745059539 :=
  positive_midpoint (a:=40808325120) (b:=40808448000) (c:=40808570880) (lo:=1745054551) (mid:=1745059539) (hi:=1745064573) (u:=4988) (v:=5034) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809062400=1745084713 :=
  positive_midpoint (a:=40808570880) (b:=40809062400) (c:=40809553920) (lo:=1745064573) (mid:=1745084713) (hi:=1745104819) (u:=20140) (v:=20106) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808816640=1745074601 :=
  positive_midpoint (a:=40808570880) (b:=40808816640) (c:=40809062400) (lo:=1745064573) (mid:=1745074601) (hi:=1745084713) (u:=10028) (v:=10112) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808693760=1745069581 :=
  positive_midpoint (a:=40808570880) (b:=40808693760) (c:=40808816640) (lo:=1745064573) (mid:=1745069581) (hi:=1745074601) (u:=5008) (v:=5020) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40808939520=1745079681 :=
  positive_midpoint (a:=40808816640) (b:=40808939520) (c:=40809062400) (lo:=1745074601) (mid:=1745079681) (hi:=1745084713) (u:=5080) (v:=5032) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809308160=1745094728 :=
  positive_midpoint (a:=40809062400) (b:=40809308160) (c:=40809553920) (lo:=1745084713) (mid:=1745094728) (hi:=1745104819) (u:=10015) (v:=10091) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809185280=1745089738 :=
  positive_midpoint (a:=40809062400) (b:=40809185280) (c:=40809308160) (lo:=1745084713) (mid:=1745089738) (hi:=1745094728) (u:=5025) (v:=4990) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809431040=1745099781 :=
  positive_midpoint (a:=40809308160) (b:=40809431040) (c:=40809553920) (lo:=1745094728) (mid:=1745099781) (hi:=1745104819) (u:=5053) (v:=5038) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810414080=1745139951 :=
  positive_midpoint (a:=40809553920) (b:=40810414080) (c:=40811274240) (lo:=1745104819) (mid:=1745139951) (hi:=1745175104) (u:=35132) (v:=35153) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809922560=1745119840 :=
  positive_midpoint (a:=40809553920) (b:=40809922560) (c:=40810414080) (lo:=1745104819) (mid:=1745119840) (hi:=1745139951) (u:=15021) (v:=20111) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809799680=1745114840 :=
  positive_midpoint (a:=40809553920) (b:=40809799680) (c:=40809922560) (lo:=1745104819) (mid:=1745114840) (hi:=1745119840) (u:=10021) (v:=5000) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809676800=1745109886 :=
  positive_midpoint (a:=40809553920) (b:=40809676800) (c:=40809799680) (lo:=1745104819) (mid:=1745109886) (hi:=1745114840) (u:=5067) (v:=4954) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40809830272=1745116074 :=
  positive_midpoint (a:=40809799680) (b:=40809830272) (c:=40809922560) (lo:=1745114840) (mid:=1745116074) (hi:=1745119840) (u:=1234) (v:=3766) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810168320=1745129980 :=
  positive_midpoint (a:=40809922560) (b:=40810168320) (c:=40810414080) (lo:=1745119840) (mid:=1745129980) (hi:=1745139951) (u:=10140) (v:=9971) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810045440=1745124955 :=
  positive_midpoint (a:=40809922560) (b:=40810045440) (c:=40810168320) (lo:=1745119840) (mid:=1745124955) (hi:=1745129980) (u:=5115) (v:=5025) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810291200=1745134992 :=
  positive_midpoint (a:=40810168320) (b:=40810291200) (c:=40810414080) (lo:=1745129980) (mid:=1745134992) (hi:=1745139951) (u:=5012) (v:=4959) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810829562=1745156963 :=
  positive_midpoint (a:=40810414080) (b:=40810829562) (c:=40811274240) (lo:=1745139951) (mid:=1745156963) (hi:=1745175104) (u:=17012) (v:=18141) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810659840=1745149967 :=
  positive_midpoint (a:=40810414080) (b:=40810659840) (c:=40810829562) (lo:=1745139951) (mid:=1745149967) (hi:=1745156963) (u:=10016) (v:=6996) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810536960=1745144950 :=
  positive_midpoint (a:=40810414080) (b:=40810536960) (c:=40810659840) (lo:=1745139951) (mid:=1745144950) (hi:=1745149967) (u:=4999) (v:=5017) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810782720=1745155040 :=
  positive_midpoint (a:=40810659840) (b:=40810782720) (c:=40810829562) (lo:=1745149967) (mid:=1745155040) (hi:=1745156963) (u:=5073) (v:=1923) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811028480=1745165044 :=
  positive_midpoint (a:=40810829562) (b:=40811028480) (c:=40811274240) (lo:=1745156963) (mid:=1745165044) (hi:=1745175104) (u:=8081) (v:=10060) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40810905600=1745160068 :=
  positive_midpoint (a:=40810829562) (b:=40810905600) (c:=40811028480) (lo:=1745156963) (mid:=1745160068) (hi:=1745165044) (u:=3105) (v:=4976) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811151360=1745170052 :=
  positive_midpoint (a:=40811028480) (b:=40811151360) (c:=40811274240) (lo:=1745165044) (mid:=1745170052) (hi:=1745175104) (u:=5008) (v:=5052) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank245071FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40804501552:ℕ).primeCounting=1744898065 := c70 h0 h1
theorem rank245039FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40809830271:ℕ).primeCounting=1745116074 := c115 h0 h1
theorem rank245033FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40810829561:ℕ).primeCounting=1745156963 := c124 h0 h1
end ConfirmedCensus40796282880To41299599360
