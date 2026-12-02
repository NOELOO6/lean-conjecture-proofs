module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Boundaries
import ConfirmedCensus27710054400To28213370880Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem c224 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735244800=1205981136 :=
  positive_midpoint (a:=27731558400) (b:=27735244800) (c:=27738685440) (lo:=1205827851) (mid:=1205981136) (hi:=1206124501) (u:=153285) (v:=143365) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733278720=1205899232 :=
  positive_midpoint (a:=27731558400) (b:=27733278720) (c:=27735244800) (lo:=1205827851) (mid:=1205899232) (hi:=1205981136) (u:=71381) (v:=81904) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732404483=1205863001 :=
  positive_midpoint (a:=27731558400) (b:=27732404483) (c:=27733278720) (lo:=1205827851) (mid:=1205863001) (hi:=1205899232) (u:=35150) (v:=36231) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732049920=1205848167 :=
  positive_midpoint (a:=27731558400) (b:=27732049920) (c:=27732404483) (lo:=1205827851) (mid:=1205848167) (hi:=1205863001) (u:=20316) (v:=14834) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731804160=1205837924 :=
  positive_midpoint (a:=27731558400) (b:=27731804160) (c:=27732049920) (lo:=1205827851) (mid:=1205837924) (hi:=1205848167) (u:=10073) (v:=10243) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731681280=1205832879 :=
  positive_midpoint (a:=27731558400) (b:=27731681280) (c:=27731804160) (lo:=1205827851) (mid:=1205832879) (hi:=1205837924) (u:=5028) (v:=5045) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731927040=1205843004 :=
  positive_midpoint (a:=27731804160) (b:=27731927040) (c:=27732049920) (lo:=1205837924) (mid:=1205843004) (hi:=1205848167) (u:=5080) (v:=5163) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732172800=1205853339 :=
  positive_midpoint (a:=27732049920) (b:=27732172800) (c:=27732404483) (lo:=1205848167) (mid:=1205853339) (hi:=1205863001) (u:=5172) (v:=9662) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732096852=1205850163 :=
  positive_midpoint (a:=27732049920) (b:=27732096852) (c:=27732172800) (lo:=1205848167) (mid:=1205850163) (hi:=1205853339) (u:=1996) (v:=3176) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732295680=1205858476 :=
  positive_midpoint (a:=27732172800) (b:=27732295680) (c:=27732404483) (lo:=1205853339) (mid:=1205858476) (hi:=1205863001) (u:=5137) (v:=4525) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732787200=1205878864 :=
  positive_midpoint (a:=27732404483) (b:=27732787200) (c:=27733278720) (lo:=1205863001) (mid:=1205878864) (hi:=1205899232) (u:=15863) (v:=20368) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732541440=1205868656 :=
  positive_midpoint (a:=27732404483) (b:=27732541440) (c:=27732787200) (lo:=1205863001) (mid:=1205868656) (hi:=1205878864) (u:=5655) (v:=10208) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732418560=1205863612 :=
  positive_midpoint (a:=27732404483) (b:=27732418560) (c:=27732541440) (lo:=1205863001) (mid:=1205863612) (hi:=1205868656) (u:=611) (v:=5044) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732664320=1205873815 :=
  positive_midpoint (a:=27732541440) (b:=27732664320) (c:=27732787200) (lo:=1205868656) (mid:=1205873815) (hi:=1205878864) (u:=5159) (v:=5049) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733032960=1205889066 :=
  positive_midpoint (a:=27732787200) (b:=27733032960) (c:=27733278720) (lo:=1205878864) (mid:=1205889066) (hi:=1205899232) (u:=10202) (v:=10166) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27732910080=1205884017 :=
  positive_midpoint (a:=27732787200) (b:=27732910080) (c:=27733032960) (lo:=1205878864) (mid:=1205884017) (hi:=1205889066) (u:=5153) (v:=5049) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733155840=1205894143 :=
  positive_midpoint (a:=27733032960) (b:=27733155840) (c:=27733278720) (lo:=1205889066) (mid:=1205894143) (hi:=1205899232) (u:=5077) (v:=5089) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734261760=1205940244 :=
  positive_midpoint (a:=27733278720) (b:=27734261760) (c:=27735244800) (lo:=1205899232) (mid:=1205940244) (hi:=1205981136) (u:=41012) (v:=40892) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733770240=1205919836 :=
  positive_midpoint (a:=27733278720) (b:=27733770240) (c:=27734261760) (lo:=1205899232) (mid:=1205919836) (hi:=1205940244) (u:=20604) (v:=20408) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733524480=1205909480 :=
  positive_midpoint (a:=27733278720) (b:=27733524480) (c:=27733770240) (lo:=1205899232) (mid:=1205909480) (hi:=1205919836) (u:=10248) (v:=10356) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733401600=1205904342 :=
  positive_midpoint (a:=27733278720) (b:=27733401600) (c:=27733524480) (lo:=1205899232) (mid:=1205904342) (hi:=1205909480) (u:=5110) (v:=5138) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733647360=1205914641 :=
  positive_midpoint (a:=27733524480) (b:=27733647360) (c:=27733770240) (lo:=1205909480) (mid:=1205914641) (hi:=1205919836) (u:=5161) (v:=5195) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734016000=1205930029 :=
  positive_midpoint (a:=27733770240) (b:=27734016000) (c:=27734261760) (lo:=1205919836) (mid:=1205930029) (hi:=1205940244) (u:=10193) (v:=10215) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27733893120=1205924987 :=
  positive_midpoint (a:=27733770240) (b:=27733893120) (c:=27734016000) (lo:=1205919836) (mid:=1205924987) (hi:=1205930029) (u:=5151) (v:=5042) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734138880=1205935142 :=
  positive_midpoint (a:=27734016000) (b:=27734138880) (c:=27734261760) (lo:=1205930029) (mid:=1205935142) (hi:=1205940244) (u:=5113) (v:=5102) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734753280=1205960804 :=
  positive_midpoint (a:=27734261760) (b:=27734753280) (c:=27735244800) (lo:=1205940244) (mid:=1205960804) (hi:=1205981136) (u:=20560) (v:=20332) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734507520=1205950502 :=
  positive_midpoint (a:=27734261760) (b:=27734507520) (c:=27734753280) (lo:=1205940244) (mid:=1205950502) (hi:=1205960804) (u:=10258) (v:=10302) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734384640=1205945377 :=
  positive_midpoint (a:=27734261760) (b:=27734384640) (c:=27734507520) (lo:=1205940244) (mid:=1205945377) (hi:=1205950502) (u:=5133) (v:=5125) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734630400=1205955615 :=
  positive_midpoint (a:=27734507520) (b:=27734630400) (c:=27734753280) (lo:=1205950502) (mid:=1205955615) (hi:=1205960804) (u:=5113) (v:=5189) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734999040=1205971021 :=
  positive_midpoint (a:=27734753280) (b:=27734999040) (c:=27735244800) (lo:=1205960804) (mid:=1205971021) (hi:=1205981136) (u:=10217) (v:=10115) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27734876160=1205965935 :=
  positive_midpoint (a:=27734753280) (b:=27734876160) (c:=27734999040) (lo:=1205960804) (mid:=1205965935) (hi:=1205971021) (u:=5131) (v:=5086) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735121920=1205976105 :=
  positive_midpoint (a:=27734999040) (b:=27735121920) (c:=27735244800) (lo:=1205971021) (mid:=1205976105) (hi:=1205981136) (u:=5084) (v:=5031) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736965120=1206052737 :=
  positive_midpoint (a:=27735244800) (b:=27736965120) (c:=27738685440) (lo:=1205981136) (mid:=1206052737) (hi:=1206124501) (u:=71601) (v:=71764) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736096589=1206016695 :=
  positive_midpoint (a:=27735244800) (b:=27736096589) (c:=27736965120) (lo:=1205981136) (mid:=1206016695) (hi:=1206052737) (u:=35559) (v:=36042) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735613440=1205996524 :=
  positive_midpoint (a:=27735244800) (b:=27735613440) (c:=27736096589) (lo:=1205981136) (mid:=1205996524) (hi:=1206016695) (u:=15388) (v:=20171) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735367680=1205986257 :=
  positive_midpoint (a:=27735244800) (b:=27735367680) (c:=27735613440) (lo:=1205981136) (mid:=1205986257) (hi:=1205996524) (u:=5121) (v:=10267) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735327319=1205984550 :=
  positive_midpoint (a:=27735244800) (b:=27735327319) (c:=27735367680) (lo:=1205981136) (mid:=1205984550) (hi:=1205986257) (u:=3414) (v:=1707) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735490560=1205991366 :=
  positive_midpoint (a:=27735367680) (b:=27735490560) (c:=27735613440) (lo:=1205986257) (mid:=1205991366) (hi:=1205996524) (u:=5109) (v:=5158) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735859200=1206006706 :=
  positive_midpoint (a:=27735613440) (b:=27735859200) (c:=27736096589) (lo:=1205996524) (mid:=1206006706) (hi:=1206016695) (u:=10182) (v:=9989) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735736320=1206001611 :=
  positive_midpoint (a:=27735613440) (b:=27735736320) (c:=27735859200) (lo:=1205996524) (mid:=1206001611) (hi:=1206006706) (u:=5087) (v:=5095) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27735982080=1206011835 :=
  positive_midpoint (a:=27735859200) (b:=27735982080) (c:=27736096589) (lo:=1206006706) (mid:=1206011835) (hi:=1206016695) (u:=5129) (v:=4860) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736473600=1206032346 :=
  positive_midpoint (a:=27736096589) (b:=27736473600) (c:=27736965120) (lo:=1206016695) (mid:=1206032346) (hi:=1206052737) (u:=15651) (v:=20391) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736227840=1206022099 :=
  positive_midpoint (a:=27736096589) (b:=27736227840) (c:=27736473600) (lo:=1206016695) (mid:=1206022099) (hi:=1206032346) (u:=5404) (v:=10247) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736104960=1206017051 :=
  positive_midpoint (a:=27736096589) (b:=27736104960) (c:=27736227840) (lo:=1206016695) (mid:=1206017051) (hi:=1206022099) (u:=356) (v:=5048) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736350720=1206027275 :=
  positive_midpoint (a:=27736227840) (b:=27736350720) (c:=27736473600) (lo:=1206022099) (mid:=1206027275) (hi:=1206032346) (u:=5176) (v:=5071) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736719360=1206042485 :=
  positive_midpoint (a:=27736473600) (b:=27736719360) (c:=27736965120) (lo:=1206032346) (mid:=1206042485) (hi:=1206052737) (u:=10139) (v:=10252) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736596480=1206037464 :=
  positive_midpoint (a:=27736473600) (b:=27736596480) (c:=27736719360) (lo:=1206032346) (mid:=1206037464) (hi:=1206042485) (u:=5118) (v:=5021) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27736842240=1206047581 :=
  positive_midpoint (a:=27736719360) (b:=27736842240) (c:=27736965120) (lo:=1206042485) (mid:=1206047581) (hi:=1206052737) (u:=5096) (v:=5156) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737948160=1206093822 :=
  positive_midpoint (a:=27736965120) (b:=27737948160) (c:=27738685440) (lo:=1206052737) (mid:=1206093822) (hi:=1206124501) (u:=41085) (v:=30679) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737456640=1206073272 :=
  positive_midpoint (a:=27736965120) (b:=27737456640) (c:=27737948160) (lo:=1206052737) (mid:=1206073272) (hi:=1206093822) (u:=20535) (v:=20550) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737210880=1206062953 :=
  positive_midpoint (a:=27736965120) (b:=27737210880) (c:=27737456640) (lo:=1206052737) (mid:=1206062953) (hi:=1206073272) (u:=10216) (v:=10319) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737088000=1206057918 :=
  positive_midpoint (a:=27736965120) (b:=27737088000) (c:=27737210880) (lo:=1206052737) (mid:=1206057918) (hi:=1206062953) (u:=5181) (v:=5035) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737333760=1206068107 :=
  positive_midpoint (a:=27737210880) (b:=27737333760) (c:=27737456640) (lo:=1206062953) (mid:=1206068107) (hi:=1206073272) (u:=5154) (v:=5165) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737702400=1206083547 :=
  positive_midpoint (a:=27737456640) (b:=27737702400) (c:=27737948160) (lo:=1206073272) (mid:=1206083547) (hi:=1206093822) (u:=10275) (v:=10275) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737579520=1206078352 :=
  positive_midpoint (a:=27737456640) (b:=27737579520) (c:=27737702400) (lo:=1206073272) (mid:=1206078352) (hi:=1206083547) (u:=5080) (v:=5195) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27737825280=1206088722 :=
  positive_midpoint (a:=27737702400) (b:=27737825280) (c:=27737948160) (lo:=1206083547) (mid:=1206088722) (hi:=1206093822) (u:=5175) (v:=5100) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738404654=1206112899 :=
  positive_midpoint (a:=27737948160) (b:=27738404654) (c:=27738685440) (lo:=1206093822) (mid:=1206112899) (hi:=1206124501) (u:=19077) (v:=11602) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738193920=1206104054 :=
  positive_midpoint (a:=27737948160) (b:=27738193920) (c:=27738404654) (lo:=1206093822) (mid:=1206104054) (hi:=1206112899) (u:=10232) (v:=8845) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738071040=1206098875 :=
  positive_midpoint (a:=27737948160) (b:=27738071040) (c:=27738193920) (lo:=1206093822) (mid:=1206098875) (hi:=1206104054) (u:=5053) (v:=5179) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738316800=1206109190 :=
  positive_midpoint (a:=27738193920) (b:=27738316800) (c:=27738404654) (lo:=1206104054) (mid:=1206109190) (hi:=1206112899) (u:=5136) (v:=3709) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738558539=1206119250 :=
  positive_midpoint (a:=27738404654) (b:=27738558539) (c:=27738685440) (lo:=1206112899) (mid:=1206119250) (hi:=1206124501) (u:=6351) (v:=5251) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738439680=1206114307 :=
  positive_midpoint (a:=27738404654) (b:=27738439680) (c:=27738558539) (lo:=1206112899) (mid:=1206114307) (hi:=1206119250) (u:=1408) (v:=4943) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738562560=1206119429 :=
  positive_midpoint (a:=27738558539) (b:=27738562560) (c:=27738685440) (lo:=1206119250) (mid:=1206119429) (hi:=1206124501) (u:=179) (v:=5072) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank360593FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27732096851:ℕ).primeCounting=1205850163 := c197 h0 h1
theorem rank360589FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27732404482:ℕ).primeCounting=1205863001 := c200 h0 h1
theorem rank360551FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27735327318:ℕ).primeCounting=1205984550 := c225 h0 h1
theorem rank360541FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27736096588:ℕ).primeCounting=1206016695 := c232 h0 h1
theorem rank360511FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27738404653:ℕ).primeCounting=1206112899 := c252 h0 h1
theorem rank360509FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27738558538:ℕ).primeCounting=1206119250 := c254 h0 h1
end ConfirmedCensus27710054400To28213370880
