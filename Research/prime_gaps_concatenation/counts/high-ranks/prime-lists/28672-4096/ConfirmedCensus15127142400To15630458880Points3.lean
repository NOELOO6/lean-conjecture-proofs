module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c224 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146311680=676424679 :=
  positive_midpoint (a:=15143553314) (b:=15146311680) (c:=15149137920) (lo:=676307053) (mid:=676424679) (hi:=676545785) (u:=117626) (v:=121106) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145067025=676371615 :=
  positive_midpoint (a:=15143553314) (b:=15145067025) (c:=15146311680) (lo:=676307053) (mid:=676371615) (hi:=676424679) (u:=64562) (v:=53064) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144222720=676335639 :=
  positive_midpoint (a:=15143553314) (b:=15144222720) (c:=15145067025) (lo:=676307053) (mid:=676335639) (hi:=676371615) (u:=28586) (v:=35976) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143854080=676319883 :=
  positive_midpoint (a:=15143553314) (b:=15143854080) (c:=15144222720) (lo:=676307053) (mid:=676319883) (hi:=676335639) (u:=12830) (v:=15756) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143731200=676314654 :=
  positive_midpoint (a:=15143553314) (b:=15143731200) (c:=15143854080) (lo:=676307053) (mid:=676314654) (hi:=676319883) (u:=7601) (v:=5229) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143608320=676309394 :=
  positive_midpoint (a:=15143553314) (b:=15143608320) (c:=15143731200) (lo:=676307053) (mid:=676309394) (hi:=676314654) (u:=2341) (v:=5260) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143782645=676316840 :=
  positive_midpoint (a:=15143731200) (b:=15143782645) (c:=15143854080) (lo:=676314654) (mid:=676316840) (hi:=676319883) (u:=2186) (v:=3043) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143976960=676325039 :=
  positive_midpoint (a:=15143854080) (b:=15143976960) (c:=15144222720) (lo:=676319883) (mid:=676325039) (hi:=676335639) (u:=5156) (v:=10600) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143966114=676324581 :=
  positive_midpoint (a:=15143854080) (b:=15143966114) (c:=15143976960) (lo:=676319883) (mid:=676324581) (hi:=676325039) (u:=4698) (v:=458) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144099840=676330284 :=
  positive_midpoint (a:=15143976960) (b:=15144099840) (c:=15144222720) (lo:=676325039) (mid:=676330284) (hi:=676335639) (u:=5245) (v:=5355) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144654165=676354043 :=
  positive_midpoint (a:=15144222720) (b:=15144654165) (c:=15145067025) (lo:=676335639) (mid:=676354043) (hi:=676371615) (u:=18404) (v:=17572) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144468480=676346125 :=
  positive_midpoint (a:=15144222720) (b:=15144468480) (c:=15144654165) (lo:=676335639) (mid:=676346125) (hi:=676354043) (u:=10486) (v:=7918) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144345600=676340883 :=
  positive_midpoint (a:=15144222720) (b:=15144345600) (c:=15144468480) (lo:=676335639) (mid:=676340883) (hi:=676346125) (u:=5244) (v:=5242) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144591360=676351413 :=
  positive_midpoint (a:=15144468480) (b:=15144591360) (c:=15144654165) (lo:=676346125) (mid:=676351413) (hi:=676354043) (u:=5288) (v:=2630) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144837120=676361837 :=
  positive_midpoint (a:=15144654165) (b:=15144837120) (c:=15145067025) (lo:=676354043) (mid:=676361837) (hi:=676371615) (u:=7794) (v:=9778) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144714240=676356580 :=
  positive_midpoint (a:=15144654165) (b:=15144714240) (c:=15144837120) (lo:=676354043) (mid:=676356580) (hi:=676361837) (u:=2537) (v:=5257) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15144960000=676367120 :=
  positive_midpoint (a:=15144837120) (b:=15144960000) (c:=15145067025) (lo:=676361837) (mid:=676367120) (hi:=676371615) (u:=5283) (v:=4495) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145697280=676398451 :=
  positive_midpoint (a:=15145067025) (b:=15145697280) (c:=15146311680) (lo:=676371615) (mid:=676398451) (hi:=676424679) (u:=26836) (v:=26228) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145296402=676381410 :=
  positive_midpoint (a:=15145067025) (b:=15145296402) (c:=15145697280) (lo:=676371615) (mid:=676381410) (hi:=676398451) (u:=9795) (v:=17041) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145158775=676375523 :=
  positive_midpoint (a:=15145067025) (b:=15145158775) (c:=15145296402) (lo:=676371615) (mid:=676375523) (hi:=676381410) (u:=3908) (v:=5887) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145082880=676372281 :=
  positive_midpoint (a:=15145067025) (b:=15145082880) (c:=15145158775) (lo:=676371615) (mid:=676372281) (hi:=676375523) (u:=666) (v:=3242) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145205760=676377557 :=
  positive_midpoint (a:=15145158775) (b:=15145205760) (c:=15145296402) (lo:=676375523) (mid:=676377557) (hi:=676381410) (u:=2034) (v:=3853) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145451520=676388094 :=
  positive_midpoint (a:=15145296402) (b:=15145451520) (c:=15145697280) (lo:=676381410) (mid:=676388094) (hi:=676398451) (u:=6684) (v:=10357) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145328640=676382850 :=
  positive_midpoint (a:=15145296402) (b:=15145328640) (c:=15145451520) (lo:=676381410) (mid:=676382850) (hi:=676388094) (u:=1440) (v:=5244) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145574400=676393345 :=
  positive_midpoint (a:=15145451520) (b:=15145574400) (c:=15145697280) (lo:=676388094) (mid:=676393345) (hi:=676398451) (u:=5251) (v:=5106) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145984573=676410730 :=
  positive_midpoint (a:=15145697280) (b:=15145984573) (c:=15146311680) (lo:=676398451) (mid:=676410730) (hi:=676424679) (u:=12279) (v:=13949) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145820160=676403717 :=
  positive_midpoint (a:=15145697280) (b:=15145820160) (c:=15145984573) (lo:=676398451) (mid:=676403717) (hi:=676410730) (u:=5266) (v:=7013) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145755175=676400919 :=
  positive_midpoint (a:=15145697280) (b:=15145755175) (c:=15145820160) (lo:=676398451) (mid:=676400919) (hi:=676403717) (u:=2468) (v:=2798) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15145943040=676408986 :=
  positive_midpoint (a:=15145820160) (b:=15145943040) (c:=15145984573) (lo:=676403717) (mid:=676408986) (hi:=676410730) (u:=5269) (v:=1744) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146188800=676419410 :=
  positive_midpoint (a:=15145984573) (b:=15146188800) (c:=15146311680) (lo:=676410730) (mid:=676419410) (hi:=676424679) (u:=8680) (v:=5269) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146065920=676414169 :=
  positive_midpoint (a:=15145984573) (b:=15146065920) (c:=15146188800) (lo:=676410730) (mid:=676414169) (hi:=676419410) (u:=3439) (v:=5241) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146305741=676424419 :=
  positive_midpoint (a:=15146188800) (b:=15146305741) (c:=15146311680) (lo:=676419410) (mid:=676424419) (hi:=676424679) (u:=5009) (v:=260) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147682329=676483352 :=
  positive_midpoint (a:=15146311680) (b:=15147682329) (c:=15149137920) (lo:=676424679) (mid:=676483352) (hi:=676545785) (u:=58673) (v:=62433) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146994004=676453689 :=
  positive_midpoint (a:=15146311680) (b:=15146994004) (c:=15147682329) (lo:=676424679) (mid:=676453689) (hi:=676483352) (u:=29010) (v:=29663) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146680320=676440206 :=
  positive_midpoint (a:=15146311680) (b:=15146680320) (c:=15146994004) (lo:=676424679) (mid:=676440206) (hi:=676453689) (u:=15527) (v:=13483) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146535155=676434150 :=
  positive_midpoint (a:=15146311680) (b:=15146535155) (c:=15146680320) (lo:=676424679) (mid:=676434150) (hi:=676440206) (u:=9471) (v:=6056) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146434560=676429914 :=
  positive_midpoint (a:=15146311680) (b:=15146434560) (c:=15146535155) (lo:=676424679) (mid:=676429914) (hi:=676434150) (u:=5235) (v:=4236) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146557440=676435061 :=
  positive_midpoint (a:=15146535155) (b:=15146557440) (c:=15146680320) (lo:=676434150) (mid:=676435061) (hi:=676440206) (u:=911) (v:=5145) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146926080=676450793 :=
  positive_midpoint (a:=15146680320) (b:=15146926080) (c:=15146994004) (lo:=676440206) (mid:=676450793) (hi:=676453689) (u:=10587) (v:=2896) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146803200=676445509 :=
  positive_midpoint (a:=15146680320) (b:=15146803200) (c:=15146926080) (lo:=676440206) (mid:=676445509) (hi:=676450793) (u:=5303) (v:=5284) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15146948118=676451729 :=
  positive_midpoint (a:=15146926080) (b:=15146948118) (c:=15146994004) (lo:=676450793) (mid:=676451729) (hi:=676453689) (u:=936) (v:=1960) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147361103=676469486 :=
  positive_midpoint (a:=15146994004) (b:=15147361103) (c:=15147682329) (lo:=676453689) (mid:=676469486) (hi:=676483352) (u:=15797) (v:=13866) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147171840=676461300 :=
  positive_midpoint (a:=15146994004) (b:=15147171840) (c:=15147361103) (lo:=676453689) (mid:=676461300) (hi:=676469486) (u:=7611) (v:=8186) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147048960=676456040 :=
  positive_midpoint (a:=15146994004) (b:=15147048960) (c:=15147171840) (lo:=676453689) (mid:=676456040) (hi:=676461300) (u:=2351) (v:=5260) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147294720=676466590 :=
  positive_midpoint (a:=15147171840) (b:=15147294720) (c:=15147361103) (lo:=676461300) (mid:=676466590) (hi:=676469486) (u:=5290) (v:=2896) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147540480=676477212 :=
  positive_midpoint (a:=15147361103) (b:=15147540480) (c:=15147682329) (lo:=676469486) (mid:=676477212) (hi:=676483352) (u:=7726) (v:=6140) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147417600=676471918 :=
  positive_midpoint (a:=15147361103) (b:=15147417600) (c:=15147540480) (lo:=676469486) (mid:=676471918) (hi:=676477212) (u:=2432) (v:=5294) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147663360=676482527 :=
  positive_midpoint (a:=15147540480) (b:=15147663360) (c:=15147682329) (lo:=676477212) (mid:=676482527) (hi:=676483352) (u:=5315) (v:=825) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148400640=676514164 :=
  positive_midpoint (a:=15147682329) (b:=15148400640) (c:=15149137920) (lo:=676483352) (mid:=676514164) (hi:=676545785) (u:=30812) (v:=31621) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148032000=676498400 :=
  positive_midpoint (a:=15147682329) (b:=15148032000) (c:=15148400640) (lo:=676483352) (mid:=676498400) (hi:=676514164) (u:=15048) (v:=15764) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147909120=676493084 :=
  positive_midpoint (a:=15147682329) (b:=15147909120) (c:=15148032000) (lo:=676483352) (mid:=676493084) (hi:=676498400) (u:=9732) (v:=5316) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147786240=676487797 :=
  positive_midpoint (a:=15147682329) (b:=15147786240) (c:=15147909120) (lo:=676483352) (mid:=676487797) (hi:=676493084) (u:=4445) (v:=5287) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15147911785=676493199 :=
  positive_midpoint (a:=15147909120) (b:=15147911785) (c:=15148032000) (lo:=676493084) (mid:=676493199) (hi:=676498400) (u:=115) (v:=5201) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148277760=676508862 :=
  positive_midpoint (a:=15148032000) (b:=15148277760) (c:=15148400640) (lo:=676498400) (mid:=676508862) (hi:=676514164) (u:=10462) (v:=5302) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148154880=676503631 :=
  positive_midpoint (a:=15148032000) (b:=15148154880) (c:=15148277760) (lo:=676498400) (mid:=676503631) (hi:=676508862) (u:=5231) (v:=5231) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148370717=676512822 :=
  positive_midpoint (a:=15148277760) (b:=15148370717) (c:=15148400640) (lo:=676508862) (mid:=676512822) (hi:=676514164) (u:=3960) (v:=1342) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148769280=676529990 :=
  positive_midpoint (a:=15148400640) (b:=15148769280) (c:=15149137920) (lo:=676514164) (mid:=676529990) (hi:=676545785) (u:=15826) (v:=15795) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148523520=676519480 :=
  positive_midpoint (a:=15148400640) (b:=15148523520) (c:=15148769280) (lo:=676514164) (mid:=676519480) (hi:=676529990) (u:=5316) (v:=10510) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148508403=676518805 :=
  positive_midpoint (a:=15148400640) (b:=15148508403) (c:=15148523520) (lo:=676514164) (mid:=676518805) (hi:=676519480) (u:=4641) (v:=675) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148646400=676524714 :=
  positive_midpoint (a:=15148523520) (b:=15148646400) (c:=15148769280) (lo:=676519480) (mid:=676524714) (hi:=676529990) (u:=5234) (v:=5276) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148892160=676535183 :=
  positive_midpoint (a:=15148769280) (b:=15148892160) (c:=15149137920) (lo:=676529990) (mid:=676535183) (hi:=676545785) (u:=5193) (v:=10602) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15148783780=676530566 :=
  positive_midpoint (a:=15148769280) (b:=15148783780) (c:=15148892160) (lo:=676529990) (mid:=676530566) (hi:=676535183) (u:=576) (v:=4617) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149015040=676540474 :=
  positive_midpoint (a:=15148892160) (b:=15149015040) (c:=15149137920) (lo:=676535183) (mid:=676540474) (hi:=676545785) (u:=5291) (v:=5311) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank660347FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15143553313:ℕ).primeCounting=676307053 := c192 h0 h1
