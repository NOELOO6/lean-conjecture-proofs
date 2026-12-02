module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c32 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163379200=889093216 :=
  positive_midpoint (a:=20160307200) (b:=20163379200) (c:=20166574080) (lo:=888963860) (mid:=889093216) (hi:=889228010) (u:=129356) (v:=134794) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161981359=889034200 :=
  positive_midpoint (a:=20160307200) (b:=20161981359) (c:=20163379200) (lo:=888963860) (mid:=889034200) (hi:=889093216) (u:=70340) (v:=59016) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161044480=888994913 :=
  positive_midpoint (a:=20160307200) (b:=20161044480) (c:=20161981359) (lo:=888963860) (mid:=888994913) (hi:=889034200) (u:=31053) (v:=39287) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160675840=888979395 :=
  positive_midpoint (a:=20160307200) (b:=20160675840) (c:=20161044480) (lo:=888963860) (mid:=888979395) (hi:=888994913) (u:=15535) (v:=15518) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160518045=888972757 :=
  positive_midpoint (a:=20160307200) (b:=20160518045) (c:=20160675840) (lo:=888963860) (mid:=888972757) (hi:=888979395) (u:=8897) (v:=6638) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160430080=888969031 :=
  positive_midpoint (a:=20160307200) (b:=20160430080) (c:=20160518045) (lo:=888963860) (mid:=888969031) (hi:=888972757) (u:=5171) (v:=3726) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160552960=888974228 :=
  positive_midpoint (a:=20160518045) (b:=20160552960) (c:=20160675840) (lo:=888972757) (mid:=888974228) (hi:=888979395) (u:=1471) (v:=5167) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160921600=888989755 :=
  positive_midpoint (a:=20160675840) (b:=20160921600) (c:=20161044480) (lo:=888979395) (mid:=888989755) (hi:=888994913) (u:=10360) (v:=5158) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160798720=888984591 :=
  positive_midpoint (a:=20160675840) (b:=20160798720) (c:=20160921600) (lo:=888979395) (mid:=888984591) (hi:=888989755) (u:=5196) (v:=5164) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161005793=888993300 :=
  positive_midpoint (a:=20160921600) (b:=20161005793) (c:=20161044480) (lo:=888989755) (mid:=888993300) (hi:=888994913) (u:=3545) (v:=1613) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161536000=889015447 :=
  positive_midpoint (a:=20161044480) (b:=20161536000) (c:=20161981359) (lo:=888994913) (mid:=889015447) (hi:=889034200) (u:=20534) (v:=18753) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161290240=889005211 :=
  positive_midpoint (a:=20161044480) (b:=20161290240) (c:=20161536000) (lo:=888994913) (mid:=889005211) (hi:=889015447) (u:=10298) (v:=10236) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161167360=889000078 :=
  positive_midpoint (a:=20161044480) (b:=20161167360) (c:=20161290240) (lo:=888994913) (mid:=889000078) (hi:=889005211) (u:=5165) (v:=5133) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161413120=889010300 :=
  positive_midpoint (a:=20161290240) (b:=20161413120) (c:=20161536000) (lo:=889005211) (mid:=889010300) (hi:=889015447) (u:=5089) (v:=5147) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161781760=889025732 :=
  positive_midpoint (a:=20161536000) (b:=20161781760) (c:=20161981359) (lo:=889015447) (mid:=889025732) (hi:=889034200) (u:=10285) (v:=8468) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161658880=889020571 :=
  positive_midpoint (a:=20161536000) (b:=20161658880) (c:=20161781760) (lo:=889015447) (mid:=889020571) (hi:=889025732) (u:=5124) (v:=5161) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20161904640=889030925 :=
  positive_midpoint (a:=20161781760) (b:=20161904640) (c:=20161981359) (lo:=889025732) (mid:=889030925) (hi:=889034200) (u:=5193) (v:=3275) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162641920=889062044 :=
  positive_midpoint (a:=20161981359) (b:=20162641920) (c:=20163379200) (lo:=889034200) (mid:=889062044) (hi:=889093216) (u:=27844) (v:=31172) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162387872=889051286 :=
  positive_midpoint (a:=20161981359) (b:=20162387872) (c:=20162641920) (lo:=889034200) (mid:=889051286) (hi:=889062044) (u:=17086) (v:=10758) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162150400=889041304 :=
  positive_midpoint (a:=20161981359) (b:=20162150400) (c:=20162387872) (lo:=889034200) (mid:=889041304) (hi:=889051286) (u:=7104) (v:=9982) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162027520=889036168 :=
  positive_midpoint (a:=20161981359) (b:=20162027520) (c:=20162150400) (lo:=889034200) (mid:=889036168) (hi:=889041304) (u:=1968) (v:=5136) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162273280=889046516 :=
  positive_midpoint (a:=20162150400) (b:=20162273280) (c:=20162387872) (lo:=889041304) (mid:=889046516) (hi:=889051286) (u:=5212) (v:=4770) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162519040=889056815 :=
  positive_midpoint (a:=20162387872) (b:=20162519040) (c:=20162641920) (lo:=889051286) (mid:=889056815) (hi:=889062044) (u:=5529) (v:=5229) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162396160=889051642 :=
  positive_midpoint (a:=20162387872) (b:=20162396160) (c:=20162519040) (lo:=889051286) (mid:=889051642) (hi:=889056815) (u:=356) (v:=5173) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162631789=889061579 :=
  positive_midpoint (a:=20162519040) (b:=20162631789) (c:=20162641920) (lo:=889056815) (mid:=889061579) (hi:=889062044) (u:=4764) (v:=465) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163010560=889077719 :=
  positive_midpoint (a:=20162641920) (b:=20163010560) (c:=20163379200) (lo:=889062044) (mid:=889077719) (hi:=889093216) (u:=15675) (v:=15497) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162887680=889072464 :=
  positive_midpoint (a:=20162641920) (b:=20162887680) (c:=20163010560) (lo:=889062044) (mid:=889072464) (hi:=889077719) (u:=10420) (v:=5255) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162764800=889067213 :=
  positive_midpoint (a:=20162641920) (b:=20162764800) (c:=20162887680) (lo:=889062044) (mid:=889067213) (hi:=889072464) (u:=5169) (v:=5251) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20162957019=889075406 :=
  positive_midpoint (a:=20162887680) (b:=20162957019) (c:=20163010560) (lo:=889072464) (mid:=889075406) (hi:=889077719) (u:=2942) (v:=2313) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163200949=889085728 :=
  positive_midpoint (a:=20163010560) (b:=20163200949) (c:=20163379200) (lo:=889077719) (mid:=889085728) (hi:=889093216) (u:=8009) (v:=7488) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163133440=889082865 :=
  positive_midpoint (a:=20163010560) (b:=20163133440) (c:=20163200949) (lo:=889077719) (mid:=889082865) (hi:=889085728) (u:=5146) (v:=2863) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163256320=889088021 :=
  positive_midpoint (a:=20163200949) (b:=20163256320) (c:=20163379200) (lo:=889085728) (mid:=889088021) (hi:=889093216) (u:=2293) (v:=5195) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164976640=889160600 :=
  positive_midpoint (a:=20163379200) (b:=20164976640) (c:=20166574080) (lo:=889093216) (mid:=889160600) (hi:=889228010) (u:=67384) (v:=67410) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164116480=889124466 :=
  positive_midpoint (a:=20163379200) (b:=20164116480) (c:=20164976640) (lo:=889093216) (mid:=889124466) (hi:=889160600) (u:=31250) (v:=36134) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163747840=889108815 :=
  positive_midpoint (a:=20163379200) (b:=20163747840) (c:=20164116480) (lo:=889093216) (mid:=889108815) (hi:=889124466) (u:=15599) (v:=15651) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163502080=889098429 :=
  positive_midpoint (a:=20163379200) (b:=20163502080) (c:=20163747840) (lo:=889093216) (mid:=889098429) (hi:=889108815) (u:=5213) (v:=10386) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163444885=889095986 :=
  positive_midpoint (a:=20163379200) (b:=20163444885) (c:=20163502080) (lo:=889093216) (mid:=889095986) (hi:=889098429) (u:=2770) (v:=2443) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163624960=889103595 :=
  positive_midpoint (a:=20163502080) (b:=20163624960) (c:=20163747840) (lo:=889098429) (mid:=889103595) (hi:=889108815) (u:=5166) (v:=5220) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163993600=889119219 :=
  positive_midpoint (a:=20163747840) (b:=20163993600) (c:=20164116480) (lo:=889108815) (mid:=889119219) (hi:=889124466) (u:=10404) (v:=5247) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20163870720=889114027 :=
  positive_midpoint (a:=20163747840) (b:=20163870720) (c:=20163993600) (lo:=889108815) (mid:=889114027) (hi:=889119219) (u:=5212) (v:=5192) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164095409=889123606 :=
  positive_midpoint (a:=20163993600) (b:=20164095409) (c:=20164116480) (lo:=889119219) (mid:=889123606) (hi:=889124466) (u:=4387) (v:=860) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164485120=889139966 :=
  positive_midpoint (a:=20164116480) (b:=20164485120) (c:=20164976640) (lo:=889124466) (mid:=889139966) (hi:=889160600) (u:=15500) (v:=20634) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164362240=889134826 :=
  positive_midpoint (a:=20164116480) (b:=20164362240) (c:=20164485120) (lo:=889124466) (mid:=889134826) (hi:=889139966) (u:=10360) (v:=5140) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164239360=889129689 :=
  positive_midpoint (a:=20164116480) (b:=20164239360) (c:=20164362240) (lo:=889124466) (mid:=889129689) (hi:=889134826) (u:=5223) (v:=5137) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164420687=889137278 :=
  positive_midpoint (a:=20164362240) (b:=20164420687) (c:=20164485120) (lo:=889134826) (mid:=889137278) (hi:=889139966) (u:=2452) (v:=2688) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164730880=889150277 :=
  positive_midpoint (a:=20164485120) (b:=20164730880) (c:=20164976640) (lo:=889139966) (mid:=889150277) (hi:=889160600) (u:=10311) (v:=10323) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164608000=889145147 :=
  positive_midpoint (a:=20164485120) (b:=20164608000) (c:=20164730880) (lo:=889139966) (mid:=889145147) (hi:=889150277) (u:=5181) (v:=5130) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20164853760=889155482 :=
  positive_midpoint (a:=20164730880) (b:=20164853760) (c:=20164976640) (lo:=889150277) (mid:=889155482) (hi:=889160600) (u:=5205) (v:=5118) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165713920=889191929 :=
  positive_midpoint (a:=20164976640) (b:=20165713920) (c:=20166574080) (lo:=889160600) (mid:=889191929) (hi:=889228010) (u:=31329) (v:=36081) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165396583=889178420 :=
  positive_midpoint (a:=20164976640) (b:=20165396583) (c:=20165713920) (lo:=889160600) (mid:=889178420) (hi:=889191929) (u:=17820) (v:=13509) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165222400=889170964 :=
  positive_midpoint (a:=20164976640) (b:=20165222400) (c:=20165396583) (lo:=889160600) (mid:=889170964) (hi:=889178420) (u:=10364) (v:=7456) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165099520=889165754 :=
  positive_midpoint (a:=20164976640) (b:=20165099520) (c:=20165222400) (lo:=889160600) (mid:=889165754) (hi:=889170964) (u:=5154) (v:=5210) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165345280=889176172 :=
  positive_midpoint (a:=20165222400) (b:=20165345280) (c:=20165396583) (lo:=889170964) (mid:=889176172) (hi:=889178420) (u:=5208) (v:=2248) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165591040=889186717 :=
  positive_midpoint (a:=20165396583) (b:=20165591040) (c:=20165713920) (lo:=889178420) (mid:=889186717) (hi:=889191929) (u:=8297) (v:=5212) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165468160=889181470 :=
  positive_midpoint (a:=20165396583) (b:=20165468160) (c:=20165591040) (lo:=889178420) (mid:=889181470) (hi:=889186717) (u:=3050) (v:=5247) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165640572=889188860 :=
  positive_midpoint (a:=20165591040) (b:=20165640572) (c:=20165713920) (lo:=889186717) (mid:=889188860) (hi:=889191929) (u:=2143) (v:=3069) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166205440=889212527 :=
  positive_midpoint (a:=20165713920) (b:=20166205440) (c:=20166574080) (lo:=889191929) (mid:=889212527) (hi:=889228010) (u:=20598) (v:=15483) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165959680=889202146 :=
  positive_midpoint (a:=20165713920) (b:=20165959680) (c:=20166205440) (lo:=889191929) (mid:=889202146) (hi:=889212527) (u:=10217) (v:=10381) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20165836800=889197104 :=
  positive_midpoint (a:=20165713920) (b:=20165836800) (c:=20165959680) (lo:=889191929) (mid:=889197104) (hi:=889202146) (u:=5175) (v:=5042) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166082560=889207346 :=
  positive_midpoint (a:=20165959680) (b:=20166082560) (c:=20166205440) (lo:=889202146) (mid:=889207346) (hi:=889212527) (u:=5200) (v:=5181) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166328320=889217700 :=
  positive_midpoint (a:=20166205440) (b:=20166328320) (c:=20166574080) (lo:=889212527) (mid:=889217700) (hi:=889228010) (u:=5173) (v:=10310) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166291238=889216111 :=
  positive_midpoint (a:=20166205440) (b:=20166291238) (c:=20166328320) (lo:=889212527) (mid:=889216111) (hi:=889217700) (u:=3584) (v:=1589) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166451200=889222884 :=
  positive_midpoint (a:=20166328320) (b:=20166451200) (c:=20166574080) (lo:=889217700) (mid:=889222884) (hi:=889228010) (u:=5184) (v:=5126) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank496019FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20160518044:ℕ).primeCounting=888972757 := c2 h0 h1
theorem rank496007FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20161005792:ℕ).primeCounting=888993300 := c7 h0 h1
theorem rank495983FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20161981358:ℕ).primeCounting=889034200 := c16 h0 h1
theorem rank495973FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20162387871:ℕ).primeCounting=889051286 := c20 h0 h1
theorem rank495967FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20162631788:ℕ).primeCounting=889061579 := c23 h0 h1
theorem rank495959FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20162957018:ℕ).primeCounting=889075406 := c27 h0 h1
theorem rank495953FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20163200948:ℕ).primeCounting=889085728 := c30 h0 h1
theorem rank495947FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20163444884:ℕ).primeCounting=889095986 := c33 h0 h1
theorem rank495931FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20164095408:ℕ).primeCounting=889123606 := c39 h0 h1
theorem rank495923FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20164420686:ℕ).primeCounting=889137278 := c43 h0 h1
theorem rank495899FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20165396582:ℕ).primeCounting=889178420 := c52 h0 h1
theorem rank495893FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20165640571:ℕ).primeCounting=889188860 := c55 h0 h1
theorem rank495877FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20166291237:ℕ).primeCounting=889216111 := c61 h0 h1
end ConfirmedCensus20160307200To20663623680
