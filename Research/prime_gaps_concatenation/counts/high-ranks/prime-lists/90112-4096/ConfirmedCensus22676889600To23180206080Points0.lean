module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus22676889600To23180206080Boundaries
import ConfirmedCensus22676889600To23180206080Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22676889600To23180206080
theorem c32 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680314168=994908059 :=
  positive_midpoint (a:=22676889600) (b:=22680314168) (c:=22683648000) (lo:=994764226) (mid:=994908059) (hi:=995047863) (u:=143833) (v:=139804) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678609920=994836607 :=
  positive_midpoint (a:=22676889600) (b:=22678609920) (c:=22680314168) (lo:=994764226) (mid:=994836607) (hi:=994908059) (u:=72381) (v:=71452) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677845333=994804566 :=
  positive_midpoint (a:=22676889600) (b:=22677845333) (c:=22678609920) (lo:=994764226) (mid:=994804566) (hi:=994836607) (u:=40340) (v:=32041) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677381120=994784958 :=
  positive_midpoint (a:=22676889600) (b:=22677381120) (c:=22677845333) (lo:=994764226) (mid:=994784958) (hi:=994804566) (u:=20732) (v:=19608) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677135360=994774627 :=
  positive_midpoint (a:=22676889600) (b:=22677135360) (c:=22677381120) (lo:=994764226) (mid:=994774627) (hi:=994784958) (u:=10401) (v:=10331) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677012480=994769429 :=
  positive_midpoint (a:=22676889600) (b:=22677012480) (c:=22677135360) (lo:=994764226) (mid:=994769429) (hi:=994774627) (u:=5203) (v:=5198) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677258240=994779816 :=
  positive_midpoint (a:=22677135360) (b:=22677258240) (c:=22677381120) (lo:=994774627) (mid:=994779816) (hi:=994784958) (u:=5189) (v:=5142) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677626880=994795295 :=
  positive_midpoint (a:=22677381120) (b:=22677626880) (c:=22677845333) (lo:=994784958) (mid:=994795295) (hi:=994804566) (u:=10337) (v:=9271) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677504000=994790125 :=
  positive_midpoint (a:=22677381120) (b:=22677504000) (c:=22677626880) (lo:=994784958) (mid:=994790125) (hi:=994795295) (u:=5167) (v:=5170) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677749760=994800535 :=
  positive_midpoint (a:=22677626880) (b:=22677749760) (c:=22677845333) (lo:=994795295) (mid:=994800535) (hi:=994804566) (u:=5240) (v:=4031) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678153908=994817577 :=
  positive_midpoint (a:=22677845333) (b:=22678153908) (c:=22678609920) (lo:=994804566) (mid:=994817577) (hi:=994836607) (u:=13011) (v:=19030) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677995520=994810960 :=
  positive_midpoint (a:=22677845333) (b:=22677995520) (c:=22678153908) (lo:=994804566) (mid:=994810960) (hi:=994817577) (u:=6394) (v:=6617) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22677872640=994805737 :=
  positive_midpoint (a:=22677845333) (b:=22677872640) (c:=22677995520) (lo:=994804566) (mid:=994805737) (hi:=994810960) (u:=1171) (v:=5223) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678118400=994816090 :=
  positive_midpoint (a:=22677995520) (b:=22678118400) (c:=22678153908) (lo:=994810960) (mid:=994816090) (hi:=994817577) (u:=5130) (v:=1487) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678364160=994826353 :=
  positive_midpoint (a:=22678153908) (b:=22678364160) (c:=22678609920) (lo:=994817577) (mid:=994826353) (hi:=994836607) (u:=8776) (v:=10254) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678241280=994821233 :=
  positive_midpoint (a:=22678153908) (b:=22678241280) (c:=22678364160) (lo:=994817577) (mid:=994821233) (hi:=994826353) (u:=3656) (v:=5120) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678487040=994831448 :=
  positive_midpoint (a:=22678364160) (b:=22678487040) (c:=22678609920) (lo:=994826353) (mid:=994831448) (hi:=994836607) (u:=5095) (v:=5159) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679347200=994867653 :=
  positive_midpoint (a:=22678609920) (b:=22679347200) (c:=22680314168) (lo:=994836607) (mid:=994867653) (hi:=994908059) (u:=31046) (v:=40406) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678873949=994847760 :=
  positive_midpoint (a:=22678609920) (b:=22678873949) (c:=22679347200) (lo:=994836607) (mid:=994847760) (hi:=994867653) (u:=11153) (v:=19893) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678771083=994843372 :=
  positive_midpoint (a:=22678609920) (b:=22678771083) (c:=22678873949) (lo:=994836607) (mid:=994843372) (hi:=994847760) (u:=6765) (v:=4388) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678732800=994841729 :=
  positive_midpoint (a:=22678609920) (b:=22678732800) (c:=22678771083) (lo:=994836607) (mid:=994841729) (hi:=994843372) (u:=5122) (v:=1643) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678855680=994846972 :=
  positive_midpoint (a:=22678771083) (b:=22678855680) (c:=22678873949) (lo:=994843372) (mid:=994846972) (hi:=994847760) (u:=3600) (v:=788) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679101440=994857405 :=
  positive_midpoint (a:=22678873949) (b:=22679101440) (c:=22679347200) (lo:=994847760) (mid:=994857405) (hi:=994867653) (u:=9645) (v:=10248) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22678978560=994852206 :=
  positive_midpoint (a:=22678873949) (b:=22678978560) (c:=22679101440) (lo:=994847760) (mid:=994852206) (hi:=994857405) (u:=4446) (v:=5199) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679224320=994862486 :=
  positive_midpoint (a:=22679101440) (b:=22679224320) (c:=22679347200) (lo:=994857405) (mid:=994862486) (hi:=994867653) (u:=5081) (v:=5167) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679838720=994888319 :=
  positive_midpoint (a:=22679347200) (b:=22679838720) (c:=22680314168) (lo:=994867653) (mid:=994888319) (hi:=994908059) (u:=20666) (v:=19740) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679592960=994877983 :=
  positive_midpoint (a:=22679347200) (b:=22679592960) (c:=22679838720) (lo:=994867653) (mid:=994877983) (hi:=994888319) (u:=10330) (v:=10336) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679470080=994872789 :=
  positive_midpoint (a:=22679347200) (b:=22679470080) (c:=22679592960) (lo:=994867653) (mid:=994872789) (hi:=994877983) (u:=5136) (v:=5194) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679715840=994883153 :=
  positive_midpoint (a:=22679592960) (b:=22679715840) (c:=22679838720) (lo:=994877983) (mid:=994883153) (hi:=994888319) (u:=5170) (v:=5166) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680084480=994898437 :=
  positive_midpoint (a:=22679838720) (b:=22680084480) (c:=22680314168) (lo:=994888319) (mid:=994898437) (hi:=994908059) (u:=10118) (v:=9622) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22679961600=994893389 :=
  positive_midpoint (a:=22679838720) (b:=22679961600) (c:=22680084480) (lo:=994888319) (mid:=994893389) (hi:=994898437) (u:=5070) (v:=5048) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680207360=994903638 :=
  positive_midpoint (a:=22680084480) (b:=22680207360) (c:=22680314168) (lo:=994898437) (mid:=994903638) (hi:=994908059) (u:=5201) (v:=4421) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681927680=994975555 :=
  positive_midpoint (a:=22680314168) (b:=22681927680) (c:=22683648000) (lo:=994908059) (mid:=994975555) (hi:=995047863) (u:=67496) (v:=72308) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681067520=994939497 :=
  positive_midpoint (a:=22680314168) (b:=22681067520) (c:=22681927680) (lo:=994908059) (mid:=994939497) (hi:=994975555) (u:=31438) (v:=36058) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680698880=994924120 :=
  positive_midpoint (a:=22680314168) (b:=22680698880) (c:=22681067520) (lo:=994908059) (mid:=994924120) (hi:=994939497) (u:=16061) (v:=15377) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680453120=994913830 :=
  positive_midpoint (a:=22680314168) (b:=22680453120) (c:=22680698880) (lo:=994908059) (mid:=994913830) (hi:=994924120) (u:=5771) (v:=10290) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680330240=994908755 :=
  positive_midpoint (a:=22680314168) (b:=22680330240) (c:=22680453120) (lo:=994908059) (mid:=994908755) (hi:=994913830) (u:=696) (v:=5075) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680576000=994918917 :=
  positive_midpoint (a:=22680453120) (b:=22680576000) (c:=22680698880) (lo:=994913830) (mid:=994918917) (hi:=994924120) (u:=5087) (v:=5203) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680821760=994929267 :=
  positive_midpoint (a:=22680698880) (b:=22680821760) (c:=22681067520) (lo:=994924120) (mid:=994929267) (hi:=994939497) (u:=5147) (v:=10230) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680725693=994925276 :=
  positive_midpoint (a:=22680698880) (b:=22680725693) (c:=22680821760) (lo:=994924120) (mid:=994925276) (hi:=994929267) (u:=1156) (v:=3991) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22680944640=994934404 :=
  positive_midpoint (a:=22680821760) (b:=22680944640) (c:=22681067520) (lo:=994929267) (mid:=994934404) (hi:=994939497) (u:=5137) (v:=5093) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681436160=994954914 :=
  positive_midpoint (a:=22681067520) (b:=22681436160) (c:=22681927680) (lo:=994939497) (mid:=994954914) (hi:=994975555) (u:=15417) (v:=20641) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681240120=994946715 :=
  positive_midpoint (a:=22681067520) (b:=22681240120) (c:=22681436160) (lo:=994939497) (mid:=994946715) (hi:=994954914) (u:=7218) (v:=8199) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681190400=994944641 :=
  positive_midpoint (a:=22681067520) (b:=22681190400) (c:=22681240120) (lo:=994939497) (mid:=994944641) (hi:=994946715) (u:=5144) (v:=2074) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681313280=994949792 :=
  positive_midpoint (a:=22681240120) (b:=22681313280) (c:=22681436160) (lo:=994946715) (mid:=994949792) (hi:=994954914) (u:=3077) (v:=5122) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681681920=994965217 :=
  positive_midpoint (a:=22681436160) (b:=22681681920) (c:=22681927680) (lo:=994954914) (mid:=994965217) (hi:=994975555) (u:=10303) (v:=10338) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681559040=994960038 :=
  positive_midpoint (a:=22681436160) (b:=22681559040) (c:=22681681920) (lo:=994954914) (mid:=994960038) (hi:=994965217) (u:=5124) (v:=5179) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22681804800=994970351 :=
  positive_midpoint (a:=22681681920) (b:=22681804800) (c:=22681927680) (lo:=994965217) (mid:=994970351) (hi:=994975555) (u:=5134) (v:=5204) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682787840=995011661 :=
  positive_midpoint (a:=22681927680) (b:=22682787840) (c:=22683648000) (lo:=994975555) (mid:=995011661) (hi:=995047863) (u:=36106) (v:=36202) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682419200=994996189 :=
  positive_midpoint (a:=22681927680) (b:=22682419200) (c:=22682787840) (lo:=994975555) (mid:=994996189) (hi:=995011661) (u:=20634) (v:=15472) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682173440=994985878 :=
  positive_midpoint (a:=22681927680) (b:=22682173440) (c:=22682419200) (lo:=994975555) (mid:=994985878) (hi:=994996189) (u:=10323) (v:=10311) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682050560=994980683 :=
  positive_midpoint (a:=22681927680) (b:=22682050560) (c:=22682173440) (lo:=994975555) (mid:=994980683) (hi:=994985878) (u:=5128) (v:=5195) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682296320=994991061 :=
  positive_midpoint (a:=22682173440) (b:=22682296320) (c:=22682419200) (lo:=994985878) (mid:=994991061) (hi:=994996189) (u:=5183) (v:=5128) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682664960=995006580 :=
  positive_midpoint (a:=22682419200) (b:=22682664960) (c:=22682787840) (lo:=994996189) (mid:=995006580) (hi:=995011661) (u:=10391) (v:=5081) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682542080=995001405 :=
  positive_midpoint (a:=22682419200) (b:=22682542080) (c:=22682664960) (lo:=994996189) (mid:=995001405) (hi:=995006580) (u:=5216) (v:=5175) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682783541=995011482 :=
  positive_midpoint (a:=22682664960) (b:=22682783541) (c:=22682787840) (lo:=995006580) (mid:=995011482) (hi:=995011661) (u:=4902) (v:=179) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683279360=995032441 :=
  positive_midpoint (a:=22682787840) (b:=22683279360) (c:=22683648000) (lo:=995011661) (mid:=995032441) (hi:=995047863) (u:=20780) (v:=15422) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683033600=995022116 :=
  positive_midpoint (a:=22682787840) (b:=22683033600) (c:=22683279360) (lo:=995011661) (mid:=995022116) (hi:=995032441) (u:=10455) (v:=10325) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22682910720=995016873 :=
  positive_midpoint (a:=22682787840) (b:=22682910720) (c:=22683033600) (lo:=995011661) (mid:=995016873) (hi:=995022116) (u:=5212) (v:=5243) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683156480=995027214 :=
  positive_midpoint (a:=22683033600) (b:=22683156480) (c:=22683279360) (lo:=995022116) (mid:=995027214) (hi:=995032441) (u:=5098) (v:=5227) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683503876=995041856 :=
  positive_midpoint (a:=22683279360) (b:=22683503876) (c:=22683648000) (lo:=995032441) (mid:=995041856) (hi:=995047863) (u:=9415) (v:=6007) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683402240=995037619 :=
  positive_midpoint (a:=22683279360) (b:=22683402240) (c:=22683503876) (lo:=995032441) (mid:=995037619) (hi:=995041856) (u:=5178) (v:=4237) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22683525120=995042774 :=
  positive_midpoint (a:=22683503876) (b:=22683525120) (c:=22683648000) (lo:=995041856) (mid:=995042774) (hi:=995047863) (u:=918) (v:=5089) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank440959FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22677845332:ℕ).primeCounting=994804566 := c8 h0 h1
theorem rank440953FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22678153907:ℕ).primeCounting=994817577 := c12 h0 h1
theorem rank440941FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22678771082:ℕ).primeCounting=994843372 := c18 h0 h1
theorem rank440939FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22678873948:ℕ).primeCounting=994847760 := c20 h0 h1
theorem rank440911FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22680314167:ℕ).primeCounting=994908059 := c32 h0 h1
theorem rank440903FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22680725692:ℕ).primeCounting=994925276 := c37 h0 h1
theorem rank440893FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22681240119:ℕ).primeCounting=994946715 := c42 h0 h1
theorem rank440863FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22682783540:ℕ).primeCounting=995011482 := c55 h0 h1
theorem rank440849FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22683503875:ℕ).primeCounting=995041856 := c62 h0 h1
end ConfirmedCensus22676889600To23180206080
