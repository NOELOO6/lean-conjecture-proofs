module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c288 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632678400=568787355 :=
  positive_midpoint (a:=12629729280) (b:=12632678400) (c:=12635340289) (lo:=568660342) (mid:=568787355) (hi:=568901754) (u:=127013) (v:=114399) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631414075=568732922 :=
  positive_midpoint (a:=12629729280) (b:=12631414075) (c:=12632678400) (lo:=568660342) (mid:=568732922) (hi:=568787355) (u:=72580) (v:=54433) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630589440=568697345 :=
  positive_midpoint (a:=12629729280) (b:=12630589440) (c:=12631414075) (lo:=568660342) (mid:=568697345) (hi:=568732922) (u:=37003) (v:=35577) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630097920=568676227 :=
  positive_midpoint (a:=12629729280) (b:=12630097920) (c:=12630589440) (lo:=568660342) (mid:=568676227) (hi:=568697345) (u:=15885) (v:=21118) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629882555=568666907 :=
  positive_midpoint (a:=12629729280) (b:=12629882555) (c:=12630097920) (lo:=568660342) (mid:=568666907) (hi:=568676227) (u:=6565) (v:=9320) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629852160=568665612 :=
  positive_midpoint (a:=12629729280) (b:=12629852160) (c:=12629882555) (lo:=568660342) (mid:=568665612) (hi:=568666907) (u:=5270) (v:=1295) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629975040=568670882 :=
  positive_midpoint (a:=12629882555) (b:=12629975040) (c:=12630097920) (lo:=568666907) (mid:=568670882) (hi:=568676227) (u:=3975) (v:=5345) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630343680=568686768 :=
  positive_midpoint (a:=12630097920) (b:=12630343680) (c:=12630589440) (lo:=568676227) (mid:=568686768) (hi:=568697345) (u:=10541) (v:=10577) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630220800=568681457 :=
  positive_midpoint (a:=12630097920) (b:=12630220800) (c:=12630343680) (lo:=568676227) (mid:=568681457) (hi:=568686768) (u:=5230) (v:=5311) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630466560=568692087 :=
  positive_midpoint (a:=12630343680) (b:=12630466560) (c:=12630589440) (lo:=568686768) (mid:=568692087) (hi:=568697345) (u:=5319) (v:=5258) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631063069=568717853 :=
  positive_midpoint (a:=12630589440) (b:=12631063069) (c:=12631414075) (lo:=568697345) (mid:=568717853) (hi:=568732922) (u:=20508) (v:=15069) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630835200=568708010 :=
  positive_midpoint (a:=12630589440) (b:=12630835200) (c:=12631063069) (lo:=568697345) (mid:=568708010) (hi:=568717853) (u:=10665) (v:=9843) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630712320=568702719 :=
  positive_midpoint (a:=12630589440) (b:=12630712320) (c:=12630835200) (lo:=568697345) (mid:=568702719) (hi:=568708010) (u:=5374) (v:=5291) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12630958080=568713300 :=
  positive_midpoint (a:=12630835200) (b:=12630958080) (c:=12631063069) (lo:=568708010) (mid:=568713300) (hi:=568717853) (u:=5290) (v:=4553) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631203840=568723959 :=
  positive_midpoint (a:=12631063069) (b:=12631203840) (c:=12631414075) (lo:=568717853) (mid:=568723959) (hi:=568732922) (u:=6106) (v:=8963) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631080960=568718633 :=
  positive_midpoint (a:=12631063069) (b:=12631080960) (c:=12631203840) (lo:=568717853) (mid:=568718633) (hi:=568723959) (u:=780) (v:=5326) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631326720=568729185 :=
  positive_midpoint (a:=12631203840) (b:=12631326720) (c:=12631414075) (lo:=568723959) (mid:=568729185) (hi:=568732922) (u:=5226) (v:=3737) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632064000=568760904 :=
  positive_midpoint (a:=12631414075) (b:=12632064000) (c:=12632678400) (lo:=568732922) (mid:=568760904) (hi:=568787355) (u:=27982) (v:=26451) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631695360=568744993 :=
  positive_midpoint (a:=12631414075) (b:=12631695360) (c:=12632064000) (lo:=568732922) (mid:=568744993) (hi:=568760904) (u:=12071) (v:=15911) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631572480=568739696 :=
  positive_midpoint (a:=12631414075) (b:=12631572480) (c:=12631695360) (lo:=568732922) (mid:=568739696) (hi:=568744993) (u:=6774) (v:=5297) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631449600=568734495 :=
  positive_midpoint (a:=12631414075) (b:=12631449600) (c:=12631572480) (lo:=568732922) (mid:=568734495) (hi:=568739696) (u:=1573) (v:=5201) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631637452=568742523 :=
  positive_midpoint (a:=12631572480) (b:=12631637452) (c:=12631695360) (lo:=568739696) (mid:=568742523) (hi:=568744993) (u:=2827) (v:=2470) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631818240=568750306 :=
  positive_midpoint (a:=12631695360) (b:=12631818240) (c:=12632064000) (lo:=568744993) (mid:=568750306) (hi:=568760904) (u:=5313) (v:=10598) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631733188=568746647 :=
  positive_midpoint (a:=12631695360) (b:=12631733188) (c:=12631818240) (lo:=568744993) (mid:=568746647) (hi:=568750306) (u:=1654) (v:=3659) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12631941120=568755576 :=
  positive_midpoint (a:=12631818240) (b:=12631941120) (c:=12632064000) (lo:=568750306) (mid:=568755576) (hi:=568760904) (u:=5270) (v:=5328) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632309760=568771530 :=
  positive_midpoint (a:=12632064000) (b:=12632309760) (c:=12632678400) (lo:=568760904) (mid:=568771530) (hi:=568787355) (u:=10626) (v:=15825) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632186880=568766237 :=
  positive_midpoint (a:=12632064000) (b:=12632186880) (c:=12632309760) (lo:=568760904) (mid:=568766237) (hi:=568771530) (u:=5333) (v:=5293) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632179974=568765906 :=
  positive_midpoint (a:=12632064000) (b:=12632179974) (c:=12632186880) (lo:=568760904) (mid:=568765906) (hi:=568766237) (u:=5002) (v:=331) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632211888=568767292 :=
  positive_midpoint (a:=12632186880) (b:=12632211888) (c:=12632309760) (lo:=568766237) (mid:=568767292) (hi:=568771530) (u:=1055) (v:=4238) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632555520=568782110 :=
  positive_midpoint (a:=12632309760) (b:=12632555520) (c:=12632678400) (lo:=568771530) (mid:=568782110) (hi:=568787355) (u:=10580) (v:=5245) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632432640=568776785 :=
  positive_midpoint (a:=12632309760) (b:=12632432640) (c:=12632555520) (lo:=568771530) (mid:=568776785) (hi:=568782110) (u:=5255) (v:=5325) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632658708=568786520 :=
  positive_midpoint (a:=12632555520) (b:=12632658708) (c:=12632678400) (lo:=568782110) (mid:=568786520) (hi:=568787355) (u:=4410) (v:=835) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633935509=568841441 :=
  positive_midpoint (a:=12632678400) (b:=12633935509) (c:=12635340289) (lo:=568787355) (mid:=568841441) (hi:=568901754) (u:=54086) (v:=60313) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633265156=568812481 :=
  positive_midpoint (a:=12632678400) (b:=12633265156) (c:=12633935509) (lo:=568787355) (mid:=568812481) (hi:=568841441) (u:=25126) (v:=28960) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633073640=568804274 :=
  positive_midpoint (a:=12632678400) (b:=12633073640) (c:=12633265156) (lo:=568787355) (mid:=568804274) (hi:=568812481) (u:=16919) (v:=8207) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632924160=568797900 :=
  positive_midpoint (a:=12632678400) (b:=12632924160) (c:=12633073640) (lo:=568787355) (mid:=568797900) (hi:=568804274) (u:=10545) (v:=6374) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12632801280=568792629 :=
  positive_midpoint (a:=12632678400) (b:=12632801280) (c:=12632924160) (lo:=568787355) (mid:=568792629) (hi:=568797900) (u:=5274) (v:=5271) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633047040=568803130 :=
  positive_midpoint (a:=12632924160) (b:=12633047040) (c:=12633073640) (lo:=568797900) (mid:=568803130) (hi:=568804274) (u:=5230) (v:=1144) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633169920=568808432 :=
  positive_midpoint (a:=12633073640) (b:=12633169920) (c:=12633265156) (lo:=568804274) (mid:=568808432) (hi:=568812481) (u:=4158) (v:=4049) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633137478=568807032 :=
  positive_midpoint (a:=12633073640) (b:=12633137478) (c:=12633169920) (lo:=568804274) (mid:=568807032) (hi:=568808432) (u:=2758) (v:=1400) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633233237=568811147 :=
  positive_midpoint (a:=12633169920) (b:=12633233237) (c:=12633265156) (lo:=568808432) (mid:=568811147) (hi:=568812481) (u:=2715) (v:=1334) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633552442=568824921 :=
  positive_midpoint (a:=12633265156) (b:=12633552442) (c:=12633935509) (lo:=568812481) (mid:=568824921) (hi:=568841441) (u:=12440) (v:=16520) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633415680=568818962 :=
  positive_midpoint (a:=12633265156) (b:=12633415680) (c:=12633552442) (lo:=568812481) (mid:=568818962) (hi:=568824921) (u:=6481) (v:=5959) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633292800=568813679 :=
  positive_midpoint (a:=12633265156) (b:=12633292800) (c:=12633415680) (lo:=568812481) (mid:=568813679) (hi:=568818962) (u:=1198) (v:=5283) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633538560=568824343 :=
  positive_midpoint (a:=12633415680) (b:=12633538560) (c:=12633552442) (lo:=568818962) (mid:=568824343) (hi:=568824921) (u:=5381) (v:=578) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633784320=568834947 :=
  positive_midpoint (a:=12633552442) (b:=12633784320) (c:=12633935509) (lo:=568824921) (mid:=568834947) (hi:=568841441) (u:=10026) (v:=6494) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633661440=568829648 :=
  positive_midpoint (a:=12633552442) (b:=12633661440) (c:=12633784320) (lo:=568824921) (mid:=568829648) (hi:=568834947) (u:=4727) (v:=5299) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12633907200=568840227 :=
  positive_midpoint (a:=12633784320) (b:=12633907200) (c:=12633935509) (lo:=568834947) (mid:=568840227) (hi:=568841441) (u:=5280) (v:=1214) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634669787=568873018 :=
  positive_midpoint (a:=12633935509) (b:=12634669787) (c:=12635340289) (lo:=568841441) (mid:=568873018) (hi:=568901754) (u:=31577) (v:=28736) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634398720=568861315 :=
  positive_midpoint (a:=12633935509) (b:=12634398720) (c:=12634669787) (lo:=568841441) (mid:=568861315) (hi:=568873018) (u:=19874) (v:=11703) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634152960=568850769 :=
  positive_midpoint (a:=12633935509) (b:=12634152960) (c:=12634398720) (lo:=568841441) (mid:=568850769) (hi:=568861315) (u:=9328) (v:=10546) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634030080=568845480 :=
  positive_midpoint (a:=12633935509) (b:=12634030080) (c:=12634152960) (lo:=568841441) (mid:=568845480) (hi:=568850769) (u:=4039) (v:=5289) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634275840=568856054 :=
  positive_midpoint (a:=12634152960) (b:=12634275840) (c:=12634398720) (lo:=568850769) (mid:=568856054) (hi:=568861315) (u:=5285) (v:=5261) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634521600=568866604 :=
  positive_midpoint (a:=12634398720) (b:=12634521600) (c:=12634669787) (lo:=568861315) (mid:=568866604) (hi:=568873018) (u:=5289) (v:=6414) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634414376=568862007 :=
  positive_midpoint (a:=12634398720) (b:=12634414376) (c:=12634521600) (lo:=568861315) (mid:=568862007) (hi:=568866604) (u:=692) (v:=4597) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634644480=568871914 :=
  positive_midpoint (a:=12634521600) (b:=12634644480) (c:=12634669787) (lo:=568866604) (mid:=568871914) (hi:=568873018) (u:=5310) (v:=1104) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12635084851=568890845 :=
  positive_midpoint (a:=12634669787) (b:=12635084851) (c:=12635340289) (lo:=568873018) (mid:=568890845) (hi:=568901754) (u:=17827) (v:=10909) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634890240=568882374 :=
  positive_midpoint (a:=12634669787) (b:=12634890240) (c:=12635084851) (lo:=568873018) (mid:=568882374) (hi:=568890845) (u:=9356) (v:=8471) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12634767360=568877137 :=
  positive_midpoint (a:=12634669787) (b:=12634767360) (c:=12634890240) (lo:=568873018) (mid:=568877137) (hi:=568882374) (u:=4119) (v:=5237) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12635013120=568887689 :=
  positive_midpoint (a:=12634890240) (b:=12635013120) (c:=12635084851) (lo:=568882374) (mid:=568887689) (hi:=568890845) (u:=5315) (v:=3156) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12635148710=568893587 :=
  positive_midpoint (a:=12635084851) (b:=12635148710) (c:=12635340289) (lo:=568890845) (mid:=568893587) (hi:=568901754) (u:=2742) (v:=8167) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12635136000=568893053 :=
  positive_midpoint (a:=12635084851) (b:=12635136000) (c:=12635148710) (lo:=568890845) (mid:=568893053) (hi:=568893587) (u:=2208) (v:=534) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12635258880=568898258 :=
  positive_midpoint (a:=12635148710) (b:=12635258880) (c:=12635340289) (lo:=568893587) (mid:=568898258) (hi:=568901754) (u:=4671) (v:=3496) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank791773FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629882554:ℕ).primeCounting=568666907 := c258 h0 h1
