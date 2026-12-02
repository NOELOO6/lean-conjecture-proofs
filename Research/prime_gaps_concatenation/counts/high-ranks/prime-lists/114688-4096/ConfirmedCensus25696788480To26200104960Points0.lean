module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c32 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700229120=1121215276 :=
  positive_midpoint (a:=25696788480) (b:=25700229120) (c:=25703669760) (lo:=1121071496) (mid:=1121215276) (hi:=1121358600) (u:=143780) (v:=143324) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698508800=1121143360 :=
  positive_midpoint (a:=25696788480) (b:=25698508800) (c:=25700229120) (lo:=1121071496) (mid:=1121143360) (hi:=1121215276) (u:=71864) (v:=71916) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697626311=1121106437 :=
  positive_midpoint (a:=25696788480) (b:=25697626311) (c:=25698508800) (lo:=1121071496) (mid:=1121106437) (hi:=1121143360) (u:=34941) (v:=36923) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697157120=1121086917 :=
  positive_midpoint (a:=25696788480) (b:=25697157120) (c:=25697626311) (lo:=1121071496) (mid:=1121086917) (hi:=1121106437) (u:=15421) (v:=19520) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697034240=1121081839 :=
  positive_midpoint (a:=25696788480) (b:=25697034240) (c:=25697157120) (lo:=1121071496) (mid:=1121081839) (hi:=1121086917) (u:=10343) (v:=5078) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25696911360=1121076655 :=
  positive_midpoint (a:=25696788480) (b:=25696911360) (c:=25697034240) (lo:=1121071496) (mid:=1121076655) (hi:=1121081839) (u:=5159) (v:=5184) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697098027=1121084466 :=
  positive_midpoint (a:=25697034240) (b:=25697098027) (c:=25697157120) (lo:=1121081839) (mid:=1121084466) (hi:=1121086917) (u:=2627) (v:=2451) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697402880=1121097158 :=
  positive_midpoint (a:=25697157120) (b:=25697402880) (c:=25697626311) (lo:=1121086917) (mid:=1121097158) (hi:=1121106437) (u:=10241) (v:=9279) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697280000=1121092025 :=
  positive_midpoint (a:=25697157120) (b:=25697280000) (c:=25697402880) (lo:=1121086917) (mid:=1121092025) (hi:=1121097158) (u:=5108) (v:=5133) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697525760=1121102295 :=
  positive_midpoint (a:=25697402880) (b:=25697525760) (c:=25697626311) (lo:=1121097158) (mid:=1121102295) (hi:=1121106437) (u:=5137) (v:=4142) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698017280=1121122771 :=
  positive_midpoint (a:=25697626311) (b:=25698017280) (c:=25698508800) (lo:=1121106437) (mid:=1121122771) (hi:=1121143360) (u:=16334) (v:=20589) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697771520=1121112567 :=
  positive_midpoint (a:=25697626311) (b:=25697771520) (c:=25698017280) (lo:=1121106437) (mid:=1121112567) (hi:=1121122771) (u:=6130) (v:=10204) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697648640=1121107352 :=
  positive_midpoint (a:=25697626311) (b:=25697648640) (c:=25697771520) (lo:=1121106437) (mid:=1121107352) (hi:=1121112567) (u:=915) (v:=5215) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25697894400=1121117676 :=
  positive_midpoint (a:=25697771520) (b:=25697894400) (c:=25698017280) (lo:=1121112567) (mid:=1121117676) (hi:=1121122771) (u:=5109) (v:=5095) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698263040=1121133048 :=
  positive_midpoint (a:=25698017280) (b:=25698263040) (c:=25698508800) (lo:=1121122771) (mid:=1121133048) (hi:=1121143360) (u:=10277) (v:=10312) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698140160=1121127877 :=
  positive_midpoint (a:=25698017280) (b:=25698140160) (c:=25698263040) (lo:=1121122771) (mid:=1121127877) (hi:=1121133048) (u:=5106) (v:=5171) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698385920=1121138190 :=
  positive_midpoint (a:=25698263040) (b:=25698385920) (c:=25698508800) (lo:=1121133048) (mid:=1121138190) (hi:=1121143360) (u:=5142) (v:=5170) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699368960=1121179274 :=
  positive_midpoint (a:=25698508800) (b:=25699368960) (c:=25700229120) (lo:=1121143360) (mid:=1121179274) (hi:=1121215276) (u:=35914) (v:=36002) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699000320=1121163850 :=
  positive_midpoint (a:=25698508800) (b:=25699000320) (c:=25699368960) (lo:=1121143360) (mid:=1121163850) (hi:=1121179274) (u:=20490) (v:=15424) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698754560=1121153583 :=
  positive_midpoint (a:=25698508800) (b:=25698754560) (c:=25699000320) (lo:=1121143360) (mid:=1121153583) (hi:=1121163850) (u:=10223) (v:=10267) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698631680=1121148477 :=
  positive_midpoint (a:=25698508800) (b:=25698631680) (c:=25698754560) (lo:=1121143360) (mid:=1121148477) (hi:=1121153583) (u:=5117) (v:=5106) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25698877440=1121158723 :=
  positive_midpoint (a:=25698754560) (b:=25698877440) (c:=25699000320) (lo:=1121153583) (mid:=1121158723) (hi:=1121163850) (u:=5140) (v:=5127) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699211292=1121172660 :=
  positive_midpoint (a:=25699000320) (b:=25699211292) (c:=25699368960) (lo:=1121163850) (mid:=1121172660) (hi:=1121179274) (u:=8810) (v:=6614) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699123200=1121168978 :=
  positive_midpoint (a:=25699000320) (b:=25699123200) (c:=25699211292) (lo:=1121163850) (mid:=1121168978) (hi:=1121172660) (u:=5128) (v:=3682) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699246080=1121174107 :=
  positive_midpoint (a:=25699211292) (b:=25699246080) (c:=25699368960) (lo:=1121172660) (mid:=1121174107) (hi:=1121179274) (u:=1447) (v:=5167) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699737600=1121194700 :=
  positive_midpoint (a:=25699368960) (b:=25699737600) (c:=25700229120) (lo:=1121179274) (mid:=1121194700) (hi:=1121215276) (u:=15426) (v:=20576) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699607567=1121189233 :=
  positive_midpoint (a:=25699368960) (b:=25699607567) (c:=25699737600) (lo:=1121179274) (mid:=1121189233) (hi:=1121194700) (u:=9959) (v:=5467) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699491840=1121184443 :=
  positive_midpoint (a:=25699368960) (b:=25699491840) (c:=25699607567) (lo:=1121179274) (mid:=1121184443) (hi:=1121189233) (u:=5169) (v:=4790) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699614720=1121189548 :=
  positive_midpoint (a:=25699607567) (b:=25699614720) (c:=25699737600) (lo:=1121189233) (mid:=1121189548) (hi:=1121194700) (u:=315) (v:=5152) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699983360=1121204908 :=
  positive_midpoint (a:=25699737600) (b:=25699983360) (c:=25700229120) (lo:=1121194700) (mid:=1121204908) (hi:=1121215276) (u:=10208) (v:=10368) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25699860480=1121199769 :=
  positive_midpoint (a:=25699737600) (b:=25699860480) (c:=25699983360) (lo:=1121194700) (mid:=1121199769) (hi:=1121204908) (u:=5069) (v:=5139) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700106240=1121210089 :=
  positive_midpoint (a:=25699983360) (b:=25700106240) (c:=25700229120) (lo:=1121204908) (mid:=1121210089) (hi:=1121215276) (u:=5181) (v:=5187) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701826560=1121281849 :=
  positive_midpoint (a:=25700229120) (b:=25701826560) (c:=25703669760) (lo:=1121215276) (mid:=1121281849) (hi:=1121358600) (u:=66573) (v:=76751) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701060683=1121249933 :=
  positive_midpoint (a:=25700229120) (b:=25701060683) (c:=25701826560) (lo:=1121215276) (mid:=1121249933) (hi:=1121281849) (u:=34657) (v:=31916) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700597760=1121230603 :=
  positive_midpoint (a:=25700229120) (b:=25700597760) (c:=25701060683) (lo:=1121215276) (mid:=1121230603) (hi:=1121249933) (u:=15327) (v:=19330) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700400156=1121222280 :=
  positive_midpoint (a:=25700229120) (b:=25700400156) (c:=25700597760) (lo:=1121215276) (mid:=1121222280) (hi:=1121230603) (u:=7004) (v:=8323) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700352000=1121220324 :=
  positive_midpoint (a:=25700229120) (b:=25700352000) (c:=25700400156) (lo:=1121215276) (mid:=1121220324) (hi:=1121222280) (u:=5048) (v:=1956) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700474880=1121225448 :=
  positive_midpoint (a:=25700400156) (b:=25700474880) (c:=25700597760) (lo:=1121222280) (mid:=1121225448) (hi:=1121230603) (u:=3168) (v:=5155) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700843520=1121240839 :=
  positive_midpoint (a:=25700597760) (b:=25700843520) (c:=25701060683) (lo:=1121230603) (mid:=1121240839) (hi:=1121249933) (u:=10236) (v:=9094) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700720640=1121235669 :=
  positive_midpoint (a:=25700597760) (b:=25700720640) (c:=25700843520) (lo:=1121230603) (mid:=1121235669) (hi:=1121240839) (u:=5066) (v:=5170) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25700966400=1121245996 :=
  positive_midpoint (a:=25700843520) (b:=25700966400) (c:=25701060683) (lo:=1121240839) (mid:=1121245996) (hi:=1121249933) (u:=5157) (v:=3937) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701457016=1121266464 :=
  positive_midpoint (a:=25701060683) (b:=25701457016) (c:=25701826560) (lo:=1121249933) (mid:=1121266464) (hi:=1121281849) (u:=16531) (v:=15385) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701212160=1121256293 :=
  positive_midpoint (a:=25701060683) (b:=25701212160) (c:=25701457016) (lo:=1121249933) (mid:=1121256293) (hi:=1121266464) (u:=6360) (v:=10171) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701089280=1121251168 :=
  positive_midpoint (a:=25701060683) (b:=25701089280) (c:=25701212160) (lo:=1121249933) (mid:=1121251168) (hi:=1121256293) (u:=1235) (v:=5125) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701335040=1121261421 :=
  positive_midpoint (a:=25701212160) (b:=25701335040) (c:=25701457016) (lo:=1121256293) (mid:=1121261421) (hi:=1121266464) (u:=5128) (v:=5043) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701580800=1121271652 :=
  positive_midpoint (a:=25701457016) (b:=25701580800) (c:=25701826560) (lo:=1121266464) (mid:=1121271652) (hi:=1121281849) (u:=5188) (v:=10197) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701457920=1121266504 :=
  positive_midpoint (a:=25701457016) (b:=25701457920) (c:=25701580800) (lo:=1121266464) (mid:=1121266504) (hi:=1121271652) (u:=40) (v:=5148) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701703680=1121276780 :=
  positive_midpoint (a:=25701580800) (b:=25701703680) (c:=25701826560) (lo:=1121271652) (mid:=1121276780) (hi:=1121281849) (u:=5128) (v:=5069) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702809600=1121322867 :=
  positive_midpoint (a:=25701826560) (b:=25702809600) (c:=25703669760) (lo:=1121281849) (mid:=1121322867) (hi:=1121358600) (u:=41018) (v:=35733) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702318080=1121302331 :=
  positive_midpoint (a:=25701826560) (b:=25702318080) (c:=25702809600) (lo:=1121281849) (mid:=1121302331) (hi:=1121322867) (u:=20482) (v:=20536) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702072320=1121292174 :=
  positive_midpoint (a:=25701826560) (b:=25702072320) (c:=25702318080) (lo:=1121281849) (mid:=1121292174) (hi:=1121302331) (u:=10325) (v:=10157) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25701949440=1121287012 :=
  positive_midpoint (a:=25701826560) (b:=25701949440) (c:=25702072320) (lo:=1121281849) (mid:=1121287012) (hi:=1121292174) (u:=5163) (v:=5162) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702195200=1121297244 :=
  positive_midpoint (a:=25702072320) (b:=25702195200) (c:=25702318080) (lo:=1121292174) (mid:=1121297244) (hi:=1121302331) (u:=5070) (v:=5087) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702563840=1121312597 :=
  positive_midpoint (a:=25702318080) (b:=25702563840) (c:=25702809600) (lo:=1121302331) (mid:=1121312597) (hi:=1121322867) (u:=10266) (v:=10270) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702440960=1121307452 :=
  positive_midpoint (a:=25702318080) (b:=25702440960) (c:=25702563840) (lo:=1121302331) (mid:=1121307452) (hi:=1121312597) (u:=5121) (v:=5145) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702686720=1121317687 :=
  positive_midpoint (a:=25702563840) (b:=25702686720) (c:=25702809600) (lo:=1121312597) (mid:=1121317687) (hi:=1121322867) (u:=5090) (v:=5180) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703178240=1121338205 :=
  positive_midpoint (a:=25702809600) (b:=25703178240) (c:=25703669760) (lo:=1121322867) (mid:=1121338205) (hi:=1121358600) (u:=15338) (v:=20395) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703055360=1121333137 :=
  positive_midpoint (a:=25702809600) (b:=25703055360) (c:=25703178240) (lo:=1121322867) (mid:=1121333137) (hi:=1121338205) (u:=10270) (v:=5068) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25702932480=1121328004 :=
  positive_midpoint (a:=25702809600) (b:=25702932480) (c:=25703055360) (lo:=1121322867) (mid:=1121328004) (hi:=1121333137) (u:=5137) (v:=5133) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703174600=1121338050 :=
  positive_midpoint (a:=25703055360) (b:=25703174600) (c:=25703178240) (lo:=1121333137) (mid:=1121338050) (hi:=1121338205) (u:=4913) (v:=155) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703424000=1121348359 :=
  positive_midpoint (a:=25703178240) (b:=25703424000) (c:=25703669760) (lo:=1121338205) (mid:=1121348359) (hi:=1121358600) (u:=10154) (v:=10241) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703301120=1121343257 :=
  positive_midpoint (a:=25703178240) (b:=25703301120) (c:=25703424000) (lo:=1121338205) (mid:=1121343257) (hi:=1121348359) (u:=5052) (v:=5102) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703546880=1121353460 :=
  positive_midpoint (a:=25703424000) (b:=25703546880) (c:=25703669760) (lo:=1121348359) (mid:=1121353460) (hi:=1121358600) (u:=5101) (v:=5140) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank389149FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25697098026:ℕ).primeCounting=1121084466 := c3 h0 h1
theorem rank389141FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25697626310:ℕ).primeCounting=1121106437 := c8 h0 h1
theorem rank389117FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25699211291:ℕ).primeCounting=1121172660 := c22 h0 h1
theorem rank389111FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25699607566:ℕ).primeCounting=1121189233 := c26 h0 h1
theorem rank389099FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25700400155:ℕ).primeCounting=1121222280 := c34 h0 h1
theorem rank389089FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25701060682:ℕ).primeCounting=1121249933 := c40 h0 h1
theorem rank389083FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25701457015:ℕ).primeCounting=1121266464 := c44 h0 h1
theorem rank389057FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25703174599:ℕ).primeCounting=1121338050 := c59 h0 h1
end ConfirmedCensus25696788480To26200104960
