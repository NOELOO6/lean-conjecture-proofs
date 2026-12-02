module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c32 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230323200=1309553229 :=
  positive_midpoint (a:=30226636800) (b:=30230323200) (c:=30233763840) (lo:=1309400356) (mid:=1309553229) (hi:=1309696089) (u:=152873) (v:=142860) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228357120=1309471534 :=
  positive_midpoint (a:=30226636800) (b:=30228357120) (c:=30230323200) (lo:=1309400356) (mid:=1309471534) (hi:=1309553229) (u:=71178) (v:=81695) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227619840=1309441144 :=
  positive_midpoint (a:=30226636800) (b:=30227619840) (c:=30228357120) (lo:=1309400356) (mid:=1309441144) (hi:=1309471534) (u:=40788) (v:=30390) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227128320=1309420747 :=
  positive_midpoint (a:=30226636800) (b:=30227128320) (c:=30227619840) (lo:=1309400356) (mid:=1309420747) (hi:=1309441144) (u:=20391) (v:=20397) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30226882560=1309410594 :=
  positive_midpoint (a:=30226636800) (b:=30226882560) (c:=30227128320) (lo:=1309400356) (mid:=1309410594) (hi:=1309420747) (u:=10238) (v:=10153) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30226759680=1309405466 :=
  positive_midpoint (a:=30226636800) (b:=30226759680) (c:=30226882560) (lo:=1309400356) (mid:=1309405466) (hi:=1309410594) (u:=5110) (v:=5128) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227005440=1309415686 :=
  positive_midpoint (a:=30226882560) (b:=30227005440) (c:=30227128320) (lo:=1309410594) (mid:=1309415686) (hi:=1309420747) (u:=5092) (v:=5061) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227374080=1309430935 :=
  positive_midpoint (a:=30227128320) (b:=30227374080) (c:=30227619840) (lo:=1309420747) (mid:=1309430935) (hi:=1309441144) (u:=10188) (v:=10209) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227251200=1309425883 :=
  positive_midpoint (a:=30227128320) (b:=30227251200) (c:=30227374080) (lo:=1309420747) (mid:=1309425883) (hi:=1309430935) (u:=5136) (v:=5052) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227496960=1309436096 :=
  positive_midpoint (a:=30227374080) (b:=30227496960) (c:=30227619840) (lo:=1309430935) (mid:=1309436096) (hi:=1309441144) (u:=5161) (v:=5048) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227865600=1309451313 :=
  positive_midpoint (a:=30227619840) (b:=30227865600) (c:=30228357120) (lo:=1309441144) (mid:=1309451313) (hi:=1309471534) (u:=10169) (v:=20221) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227742720=1309446221 :=
  positive_midpoint (a:=30227619840) (b:=30227742720) (c:=30227865600) (lo:=1309441144) (mid:=1309446221) (hi:=1309451313) (u:=5077) (v:=5092) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227644390=1309442139 :=
  positive_midpoint (a:=30227619840) (b:=30227644390) (c:=30227742720) (lo:=1309441144) (mid:=1309442139) (hi:=1309446221) (u:=995) (v:=4082) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227827134=1309449668 :=
  positive_midpoint (a:=30227742720) (b:=30227827134) (c:=30227865600) (lo:=1309446221) (mid:=1309449668) (hi:=1309451313) (u:=3447) (v:=1645) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228111360=1309461365 :=
  positive_midpoint (a:=30227865600) (b:=30228111360) (c:=30228357120) (lo:=1309451313) (mid:=1309461365) (hi:=1309471534) (u:=10052) (v:=10169) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30227988480=1309456338 :=
  positive_midpoint (a:=30227865600) (b:=30227988480) (c:=30228111360) (lo:=1309451313) (mid:=1309456338) (hi:=1309461365) (u:=5025) (v:=5027) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228234240=1309466399 :=
  positive_midpoint (a:=30228111360) (b:=30228234240) (c:=30228357120) (lo:=1309461365) (mid:=1309466399) (hi:=1309471534) (u:=5034) (v:=5135) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229340160=1309512441 :=
  positive_midpoint (a:=30228357120) (b:=30229340160) (c:=30230323200) (lo:=1309471534) (mid:=1309512441) (hi:=1309553229) (u:=40907) (v:=40788) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228848640=1309491953 :=
  positive_midpoint (a:=30228357120) (b:=30228848640) (c:=30229340160) (lo:=1309471534) (mid:=1309491953) (hi:=1309512441) (u:=20419) (v:=20488) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228602880=1309481667 :=
  positive_midpoint (a:=30228357120) (b:=30228602880) (c:=30228848640) (lo:=1309471534) (mid:=1309481667) (hi:=1309491953) (u:=10133) (v:=10286) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228480000=1309476579 :=
  positive_midpoint (a:=30228357120) (b:=30228480000) (c:=30228602880) (lo:=1309471534) (mid:=1309476579) (hi:=1309481667) (u:=5045) (v:=5088) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228725760=1309486752 :=
  positive_midpoint (a:=30228602880) (b:=30228725760) (c:=30228848640) (lo:=1309481667) (mid:=1309486752) (hi:=1309491953) (u:=5085) (v:=5201) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229094400=1309502262 :=
  positive_midpoint (a:=30228848640) (b:=30229094400) (c:=30229340160) (lo:=1309491953) (mid:=1309502262) (hi:=1309512441) (u:=10309) (v:=10179) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30228971520=1309497163 :=
  positive_midpoint (a:=30228848640) (b:=30228971520) (c:=30229094400) (lo:=1309491953) (mid:=1309497163) (hi:=1309502262) (u:=5210) (v:=5099) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229217280=1309507407 :=
  positive_midpoint (a:=30229094400) (b:=30229217280) (c:=30229340160) (lo:=1309502262) (mid:=1309507407) (hi:=1309512441) (u:=5145) (v:=5034) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229831680=1309532851 :=
  positive_midpoint (a:=30229340160) (b:=30229831680) (c:=30230323200) (lo:=1309512441) (mid:=1309532851) (hi:=1309553229) (u:=20410) (v:=20378) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229585920=1309522620 :=
  positive_midpoint (a:=30229340160) (b:=30229585920) (c:=30229831680) (lo:=1309512441) (mid:=1309522620) (hi:=1309532851) (u:=10179) (v:=10231) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229463040=1309517532 :=
  positive_midpoint (a:=30229340160) (b:=30229463040) (c:=30229585920) (lo:=1309512441) (mid:=1309517532) (hi:=1309522620) (u:=5091) (v:=5088) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229708800=1309527736 :=
  positive_midpoint (a:=30229585920) (b:=30229708800) (c:=30229831680) (lo:=1309522620) (mid:=1309527736) (hi:=1309532851) (u:=5116) (v:=5115) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230077440=1309543051 :=
  positive_midpoint (a:=30229831680) (b:=30230077440) (c:=30230323200) (lo:=1309532851) (mid:=1309543051) (hi:=1309553229) (u:=10200) (v:=10178) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30229954560=1309537983 :=
  positive_midpoint (a:=30229831680) (b:=30229954560) (c:=30230077440) (lo:=1309532851) (mid:=1309537983) (hi:=1309543051) (u:=5132) (v:=5068) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230200320=1309548117 :=
  positive_midpoint (a:=30230077440) (b:=30230200320) (c:=30230323200) (lo:=1309543051) (mid:=1309548117) (hi:=1309553229) (u:=5066) (v:=5112) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231920640=1309619372 :=
  positive_midpoint (a:=30230323200) (b:=30231920640) (c:=30233763840) (lo:=1309553229) (mid:=1309619372) (hi:=1309696089) (u:=66143) (v:=76717) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230937600=1309578702 :=
  positive_midpoint (a:=30230323200) (b:=30230937600) (c:=30231920640) (lo:=1309553229) (mid:=1309578702) (hi:=1309619372) (u:=25473) (v:=40670) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230568960=1309563491 :=
  positive_midpoint (a:=30230323200) (b:=30230568960) (c:=30230937600) (lo:=1309553229) (mid:=1309563491) (hi:=1309578702) (u:=10262) (v:=15211) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230446080=1309558305 :=
  positive_midpoint (a:=30230323200) (b:=30230446080) (c:=30230568960) (lo:=1309553229) (mid:=1309558305) (hi:=1309563491) (u:=5076) (v:=5186) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230385770=1309555837 :=
  positive_midpoint (a:=30230323200) (b:=30230385770) (c:=30230446080) (lo:=1309553229) (mid:=1309555837) (hi:=1309558305) (u:=2608) (v:=2468) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230568547=1309563473 :=
  positive_midpoint (a:=30230446080) (b:=30230568547) (c:=30230568960) (lo:=1309558305) (mid:=1309563473) (hi:=1309563491) (u:=5168) (v:=18) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230814720=1309573701 :=
  positive_midpoint (a:=30230568960) (b:=30230814720) (c:=30230937600) (lo:=1309563491) (mid:=1309573701) (hi:=1309578702) (u:=10210) (v:=5001) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230691840=1309568584 :=
  positive_midpoint (a:=30230568960) (b:=30230691840) (c:=30230814720) (lo:=1309563491) (mid:=1309568584) (hi:=1309573701) (u:=5093) (v:=5117) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30230934106=1309578573 :=
  positive_midpoint (a:=30230814720) (b:=30230934106) (c:=30230937600) (lo:=1309573701) (mid:=1309578573) (hi:=1309578702) (u:=4872) (v:=129) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231429120=1309598945 :=
  positive_midpoint (a:=30230937600) (b:=30231429120) (c:=30231920640) (lo:=1309578702) (mid:=1309598945) (hi:=1309619372) (u:=20243) (v:=20427) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231183360=1309588851 :=
  positive_midpoint (a:=30230937600) (b:=30231183360) (c:=30231429120) (lo:=1309578702) (mid:=1309588851) (hi:=1309598945) (u:=10149) (v:=10094) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231060480=1309583795 :=
  positive_midpoint (a:=30230937600) (b:=30231060480) (c:=30231183360) (lo:=1309578702) (mid:=1309583795) (hi:=1309588851) (u:=5093) (v:=5056) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231306240=1309593866 :=
  positive_midpoint (a:=30231183360) (b:=30231306240) (c:=30231429120) (lo:=1309588851) (mid:=1309593866) (hi:=1309598945) (u:=5015) (v:=5079) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231674880=1309609143 :=
  positive_midpoint (a:=30231429120) (b:=30231674880) (c:=30231920640) (lo:=1309598945) (mid:=1309609143) (hi:=1309619372) (u:=10198) (v:=10229) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231552000=1309604056 :=
  positive_midpoint (a:=30231429120) (b:=30231552000) (c:=30231674880) (lo:=1309598945) (mid:=1309604056) (hi:=1309609143) (u:=5111) (v:=5087) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30231797760=1309614268 :=
  positive_midpoint (a:=30231674880) (b:=30231797760) (c:=30231920640) (lo:=1309609143) (mid:=1309614268) (hi:=1309619372) (u:=5125) (v:=5104) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232780800=1309655192 :=
  positive_midpoint (a:=30231920640) (b:=30232780800) (c:=30233763840) (lo:=1309619372) (mid:=1309655192) (hi:=1309696089) (u:=35820) (v:=40897) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232412160=1309639848 :=
  positive_midpoint (a:=30231920640) (b:=30232412160) (c:=30232780800) (lo:=1309619372) (mid:=1309639848) (hi:=1309655192) (u:=20476) (v:=15344) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232166400=1309629586 :=
  positive_midpoint (a:=30231920640) (b:=30232166400) (c:=30232412160) (lo:=1309619372) (mid:=1309629586) (hi:=1309639848) (u:=10214) (v:=10262) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232043520=1309624439 :=
  positive_midpoint (a:=30231920640) (b:=30232043520) (c:=30232166400) (lo:=1309619372) (mid:=1309624439) (hi:=1309629586) (u:=5067) (v:=5147) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232289280=1309634687 :=
  positive_midpoint (a:=30232166400) (b:=30232289280) (c:=30232412160) (lo:=1309629586) (mid:=1309634687) (hi:=1309639848) (u:=5101) (v:=5161) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232657920=1309650069 :=
  positive_midpoint (a:=30232412160) (b:=30232657920) (c:=30232780800) (lo:=1309639848) (mid:=1309650069) (hi:=1309655192) (u:=10221) (v:=5123) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232535040=1309644924 :=
  positive_midpoint (a:=30232412160) (b:=30232535040) (c:=30232657920) (lo:=1309639848) (mid:=1309644924) (hi:=1309650069) (u:=5076) (v:=5145) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232762035=1309654449 :=
  positive_midpoint (a:=30232657920) (b:=30232762035) (c:=30232780800) (lo:=1309650069) (mid:=1309654449) (hi:=1309655192) (u:=4380) (v:=743) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233272320=1309675613 :=
  positive_midpoint (a:=30232780800) (b:=30233272320) (c:=30233763840) (lo:=1309655192) (mid:=1309675613) (hi:=1309696089) (u:=20421) (v:=20476) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233026560=1309665343 :=
  positive_midpoint (a:=30232780800) (b:=30233026560) (c:=30233272320) (lo:=1309655192) (mid:=1309665343) (hi:=1309675613) (u:=10151) (v:=10270) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30232903680=1309660225 :=
  positive_midpoint (a:=30232780800) (b:=30232903680) (c:=30233026560) (lo:=1309655192) (mid:=1309660225) (hi:=1309665343) (u:=5033) (v:=5118) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233149440=1309670486 :=
  positive_midpoint (a:=30233026560) (b:=30233149440) (c:=30233272320) (lo:=1309665343) (mid:=1309670486) (hi:=1309675613) (u:=5143) (v:=5127) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233518080=1309685833 :=
  positive_midpoint (a:=30233272320) (b:=30233518080) (c:=30233763840) (lo:=1309675613) (mid:=1309685833) (hi:=1309696089) (u:=10220) (v:=10256) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233395200=1309680707 :=
  positive_midpoint (a:=30233272320) (b:=30233395200) (c:=30233518080) (lo:=1309675613) (mid:=1309680707) (hi:=1309685833) (u:=5094) (v:=5126) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233640960=1309690955 :=
  positive_midpoint (a:=30233518080) (b:=30233640960) (c:=30233763840) (lo:=1309685833) (mid:=1309690955) (hi:=1309696089) (u:=5122) (v:=5134) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank330823FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30227644389:ℕ).primeCounting=1309442139 := c9 h0 h1
theorem rank330821FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30227827133:ℕ).primeCounting=1309449668 := c11 h0 h1
theorem rank330793FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30230385769:ℕ).primeCounting=1309555837 := c33 h0 h1
theorem rank330791FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30230568546:ℕ).primeCounting=1309563473 := c35 h0 h1
theorem rank330787FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30230934105:ℕ).primeCounting=1309578573 := c39 h0 h1
theorem rank330767FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30232762034:ℕ).primeCounting=1309654449 := c55 h0 h1
end ConfirmedCensus30226636800To30729953280
