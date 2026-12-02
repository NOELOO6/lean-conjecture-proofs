module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c224 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244456960=1268671835 :=
  positive_midpoint (a:=29241219593) (b:=29244456960) (c:=29248143360) (lo:=1268537693) (mid:=1268671835) (hi:=1268825016) (u:=134142) (v:=153181) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242982400=1268610720 :=
  positive_midpoint (a:=29241219593) (b:=29242982400) (c:=29244456960) (lo:=1268537693) (mid:=1268610720) (hi:=1268671835) (u:=73027) (v:=61115) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242122240=1268575114 :=
  positive_midpoint (a:=29241219593) (b:=29242122240) (c:=29242982400) (lo:=1268537693) (mid:=1268575114) (hi:=1268610720) (u:=37421) (v:=35606) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241630720=1268554747 :=
  positive_midpoint (a:=29241219593) (b:=29241630720) (c:=29242122240) (lo:=1268537693) (mid:=1268554747) (hi:=1268575114) (u:=17054) (v:=20367) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241384960=1268544509 :=
  positive_midpoint (a:=29241219593) (b:=29241384960) (c:=29241630720) (lo:=1268537693) (mid:=1268544509) (hi:=1268554747) (u:=6816) (v:=10238) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241262080=1268539447 :=
  positive_midpoint (a:=29241219593) (b:=29241262080) (c:=29241384960) (lo:=1268537693) (mid:=1268539447) (hi:=1268544509) (u:=1754) (v:=5062) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241507840=1268549656 :=
  positive_midpoint (a:=29241384960) (b:=29241507840) (c:=29241630720) (lo:=1268544509) (mid:=1268549656) (hi:=1268554747) (u:=5147) (v:=5091) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241876480=1268564937 :=
  positive_midpoint (a:=29241630720) (b:=29241876480) (c:=29242122240) (lo:=1268554747) (mid:=1268564937) (hi:=1268575114) (u:=10190) (v:=10177) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241753600=1268559864 :=
  positive_midpoint (a:=29241630720) (b:=29241753600) (c:=29241876480) (lo:=1268554747) (mid:=1268559864) (hi:=1268564937) (u:=5117) (v:=5073) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241999360=1268570028 :=
  positive_midpoint (a:=29241876480) (b:=29241999360) (c:=29242122240) (lo:=1268564937) (mid:=1268570028) (hi:=1268575114) (u:=5091) (v:=5086) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242613760=1268595520 :=
  positive_midpoint (a:=29242122240) (b:=29242613760) (c:=29242982400) (lo:=1268575114) (mid:=1268595520) (hi:=1268610720) (u:=20406) (v:=15200) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242368000=1268585270 :=
  positive_midpoint (a:=29242122240) (b:=29242368000) (c:=29242613760) (lo:=1268575114) (mid:=1268585270) (hi:=1268595520) (u:=10156) (v:=10250) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242245120=1268580131 :=
  positive_midpoint (a:=29242122240) (b:=29242245120) (c:=29242368000) (lo:=1268575114) (mid:=1268580131) (hi:=1268585270) (u:=5017) (v:=5139) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242490880=1268590459 :=
  positive_midpoint (a:=29242368000) (b:=29242490880) (c:=29242613760) (lo:=1268585270) (mid:=1268590459) (hi:=1268595520) (u:=5189) (v:=5061) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242859520=1268605703 :=
  positive_midpoint (a:=29242613760) (b:=29242859520) (c:=29242982400) (lo:=1268595520) (mid:=1268605703) (hi:=1268610720) (u:=10183) (v:=5017) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242736640=1268600543 :=
  positive_midpoint (a:=29242613760) (b:=29242736640) (c:=29242859520) (lo:=1268595520) (mid:=1268600543) (hi:=1268605703) (u:=5023) (v:=5160) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29242929791=1268608573 :=
  positive_midpoint (a:=29242859520) (b:=29242929791) (c:=29242982400) (lo:=1268605703) (mid:=1268608573) (hi:=1268610720) (u:=2870) (v:=2147) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243784965=1268643889 :=
  positive_midpoint (a:=29242982400) (b:=29243784965) (c:=29244456960) (lo:=1268610720) (mid:=1268643889) (hi:=1268671835) (u:=33169) (v:=27946) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243351040=1268625943 :=
  positive_midpoint (a:=29242982400) (b:=29243351040) (c:=29243784965) (lo:=1268610720) (mid:=1268625943) (hi:=1268643889) (u:=15223) (v:=17946) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243228160=1268620852 :=
  positive_midpoint (a:=29242982400) (b:=29243228160) (c:=29243351040) (lo:=1268610720) (mid:=1268620852) (hi:=1268625943) (u:=10132) (v:=5091) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243105280=1268615826 :=
  positive_midpoint (a:=29242982400) (b:=29243105280) (c:=29243228160) (lo:=1268610720) (mid:=1268615826) (hi:=1268620852) (u:=5106) (v:=5026) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243271855=1268622675 :=
  positive_midpoint (a:=29243228160) (b:=29243271855) (c:=29243351040) (lo:=1268620852) (mid:=1268622675) (hi:=1268625943) (u:=1823) (v:=3268) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243596800=1268636135 :=
  positive_midpoint (a:=29243351040) (b:=29243596800) (c:=29243784965) (lo:=1268625943) (mid:=1268636135) (hi:=1268643889) (u:=10192) (v:=7754) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243473920=1268631101 :=
  positive_midpoint (a:=29243351040) (b:=29243473920) (c:=29243596800) (lo:=1268625943) (mid:=1268631101) (hi:=1268636135) (u:=5158) (v:=5034) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243719680=1268641240 :=
  positive_midpoint (a:=29243596800) (b:=29243719680) (c:=29243784965) (lo:=1268636135) (mid:=1268641240) (hi:=1268643889) (u:=5105) (v:=2649) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244088320=1268656471 :=
  positive_midpoint (a:=29243784965) (b:=29244088320) (c:=29244456960) (lo:=1268643889) (mid:=1268656471) (hi:=1268671835) (u:=12582) (v:=15364) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243956006=1268651017 :=
  positive_midpoint (a:=29243784965) (b:=29243956006) (c:=29244088320) (lo:=1268643889) (mid:=1268651017) (hi:=1268656471) (u:=7128) (v:=5454) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243842560=1268646289 :=
  positive_midpoint (a:=29243784965) (b:=29243842560) (c:=29243956006) (lo:=1268643889) (mid:=1268646289) (hi:=1268651017) (u:=2400) (v:=4728) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29243965440=1268651401 :=
  positive_midpoint (a:=29243956006) (b:=29243965440) (c:=29244088320) (lo:=1268651017) (mid:=1268651401) (hi:=1268656471) (u:=384) (v:=5070) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244298093=1268665202 :=
  positive_midpoint (a:=29244088320) (b:=29244298093) (c:=29244456960) (lo:=1268656471) (mid:=1268665202) (hi:=1268671835) (u:=8731) (v:=6633) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244211200=1268661586 :=
  positive_midpoint (a:=29244088320) (b:=29244211200) (c:=29244298093) (lo:=1268656471) (mid:=1268661586) (hi:=1268665202) (u:=5115) (v:=3616) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244334080=1268666660 :=
  positive_midpoint (a:=29244298093) (b:=29244334080) (c:=29244456960) (lo:=1268665202) (mid:=1268666660) (hi:=1268671835) (u:=1458) (v:=5175) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246300160=1268748482 :=
  positive_midpoint (a:=29244456960) (b:=29246300160) (c:=29248143360) (lo:=1268671835) (mid:=1268748482) (hi:=1268825016) (u:=76647) (v:=76534) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245440000=1268712583 :=
  positive_midpoint (a:=29244456960) (b:=29245440000) (c:=29246300160) (lo:=1268671835) (mid:=1268712583) (hi:=1268748482) (u:=40748) (v:=35899) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244948480=1268692226 :=
  positive_midpoint (a:=29244456960) (b:=29244948480) (c:=29245440000) (lo:=1268671835) (mid:=1268692226) (hi:=1268712583) (u:=20391) (v:=20357) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244702720=1268682066 :=
  positive_midpoint (a:=29244456960) (b:=29244702720) (c:=29244948480) (lo:=1268671835) (mid:=1268682066) (hi:=1268692226) (u:=10231) (v:=10160) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244579840=1268676917 :=
  positive_midpoint (a:=29244456960) (b:=29244579840) (c:=29244702720) (lo:=1268671835) (mid:=1268676917) (hi:=1268682066) (u:=5082) (v:=5149) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29244825600=1268687142 :=
  positive_midpoint (a:=29244702720) (b:=29244825600) (c:=29244948480) (lo:=1268682066) (mid:=1268687142) (hi:=1268692226) (u:=5076) (v:=5084) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245194240=1268702292 :=
  positive_midpoint (a:=29244948480) (b:=29245194240) (c:=29245440000) (lo:=1268692226) (mid:=1268702292) (hi:=1268712583) (u:=10066) (v:=10291) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245071360=1268697301 :=
  positive_midpoint (a:=29244948480) (b:=29245071360) (c:=29245194240) (lo:=1268692226) (mid:=1268697301) (hi:=1268702292) (u:=5075) (v:=4991) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245317120=1268707519 :=
  positive_midpoint (a:=29245194240) (b:=29245317120) (c:=29245440000) (lo:=1268702292) (mid:=1268707519) (hi:=1268712583) (u:=5227) (v:=5064) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245931520=1268733049 :=
  positive_midpoint (a:=29245440000) (b:=29245931520) (c:=29246300160) (lo:=1268712583) (mid:=1268733049) (hi:=1268748482) (u:=20466) (v:=15433) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245685760=1268722774 :=
  positive_midpoint (a:=29245440000) (b:=29245685760) (c:=29245931520) (lo:=1268712583) (mid:=1268722774) (hi:=1268733049) (u:=10191) (v:=10275) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245562880=1268717652 :=
  positive_midpoint (a:=29245440000) (b:=29245562880) (c:=29245685760) (lo:=1268712583) (mid:=1268717652) (hi:=1268722774) (u:=5069) (v:=5122) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29245808640=1268727951 :=
  positive_midpoint (a:=29245685760) (b:=29245808640) (c:=29245931520) (lo:=1268722774) (mid:=1268727951) (hi:=1268733049) (u:=5177) (v:=5098) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246054400=1268738158 :=
  positive_midpoint (a:=29245931520) (b:=29246054400) (c:=29246300160) (lo:=1268733049) (mid:=1268738158) (hi:=1268748482) (u:=5109) (v:=10324) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246008651=1268736273 :=
  positive_midpoint (a:=29245931520) (b:=29246008651) (c:=29246054400) (lo:=1268733049) (mid:=1268736273) (hi:=1268738158) (u:=3224) (v:=1885) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246177280=1268743324 :=
  positive_midpoint (a:=29246054400) (b:=29246177280) (c:=29246300160) (lo:=1268738158) (mid:=1268743324) (hi:=1268748482) (u:=5166) (v:=5158) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247283200=1268789437 :=
  positive_midpoint (a:=29246300160) (b:=29247283200) (c:=29248143360) (lo:=1268748482) (mid:=1268789437) (hi:=1268825016) (u:=40955) (v:=35579) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246791680=1268768957 :=
  positive_midpoint (a:=29246300160) (b:=29246791680) (c:=29247283200) (lo:=1268748482) (mid:=1268768957) (hi:=1268789437) (u:=20475) (v:=20480) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246545920=1268758747 :=
  positive_midpoint (a:=29246300160) (b:=29246545920) (c:=29246791680) (lo:=1268748482) (mid:=1268758747) (hi:=1268768957) (u:=10265) (v:=10210) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246423040=1268753670 :=
  positive_midpoint (a:=29246300160) (b:=29246423040) (c:=29246545920) (lo:=1268748482) (mid:=1268753670) (hi:=1268758747) (u:=5188) (v:=5077) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246668800=1268763892 :=
  positive_midpoint (a:=29246545920) (b:=29246668800) (c:=29246791680) (lo:=1268758747) (mid:=1268763892) (hi:=1268768957) (u:=5145) (v:=5065) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247037440=1268779247 :=
  positive_midpoint (a:=29246791680) (b:=29247037440) (c:=29247283200) (lo:=1268768957) (mid:=1268779247) (hi:=1268789437) (u:=10290) (v:=10190) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29246914560=1268774196 :=
  positive_midpoint (a:=29246791680) (b:=29246914560) (c:=29247037440) (lo:=1268768957) (mid:=1268774196) (hi:=1268779247) (u:=5239) (v:=5051) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247160320=1268784331 :=
  positive_midpoint (a:=29247037440) (b:=29247160320) (c:=29247283200) (lo:=1268779247) (mid:=1268784331) (hi:=1268789437) (u:=5084) (v:=5106) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247651840=1268804720 :=
  positive_midpoint (a:=29247283200) (b:=29247651840) (c:=29248143360) (lo:=1268789437) (mid:=1268804720) (hi:=1268825016) (u:=15283) (v:=20296) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247406080=1268794516 :=
  positive_midpoint (a:=29247283200) (b:=29247406080) (c:=29247651840) (lo:=1268789437) (mid:=1268794516) (hi:=1268804720) (u:=5079) (v:=10204) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247377242=1268793327 :=
  positive_midpoint (a:=29247283200) (b:=29247377242) (c:=29247406080) (lo:=1268789437) (mid:=1268793327) (hi:=1268794516) (u:=3890) (v:=1189) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247528960=1268799650 :=
  positive_midpoint (a:=29247406080) (b:=29247528960) (c:=29247651840) (lo:=1268794516) (mid:=1268799650) (hi:=1268804720) (u:=5134) (v:=5070) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247897600=1268814880 :=
  positive_midpoint (a:=29247651840) (b:=29247897600) (c:=29248143360) (lo:=1268804720) (mid:=1268814880) (hi:=1268825016) (u:=10160) (v:=10136) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29247774720=1268809755 :=
  positive_midpoint (a:=29247651840) (b:=29247774720) (c:=29247897600) (lo:=1268804720) (mid:=1268809755) (hi:=1268814880) (u:=5035) (v:=5125) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248020480=1268819991 :=
  positive_midpoint (a:=29247897600) (b:=29248020480) (c:=29248143360) (lo:=1268814880) (mid:=1268819991) (hi:=1268825016) (u:=5111) (v:=5025) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank341983FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29241219592:ℕ).primeCounting=1268537693 := c192 h0 h1
theorem rank341963FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29242929790:ℕ).primeCounting=1268608573 := c207 h0 h1
theorem rank341959FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29243271854:ℕ).primeCounting=1268622675 := c211 h0 h1
theorem rank341953FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29243784964:ℕ).primeCounting=1268643889 := c216 h0 h1
theorem rank341951FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29243956005:ℕ).primeCounting=1268651017 := c218 h0 h1
theorem rank341947FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29244298092:ℕ).primeCounting=1268665202 := c222 h0 h1
theorem rank341927FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29246008650:ℕ).primeCounting=1268736273 := c237 h0 h1
theorem rank341911FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29247377241:ℕ).primeCounting=1268793327 := c249 h0 h1
end ConfirmedCensus29220003840To29723320320
