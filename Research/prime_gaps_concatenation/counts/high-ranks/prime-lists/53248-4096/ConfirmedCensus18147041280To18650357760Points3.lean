module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c224 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167930880=804812738 :=
  positive_midpoint (a:=18164981760) (b:=18167930880) (c:=18171371520) (lo:=804687665) (mid:=804812738) (hi:=804958237) (u:=125073) (v:=145499) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166579200=804755479 :=
  positive_midpoint (a:=18164981760) (b:=18166579200) (c:=18167930880) (lo:=804687665) (mid:=804755479) (hi:=804812738) (u:=67814) (v:=57259) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165841920=804724218 :=
  positive_midpoint (a:=18164981760) (b:=18165841920) (c:=18166579200) (lo:=804687665) (mid:=804724218) (hi:=804755479) (u:=36553) (v:=31261) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165473280=804708531 :=
  positive_midpoint (a:=18164981760) (b:=18165473280) (c:=18165841920) (lo:=804687665) (mid:=804708531) (hi:=804724218) (u:=20866) (v:=15687) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165227520=804697991 :=
  positive_midpoint (a:=18164981760) (b:=18165227520) (c:=18165473280) (lo:=804687665) (mid:=804697991) (hi:=804708531) (u:=10326) (v:=10540) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165104640=804692820 :=
  positive_midpoint (a:=18164981760) (b:=18165104640) (c:=18165227520) (lo:=804687665) (mid:=804692820) (hi:=804697991) (u:=5155) (v:=5171) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165350400=804703267 :=
  positive_midpoint (a:=18165227520) (b:=18165350400) (c:=18165473280) (lo:=804697991) (mid:=804703267) (hi:=804708531) (u:=5276) (v:=5264) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165667253=804716772 :=
  positive_midpoint (a:=18165473280) (b:=18165667253) (c:=18165841920) (lo:=804708531) (mid:=804716772) (hi:=804724218) (u:=8241) (v:=7446) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165596160=804713705 :=
  positive_midpoint (a:=18165473280) (b:=18165596160) (c:=18165667253) (lo:=804708531) (mid:=804713705) (hi:=804716772) (u:=5174) (v:=3067) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165719040=804718942 :=
  positive_midpoint (a:=18165667253) (b:=18165719040) (c:=18165841920) (lo:=804716772) (mid:=804718942) (hi:=804724218) (u:=2170) (v:=5276) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166261257=804742009 :=
  positive_midpoint (a:=18165841920) (b:=18166261257) (c:=18166579200) (lo:=804724218) (mid:=804742009) (hi:=804755479) (u:=17791) (v:=13470) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166087680=804734688 :=
  positive_midpoint (a:=18165841920) (b:=18166087680) (c:=18166261257) (lo:=804724218) (mid:=804734688) (hi:=804742009) (u:=10470) (v:=7321) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18165964800=804729470 :=
  positive_midpoint (a:=18165841920) (b:=18165964800) (c:=18166087680) (lo:=804724218) (mid:=804729470) (hi:=804734688) (u:=5252) (v:=5218) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166210560=804739865 :=
  positive_midpoint (a:=18166087680) (b:=18166210560) (c:=18166261257) (lo:=804734688) (mid:=804739865) (hi:=804742009) (u:=5177) (v:=2144) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166333440=804745126 :=
  positive_midpoint (a:=18166261257) (b:=18166333440) (c:=18166579200) (lo:=804742009) (mid:=804745126) (hi:=804755479) (u:=3117) (v:=10353) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166327260=804744864 :=
  positive_midpoint (a:=18166261257) (b:=18166327260) (c:=18166333440) (lo:=804742009) (mid:=804744864) (hi:=804745126) (u:=2855) (v:=262) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166456320=804750314 :=
  positive_midpoint (a:=18166333440) (b:=18166456320) (c:=18166579200) (lo:=804745126) (mid:=804750314) (hi:=804755479) (u:=5188) (v:=5165) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167251350=804784013 :=
  positive_midpoint (a:=18166579200) (b:=18167251350) (c:=18167930880) (lo:=804755479) (mid:=804784013) (hi:=804812738) (u:=28534) (v:=28725) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166947840=804771151 :=
  positive_midpoint (a:=18166579200) (b:=18166947840) (c:=18167251350) (lo:=804755479) (mid:=804771151) (hi:=804784013) (u:=15672) (v:=12862) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166723287=804761613 :=
  positive_midpoint (a:=18166579200) (b:=18166723287) (c:=18166947840) (lo:=804755479) (mid:=804761613) (hi:=804771151) (u:=6134) (v:=9538) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166702080=804760696 :=
  positive_midpoint (a:=18166579200) (b:=18166702080) (c:=18166723287) (lo:=804755479) (mid:=804760696) (hi:=804761613) (u:=5217) (v:=917) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18166824960=804765902 :=
  positive_midpoint (a:=18166723287) (b:=18166824960) (c:=18166947840) (lo:=804761613) (mid:=804765902) (hi:=804771151) (u:=4289) (v:=5249) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167070720=804776249 :=
  positive_midpoint (a:=18166947840) (b:=18167070720) (c:=18167251350) (lo:=804771151) (mid:=804776249) (hi:=804784013) (u:=5098) (v:=7764) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167053323=804775537 :=
  positive_midpoint (a:=18166947840) (b:=18167053323) (c:=18167070720) (lo:=804771151) (mid:=804775537) (hi:=804776249) (u:=4386) (v:=712) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167193600=804781538 :=
  positive_midpoint (a:=18167070720) (b:=18167193600) (c:=18167251350) (lo:=804776249) (mid:=804781538) (hi:=804784013) (u:=5289) (v:=2475) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167562240=804797235 :=
  positive_midpoint (a:=18167251350) (b:=18167562240) (c:=18167930880) (lo:=804784013) (mid:=804797235) (hi:=804812738) (u:=13222) (v:=15503) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167317360=804786849 :=
  positive_midpoint (a:=18167251350) (b:=18167317360) (c:=18167562240) (lo:=804784013) (mid:=804786849) (hi:=804797235) (u:=2836) (v:=10386) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167316480=804786815 :=
  positive_midpoint (a:=18167251350) (b:=18167316480) (c:=18167317360) (lo:=804784013) (mid:=804786815) (hi:=804786849) (u:=2802) (v:=34) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167439360=804791969 :=
  positive_midpoint (a:=18167317360) (b:=18167439360) (c:=18167562240) (lo:=804786849) (mid:=804791969) (hi:=804797235) (u:=5120) (v:=5266) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167713430=804803635 :=
  positive_midpoint (a:=18167562240) (b:=18167713430) (c:=18167930880) (lo:=804797235) (mid:=804803635) (hi:=804812738) (u:=6400) (v:=9103) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167685120=804802446 :=
  positive_midpoint (a:=18167562240) (b:=18167685120) (c:=18167713430) (lo:=804797235) (mid:=804802446) (hi:=804803635) (u:=5211) (v:=1189) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18167808000=804807585 :=
  positive_midpoint (a:=18167713430) (b:=18167808000) (c:=18167930880) (lo:=804803635) (mid:=804807585) (hi:=804812738) (u:=3950) (v:=5153) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169651200=804885447 :=
  positive_midpoint (a:=18167930880) (b:=18169651200) (c:=18171371520) (lo:=804812738) (mid:=804885447) (hi:=804958237) (u:=72709) (v:=72790) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168913920=804854283 :=
  positive_midpoint (a:=18167930880) (b:=18168913920) (c:=18169651200) (lo:=804812738) (mid:=804854283) (hi:=804885447) (u:=41545) (v:=31164) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168422400=804833455 :=
  positive_midpoint (a:=18167930880) (b:=18168422400) (c:=18168913920) (lo:=804812738) (mid:=804833455) (hi:=804854283) (u:=20717) (v:=20828) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168176640=804823087 :=
  positive_midpoint (a:=18167930880) (b:=18168176640) (c:=18168422400) (lo:=804812738) (mid:=804823087) (hi:=804833455) (u:=10349) (v:=10368) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168053760=804817971 :=
  positive_midpoint (a:=18167930880) (b:=18168053760) (c:=18168176640) (lo:=804812738) (mid:=804817971) (hi:=804823087) (u:=5233) (v:=5116) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168299520=804828288 :=
  positive_midpoint (a:=18168176640) (b:=18168299520) (c:=18168422400) (lo:=804823087) (mid:=804828288) (hi:=804833455) (u:=5201) (v:=5167) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168668160=804843901 :=
  positive_midpoint (a:=18168422400) (b:=18168668160) (c:=18168913920) (lo:=804833455) (mid:=804843901) (hi:=804854283) (u:=10446) (v:=10382) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168545280=804838601 :=
  positive_midpoint (a:=18168422400) (b:=18168545280) (c:=18168668160) (lo:=804833455) (mid:=804838601) (hi:=804843901) (u:=5146) (v:=5300) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18168791040=804849056 :=
  positive_midpoint (a:=18168668160) (b:=18168791040) (c:=18168913920) (lo:=804843901) (mid:=804849056) (hi:=804854283) (u:=5155) (v:=5227) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169297884=804870587 :=
  positive_midpoint (a:=18168913920) (b:=18169297884) (c:=18169651200) (lo:=804854283) (mid:=804870587) (hi:=804885447) (u:=16304) (v:=14860) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169159680=804864750 :=
  positive_midpoint (a:=18168913920) (b:=18169159680) (c:=18169297884) (lo:=804854283) (mid:=804864750) (hi:=804870587) (u:=10467) (v:=5837) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169036800=804859591 :=
  positive_midpoint (a:=18168913920) (b:=18169036800) (c:=18169159680) (lo:=804854283) (mid:=804859591) (hi:=804864750) (u:=5308) (v:=5159) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169282560=804869924 :=
  positive_midpoint (a:=18169159680) (b:=18169282560) (c:=18169297884) (lo:=804864750) (mid:=804869924) (hi:=804870587) (u:=5174) (v:=663) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169528320=804880275 :=
  positive_midpoint (a:=18169297884) (b:=18169528320) (c:=18169651200) (lo:=804870587) (mid:=804880275) (hi:=804885447) (u:=9688) (v:=5172) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169405440=804875107 :=
  positive_midpoint (a:=18169297884) (b:=18169405440) (c:=18169528320) (lo:=804870587) (mid:=804875107) (hi:=804880275) (u:=4520) (v:=5168) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169628014=804884482 :=
  positive_midpoint (a:=18169528320) (b:=18169628014) (c:=18169651200) (lo:=804880275) (mid:=804884482) (hi:=804885447) (u:=4207) (v:=965) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170511360=804921957 :=
  positive_midpoint (a:=18169651200) (b:=18170511360) (c:=18171371520) (lo:=804885447) (mid:=804921957) (hi:=804958237) (u:=36510) (v:=36280) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170142720=804906279 :=
  positive_midpoint (a:=18169651200) (b:=18170142720) (c:=18170511360) (lo:=804885447) (mid:=804906279) (hi:=804921957) (u:=20832) (v:=15678) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169896960=804895867 :=
  positive_midpoint (a:=18169651200) (b:=18169896960) (c:=18170142720) (lo:=804885447) (mid:=804895867) (hi:=804906279) (u:=10420) (v:=10412) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18169774080=804890607 :=
  positive_midpoint (a:=18169651200) (b:=18169774080) (c:=18169896960) (lo:=804885447) (mid:=804890607) (hi:=804895867) (u:=5160) (v:=5260) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170019840=804901055 :=
  positive_midpoint (a:=18169896960) (b:=18170019840) (c:=18170142720) (lo:=804895867) (mid:=804901055) (hi:=804906279) (u:=5188) (v:=5224) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170265600=804911453 :=
  positive_midpoint (a:=18170142720) (b:=18170265600) (c:=18170511360) (lo:=804906279) (mid:=804911453) (hi:=804921957) (u:=5174) (v:=10504) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170222277=804909621 :=
  positive_midpoint (a:=18170142720) (b:=18170222277) (c:=18170265600) (lo:=804906279) (mid:=804909621) (hi:=804911453) (u:=3342) (v:=1832) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170388480=804916657 :=
  positive_midpoint (a:=18170265600) (b:=18170388480) (c:=18170511360) (lo:=804911453) (mid:=804916657) (hi:=804921957) (u:=5204) (v:=5300) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170880000=804937514 :=
  positive_midpoint (a:=18170511360) (b:=18170880000) (c:=18171371520) (lo:=804921957) (mid:=804937514) (hi:=804958237) (u:=15557) (v:=20723) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170684508=804929229 :=
  positive_midpoint (a:=18170511360) (b:=18170684508) (c:=18170880000) (lo:=804921957) (mid:=804929229) (hi:=804937514) (u:=7272) (v:=8285) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170634240=804927152 :=
  positive_midpoint (a:=18170511360) (b:=18170634240) (c:=18170684508) (lo:=804921957) (mid:=804927152) (hi:=804929229) (u:=5195) (v:=2077) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18170757120=804932304 :=
  positive_midpoint (a:=18170684508) (b:=18170757120) (c:=18170880000) (lo:=804929229) (mid:=804932304) (hi:=804937514) (u:=3075) (v:=5210) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18171125760=804947846 :=
  positive_midpoint (a:=18170880000) (b:=18171125760) (c:=18171371520) (lo:=804937514) (mid:=804947846) (hi:=804958237) (u:=10332) (v:=10391) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18171002880=804942712 :=
  positive_midpoint (a:=18170880000) (b:=18171002880) (c:=18171125760) (lo:=804937514) (mid:=804942712) (hi:=804947846) (u:=5198) (v:=5134) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18171248640=804953095 :=
  positive_midpoint (a:=18171125760) (b:=18171248640) (c:=18171371520) (lo:=804947846) (mid:=804953095) (hi:=804958237) (u:=5249) (v:=5142) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank550489FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18165667252:ℕ).primeCounting=804716772 := c198 h0 h1
theorem rank550471FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18166261256:ℕ).primeCounting=804742009 := c204 h0 h1
theorem rank550469FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18166327259:ℕ).primeCounting=804744864 := c205 h0 h1
theorem rank550457FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18166723286:ℕ).primeCounting=804761613 := c210 h0 h1
theorem rank550447FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18167053322:ℕ).primeCounting=804775537 := c213 h0 h1
theorem rank550441FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18167251349:ℕ).primeCounting=804784013 := c216 h0 h1
theorem rank550439FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18167317359:ℕ).primeCounting=804786849 := c218 h0 h1
theorem rank550427FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18167713429:ℕ).primeCounting=804803635 := c222 h0 h1
theorem rank550379FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18169297883:ℕ).primeCounting=804870587 := c236 h0 h1
theorem rank550369FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18169628013:ℕ).primeCounting=804884482 := c239 h0 h1
theorem rank550351FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18170222276:ℕ).primeCounting=804909621 := c245 h0 h1
theorem rank550337FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18170684507:ℕ).primeCounting=804929229 := c250 h0 h1
end ConfirmedCensus18147041280To18650357760
