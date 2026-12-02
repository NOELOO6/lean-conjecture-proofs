module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c224 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237455360=1226856664 :=
  positive_midpoint (a:=28234137600) (b:=28237455360) (c:=28241018880) (lo:=1226718946) (mid:=1226856664) (hi:=1227004862) (u:=137718) (v:=148198) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235735040=1226785389 :=
  positive_midpoint (a:=28234137600) (b:=28235735040) (c:=28237455360) (lo:=1226718946) (mid:=1226785389) (hi:=1226856664) (u:=66443) (v:=71275) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234997760=1226754802 :=
  positive_midpoint (a:=28234137600) (b:=28234997760) (c:=28235735040) (lo:=1226718946) (mid:=1226754802) (hi:=1226785389) (u:=35856) (v:=30587) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234506240=1226734295 :=
  positive_midpoint (a:=28234137600) (b:=28234506240) (c:=28234997760) (lo:=1226718946) (mid:=1226734295) (hi:=1226754802) (u:=15349) (v:=20507) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234260480=1226724057 :=
  positive_midpoint (a:=28234137600) (b:=28234260480) (c:=28234506240) (lo:=1226718946) (mid:=1226724057) (hi:=1226734295) (u:=5111) (v:=10238) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234151465=1226719526 :=
  positive_midpoint (a:=28234137600) (b:=28234151465) (c:=28234260480) (lo:=1226718946) (mid:=1226719526) (hi:=1226724057) (u:=580) (v:=4531) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234383360=1226729225 :=
  positive_midpoint (a:=28234260480) (b:=28234383360) (c:=28234506240) (lo:=1226724057) (mid:=1226729225) (hi:=1226734295) (u:=5168) (v:=5070) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234752000=1226744579 :=
  positive_midpoint (a:=28234506240) (b:=28234752000) (c:=28234997760) (lo:=1226734295) (mid:=1226744579) (hi:=1226754802) (u:=10284) (v:=10223) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234629120=1226739488 :=
  positive_midpoint (a:=28234506240) (b:=28234629120) (c:=28234752000) (lo:=1226734295) (mid:=1226739488) (hi:=1226744579) (u:=5193) (v:=5091) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234874880=1226749723 :=
  positive_midpoint (a:=28234752000) (b:=28234874880) (c:=28234997760) (lo:=1226744579) (mid:=1226749723) (hi:=1226754802) (u:=5144) (v:=5079) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235366400=1226770204 :=
  positive_midpoint (a:=28234997760) (b:=28235366400) (c:=28235735040) (lo:=1226754802) (mid:=1226770204) (hi:=1226785389) (u:=15402) (v:=15185) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235120640=1226759997 :=
  positive_midpoint (a:=28234997760) (b:=28235120640) (c:=28235366400) (lo:=1226754802) (mid:=1226759997) (hi:=1226770204) (u:=5195) (v:=10207) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235108099=1226759471 :=
  positive_midpoint (a:=28234997760) (b:=28235108099) (c:=28235120640) (lo:=1226754802) (mid:=1226759471) (hi:=1226759997) (u:=4669) (v:=526) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235243520=1226765057 :=
  positive_midpoint (a:=28235120640) (b:=28235243520) (c:=28235366400) (lo:=1226759997) (mid:=1226765057) (hi:=1226770204) (u:=5060) (v:=5147) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235586440=1226779275 :=
  positive_midpoint (a:=28235366400) (b:=28235586440) (c:=28235735040) (lo:=1226770204) (mid:=1226779275) (hi:=1226785389) (u:=9071) (v:=6114) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235489280=1226775253 :=
  positive_midpoint (a:=28235366400) (b:=28235489280) (c:=28235586440) (lo:=1226770204) (mid:=1226775253) (hi:=1226779275) (u:=5049) (v:=4022) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235612160=1226780327 :=
  positive_midpoint (a:=28235586440) (b:=28235612160) (c:=28235735040) (lo:=1226779275) (mid:=1226780327) (hi:=1226785389) (u:=1052) (v:=5062) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236702631=1226825412 :=
  positive_midpoint (a:=28235735040) (b:=28236702631) (c:=28237455360) (lo:=1226785389) (mid:=1226825412) (hi:=1226856664) (u:=40023) (v:=31252) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236226560=1226805755 :=
  positive_midpoint (a:=28235735040) (b:=28236226560) (c:=28236702631) (lo:=1226785389) (mid:=1226805755) (hi:=1226825412) (u:=20366) (v:=19657) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235980800=1226795594 :=
  positive_midpoint (a:=28235735040) (b:=28235980800) (c:=28236226560) (lo:=1226785389) (mid:=1226795594) (hi:=1226805755) (u:=10205) (v:=10161) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28235857920=1226790438 :=
  positive_midpoint (a:=28235735040) (b:=28235857920) (c:=28235980800) (lo:=1226785389) (mid:=1226790438) (hi:=1226795594) (u:=5049) (v:=5156) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236103680=1226800604 :=
  positive_midpoint (a:=28235980800) (b:=28236103680) (c:=28236226560) (lo:=1226795594) (mid:=1226800604) (hi:=1226805755) (u:=5010) (v:=5151) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236472320=1226815933 :=
  positive_midpoint (a:=28236226560) (b:=28236472320) (c:=28236702631) (lo:=1226805755) (mid:=1226815933) (hi:=1226825412) (u:=10178) (v:=9479) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236349440=1226810860 :=
  positive_midpoint (a:=28236226560) (b:=28236349440) (c:=28236472320) (lo:=1226805755) (mid:=1226810860) (hi:=1226815933) (u:=5105) (v:=5073) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236595200=1226820962 :=
  positive_midpoint (a:=28236472320) (b:=28236595200) (c:=28236702631) (lo:=1226815933) (mid:=1226820962) (hi:=1226825412) (u:=5029) (v:=4450) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237086720=1226841366 :=
  positive_midpoint (a:=28236702631) (b:=28237086720) (c:=28237455360) (lo:=1226825412) (mid:=1226841366) (hi:=1226856664) (u:=15954) (v:=15298) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236840960=1226831103 :=
  positive_midpoint (a:=28236702631) (b:=28236840960) (c:=28237086720) (lo:=1226825412) (mid:=1226831103) (hi:=1226841366) (u:=5691) (v:=10263) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236718080=1226826080 :=
  positive_midpoint (a:=28236702631) (b:=28236718080) (c:=28236840960) (lo:=1226825412) (mid:=1226826080) (hi:=1226831103) (u:=668) (v:=5023) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28236963840=1226836226 :=
  positive_midpoint (a:=28236840960) (b:=28236963840) (c:=28237086720) (lo:=1226831103) (mid:=1226836226) (hi:=1226841366) (u:=5123) (v:=5140) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237209600=1226846454 :=
  positive_midpoint (a:=28237086720) (b:=28237209600) (c:=28237455360) (lo:=1226841366) (mid:=1226846454) (hi:=1226856664) (u:=5088) (v:=10210) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237181026=1226845284 :=
  positive_midpoint (a:=28237086720) (b:=28237181026) (c:=28237209600) (lo:=1226841366) (mid:=1226845284) (hi:=1226846454) (u:=3918) (v:=1170) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237332480=1226851493 :=
  positive_midpoint (a:=28237209600) (b:=28237332480) (c:=28237455360) (lo:=1226846454) (mid:=1226851493) (hi:=1226856664) (u:=5039) (v:=5171) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239175680=1226928207 :=
  positive_midpoint (a:=28237455360) (b:=28239175680) (c:=28241018880) (lo:=1226856664) (mid:=1226928207) (hi:=1227004862) (u:=71543) (v:=76655) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238315520=1226892267 :=
  positive_midpoint (a:=28237455360) (b:=28238315520) (c:=28239175680) (lo:=1226856664) (mid:=1226892267) (hi:=1226928207) (u:=35603) (v:=35940) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237824000=1226871939 :=
  positive_midpoint (a:=28237455360) (b:=28237824000) (c:=28238315520) (lo:=1226856664) (mid:=1226871939) (hi:=1226892267) (u:=15275) (v:=20328) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237578240=1226861710 :=
  positive_midpoint (a:=28237455360) (b:=28237578240) (c:=28237824000) (lo:=1226856664) (mid:=1226861710) (hi:=1226871939) (u:=5046) (v:=10229) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237499965=1226858514 :=
  positive_midpoint (a:=28237455360) (b:=28237499965) (c:=28237578240) (lo:=1226856664) (mid:=1226858514) (hi:=1226861710) (u:=1850) (v:=3196) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237701120=1226866959 :=
  positive_midpoint (a:=28237578240) (b:=28237701120) (c:=28237824000) (lo:=1226861710) (mid:=1226866959) (hi:=1226871939) (u:=5249) (v:=4980) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238069760=1226882093 :=
  positive_midpoint (a:=28237824000) (b:=28238069760) (c:=28238315520) (lo:=1226871939) (mid:=1226882093) (hi:=1226892267) (u:=10154) (v:=10174) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28237946880=1226877046 :=
  positive_midpoint (a:=28237824000) (b:=28237946880) (c:=28238069760) (lo:=1226871939) (mid:=1226877046) (hi:=1226882093) (u:=5107) (v:=5047) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238192640=1226887173 :=
  positive_midpoint (a:=28238069760) (b:=28238192640) (c:=28238315520) (lo:=1226882093) (mid:=1226887173) (hi:=1226892267) (u:=5080) (v:=5094) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238807040=1226912793 :=
  positive_midpoint (a:=28238315520) (b:=28238807040) (c:=28239175680) (lo:=1226892267) (mid:=1226912793) (hi:=1226928207) (u:=20526) (v:=15414) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238561280=1226902480 :=
  positive_midpoint (a:=28238315520) (b:=28238561280) (c:=28238807040) (lo:=1226892267) (mid:=1226902480) (hi:=1226912793) (u:=10213) (v:=10313) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238438400=1226897343 :=
  positive_midpoint (a:=28238315520) (b:=28238438400) (c:=28238561280) (lo:=1226892267) (mid:=1226897343) (hi:=1226902480) (u:=5076) (v:=5137) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238684160=1226907648 :=
  positive_midpoint (a:=28238561280) (b:=28238684160) (c:=28238807040) (lo:=1226902480) (mid:=1226907648) (hi:=1226912793) (u:=5168) (v:=5145) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238935280=1226918215 :=
  positive_midpoint (a:=28238807040) (b:=28238935280) (c:=28239175680) (lo:=1226912793) (mid:=1226918215) (hi:=1226928207) (u:=5422) (v:=9992) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28238929920=1226917998 :=
  positive_midpoint (a:=28238807040) (b:=28238929920) (c:=28238935280) (lo:=1226912793) (mid:=1226917998) (hi:=1226918215) (u:=5205) (v:=217) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239052800=1226923059 :=
  positive_midpoint (a:=28238935280) (b:=28239052800) (c:=28239175680) (lo:=1226918215) (mid:=1226923059) (hi:=1226928207) (u:=4844) (v:=5148) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240158720=1226969105 :=
  positive_midpoint (a:=28239175680) (b:=28240158720) (c:=28241018880) (lo:=1226928207) (mid:=1226969105) (hi:=1227004862) (u:=40898) (v:=35757) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239667200=1226948668 :=
  positive_midpoint (a:=28239175680) (b:=28239667200) (c:=28240158720) (lo:=1226928207) (mid:=1226948668) (hi:=1226969105) (u:=20461) (v:=20437) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239421440=1226938404 :=
  positive_midpoint (a:=28239175680) (b:=28239421440) (c:=28239667200) (lo:=1226928207) (mid:=1226938404) (hi:=1226948668) (u:=10197) (v:=10264) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239298560=1226933298 :=
  positive_midpoint (a:=28239175680) (b:=28239298560) (c:=28239421440) (lo:=1226928207) (mid:=1226933298) (hi:=1226938404) (u:=5091) (v:=5106) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239544320=1226943568 :=
  positive_midpoint (a:=28239421440) (b:=28239544320) (c:=28239667200) (lo:=1226938404) (mid:=1226943568) (hi:=1226948668) (u:=5164) (v:=5100) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239912960=1226958941 :=
  positive_midpoint (a:=28239667200) (b:=28239912960) (c:=28240158720) (lo:=1226948668) (mid:=1226958941) (hi:=1226969105) (u:=10273) (v:=10164) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28239790080=1226953790 :=
  positive_midpoint (a:=28239667200) (b:=28239790080) (c:=28239912960) (lo:=1226948668) (mid:=1226953790) (hi:=1226958941) (u:=5122) (v:=5151) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240035840=1226964025 :=
  positive_midpoint (a:=28239912960) (b:=28240035840) (c:=28240158720) (lo:=1226958941) (mid:=1226964025) (hi:=1226969105) (u:=5084) (v:=5080) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240650240=1226989699 :=
  positive_midpoint (a:=28240158720) (b:=28240650240) (c:=28241018880) (lo:=1226969105) (mid:=1226989699) (hi:=1227004862) (u:=20594) (v:=15163) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240404480=1226979373 :=
  positive_midpoint (a:=28240158720) (b:=28240404480) (c:=28240650240) (lo:=1226969105) (mid:=1226979373) (hi:=1226989699) (u:=10268) (v:=10326) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240281600=1226974281 :=
  positive_midpoint (a:=28240158720) (b:=28240281600) (c:=28240404480) (lo:=1226969105) (mid:=1226974281) (hi:=1226979373) (u:=5176) (v:=5092) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240527360=1226984531 :=
  positive_midpoint (a:=28240404480) (b:=28240527360) (c:=28240650240) (lo:=1226979373) (mid:=1226984531) (hi:=1226989699) (u:=5158) (v:=5168) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240849259=1226997944 :=
  positive_midpoint (a:=28240650240) (b:=28240849259) (c:=28241018880) (lo:=1226989699) (mid:=1226997944) (hi:=1227004862) (u:=8245) (v:=6918) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240773120=1226994820 :=
  positive_midpoint (a:=28240650240) (b:=28240773120) (c:=28240849259) (lo:=1226989699) (mid:=1226994820) (hi:=1226997944) (u:=5121) (v:=3124) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28240896000=1226999823 :=
  positive_midpoint (a:=28240849259) (b:=28240896000) (c:=28241018880) (lo:=1226997944) (mid:=1226999823) (hi:=1227004862) (u:=1879) (v:=5039) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank354181FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28234151464:ℕ).primeCounting=1226719526 := c193 h0 h1
theorem rank354169FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28235108098:ℕ).primeCounting=1226759471 := c201 h0 h1
theorem rank354163FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28235586439:ℕ).primeCounting=1226779275 := c206 h0 h1
theorem rank354149FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28236702630:ℕ).primeCounting=1226825412 := c216 h0 h1
theorem rank354143FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28237181025:ℕ).primeCounting=1226845284 := c221 h0 h1
theorem rank354139FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28237499964:ℕ).primeCounting=1226858514 := c225 h0 h1
theorem rank354121FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28238935279:ℕ).primeCounting=1226918215 := c238 h0 h1
theorem rank354097FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28240849258:ℕ).primeCounting=1226997944 := c254 h0 h1
end ConfirmedCensus28213370880To28716687360
