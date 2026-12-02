module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c224 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182001288=889878348 :=
  positive_midpoint (a:=20178824745) (b:=20182001288) (c:=20185128960) (lo:=889744627) (mid:=889878348) (hi:=890010116) (u:=133721) (v:=131768) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180336640=889808267 :=
  positive_midpoint (a:=20178824745) (b:=20180336640) (c:=20182001288) (lo:=889744627) (mid:=889808267) (hi:=889878348) (u:=63640) (v:=70081) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179353600=889766802 :=
  positive_midpoint (a:=20178824745) (b:=20179353600) (c:=20180336640) (lo:=889744627) (mid:=889766802) (hi:=889808267) (u:=22175) (v:=41465) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179107840=889756439 :=
  positive_midpoint (a:=20178824745) (b:=20179107840) (c:=20179353600) (lo:=889744627) (mid:=889756439) (hi:=889766802) (u:=11812) (v:=10363) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178984960=889751342 :=
  positive_midpoint (a:=20178824745) (b:=20178984960) (c:=20179107840) (lo:=889744627) (mid:=889751342) (hi:=889756439) (u:=6715) (v:=5097) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178862080=889746181 :=
  positive_midpoint (a:=20178824745) (b:=20178862080) (c:=20178984960) (lo:=889744627) (mid:=889746181) (hi:=889751342) (u:=1554) (v:=5161) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179069059=889754864 :=
  positive_midpoint (a:=20178984960) (b:=20179069059) (c:=20179107840) (lo:=889751342) (mid:=889754864) (hi:=889756439) (u:=3522) (v:=1575) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179231939=889761677 :=
  positive_midpoint (a:=20179107840) (b:=20179231939) (c:=20179353600) (lo:=889756439) (mid:=889761677) (hi:=889766802) (u:=5238) (v:=5125) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179230720=889761628 :=
  positive_midpoint (a:=20179107840) (b:=20179230720) (c:=20179231939) (lo:=889756439) (mid:=889761628) (hi:=889761677) (u:=5189) (v:=49) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179313379=889765129 :=
  positive_midpoint (a:=20179231939) (b:=20179313379) (c:=20179353600) (lo:=889761677) (mid:=889765129) (hi:=889766802) (u:=3452) (v:=1673) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179845120=889787550 :=
  positive_midpoint (a:=20179353600) (b:=20179845120) (c:=20180336640) (lo:=889766802) (mid:=889787550) (hi:=889808267) (u:=20748) (v:=20717) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179599360=889777097 :=
  positive_midpoint (a:=20179353600) (b:=20179599360) (c:=20179845120) (lo:=889766802) (mid:=889777097) (hi:=889787550) (u:=10295) (v:=10453) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179476480=889771948 :=
  positive_midpoint (a:=20179353600) (b:=20179476480) (c:=20179599360) (lo:=889766802) (mid:=889771948) (hi:=889777097) (u:=5146) (v:=5149) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179722240=889782315 :=
  positive_midpoint (a:=20179599360) (b:=20179722240) (c:=20179845120) (lo:=889777097) (mid:=889782315) (hi:=889787550) (u:=5218) (v:=5235) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180090880=889797926 :=
  positive_midpoint (a:=20179845120) (b:=20180090880) (c:=20180336640) (lo:=889787550) (mid:=889797926) (hi:=889808267) (u:=10376) (v:=10341) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20179968000=889792767 :=
  positive_midpoint (a:=20179845120) (b:=20179968000) (c:=20180090880) (lo:=889787550) (mid:=889792767) (hi:=889797926) (u:=5217) (v:=5159) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180213760=889803099 :=
  positive_midpoint (a:=20180090880) (b:=20180213760) (c:=20180336640) (lo:=889797926) (mid:=889803099) (hi:=889808267) (u:=5173) (v:=5168) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181186695=889844169 :=
  positive_midpoint (a:=20180336640) (b:=20181186695) (c:=20182001288) (lo:=889808267) (mid:=889844169) (hi:=889878348) (u:=35902) (v:=34179) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180705280=889823919 :=
  positive_midpoint (a:=20180336640) (b:=20180705280) (c:=20181186695) (lo:=889808267) (mid:=889823919) (hi:=889844169) (u:=15652) (v:=20250) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180535067=889816709 :=
  positive_midpoint (a:=20180336640) (b:=20180535067) (c:=20180705280) (lo:=889808267) (mid:=889816709) (hi:=889823919) (u:=8442) (v:=7210) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180459520=889813420 :=
  positive_midpoint (a:=20180336640) (b:=20180459520) (c:=20180535067) (lo:=889808267) (mid:=889813420) (hi:=889816709) (u:=5153) (v:=3289) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180582400=889818675 :=
  positive_midpoint (a:=20180535067) (b:=20180582400) (c:=20180705280) (lo:=889816709) (mid:=889818675) (hi:=889823919) (u:=1966) (v:=5244) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180951040=889834275 :=
  positive_midpoint (a:=20180705280) (b:=20180951040) (c:=20181186695) (lo:=889823919) (mid:=889834275) (hi:=889844169) (u:=10356) (v:=9894) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20180828160=889829137 :=
  positive_midpoint (a:=20180705280) (b:=20180828160) (c:=20180951040) (lo:=889823919) (mid:=889829137) (hi:=889834275) (u:=5218) (v:=5138) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181073920=889839441 :=
  positive_midpoint (a:=20180951040) (b:=20181073920) (c:=20181186695) (lo:=889834275) (mid:=889839441) (hi:=889844169) (u:=5166) (v:=4728) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181565440=889860069 :=
  positive_midpoint (a:=20181186695) (b:=20181565440) (c:=20182001288) (lo:=889844169) (mid:=889860069) (hi:=889878348) (u:=15900) (v:=18279) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181319680=889849685 :=
  positive_midpoint (a:=20181186695) (b:=20181319680) (c:=20181565440) (lo:=889844169) (mid:=889849685) (hi:=889860069) (u:=5516) (v:=10384) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181196800=889844577 :=
  positive_midpoint (a:=20181186695) (b:=20181196800) (c:=20181319680) (lo:=889844169) (mid:=889844577) (hi:=889849685) (u:=408) (v:=5108) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181442560=889854872 :=
  positive_midpoint (a:=20181319680) (b:=20181442560) (c:=20181565440) (lo:=889849685) (mid:=889854872) (hi:=889860069) (u:=5187) (v:=5197) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181811200=889870400 :=
  positive_midpoint (a:=20181565440) (b:=20181811200) (c:=20182001288) (lo:=889860069) (mid:=889870400) (hi:=889878348) (u:=10331) (v:=7948) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181688320=889865240 :=
  positive_midpoint (a:=20181565440) (b:=20181688320) (c:=20181811200) (lo:=889860069) (mid:=889865240) (hi:=889870400) (u:=5171) (v:=5160) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20181934080=889875581 :=
  positive_midpoint (a:=20181811200) (b:=20181934080) (c:=20182001288) (lo:=889870400) (mid:=889875581) (hi:=889878348) (u:=5181) (v:=2767) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183654400=889947816 :=
  positive_midpoint (a:=20182001288) (b:=20183654400) (c:=20185128960) (lo:=889878348) (mid:=889947816) (hi:=890010116) (u:=69468) (v:=62300) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182917120=889916807 :=
  positive_midpoint (a:=20182001288) (b:=20182917120) (c:=20183654400) (lo:=889878348) (mid:=889916807) (hi:=889947816) (u:=38459) (v:=31009) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182425600=889896284 :=
  positive_midpoint (a:=20182001288) (b:=20182425600) (c:=20182917120) (lo:=889878348) (mid:=889896284) (hi:=889916807) (u:=17936) (v:=20523) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182179840=889885985 :=
  positive_midpoint (a:=20182001288) (b:=20182179840) (c:=20182425600) (lo:=889878348) (mid:=889885985) (hi:=889896284) (u:=7637) (v:=10299) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182056960=889880718 :=
  positive_midpoint (a:=20182001288) (b:=20182056960) (c:=20182179840) (lo:=889878348) (mid:=889880718) (hi:=889885985) (u:=2370) (v:=5267) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182302720=889891180 :=
  positive_midpoint (a:=20182179840) (b:=20182302720) (c:=20182425600) (lo:=889885985) (mid:=889891180) (hi:=889896284) (u:=5195) (v:=5104) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182671360=889906528 :=
  positive_midpoint (a:=20182425600) (b:=20182671360) (c:=20182917120) (lo:=889896284) (mid:=889906528) (hi:=889916807) (u:=10244) (v:=10279) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182548480=889901332 :=
  positive_midpoint (a:=20182425600) (b:=20182548480) (c:=20182671360) (lo:=889896284) (mid:=889901332) (hi:=889906528) (u:=5048) (v:=5196) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20182794240=889911652 :=
  positive_midpoint (a:=20182671360) (b:=20182794240) (c:=20182917120) (lo:=889906528) (mid:=889911652) (hi:=889916807) (u:=5124) (v:=5155) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183285760=889932329 :=
  positive_midpoint (a:=20182917120) (b:=20183285760) (c:=20183654400) (lo:=889916807) (mid:=889932329) (hi:=889947816) (u:=15522) (v:=15487) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183162880=889927172 :=
  positive_midpoint (a:=20182917120) (b:=20183162880) (c:=20183285760) (lo:=889916807) (mid:=889927172) (hi:=889932329) (u:=10365) (v:=5157) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183040000=889921992 :=
  positive_midpoint (a:=20182917120) (b:=20183040000) (c:=20183162880) (lo:=889916807) (mid:=889921992) (hi:=889927172) (u:=5185) (v:=5180) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183223302=889929678 :=
  positive_midpoint (a:=20183162880) (b:=20183223302) (c:=20183285760) (lo:=889927172) (mid:=889929678) (hi:=889932329) (u:=2506) (v:=2651) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183408640=889937413 :=
  positive_midpoint (a:=20183285760) (b:=20183408640) (c:=20183654400) (lo:=889932329) (mid:=889937413) (hi:=889947816) (u:=5084) (v:=10403) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183386248=889936490 :=
  positive_midpoint (a:=20183285760) (b:=20183386248) (c:=20183408640) (lo:=889932329) (mid:=889936490) (hi:=889937413) (u:=4161) (v:=923) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183531520=889942558 :=
  positive_midpoint (a:=20183408640) (b:=20183531520) (c:=20183654400) (lo:=889937413) (mid:=889942558) (hi:=889947816) (u:=5145) (v:=5258) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184363981=889977636 :=
  positive_midpoint (a:=20183654400) (b:=20184363981) (c:=20185128960) (lo:=889947816) (mid:=889977636) (hi:=890010116) (u:=29820) (v:=32480) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184023040=889963207 :=
  positive_midpoint (a:=20183654400) (b:=20184023040) (c:=20184363981) (lo:=889947816) (mid:=889963207) (hi:=889977636) (u:=15391) (v:=14429) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183777280=889952960 :=
  positive_midpoint (a:=20183654400) (b:=20183777280) (c:=20184023040) (lo:=889947816) (mid:=889952960) (hi:=889963207) (u:=5144) (v:=10247) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183712148=889950225 :=
  positive_midpoint (a:=20183654400) (b:=20183712148) (c:=20183777280) (lo:=889947816) (mid:=889950225) (hi:=889952960) (u:=2409) (v:=2735) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20183900160=889958122 :=
  positive_midpoint (a:=20183777280) (b:=20183900160) (c:=20184023040) (lo:=889952960) (mid:=889958122) (hi:=889963207) (u:=5162) (v:=5085) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184201019=889970768 :=
  positive_midpoint (a:=20184023040) (b:=20184201019) (c:=20184363981) (lo:=889963207) (mid:=889970768) (hi:=889977636) (u:=7561) (v:=6868) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184145920=889968403 :=
  positive_midpoint (a:=20184023040) (b:=20184145920) (c:=20184201019) (lo:=889963207) (mid:=889968403) (hi:=889970768) (u:=5196) (v:=2365) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184268800=889973630 :=
  positive_midpoint (a:=20184201019) (b:=20184268800) (c:=20184363981) (lo:=889970768) (mid:=889973630) (hi:=889977636) (u:=2862) (v:=4006) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184760320=889994437 :=
  positive_midpoint (a:=20184363981) (b:=20184760320) (c:=20185128960) (lo:=889977636) (mid:=889994437) (hi:=890010116) (u:=16801) (v:=15679) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184514560=889984084 :=
  positive_midpoint (a:=20184363981) (b:=20184514560) (c:=20184760320) (lo:=889977636) (mid:=889984084) (hi:=889994437) (u:=6448) (v:=10353) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184391680=889978793 :=
  positive_midpoint (a:=20184363981) (b:=20184391680) (c:=20184514560) (lo:=889977636) (mid:=889978793) (hi:=889984084) (u:=1157) (v:=5291) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184637440=889989225 :=
  positive_midpoint (a:=20184514560) (b:=20184637440) (c:=20184760320) (lo:=889984084) (mid:=889989225) (hi:=889994437) (u:=5141) (v:=5212) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184883200=889999587 :=
  positive_midpoint (a:=20184760320) (b:=20184883200) (c:=20185128960) (lo:=889994437) (mid:=889999587) (hi:=890010116) (u:=5150) (v:=10529) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20184852883=889998324 :=
  positive_midpoint (a:=20184760320) (b:=20184852883) (c:=20184883200) (lo:=889994437) (mid:=889998324) (hi:=889999587) (u:=3887) (v:=1263) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185006080=890004827 :=
  positive_midpoint (a:=20184883200) (b:=20185006080) (c:=20185128960) (lo:=889999587) (mid:=890004827) (hi:=890010116) (u:=5240) (v:=5289) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank495569FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20178824744:ℕ).primeCounting=889744627 := c192 h0 h1
theorem rank495563FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20179069058:ℕ).primeCounting=889754864 := c195 h0 h1
theorem rank495559FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20179231938:ℕ).primeCounting=889761677 := c198 h0 h1
theorem rank495557FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20179313378:ℕ).primeCounting=889765129 := c199 h0 h1
theorem rank495527FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20180535066:ℕ).primeCounting=889816709 := c210 h0 h1
theorem rank495511FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20181186694:ℕ).primeCounting=889844169 := c216 h0 h1
theorem rank495491FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20182001287:ℕ).primeCounting=889878348 := c224 h0 h1
theorem rank495461FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20183223301:ℕ).primeCounting=889929678 := c235 h0 h1
theorem rank495457FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20183386247:ℕ).primeCounting=889936490 := c237 h0 h1
theorem rank495449FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20183712147:ℕ).primeCounting=889950225 := c241 h0 h1
theorem rank495437FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20184201018:ℕ).primeCounting=889970768 := c246 h0 h1
theorem rank495433FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20184363980:ℕ).primeCounting=889977636 := c248 h0 h1
theorem rank495421FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20184852882:ℕ).primeCounting=889998324 := c253 h0 h1
end ConfirmedCensus20160307200To20663623680
