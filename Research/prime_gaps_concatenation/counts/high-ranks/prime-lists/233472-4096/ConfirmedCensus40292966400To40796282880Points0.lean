module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c32 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296420469=1724095157 :=
  positive_midpoint (a:=40292966400) (b:=40296420469) (c:=40300216320) (lo:=1723953703) (mid:=1724095157) (hi:=1724250570) (u:=141454) (v:=155413) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294686720=1724024087 :=
  positive_midpoint (a:=40292966400) (b:=40294686720) (c:=40296420469) (lo:=1723953703) (mid:=1724024087) (hi:=1724095157) (u:=70384) (v:=71070) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293822555=1723988839 :=
  positive_midpoint (a:=40292966400) (b:=40293822555) (c:=40294686720) (lo:=1723953703) (mid:=1723988839) (hi:=1724024087) (u:=35136) (v:=35248) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293457920=1723973868 :=
  positive_midpoint (a:=40292966400) (b:=40293457920) (c:=40293822555) (lo:=1723953703) (mid:=1723973868) (hi:=1723988839) (u:=20165) (v:=14971) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293212160=1723963818 :=
  positive_midpoint (a:=40292966400) (b:=40293212160) (c:=40293457920) (lo:=1723953703) (mid:=1723963818) (hi:=1723973868) (u:=10115) (v:=10050) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293089280=1723958753 :=
  positive_midpoint (a:=40292966400) (b:=40293089280) (c:=40293212160) (lo:=1723953703) (mid:=1723958753) (hi:=1723963818) (u:=5050) (v:=5065) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293335040=1723968797 :=
  positive_midpoint (a:=40293212160) (b:=40293335040) (c:=40293457920) (lo:=1723963818) (mid:=1723968797) (hi:=1723973868) (u:=4979) (v:=5071) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293580800=1723978880 :=
  positive_midpoint (a:=40293457920) (b:=40293580800) (c:=40293822555) (lo:=1723973868) (mid:=1723978880) (hi:=1723988839) (u:=5012) (v:=9959) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293497839=1723975492 :=
  positive_midpoint (a:=40293457920) (b:=40293497839) (c:=40293580800) (lo:=1723973868) (mid:=1723975492) (hi:=1723978880) (u:=1624) (v:=3388) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293703680=1723983982 :=
  positive_midpoint (a:=40293580800) (b:=40293703680) (c:=40293822555) (lo:=1723978880) (mid:=1723983982) (hi:=1723988839) (u:=5102) (v:=4857) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294195200=1724004051 :=
  positive_midpoint (a:=40293822555) (b:=40294195200) (c:=40294686720) (lo:=1723988839) (mid:=1724004051) (hi:=1724024087) (u:=15212) (v:=20036) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293949440=1723994067 :=
  positive_midpoint (a:=40293822555) (b:=40293949440) (c:=40294195200) (lo:=1723988839) (mid:=1723994067) (hi:=1724004051) (u:=5228) (v:=9984) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40293826560=1723988986 :=
  positive_midpoint (a:=40293822555) (b:=40293826560) (c:=40293949440) (lo:=1723988839) (mid:=1723988986) (hi:=1723994067) (u:=147) (v:=5081) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294072320=1723999079 :=
  positive_midpoint (a:=40293949440) (b:=40294072320) (c:=40294195200) (lo:=1723994067) (mid:=1723999079) (hi:=1724004051) (u:=5012) (v:=4972) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294440960=1724014024 :=
  positive_midpoint (a:=40294195200) (b:=40294440960) (c:=40294686720) (lo:=1724004051) (mid:=1724014024) (hi:=1724024087) (u:=9973) (v:=10063) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294318080=1724009059 :=
  positive_midpoint (a:=40294195200) (b:=40294318080) (c:=40294440960) (lo:=1724004051) (mid:=1724009059) (hi:=1724014024) (u:=5008) (v:=4965) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294563840=1724019042 :=
  positive_midpoint (a:=40294440960) (b:=40294563840) (c:=40294686720) (lo:=1724014024) (mid:=1724019042) (hi:=1724024087) (u:=5018) (v:=5045) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295546880=1724059372 :=
  positive_midpoint (a:=40294686720) (b:=40295546880) (c:=40296420469) (lo:=1724024087) (mid:=1724059372) (hi:=1724095157) (u:=35285) (v:=35785) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295178240=1724044350 :=
  positive_midpoint (a:=40294686720) (b:=40295178240) (c:=40295546880) (lo:=1724024087) (mid:=1724044350) (hi:=1724059372) (u:=20263) (v:=15022) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294932480=1724034345 :=
  positive_midpoint (a:=40294686720) (b:=40294932480) (c:=40295178240) (lo:=1724024087) (mid:=1724034345) (hi:=1724044350) (u:=10258) (v:=10005) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40294809600=1724029219 :=
  positive_midpoint (a:=40294686720) (b:=40294809600) (c:=40294932480) (lo:=1724024087) (mid:=1724029219) (hi:=1724034345) (u:=5132) (v:=5126) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295055360=1724039308 :=
  positive_midpoint (a:=40294932480) (b:=40295055360) (c:=40295178240) (lo:=1724034345) (mid:=1724039308) (hi:=1724044350) (u:=4963) (v:=5042) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295424000=1724054350 :=
  positive_midpoint (a:=40295178240) (b:=40295424000) (c:=40295546880) (lo:=1724044350) (mid:=1724054350) (hi:=1724059372) (u:=10000) (v:=5022) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295301120=1724049250 :=
  positive_midpoint (a:=40295178240) (b:=40295301120) (c:=40295424000) (lo:=1724044350) (mid:=1724049250) (hi:=1724054350) (u:=4900) (v:=5100) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295446212=1724055282 :=
  positive_midpoint (a:=40295424000) (b:=40295446212) (c:=40295546880) (lo:=1724054350) (mid:=1724055282) (hi:=1724059372) (u:=932) (v:=4090) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296038400=1724079482 :=
  positive_midpoint (a:=40295546880) (b:=40296038400) (c:=40296420469) (lo:=1724059372) (mid:=1724079482) (hi:=1724095157) (u:=20110) (v:=15675) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295792640=1724069438 :=
  positive_midpoint (a:=40295546880) (b:=40295792640) (c:=40296038400) (lo:=1724059372) (mid:=1724069438) (hi:=1724079482) (u:=10066) (v:=10044) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295669760=1724064461 :=
  positive_midpoint (a:=40295546880) (b:=40295669760) (c:=40295792640) (lo:=1724059372) (mid:=1724064461) (hi:=1724069438) (u:=5089) (v:=4977) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40295915520=1724074424 :=
  positive_midpoint (a:=40295792640) (b:=40295915520) (c:=40296038400) (lo:=1724069438) (mid:=1724074424) (hi:=1724079482) (u:=4986) (v:=5058) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296284160=1724089512 :=
  positive_midpoint (a:=40296038400) (b:=40296284160) (c:=40296420469) (lo:=1724079482) (mid:=1724089512) (hi:=1724095157) (u:=10030) (v:=5645) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296161280=1724084503 :=
  positive_midpoint (a:=40296038400) (b:=40296161280) (c:=40296284160) (lo:=1724079482) (mid:=1724084503) (hi:=1724089512) (u:=5021) (v:=5009) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296407040=1724094565 :=
  positive_midpoint (a:=40296284160) (b:=40296407040) (c:=40296420469) (lo:=1724089512) (mid:=1724094565) (hi:=1724095157) (u:=5053) (v:=592) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298373120=1724175237 :=
  positive_midpoint (a:=40296420469) (b:=40298373120) (c:=40300216320) (lo:=1724095157) (mid:=1724175237) (hi:=1724250570) (u:=80080) (v:=75333) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297390080=1724135066 :=
  positive_midpoint (a:=40296420469) (b:=40297390080) (c:=40298373120) (lo:=1724095157) (mid:=1724135066) (hi:=1724175237) (u:=39909) (v:=40171) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296898560=1724114779 :=
  positive_midpoint (a:=40296420469) (b:=40296898560) (c:=40297390080) (lo:=1724095157) (mid:=1724114779) (hi:=1724135066) (u:=19622) (v:=20287) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296652800=1724104736 :=
  positive_midpoint (a:=40296420469) (b:=40296652800) (c:=40296898560) (lo:=1724095157) (mid:=1724104736) (hi:=1724114779) (u:=9579) (v:=10043) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296529920=1724099678 :=
  positive_midpoint (a:=40296420469) (b:=40296529920) (c:=40296652800) (lo:=1724095157) (mid:=1724099678) (hi:=1724104736) (u:=4521) (v:=5058) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40296775680=1724109766 :=
  positive_midpoint (a:=40296652800) (b:=40296775680) (c:=40296898560) (lo:=1724104736) (mid:=1724109766) (hi:=1724114779) (u:=5030) (v:=5013) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297144320=1724124936 :=
  positive_midpoint (a:=40296898560) (b:=40297144320) (c:=40297390080) (lo:=1724114779) (mid:=1724124936) (hi:=1724135066) (u:=10157) (v:=10130) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297021440=1724119835 :=
  positive_midpoint (a:=40296898560) (b:=40297021440) (c:=40297144320) (lo:=1724114779) (mid:=1724119835) (hi:=1724124936) (u:=5056) (v:=5101) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297267200=1724130009 :=
  positive_midpoint (a:=40297144320) (b:=40297267200) (c:=40297390080) (lo:=1724124936) (mid:=1724130009) (hi:=1724135066) (u:=5073) (v:=5057) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297881600=1724155157 :=
  positive_midpoint (a:=40297390080) (b:=40297881600) (c:=40298373120) (lo:=1724135066) (mid:=1724155157) (hi:=1724175237) (u:=20091) (v:=20080) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297635840=1724145129 :=
  positive_midpoint (a:=40297390080) (b:=40297635840) (c:=40297881600) (lo:=1724135066) (mid:=1724145129) (hi:=1724155157) (u:=10063) (v:=10028) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297512960=1724140094 :=
  positive_midpoint (a:=40297390080) (b:=40297512960) (c:=40297635840) (lo:=1724135066) (mid:=1724140094) (hi:=1724145129) (u:=5028) (v:=5035) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40297758720=1724150135 :=
  positive_midpoint (a:=40297635840) (b:=40297758720) (c:=40297881600) (lo:=1724145129) (mid:=1724150135) (hi:=1724155157) (u:=5006) (v:=5022) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298127360=1724165159 :=
  positive_midpoint (a:=40297881600) (b:=40298127360) (c:=40298373120) (lo:=1724155157) (mid:=1724165159) (hi:=1724175237) (u:=10002) (v:=10078) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298004480=1724160145 :=
  positive_midpoint (a:=40297881600) (b:=40298004480) (c:=40298127360) (lo:=1724155157) (mid:=1724160145) (hi:=1724165159) (u:=4988) (v:=5014) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298250240=1724170189 :=
  positive_midpoint (a:=40298127360) (b:=40298250240) (c:=40298373120) (lo:=1724165159) (mid:=1724170189) (hi:=1724175237) (u:=5030) (v:=5048) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299356160=1724215519 :=
  positive_midpoint (a:=40298373120) (b:=40299356160) (c:=40300216320) (lo:=1724175237) (mid:=1724215519) (hi:=1724250570) (u:=40282) (v:=35051) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298864640=1724195349 :=
  positive_midpoint (a:=40298373120) (b:=40298864640) (c:=40299356160) (lo:=1724175237) (mid:=1724195349) (hi:=1724215519) (u:=20112) (v:=20170) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298618880=1724185230 :=
  positive_midpoint (a:=40298373120) (b:=40298618880) (c:=40298864640) (lo:=1724175237) (mid:=1724185230) (hi:=1724195349) (u:=9993) (v:=10119) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298496000=1724180255 :=
  positive_midpoint (a:=40298373120) (b:=40298496000) (c:=40298618880) (lo:=1724175237) (mid:=1724180255) (hi:=1724185230) (u:=5018) (v:=4975) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298741760=1724190315 :=
  positive_midpoint (a:=40298618880) (b:=40298741760) (c:=40298864640) (lo:=1724185230) (mid:=1724190315) (hi:=1724195349) (u:=5085) (v:=5034) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299110400=1724205460 :=
  positive_midpoint (a:=40298864640) (b:=40299110400) (c:=40299356160) (lo:=1724195349) (mid:=1724205460) (hi:=1724215519) (u:=10111) (v:=10059) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40298987520=1724200421 :=
  positive_midpoint (a:=40298864640) (b:=40298987520) (c:=40299110400) (lo:=1724195349) (mid:=1724200421) (hi:=1724205460) (u:=5072) (v:=5039) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299233280=1724210584 :=
  positive_midpoint (a:=40299110400) (b:=40299233280) (c:=40299356160) (lo:=1724205460) (mid:=1724210584) (hi:=1724215519) (u:=5124) (v:=4935) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299724800=1724230665 :=
  positive_midpoint (a:=40299356160) (b:=40299724800) (c:=40300216320) (lo:=1724215519) (mid:=1724230665) (hi:=1724250570) (u:=15146) (v:=19905) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299601920=1724225658 :=
  positive_midpoint (a:=40299356160) (b:=40299601920) (c:=40299724800) (lo:=1724215519) (mid:=1724225658) (hi:=1724230665) (u:=10139) (v:=5007) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299479040=1724220574 :=
  positive_midpoint (a:=40299356160) (b:=40299479040) (c:=40299601920) (lo:=1724215519) (mid:=1724220574) (hi:=1724225658) (u:=5055) (v:=5084) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299668334=1724228391 :=
  positive_midpoint (a:=40299601920) (b:=40299668334) (c:=40299724800) (lo:=1724225658) (mid:=1724228391) (hi:=1724230665) (u:=2733) (v:=2274) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299970560=1724240708 :=
  positive_midpoint (a:=40299724800) (b:=40299970560) (c:=40300216320) (lo:=1724230665) (mid:=1724240708) (hi:=1724250570) (u:=10043) (v:=9862) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40299847680=1724235706 :=
  positive_midpoint (a:=40299724800) (b:=40299847680) (c:=40299970560) (lo:=1724230665) (mid:=1724235706) (hi:=1724240708) (u:=5041) (v:=5002) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40300093440=1724245588 :=
  positive_midpoint (a:=40299970560) (b:=40300093440) (c:=40300216320) (lo:=1724240708) (mid:=1724245588) (hi:=1724250570) (u:=4880) (v:=4982) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank248179FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40293497838:ℕ).primeCounting=1723975492 := c5 h0 h1
theorem rank248177FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40293822554:ℕ).primeCounting=1723988839 := c8 h0 h1
theorem rank248167FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40295446211:ℕ).primeCounting=1724055282 := c23 h0 h1
theorem rank248161FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40296420468:ℕ).primeCounting=1724095157 := c32 h0 h1
theorem rank248141FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40299668333:ℕ).primeCounting=1724228391 := c59 h0 h1
end ConfirmedCensus40292966400To40796282880
