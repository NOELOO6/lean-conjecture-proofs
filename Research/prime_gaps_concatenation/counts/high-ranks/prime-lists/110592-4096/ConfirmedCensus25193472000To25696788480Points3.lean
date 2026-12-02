module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c224 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218048000=1101093197 :=
  positive_midpoint (a:=25214607360) (b:=25218048000) (c:=25221365760) (lo:=1100949920) (mid:=1101093197) (hi:=1101231767) (u:=143277) (v:=138570) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216327680=1101021498 :=
  positive_midpoint (a:=25214607360) (b:=25216327680) (c:=25218048000) (lo:=1100949920) (mid:=1101021498) (hi:=1101093197) (u:=71578) (v:=71699) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215529741=1100988191 :=
  positive_midpoint (a:=25214607360) (b:=25215529741) (c:=25216327680) (lo:=1100949920) (mid:=1100988191) (hi:=1101021498) (u:=38271) (v:=33307) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215098880=1100970243 :=
  positive_midpoint (a:=25214607360) (b:=25215098880) (c:=25215529741) (lo:=1100949920) (mid:=1100970243) (hi:=1100988191) (u:=20323) (v:=17948) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214853120=1100960161 :=
  positive_midpoint (a:=25214607360) (b:=25214853120) (c:=25215098880) (lo:=1100949920) (mid:=1100960161) (hi:=1100970243) (u:=10241) (v:=10082) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214730240=1100955054 :=
  positive_midpoint (a:=25214607360) (b:=25214730240) (c:=25214853120) (lo:=1100949920) (mid:=1100955054) (hi:=1100960161) (u:=5134) (v:=5107) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214976000=1100965262 :=
  positive_midpoint (a:=25214853120) (b:=25214976000) (c:=25215098880) (lo:=1100960161) (mid:=1100965262) (hi:=1100970243) (u:=5101) (v:=4981) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215344640=1100980466 :=
  positive_midpoint (a:=25215098880) (b:=25215344640) (c:=25215529741) (lo:=1100970243) (mid:=1100980466) (hi:=1100988191) (u:=10223) (v:=7725) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215221760=1100975321 :=
  positive_midpoint (a:=25215098880) (b:=25215221760) (c:=25215344640) (lo:=1100970243) (mid:=1100975321) (hi:=1100980466) (u:=5078) (v:=5145) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215467520=1100985583 :=
  positive_midpoint (a:=25215344640) (b:=25215467520) (c:=25215529741) (lo:=1100980466) (mid:=1100985583) (hi:=1100988191) (u:=5117) (v:=2608) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215836160=1101000978 :=
  positive_midpoint (a:=25215529741) (b:=25215836160) (c:=25216327680) (lo:=1100988191) (mid:=1101000978) (hi:=1101021498) (u:=12787) (v:=20520) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215713280=1100995905 :=
  positive_midpoint (a:=25215529741) (b:=25215713280) (c:=25215836160) (lo:=1100988191) (mid:=1100995905) (hi:=1101000978) (u:=7714) (v:=5073) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215590400=1100990761 :=
  positive_midpoint (a:=25215529741) (b:=25215590400) (c:=25215713280) (lo:=1100988191) (mid:=1100990761) (hi:=1100995905) (u:=2570) (v:=5144) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215784073=1100998844 :=
  positive_midpoint (a:=25215713280) (b:=25215784073) (c:=25215836160) (lo:=1100995905) (mid:=1100998844) (hi:=1101000978) (u:=2939) (v:=2134) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216081920=1101011245 :=
  positive_midpoint (a:=25215836160) (b:=25216081920) (c:=25216327680) (lo:=1101000978) (mid:=1101011245) (hi:=1101021498) (u:=10267) (v:=10253) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25215959040=1101006119 :=
  positive_midpoint (a:=25215836160) (b:=25215959040) (c:=25216081920) (lo:=1101000978) (mid:=1101006119) (hi:=1101011245) (u:=5141) (v:=5126) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216204800=1101016458 :=
  positive_midpoint (a:=25216081920) (b:=25216204800) (c:=25216327680) (lo:=1101011245) (mid:=1101016458) (hi:=1101021498) (u:=5213) (v:=5040) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217187840=1101057403 :=
  positive_midpoint (a:=25216327680) (b:=25217187840) (c:=25218048000) (lo:=1101021498) (mid:=1101057403) (hi:=1101093197) (u:=35905) (v:=35794) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216696320=1101036936 :=
  positive_midpoint (a:=25216327680) (b:=25216696320) (c:=25217187840) (lo:=1101021498) (mid:=1101036936) (hi:=1101057403) (u:=15438) (v:=20467) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216573440=1101031699 :=
  positive_midpoint (a:=25216327680) (b:=25216573440) (c:=25216696320) (lo:=1101021498) (mid:=1101031699) (hi:=1101036936) (u:=10201) (v:=5237) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216450560=1101026533 :=
  positive_midpoint (a:=25216327680) (b:=25216450560) (c:=25216573440) (lo:=1101021498) (mid:=1101026533) (hi:=1101031699) (u:=5035) (v:=5166) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216674274=1101035980 :=
  positive_midpoint (a:=25216573440) (b:=25216674274) (c:=25216696320) (lo:=1101031699) (mid:=1101035980) (hi:=1101036936) (u:=4281) (v:=956) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216942080=1101047165 :=
  positive_midpoint (a:=25216696320) (b:=25216942080) (c:=25217187840) (lo:=1101036936) (mid:=1101047165) (hi:=1101057403) (u:=10229) (v:=10238) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25216819200=1101042059 :=
  positive_midpoint (a:=25216696320) (b:=25216819200) (c:=25216942080) (lo:=1101036936) (mid:=1101042059) (hi:=1101047165) (u:=5123) (v:=5106) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217064960=1101052263 :=
  positive_midpoint (a:=25216942080) (b:=25217064960) (c:=25217187840) (lo:=1101047165) (mid:=1101052263) (hi:=1101057403) (u:=5098) (v:=5140) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217679360=1101077782 :=
  positive_midpoint (a:=25217187840) (b:=25217679360) (c:=25218048000) (lo:=1101057403) (mid:=1101077782) (hi:=1101093197) (u:=20379) (v:=15415) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217433600=1101067573 :=
  positive_midpoint (a:=25217187840) (b:=25217433600) (c:=25217679360) (lo:=1101057403) (mid:=1101067573) (hi:=1101077782) (u:=10170) (v:=10209) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217310720=1101062427 :=
  positive_midpoint (a:=25217187840) (b:=25217310720) (c:=25217433600) (lo:=1101057403) (mid:=1101062427) (hi:=1101067573) (u:=5024) (v:=5146) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217556480=1101072662 :=
  positive_midpoint (a:=25217433600) (b:=25217556480) (c:=25217679360) (lo:=1101067573) (mid:=1101072662) (hi:=1101077782) (u:=5089) (v:=5120) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217802240=1101082940 :=
  positive_midpoint (a:=25217679360) (b:=25217802240) (c:=25218048000) (lo:=1101077782) (mid:=1101082940) (hi:=1101093197) (u:=5158) (v:=10257) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217691724=1101078295 :=
  positive_midpoint (a:=25217679360) (b:=25217691724) (c:=25217802240) (lo:=1101077782) (mid:=1101078295) (hi:=1101082940) (u:=513) (v:=4645) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25217925120=1101088059 :=
  positive_midpoint (a:=25217802240) (b:=25217925120) (c:=25218048000) (lo:=1101082940) (mid:=1101088059) (hi:=1101093197) (u:=5119) (v:=5138) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219522560=1101154894 :=
  positive_midpoint (a:=25218048000) (b:=25219522560) (c:=25221365760) (lo:=1101093197) (mid:=1101154894) (hi:=1101231767) (u:=61697) (v:=76873) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218785280=1101124147 :=
  positive_midpoint (a:=25218048000) (b:=25218785280) (c:=25219522560) (lo:=1101093197) (mid:=1101124147) (hi:=1101154894) (u:=30950) (v:=30747) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218416640=1101108708 :=
  positive_midpoint (a:=25218048000) (b:=25218416640) (c:=25218785280) (lo:=1101093197) (mid:=1101108708) (hi:=1101124147) (u:=15511) (v:=15439) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218170880=1101098394 :=
  positive_midpoint (a:=25218048000) (b:=25218170880) (c:=25218416640) (lo:=1101093197) (mid:=1101098394) (hi:=1101108708) (u:=5197) (v:=10314) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218073289=1101094244 :=
  positive_midpoint (a:=25218048000) (b:=25218073289) (c:=25218170880) (lo:=1101093197) (mid:=1101094244) (hi:=1101098394) (u:=1047) (v:=4150) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218293760=1101103535 :=
  positive_midpoint (a:=25218170880) (b:=25218293760) (c:=25218416640) (lo:=1101098394) (mid:=1101103535) (hi:=1101108708) (u:=5141) (v:=5173) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218582061=1101115583 :=
  positive_midpoint (a:=25218416640) (b:=25218582061) (c:=25218785280) (lo:=1101108708) (mid:=1101115583) (hi:=1101124147) (u:=6875) (v:=8564) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218539520=1101113813 :=
  positive_midpoint (a:=25218416640) (b:=25218539520) (c:=25218582061) (lo:=1101108708) (mid:=1101113813) (hi:=1101115583) (u:=5105) (v:=1770) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218662400=1101119026 :=
  positive_midpoint (a:=25218582061) (b:=25218662400) (c:=25218785280) (lo:=1101115583) (mid:=1101119026) (hi:=1101124147) (u:=3443) (v:=5121) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219153920=1101139512 :=
  positive_midpoint (a:=25218785280) (b:=25219153920) (c:=25219522560) (lo:=1101124147) (mid:=1101139512) (hi:=1101154894) (u:=15365) (v:=15382) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218963652=1101131590 :=
  positive_midpoint (a:=25218785280) (b:=25218963652) (c:=25219153920) (lo:=1101124147) (mid:=1101131590) (hi:=1101139512) (u:=7443) (v:=7922) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25218908160=1101129303 :=
  positive_midpoint (a:=25218785280) (b:=25218908160) (c:=25218963652) (lo:=1101124147) (mid:=1101129303) (hi:=1101131590) (u:=5156) (v:=2287) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219031040=1101134421 :=
  positive_midpoint (a:=25218963652) (b:=25219031040) (c:=25219153920) (lo:=1101131590) (mid:=1101134421) (hi:=1101139512) (u:=2831) (v:=5091) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219276800=1101144713 :=
  positive_midpoint (a:=25219153920) (b:=25219276800) (c:=25219522560) (lo:=1101139512) (mid:=1101144713) (hi:=1101154894) (u:=5201) (v:=10181) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219218053=1101142251 :=
  positive_midpoint (a:=25219153920) (b:=25219218053) (c:=25219276800) (lo:=1101139512) (mid:=1101142251) (hi:=1101144713) (u:=2739) (v:=2462) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219399680=1101149821 :=
  positive_midpoint (a:=25219276800) (b:=25219399680) (c:=25219522560) (lo:=1101144713) (mid:=1101149821) (hi:=1101154894) (u:=5108) (v:=5073) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220382720=1101190671 :=
  positive_midpoint (a:=25219522560) (b:=25220382720) (c:=25221365760) (lo:=1101154894) (mid:=1101190671) (hi:=1101231767) (u:=35777) (v:=41096) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220014080=1101175357 :=
  positive_midpoint (a:=25219522560) (b:=25220014080) (c:=25220382720) (lo:=1101154894) (mid:=1101175357) (hi:=1101190671) (u:=20463) (v:=15314) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219768320=1101165068 :=
  positive_midpoint (a:=25219522560) (b:=25219768320) (c:=25220014080) (lo:=1101154894) (mid:=1101165068) (hi:=1101175357) (u:=10174) (v:=10289) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219645440=1101159967 :=
  positive_midpoint (a:=25219522560) (b:=25219645440) (c:=25219768320) (lo:=1101154894) (mid:=1101159967) (hi:=1101165068) (u:=5073) (v:=5101) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25219891200=1101170218 :=
  positive_midpoint (a:=25219768320) (b:=25219891200) (c:=25220014080) (lo:=1101165068) (mid:=1101170218) (hi:=1101175357) (u:=5150) (v:=5139) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220136960=1101180446 :=
  positive_midpoint (a:=25220014080) (b:=25220136960) (c:=25220382720) (lo:=1101175357) (mid:=1101180446) (hi:=1101190671) (u:=5089) (v:=10225) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220108497=1101179257 :=
  positive_midpoint (a:=25220014080) (b:=25220108497) (c:=25220136960) (lo:=1101175357) (mid:=1101179257) (hi:=1101180446) (u:=3900) (v:=1189) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220259840=1101185521 :=
  positive_midpoint (a:=25220136960) (b:=25220259840) (c:=25220382720) (lo:=1101180446) (mid:=1101185521) (hi:=1101190671) (u:=5075) (v:=5150) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220874240=1101211275 :=
  positive_midpoint (a:=25220382720) (b:=25220874240) (c:=25221365760) (lo:=1101190671) (mid:=1101211275) (hi:=1101231767) (u:=20604) (v:=20492) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220628480=1101201003 :=
  positive_midpoint (a:=25220382720) (b:=25220628480) (c:=25220874240) (lo:=1101190671) (mid:=1101201003) (hi:=1101211275) (u:=10332) (v:=10272) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220505600=1101195856 :=
  positive_midpoint (a:=25220382720) (b:=25220505600) (c:=25220628480) (lo:=1101190671) (mid:=1101195856) (hi:=1101201003) (u:=5185) (v:=5147) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220751360=1101206123 :=
  positive_midpoint (a:=25220628480) (b:=25220751360) (c:=25220874240) (lo:=1101201003) (mid:=1101206123) (hi:=1101211275) (u:=5120) (v:=5152) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221120000=1101221551 :=
  positive_midpoint (a:=25220874240) (b:=25221120000) (c:=25221365760) (lo:=1101211275) (mid:=1101221551) (hi:=1101231767) (u:=10276) (v:=10216) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25220997120=1101216391 :=
  positive_midpoint (a:=25220874240) (b:=25220997120) (c:=25221120000) (lo:=1101211275) (mid:=1101216391) (hi:=1101221551) (u:=5116) (v:=5160) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221242880=1101226545 :=
  positive_midpoint (a:=25221120000) (b:=25221242880) (c:=25221365760) (lo:=1101221551) (mid:=1101226545) (hi:=1101231767) (u:=4994) (v:=5222) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank396581FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25215529740:ℕ).primeCounting=1100988191 := c200 h0 h1
theorem rank396577FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25215784072:ℕ).primeCounting=1100998844 := c203 h0 h1
theorem rank396563FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25216674273:ℕ).primeCounting=1101035980 := c211 h0 h1
theorem rank396547FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25217691723:ℕ).primeCounting=1101078295 := c221 h0 h1
theorem rank396541FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25218073288:ℕ).primeCounting=1101094244 := c225 h0 h1
theorem rank396533FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25218582060:ℕ).primeCounting=1101115583 := c230 h0 h1
theorem rank396527FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25218963651:ℕ).primeCounting=1101131590 := c234 h0 h1
theorem rank396523FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25219218052:ℕ).primeCounting=1101142251 := c237 h0 h1
theorem rank396509FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25220108496:ℕ).primeCounting=1101179257 := c245 h0 h1
end ConfirmedCensus25193472000To25696788480
