module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c224 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754897920=1331283864 :=
  positive_midpoint (a:=30751457280) (b:=30754897920) (c:=30758707200) (lo:=1331141761) (mid:=1331283864) (hi:=1331441564) (u:=142103) (v:=157700) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753177600=1331212919 :=
  positive_midpoint (a:=30751457280) (b:=30753177600) (c:=30754897920) (lo:=1331141761) (mid:=1331212919) (hi:=1331283864) (u:=71158) (v:=70945) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752194560=1331172392 :=
  positive_midpoint (a:=30751457280) (b:=30752194560) (c:=30753177600) (lo:=1331141761) (mid:=1331172392) (hi:=1331212919) (u:=30631) (v:=40527) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751825920=1331157132 :=
  positive_midpoint (a:=30751457280) (b:=30751825920) (c:=30752194560) (lo:=1331141761) (mid:=1331157132) (hi:=1331172392) (u:=15371) (v:=15260) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751580160=1331146915 :=
  positive_midpoint (a:=30751457280) (b:=30751580160) (c:=30751825920) (lo:=1331141761) (mid:=1331146915) (hi:=1331157132) (u:=5154) (v:=10217) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751536809=1331145118 :=
  positive_midpoint (a:=30751457280) (b:=30751536809) (c:=30751580160) (lo:=1331141761) (mid:=1331145118) (hi:=1331146915) (u:=3357) (v:=1797) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751703040=1331152027 :=
  positive_midpoint (a:=30751580160) (b:=30751703040) (c:=30751825920) (lo:=1331146915) (mid:=1331152027) (hi:=1331157132) (u:=5112) (v:=5105) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752071680=1331167299 :=
  positive_midpoint (a:=30751825920) (b:=30752071680) (c:=30752194560) (lo:=1331157132) (mid:=1331167299) (hi:=1331172392) (u:=10167) (v:=5093) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751948800=1331162175 :=
  positive_midpoint (a:=30751825920) (b:=30751948800) (c:=30752071680) (lo:=1331157132) (mid:=1331162175) (hi:=1331167299) (u:=5043) (v:=5124) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752104213=1331168640 :=
  positive_midpoint (a:=30752071680) (b:=30752104213) (c:=30752194560) (lo:=1331167299) (mid:=1331168640) (hi:=1331172392) (u:=1341) (v:=3752) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752686080=1331192686 :=
  positive_midpoint (a:=30752194560) (b:=30752686080) (c:=30753177600) (lo:=1331172392) (mid:=1331192686) (hi:=1331212919) (u:=20294) (v:=20233) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752440320=1331182467 :=
  positive_midpoint (a:=30752194560) (b:=30752440320) (c:=30752686080) (lo:=1331172392) (mid:=1331182467) (hi:=1331192686) (u:=10075) (v:=10219) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752317440=1331177404 :=
  positive_midpoint (a:=30752194560) (b:=30752317440) (c:=30752440320) (lo:=1331172392) (mid:=1331177404) (hi:=1331182467) (u:=5012) (v:=5063) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752563200=1331187564 :=
  positive_midpoint (a:=30752440320) (b:=30752563200) (c:=30752686080) (lo:=1331182467) (mid:=1331187564) (hi:=1331192686) (u:=5097) (v:=5122) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752931840=1331202860 :=
  positive_midpoint (a:=30752686080) (b:=30752931840) (c:=30753177600) (lo:=1331192686) (mid:=1331202860) (hi:=1331212919) (u:=10174) (v:=10059) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30752808960=1331197749 :=
  positive_midpoint (a:=30752686080) (b:=30752808960) (c:=30752931840) (lo:=1331192686) (mid:=1331197749) (hi:=1331202860) (u:=5063) (v:=5111) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753054720=1331207959 :=
  positive_midpoint (a:=30752931840) (b:=30753054720) (c:=30753177600) (lo:=1331202860) (mid:=1331207959) (hi:=1331212919) (u:=5099) (v:=4960) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754037760=1331248429 :=
  positive_midpoint (a:=30753177600) (b:=30754037760) (c:=30754897920) (lo:=1331212919) (mid:=1331248429) (hi:=1331283864) (u:=35510) (v:=35435) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753669120=1331233148 :=
  positive_midpoint (a:=30753177600) (b:=30753669120) (c:=30754037760) (lo:=1331212919) (mid:=1331233148) (hi:=1331248429) (u:=20229) (v:=15281) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753423360=1331222975 :=
  positive_midpoint (a:=30753177600) (b:=30753423360) (c:=30753669120) (lo:=1331212919) (mid:=1331222975) (hi:=1331233148) (u:=10056) (v:=10173) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753300480=1331217887 :=
  positive_midpoint (a:=30753177600) (b:=30753300480) (c:=30753423360) (lo:=1331212919) (mid:=1331217887) (hi:=1331222975) (u:=4968) (v:=5088) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753546240=1331228105 :=
  positive_midpoint (a:=30753423360) (b:=30753546240) (c:=30753669120) (lo:=1331222975) (mid:=1331228105) (hi:=1331233148) (u:=5130) (v:=5043) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753806553=1331238826 :=
  positive_midpoint (a:=30753669120) (b:=30753806553) (c:=30754037760) (lo:=1331233148) (mid:=1331238826) (hi:=1331248429) (u:=5678) (v:=9603) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753792000=1331238226 :=
  positive_midpoint (a:=30753669120) (b:=30753792000) (c:=30753806553) (lo:=1331233148) (mid:=1331238226) (hi:=1331238826) (u:=5078) (v:=600) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30753914880=1331243320 :=
  positive_midpoint (a:=30753806553) (b:=30753914880) (c:=30754037760) (lo:=1331238826) (mid:=1331243320) (hi:=1331248429) (u:=4494) (v:=5109) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754529280=1331268609 :=
  positive_midpoint (a:=30754037760) (b:=30754529280) (c:=30754897920) (lo:=1331248429) (mid:=1331268609) (hi:=1331283864) (u:=20180) (v:=15255) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754283520=1331258468 :=
  positive_midpoint (a:=30754037760) (b:=30754283520) (c:=30754529280) (lo:=1331248429) (mid:=1331258468) (hi:=1331268609) (u:=10039) (v:=10141) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754160640=1331253440 :=
  positive_midpoint (a:=30754037760) (b:=30754160640) (c:=30754283520) (lo:=1331248429) (mid:=1331253440) (hi:=1331258468) (u:=5011) (v:=5028) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754406400=1331263505 :=
  positive_midpoint (a:=30754283520) (b:=30754406400) (c:=30754529280) (lo:=1331258468) (mid:=1331263505) (hi:=1331268609) (u:=5037) (v:=5104) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754752379=1331277832 :=
  positive_midpoint (a:=30754529280) (b:=30754752379) (c:=30754897920) (lo:=1331268609) (mid:=1331277832) (hi:=1331283864) (u:=9223) (v:=6032) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754652160=1331273722 :=
  positive_midpoint (a:=30754529280) (b:=30754652160) (c:=30754752379) (lo:=1331268609) (mid:=1331273722) (hi:=1331277832) (u:=5113) (v:=4110) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30754775040=1331278772 :=
  positive_midpoint (a:=30754752379) (b:=30754775040) (c:=30754897920) (lo:=1331277832) (mid:=1331278772) (hi:=1331283864) (u:=940) (v:=5092) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756741120=1331360441 :=
  positive_midpoint (a:=30754897920) (b:=30756741120) (c:=30758707200) (lo:=1331283864) (mid:=1331360441) (hi:=1331441564) (u:=76577) (v:=81123) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755880960=1331324866 :=
  positive_midpoint (a:=30754897920) (b:=30755880960) (c:=30756741120) (lo:=1331283864) (mid:=1331324866) (hi:=1331360441) (u:=41002) (v:=35575) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755389440=1331304300 :=
  positive_midpoint (a:=30754897920) (b:=30755389440) (c:=30755880960) (lo:=1331283864) (mid:=1331304300) (hi:=1331324866) (u:=20436) (v:=20566) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755143680=1331294058 :=
  positive_midpoint (a:=30754897920) (b:=30755143680) (c:=30755389440) (lo:=1331283864) (mid:=1331294058) (hi:=1331304300) (u:=10194) (v:=10242) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755020800=1331288989 :=
  positive_midpoint (a:=30754897920) (b:=30755020800) (c:=30755143680) (lo:=1331283864) (mid:=1331288989) (hi:=1331294058) (u:=5125) (v:=5069) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755266560=1331299182 :=
  positive_midpoint (a:=30755143680) (b:=30755266560) (c:=30755389440) (lo:=1331294058) (mid:=1331299182) (hi:=1331304300) (u:=5124) (v:=5118) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755635200=1331314638 :=
  positive_midpoint (a:=30755389440) (b:=30755635200) (c:=30755880960) (lo:=1331304300) (mid:=1331314638) (hi:=1331324866) (u:=10338) (v:=10228) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755512320=1331309514 :=
  positive_midpoint (a:=30755389440) (b:=30755512320) (c:=30755635200) (lo:=1331304300) (mid:=1331309514) (hi:=1331314638) (u:=5214) (v:=5124) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30755758080=1331319700 :=
  positive_midpoint (a:=30755635200) (b:=30755758080) (c:=30755880960) (lo:=1331314638) (mid:=1331319700) (hi:=1331324866) (u:=5062) (v:=5166) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756372480=1331345163 :=
  positive_midpoint (a:=30755880960) (b:=30756372480) (c:=30756741120) (lo:=1331324866) (mid:=1331345163) (hi:=1331360441) (u:=20297) (v:=15278) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756126720=1331335072 :=
  positive_midpoint (a:=30755880960) (b:=30756126720) (c:=30756372480) (lo:=1331324866) (mid:=1331335072) (hi:=1331345163) (u:=10206) (v:=10091) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756003840=1331329942 :=
  positive_midpoint (a:=30755880960) (b:=30756003840) (c:=30756126720) (lo:=1331324866) (mid:=1331329942) (hi:=1331335072) (u:=5076) (v:=5130) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756249600=1331340153 :=
  positive_midpoint (a:=30756126720) (b:=30756249600) (c:=30756372480) (lo:=1331335072) (mid:=1331340153) (hi:=1331345163) (u:=5081) (v:=5010) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756618240=1331355340 :=
  positive_midpoint (a:=30756372480) (b:=30756618240) (c:=30756741120) (lo:=1331345163) (mid:=1331355340) (hi:=1331360441) (u:=10177) (v:=5101) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756495360=1331350248 :=
  positive_midpoint (a:=30756372480) (b:=30756495360) (c:=30756618240) (lo:=1331345163) (mid:=1331350248) (hi:=1331355340) (u:=5085) (v:=5092) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756644205=1331356402 :=
  positive_midpoint (a:=30756618240) (b:=30756644205) (c:=30756741120) (lo:=1331355340) (mid:=1331356402) (hi:=1331360441) (u:=1062) (v:=4039) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757724160=1331401017 :=
  positive_midpoint (a:=30756741120) (b:=30757724160) (c:=30758707200) (lo:=1331360441) (mid:=1331401017) (hi:=1331441564) (u:=40576) (v:=40547) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757232640=1331380644 :=
  positive_midpoint (a:=30756741120) (b:=30757232640) (c:=30757724160) (lo:=1331360441) (mid:=1331380644) (hi:=1331401017) (u:=20203) (v:=20373) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756986880=1331370566 :=
  positive_midpoint (a:=30756741120) (b:=30756986880) (c:=30757232640) (lo:=1331360441) (mid:=1331370566) (hi:=1331380644) (u:=10125) (v:=10078) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30756864000=1331365479 :=
  positive_midpoint (a:=30756741120) (b:=30756864000) (c:=30756986880) (lo:=1331360441) (mid:=1331365479) (hi:=1331370566) (u:=5038) (v:=5087) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757109760=1331375583 :=
  positive_midpoint (a:=30756986880) (b:=30757109760) (c:=30757232640) (lo:=1331370566) (mid:=1331375583) (hi:=1331380644) (u:=5017) (v:=5061) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757478400=1331390869 :=
  positive_midpoint (a:=30757232640) (b:=30757478400) (c:=30757724160) (lo:=1331380644) (mid:=1331390869) (hi:=1331401017) (u:=10225) (v:=10148) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757355520=1331385760 :=
  positive_midpoint (a:=30757232640) (b:=30757355520) (c:=30757478400) (lo:=1331380644) (mid:=1331385760) (hi:=1331390869) (u:=5116) (v:=5109) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757601280=1331395920 :=
  positive_midpoint (a:=30757478400) (b:=30757601280) (c:=30757724160) (lo:=1331390869) (mid:=1331395920) (hi:=1331401017) (u:=5051) (v:=5097) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758215680=1331421406 :=
  positive_midpoint (a:=30757724160) (b:=30758215680) (c:=30758707200) (lo:=1331401017) (mid:=1331421406) (hi:=1331441564) (u:=20389) (v:=20158) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757969920=1331411222 :=
  positive_midpoint (a:=30757724160) (b:=30757969920) (c:=30758215680) (lo:=1331401017) (mid:=1331411222) (hi:=1331421406) (u:=10205) (v:=10184) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30757847040=1331406078 :=
  positive_midpoint (a:=30757724160) (b:=30757847040) (c:=30757969920) (lo:=1331401017) (mid:=1331406078) (hi:=1331411222) (u:=5061) (v:=5144) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758092800=1331416326 :=
  positive_midpoint (a:=30757969920) (b:=30758092800) (c:=30758215680) (lo:=1331411222) (mid:=1331416326) (hi:=1331421406) (u:=5104) (v:=5080) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758461440=1331431506 :=
  positive_midpoint (a:=30758215680) (b:=30758461440) (c:=30758707200) (lo:=1331421406) (mid:=1331431506) (hi:=1331441564) (u:=10100) (v:=10058) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758338560=1331426447 :=
  positive_midpoint (a:=30758215680) (b:=30758338560) (c:=30758461440) (lo:=1331421406) (mid:=1331426447) (hi:=1331431506) (u:=5041) (v:=5059) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758584320=1331436514 :=
  positive_midpoint (a:=30758461440) (b:=30758584320) (c:=30758707200) (lo:=1331431506) (mid:=1331436514) (hi:=1331441564) (u:=5008) (v:=5050) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank325187FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30751536808:ℕ).primeCounting=1331145118 := c193 h0 h1
theorem rank325181FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30752104212:ℕ).primeCounting=1331168640 := c199 h0 h1
theorem rank325163FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30753806552:ℕ).primeCounting=1331238826 := c214 h0 h1
theorem rank325153FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30754752378:ℕ).primeCounting=1331277832 := c222 h0 h1
theorem rank325133FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30756644204:ℕ).primeCounting=1331356402 := c239 h0 h1
end ConfirmedCensus30729953280To31233269760
