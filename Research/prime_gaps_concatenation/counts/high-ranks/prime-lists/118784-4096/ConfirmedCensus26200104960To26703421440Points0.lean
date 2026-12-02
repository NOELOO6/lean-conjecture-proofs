module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c32 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203459381=1142200259 :=
  positive_midpoint (a:=26200104960) (b:=26203459381) (c:=26207232000) (lo:=1142060462) (mid:=1142200259) (hi:=1142357673) (u:=139797) (v:=157414) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201825280=1142131976 :=
  positive_midpoint (a:=26200104960) (b:=26201825280) (c:=26203459381) (lo:=1142060462) (mid:=1142131976) (hi:=1142200259) (u:=71514) (v:=68283) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200965120=1142096317 :=
  positive_midpoint (a:=26200104960) (b:=26200965120) (c:=26201825280) (lo:=1142060462) (mid:=1142096317) (hi:=1142131976) (u:=35855) (v:=35659) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200473600=1142075758 :=
  positive_midpoint (a:=26200104960) (b:=26200473600) (c:=26200965120) (lo:=1142060462) (mid:=1142075758) (hi:=1142096317) (u:=15296) (v:=20559) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200350720=1142070683 :=
  positive_midpoint (a:=26200104960) (b:=26200350720) (c:=26200473600) (lo:=1142060462) (mid:=1142070683) (hi:=1142075758) (u:=10221) (v:=5075) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200227840=1142065578 :=
  positive_midpoint (a:=26200104960) (b:=26200227840) (c:=26200350720) (lo:=1142060462) (mid:=1142065578) (hi:=1142070683) (u:=5116) (v:=5105) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200438596=1142074280 :=
  positive_midpoint (a:=26200350720) (b:=26200438596) (c:=26200473600) (lo:=1142070683) (mid:=1142074280) (hi:=1142075758) (u:=3597) (v:=1478) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200719360=1142086045 :=
  positive_midpoint (a:=26200473600) (b:=26200719360) (c:=26200965120) (lo:=1142075758) (mid:=1142086045) (hi:=1142096317) (u:=10287) (v:=10272) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200596480=1142080909 :=
  positive_midpoint (a:=26200473600) (b:=26200596480) (c:=26200719360) (lo:=1142075758) (mid:=1142080909) (hi:=1142086045) (u:=5151) (v:=5136) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200842240=1142091185 :=
  positive_midpoint (a:=26200719360) (b:=26200842240) (c:=26200965120) (lo:=1142086045) (mid:=1142091185) (hi:=1142096317) (u:=5140) (v:=5132) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201399679=1142114424 :=
  positive_midpoint (a:=26200965120) (b:=26201399679) (c:=26201825280) (lo:=1142096317) (mid:=1142114424) (hi:=1142131976) (u:=18107) (v:=17552) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201210880=1142106515 :=
  positive_midpoint (a:=26200965120) (b:=26201210880) (c:=26201399679) (lo:=1142096317) (mid:=1142106515) (hi:=1142114424) (u:=10198) (v:=7909) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201088000=1142101424 :=
  positive_midpoint (a:=26200965120) (b:=26201088000) (c:=26201210880) (lo:=1142096317) (mid:=1142101424) (hi:=1142106515) (u:=5107) (v:=5091) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201333760=1142111608 :=
  positive_midpoint (a:=26201210880) (b:=26201333760) (c:=26201399679) (lo:=1142106515) (mid:=1142111608) (hi:=1142114424) (u:=5093) (v:=2816) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201579520=1142121816 :=
  positive_midpoint (a:=26201399679) (b:=26201579520) (c:=26201825280) (lo:=1142114424) (mid:=1142121816) (hi:=1142131976) (u:=7392) (v:=10160) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201456640=1142116774 :=
  positive_midpoint (a:=26201399679) (b:=26201456640) (c:=26201579520) (lo:=1142114424) (mid:=1142116774) (hi:=1142121816) (u:=2350) (v:=5042) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201702400=1142126900 :=
  positive_midpoint (a:=26201579520) (b:=26201702400) (c:=26201825280) (lo:=1142121816) (mid:=1142126900) (hi:=1142131976) (u:=5084) (v:=5076) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202808320=1142173011 :=
  positive_midpoint (a:=26201825280) (b:=26202808320) (c:=26203459381) (lo:=1142131976) (mid:=1142173011) (hi:=1142200259) (u:=41035) (v:=27248) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202316800=1142152419 :=
  positive_midpoint (a:=26201825280) (b:=26202316800) (c:=26202808320) (lo:=1142131976) (mid:=1142152419) (hi:=1142173011) (u:=20443) (v:=20592) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202071040=1142142258 :=
  positive_midpoint (a:=26201825280) (b:=26202071040) (c:=26202316800) (lo:=1142131976) (mid:=1142142258) (hi:=1142152419) (u:=10282) (v:=10161) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26201948160=1142137072 :=
  positive_midpoint (a:=26201825280) (b:=26201948160) (c:=26202071040) (lo:=1142131976) (mid:=1142137072) (hi:=1142142258) (u:=5096) (v:=5186) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202193920=1142147352 :=
  positive_midpoint (a:=26202071040) (b:=26202193920) (c:=26202316800) (lo:=1142142258) (mid:=1142147352) (hi:=1142152419) (u:=5094) (v:=5067) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202562560=1142162716 :=
  positive_midpoint (a:=26202316800) (b:=26202562560) (c:=26202808320) (lo:=1142152419) (mid:=1142162716) (hi:=1142173011) (u:=10297) (v:=10295) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202439680=1142157577 :=
  positive_midpoint (a:=26202316800) (b:=26202439680) (c:=26202562560) (lo:=1142152419) (mid:=1142157577) (hi:=1142162716) (u:=5158) (v:=5139) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202685440=1142167889 :=
  positive_midpoint (a:=26202562560) (b:=26202685440) (c:=26202808320) (lo:=1142162716) (mid:=1142167889) (hi:=1142173011) (u:=5173) (v:=5122) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203176960=1142188440 :=
  positive_midpoint (a:=26202808320) (b:=26203176960) (c:=26203459381) (lo:=1142173011) (mid:=1142188440) (hi:=1142200259) (u:=15429) (v:=11819) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202931200=1142178126 :=
  positive_midpoint (a:=26202808320) (b:=26202931200) (c:=26203176960) (lo:=1142173011) (mid:=1142178126) (hi:=1142188440) (u:=5115) (v:=10314) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26202910096=1142177255 :=
  positive_midpoint (a:=26202808320) (b:=26202910096) (c:=26202931200) (lo:=1142173011) (mid:=1142177255) (hi:=1142178126) (u:=4244) (v:=871) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203054080=1142183298 :=
  positive_midpoint (a:=26202931200) (b:=26203054080) (c:=26203176960) (lo:=1142178126) (mid:=1142183298) (hi:=1142188440) (u:=5172) (v:=5142) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203322058=1142194531 :=
  positive_midpoint (a:=26203176960) (b:=26203322058) (c:=26203459381) (lo:=1142188440) (mid:=1142194531) (hi:=1142200259) (u:=6091) (v:=5728) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203299840=1142193580 :=
  positive_midpoint (a:=26203176960) (b:=26203299840) (c:=26203322058) (lo:=1142188440) (mid:=1142193580) (hi:=1142194531) (u:=5140) (v:=951) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203422720=1142198719 :=
  positive_midpoint (a:=26203322058) (b:=26203422720) (c:=26203459381) (lo:=1142194531) (mid:=1142198719) (hi:=1142200259) (u:=4188) (v:=1540) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205265920=1142275726 :=
  positive_midpoint (a:=26203459381) (b:=26205265920) (c:=26207232000) (lo:=1142200259) (mid:=1142275726) (hi:=1142357673) (u:=75467) (v:=81947) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204405760=1142239713 :=
  positive_midpoint (a:=26203459381) (b:=26204405760) (c:=26205265920) (lo:=1142200259) (mid:=1142239713) (hi:=1142275726) (u:=39454) (v:=36013) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203914240=1142219104 :=
  positive_midpoint (a:=26203459381) (b:=26203914240) (c:=26204405760) (lo:=1142200259) (mid:=1142219104) (hi:=1142239713) (u:=18845) (v:=20609) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203668480=1142208995 :=
  positive_midpoint (a:=26203459381) (b:=26203668480) (c:=26203914240) (lo:=1142200259) (mid:=1142208995) (hi:=1142219104) (u:=8736) (v:=10109) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203545600=1142203867 :=
  positive_midpoint (a:=26203459381) (b:=26203545600) (c:=26203668480) (lo:=1142200259) (mid:=1142203867) (hi:=1142208995) (u:=3608) (v:=5128) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26203791360=1142214034 :=
  positive_midpoint (a:=26203668480) (b:=26203791360) (c:=26203914240) (lo:=1142208995) (mid:=1142214034) (hi:=1142219104) (u:=5039) (v:=5070) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204160000=1142229351 :=
  positive_midpoint (a:=26203914240) (b:=26204160000) (c:=26204405760) (lo:=1142219104) (mid:=1142229351) (hi:=1142239713) (u:=10247) (v:=10362) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204037120=1142224195 :=
  positive_midpoint (a:=26203914240) (b:=26204037120) (c:=26204160000) (lo:=1142219104) (mid:=1142224195) (hi:=1142229351) (u:=5091) (v:=5156) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204282880=1142234569 :=
  positive_midpoint (a:=26204160000) (b:=26204282880) (c:=26204405760) (lo:=1142229351) (mid:=1142234569) (hi:=1142239713) (u:=5218) (v:=5144) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204897280=1142260227 :=
  positive_midpoint (a:=26204405760) (b:=26204897280) (c:=26205265920) (lo:=1142239713) (mid:=1142260227) (hi:=1142275726) (u:=20514) (v:=15499) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204651520=1142250059 :=
  positive_midpoint (a:=26204405760) (b:=26204651520) (c:=26204897280) (lo:=1142239713) (mid:=1142250059) (hi:=1142260227) (u:=10346) (v:=10168) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204528640=1142244955 :=
  positive_midpoint (a:=26204405760) (b:=26204528640) (c:=26204651520) (lo:=1142239713) (mid:=1142244955) (hi:=1142250059) (u:=5242) (v:=5104) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204774400=1142255138 :=
  positive_midpoint (a:=26204651520) (b:=26204774400) (c:=26204897280) (lo:=1142250059) (mid:=1142255138) (hi:=1142260227) (u:=5079) (v:=5089) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205020160=1142265443 :=
  positive_midpoint (a:=26204897280) (b:=26205020160) (c:=26205265920) (lo:=1142260227) (mid:=1142265443) (hi:=1142275726) (u:=5216) (v:=10283) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26204970035=1142263287 :=
  positive_midpoint (a:=26204897280) (b:=26204970035) (c:=26205020160) (lo:=1142260227) (mid:=1142263287) (hi:=1142265443) (u:=3060) (v:=2156) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205143040=1142270559 :=
  positive_midpoint (a:=26205020160) (b:=26205143040) (c:=26205265920) (lo:=1142265443) (mid:=1142270559) (hi:=1142275726) (u:=5116) (v:=5167) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206248960=1142316632 :=
  positive_midpoint (a:=26205265920) (b:=26206248960) (c:=26207232000) (lo:=1142275726) (mid:=1142316632) (hi:=1142357673) (u:=40906) (v:=41041) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205757440=1142296360 :=
  positive_midpoint (a:=26205265920) (b:=26205757440) (c:=26206248960) (lo:=1142275726) (mid:=1142296360) (hi:=1142316632) (u:=20634) (v:=20272) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205511680=1142286105 :=
  positive_midpoint (a:=26205265920) (b:=26205511680) (c:=26205757440) (lo:=1142275726) (mid:=1142286105) (hi:=1142296360) (u:=10379) (v:=10255) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205388800=1142280852 :=
  positive_midpoint (a:=26205265920) (b:=26205388800) (c:=26205511680) (lo:=1142275726) (mid:=1142280852) (hi:=1142286105) (u:=5126) (v:=5253) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205634560=1142291177 :=
  positive_midpoint (a:=26205511680) (b:=26205634560) (c:=26205757440) (lo:=1142286105) (mid:=1142291177) (hi:=1142296360) (u:=5072) (v:=5183) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206003200=1142306474 :=
  positive_midpoint (a:=26205757440) (b:=26206003200) (c:=26206248960) (lo:=1142296360) (mid:=1142306474) (hi:=1142316632) (u:=10114) (v:=10158) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26205880320=1142301401 :=
  positive_midpoint (a:=26205757440) (b:=26205880320) (c:=26206003200) (lo:=1142296360) (mid:=1142301401) (hi:=1142306474) (u:=5041) (v:=5073) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206126080=1142311605 :=
  positive_midpoint (a:=26206003200) (b:=26206126080) (c:=26206248960) (lo:=1142306474) (mid:=1142311605) (hi:=1142316632) (u:=5131) (v:=5027) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206740480=1142337104 :=
  positive_midpoint (a:=26206248960) (b:=26206740480) (c:=26207232000) (lo:=1142316632) (mid:=1142337104) (hi:=1142357673) (u:=20472) (v:=20569) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206494720=1142326902 :=
  positive_midpoint (a:=26206248960) (b:=26206494720) (c:=26206740480) (lo:=1142316632) (mid:=1142326902) (hi:=1142337104) (u:=10270) (v:=10202) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206371840=1142321767 :=
  positive_midpoint (a:=26206248960) (b:=26206371840) (c:=26206494720) (lo:=1142316632) (mid:=1142321767) (hi:=1142326902) (u:=5135) (v:=5135) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206617600=1142332009 :=
  positive_midpoint (a:=26206494720) (b:=26206617600) (c:=26206740480) (lo:=1142326902) (mid:=1142332009) (hi:=1142337104) (u:=5107) (v:=5095) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206986240=1142347343 :=
  positive_midpoint (a:=26206740480) (b:=26206986240) (c:=26207232000) (lo:=1142337104) (mid:=1142347343) (hi:=1142357673) (u:=10239) (v:=10330) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26206863360=1142342230 :=
  positive_midpoint (a:=26206740480) (b:=26206863360) (c:=26206986240) (lo:=1142337104) (mid:=1142342230) (hi:=1142347343) (u:=5126) (v:=5113) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207109120=1142352474 :=
  positive_midpoint (a:=26206986240) (b:=26207109120) (c:=26207232000) (lo:=1142347343) (mid:=1142352474) (hi:=1142357673) (u:=5131) (v:=5199) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank381673FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26200438595:ℕ).primeCounting=1142074280 := c3 h0 h1
theorem rank381659FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26201399678:ℕ).primeCounting=1142114424 := c12 h0 h1
theorem rank381637FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26202910095:ℕ).primeCounting=1142177255 := c25 h0 h1
theorem rank381631FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26203322057:ℕ).primeCounting=1142194531 := c30 h0 h1
theorem rank381629FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26203459380:ℕ).primeCounting=1142200259 := c32 h0 h1
theorem rank381607FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26204970034:ℕ).primeCounting=1142263287 := c45 h0 h1
end ConfirmedCensus26200104960To26703421440
