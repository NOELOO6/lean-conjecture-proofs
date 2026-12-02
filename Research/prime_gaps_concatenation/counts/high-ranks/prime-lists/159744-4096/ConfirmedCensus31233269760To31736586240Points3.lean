module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31233269760To31736586240Boundaries
import ConfirmedCensus31233269760To31736586240Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31233269760To31736586240
theorem c224 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257722880=1352097762 :=
  positive_midpoint (a:=31254159360) (b:=31257722880) (c:=31261286400) (lo:=1351950834) (mid:=1352097762) (hi:=1352245198) (u:=146928) (v:=147436) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256125440=1352031879 :=
  positive_midpoint (a:=31254159360) (b:=31256125440) (c:=31257722880) (lo:=1351950834) (mid:=1352031879) (hi:=1352097762) (u:=81045) (v:=65883) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255142400=1351991236 :=
  positive_midpoint (a:=31254159360) (b:=31255142400) (c:=31256125440) (lo:=1351950834) (mid:=1351991236) (hi:=1352031879) (u:=40402) (v:=40643) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254650880=1351970936 :=
  positive_midpoint (a:=31254159360) (b:=31254650880) (c:=31255142400) (lo:=1351950834) (mid:=1351970936) (hi:=1351991236) (u:=20102) (v:=20300) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254405120=1351960938 :=
  positive_midpoint (a:=31254159360) (b:=31254405120) (c:=31254650880) (lo:=1351950834) (mid:=1351960938) (hi:=1351970936) (u:=10104) (v:=9998) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254282240=1351955839 :=
  positive_midpoint (a:=31254159360) (b:=31254282240) (c:=31254405120) (lo:=1351950834) (mid:=1351955839) (hi:=1351960938) (u:=5005) (v:=5099) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254528000=1351965963 :=
  positive_midpoint (a:=31254405120) (b:=31254528000) (c:=31254650880) (lo:=1351960938) (mid:=1351965963) (hi:=1351970936) (u:=5025) (v:=4973) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254896640=1351981169 :=
  positive_midpoint (a:=31254650880) (b:=31254896640) (c:=31255142400) (lo:=1351970936) (mid:=1351981169) (hi:=1351991236) (u:=10233) (v:=10067) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254773760=1351976062 :=
  positive_midpoint (a:=31254650880) (b:=31254773760) (c:=31254896640) (lo:=1351970936) (mid:=1351976062) (hi:=1351981169) (u:=5126) (v:=5107) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255019520=1351986184 :=
  positive_midpoint (a:=31254896640) (b:=31255019520) (c:=31255142400) (lo:=1351981169) (mid:=1351986184) (hi:=1351991236) (u:=5015) (v:=5052) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255633920=1352011580 :=
  positive_midpoint (a:=31255142400) (b:=31255633920) (c:=31256125440) (lo:=1351991236) (mid:=1352011580) (hi:=1352031879) (u:=20344) (v:=20299) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255388160=1352001366 :=
  positive_midpoint (a:=31255142400) (b:=31255388160) (c:=31255633920) (lo:=1351991236) (mid:=1352001366) (hi:=1352011580) (u:=10130) (v:=10214) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255265280=1351996308 :=
  positive_midpoint (a:=31255142400) (b:=31255265280) (c:=31255388160) (lo:=1351991236) (mid:=1351996308) (hi:=1352001366) (u:=5072) (v:=5058) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255511040=1352006450 :=
  positive_midpoint (a:=31255388160) (b:=31255511040) (c:=31255633920) (lo:=1352001366) (mid:=1352006450) (hi:=1352011580) (u:=5084) (v:=5130) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255879680=1352021769 :=
  positive_midpoint (a:=31255633920) (b:=31255879680) (c:=31256125440) (lo:=1352011580) (mid:=1352021769) (hi:=1352031879) (u:=10189) (v:=10110) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31255756800=1352016619 :=
  positive_midpoint (a:=31255633920) (b:=31255756800) (c:=31255879680) (lo:=1352011580) (mid:=1352016619) (hi:=1352021769) (u:=5039) (v:=5150) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256002560=1352026860 :=
  positive_midpoint (a:=31255879680) (b:=31256002560) (c:=31256125440) (lo:=1352021769) (mid:=1352026860) (hi:=1352031879) (u:=5091) (v:=5019) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256862720=1352062471 :=
  positive_midpoint (a:=31256125440) (b:=31256862720) (c:=31257722880) (lo:=1352031879) (mid:=1352062471) (hi:=1352097762) (u:=30592) (v:=35291) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256494080=1352047134 :=
  positive_midpoint (a:=31256125440) (b:=31256494080) (c:=31256862720) (lo:=1352031879) (mid:=1352047134) (hi:=1352062471) (u:=15255) (v:=15337) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256248320=1352037034 :=
  positive_midpoint (a:=31256125440) (b:=31256248320) (c:=31256494080) (lo:=1352031879) (mid:=1352037034) (hi:=1352047134) (u:=5155) (v:=10100) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256153556=1352033046 :=
  positive_midpoint (a:=31256125440) (b:=31256153556) (c:=31256248320) (lo:=1352031879) (mid:=1352033046) (hi:=1352037034) (u:=1167) (v:=3988) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256371200=1352042026 :=
  positive_midpoint (a:=31256248320) (b:=31256371200) (c:=31256494080) (lo:=1352037034) (mid:=1352042026) (hi:=1352047134) (u:=4992) (v:=5108) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256739735=1352057357 :=
  positive_midpoint (a:=31256494080) (b:=31256739735) (c:=31256862720) (lo:=1352047134) (mid:=1352057357) (hi:=1352062471) (u:=10223) (v:=5114) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256616960=1352052211 :=
  positive_midpoint (a:=31256494080) (b:=31256616960) (c:=31256739735) (lo:=1352047134) (mid:=1352052211) (hi:=1352057357) (u:=5077) (v:=5146) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256739840=1352057364 :=
  positive_midpoint (a:=31256739735) (b:=31256739840) (c:=31256862720) (lo:=1352057357) (mid:=1352057364) (hi:=1352062471) (u:=7) (v:=5107) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257231360=1352077624 :=
  positive_midpoint (a:=31256862720) (b:=31257231360) (c:=31257722880) (lo:=1352062471) (mid:=1352077624) (hi:=1352097762) (u:=15153) (v:=20138) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257108480=1352072568 :=
  positive_midpoint (a:=31256862720) (b:=31257108480) (c:=31257231360) (lo:=1352062471) (mid:=1352072568) (hi:=1352077624) (u:=10097) (v:=5056) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31256985600=1352067481 :=
  positive_midpoint (a:=31256862720) (b:=31256985600) (c:=31257108480) (lo:=1352062471) (mid:=1352067481) (hi:=1352072568) (u:=5010) (v:=5087) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257130533=1352073521 :=
  positive_midpoint (a:=31257108480) (b:=31257130533) (c:=31257231360) (lo:=1352072568) (mid:=1352073521) (hi:=1352077624) (u:=953) (v:=4103) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257477120=1352087629 :=
  positive_midpoint (a:=31257231360) (b:=31257477120) (c:=31257722880) (lo:=1352077624) (mid:=1352087629) (hi:=1352097762) (u:=10005) (v:=10133) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257354240=1352082646 :=
  positive_midpoint (a:=31257231360) (b:=31257354240) (c:=31257477120) (lo:=1352077624) (mid:=1352082646) (hi:=1352087629) (u:=5022) (v:=4983) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257600000=1352092722 :=
  positive_midpoint (a:=31257477120) (b:=31257600000) (c:=31257722880) (lo:=1352087629) (mid:=1352092722) (hi:=1352097762) (u:=5093) (v:=5040) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259566080=1352174032 :=
  positive_midpoint (a:=31257722880) (b:=31259566080) (c:=31261286400) (lo:=1352097762) (mid:=1352174032) (hi:=1352245198) (u:=76270) (v:=71166) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258583040=1352133312 :=
  positive_midpoint (a:=31257722880) (b:=31258583040) (c:=31259566080) (lo:=1352097762) (mid:=1352133312) (hi:=1352174032) (u:=35550) (v:=40720) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258091520=1352113038 :=
  positive_midpoint (a:=31257722880) (b:=31258091520) (c:=31258583040) (lo:=1352097762) (mid:=1352113038) (hi:=1352133312) (u:=15276) (v:=20274) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257912160=1352105583 :=
  positive_midpoint (a:=31257722880) (b:=31257912160) (c:=31258091520) (lo:=1352097762) (mid:=1352105583) (hi:=1352113038) (u:=7821) (v:=7455) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257845760=1352102812 :=
  positive_midpoint (a:=31257722880) (b:=31257845760) (c:=31257912160) (lo:=1352097762) (mid:=1352102812) (hi:=1352105583) (u:=5050) (v:=2771) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31257968640=1352107957 :=
  positive_midpoint (a:=31257912160) (b:=31257968640) (c:=31258091520) (lo:=1352105583) (mid:=1352107957) (hi:=1352113038) (u:=2374) (v:=5081) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258337280=1352123155 :=
  positive_midpoint (a:=31258091520) (b:=31258337280) (c:=31258583040) (lo:=1352113038) (mid:=1352123155) (hi:=1352133312) (u:=10117) (v:=10157) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258214400=1352118055 :=
  positive_midpoint (a:=31258091520) (b:=31258214400) (c:=31258337280) (lo:=1352113038) (mid:=1352118055) (hi:=1352123155) (u:=5017) (v:=5100) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258460160=1352128279 :=
  positive_midpoint (a:=31258337280) (b:=31258460160) (c:=31258583040) (lo:=1352123155) (mid:=1352128279) (hi:=1352133312) (u:=5124) (v:=5033) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259074560=1352153600 :=
  positive_midpoint (a:=31258583040) (b:=31259074560) (c:=31259566080) (lo:=1352133312) (mid:=1352153600) (hi:=1352174032) (u:=20288) (v:=20432) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258828800=1352143497 :=
  positive_midpoint (a:=31258583040) (b:=31258828800) (c:=31259074560) (lo:=1352133312) (mid:=1352143497) (hi:=1352153600) (u:=10185) (v:=10103) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258705920=1352138446 :=
  positive_midpoint (a:=31258583040) (b:=31258705920) (c:=31258828800) (lo:=1352133312) (mid:=1352138446) (hi:=1352143497) (u:=5134) (v:=5051) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31258951680=1352148591 :=
  positive_midpoint (a:=31258828800) (b:=31258951680) (c:=31259074560) (lo:=1352143497) (mid:=1352148591) (hi:=1352153600) (u:=5094) (v:=5009) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259320320=1352163781 :=
  positive_midpoint (a:=31259074560) (b:=31259320320) (c:=31259566080) (lo:=1352153600) (mid:=1352163781) (hi:=1352174032) (u:=10181) (v:=10251) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259197440=1352158689 :=
  positive_midpoint (a:=31259074560) (b:=31259197440) (c:=31259320320) (lo:=1352153600) (mid:=1352158689) (hi:=1352163781) (u:=5089) (v:=5092) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259443200=1352168868 :=
  positive_midpoint (a:=31259320320) (b:=31259443200) (c:=31259566080) (lo:=1352163781) (mid:=1352168868) (hi:=1352174032) (u:=5087) (v:=5164) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260303360=1352204405 :=
  positive_midpoint (a:=31259566080) (b:=31260303360) (c:=31261286400) (lo:=1352174032) (mid:=1352204405) (hi:=1352245198) (u:=30373) (v:=40793) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259934720=1352189197 :=
  positive_midpoint (a:=31259566080) (b:=31259934720) (c:=31260303360) (lo:=1352174032) (mid:=1352189197) (hi:=1352204405) (u:=15165) (v:=15208) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259688960=1352179104 :=
  positive_midpoint (a:=31259566080) (b:=31259688960) (c:=31259934720) (lo:=1352174032) (mid:=1352179104) (hi:=1352189197) (u:=5072) (v:=10093) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259670961=1352178375 :=
  positive_midpoint (a:=31259566080) (b:=31259670961) (c:=31259688960) (lo:=1352174032) (mid:=1352178375) (hi:=1352179104) (u:=4343) (v:=729) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31259811840=1352184160 :=
  positive_midpoint (a:=31259688960) (b:=31259811840) (c:=31259934720) (lo:=1352179104) (mid:=1352184160) (hi:=1352189197) (u:=5056) (v:=5037) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260061833=1352194426 :=
  positive_midpoint (a:=31259934720) (b:=31260061833) (c:=31260303360) (lo:=1352189197) (mid:=1352194426) (hi:=1352204405) (u:=5229) (v:=9979) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260057600=1352194268 :=
  positive_midpoint (a:=31259934720) (b:=31260057600) (c:=31260061833) (lo:=1352189197) (mid:=1352194268) (hi:=1352194426) (u:=5071) (v:=158) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260180480=1352199346 :=
  positive_midpoint (a:=31260061833) (b:=31260180480) (c:=31260303360) (lo:=1352194426) (mid:=1352199346) (hi:=1352204405) (u:=4920) (v:=5059) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260794880=1352224875 :=
  positive_midpoint (a:=31260303360) (b:=31260794880) (c:=31261286400) (lo:=1352204405) (mid:=1352224875) (hi:=1352245198) (u:=20470) (v:=20323) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260549120=1352214642 :=
  positive_midpoint (a:=31260303360) (b:=31260549120) (c:=31260794880) (lo:=1352204405) (mid:=1352214642) (hi:=1352224875) (u:=10237) (v:=10233) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260426240=1352209540 :=
  positive_midpoint (a:=31260303360) (b:=31260426240) (c:=31260549120) (lo:=1352204405) (mid:=1352209540) (hi:=1352214642) (u:=5135) (v:=5102) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260672000=1352219810 :=
  positive_midpoint (a:=31260549120) (b:=31260672000) (c:=31260794880) (lo:=1352214642) (mid:=1352219810) (hi:=1352224875) (u:=5168) (v:=5065) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31261040640=1352235015 :=
  positive_midpoint (a:=31260794880) (b:=31261040640) (c:=31261286400) (lo:=1352224875) (mid:=1352235015) (hi:=1352245198) (u:=10140) (v:=10183) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31260917760=1352229957 :=
  positive_midpoint (a:=31260794880) (b:=31260917760) (c:=31261040640) (lo:=1352224875) (mid:=1352229957) (hi:=1352235015) (u:=5082) (v:=5058) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31261163520=1352240169 :=
  positive_midpoint (a:=31261040640) (b:=31261163520) (c:=31261286400) (lo:=1352235015) (mid:=1352240169) (hi:=1352245198) (u:=5154) (v:=5029) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank319937FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31256153555:ℕ).primeCounting=1352033046 := c209 h0 h1
theorem rank319931FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31256739734:ℕ).primeCounting=1352057357 := c214 h0 h1
theorem rank319927FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31257130532:ℕ).primeCounting=1352073521 := c219 h0 h1
theorem rank319919FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31257912159:ℕ).primeCounting=1352105583 := c226 h0 h1
theorem rank319901FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31259670960:ℕ).primeCounting=1352178375 := c241 h0 h1
theorem rank319897FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31260061832:ℕ).primeCounting=1352194426 := c246 h0 h1
end ConfirmedCensus31233269760To31736586240
