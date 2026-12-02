module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c288 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195939840=932567546 :=
  positive_midpoint (a:=21192744960) (b:=21195939840) (c:=21199257600) (lo:=932433417) (mid:=932567546) (hi:=932706789) (u:=134129) (v:=139243) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194342400=932500675 :=
  positive_midpoint (a:=21192744960) (b:=21194342400) (c:=21195939840) (lo:=932433417) (mid:=932500675) (hi:=932567546) (u:=67258) (v:=66871) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193482240=932464553 :=
  positive_midpoint (a:=21192744960) (b:=21193482240) (c:=21194342400) (lo:=932433417) (mid:=932464553) (hi:=932500675) (u:=31136) (v:=36122) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193113600=932449017 :=
  positive_midpoint (a:=21192744960) (b:=21193113600) (c:=21193482240) (lo:=932433417) (mid:=932449017) (hi:=932464553) (u:=15600) (v:=15536) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192990720=932443863 :=
  positive_midpoint (a:=21192744960) (b:=21192990720) (c:=21193113600) (lo:=932433417) (mid:=932443863) (hi:=932449017) (u:=10446) (v:=5154) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192867840=932438613 :=
  positive_midpoint (a:=21192744960) (b:=21192867840) (c:=21192990720) (lo:=932433417) (mid:=932438613) (hi:=932443863) (u:=5196) (v:=5250) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193041054=932445982 :=
  positive_midpoint (a:=21192990720) (b:=21193041054) (c:=21193113600) (lo:=932443863) (mid:=932445982) (hi:=932449017) (u:=2119) (v:=3035) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193310544=932457319 :=
  positive_midpoint (a:=21193113600) (b:=21193310544) (c:=21193482240) (lo:=932449017) (mid:=932457319) (hi:=932464553) (u:=8302) (v:=7234) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193236480=932454196 :=
  positive_midpoint (a:=21193113600) (b:=21193236480) (c:=21193310544) (lo:=932449017) (mid:=932454196) (hi:=932457319) (u:=5179) (v:=3123) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193359360=932459369 :=
  positive_midpoint (a:=21193310544) (b:=21193359360) (c:=21193482240) (lo:=932457319) (mid:=932459369) (hi:=932464553) (u:=2050) (v:=5184) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193850880=932480029 :=
  positive_midpoint (a:=21193482240) (b:=21193850880) (c:=21194342400) (lo:=932464553) (mid:=932480029) (hi:=932500675) (u:=15476) (v:=20646) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193605120=932469662 :=
  positive_midpoint (a:=21193482240) (b:=21193605120) (c:=21193850880) (lo:=932464553) (mid:=932469662) (hi:=932480029) (u:=5109) (v:=10367) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193580041=932468646 :=
  positive_midpoint (a:=21193482240) (b:=21193580041) (c:=21193605120) (lo:=932464553) (mid:=932468646) (hi:=932469662) (u:=4093) (v:=1016) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193728000=932474873 :=
  positive_midpoint (a:=21193605120) (b:=21193728000) (c:=21193850880) (lo:=932469662) (mid:=932474873) (hi:=932480029) (u:=5211) (v:=5156) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194096640=932490356 :=
  positive_midpoint (a:=21193850880) (b:=21194096640) (c:=21194342400) (lo:=932480029) (mid:=932490356) (hi:=932500675) (u:=10327) (v:=10319) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21193973760=932485186 :=
  positive_midpoint (a:=21193850880) (b:=21193973760) (c:=21194096640) (lo:=932480029) (mid:=932485186) (hi:=932490356) (u:=5157) (v:=5170) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194219520=932495557 :=
  positive_midpoint (a:=21194096640) (b:=21194219520) (c:=21194342400) (lo:=932490356) (mid:=932495557) (hi:=932500675) (u:=5201) (v:=5118) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195202560=932536662 :=
  positive_midpoint (a:=21194342400) (b:=21195202560) (c:=21195939840) (lo:=932500675) (mid:=932536662) (hi:=932567546) (u:=35987) (v:=30884) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194711040=932516131 :=
  positive_midpoint (a:=21194342400) (b:=21194711040) (c:=21195202560) (lo:=932500675) (mid:=932516131) (hi:=932536662) (u:=15456) (v:=20531) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194588160=932511062 :=
  positive_midpoint (a:=21194342400) (b:=21194588160) (c:=21194711040) (lo:=932500675) (mid:=932511062) (hi:=932516131) (u:=10387) (v:=5069) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194465280=932505847 :=
  positive_midpoint (a:=21194342400) (b:=21194465280) (c:=21194588160) (lo:=932500675) (mid:=932505847) (hi:=932511062) (u:=5172) (v:=5215) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194658099=932513937 :=
  positive_midpoint (a:=21194588160) (b:=21194658099) (c:=21194711040) (lo:=932511062) (mid:=932513937) (hi:=932516131) (u:=2875) (v:=2194) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194956800=932526390 :=
  positive_midpoint (a:=21194711040) (b:=21194956800) (c:=21195202560) (lo:=932516131) (mid:=932526390) (hi:=932536662) (u:=10259) (v:=10272) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21194833920=932521271 :=
  positive_midpoint (a:=21194711040) (b:=21194833920) (c:=21194956800) (lo:=932516131) (mid:=932521271) (hi:=932526390) (u:=5140) (v:=5119) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195079680=932531528 :=
  positive_midpoint (a:=21194956800) (b:=21195079680) (c:=21195202560) (lo:=932526390) (mid:=932531528) (hi:=932536662) (u:=5138) (v:=5134) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195571200=932551937 :=
  positive_midpoint (a:=21195202560) (b:=21195571200) (c:=21195939840) (lo:=932536662) (mid:=932551937) (hi:=932567546) (u:=15275) (v:=15609) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195325440=932541736 :=
  positive_midpoint (a:=21195202560) (b:=21195325440) (c:=21195571200) (lo:=932536662) (mid:=932541736) (hi:=932551937) (u:=5074) (v:=10201) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195287016=932540153 :=
  positive_midpoint (a:=21195202560) (b:=21195287016) (c:=21195325440) (lo:=932536662) (mid:=932540153) (hi:=932541736) (u:=3491) (v:=1583) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195448320=932546770 :=
  positive_midpoint (a:=21195325440) (b:=21195448320) (c:=21195571200) (lo:=932541736) (mid:=932546770) (hi:=932551937) (u:=5034) (v:=5167) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195816960=932562357 :=
  positive_midpoint (a:=21195571200) (b:=21195816960) (c:=21195939840) (lo:=932551937) (mid:=932562357) (hi:=932567546) (u:=10420) (v:=5189) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195694080=932557139 :=
  positive_midpoint (a:=21195571200) (b:=21195694080) (c:=21195816960) (lo:=932551937) (mid:=932557139) (hi:=932562357) (u:=5202) (v:=5218) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21195826118=932562743 :=
  positive_midpoint (a:=21195816960) (b:=21195826118) (c:=21195939840) (lo:=932562357) (mid:=932562743) (hi:=932567546) (u:=386) (v:=4803) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197660160=932639749 :=
  positive_midpoint (a:=21195939840) (b:=21197660160) (c:=21199257600) (lo:=932567546) (mid:=932639749) (hi:=932706789) (u:=72203) (v:=67040) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196800000=932603618 :=
  positive_midpoint (a:=21195939840) (b:=21196800000) (c:=21197660160) (lo:=932567546) (mid:=932603618) (hi:=932639749) (u:=36072) (v:=36131) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196308480=932583072 :=
  positive_midpoint (a:=21195939840) (b:=21196308480) (c:=21196800000) (lo:=932567546) (mid:=932583072) (hi:=932603618) (u:=15526) (v:=20546) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196185600=932577929 :=
  positive_midpoint (a:=21195939840) (b:=21196185600) (c:=21196308480) (lo:=932567546) (mid:=932577929) (hi:=932583072) (u:=10383) (v:=5143) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196062720=932572803 :=
  positive_midpoint (a:=21195939840) (b:=21196062720) (c:=21196185600) (lo:=932567546) (mid:=932572803) (hi:=932577929) (u:=5257) (v:=5126) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196275391=932581674 :=
  positive_midpoint (a:=21196185600) (b:=21196275391) (c:=21196308480) (lo:=932577929) (mid:=932581674) (hi:=932583072) (u:=3745) (v:=1398) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196554240=932593299 :=
  positive_midpoint (a:=21196308480) (b:=21196554240) (c:=21196800000) (lo:=932583072) (mid:=932593299) (hi:=932603618) (u:=10227) (v:=10319) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196431360=932588228 :=
  positive_midpoint (a:=21196308480) (b:=21196431360) (c:=21196554240) (lo:=932583072) (mid:=932588228) (hi:=932593299) (u:=5156) (v:=5071) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196677120=932598566 :=
  positive_midpoint (a:=21196554240) (b:=21196677120) (c:=21196800000) (lo:=932593299) (mid:=932598566) (hi:=932603618) (u:=5267) (v:=5052) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197168640=932619064 :=
  positive_midpoint (a:=21196800000) (b:=21197168640) (c:=21197660160) (lo:=932603618) (mid:=932619064) (hi:=932639749) (u:=15446) (v:=20685) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196922880=932608822 :=
  positive_midpoint (a:=21196800000) (b:=21196922880) (c:=21197168640) (lo:=932603618) (mid:=932608822) (hi:=932619064) (u:=5204) (v:=10242) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21196814543=932604236 :=
  positive_midpoint (a:=21196800000) (b:=21196814543) (c:=21196922880) (lo:=932603618) (mid:=932604236) (hi:=932608822) (u:=618) (v:=4586) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197045760=932613909 :=
  positive_midpoint (a:=21196922880) (b:=21197045760) (c:=21197168640) (lo:=932608822) (mid:=932613909) (hi:=932619064) (u:=5087) (v:=5155) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197414400=932629516 :=
  positive_midpoint (a:=21197168640) (b:=21197414400) (c:=21197660160) (lo:=932619064) (mid:=932629516) (hi:=932639749) (u:=10452) (v:=10233) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197291520=932624292 :=
  positive_midpoint (a:=21197168640) (b:=21197291520) (c:=21197414400) (lo:=932619064) (mid:=932624292) (hi:=932629516) (u:=5228) (v:=5224) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197537280=932634664 :=
  positive_midpoint (a:=21197414400) (b:=21197537280) (c:=21197660160) (lo:=932629516) (mid:=932634664) (hi:=932639749) (u:=5148) (v:=5085) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198520320=932675762 :=
  positive_midpoint (a:=21197660160) (b:=21198520320) (c:=21199257600) (lo:=932639749) (mid:=932675762) (hi:=932706789) (u:=36013) (v:=31027) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198028800=932655097 :=
  positive_midpoint (a:=21197660160) (b:=21198028800) (c:=21198520320) (lo:=932639749) (mid:=932655097) (hi:=932675762) (u:=15348) (v:=20665) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197783040=932644886 :=
  positive_midpoint (a:=21197660160) (b:=21197783040) (c:=21198028800) (lo:=932639749) (mid:=932644886) (hi:=932655097) (u:=5137) (v:=10211) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197713191=932641984 :=
  positive_midpoint (a:=21197660160) (b:=21197713191) (c:=21197783040) (lo:=932639749) (mid:=932641984) (hi:=932644886) (u:=2235) (v:=2902) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21197905920=932650012 :=
  positive_midpoint (a:=21197783040) (b:=21197905920) (c:=21198028800) (lo:=932644886) (mid:=932650012) (hi:=932655097) (u:=5126) (v:=5085) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198274560=932665443 :=
  positive_midpoint (a:=21198028800) (b:=21198274560) (c:=21198520320) (lo:=932655097) (mid:=932665443) (hi:=932675762) (u:=10346) (v:=10319) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198151680=932660308 :=
  positive_midpoint (a:=21198028800) (b:=21198151680) (c:=21198274560) (lo:=932655097) (mid:=932660308) (hi:=932665443) (u:=5211) (v:=5135) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198397440=932670607 :=
  positive_midpoint (a:=21198274560) (b:=21198397440) (c:=21198520320) (lo:=932665443) (mid:=932670607) (hi:=932675762) (u:=5164) (v:=5155) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198971426=932694799 :=
  positive_midpoint (a:=21198520320) (b:=21198971426) (c:=21199257600) (lo:=932675762) (mid:=932694799) (hi:=932706789) (u:=19037) (v:=11990) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198766080=932686113 :=
  positive_midpoint (a:=21198520320) (b:=21198766080) (c:=21198971426) (lo:=932675762) (mid:=932686113) (hi:=932694799) (u:=10351) (v:=8686) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198643200=932680944 :=
  positive_midpoint (a:=21198520320) (b:=21198643200) (c:=21198766080) (lo:=932675762) (mid:=932680944) (hi:=932686113) (u:=5182) (v:=5169) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21198888960=932691293 :=
  positive_midpoint (a:=21198766080) (b:=21198888960) (c:=21198971426) (lo:=932686113) (mid:=932691293) (hi:=932694799) (u:=5180) (v:=3506) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21199061306=932698545 :=
  positive_midpoint (a:=21198971426) (b:=21199061306) (c:=21199257600) (lo:=932694799) (mid:=932698545) (hi:=932706789) (u:=3746) (v:=8244) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21199011840=932696497 :=
  positive_midpoint (a:=21198971426) (b:=21199011840) (c:=21199061306) (lo:=932694799) (mid:=932696497) (hi:=932698545) (u:=1698) (v:=2048) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21199134720=932701643 :=
  positive_midpoint (a:=21199061306) (b:=21199134720) (c:=21199257600) (lo:=932698545) (mid:=932701643) (hi:=932706789) (u:=3098) (v:=5146) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank471853FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21193041053:ℕ).primeCounting=932445982 := c259 h0 h1
theorem rank471847FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21193310543:ℕ).primeCounting=932457319 := c262 h0 h1
theorem rank471841FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21193580040:ℕ).primeCounting=932468646 := c265 h0 h1
theorem rank471817FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21194658098:ℕ).primeCounting=932513937 := c275 h0 h1
theorem rank471803FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21195287015:ℕ).primeCounting=932540153 := c281 h0 h1
theorem rank471791FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21195826117:ℕ).primeCounting=932562743 := c287 h0 h1
theorem rank471781FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21196275390:ℕ).primeCounting=932581674 := c291 h0 h1
theorem rank471769FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21196814542:ℕ).primeCounting=932604236 := c297 h0 h1
theorem rank471749FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21197713190:ℕ).primeCounting=932641984 := c305 h0 h1
theorem rank471721FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21198971425:ℕ).primeCounting=932694799 := c316 h0 h1
theorem rank471719FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21199061305:ℕ).primeCounting=932698545 := c318 h0 h1
end ConfirmedCensus21166940160To21670256640