theorem rank660337FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15143782644:ℕ).primeCounting=676316840 := c195 h0 h1
theorem rank660329FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15143966113:ℕ).primeCounting=676324581 := c197 h0 h1
theorem rank660299FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15144654164:ℕ).primeCounting=676354043 := c204 h0 h1
theorem rank660281FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15145067024:ℕ).primeCounting=676371615 := c208 h0 h1
theorem rank660277FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15145158774:ℕ).primeCounting=676375523 := c210 h0 h1
theorem rank660271FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15145296401:ℕ).primeCounting=676381410 := c212 h0 h1
theorem rank660251FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15145755174:ℕ).primeCounting=676400919 := c217 h0 h1
theorem rank660241FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15145984572:ℕ).primeCounting=676410730 := c220 h0 h1
theorem rank660227FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15146305740:ℕ).primeCounting=676424419 := c223 h0 h1
theorem rank660217FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15146535154:ℕ).primeCounting=676434150 := c226 h0 h1
theorem rank660199FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15146948117:ℕ).primeCounting=676451729 := c231 h0 h1
theorem rank660197FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15146994003:ℕ).primeCounting=676453689 := c232 h0 h1
theorem rank660181FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15147361102:ℕ).primeCounting=676469486 := c236 h0 h1
theorem rank660167FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15147682328:ℕ).primeCounting=676483352 := c240 h0 h1
theorem rank660157FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15147911784:ℕ).primeCounting=676493199 := c243 h0 h1
theorem rank660137FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15148370716:ℕ).primeCounting=676512822 := c247 h0 h1
theorem rank660131FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15148508402:ℕ).primeCounting=676518805 := c249 h0 h1
theorem rank660119FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15148783779:ℕ).primeCounting=676530566 := c253 h0 h1
end ConfirmedCensus15127142400To15630458880
