module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c224 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223943680=1143054196 :=
  positive_midpoint (a:=26220625920) (b:=26223943680) (c:=26227261440) (lo:=1142915828) (mid:=1143054196) (hi:=1143192446) (u:=138368) (v:=138250) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222223360=1142982467 :=
  positive_midpoint (a:=26220625920) (b:=26222223360) (c:=26223943680) (lo:=1142915828) (mid:=1142982467) (hi:=1143054196) (u:=66639) (v:=71729) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221240320=1142941603 :=
  positive_midpoint (a:=26220625920) (b:=26221240320) (c:=26222223360) (lo:=1142915828) (mid:=1142941603) (hi:=1142982467) (u:=25775) (v:=40864) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220994560=1142931282 :=
  positive_midpoint (a:=26220625920) (b:=26220994560) (c:=26221240320) (lo:=1142915828) (mid:=1142931282) (hi:=1142941603) (u:=15454) (v:=10321) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220773671=1142922017 :=
  positive_midpoint (a:=26220625920) (b:=26220773671) (c:=26220994560) (lo:=1142915828) (mid:=1142922017) (hi:=1142931282) (u:=6189) (v:=9265) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220748800=1142920980 :=
  positive_midpoint (a:=26220625920) (b:=26220748800) (c:=26220773671) (lo:=1142915828) (mid:=1142920980) (hi:=1142922017) (u:=5152) (v:=1037) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220871680=1142926114 :=
  positive_midpoint (a:=26220773671) (b:=26220871680) (c:=26220994560) (lo:=1142922017) (mid:=1142926114) (hi:=1142931282) (u:=4097) (v:=5168) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221117440=1142936418 :=
  positive_midpoint (a:=26220994560) (b:=26221117440) (c:=26221240320) (lo:=1142931282) (mid:=1142936418) (hi:=1142941603) (u:=5136) (v:=5185) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221048685=1142933544 :=
  positive_midpoint (a:=26220994560) (b:=26221048685) (c:=26221117440) (lo:=1142931282) (mid:=1142933544) (hi:=1142936418) (u:=2262) (v:=2874) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221186195=1142939361 :=
  positive_midpoint (a:=26221117440) (b:=26221186195) (c:=26221240320) (lo:=1142936418) (mid:=1142939361) (hi:=1142941603) (u:=2943) (v:=2242) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221731840=1142962010 :=
  positive_midpoint (a:=26221240320) (b:=26221731840) (c:=26222223360) (lo:=1142941603) (mid:=1142962010) (hi:=1142982467) (u:=20407) (v:=20457) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221486080=1142951927 :=
  positive_midpoint (a:=26221240320) (b:=26221486080) (c:=26221731840) (lo:=1142941603) (mid:=1142951927) (hi:=1142962010) (u:=10324) (v:=10083) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221363200=1142946699 :=
  positive_midpoint (a:=26221240320) (b:=26221363200) (c:=26221486080) (lo:=1142941603) (mid:=1142946699) (hi:=1142951927) (u:=5096) (v:=5228) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221608960=1142956988 :=
  positive_midpoint (a:=26221486080) (b:=26221608960) (c:=26221731840) (lo:=1142951927) (mid:=1142956988) (hi:=1142962010) (u:=5061) (v:=5022) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221977600=1142972251 :=
  positive_midpoint (a:=26221731840) (b:=26221977600) (c:=26222223360) (lo:=1142962010) (mid:=1142972251) (hi:=1142982467) (u:=10241) (v:=10216) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26221854720=1142967174 :=
  positive_midpoint (a:=26221731840) (b:=26221854720) (c:=26221977600) (lo:=1142962010) (mid:=1142967174) (hi:=1142972251) (u:=5164) (v:=5077) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222100480=1142977331 :=
  positive_midpoint (a:=26221977600) (b:=26222100480) (c:=26222223360) (lo:=1142972251) (mid:=1142977331) (hi:=1142982467) (u:=5080) (v:=5136) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223083520=1143018229 :=
  positive_midpoint (a:=26222223360) (b:=26223083520) (c:=26223943680) (lo:=1142982467) (mid:=1143018229) (hi:=1143054196) (u:=35762) (v:=35967) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222714880=1143002972 :=
  positive_midpoint (a:=26222223360) (b:=26222714880) (c:=26223083520) (lo:=1142982467) (mid:=1143002972) (hi:=1143018229) (u:=20505) (v:=15257) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222469120=1142992703 :=
  positive_midpoint (a:=26222223360) (b:=26222469120) (c:=26222714880) (lo:=1142982467) (mid:=1142992703) (hi:=1143002972) (u:=10236) (v:=10269) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222346240=1142987609 :=
  positive_midpoint (a:=26222223360) (b:=26222346240) (c:=26222469120) (lo:=1142982467) (mid:=1142987609) (hi:=1142992703) (u:=5142) (v:=5094) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222592000=1142997811 :=
  positive_midpoint (a:=26222469120) (b:=26222592000) (c:=26222714880) (lo:=1142992703) (mid:=1142997811) (hi:=1143002972) (u:=5108) (v:=5161) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222837760=1143008024 :=
  positive_midpoint (a:=26222714880) (b:=26222837760) (c:=26223083520) (lo:=1143002972) (mid:=1143008024) (hi:=1143018229) (u:=5052) (v:=10205) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222836420=1143007972 :=
  positive_midpoint (a:=26222714880) (b:=26222836420) (c:=26222837760) (lo:=1143002972) (mid:=1143007972) (hi:=1143008024) (u:=5000) (v:=52) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26222960640=1143013075 :=
  positive_midpoint (a:=26222837760) (b:=26222960640) (c:=26223083520) (lo:=1143008024) (mid:=1143013075) (hi:=1143018229) (u:=5051) (v:=5154) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223452160=1143033582 :=
  positive_midpoint (a:=26223083520) (b:=26223452160) (c:=26223943680) (lo:=1143018229) (mid:=1143033582) (hi:=1143054196) (u:=15353) (v:=20614) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223206400=1143023310 :=
  positive_midpoint (a:=26223083520) (b:=26223206400) (c:=26223452160) (lo:=1143018229) (mid:=1143023310) (hi:=1143033582) (u:=5081) (v:=10272) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223111478=1143019373 :=
  positive_midpoint (a:=26223083520) (b:=26223111478) (c:=26223206400) (lo:=1143018229) (mid:=1143019373) (hi:=1143023310) (u:=1144) (v:=3937) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223329280=1143028480 :=
  positive_midpoint (a:=26223206400) (b:=26223329280) (c:=26223452160) (lo:=1143023310) (mid:=1143028480) (hi:=1143033582) (u:=5170) (v:=5102) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223697920=1143043849 :=
  positive_midpoint (a:=26223452160) (b:=26223697920) (c:=26223943680) (lo:=1143033582) (mid:=1143043849) (hi:=1143054196) (u:=10267) (v:=10347) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223575040=1143038658 :=
  positive_midpoint (a:=26223452160) (b:=26223575040) (c:=26223697920) (lo:=1143033582) (mid:=1143038658) (hi:=1143043849) (u:=5076) (v:=5191) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26223820800=1143049073 :=
  positive_midpoint (a:=26223697920) (b:=26223820800) (c:=26223943680) (lo:=1143043849) (mid:=1143049073) (hi:=1143054196) (u:=5224) (v:=5123) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225664000=1143125887 :=
  positive_midpoint (a:=26223943680) (b:=26225664000) (c:=26227261440) (lo:=1143054196) (mid:=1143125887) (hi:=1143192446) (u:=71691) (v:=66559) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224761945=1143088309 :=
  positive_midpoint (a:=26223943680) (b:=26224761945) (c:=26225664000) (lo:=1143054196) (mid:=1143088309) (hi:=1143125887) (u:=34113) (v:=37578) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224435200=1143074805 :=
  positive_midpoint (a:=26223943680) (b:=26224435200) (c:=26224761945) (lo:=1143054196) (mid:=1143074805) (hi:=1143088309) (u:=20609) (v:=13504) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224189440=1143064424 :=
  positive_midpoint (a:=26223943680) (b:=26224189440) (c:=26224435200) (lo:=1143054196) (mid:=1143064424) (hi:=1143074805) (u:=10228) (v:=10381) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224066560=1143059329 :=
  positive_midpoint (a:=26223943680) (b:=26224066560) (c:=26224189440) (lo:=1143054196) (mid:=1143059329) (hi:=1143064424) (u:=5133) (v:=5095) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224312320=1143069597 :=
  positive_midpoint (a:=26224189440) (b:=26224312320) (c:=26224435200) (lo:=1143064424) (mid:=1143069597) (hi:=1143074805) (u:=5173) (v:=5208) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224558080=1143079862 :=
  positive_midpoint (a:=26224435200) (b:=26224558080) (c:=26224761945) (lo:=1143074805) (mid:=1143079862) (hi:=1143088309) (u:=5057) (v:=8447) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224486853=1143076875 :=
  positive_midpoint (a:=26224435200) (b:=26224486853) (c:=26224558080) (lo:=1143074805) (mid:=1143076875) (hi:=1143079862) (u:=2070) (v:=2987) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224680960=1143084988 :=
  positive_midpoint (a:=26224558080) (b:=26224680960) (c:=26224761945) (lo:=1143079862) (mid:=1143084988) (hi:=1143088309) (u:=5126) (v:=3321) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225172480=1143105437 :=
  positive_midpoint (a:=26224761945) (b:=26225172480) (c:=26225664000) (lo:=1143088309) (mid:=1143105437) (hi:=1143125887) (u:=17128) (v:=20450) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224926720=1143095190 :=
  positive_midpoint (a:=26224761945) (b:=26224926720) (c:=26225172480) (lo:=1143088309) (mid:=1143095190) (hi:=1143105437) (u:=6881) (v:=10247) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26224803840=1143090066 :=
  positive_midpoint (a:=26224761945) (b:=26224803840) (c:=26224926720) (lo:=1143088309) (mid:=1143090066) (hi:=1143095190) (u:=1757) (v:=5124) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225049600=1143100310 :=
  positive_midpoint (a:=26224926720) (b:=26225049600) (c:=26225172480) (lo:=1143095190) (mid:=1143100310) (hi:=1143105437) (u:=5120) (v:=5127) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225418240=1143115614 :=
  positive_midpoint (a:=26225172480) (b:=26225418240) (c:=26225664000) (lo:=1143105437) (mid:=1143115614) (hi:=1143125887) (u:=10177) (v:=10273) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225295360=1143110543 :=
  positive_midpoint (a:=26225172480) (b:=26225295360) (c:=26225418240) (lo:=1143105437) (mid:=1143110543) (hi:=1143115614) (u:=5106) (v:=5071) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225541120=1143120825 :=
  positive_midpoint (a:=26225418240) (b:=26225541120) (c:=26225664000) (lo:=1143115614) (mid:=1143120825) (hi:=1143125887) (u:=5211) (v:=5062) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226524160=1143161832 :=
  positive_midpoint (a:=26225664000) (b:=26226524160) (c:=26227261440) (lo:=1143125887) (mid:=1143161832) (hi:=1143192446) (u:=35945) (v:=30614) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226032640=1143141232 :=
  positive_midpoint (a:=26225664000) (b:=26226032640) (c:=26226524160) (lo:=1143125887) (mid:=1143141232) (hi:=1143161832) (u:=15345) (v:=20600) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225909760=1143136049 :=
  positive_midpoint (a:=26225664000) (b:=26225909760) (c:=26226032640) (lo:=1143125887) (mid:=1143136049) (hi:=1143141232) (u:=10162) (v:=5183) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225786880=1143130962 :=
  positive_midpoint (a:=26225664000) (b:=26225786880) (c:=26225909760) (lo:=1143125887) (mid:=1143130962) (hi:=1143136049) (u:=5075) (v:=5087) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26225999932=1143139856 :=
  positive_midpoint (a:=26225909760) (b:=26225999932) (c:=26226032640) (lo:=1143136049) (mid:=1143139856) (hi:=1143141232) (u:=3807) (v:=1376) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226278400=1143151492 :=
  positive_midpoint (a:=26226032640) (b:=26226278400) (c:=26226524160) (lo:=1143141232) (mid:=1143151492) (hi:=1143161832) (u:=10260) (v:=10340) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226155520=1143146385 :=
  positive_midpoint (a:=26226032640) (b:=26226155520) (c:=26226278400) (lo:=1143141232) (mid:=1143146385) (hi:=1143151492) (u:=5153) (v:=5107) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226401280=1143156617 :=
  positive_midpoint (a:=26226278400) (b:=26226401280) (c:=26226524160) (lo:=1143151492) (mid:=1143156617) (hi:=1143161832) (u:=5125) (v:=5215) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226892800=1143177165 :=
  positive_midpoint (a:=26226524160) (b:=26226892800) (c:=26227261440) (lo:=1143161832) (mid:=1143177165) (hi:=1143192446) (u:=15333) (v:=15281) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226769920=1143172094 :=
  positive_midpoint (a:=26226524160) (b:=26226769920) (c:=26226892800) (lo:=1143161832) (mid:=1143172094) (hi:=1143177165) (u:=10262) (v:=5071) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226647040=1143166901 :=
  positive_midpoint (a:=26226524160) (b:=26226647040) (c:=26226769920) (lo:=1143161832) (mid:=1143166901) (hi:=1143172094) (u:=5069) (v:=5193) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226825322=1143174440 :=
  positive_midpoint (a:=26226769920) (b:=26226825322) (c:=26226892800) (lo:=1143172094) (mid:=1143174440) (hi:=1143177165) (u:=2346) (v:=2725) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227015680=1143182188 :=
  positive_midpoint (a:=26226892800) (b:=26227015680) (c:=26227261440) (lo:=1143177165) (mid:=1143182188) (hi:=1143192446) (u:=5023) (v:=10258) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26226962892=1143180054 :=
  positive_midpoint (a:=26226892800) (b:=26226962892) (c:=26227015680) (lo:=1143177165) (mid:=1143180054) (hi:=1143182188) (u:=2889) (v:=2134) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227138560=1143187396 :=
  positive_midpoint (a:=26227015680) (b:=26227138560) (c:=26227261440) (lo:=1143182188) (mid:=1143187396) (hi:=1143192446) (u:=5208) (v:=5050) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank381377FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26220773670:ℕ).primeCounting=1142922017 := c194 h0 h1
theorem rank381373FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26221048684:ℕ).primeCounting=1142933544 := c197 h0 h1
theorem rank381371FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26221186194:ℕ).primeCounting=1142939361 := c199 h0 h1
theorem rank381347FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26222836419:ℕ).primeCounting=1143007972 := c213 h0 h1
theorem rank381343FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26223111477:ℕ).primeCounting=1143019373 := c217 h0 h1
theorem rank381323FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26224486852:ℕ).primeCounting=1143076875 := c229 h0 h1
theorem rank381319FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26224761944:ℕ).primeCounting=1143088309 := c232 h0 h1
theorem rank381301FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26225999931:ℕ).primeCounting=1143139856 := c243 h0 h1
theorem rank381289FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26226825321:ℕ).primeCounting=1143174440 := c251 h0 h1
theorem rank381287FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26226962891:ℕ).primeCounting=1143180054 := c253 h0 h1
end ConfirmedCensus26200104960To26703421440
