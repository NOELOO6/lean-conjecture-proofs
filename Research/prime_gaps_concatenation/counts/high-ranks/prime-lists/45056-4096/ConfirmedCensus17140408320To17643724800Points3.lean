module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c224 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160929280=762135061 :=
  positive_midpoint (a:=17158279986) (b:=17160929280) (c:=17164001280) (lo:=762022408) (mid:=762135061) (hi:=762265446) (u:=112653) (v:=130385) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159634363=762080011 :=
  positive_midpoint (a:=17158279986) (b:=17159634363) (c:=17160929280) (lo:=762022408) (mid:=762080011) (hi:=762135061) (u:=57603) (v:=55050) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159086080=762056665 :=
  positive_midpoint (a:=17158279986) (b:=17159086080) (c:=17159634363) (lo:=762022408) (mid:=762056665) (hi:=762080011) (u:=34257) (v:=23346) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158717440=762041030 :=
  positive_midpoint (a:=17158279986) (b:=17158717440) (c:=17159086080) (lo:=762022408) (mid:=762041030) (hi:=762056665) (u:=18622) (v:=15635) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158471680=762030664 :=
  positive_midpoint (a:=17158279986) (b:=17158471680) (c:=17158717440) (lo:=762022408) (mid:=762030664) (hi:=762041030) (u:=8256) (v:=10366) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158348800=762025359 :=
  positive_midpoint (a:=17158279986) (b:=17158348800) (c:=17158471680) (lo:=762022408) (mid:=762025359) (hi:=762030664) (u:=2951) (v:=5305) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158594560=762035829 :=
  positive_midpoint (a:=17158471680) (b:=17158594560) (c:=17158717440) (lo:=762030664) (mid:=762035829) (hi:=762041030) (u:=5165) (v:=5201) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158840320=762046260 :=
  positive_midpoint (a:=17158717440) (b:=17158840320) (c:=17159086080) (lo:=762041030) (mid:=762046260) (hi:=762056665) (u:=5230) (v:=10405) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158751049=762042426 :=
  positive_midpoint (a:=17158717440) (b:=17158751049) (c:=17158840320) (lo:=762041030) (mid:=762042426) (hi:=762046260) (u:=1396) (v:=3834) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158963200=762051457 :=
  positive_midpoint (a:=17158840320) (b:=17158963200) (c:=17159086080) (lo:=762046260) (mid:=762051457) (hi:=762056665) (u:=5197) (v:=5208) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159339915=762067353 :=
  positive_midpoint (a:=17159086080) (b:=17159339915) (c:=17159634363) (lo:=762056665) (mid:=762067353) (hi:=762080011) (u:=10688) (v:=12658) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159208960=762061840 :=
  positive_midpoint (a:=17159086080) (b:=17159208960) (c:=17159339915) (lo:=762056665) (mid:=762061840) (hi:=762067353) (u:=5175) (v:=5513) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159104364=762057415 :=
  positive_midpoint (a:=17159086080) (b:=17159104364) (c:=17159208960) (lo:=762056665) (mid:=762057415) (hi:=762061840) (u:=750) (v:=4425) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159331840=762067002 :=
  positive_midpoint (a:=17159208960) (b:=17159331840) (c:=17159339915) (lo:=762061840) (mid:=762067002) (hi:=762067353) (u:=5162) (v:=351) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159516583=762074887 :=
  positive_midpoint (a:=17159339915) (b:=17159516583) (c:=17159634363) (lo:=762067353) (mid:=762074887) (hi:=762080011) (u:=7534) (v:=5124) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159454720=762072276 :=
  positive_midpoint (a:=17159339915) (b:=17159454720) (c:=17159516583) (lo:=762067353) (mid:=762072276) (hi:=762074887) (u:=4923) (v:=2611) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159577600=762077554 :=
  positive_midpoint (a:=17159516583) (b:=17159577600) (c:=17159634363) (lo:=762074887) (mid:=762077554) (hi:=762080011) (u:=2667) (v:=2457) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160399975=762112530 :=
  positive_midpoint (a:=17159634363) (b:=17160399975) (c:=17160929280) (lo:=762080011) (mid:=762112530) (hi:=762135061) (u:=32519) (v:=22531) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159946240=762093263 :=
  positive_midpoint (a:=17159634363) (b:=17159946240) (c:=17160399975) (lo:=762080011) (mid:=762093263) (hi:=762112530) (u:=13252) (v:=19267) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159700480=762082827 :=
  positive_midpoint (a:=17159634363) (b:=17159700480) (c:=17159946240) (lo:=762080011) (mid:=762082827) (hi:=762093263) (u:=2816) (v:=10436) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159693254=762082519 :=
  positive_midpoint (a:=17159634363) (b:=17159693254) (c:=17159700480) (lo:=762080011) (mid:=762082519) (hi:=762082827) (u:=2508) (v:=308) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17159823360=762088048 :=
  positive_midpoint (a:=17159700480) (b:=17159823360) (c:=17159946240) (lo:=762082827) (mid:=762088048) (hi:=762093263) (u:=5221) (v:=5215) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160192000=762103697 :=
  positive_midpoint (a:=17159946240) (b:=17160192000) (c:=17160399975) (lo:=762093263) (mid:=762103697) (hi:=762112530) (u:=10434) (v:=8833) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160069120=762098474 :=
  positive_midpoint (a:=17159946240) (b:=17160069120) (c:=17160192000) (lo:=762093263) (mid:=762098474) (hi:=762103697) (u:=5211) (v:=5223) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160314880=762108898 :=
  positive_midpoint (a:=17160192000) (b:=17160314880) (c:=17160399975) (lo:=762103697) (mid:=762108898) (hi:=762112530) (u:=5201) (v:=3632) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160683520=762124611 :=
  positive_midpoint (a:=17160399975) (b:=17160683520) (c:=17160929280) (lo:=762112530) (mid:=762124611) (hi:=762135061) (u:=12081) (v:=10450) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160560640=762119365 :=
  positive_midpoint (a:=17160399975) (b:=17160560640) (c:=17160683520) (lo:=762112530) (mid:=762119365) (hi:=762124611) (u:=6835) (v:=5246) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160437760=762114200 :=
  positive_midpoint (a:=17160399975) (b:=17160437760) (c:=17160560640) (lo:=762112530) (mid:=762114200) (hi:=762119365) (u:=1670) (v:=5165) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160576665=762120083 :=
  positive_midpoint (a:=17160560640) (b:=17160576665) (c:=17160683520) (lo:=762119365) (mid:=762120083) (hi:=762124611) (u:=718) (v:=4528) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160806400=762129828 :=
  positive_midpoint (a:=17160683520) (b:=17160806400) (c:=17160929280) (lo:=762124611) (mid:=762129828) (hi:=762135061) (u:=5217) (v:=5233) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160694459=762125076 :=
  positive_midpoint (a:=17160683520) (b:=17160694459) (c:=17160806400) (lo:=762124611) (mid:=762125076) (hi:=762129828) (u:=465) (v:=4752) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160871155=762132576 :=
  positive_midpoint (a:=17160806400) (b:=17160871155) (c:=17160929280) (lo:=762129828) (mid:=762132576) (hi:=762135061) (u:=2748) (v:=2485) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162403840=762197740 :=
  positive_midpoint (a:=17160929280) (b:=17162403840) (c:=17164001280) (lo:=762135061) (mid:=762197740) (hi:=762265446) (u:=62679) (v:=67706) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161754687=762170272 :=
  positive_midpoint (a:=17160929280) (b:=17161754687) (c:=17162403840) (lo:=762135061) (mid:=762170272) (hi:=762197740) (u:=35211) (v:=27468) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161297920=762150859 :=
  positive_midpoint (a:=17160929280) (b:=17161297920) (c:=17161754687) (lo:=762135061) (mid:=762150859) (hi:=762170272) (u:=15798) (v:=19413) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161052160=762140380 :=
  positive_midpoint (a:=17160929280) (b:=17161052160) (c:=17161297920) (lo:=762135061) (mid:=762140380) (hi:=762150859) (u:=5319) (v:=10479) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17160930054=762135102 :=
  positive_midpoint (a:=17160929280) (b:=17160930054) (c:=17161052160) (lo:=762135061) (mid:=762135102) (hi:=762140380) (u:=41) (v:=5278) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161175040=762145635 :=
  positive_midpoint (a:=17161052160) (b:=17161175040) (c:=17161297920) (lo:=762140380) (mid:=762145635) (hi:=762150859) (u:=5255) (v:=5224) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161543680=762161341 :=
  positive_midpoint (a:=17161297920) (b:=17161543680) (c:=17161754687) (lo:=762150859) (mid:=762161341) (hi:=762170272) (u:=10482) (v:=8931) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161420800=762156089 :=
  positive_midpoint (a:=17161297920) (b:=17161420800) (c:=17161543680) (lo:=762150859) (mid:=762156089) (hi:=762161341) (u:=5230) (v:=5252) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161666560=762166535 :=
  positive_midpoint (a:=17161543680) (b:=17161666560) (c:=17161754687) (lo:=762161341) (mid:=762166535) (hi:=762170272) (u:=5194) (v:=3737) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162035200=762182080 :=
  positive_midpoint (a:=17161754687) (b:=17162035200) (c:=17162403840) (lo:=762170272) (mid:=762182080) (hi:=762197740) (u:=11808) (v:=15660) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161813592=762172801 :=
  positive_midpoint (a:=17161754687) (b:=17161813592) (c:=17162035200) (lo:=762170272) (mid:=762172801) (hi:=762182080) (u:=2529) (v:=9279) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161789440=762171780 :=
  positive_midpoint (a:=17161754687) (b:=17161789440) (c:=17161813592) (lo:=762170272) (mid:=762171780) (hi:=762172801) (u:=1508) (v:=1021) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17161912320=762176946 :=
  positive_midpoint (a:=17161813592) (b:=17161912320) (c:=17162035200) (lo:=762172801) (mid:=762176946) (hi:=762182080) (u:=4145) (v:=5134) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162167033=762187727 :=
  positive_midpoint (a:=17162035200) (b:=17162167033) (c:=17162403840) (lo:=762182080) (mid:=762187727) (hi:=762197740) (u:=5647) (v:=10013) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162158080=762187365 :=
  positive_midpoint (a:=17162035200) (b:=17162158080) (c:=17162167033) (lo:=762182080) (mid:=762187365) (hi:=762187727) (u:=5285) (v:=362) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162280960=762192514 :=
  positive_midpoint (a:=17162167033) (b:=17162280960) (c:=17162403840) (lo:=762187727) (mid:=762192514) (hi:=762197740) (u:=4787) (v:=5226) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163168527=762230127 :=
  positive_midpoint (a:=17162403840) (b:=17163168527) (c:=17164001280) (lo:=762197740) (mid:=762230127) (hi:=762265446) (u:=32387) (v:=35319) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162895360=762218534 :=
  positive_midpoint (a:=17162403840) (b:=17162895360) (c:=17163168527) (lo:=762197740) (mid:=762218534) (hi:=762230127) (u:=20794) (v:=11593) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162649600=762208074 :=
  positive_midpoint (a:=17162403840) (b:=17162649600) (c:=17162895360) (lo:=762197740) (mid:=762208074) (hi:=762218534) (u:=10334) (v:=10460) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162526720=762202947 :=
  positive_midpoint (a:=17162403840) (b:=17162526720) (c:=17162649600) (lo:=762197740) (mid:=762202947) (hi:=762208074) (u:=5207) (v:=5127) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162772480=762213313 :=
  positive_midpoint (a:=17162649600) (b:=17162772480) (c:=17162895360) (lo:=762208074) (mid:=762213313) (hi:=762218534) (u:=5239) (v:=5221) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163018240=762223686 :=
  positive_midpoint (a:=17162895360) (b:=17163018240) (c:=17163168527) (lo:=762218534) (mid:=762223686) (hi:=762230127) (u:=5152) (v:=6441) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17162991785=762222608 :=
  positive_midpoint (a:=17162895360) (b:=17162991785) (c:=17163018240) (lo:=762218534) (mid:=762222608) (hi:=762223686) (u:=4074) (v:=1078) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163141120=762228972 :=
  positive_midpoint (a:=17163018240) (b:=17163141120) (c:=17163168527) (lo:=762223686) (mid:=762228972) (hi:=762230127) (u:=5286) (v:=1155) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163632640=762249760 :=
  positive_midpoint (a:=17163168527) (b:=17163632640) (c:=17164001280) (lo:=762230127) (mid:=762249760) (hi:=762265446) (u:=19633) (v:=15686) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163386880=762239337 :=
  positive_midpoint (a:=17163168527) (b:=17163386880) (c:=17163632640) (lo:=762230127) (mid:=762239337) (hi:=762249760) (u:=9210) (v:=10423) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163264000=762234146 :=
  positive_midpoint (a:=17163168527) (b:=17163264000) (c:=17163386880) (lo:=762230127) (mid:=762234146) (hi:=762239337) (u:=4019) (v:=5191) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163509760=762244598 :=
  positive_midpoint (a:=17163386880) (b:=17163509760) (c:=17163632640) (lo:=762239337) (mid:=762244598) (hi:=762249760) (u:=5261) (v:=5162) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163757696=762255088 :=
  positive_midpoint (a:=17163632640) (b:=17163757696) (c:=17164001280) (lo:=762249760) (mid:=762255088) (hi:=762265446) (u:=5328) (v:=10358) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163755520=762254986 :=
  positive_midpoint (a:=17163632640) (b:=17163755520) (c:=17163757696) (lo:=762249760) (mid:=762254986) (hi:=762255088) (u:=5226) (v:=102) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17163878400=762260267 :=
  positive_midpoint (a:=17163757696) (b:=17163878400) (c:=17164001280) (lo:=762255088) (mid:=762260267) (hi:=762265446) (u:=5179) (v:=5179) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank582809FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17158279985:ℕ).primeCounting=762022408 := c192 h0 h1
