module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c224 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175178240=847401445 :=
  positive_midpoint (a:=19172352000) (b:=19175178240) (c:=19178250240) (lo:=847282246) (mid:=847401445) (hi:=847531043) (u:=119199) (v:=129598) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173826560=847344487 :=
  positive_midpoint (a:=19172352000) (b:=19173826560) (c:=19175178240) (lo:=847282246) (mid:=847344487) (hi:=847401445) (u:=62241) (v:=56958) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173089280=847313268 :=
  positive_midpoint (a:=19172352000) (b:=19173089280) (c:=19173826560) (lo:=847282246) (mid:=847313268) (hi:=847344487) (u:=31022) (v:=31219) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172720640=847297688 :=
  positive_midpoint (a:=19172352000) (b:=19172720640) (c:=19173089280) (lo:=847282246) (mid:=847297688) (hi:=847313268) (u:=15442) (v:=15580) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172477526=847287426 :=
  positive_midpoint (a:=19172352000) (b:=19172477526) (c:=19172720640) (lo:=847282246) (mid:=847287426) (hi:=847297688) (u:=5180) (v:=10262) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172474880=847287305 :=
  positive_midpoint (a:=19172352000) (b:=19172474880) (c:=19172477526) (lo:=847282246) (mid:=847287305) (hi:=847287426) (u:=5059) (v:=121) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172597760=847292503 :=
  positive_midpoint (a:=19172477526) (b:=19172597760) (c:=19172720640) (lo:=847287426) (mid:=847292503) (hi:=847297688) (u:=5077) (v:=5185) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172966400=847308099 :=
  positive_midpoint (a:=19172720640) (b:=19172966400) (c:=19173089280) (lo:=847297688) (mid:=847308099) (hi:=847313268) (u:=10411) (v:=5169) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172843520=847302897 :=
  positive_midpoint (a:=19172720640) (b:=19172843520) (c:=19172966400) (lo:=847297688) (mid:=847302897) (hi:=847308099) (u:=5209) (v:=5202) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172992157=847309164 :=
  positive_midpoint (a:=19172966400) (b:=19172992157) (c:=19173089280) (lo:=847308099) (mid:=847309164) (hi:=847313268) (u:=1065) (v:=4104) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173457920=847328752 :=
  positive_midpoint (a:=19173089280) (b:=19173457920) (c:=19173826560) (lo:=847313268) (mid:=847328752) (hi:=847344487) (u:=15484) (v:=15735) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173335040=847323624 :=
  positive_midpoint (a:=19173089280) (b:=19173335040) (c:=19173457920) (lo:=847313268) (mid:=847323624) (hi:=847328752) (u:=10356) (v:=5128) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173212160=847318470 :=
  positive_midpoint (a:=19173089280) (b:=19173212160) (c:=19173335040) (lo:=847313268) (mid:=847318470) (hi:=847323624) (u:=5202) (v:=5154) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173359768=847324675 :=
  positive_midpoint (a:=19173335040) (b:=19173359768) (c:=19173457920) (lo:=847323624) (mid:=847324675) (hi:=847328752) (u:=1051) (v:=4077) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173580800=847334080 :=
  positive_midpoint (a:=19173457920) (b:=19173580800) (c:=19173826560) (lo:=847328752) (mid:=847334080) (hi:=847344487) (u:=5328) (v:=10407) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173580341=847334057 :=
  positive_midpoint (a:=19173457920) (b:=19173580341) (c:=19173580800) (lo:=847328752) (mid:=847334057) (hi:=847334080) (u:=5305) (v:=23) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173703680=847339226 :=
  positive_midpoint (a:=19173580800) (b:=19173703680) (c:=19173826560) (lo:=847334080) (mid:=847339226) (hi:=847344487) (u:=5146) (v:=5261) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174440960=847370352 :=
  positive_midpoint (a:=19173826560) (b:=19174440960) (c:=19175178240) (lo:=847344487) (mid:=847370352) (hi:=847401445) (u:=25865) (v:=31093) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174095031=847355803 :=
  positive_midpoint (a:=19173826560) (b:=19174095031) (c:=19174440960) (lo:=847344487) (mid:=847355803) (hi:=847370352) (u:=11316) (v:=14549) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174021502=847352711 :=
  positive_midpoint (a:=19173826560) (b:=19174021502) (c:=19174095031) (lo:=847344487) (mid:=847352711) (hi:=847355803) (u:=8224) (v:=3092) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19173949440=847349693 :=
  positive_midpoint (a:=19173826560) (b:=19173949440) (c:=19174021502) (lo:=847344487) (mid:=847349693) (hi:=847352711) (u:=5206) (v:=3018) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174072320=847354842 :=
  positive_midpoint (a:=19174021502) (b:=19174072320) (c:=19174095031) (lo:=847352711) (mid:=847354842) (hi:=847355803) (u:=2131) (v:=961) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174242091=847362020 :=
  positive_midpoint (a:=19174095031) (b:=19174242091) (c:=19174440960) (lo:=847355803) (mid:=847362020) (hi:=847370352) (u:=6217) (v:=8332) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174195200=847360060 :=
  positive_midpoint (a:=19174095031) (b:=19174195200) (c:=19174242091) (lo:=847355803) (mid:=847360060) (hi:=847362020) (u:=4257) (v:=1960) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174318080=847365191 :=
  positive_midpoint (a:=19174242091) (b:=19174318080) (c:=19174440960) (lo:=847362020) (mid:=847365191) (hi:=847370352) (u:=3171) (v:=5161) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174756817=847383489 :=
  positive_midpoint (a:=19174440960) (b:=19174756817) (c:=19175178240) (lo:=847370352) (mid:=847383489) (hi:=847401445) (u:=13137) (v:=17956) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174563840=847375398 :=
  positive_midpoint (a:=19174440960) (b:=19174563840) (c:=19174756817) (lo:=847370352) (mid:=847375398) (hi:=847383489) (u:=5046) (v:=8091) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174462684=847371247 :=
  positive_midpoint (a:=19174440960) (b:=19174462684) (c:=19174563840) (lo:=847370352) (mid:=847371247) (hi:=847375398) (u:=895) (v:=4151) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174686720=847380565 :=
  positive_midpoint (a:=19174563840) (b:=19174686720) (c:=19174756817) (lo:=847375398) (mid:=847380565) (hi:=847383489) (u:=5167) (v:=2924) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174932480=847390996 :=
  positive_midpoint (a:=19174756817) (b:=19174932480) (c:=19175178240) (lo:=847383489) (mid:=847390996) (hi:=847401445) (u:=7507) (v:=10449) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19174809600=847385747 :=
  positive_midpoint (a:=19174756817) (b:=19174809600) (c:=19174932480) (lo:=847383489) (mid:=847385747) (hi:=847390996) (u:=2258) (v:=5249) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175055360=847396205 :=
  positive_midpoint (a:=19174932480) (b:=19175055360) (c:=19175178240) (lo:=847390996) (mid:=847396205) (hi:=847401445) (u:=5209) (v:=5240) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176529920=847458453 :=
  positive_midpoint (a:=19175178240) (b:=19176529920) (c:=19178250240) (lo:=847401445) (mid:=847458453) (hi:=847531043) (u:=57008) (v:=72590) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175792640=847427254 :=
  positive_midpoint (a:=19175178240) (b:=19175792640) (c:=19176529920) (lo:=847401445) (mid:=847427254) (hi:=847458453) (u:=25809) (v:=31199) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175546880=847416928 :=
  positive_midpoint (a:=19175178240) (b:=19175546880) (c:=19175792640) (lo:=847401445) (mid:=847416928) (hi:=847427254) (u:=15483) (v:=10326) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175345109=847408442 :=
  positive_midpoint (a:=19175178240) (b:=19175345109) (c:=19175546880) (lo:=847401445) (mid:=847408442) (hi:=847416928) (u:=6997) (v:=8486) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175301120=847406615 :=
  positive_midpoint (a:=19175178240) (b:=19175301120) (c:=19175345109) (lo:=847401445) (mid:=847406615) (hi:=847408442) (u:=5170) (v:=1827) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175424000=847411732 :=
  positive_midpoint (a:=19175345109) (b:=19175424000) (c:=19175546880) (lo:=847408442) (mid:=847411732) (hi:=847416928) (u:=3290) (v:=5196) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175669760=847422121 :=
  positive_midpoint (a:=19175546880) (b:=19175669760) (c:=19175792640) (lo:=847416928) (mid:=847422121) (hi:=847427254) (u:=5193) (v:=5133) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175565728=847417733 :=
  positive_midpoint (a:=19175546880) (b:=19175565728) (c:=19175669760) (lo:=847416928) (mid:=847417733) (hi:=847422121) (u:=805) (v:=4388) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175786352=847426985 :=
  positive_midpoint (a:=19175669760) (b:=19175786352) (c:=19175792640) (lo:=847422121) (mid:=847426985) (hi:=847427254) (u:=4864) (v:=269) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176161280=847442708 :=
  positive_midpoint (a:=19175792640) (b:=19176161280) (c:=19176529920) (lo:=847427254) (mid:=847442708) (hi:=847458453) (u:=15454) (v:=15745) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176038400=847437553 :=
  positive_midpoint (a:=19175792640) (b:=19176038400) (c:=19176161280) (lo:=847427254) (mid:=847437553) (hi:=847442708) (u:=10299) (v:=5155) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19175915520=847432482 :=
  positive_midpoint (a:=19175792640) (b:=19175915520) (c:=19176038400) (lo:=847427254) (mid:=847432482) (hi:=847437553) (u:=5228) (v:=5071) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176080525=847439328 :=
  positive_midpoint (a:=19176038400) (b:=19176080525) (c:=19176161280) (lo:=847437553) (mid:=847439328) (hi:=847442708) (u:=1775) (v:=3380) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176407040=847453264 :=
  positive_midpoint (a:=19176161280) (b:=19176407040) (c:=19176529920) (lo:=847442708) (mid:=847453264) (hi:=847458453) (u:=10556) (v:=5189) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176284160=847447999 :=
  positive_midpoint (a:=19176161280) (b:=19176284160) (c:=19176407040) (lo:=847442708) (mid:=847447999) (hi:=847453264) (u:=5291) (v:=5265) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176521801=847458094 :=
  positive_midpoint (a:=19176407040) (b:=19176521801) (c:=19176529920) (lo:=847453264) (mid:=847458094) (hi:=847458453) (u:=4830) (v:=359) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177404416=847495400 :=
  positive_midpoint (a:=19176529920) (b:=19177404416) (c:=19178250240) (lo:=847458453) (mid:=847495400) (hi:=847531043) (u:=36947) (v:=35643) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177021440=847479321 :=
  positive_midpoint (a:=19176529920) (b:=19177021440) (c:=19177404416) (lo:=847458453) (mid:=847479321) (hi:=847495400) (u:=20868) (v:=16079) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176775680=847468811 :=
  positive_midpoint (a:=19176529920) (b:=19176775680) (c:=19177021440) (lo:=847458453) (mid:=847468811) (hi:=847479321) (u:=10358) (v:=10510) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176652800=847463610 :=
  positive_midpoint (a:=19176529920) (b:=19176652800) (c:=19176775680) (lo:=847458453) (mid:=847463610) (hi:=847468811) (u:=5157) (v:=5201) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19176898560=847474073 :=
  positive_midpoint (a:=19176775680) (b:=19176898560) (c:=19177021440) (lo:=847468811) (mid:=847474073) (hi:=847479321) (u:=5262) (v:=5248) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177267200=847489620 :=
  positive_midpoint (a:=19177021440) (b:=19177267200) (c:=19177404416) (lo:=847479321) (mid:=847489620) (hi:=847495400) (u:=10299) (v:=5780) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177144320=847484477 :=
  positive_midpoint (a:=19177021440) (b:=19177144320) (c:=19177267200) (lo:=847479321) (mid:=847484477) (hi:=847489620) (u:=5156) (v:=5143) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177390080=847494802 :=
  positive_midpoint (a:=19177267200) (b:=19177390080) (c:=19177404416) (lo:=847489620) (mid:=847494802) (hi:=847495400) (u:=5182) (v:=598) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177881600=847515405 :=
  positive_midpoint (a:=19177404416) (b:=19177881600) (c:=19178250240) (lo:=847495400) (mid:=847515405) (hi:=847531043) (u:=20005) (v:=15638) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177635840=847505068 :=
  positive_midpoint (a:=19177404416) (b:=19177635840) (c:=19177881600) (lo:=847495400) (mid:=847505068) (hi:=847515405) (u:=9668) (v:=10337) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177512960=847499921 :=
  positive_midpoint (a:=19177404416) (b:=19177512960) (c:=19177635840) (lo:=847495400) (mid:=847499921) (hi:=847505068) (u:=4521) (v:=5147) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19177758720=847510211 :=
  positive_midpoint (a:=19177635840) (b:=19177758720) (c:=19177881600) (lo:=847505068) (mid:=847510211) (hi:=847515405) (u:=5143) (v:=5194) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178066429=847523296 :=
  positive_midpoint (a:=19177881600) (b:=19178066429) (c:=19178250240) (lo:=847515405) (mid:=847523296) (hi:=847531043) (u:=7891) (v:=7747) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178004480=847520594 :=
  positive_midpoint (a:=19177881600) (b:=19178004480) (c:=19178066429) (lo:=847515405) (mid:=847520594) (hi:=847523296) (u:=5189) (v:=2702) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178127360=847525855 :=
  positive_midpoint (a:=19178066429) (b:=19178127360) (c:=19178250240) (lo:=847523296) (mid:=847525855) (hi:=847531043) (u:=2559) (v:=5188) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank521581FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19172477525:ℕ).primeCounting=847287426 := c194 h0 h1
