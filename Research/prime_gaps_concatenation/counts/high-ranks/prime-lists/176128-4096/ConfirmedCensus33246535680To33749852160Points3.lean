module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33246535680To33749852160Boundaries
import ConfirmedCensus33246535680To33749852160Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33246535680To33749852160
theorem c224 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271234560=1435311651 :=
  positive_midpoint (a:=33267793920) (b:=33271234560) (c:=33275043840) (lo:=1435169233) (mid:=1435311651) (hi:=1435468838) (u:=142418) (v:=157187) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269391360=1435235281 :=
  positive_midpoint (a:=33267793920) (b:=33269391360) (c:=33271234560) (lo:=1435169233) (mid:=1435235281) (hi:=1435311651) (u:=66048) (v:=76370) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268654080=1435204877 :=
  positive_midpoint (a:=33267793920) (b:=33268654080) (c:=33269391360) (lo:=1435169233) (mid:=1435204877) (hi:=1435235281) (u:=35644) (v:=30404) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268162560=1435184487 :=
  positive_midpoint (a:=33267793920) (b:=33268162560) (c:=33268654080) (lo:=1435169233) (mid:=1435184487) (hi:=1435204877) (u:=15254) (v:=20390) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268017127=1435178473 :=
  positive_midpoint (a:=33267793920) (b:=33268017127) (c:=33268162560) (lo:=1435169233) (mid:=1435178473) (hi:=1435184487) (u:=9240) (v:=6014) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267916800=1435174333 :=
  positive_midpoint (a:=33267793920) (b:=33267916800) (c:=33268017127) (lo:=1435169233) (mid:=1435174333) (hi:=1435178473) (u:=5100) (v:=4140) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268039680=1435179434 :=
  positive_midpoint (a:=33268017127) (b:=33268039680) (c:=33268162560) (lo:=1435178473) (mid:=1435179434) (hi:=1435184487) (u:=961) (v:=5053) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268408320=1435194652 :=
  positive_midpoint (a:=33268162560) (b:=33268408320) (c:=33268654080) (lo:=1435184487) (mid:=1435194652) (hi:=1435204877) (u:=10165) (v:=10225) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268285440=1435189592 :=
  positive_midpoint (a:=33268162560) (b:=33268285440) (c:=33268408320) (lo:=1435184487) (mid:=1435189592) (hi:=1435194652) (u:=5105) (v:=5060) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268531200=1435199780 :=
  positive_midpoint (a:=33268408320) (b:=33268531200) (c:=33268654080) (lo:=1435194652) (mid:=1435199780) (hi:=1435204877) (u:=5128) (v:=5097) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268902559=1435215149 :=
  positive_midpoint (a:=33268654080) (b:=33268902559) (c:=33269391360) (lo:=1435204877) (mid:=1435215149) (hi:=1435235281) (u:=10272) (v:=20132) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268776960=1435209950 :=
  positive_midpoint (a:=33268654080) (b:=33268776960) (c:=33268902559) (lo:=1435204877) (mid:=1435209950) (hi:=1435215149) (u:=5073) (v:=5199) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268681197=1435205975 :=
  positive_midpoint (a:=33268654080) (b:=33268681197) (c:=33268776960) (lo:=1435204877) (mid:=1435205975) (hi:=1435209950) (u:=1098) (v:=3975) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33268899840=1435215034 :=
  positive_midpoint (a:=33268776960) (b:=33268899840) (c:=33268902559) (lo:=1435209950) (mid:=1435215034) (hi:=1435215149) (u:=5084) (v:=115) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269145600=1435225187 :=
  positive_midpoint (a:=33268902559) (b:=33269145600) (c:=33269391360) (lo:=1435215149) (mid:=1435225187) (hi:=1435235281) (u:=10038) (v:=10094) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269022720=1435220060 :=
  positive_midpoint (a:=33268902559) (b:=33269022720) (c:=33269145600) (lo:=1435215149) (mid:=1435220060) (hi:=1435225187) (u:=4911) (v:=5127) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269268480=1435230206 :=
  positive_midpoint (a:=33269145600) (b:=33269268480) (c:=33269391360) (lo:=1435225187) (mid:=1435230206) (hi:=1435235281) (u:=5019) (v:=5075) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270251520=1435270952 :=
  positive_midpoint (a:=33269391360) (b:=33270251520) (c:=33271234560) (lo:=1435235281) (mid:=1435270952) (hi:=1435311651) (u:=35671) (v:=40699) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269882880=1435255634 :=
  positive_midpoint (a:=33269391360) (b:=33269882880) (c:=33270251520) (lo:=1435235281) (mid:=1435255634) (hi:=1435270952) (u:=20353) (v:=15318) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269637120=1435245477 :=
  positive_midpoint (a:=33269391360) (b:=33269637120) (c:=33269882880) (lo:=1435235281) (mid:=1435245477) (hi:=1435255634) (u:=10196) (v:=10157) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269514240=1435240390 :=
  positive_midpoint (a:=33269391360) (b:=33269514240) (c:=33269637120) (lo:=1435235281) (mid:=1435240390) (hi:=1435245477) (u:=5109) (v:=5087) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33269760000=1435250582 :=
  positive_midpoint (a:=33269637120) (b:=33269760000) (c:=33269882880) (lo:=1435245477) (mid:=1435250582) (hi:=1435255634) (u:=5105) (v:=5052) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270128640=1435265820 :=
  positive_midpoint (a:=33269882880) (b:=33270128640) (c:=33270251520) (lo:=1435255634) (mid:=1435265820) (hi:=1435270952) (u:=10186) (v:=5132) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270005760=1435260761 :=
  positive_midpoint (a:=33269882880) (b:=33270005760) (c:=33270128640) (lo:=1435255634) (mid:=1435260761) (hi:=1435265820) (u:=5127) (v:=5059) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270230796=1435270132 :=
  positive_midpoint (a:=33270128640) (b:=33270230796) (c:=33270251520) (lo:=1435265820) (mid:=1435270132) (hi:=1435270952) (u:=4312) (v:=820) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270743040=1435291322 :=
  positive_midpoint (a:=33270251520) (b:=33270743040) (c:=33271234560) (lo:=1435270952) (mid:=1435291322) (hi:=1435311651) (u:=20370) (v:=20329) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270497280=1435281131 :=
  positive_midpoint (a:=33270251520) (b:=33270497280) (c:=33270743040) (lo:=1435270952) (mid:=1435281131) (hi:=1435291322) (u:=10179) (v:=10191) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270374400=1435276006 :=
  positive_midpoint (a:=33270251520) (b:=33270374400) (c:=33270497280) (lo:=1435270952) (mid:=1435276006) (hi:=1435281131) (u:=5054) (v:=5125) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270620160=1435286170 :=
  positive_midpoint (a:=33270497280) (b:=33270620160) (c:=33270743040) (lo:=1435281131) (mid:=1435286170) (hi:=1435291322) (u:=5039) (v:=5152) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270988800=1435301438 :=
  positive_midpoint (a:=33270743040) (b:=33270988800) (c:=33271234560) (lo:=1435291322) (mid:=1435301438) (hi:=1435311651) (u:=10116) (v:=10213) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33270865920=1435296359 :=
  positive_midpoint (a:=33270743040) (b:=33270865920) (c:=33270988800) (lo:=1435291322) (mid:=1435296359) (hi:=1435301438) (u:=5037) (v:=5079) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271111680=1435306513 :=
  positive_midpoint (a:=33270988800) (b:=33271111680) (c:=33271234560) (lo:=1435301438) (mid:=1435306513) (hi:=1435311651) (u:=5075) (v:=5138) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273077760=1435387714 :=
  positive_midpoint (a:=33271234560) (b:=33273077760) (c:=33275043840) (lo:=1435311651) (mid:=1435387714) (hi:=1435468838) (u:=76063) (v:=81124) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272094720=1435347096 :=
  positive_midpoint (a:=33271234560) (b:=33272094720) (c:=33273077760) (lo:=1435311651) (mid:=1435347096) (hi:=1435387714) (u:=35445) (v:=40618) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271603200=1435326765 :=
  positive_midpoint (a:=33271234560) (b:=33271603200) (c:=33272094720) (lo:=1435311651) (mid:=1435326765) (hi:=1435347096) (u:=15114) (v:=20331) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271480320=1435321754 :=
  positive_midpoint (a:=33271234560) (b:=33271480320) (c:=33271603200) (lo:=1435311651) (mid:=1435321754) (hi:=1435326765) (u:=10103) (v:=5011) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271357440=1435316728 :=
  positive_midpoint (a:=33271234560) (b:=33271357440) (c:=33271480320) (lo:=1435311651) (mid:=1435316728) (hi:=1435321754) (u:=5077) (v:=5026) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271559139=1435324950 :=
  positive_midpoint (a:=33271480320) (b:=33271559139) (c:=33271603200) (lo:=1435321754) (mid:=1435324950) (hi:=1435326765) (u:=3196) (v:=1815) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271848960=1435336943 :=
  positive_midpoint (a:=33271603200) (b:=33271848960) (c:=33272094720) (lo:=1435326765) (mid:=1435336943) (hi:=1435347096) (u:=10178) (v:=10153) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271726080=1435331841 :=
  positive_midpoint (a:=33271603200) (b:=33271726080) (c:=33271848960) (lo:=1435326765) (mid:=1435331841) (hi:=1435336943) (u:=5076) (v:=5102) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33271971840=1435342016 :=
  positive_midpoint (a:=33271848960) (b:=33271971840) (c:=33272094720) (lo:=1435336943) (mid:=1435342016) (hi:=1435347096) (u:=5073) (v:=5080) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272586240=1435367505 :=
  positive_midpoint (a:=33272094720) (b:=33272586240) (c:=33273077760) (lo:=1435347096) (mid:=1435367505) (hi:=1435387714) (u:=20409) (v:=20209) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272340480=1435357264 :=
  positive_midpoint (a:=33272094720) (b:=33272340480) (c:=33272586240) (lo:=1435347096) (mid:=1435357264) (hi:=1435367505) (u:=10168) (v:=10241) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272217600=1435352139 :=
  positive_midpoint (a:=33272094720) (b:=33272217600) (c:=33272340480) (lo:=1435347096) (mid:=1435352139) (hi:=1435357264) (u:=5043) (v:=5125) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272463360=1435362369 :=
  positive_midpoint (a:=33272340480) (b:=33272463360) (c:=33272586240) (lo:=1435357264) (mid:=1435362369) (hi:=1435367505) (u:=5105) (v:=5136) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272832000=1435377579 :=
  positive_midpoint (a:=33272586240) (b:=33272832000) (c:=33273077760) (lo:=1435367505) (mid:=1435377579) (hi:=1435387714) (u:=10074) (v:=10135) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272709120=1435372521 :=
  positive_midpoint (a:=33272586240) (b:=33272709120) (c:=33272832000) (lo:=1435367505) (mid:=1435372521) (hi:=1435377579) (u:=5016) (v:=5058) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33272954880=1435382637 :=
  positive_midpoint (a:=33272832000) (b:=33272954880) (c:=33273077760) (lo:=1435377579) (mid:=1435382637) (hi:=1435387714) (u:=5058) (v:=5077) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274060800=1435428316 :=
  positive_midpoint (a:=33273077760) (b:=33274060800) (c:=33275043840) (lo:=1435387714) (mid:=1435428316) (hi:=1435468838) (u:=40602) (v:=40522) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273569280=1435408038 :=
  positive_midpoint (a:=33273077760) (b:=33273569280) (c:=33274060800) (lo:=1435387714) (mid:=1435408038) (hi:=1435428316) (u:=20324) (v:=20278) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273323520=1435397838 :=
  positive_midpoint (a:=33273077760) (b:=33273323520) (c:=33273569280) (lo:=1435387714) (mid:=1435397838) (hi:=1435408038) (u:=10124) (v:=10200) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273200640=1435392812 :=
  positive_midpoint (a:=33273077760) (b:=33273200640) (c:=33273323520) (lo:=1435387714) (mid:=1435392812) (hi:=1435397838) (u:=5098) (v:=5026) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273446400=1435402983 :=
  positive_midpoint (a:=33273323520) (b:=33273446400) (c:=33273569280) (lo:=1435397838) (mid:=1435402983) (hi:=1435408038) (u:=5145) (v:=5055) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273815040=1435418179 :=
  positive_midpoint (a:=33273569280) (b:=33273815040) (c:=33274060800) (lo:=1435408038) (mid:=1435418179) (hi:=1435428316) (u:=10141) (v:=10137) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273692160=1435413123 :=
  positive_midpoint (a:=33273569280) (b:=33273692160) (c:=33273815040) (lo:=1435408038) (mid:=1435413123) (hi:=1435418179) (u:=5085) (v:=5056) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33273937920=1435423276 :=
  positive_midpoint (a:=33273815040) (b:=33273937920) (c:=33274060800) (lo:=1435418179) (mid:=1435423276) (hi:=1435428316) (u:=5097) (v:=5040) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274552320=1435448729 :=
  positive_midpoint (a:=33274060800) (b:=33274552320) (c:=33275043840) (lo:=1435428316) (mid:=1435448729) (hi:=1435468838) (u:=20413) (v:=20109) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274306560=1435438472 :=
  positive_midpoint (a:=33274060800) (b:=33274306560) (c:=33274552320) (lo:=1435428316) (mid:=1435438472) (hi:=1435448729) (u:=10156) (v:=10257) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274183680=1435433400 :=
  positive_midpoint (a:=33274060800) (b:=33274183680) (c:=33274306560) (lo:=1435428316) (mid:=1435433400) (hi:=1435438472) (u:=5084) (v:=5072) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274429440=1435443626 :=
  positive_midpoint (a:=33274306560) (b:=33274429440) (c:=33274552320) (lo:=1435438472) (mid:=1435443626) (hi:=1435448729) (u:=5154) (v:=5103) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274798080=1435458749 :=
  positive_midpoint (a:=33274552320) (b:=33274798080) (c:=33275043840) (lo:=1435448729) (mid:=1435458749) (hi:=1435468838) (u:=10020) (v:=10089) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274675200=1435453734 :=
  positive_midpoint (a:=33274552320) (b:=33274675200) (c:=33274798080) (lo:=1435448729) (mid:=1435453734) (hi:=1435458749) (u:=5005) (v:=5015) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33274920960=1435463821 :=
  positive_midpoint (a:=33274798080) (b:=33274920960) (c:=33275043840) (lo:=1435458749) (mid:=1435463821) (hi:=1435468838) (u:=5072) (v:=5017) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank300589FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33268017126:ℕ).primeCounting=1435178473 := c194 h0 h1
theorem rank300583FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33268681196:ℕ).primeCounting=1435205975 := c201 h0 h1
theorem rank300581FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33268902558:ℕ).primeCounting=1435215149 := c204 h0 h1
theorem rank300569FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33270230795:ℕ).primeCounting=1435270132 := c215 h0 h1
theorem rank300557FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33271559138:ℕ).primeCounting=1435324950 := c227 h0 h1
end ConfirmedCensus33246535680To33749852160
