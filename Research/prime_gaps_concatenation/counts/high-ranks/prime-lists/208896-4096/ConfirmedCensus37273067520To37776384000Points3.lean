module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37273067520To37776384000Boundaries
import ConfirmedCensus37273067520To37776384000Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37273067520To37776384000
theorem c224 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298995200=1601158558 :=
  positive_midpoint (a:=37295185920) (b:=37298995200) (c:=37302804480) (lo:=1601001873) (mid:=1601158558) (hi:=1601314895) (u:=156685) (v:=156337) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297029120=1601077846 :=
  positive_midpoint (a:=37295185920) (b:=37297029120) (c:=37298995200) (lo:=1601001873) (mid:=1601077846) (hi:=1601158558) (u:=75973) (v:=80712) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296168960=1601042328 :=
  positive_midpoint (a:=37295185920) (b:=37296168960) (c:=37297029120) (lo:=1601001873) (mid:=1601042328) (hi:=1601077846) (u:=40455) (v:=35518) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295677440=1601022142 :=
  positive_midpoint (a:=37295185920) (b:=37295677440) (c:=37296168960) (lo:=1601001873) (mid:=1601022142) (hi:=1601042328) (u:=20269) (v:=20186) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295431680=1601012078 :=
  positive_midpoint (a:=37295185920) (b:=37295431680) (c:=37295677440) (lo:=1601001873) (mid:=1601012078) (hi:=1601022142) (u:=10205) (v:=10064) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295308800=1601006971 :=
  positive_midpoint (a:=37295185920) (b:=37295308800) (c:=37295431680) (lo:=1601001873) (mid:=1601006971) (hi:=1601012078) (u:=5098) (v:=5107) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295554560=1601017152 :=
  positive_midpoint (a:=37295431680) (b:=37295554560) (c:=37295677440) (lo:=1601012078) (mid:=1601017152) (hi:=1601022142) (u:=5074) (v:=4990) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295923200=1601032274 :=
  positive_midpoint (a:=37295677440) (b:=37295923200) (c:=37296168960) (lo:=1601022142) (mid:=1601032274) (hi:=1601042328) (u:=10132) (v:=10054) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295800320=1601027240 :=
  positive_midpoint (a:=37295677440) (b:=37295800320) (c:=37295923200) (lo:=1601022142) (mid:=1601027240) (hi:=1601032274) (u:=5098) (v:=5034) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296046080=1601037315 :=
  positive_midpoint (a:=37295923200) (b:=37296046080) (c:=37296168960) (lo:=1601032274) (mid:=1601037315) (hi:=1601042328) (u:=5041) (v:=5013) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296537600=1601057582 :=
  positive_midpoint (a:=37296168960) (b:=37296537600) (c:=37297029120) (lo:=1601042328) (mid:=1601057582) (hi:=1601077846) (u:=15254) (v:=20264) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296315497=1601048448 :=
  positive_midpoint (a:=37296168960) (b:=37296315497) (c:=37296537600) (lo:=1601042328) (mid:=1601048448) (hi:=1601057582) (u:=6120) (v:=9134) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296291840=1601047489 :=
  positive_midpoint (a:=37296168960) (b:=37296291840) (c:=37296315497) (lo:=1601042328) (mid:=1601047489) (hi:=1601048448) (u:=5161) (v:=959) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296414720=1601052518 :=
  positive_midpoint (a:=37296315497) (b:=37296414720) (c:=37296537600) (lo:=1601048448) (mid:=1601052518) (hi:=1601057582) (u:=4070) (v:=5064) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296783360=1601067654 :=
  positive_midpoint (a:=37296537600) (b:=37296783360) (c:=37297029120) (lo:=1601057582) (mid:=1601067654) (hi:=1601077846) (u:=10072) (v:=10192) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296660480=1601062664 :=
  positive_midpoint (a:=37296537600) (b:=37296660480) (c:=37296783360) (lo:=1601057582) (mid:=1601062664) (hi:=1601067654) (u:=5082) (v:=4990) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37296906240=1601072710 :=
  positive_midpoint (a:=37296783360) (b:=37296906240) (c:=37297029120) (lo:=1601067654) (mid:=1601072710) (hi:=1601077846) (u:=5056) (v:=5136) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298012160=1601118194 :=
  positive_midpoint (a:=37297029120) (b:=37298012160) (c:=37298995200) (lo:=1601077846) (mid:=1601118194) (hi:=1601158558) (u:=40348) (v:=40364) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297520640=1601097998 :=
  positive_midpoint (a:=37297029120) (b:=37297520640) (c:=37298012160) (lo:=1601077846) (mid:=1601097998) (hi:=1601118194) (u:=20152) (v:=20196) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297274880=1601087929 :=
  positive_midpoint (a:=37297029120) (b:=37297274880) (c:=37297520640) (lo:=1601077846) (mid:=1601087929) (hi:=1601097998) (u:=10083) (v:=10069) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297152000=1601082918 :=
  positive_midpoint (a:=37297029120) (b:=37297152000) (c:=37297274880) (lo:=1601077846) (mid:=1601082918) (hi:=1601087929) (u:=5072) (v:=5011) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297397760=1601092992 :=
  positive_midpoint (a:=37297274880) (b:=37297397760) (c:=37297520640) (lo:=1601087929) (mid:=1601092992) (hi:=1601097998) (u:=5063) (v:=5006) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297766400=1601108128 :=
  positive_midpoint (a:=37297520640) (b:=37297766400) (c:=37298012160) (lo:=1601097998) (mid:=1601108128) (hi:=1601118194) (u:=10130) (v:=10066) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297643520=1601103086 :=
  positive_midpoint (a:=37297520640) (b:=37297643520) (c:=37297766400) (lo:=1601097998) (mid:=1601103086) (hi:=1601108128) (u:=5088) (v:=5042) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37297889280=1601113180 :=
  positive_midpoint (a:=37297766400) (b:=37297889280) (c:=37298012160) (lo:=1601108128) (mid:=1601113180) (hi:=1601118194) (u:=5052) (v:=5014) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298503680=1601138345 :=
  positive_midpoint (a:=37298012160) (b:=37298503680) (c:=37298995200) (lo:=1601118194) (mid:=1601138345) (hi:=1601158558) (u:=20151) (v:=20213) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298257920=1601128282 :=
  positive_midpoint (a:=37298012160) (b:=37298257920) (c:=37298503680) (lo:=1601118194) (mid:=1601128282) (hi:=1601138345) (u:=10088) (v:=10063) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298135040=1601123202 :=
  positive_midpoint (a:=37298012160) (b:=37298135040) (c:=37298257920) (lo:=1601118194) (mid:=1601123202) (hi:=1601128282) (u:=5008) (v:=5080) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298380800=1601133315 :=
  positive_midpoint (a:=37298257920) (b:=37298380800) (c:=37298503680) (lo:=1601128282) (mid:=1601133315) (hi:=1601138345) (u:=5033) (v:=5030) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298749440=1601148376 :=
  positive_midpoint (a:=37298503680) (b:=37298749440) (c:=37298995200) (lo:=1601138345) (mid:=1601148376) (hi:=1601158558) (u:=10031) (v:=10182) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298626560=1601143344 :=
  positive_midpoint (a:=37298503680) (b:=37298626560) (c:=37298749440) (lo:=1601138345) (mid:=1601143344) (hi:=1601148376) (u:=4999) (v:=5032) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37298872320=1601153536 :=
  positive_midpoint (a:=37298749440) (b:=37298872320) (c:=37298995200) (lo:=1601148376) (mid:=1601153536) (hi:=1601158558) (u:=5160) (v:=5022) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300838400=1601234179 :=
  positive_midpoint (a:=37298995200) (b:=37300838400) (c:=37302804480) (lo:=1601158558) (mid:=1601234179) (hi:=1601314895) (u:=75621) (v:=80716) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299978240=1601198851 :=
  positive_midpoint (a:=37298995200) (b:=37299978240) (c:=37300838400) (lo:=1601158558) (mid:=1601198851) (hi:=1601234179) (u:=40293) (v:=35328) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299486720=1601178615 :=
  positive_midpoint (a:=37298995200) (b:=37299486720) (c:=37299978240) (lo:=1601158558) (mid:=1601178615) (hi:=1601198851) (u:=20057) (v:=20236) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299240960=1601168645 :=
  positive_midpoint (a:=37298995200) (b:=37299240960) (c:=37299486720) (lo:=1601158558) (mid:=1601168645) (hi:=1601178615) (u:=10087) (v:=9970) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299118080=1601163584 :=
  positive_midpoint (a:=37298995200) (b:=37299118080) (c:=37299240960) (lo:=1601158558) (mid:=1601163584) (hi:=1601168645) (u:=5026) (v:=5061) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299363840=1601173643 :=
  positive_midpoint (a:=37299240960) (b:=37299363840) (c:=37299486720) (lo:=1601168645) (mid:=1601173643) (hi:=1601178615) (u:=4998) (v:=4972) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299732480=1601188773 :=
  positive_midpoint (a:=37299486720) (b:=37299732480) (c:=37299978240) (lo:=1601178615) (mid:=1601188773) (hi:=1601198851) (u:=10158) (v:=10078) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299609600=1601183671 :=
  positive_midpoint (a:=37299486720) (b:=37299609600) (c:=37299732480) (lo:=1601178615) (mid:=1601183671) (hi:=1601188773) (u:=5056) (v:=5102) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37299855360=1601193775 :=
  positive_midpoint (a:=37299732480) (b:=37299855360) (c:=37299978240) (lo:=1601188773) (mid:=1601193775) (hi:=1601198851) (u:=5002) (v:=5076) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300469760=1601219046 :=
  positive_midpoint (a:=37299978240) (b:=37300469760) (c:=37300838400) (lo:=1601198851) (mid:=1601219046) (hi:=1601234179) (u:=20195) (v:=15133) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300224000=1601208876 :=
  positive_midpoint (a:=37299978240) (b:=37300224000) (c:=37300469760) (lo:=1601198851) (mid:=1601208876) (hi:=1601219046) (u:=10025) (v:=10170) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300101120=1601203892 :=
  positive_midpoint (a:=37299978240) (b:=37300101120) (c:=37300224000) (lo:=1601198851) (mid:=1601203892) (hi:=1601208876) (u:=5041) (v:=4984) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300346880=1601213956 :=
  positive_midpoint (a:=37300224000) (b:=37300346880) (c:=37300469760) (lo:=1601208876) (mid:=1601213956) (hi:=1601219046) (u:=5080) (v:=5090) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300715520=1601229116 :=
  positive_midpoint (a:=37300469760) (b:=37300715520) (c:=37300838400) (lo:=1601219046) (mid:=1601229116) (hi:=1601234179) (u:=10070) (v:=5063) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300592640=1601224063 :=
  positive_midpoint (a:=37300469760) (b:=37300592640) (c:=37300715520) (lo:=1601219046) (mid:=1601224063) (hi:=1601229116) (u:=5017) (v:=5053) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300767277=1601231231 :=
  positive_midpoint (a:=37300715520) (b:=37300767277) (c:=37300838400) (lo:=1601229116) (mid:=1601231231) (hi:=1601234179) (u:=2115) (v:=2948) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301821440=1601274507 :=
  positive_midpoint (a:=37300838400) (b:=37301821440) (c:=37302804480) (lo:=1601234179) (mid:=1601274507) (hi:=1601314895) (u:=40328) (v:=40388) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301329920=1601254235 :=
  positive_midpoint (a:=37300838400) (b:=37301329920) (c:=37301821440) (lo:=1601234179) (mid:=1601254235) (hi:=1601274507) (u:=20056) (v:=20272) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301084160=1601244226 :=
  positive_midpoint (a:=37300838400) (b:=37301084160) (c:=37301329920) (lo:=1601234179) (mid:=1601244226) (hi:=1601254235) (u:=10047) (v:=10009) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37300961280=1601239254 :=
  positive_midpoint (a:=37300838400) (b:=37300961280) (c:=37301084160) (lo:=1601234179) (mid:=1601239254) (hi:=1601244226) (u:=5075) (v:=4972) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301207040=1601249198 :=
  positive_midpoint (a:=37301084160) (b:=37301207040) (c:=37301329920) (lo:=1601244226) (mid:=1601249198) (hi:=1601254235) (u:=4972) (v:=5037) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301575680=1601264376 :=
  positive_midpoint (a:=37301329920) (b:=37301575680) (c:=37301821440) (lo:=1601254235) (mid:=1601264376) (hi:=1601274507) (u:=10141) (v:=10131) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301452800=1601259278 :=
  positive_midpoint (a:=37301329920) (b:=37301452800) (c:=37301575680) (lo:=1601254235) (mid:=1601259278) (hi:=1601264376) (u:=5043) (v:=5098) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301698560=1601269481 :=
  positive_midpoint (a:=37301575680) (b:=37301698560) (c:=37301821440) (lo:=1601264376) (mid:=1601269481) (hi:=1601274507) (u:=5105) (v:=5026) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302312960=1601294642 :=
  positive_midpoint (a:=37301821440) (b:=37302312960) (c:=37302804480) (lo:=1601274507) (mid:=1601294642) (hi:=1601314895) (u:=20135) (v:=20253) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302067200=1601284491 :=
  positive_midpoint (a:=37301821440) (b:=37302067200) (c:=37302312960) (lo:=1601274507) (mid:=1601284491) (hi:=1601294642) (u:=9984) (v:=10151) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37301944320=1601279502 :=
  positive_midpoint (a:=37301821440) (b:=37301944320) (c:=37302067200) (lo:=1601274507) (mid:=1601279502) (hi:=1601284491) (u:=4995) (v:=4989) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302190080=1601289557 :=
  positive_midpoint (a:=37302067200) (b:=37302190080) (c:=37302312960) (lo:=1601284491) (mid:=1601289557) (hi:=1601294642) (u:=5066) (v:=5085) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302558720=1601304815 :=
  positive_midpoint (a:=37302312960) (b:=37302558720) (c:=37302804480) (lo:=1601294642) (mid:=1601304815) (hi:=1601314895) (u:=10173) (v:=10080) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302435840=1601299709 :=
  positive_midpoint (a:=37302312960) (b:=37302435840) (c:=37302558720) (lo:=1601294642) (mid:=1601299709) (hi:=1601304815) (u:=5067) (v:=5106) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302681600=1601309860 :=
  positive_midpoint (a:=37302558720) (b:=37302681600) (c:=37302804480) (lo:=1601304815) (mid:=1601309860) (hi:=1601314895) (u:=5045) (v:=5035) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank268123FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37296315496:ℕ).primeCounting=1601048448 := c202 h0 h1
theorem rank268091FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37300767276:ℕ).primeCounting=1601231231 := c239 h0 h1
end ConfirmedCensus37273067520To37776384000