theorem rank791699FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12631063068:ℕ).primeCounting=568717853 := c268 h0 h1
theorem rank791677FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12631414074:ℕ).primeCounting=568732922 := c272 h0 h1
theorem rank791663FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12631637451:ℕ).primeCounting=568742523 := c275 h0 h1
theorem rank791657FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12631733187:ℕ).primeCounting=568746647 := c277 h0 h1
theorem rank791629FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12632179973:ℕ).primeCounting=568765906 := c281 h0 h1
theorem rank791627FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12632211887:ℕ).primeCounting=568767292 := c283 h0 h1
theorem rank791599FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12632658707:ℕ).primeCounting=568786520 := c287 h0 h1
theorem rank791573FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633073639:ℕ).primeCounting=568804274 := c292 h0 h1
theorem rank791569FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633137477:ℕ).primeCounting=568807032 := c293 h0 h1
theorem rank791563FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633233236:ℕ).primeCounting=568811147 := c295 h0 h1
theorem rank791561FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633265155:ℕ).primeCounting=568812481 := c296 h0 h1
theorem rank791543FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633552441:ℕ).primeCounting=568824921 := c300 h0 h1
theorem rank791519FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12633935508:ℕ).primeCounting=568841441 := c304 h0 h1
theorem rank791489FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12634414375:ℕ).primeCounting=568862007 := c309 h0 h1
theorem rank791473FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12634669786:ℕ).primeCounting=568873018 := c312 h0 h1
theorem rank791447FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12635084850:ℕ).primeCounting=568890845 := c316 h0 h1
theorem rank791443FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12635148709:ℕ).primeCounting=568893587 := c318 h0 h1
end ConfirmedCensus12610560000To13113876480
