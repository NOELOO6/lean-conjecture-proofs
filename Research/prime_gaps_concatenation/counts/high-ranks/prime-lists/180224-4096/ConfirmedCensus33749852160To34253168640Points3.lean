module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Boundaries
import ConfirmedCensus33749852160To34253168640Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem c224 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775165440=1456101465 :=
  positive_midpoint (a:=33771479040) (b:=33775165440) (c:=33778851840) (lo:=1455949544) (mid:=1456101465) (hi:=1456253069) (u:=151921) (v:=151604) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773322240=1456025592 :=
  positive_midpoint (a:=33771479040) (b:=33773322240) (c:=33775165440) (lo:=1455949544) (mid:=1456025592) (hi:=1456101465) (u:=76048) (v:=75873) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772462080=1455990217 :=
  positive_midpoint (a:=33771479040) (b:=33772462080) (c:=33773322240) (lo:=1455949544) (mid:=1455990217) (hi:=1456025592) (u:=40673) (v:=35375) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771970560=1455969917 :=
  positive_midpoint (a:=33771479040) (b:=33771970560) (c:=33772462080) (lo:=1455949544) (mid:=1455969917) (hi:=1455990217) (u:=20373) (v:=20300) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771724800=1455959745 :=
  positive_midpoint (a:=33771479040) (b:=33771724800) (c:=33771970560) (lo:=1455949544) (mid:=1455959745) (hi:=1455969917) (u:=10201) (v:=10172) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771601920=1455954643 :=
  positive_midpoint (a:=33771479040) (b:=33771601920) (c:=33771724800) (lo:=1455949544) (mid:=1455954643) (hi:=1455959745) (u:=5099) (v:=5102) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771847680=1455964842 :=
  positive_midpoint (a:=33771724800) (b:=33771847680) (c:=33771970560) (lo:=1455959745) (mid:=1455964842) (hi:=1455969917) (u:=5097) (v:=5075) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772216320=1455980118 :=
  positive_midpoint (a:=33771970560) (b:=33772216320) (c:=33772462080) (lo:=1455969917) (mid:=1455980118) (hi:=1455990217) (u:=10201) (v:=10099) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772093440=1455975076 :=
  positive_midpoint (a:=33771970560) (b:=33772093440) (c:=33772216320) (lo:=1455969917) (mid:=1455975076) (hi:=1455980118) (u:=5159) (v:=5042) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772339200=1455985173 :=
  positive_midpoint (a:=33772216320) (b:=33772339200) (c:=33772462080) (lo:=1455980118) (mid:=1455985173) (hi:=1455990217) (u:=5055) (v:=5044) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772830720=1456005393 :=
  positive_midpoint (a:=33772462080) (b:=33772830720) (c:=33773322240) (lo:=1455990217) (mid:=1456005393) (hi:=1456025592) (u:=15176) (v:=20199) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772584960=1455995230 :=
  positive_midpoint (a:=33772462080) (b:=33772584960) (c:=33772830720) (lo:=1455990217) (mid:=1455995230) (hi:=1456005393) (u:=5013) (v:=10163) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772488256=1455991249 :=
  positive_midpoint (a:=33772462080) (b:=33772488256) (c:=33772584960) (lo:=1455990217) (mid:=1455991249) (hi:=1455995230) (u:=1032) (v:=3981) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772707840=1456000318 :=
  positive_midpoint (a:=33772584960) (b:=33772707840) (c:=33772830720) (lo:=1455995230) (mid:=1456000318) (hi:=1456005393) (u:=5088) (v:=5075) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773076480=1456015553 :=
  positive_midpoint (a:=33772830720) (b:=33773076480) (c:=33773322240) (lo:=1456005393) (mid:=1456015553) (hi:=1456025592) (u:=10160) (v:=10039) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33772953600=1456010529 :=
  positive_midpoint (a:=33772830720) (b:=33772953600) (c:=33773076480) (lo:=1456005393) (mid:=1456010529) (hi:=1456015553) (u:=5136) (v:=5024) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773199360=1456020565 :=
  positive_midpoint (a:=33773076480) (b:=33773199360) (c:=33773322240) (lo:=1456015553) (mid:=1456020565) (hi:=1456025592) (u:=5012) (v:=5027) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774305280=1456065868 :=
  positive_midpoint (a:=33773322240) (b:=33774305280) (c:=33775165440) (lo:=1456025592) (mid:=1456065868) (hi:=1456101465) (u:=40276) (v:=35597) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773813760=1456045717 :=
  positive_midpoint (a:=33773322240) (b:=33773813760) (c:=33774305280) (lo:=1456025592) (mid:=1456045717) (hi:=1456065868) (u:=20125) (v:=20151) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773568000=1456035717 :=
  positive_midpoint (a:=33773322240) (b:=33773568000) (c:=33773813760) (lo:=1456025592) (mid:=1456035717) (hi:=1456045717) (u:=10125) (v:=10000) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773445120=1456030660 :=
  positive_midpoint (a:=33773322240) (b:=33773445120) (c:=33773568000) (lo:=1456025592) (mid:=1456030660) (hi:=1456035717) (u:=5068) (v:=5057) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773690880=1456040726 :=
  positive_midpoint (a:=33773568000) (b:=33773690880) (c:=33773813760) (lo:=1456035717) (mid:=1456040726) (hi:=1456045717) (u:=5009) (v:=4991) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774059520=1456055809 :=
  positive_midpoint (a:=33773813760) (b:=33774059520) (c:=33774305280) (lo:=1456045717) (mid:=1456055809) (hi:=1456065868) (u:=10092) (v:=10059) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33773936640=1456050778 :=
  positive_midpoint (a:=33773813760) (b:=33773936640) (c:=33774059520) (lo:=1456045717) (mid:=1456050778) (hi:=1456055809) (u:=5061) (v:=5031) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774182400=1456060848 :=
  positive_midpoint (a:=33774059520) (b:=33774182400) (c:=33774305280) (lo:=1456055809) (mid:=1456060848) (hi:=1456065868) (u:=5039) (v:=5020) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774673920=1456081056 :=
  positive_midpoint (a:=33774305280) (b:=33774673920) (c:=33775165440) (lo:=1456065868) (mid:=1456081056) (hi:=1456101465) (u:=15188) (v:=20409) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774428160=1456070885 :=
  positive_midpoint (a:=33774305280) (b:=33774428160) (c:=33774673920) (lo:=1456065868) (mid:=1456070885) (hi:=1456081056) (u:=5017) (v:=10171) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774313284=1456066193 :=
  positive_midpoint (a:=33774305280) (b:=33774313284) (c:=33774428160) (lo:=1456065868) (mid:=1456066193) (hi:=1456070885) (u:=325) (v:=4692) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774551040=1456075952 :=
  positive_midpoint (a:=33774428160) (b:=33774551040) (c:=33774673920) (lo:=1456070885) (mid:=1456075952) (hi:=1456081056) (u:=5067) (v:=5104) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774919680=1456091236 :=
  positive_midpoint (a:=33774673920) (b:=33774919680) (c:=33775165440) (lo:=1456081056) (mid:=1456091236) (hi:=1456101465) (u:=10180) (v:=10229) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33774796800=1456086147 :=
  positive_midpoint (a:=33774673920) (b:=33774796800) (c:=33774919680) (lo:=1456081056) (mid:=1456086147) (hi:=1456091236) (u:=5091) (v:=5089) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775042560=1456096401 :=
  positive_midpoint (a:=33774919680) (b:=33775042560) (c:=33775165440) (lo:=1456091236) (mid:=1456096401) (hi:=1456101465) (u:=5165) (v:=5064) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777008640=1456177372 :=
  positive_midpoint (a:=33775165440) (b:=33777008640) (c:=33778851840) (lo:=1456101465) (mid:=1456177372) (hi:=1456253069) (u:=75907) (v:=75697) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776025600=1456136852 :=
  positive_midpoint (a:=33775165440) (b:=33776025600) (c:=33777008640) (lo:=1456101465) (mid:=1456136852) (hi:=1456177372) (u:=35387) (v:=40520) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775656960=1456121628 :=
  positive_midpoint (a:=33775165440) (b:=33775656960) (c:=33776025600) (lo:=1456101465) (mid:=1456121628) (hi:=1456136852) (u:=20163) (v:=15224) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775411200=1456111531 :=
  positive_midpoint (a:=33775165440) (b:=33775411200) (c:=33775656960) (lo:=1456101465) (mid:=1456111531) (hi:=1456121628) (u:=10066) (v:=10097) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775288320=1456106543 :=
  positive_midpoint (a:=33775165440) (b:=33775288320) (c:=33775411200) (lo:=1456101465) (mid:=1456106543) (hi:=1456111531) (u:=5078) (v:=4988) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775534080=1456116612 :=
  positive_midpoint (a:=33775411200) (b:=33775534080) (c:=33775656960) (lo:=1456111531) (mid:=1456116612) (hi:=1456121628) (u:=5081) (v:=5016) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775779840=1456126717 :=
  positive_midpoint (a:=33775656960) (b:=33775779840) (c:=33776025600) (lo:=1456121628) (mid:=1456126717) (hi:=1456136852) (u:=5089) (v:=10135) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775682185=1456122661 :=
  positive_midpoint (a:=33775656960) (b:=33775682185) (c:=33775779840) (lo:=1456121628) (mid:=1456122661) (hi:=1456126717) (u:=1033) (v:=4056) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33775902720=1456131790 :=
  positive_midpoint (a:=33775779840) (b:=33775902720) (c:=33776025600) (lo:=1456126717) (mid:=1456131790) (hi:=1456136852) (u:=5073) (v:=5062) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776517120=1456157243 :=
  positive_midpoint (a:=33776025600) (b:=33776517120) (c:=33777008640) (lo:=1456136852) (mid:=1456157243) (hi:=1456177372) (u:=20391) (v:=20129) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776271360=1456147109 :=
  positive_midpoint (a:=33776025600) (b:=33776271360) (c:=33776517120) (lo:=1456136852) (mid:=1456147109) (hi:=1456157243) (u:=10257) (v:=10134) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776148480=1456141934 :=
  positive_midpoint (a:=33776025600) (b:=33776148480) (c:=33776271360) (lo:=1456136852) (mid:=1456141934) (hi:=1456147109) (u:=5082) (v:=5175) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776394240=1456152169 :=
  positive_midpoint (a:=33776271360) (b:=33776394240) (c:=33776517120) (lo:=1456147109) (mid:=1456152169) (hi:=1456157243) (u:=5060) (v:=5074) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776762880=1456167254 :=
  positive_midpoint (a:=33776517120) (b:=33776762880) (c:=33777008640) (lo:=1456157243) (mid:=1456167254) (hi:=1456177372) (u:=10011) (v:=10118) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776640000=1456162229 :=
  positive_midpoint (a:=33776517120) (b:=33776640000) (c:=33776762880) (lo:=1456157243) (mid:=1456162229) (hi:=1456167254) (u:=4986) (v:=5025) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33776885760=1456172285 :=
  positive_midpoint (a:=33776762880) (b:=33776885760) (c:=33777008640) (lo:=1456167254) (mid:=1456172285) (hi:=1456177372) (u:=5031) (v:=5087) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777991680=1456217809 :=
  positive_midpoint (a:=33777008640) (b:=33777991680) (c:=33778851840) (lo:=1456177372) (mid:=1456217809) (hi:=1456253069) (u:=40437) (v:=35260) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777500160=1456197559 :=
  positive_midpoint (a:=33777008640) (b:=33777500160) (c:=33777991680) (lo:=1456177372) (mid:=1456197559) (hi:=1456217809) (u:=20187) (v:=20250) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777254400=1456187496 :=
  positive_midpoint (a:=33777008640) (b:=33777254400) (c:=33777500160) (lo:=1456177372) (mid:=1456187496) (hi:=1456197559) (u:=10124) (v:=10063) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777131520=1456182398 :=
  positive_midpoint (a:=33777008640) (b:=33777131520) (c:=33777254400) (lo:=1456177372) (mid:=1456182398) (hi:=1456187496) (u:=5026) (v:=5098) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777377280=1456192524 :=
  positive_midpoint (a:=33777254400) (b:=33777377280) (c:=33777500160) (lo:=1456187496) (mid:=1456192524) (hi:=1456197559) (u:=5028) (v:=5035) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777745920=1456207694 :=
  positive_midpoint (a:=33777500160) (b:=33777745920) (c:=33777991680) (lo:=1456197559) (mid:=1456207694) (hi:=1456217809) (u:=10135) (v:=10115) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777623040=1456202601 :=
  positive_midpoint (a:=33777500160) (b:=33777623040) (c:=33777745920) (lo:=1456197559) (mid:=1456202601) (hi:=1456207694) (u:=5042) (v:=5093) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33777868800=1456212761 :=
  positive_midpoint (a:=33777745920) (b:=33777868800) (c:=33777991680) (lo:=1456207694) (mid:=1456212761) (hi:=1456217809) (u:=5067) (v:=5048) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778420319=1456235322 :=
  positive_midpoint (a:=33777991680) (b:=33778420319) (c:=33778851840) (lo:=1456217809) (mid:=1456235322) (hi:=1456253069) (u:=17513) (v:=17747) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778237440=1456227847 :=
  positive_midpoint (a:=33777991680) (b:=33778237440) (c:=33778420319) (lo:=1456217809) (mid:=1456227847) (hi:=1456235322) (u:=10038) (v:=7475) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778114560=1456222786 :=
  positive_midpoint (a:=33777991680) (b:=33778114560) (c:=33778237440) (lo:=1456217809) (mid:=1456222786) (hi:=1456227847) (u:=4977) (v:=5061) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778360320=1456232902 :=
  positive_midpoint (a:=33778237440) (b:=33778360320) (c:=33778420319) (lo:=1456227847) (mid:=1456232902) (hi:=1456235322) (u:=5055) (v:=2420) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778606080=1456243001 :=
  positive_midpoint (a:=33778420319) (b:=33778606080) (c:=33778851840) (lo:=1456235322) (mid:=1456243001) (hi:=1456253069) (u:=7679) (v:=10068) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778483200=1456237909 :=
  positive_midpoint (a:=33778420319) (b:=33778483200) (c:=33778606080) (lo:=1456235322) (mid:=1456237909) (hi:=1456243001) (u:=2587) (v:=5092) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778728960=1456248031 :=
  positive_midpoint (a:=33778606080) (b:=33778728960) (c:=33778851840) (lo:=1456243001) (mid:=1456248031) (hi:=1456253069) (u:=5030) (v:=5038) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank296099FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33772488255:ℕ).primeCounting=1455991249 := c201 h0 h1
theorem rank296083FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33774313283:ℕ).primeCounting=1456066193 := c217 h0 h1
theorem rank296071FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33775682184:ℕ).primeCounting=1456122661 := c229 h0 h1
theorem rank296047FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33778420318:ℕ).primeCounting=1456235322 := c252 h0 h1
end ConfirmedCensus33749852160To34253168640
