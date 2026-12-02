module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34756485120To35259801600Boundaries
import ConfirmedCensus34756485120To35259801600Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34756485120To35259801600
theorem c224 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782412800=1497625618 :=
  positive_midpoint (a:=34778603520) (b:=34782412800) (c:=34786099200) (lo:=1497468525) (mid:=1497625618) (hi:=1497777631) (u:=157093) (v:=152013) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780569600=1497549716 :=
  positive_midpoint (a:=34778603520) (b:=34780569600) (c:=34782412800) (lo:=1497468525) (mid:=1497549716) (hi:=1497625618) (u:=81191) (v:=75902) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779586560=1497509102 :=
  positive_midpoint (a:=34778603520) (b:=34779586560) (c:=34780569600) (lo:=1497468525) (mid:=1497509102) (hi:=1497549716) (u:=40577) (v:=40614) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779095040=1497488877 :=
  positive_midpoint (a:=34778603520) (b:=34779095040) (c:=34779586560) (lo:=1497468525) (mid:=1497488877) (hi:=1497509102) (u:=20352) (v:=20225) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778849280=1497478683 :=
  positive_midpoint (a:=34778603520) (b:=34778849280) (c:=34779095040) (lo:=1497468525) (mid:=1497478683) (hi:=1497488877) (u:=10158) (v:=10194) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778726400=1497473611 :=
  positive_midpoint (a:=34778603520) (b:=34778726400) (c:=34778849280) (lo:=1497468525) (mid:=1497473611) (hi:=1497478683) (u:=5086) (v:=5072) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778972160=1497483805 :=
  positive_midpoint (a:=34778849280) (b:=34778972160) (c:=34779095040) (lo:=1497478683) (mid:=1497483805) (hi:=1497488877) (u:=5122) (v:=5072) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779340800=1497498934 :=
  positive_midpoint (a:=34779095040) (b:=34779340800) (c:=34779586560) (lo:=1497488877) (mid:=1497498934) (hi:=1497509102) (u:=10057) (v:=10168) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779217920=1497493869 :=
  positive_midpoint (a:=34779095040) (b:=34779217920) (c:=34779340800) (lo:=1497488877) (mid:=1497493869) (hi:=1497498934) (u:=4992) (v:=5065) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779463680=1497504028 :=
  positive_midpoint (a:=34779340800) (b:=34779463680) (c:=34779586560) (lo:=1497498934) (mid:=1497504028) (hi:=1497509102) (u:=5094) (v:=5074) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780078080=1497529476 :=
  positive_midpoint (a:=34779586560) (b:=34780078080) (c:=34780569600) (lo:=1497509102) (mid:=1497529476) (hi:=1497549716) (u:=20374) (v:=20240) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779832320=1497519299 :=
  positive_midpoint (a:=34779586560) (b:=34779832320) (c:=34780078080) (lo:=1497509102) (mid:=1497519299) (hi:=1497529476) (u:=10197) (v:=10177) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779709440=1497514225 :=
  positive_midpoint (a:=34779586560) (b:=34779709440) (c:=34779832320) (lo:=1497509102) (mid:=1497514225) (hi:=1497519299) (u:=5123) (v:=5074) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34779955200=1497524332 :=
  positive_midpoint (a:=34779832320) (b:=34779955200) (c:=34780078080) (lo:=1497519299) (mid:=1497524332) (hi:=1497529476) (u:=5033) (v:=5144) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780323840=1497539540 :=
  positive_midpoint (a:=34780078080) (b:=34780323840) (c:=34780569600) (lo:=1497529476) (mid:=1497539540) (hi:=1497549716) (u:=10064) (v:=10176) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780200960=1497534495 :=
  positive_midpoint (a:=34780078080) (b:=34780200960) (c:=34780323840) (lo:=1497529476) (mid:=1497534495) (hi:=1497539540) (u:=5019) (v:=5045) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780446720=1497544723 :=
  positive_midpoint (a:=34780323840) (b:=34780446720) (c:=34780569600) (lo:=1497539540) (mid:=1497544723) (hi:=1497549716) (u:=5183) (v:=4993) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781552640=1497590052 :=
  positive_midpoint (a:=34780569600) (b:=34781552640) (c:=34782412800) (lo:=1497549716) (mid:=1497590052) (hi:=1497625618) (u:=40336) (v:=35566) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781061120=1497569837 :=
  positive_midpoint (a:=34780569600) (b:=34781061120) (c:=34781552640) (lo:=1497549716) (mid:=1497569837) (hi:=1497590052) (u:=20121) (v:=20215) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780815360=1497559717 :=
  positive_midpoint (a:=34780569600) (b:=34780815360) (c:=34781061120) (lo:=1497549716) (mid:=1497559717) (hi:=1497569837) (u:=10001) (v:=10120) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780692480=1497554727 :=
  positive_midpoint (a:=34780569600) (b:=34780692480) (c:=34780815360) (lo:=1497549716) (mid:=1497554727) (hi:=1497559717) (u:=5011) (v:=4990) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34780938240=1497564775 :=
  positive_midpoint (a:=34780815360) (b:=34780938240) (c:=34781061120) (lo:=1497559717) (mid:=1497564775) (hi:=1497569837) (u:=5058) (v:=5062) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781306880=1497579966 :=
  positive_midpoint (a:=34781061120) (b:=34781306880) (c:=34781552640) (lo:=1497569837) (mid:=1497579966) (hi:=1497590052) (u:=10129) (v:=10086) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781184000=1497574927 :=
  positive_midpoint (a:=34781061120) (b:=34781184000) (c:=34781306880) (lo:=1497569837) (mid:=1497574927) (hi:=1497579966) (u:=5090) (v:=5039) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781429760=1497585046 :=
  positive_midpoint (a:=34781306880) (b:=34781429760) (c:=34781552640) (lo:=1497579966) (mid:=1497585046) (hi:=1497590052) (u:=5080) (v:=5006) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782044160=1497610367 :=
  positive_midpoint (a:=34781552640) (b:=34782044160) (c:=34782412800) (lo:=1497590052) (mid:=1497610367) (hi:=1497625618) (u:=20315) (v:=15251) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781798400=1497600202 :=
  positive_midpoint (a:=34781552640) (b:=34781798400) (c:=34782044160) (lo:=1497590052) (mid:=1497600202) (hi:=1497610367) (u:=10150) (v:=10165) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781675520=1497595176 :=
  positive_midpoint (a:=34781552640) (b:=34781675520) (c:=34781798400) (lo:=1497590052) (mid:=1497595176) (hi:=1497600202) (u:=5124) (v:=5026) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34781921280=1497605270 :=
  positive_midpoint (a:=34781798400) (b:=34781921280) (c:=34782044160) (lo:=1497600202) (mid:=1497605270) (hi:=1497610367) (u:=5068) (v:=5097) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782245751=1497618658 :=
  positive_midpoint (a:=34782044160) (b:=34782245751) (c:=34782412800) (lo:=1497610367) (mid:=1497618658) (hi:=1497625618) (u:=8291) (v:=6960) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782167040=1497615408 :=
  positive_midpoint (a:=34782044160) (b:=34782167040) (c:=34782245751) (lo:=1497610367) (mid:=1497615408) (hi:=1497618658) (u:=5041) (v:=3250) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782289920=1497620519 :=
  positive_midpoint (a:=34782245751) (b:=34782289920) (c:=34782412800) (lo:=1497618658) (mid:=1497620519) (hi:=1497625618) (u:=1861) (v:=5099) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784133120=1497696582 :=
  positive_midpoint (a:=34782412800) (b:=34784133120) (c:=34786099200) (lo:=1497625618) (mid:=1497696582) (hi:=1497777631) (u:=70964) (v:=81049) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783272960=1497661104 :=
  positive_midpoint (a:=34782412800) (b:=34783272960) (c:=34784133120) (lo:=1497625618) (mid:=1497661104) (hi:=1497696582) (u:=35486) (v:=35478) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782781440=1497640924 :=
  positive_midpoint (a:=34782412800) (b:=34782781440) (c:=34783272960) (lo:=1497625618) (mid:=1497640924) (hi:=1497661104) (u:=15306) (v:=20180) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782535680=1497630675 :=
  positive_midpoint (a:=34782412800) (b:=34782535680) (c:=34782781440) (lo:=1497625618) (mid:=1497630675) (hi:=1497640924) (u:=5057) (v:=10249) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782487714=1497628697 :=
  positive_midpoint (a:=34782412800) (b:=34782487714) (c:=34782535680) (lo:=1497625618) (mid:=1497628697) (hi:=1497630675) (u:=3079) (v:=1978) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782658560=1497635886 :=
  positive_midpoint (a:=34782535680) (b:=34782658560) (c:=34782781440) (lo:=1497630675) (mid:=1497635886) (hi:=1497640924) (u:=5211) (v:=5038) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783027200=1497651150 :=
  positive_midpoint (a:=34782781440) (b:=34783027200) (c:=34783272960) (lo:=1497640924) (mid:=1497651150) (hi:=1497661104) (u:=10226) (v:=9954) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34782904320=1497646023 :=
  positive_midpoint (a:=34782781440) (b:=34782904320) (c:=34783027200) (lo:=1497640924) (mid:=1497646023) (hi:=1497651150) (u:=5099) (v:=5127) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783150080=1497656127 :=
  positive_midpoint (a:=34783027200) (b:=34783150080) (c:=34783272960) (lo:=1497651150) (mid:=1497656127) (hi:=1497661104) (u:=4977) (v:=4977) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783697577=1497678686 :=
  positive_midpoint (a:=34783272960) (b:=34783697577) (c:=34784133120) (lo:=1497661104) (mid:=1497678686) (hi:=1497696582) (u:=17582) (v:=17896) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783518720=1497671299 :=
  positive_midpoint (a:=34783272960) (b:=34783518720) (c:=34783697577) (lo:=1497661104) (mid:=1497671299) (hi:=1497678686) (u:=10195) (v:=7387) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783395840=1497666219 :=
  positive_midpoint (a:=34783272960) (b:=34783395840) (c:=34783518720) (lo:=1497661104) (mid:=1497666219) (hi:=1497671299) (u:=5115) (v:=5080) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783641600=1497676339 :=
  positive_midpoint (a:=34783518720) (b:=34783641600) (c:=34783697577) (lo:=1497671299) (mid:=1497676339) (hi:=1497678686) (u:=5040) (v:=2347) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783887360=1497686527 :=
  positive_midpoint (a:=34783697577) (b:=34783887360) (c:=34784133120) (lo:=1497678686) (mid:=1497686527) (hi:=1497696582) (u:=7841) (v:=10055) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34783764480=1497681461 :=
  positive_midpoint (a:=34783697577) (b:=34783764480) (c:=34783887360) (lo:=1497678686) (mid:=1497681461) (hi:=1497686527) (u:=2775) (v:=5066) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784010240=1497691468 :=
  positive_midpoint (a:=34783887360) (b:=34784010240) (c:=34784133120) (lo:=1497686527) (mid:=1497691468) (hi:=1497696582) (u:=4941) (v:=5114) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785116160=1497736956 :=
  positive_midpoint (a:=34784133120) (b:=34785116160) (c:=34786099200) (lo:=1497696582) (mid:=1497736956) (hi:=1497777631) (u:=40374) (v:=40675) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784624640=1497716757 :=
  positive_midpoint (a:=34784133120) (b:=34784624640) (c:=34785116160) (lo:=1497696582) (mid:=1497716757) (hi:=1497736956) (u:=20175) (v:=20199) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784378880=1497706691 :=
  positive_midpoint (a:=34784133120) (b:=34784378880) (c:=34784624640) (lo:=1497696582) (mid:=1497706691) (hi:=1497716757) (u:=10109) (v:=10066) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784256000=1497701660 :=
  positive_midpoint (a:=34784133120) (b:=34784256000) (c:=34784378880) (lo:=1497696582) (mid:=1497701660) (hi:=1497706691) (u:=5078) (v:=5031) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784501760=1497711785 :=
  positive_midpoint (a:=34784378880) (b:=34784501760) (c:=34784624640) (lo:=1497706691) (mid:=1497711785) (hi:=1497716757) (u:=5094) (v:=4972) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784870400=1497726877 :=
  positive_midpoint (a:=34784624640) (b:=34784870400) (c:=34785116160) (lo:=1497716757) (mid:=1497726877) (hi:=1497736956) (u:=10120) (v:=10079) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784747520=1497721880 :=
  positive_midpoint (a:=34784624640) (b:=34784747520) (c:=34784870400) (lo:=1497716757) (mid:=1497721880) (hi:=1497726877) (u:=5123) (v:=4997) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34784993280=1497731913 :=
  positive_midpoint (a:=34784870400) (b:=34784993280) (c:=34785116160) (lo:=1497726877) (mid:=1497731913) (hi:=1497736956) (u:=5036) (v:=5043) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785607680=1497757486 :=
  positive_midpoint (a:=34785116160) (b:=34785607680) (c:=34786099200) (lo:=1497736956) (mid:=1497757486) (hi:=1497777631) (u:=20530) (v:=20145) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785361920=1497747275 :=
  positive_midpoint (a:=34785116160) (b:=34785361920) (c:=34785607680) (lo:=1497736956) (mid:=1497747275) (hi:=1497757486) (u:=10319) (v:=10211) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785239040=1497742068 :=
  positive_midpoint (a:=34785116160) (b:=34785239040) (c:=34785361920) (lo:=1497736956) (mid:=1497742068) (hi:=1497747275) (u:=5112) (v:=5207) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785484800=1497752408 :=
  positive_midpoint (a:=34785361920) (b:=34785484800) (c:=34785607680) (lo:=1497747275) (mid:=1497752408) (hi:=1497757486) (u:=5133) (v:=5078) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785853440=1497767553 :=
  positive_midpoint (a:=34785607680) (b:=34785853440) (c:=34786099200) (lo:=1497757486) (mid:=1497767553) (hi:=1497777631) (u:=10067) (v:=10078) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785730560=1497762495 :=
  positive_midpoint (a:=34785607680) (b:=34785730560) (c:=34785853440) (lo:=1497757486) (mid:=1497762495) (hi:=1497767553) (u:=5009) (v:=5058) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34785976320=1497772678 :=
  positive_midpoint (a:=34785853440) (b:=34785976320) (c:=34786099200) (lo:=1497767553) (mid:=1497772678) (hi:=1497777631) (u:=5125) (v:=4953) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank287503FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34782245750:ℕ).primeCounting=1497618658 := c222 h0 h1
theorem rank287501FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34782487713:ℕ).primeCounting=1497628697 := c225 h0 h1
theorem rank287491FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34783697576:ℕ).primeCounting=1497678686 := c236 h0 h1
end ConfirmedCensus34756485120To35259801600