theorem rank521567FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19172992156:ℕ).primeCounting=847309164 := c199 h0 h1
theorem rank521557FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19173359767:ℕ).primeCounting=847324675 := c203 h0 h1
theorem rank521551FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19173580340:ℕ).primeCounting=847334057 := c205 h0 h1
theorem rank521539FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19174021501:ℕ).primeCounting=847352711 := c210 h0 h1
theorem rank521537FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19174095030:ℕ).primeCounting=847355803 := c212 h0 h1
theorem rank521533FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19174242090:ℕ).primeCounting=847362020 := c214 h0 h1
theorem rank521527FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19174462683:ℕ).primeCounting=847371247 := c217 h0 h1
theorem rank521519FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19174756816:ℕ).primeCounting=847383489 := c220 h0 h1
theorem rank521503FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19175345108:ℕ).primeCounting=847408442 := c226 h0 h1
theorem rank521497FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19175565727:ℕ).primeCounting=847417733 := c229 h0 h1
theorem rank521491FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19175786351:ℕ).primeCounting=847426985 := c231 h0 h1
theorem rank521483FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19176080524:ℕ).primeCounting=847439328 := c235 h0 h1
theorem rank521471FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19176521800:ℕ).primeCounting=847458094 := c239 h0 h1
theorem rank521447FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19177404415:ℕ).primeCounting=847495400 := c248 h0 h1
theorem rank521429FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19178066428:ℕ).primeCounting=847523296 := c254 h0 h1
end ConfirmedCensus19153674240To19656990720
