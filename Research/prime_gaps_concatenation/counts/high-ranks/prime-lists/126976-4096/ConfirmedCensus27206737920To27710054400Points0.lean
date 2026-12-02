module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27206737920To27710054400Boundaries
import ConfirmedCensus27206737920To27710054400Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27206737920To27710054400
theorem c32 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210178560=1184134777 :=
  positive_midpoint (a:=27206737920) (b:=27210178560) (c:=27213864960) (lo:=1183991532) (mid:=1184134777) (hi:=1184288334) (u:=143245) (v:=153557) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208458240=1184063009 :=
  positive_midpoint (a:=27206737920) (b:=27208458240) (c:=27210178560) (lo:=1183991532) (mid:=1184063009) (hi:=1184134777) (u:=71477) (v:=71768) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207598080=1184027235 :=
  positive_midpoint (a:=27206737920) (b:=27207598080) (c:=27208458240) (lo:=1183991532) (mid:=1184027235) (hi:=1184063009) (u:=35703) (v:=35774) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207229440=1184011840 :=
  positive_midpoint (a:=27206737920) (b:=27207229440) (c:=27207598080) (lo:=1183991532) (mid:=1184011840) (hi:=1184027235) (u:=20308) (v:=15395) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27206983680=1184001734 :=
  positive_midpoint (a:=27206737920) (b:=27206983680) (c:=27207229440) (lo:=1183991532) (mid:=1184001734) (hi:=1184011840) (u:=10202) (v:=10106) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27206860800=1183996617 :=
  positive_midpoint (a:=27206737920) (b:=27206860800) (c:=27206983680) (lo:=1183991532) (mid:=1183996617) (hi:=1184001734) (u:=5085) (v:=5117) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207106560=1184006824 :=
  positive_midpoint (a:=27206983680) (b:=27207106560) (c:=27207229440) (lo:=1184001734) (mid:=1184006824) (hi:=1184011840) (u:=5090) (v:=5016) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207404768=1184019270 :=
  positive_midpoint (a:=27207229440) (b:=27207404768) (c:=27207598080) (lo:=1184011840) (mid:=1184019270) (hi:=1184027235) (u:=7430) (v:=7965) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207352320=1184017048 :=
  positive_midpoint (a:=27207229440) (b:=27207352320) (c:=27207404768) (lo:=1184011840) (mid:=1184017048) (hi:=1184019270) (u:=5208) (v:=2222) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207475200=1184022188 :=
  positive_midpoint (a:=27207404768) (b:=27207475200) (c:=27207598080) (lo:=1184019270) (mid:=1184022188) (hi:=1184027235) (u:=2918) (v:=5047) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207966720=1184042488 :=
  positive_midpoint (a:=27207598080) (b:=27207966720) (c:=27208458240) (lo:=1184027235) (mid:=1184042488) (hi:=1184063009) (u:=15253) (v:=20521) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207843840=1184037488 :=
  positive_midpoint (a:=27207598080) (b:=27207843840) (c:=27207966720) (lo:=1184027235) (mid:=1184037488) (hi:=1184042488) (u:=10253) (v:=5000) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207720960=1184032402 :=
  positive_midpoint (a:=27207598080) (b:=27207720960) (c:=27207843840) (lo:=1184027235) (mid:=1184032402) (hi:=1184037488) (u:=5167) (v:=5086) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27207848921=1184037716 :=
  positive_midpoint (a:=27207843840) (b:=27207848921) (c:=27207966720) (lo:=1184037488) (mid:=1184037716) (hi:=1184042488) (u:=228) (v:=4772) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208212480=1184052639 :=
  positive_midpoint (a:=27207966720) (b:=27208212480) (c:=27208458240) (lo:=1184042488) (mid:=1184052639) (hi:=1184063009) (u:=10151) (v:=10370) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208089600=1184047618 :=
  positive_midpoint (a:=27207966720) (b:=27208089600) (c:=27208212480) (lo:=1184042488) (mid:=1184047618) (hi:=1184052639) (u:=5130) (v:=5021) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208335360=1184057803 :=
  positive_midpoint (a:=27208212480) (b:=27208335360) (c:=27208458240) (lo:=1184052639) (mid:=1184057803) (hi:=1184063009) (u:=5164) (v:=5206) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209318400=1184098796 :=
  positive_midpoint (a:=27208458240) (b:=27209318400) (c:=27210178560) (lo:=1184063009) (mid:=1184098796) (hi:=1184134777) (u:=35787) (v:=35981) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208826880=1184078254 :=
  positive_midpoint (a:=27208458240) (b:=27208826880) (c:=27209318400) (lo:=1184063009) (mid:=1184078254) (hi:=1184098796) (u:=15245) (v:=20542) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208589208=1184068442 :=
  positive_midpoint (a:=27208458240) (b:=27208589208) (c:=27208826880) (lo:=1184063009) (mid:=1184068442) (hi:=1184078254) (u:=5433) (v:=9812) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208581120=1184068101 :=
  positive_midpoint (a:=27208458240) (b:=27208581120) (c:=27208589208) (lo:=1184063009) (mid:=1184068101) (hi:=1184068442) (u:=5092) (v:=341) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208704000=1184073178 :=
  positive_midpoint (a:=27208589208) (b:=27208704000) (c:=27208826880) (lo:=1184068442) (mid:=1184073178) (hi:=1184078254) (u:=4736) (v:=5076) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209072640=1184088530 :=
  positive_midpoint (a:=27208826880) (b:=27209072640) (c:=27209318400) (lo:=1184078254) (mid:=1184088530) (hi:=1184098796) (u:=10276) (v:=10266) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27208949760=1184083430 :=
  positive_midpoint (a:=27208826880) (b:=27208949760) (c:=27209072640) (lo:=1184078254) (mid:=1184083430) (hi:=1184088530) (u:=5176) (v:=5100) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209195520=1184093655 :=
  positive_midpoint (a:=27209072640) (b:=27209195520) (c:=27209318400) (lo:=1184088530) (mid:=1184093655) (hi:=1184098796) (u:=5125) (v:=5141) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209687040=1184114205 :=
  positive_midpoint (a:=27209318400) (b:=27209687040) (c:=27210178560) (lo:=1184098796) (mid:=1184114205) (hi:=1184134777) (u:=15409) (v:=20572) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209477606=1184105538 :=
  positive_midpoint (a:=27209318400) (b:=27209477606) (c:=27209687040) (lo:=1184098796) (mid:=1184105538) (hi:=1184114205) (u:=6742) (v:=8667) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209441280=1184104018 :=
  positive_midpoint (a:=27209318400) (b:=27209441280) (c:=27209477606) (lo:=1184098796) (mid:=1184104018) (hi:=1184105538) (u:=5222) (v:=1520) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209564160=1184109086 :=
  positive_midpoint (a:=27209477606) (b:=27209564160) (c:=27209687040) (lo:=1184105538) (mid:=1184109086) (hi:=1184114205) (u:=3548) (v:=5119) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209932800=1184124469 :=
  positive_midpoint (a:=27209687040) (b:=27209932800) (c:=27210178560) (lo:=1184114205) (mid:=1184124469) (hi:=1184134777) (u:=10264) (v:=10308) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27209809920=1184119345 :=
  positive_midpoint (a:=27209687040) (b:=27209809920) (c:=27209932800) (lo:=1184114205) (mid:=1184119345) (hi:=1184124469) (u:=5140) (v:=5124) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210055680=1184129550 :=
  positive_midpoint (a:=27209932800) (b:=27210055680) (c:=27210178560) (lo:=1184124469) (mid:=1184129550) (hi:=1184134777) (u:=5081) (v:=5227) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212021760=1184211578 :=
  positive_midpoint (a:=27210178560) (b:=27212021760) (c:=27213864960) (lo:=1184134777) (mid:=1184211578) (hi:=1184288334) (u:=76801) (v:=76756) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211038720=1184170653 :=
  positive_midpoint (a:=27210178560) (b:=27211038720) (c:=27212021760) (lo:=1184134777) (mid:=1184170653) (hi:=1184211578) (u:=35876) (v:=40925) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210670080=1184155266 :=
  positive_midpoint (a:=27210178560) (b:=27210670080) (c:=27211038720) (lo:=1184134777) (mid:=1184155266) (hi:=1184170653) (u:=20489) (v:=15387) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210424320=1184145021 :=
  positive_midpoint (a:=27210178560) (b:=27210424320) (c:=27210670080) (lo:=1184134777) (mid:=1184145021) (hi:=1184155266) (u:=10244) (v:=10245) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210301440=1184139917 :=
  positive_midpoint (a:=27210178560) (b:=27210301440) (c:=27210424320) (lo:=1184134777) (mid:=1184139917) (hi:=1184145021) (u:=5140) (v:=5104) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210547200=1184150161 :=
  positive_midpoint (a:=27210424320) (b:=27210547200) (c:=27210670080) (lo:=1184145021) (mid:=1184150161) (hi:=1184155266) (u:=5140) (v:=5105) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210810311=1184161092 :=
  positive_midpoint (a:=27210670080) (b:=27210810311) (c:=27211038720) (lo:=1184155266) (mid:=1184161092) (hi:=1184170653) (u:=5826) (v:=9561) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210792960=1184160379 :=
  positive_midpoint (a:=27210670080) (b:=27210792960) (c:=27210810311) (lo:=1184155266) (mid:=1184160379) (hi:=1184161092) (u:=5113) (v:=713) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27210915840=1184165474 :=
  positive_midpoint (a:=27210810311) (b:=27210915840) (c:=27211038720) (lo:=1184161092) (mid:=1184165474) (hi:=1184170653) (u:=4382) (v:=5179) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211530240=1184191097 :=
  positive_midpoint (a:=27211038720) (b:=27211530240) (c:=27212021760) (lo:=1184170653) (mid:=1184191097) (hi:=1184211578) (u:=20444) (v:=20481) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211284480=1184180862 :=
  positive_midpoint (a:=27211038720) (b:=27211284480) (c:=27211530240) (lo:=1184170653) (mid:=1184180862) (hi:=1184191097) (u:=10209) (v:=10235) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211161600=1184175732 :=
  positive_midpoint (a:=27211038720) (b:=27211161600) (c:=27211284480) (lo:=1184170653) (mid:=1184175732) (hi:=1184180862) (u:=5079) (v:=5130) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211407360=1184185947 :=
  positive_midpoint (a:=27211284480) (b:=27211407360) (c:=27211530240) (lo:=1184180862) (mid:=1184185947) (hi:=1184191097) (u:=5085) (v:=5150) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211776000=1184201407 :=
  positive_midpoint (a:=27211530240) (b:=27211776000) (c:=27212021760) (lo:=1184191097) (mid:=1184201407) (hi:=1184211578) (u:=10310) (v:=10171) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211653120=1184196232 :=
  positive_midpoint (a:=27211530240) (b:=27211653120) (c:=27211776000) (lo:=1184191097) (mid:=1184196232) (hi:=1184201407) (u:=5135) (v:=5175) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27211898880=1184206504 :=
  positive_midpoint (a:=27211776000) (b:=27211898880) (c:=27212021760) (lo:=1184201407) (mid:=1184206504) (hi:=1184211578) (u:=5097) (v:=5074) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213004800=1184252630 :=
  positive_midpoint (a:=27212021760) (b:=27213004800) (c:=27213864960) (lo:=1184211578) (mid:=1184252630) (hi:=1184288334) (u:=41052) (v:=35704) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212513280=1184232138 :=
  positive_midpoint (a:=27212021760) (b:=27212513280) (c:=27213004800) (lo:=1184211578) (mid:=1184232138) (hi:=1184252630) (u:=20560) (v:=20492) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212267520=1184221878 :=
  positive_midpoint (a:=27212021760) (b:=27212267520) (c:=27212513280) (lo:=1184211578) (mid:=1184221878) (hi:=1184232138) (u:=10300) (v:=10260) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212144640=1184216704 :=
  positive_midpoint (a:=27212021760) (b:=27212144640) (c:=27212267520) (lo:=1184211578) (mid:=1184216704) (hi:=1184221878) (u:=5126) (v:=5174) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212390400=1184227027 :=
  positive_midpoint (a:=27212267520) (b:=27212390400) (c:=27212513280) (lo:=1184221878) (mid:=1184227027) (hi:=1184232138) (u:=5149) (v:=5111) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212759040=1184242366 :=
  positive_midpoint (a:=27212513280) (b:=27212759040) (c:=27213004800) (lo:=1184232138) (mid:=1184242366) (hi:=1184252630) (u:=10228) (v:=10264) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212636160=1184237195 :=
  positive_midpoint (a:=27212513280) (b:=27212636160) (c:=27212759040) (lo:=1184232138) (mid:=1184237195) (hi:=1184242366) (u:=5057) (v:=5171) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27212881920=1184247529 :=
  positive_midpoint (a:=27212759040) (b:=27212881920) (c:=27213004800) (lo:=1184242366) (mid:=1184247529) (hi:=1184252630) (u:=5163) (v:=5101) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213373440=1184267962 :=
  positive_midpoint (a:=27213004800) (b:=27213373440) (c:=27213864960) (lo:=1184252630) (mid:=1184267962) (hi:=1184288334) (u:=15332) (v:=20372) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213179888=1184259917 :=
  positive_midpoint (a:=27213004800) (b:=27213179888) (c:=27213373440) (lo:=1184252630) (mid:=1184259917) (hi:=1184267962) (u:=7287) (v:=8045) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213127680=1184257752 :=
  positive_midpoint (a:=27213004800) (b:=27213127680) (c:=27213179888) (lo:=1184252630) (mid:=1184257752) (hi:=1184259917) (u:=5122) (v:=2165) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213250560=1184262837 :=
  positive_midpoint (a:=27213179888) (b:=27213250560) (c:=27213373440) (lo:=1184259917) (mid:=1184262837) (hi:=1184267962) (u:=2920) (v:=5125) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213619200=1184278133 :=
  positive_midpoint (a:=27213373440) (b:=27213619200) (c:=27213864960) (lo:=1184267962) (mid:=1184278133) (hi:=1184288334) (u:=10171) (v:=10201) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213496320=1184273054 :=
  positive_midpoint (a:=27213373440) (b:=27213496320) (c:=27213619200) (lo:=1184267962) (mid:=1184273054) (hi:=1184278133) (u:=5092) (v:=5079) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213742080=1184283221 :=
  positive_midpoint (a:=27213619200) (b:=27213742080) (c:=27213864960) (lo:=1184278133) (mid:=1184283221) (hi:=1184288334) (u:=5088) (v:=5113) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank367547FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27207404767:ℕ).primeCounting=1184019270 := c6 h0 h1
theorem rank367541FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27207848920:ℕ).primeCounting=1184037716 := c11 h0 h1
theorem rank367531FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27208589207:ℕ).primeCounting=1184068442 := c18 h0 h1
theorem rank367519FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27209477605:ℕ).primeCounting=1184105538 := c26 h0 h1
theorem rank367501FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27210810310:ℕ).primeCounting=1184161092 := c38 h0 h1
theorem rank367469FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27213179887:ℕ).primeCounting=1184259917 := c58 h0 h1
end ConfirmedCensus27206737920To27710054400