theorem rank582793FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17158751048:ℕ).primeCounting=762042426 := c197 h0 h1
theorem rank582781FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17159104363:ℕ).primeCounting=762057415 := c201 h0 h1
theorem rank582773FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17159339914:ℕ).primeCounting=762067353 := c204 h0 h1
theorem rank582767FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17159516582:ℕ).primeCounting=762074887 := c206 h0 h1
theorem rank582763FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17159634362:ℕ).primeCounting=762080011 := c208 h0 h1
theorem rank582761FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17159693253:ℕ).primeCounting=762082519 := c209 h0 h1
theorem rank582737FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17160399974:ℕ).primeCounting=762112530 := c216 h0 h1
theorem rank582731FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17160576664:ℕ).primeCounting=762120083 := c219 h0 h1
theorem rank582727FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17160694458:ℕ).primeCounting=762125076 := c221 h0 h1
theorem rank582721FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17160871154:ℕ).primeCounting=762132576 := c223 h0 h1
theorem rank582719FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17160930053:ℕ).primeCounting=762135102 := c225 h0 h1
theorem rank582691FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17161754686:ℕ).primeCounting=762170272 := c232 h0 h1
theorem rank582689FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17161813591:ℕ).primeCounting=762172801 := c234 h0 h1
theorem rank582677FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17162167032:ℕ).primeCounting=762187727 := c238 h0 h1
theorem rank582649FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17162991784:ℕ).primeCounting=762222608 := c245 h0 h1
theorem rank582643FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17163168526:ℕ).primeCounting=762230127 := c248 h0 h1
theorem rank582623FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17163757695:ℕ).primeCounting=762255088 := c254 h0 h1
end ConfirmedCensus17140408320To17643724800
