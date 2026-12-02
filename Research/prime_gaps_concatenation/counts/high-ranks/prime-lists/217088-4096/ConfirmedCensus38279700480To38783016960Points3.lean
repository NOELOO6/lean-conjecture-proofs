module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38279700480To38783016960Boundaries
import ConfirmedCensus38279700480To38783016960Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem c224 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305873920=1642499874 :=
  positive_midpoint (a:=38302433280) (b:=38305873920) (c:=38309626060) (lo:=1642358657) (mid:=1642499874) (hi:=1642653995) (u:=141217) (v:=154121) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304153600=1642429112 :=
  positive_midpoint (a:=38302433280) (b:=38304153600) (c:=38305873920) (lo:=1642358657) (mid:=1642429112) (hi:=1642499874) (u:=70455) (v:=70762) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303293440=1642393841 :=
  positive_midpoint (a:=38302433280) (b:=38303293440) (c:=38304153600) (lo:=1642358657) (mid:=1642393841) (hi:=1642429112) (u:=35184) (v:=35271) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302876163=1642376792 :=
  positive_midpoint (a:=38302433280) (b:=38302876163) (c:=38303293440) (lo:=1642358657) (mid:=1642376792) (hi:=1642393841) (u:=18135) (v:=17049) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302679040=1642368599 :=
  positive_midpoint (a:=38302433280) (b:=38302679040) (c:=38302876163) (lo:=1642358657) (mid:=1642368599) (hi:=1642376792) (u:=9942) (v:=8193) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302556160=1642363726 :=
  positive_midpoint (a:=38302433280) (b:=38302556160) (c:=38302679040) (lo:=1642358657) (mid:=1642363726) (hi:=1642368599) (u:=5069) (v:=4873) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302801920=1642373777 :=
  positive_midpoint (a:=38302679040) (b:=38302801920) (c:=38302876163) (lo:=1642368599) (mid:=1642373777) (hi:=1642376792) (u:=5178) (v:=3015) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303047680=1642383862 :=
  positive_midpoint (a:=38302876163) (b:=38303047680) (c:=38303293440) (lo:=1642376792) (mid:=1642383862) (hi:=1642393841) (u:=7070) (v:=9979) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302924800=1642378767 :=
  positive_midpoint (a:=38302876163) (b:=38302924800) (c:=38303047680) (lo:=1642376792) (mid:=1642378767) (hi:=1642383862) (u:=1975) (v:=5095) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303170560=1642388856 :=
  positive_midpoint (a:=38303047680) (b:=38303170560) (c:=38303293440) (lo:=1642383862) (mid:=1642388856) (hi:=1642393841) (u:=4994) (v:=4985) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303756450=1642412934 :=
  positive_midpoint (a:=38303293440) (b:=38303756450) (c:=38304153600) (lo:=1642393841) (mid:=1642412934) (hi:=1642429112) (u:=19093) (v:=16178) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303539200=1642404001 :=
  positive_midpoint (a:=38303293440) (b:=38303539200) (c:=38303756450) (lo:=1642393841) (mid:=1642404001) (hi:=1642412934) (u:=10160) (v:=8933) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303416320=1642398877 :=
  positive_midpoint (a:=38303293440) (b:=38303416320) (c:=38303539200) (lo:=1642393841) (mid:=1642398877) (hi:=1642404001) (u:=5036) (v:=5124) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303662080=1642409014 :=
  positive_midpoint (a:=38303539200) (b:=38303662080) (c:=38303756450) (lo:=1642404001) (mid:=1642409014) (hi:=1642412934) (u:=5013) (v:=3920) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303907840=1642419114 :=
  positive_midpoint (a:=38303756450) (b:=38303907840) (c:=38304153600) (lo:=1642412934) (mid:=1642419114) (hi:=1642429112) (u:=6180) (v:=9998) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38303784960=1642414107 :=
  positive_midpoint (a:=38303756450) (b:=38303784960) (c:=38303907840) (lo:=1642412934) (mid:=1642414107) (hi:=1642419114) (u:=1173) (v:=5007) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304030720=1642424064 :=
  positive_midpoint (a:=38303907840) (b:=38304030720) (c:=38304153600) (lo:=1642419114) (mid:=1642424064) (hi:=1642429112) (u:=4950) (v:=5048) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305136640=1642469353 :=
  positive_midpoint (a:=38304153600) (b:=38305136640) (c:=38305873920) (lo:=1642429112) (mid:=1642469353) (hi:=1642499874) (u:=40241) (v:=30521) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304645120=1642449185 :=
  positive_midpoint (a:=38304153600) (b:=38304645120) (c:=38305136640) (lo:=1642429112) (mid:=1642449185) (hi:=1642469353) (u:=20073) (v:=20168) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304399360=1642439146 :=
  positive_midpoint (a:=38304153600) (b:=38304399360) (c:=38304645120) (lo:=1642429112) (mid:=1642439146) (hi:=1642449185) (u:=10034) (v:=10039) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304276480=1642434108 :=
  positive_midpoint (a:=38304153600) (b:=38304276480) (c:=38304399360) (lo:=1642429112) (mid:=1642434108) (hi:=1642439146) (u:=4996) (v:=5038) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304522240=1642444180 :=
  positive_midpoint (a:=38304399360) (b:=38304522240) (c:=38304645120) (lo:=1642439146) (mid:=1642444180) (hi:=1642449185) (u:=5034) (v:=5005) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304890880=1642459241 :=
  positive_midpoint (a:=38304645120) (b:=38304890880) (c:=38305136640) (lo:=1642449185) (mid:=1642459241) (hi:=1642469353) (u:=10056) (v:=10112) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38304768000=1642454191 :=
  positive_midpoint (a:=38304645120) (b:=38304768000) (c:=38304890880) (lo:=1642449185) (mid:=1642454191) (hi:=1642459241) (u:=5006) (v:=5050) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305013760=1642464294 :=
  positive_midpoint (a:=38304890880) (b:=38305013760) (c:=38305136640) (lo:=1642459241) (mid:=1642464294) (hi:=1642469353) (u:=5053) (v:=5059) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305505280=1642484646 :=
  positive_midpoint (a:=38305136640) (b:=38305505280) (c:=38305873920) (lo:=1642469353) (mid:=1642484646) (hi:=1642499874) (u:=15293) (v:=15228) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305259520=1642474420 :=
  positive_midpoint (a:=38305136640) (b:=38305259520) (c:=38305505280) (lo:=1642469353) (mid:=1642474420) (hi:=1642484646) (u:=5067) (v:=10226) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305223684=1642472916 :=
  positive_midpoint (a:=38305136640) (b:=38305223684) (c:=38305259520) (lo:=1642469353) (mid:=1642472916) (hi:=1642474420) (u:=3563) (v:=1504) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305382400=1642479478 :=
  positive_midpoint (a:=38305259520) (b:=38305382400) (c:=38305505280) (lo:=1642474420) (mid:=1642479478) (hi:=1642484646) (u:=5058) (v:=5168) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305628160=1642489703 :=
  positive_midpoint (a:=38305505280) (b:=38305628160) (c:=38305873920) (lo:=1642484646) (mid:=1642489703) (hi:=1642499874) (u:=5057) (v:=10171) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305517144=1642485129 :=
  positive_midpoint (a:=38305505280) (b:=38305517144) (c:=38305628160) (lo:=1642484646) (mid:=1642485129) (hi:=1642489703) (u:=483) (v:=4574) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305751040=1642494782 :=
  positive_midpoint (a:=38305628160) (b:=38305751040) (c:=38305873920) (lo:=1642489703) (mid:=1642494782) (hi:=1642499874) (u:=5079) (v:=5092) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307840000=1642580550 :=
  positive_midpoint (a:=38305873920) (b:=38307840000) (c:=38309626060) (lo:=1642499874) (mid:=1642580550) (hi:=1642653995) (u:=80676) (v:=73445) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306856960=1642540153 :=
  positive_midpoint (a:=38305873920) (b:=38306856960) (c:=38307840000) (lo:=1642499874) (mid:=1642540153) (hi:=1642580550) (u:=40279) (v:=40397) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306365440=1642519825 :=
  positive_midpoint (a:=38305873920) (b:=38306365440) (c:=38306856960) (lo:=1642499874) (mid:=1642519825) (hi:=1642540153) (u:=19951) (v:=20328) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306119680=1642509859 :=
  positive_midpoint (a:=38305873920) (b:=38306119680) (c:=38306365440) (lo:=1642499874) (mid:=1642509859) (hi:=1642519825) (u:=9985) (v:=9966) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38305996800=1642504800 :=
  positive_midpoint (a:=38305873920) (b:=38305996800) (c:=38306119680) (lo:=1642499874) (mid:=1642504800) (hi:=1642509859) (u:=4926) (v:=5059) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306242560=1642514794 :=
  positive_midpoint (a:=38306119680) (b:=38306242560) (c:=38306365440) (lo:=1642509859) (mid:=1642514794) (hi:=1642519825) (u:=4935) (v:=5031) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306611200=1642530040 :=
  positive_midpoint (a:=38306365440) (b:=38306611200) (c:=38306856960) (lo:=1642519825) (mid:=1642530040) (hi:=1642540153) (u:=10215) (v:=10113) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306488320=1642524925 :=
  positive_midpoint (a:=38306365440) (b:=38306488320) (c:=38306611200) (lo:=1642519825) (mid:=1642524925) (hi:=1642530040) (u:=5100) (v:=5115) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306734080=1642535134 :=
  positive_midpoint (a:=38306611200) (b:=38306734080) (c:=38306856960) (lo:=1642530040) (mid:=1642535134) (hi:=1642540153) (u:=5094) (v:=5019) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307348480=1642560339 :=
  positive_midpoint (a:=38306856960) (b:=38307348480) (c:=38307840000) (lo:=1642540153) (mid:=1642560339) (hi:=1642580550) (u:=20186) (v:=20211) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307102720=1642550229 :=
  positive_midpoint (a:=38306856960) (b:=38307102720) (c:=38307348480) (lo:=1642540153) (mid:=1642550229) (hi:=1642560339) (u:=10076) (v:=10110) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38306979840=1642545215 :=
  positive_midpoint (a:=38306856960) (b:=38306979840) (c:=38307102720) (lo:=1642540153) (mid:=1642545215) (hi:=1642550229) (u:=5062) (v:=5014) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307225600=1642555326 :=
  positive_midpoint (a:=38307102720) (b:=38307225600) (c:=38307348480) (lo:=1642550229) (mid:=1642555326) (hi:=1642560339) (u:=5097) (v:=5013) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307594240=1642570488 :=
  positive_midpoint (a:=38307348480) (b:=38307594240) (c:=38307840000) (lo:=1642560339) (mid:=1642570488) (hi:=1642580550) (u:=10149) (v:=10062) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307471360=1642565387 :=
  positive_midpoint (a:=38307348480) (b:=38307471360) (c:=38307594240) (lo:=1642560339) (mid:=1642565387) (hi:=1642570488) (u:=5048) (v:=5101) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307717120=1642575493 :=
  positive_midpoint (a:=38307594240) (b:=38307717120) (c:=38307840000) (lo:=1642570488) (mid:=1642575493) (hi:=1642580550) (u:=5005) (v:=5057) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308700160=1642616052 :=
  positive_midpoint (a:=38307840000) (b:=38308700160) (c:=38309626060) (lo:=1642580550) (mid:=1642616052) (hi:=1642653995) (u:=35502) (v:=37943) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308208640=1642595743 :=
  positive_midpoint (a:=38307840000) (b:=38308208640) (c:=38308700160) (lo:=1642580550) (mid:=1642595743) (hi:=1642616052) (u:=15193) (v:=20309) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307962880=1642585722 :=
  positive_midpoint (a:=38307840000) (b:=38307962880) (c:=38308208640) (lo:=1642580550) (mid:=1642585722) (hi:=1642595743) (u:=5172) (v:=10021) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38307864988=1642581594 :=
  positive_midpoint (a:=38307840000) (b:=38307864988) (c:=38307962880) (lo:=1642580550) (mid:=1642581594) (hi:=1642585722) (u:=1044) (v:=4128) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308085760=1642590637 :=
  positive_midpoint (a:=38307962880) (b:=38308085760) (c:=38308208640) (lo:=1642585722) (mid:=1642590637) (hi:=1642595743) (u:=4915) (v:=5106) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308454400=1642605847 :=
  positive_midpoint (a:=38308208640) (b:=38308454400) (c:=38308700160) (lo:=1642595743) (mid:=1642605847) (hi:=1642616052) (u:=10104) (v:=10205) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308331520=1642600786 :=
  positive_midpoint (a:=38308208640) (b:=38308331520) (c:=38308454400) (lo:=1642595743) (mid:=1642600786) (hi:=1642605847) (u:=5043) (v:=5061) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308577280=1642610978 :=
  positive_midpoint (a:=38308454400) (b:=38308577280) (c:=38308700160) (lo:=1642605847) (mid:=1642610978) (hi:=1642616052) (u:=5131) (v:=5074) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309191680=1642636226 :=
  positive_midpoint (a:=38308700160) (b:=38309191680) (c:=38309626060) (lo:=1642616052) (mid:=1642636226) (hi:=1642653995) (u:=20174) (v:=17769) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308945920=1642626082 :=
  positive_midpoint (a:=38308700160) (b:=38308945920) (c:=38309191680) (lo:=1642616052) (mid:=1642626082) (hi:=1642636226) (u:=10030) (v:=10144) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38308823040=1642621044 :=
  positive_midpoint (a:=38308700160) (b:=38308823040) (c:=38308945920) (lo:=1642616052) (mid:=1642621044) (hi:=1642626082) (u:=4992) (v:=5038) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309068800=1642631187 :=
  positive_midpoint (a:=38308945920) (b:=38309068800) (c:=38309191680) (lo:=1642626082) (mid:=1642631187) (hi:=1642636226) (u:=5105) (v:=5039) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309437440=1642646323 :=
  positive_midpoint (a:=38309191680) (b:=38309437440) (c:=38309626060) (lo:=1642636226) (mid:=1642646323) (hi:=1642653995) (u:=10097) (v:=7672) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309314560=1642641289 :=
  positive_midpoint (a:=38309191680) (b:=38309314560) (c:=38309437440) (lo:=1642636226) (mid:=1642641289) (hi:=1642646323) (u:=5063) (v:=5034) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309560320=1642651359 :=
  positive_midpoint (a:=38309437440) (b:=38309560320) (c:=38309626060) (lo:=1642646323) (mid:=1642651359) (hi:=1642653995) (u:=5036) (v:=2636) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank261077FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38302876162:ℕ).primeCounting=1642376792 := c196 h0 h1
theorem rank261071FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38303756449:ℕ).primeCounting=1642412934 := c204 h0 h1
theorem rank261061FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38305223683:ℕ).primeCounting=1642472916 := c217 h0 h1
theorem rank261059FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38305517143:ℕ).primeCounting=1642485129 := c221 h0 h1
theorem rank261043FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38307864987:ℕ).primeCounting=1642581594 := c241 h0 h1
end ConfirmedCensus38279700480To38783016960
