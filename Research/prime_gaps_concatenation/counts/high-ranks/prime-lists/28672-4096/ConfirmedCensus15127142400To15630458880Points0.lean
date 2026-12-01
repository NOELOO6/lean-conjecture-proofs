module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c32 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129968640=675726805 :=
  positive_midpoint (a:=15127142400) (b:=15129968640) (c:=15132782601) (lo:=675606633) (mid:=675726805) (hi:=675847020) (u:=120172) (v:=120215) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128494080=675664192 :=
  positive_midpoint (a:=15127142400) (b:=15128494080) (c:=15129968640) (lo:=675606633) (mid:=675664192) (hi:=675726805) (u:=57559) (v:=62613) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127879680=675637911 :=
  positive_midpoint (a:=15127142400) (b:=15127879680) (c:=15128494080) (lo:=675606633) (mid:=675637911) (hi:=675664192) (u:=31278) (v:=26281) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127471640=675620582 :=
  positive_midpoint (a:=15127142400) (b:=15127471640) (c:=15127879680) (lo:=675606633) (mid:=675620582) (hi:=675637911) (u:=13949) (v:=17329) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127265280=675611803 :=
  positive_midpoint (a:=15127142400) (b:=15127265280) (c:=15127471640) (lo:=675606633) (mid:=675611803) (hi:=675620582) (u:=5170) (v:=8779) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127197037=675608929 :=
  positive_midpoint (a:=15127142400) (b:=15127197037) (c:=15127265280) (lo:=675606633) (mid:=675608929) (hi:=675611803) (u:=2296) (v:=2874) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127388160=675617059 :=
  positive_midpoint (a:=15127265280) (b:=15127388160) (c:=15127471640) (lo:=675611803) (mid:=675617059) (hi:=675620582) (u:=5256) (v:=3523) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127633920=675627411 :=
  positive_midpoint (a:=15127471640) (b:=15127633920) (c:=15127879680) (lo:=675620582) (mid:=675627411) (hi:=675637911) (u:=6829) (v:=10500) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127511040=675622190 :=
  positive_midpoint (a:=15127471640) (b:=15127511040) (c:=15127633920) (lo:=675620582) (mid:=675622190) (hi:=675627411) (u:=1608) (v:=5221) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127756800=675632659 :=
  positive_midpoint (a:=15127633920) (b:=15127756800) (c:=15127879680) (lo:=675627411) (mid:=675632659) (hi:=675637911) (u:=5248) (v:=5252) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128158193=675649954 :=
  positive_midpoint (a:=15127879680) (b:=15128158193) (c:=15128494080) (lo:=675637911) (mid:=675649954) (hi:=675664192) (u:=12043) (v:=14238) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128002560=675643272 :=
  positive_midpoint (a:=15127879680) (b:=15128002560) (c:=15128158193) (lo:=675637911) (mid:=675643272) (hi:=675649954) (u:=5361) (v:=6682) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127975106=675642071 :=
  positive_midpoint (a:=15127879680) (b:=15127975106) (c:=15128002560) (lo:=675637911) (mid:=675642071) (hi:=675643272) (u:=4160) (v:=1201) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128125440=675648524 :=
  positive_midpoint (a:=15128002560) (b:=15128125440) (c:=15128158193) (lo:=675643272) (mid:=675648524) (hi:=675649954) (u:=5252) (v:=1430) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128371200=675658939 :=
  positive_midpoint (a:=15128158193) (b:=15128371200) (c:=15128494080) (lo:=675649954) (mid:=675658939) (hi:=675664192) (u:=8985) (v:=5253) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128248320=675653774 :=
  positive_midpoint (a:=15128158193) (b:=15128248320) (c:=15128371200) (lo:=675649954) (mid:=675653774) (hi:=675658939) (u:=3820) (v:=5165) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128387057=675659586 :=
  positive_midpoint (a:=15128371200) (b:=15128387057) (c:=15128494080) (lo:=675658939) (mid:=675659586) (hi:=675664192) (u:=647) (v:=4606) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129231360=675695636 :=
  positive_midpoint (a:=15128494080) (b:=15129231360) (c:=15129968640) (lo:=675664192) (mid:=675695636) (hi:=675726805) (u:=31444) (v:=31169) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128982138=675685029 :=
  positive_midpoint (a:=15128494080) (b:=15128982138) (c:=15129231360) (lo:=675664192) (mid:=675685029) (hi:=675695636) (u:=20837) (v:=10607) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128739840=675674735 :=
  positive_midpoint (a:=15128494080) (b:=15128739840) (c:=15128982138) (lo:=675664192) (mid:=675674735) (hi:=675685029) (u:=10543) (v:=10294) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128616960=675669459 :=
  positive_midpoint (a:=15128494080) (b:=15128616960) (c:=15128739840) (lo:=675664192) (mid:=675669459) (hi:=675674735) (u:=5267) (v:=5276) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128862720=675679918 :=
  positive_midpoint (a:=15128739840) (b:=15128862720) (c:=15128982138) (lo:=675674735) (mid:=675679918) (hi:=675685029) (u:=5183) (v:=5111) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129108480=675690370 :=
  positive_midpoint (a:=15128982138) (b:=15129108480) (c:=15129231360) (lo:=675685029) (mid:=675690370) (hi:=675695636) (u:=5341) (v:=5266) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15128985600=675685164 :=
  positive_midpoint (a:=15128982138) (b:=15128985600) (c:=15129108480) (lo:=675685029) (mid:=675685164) (hi:=675690370) (u:=135) (v:=5206) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129211027=675694761 :=
  positive_midpoint (a:=15129108480) (b:=15129211027) (c:=15129231360) (lo:=675690370) (mid:=675694761) (hi:=675695636) (u:=4391) (v:=875) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129722880=675716406 :=
  positive_midpoint (a:=15129231360) (b:=15129722880) (c:=15129968640) (lo:=675695636) (mid:=675716406) (hi:=675726805) (u:=20770) (v:=10399) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129477120=675706046 :=
  positive_midpoint (a:=15129231360) (b:=15129477120) (c:=15129722880) (lo:=675695636) (mid:=675706046) (hi:=675716406) (u:=10410) (v:=10360) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129354240=675700891 :=
  positive_midpoint (a:=15129231360) (b:=15129354240) (c:=15129477120) (lo:=675695636) (mid:=675700891) (hi:=675706046) (u:=5255) (v:=5155) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129600000=675711154 :=
  positive_midpoint (a:=15129477120) (b:=15129600000) (c:=15129722880) (lo:=675706046) (mid:=675711154) (hi:=675716406) (u:=5108) (v:=5252) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129845760=675721642 :=
  positive_midpoint (a:=15129722880) (b:=15129845760) (c:=15129968640) (lo:=675716406) (mid:=675721642) (hi:=675726805) (u:=5236) (v:=5163) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129760390=675718004 :=
  positive_midpoint (a:=15129722880) (b:=15129760390) (c:=15129845760) (lo:=675716406) (mid:=675718004) (hi:=675721642) (u:=1598) (v:=3638) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15129943520=675725758 :=
  positive_midpoint (a:=15129845760) (b:=15129943520) (c:=15129968640) (lo:=675721642) (mid:=675725758) (hi:=675726805) (u:=4116) (v:=1047) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131197440=675779409 :=
  positive_midpoint (a:=15129968640) (b:=15131197440) (c:=15132782601) (lo:=675726805) (mid:=675779409) (hi:=675847020) (u:=52604) (v:=67611) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130705920=675758322 :=
  positive_midpoint (a:=15129968640) (b:=15130705920) (c:=15131197440) (lo:=675726805) (mid:=675758322) (hi:=675779409) (u:=31517) (v:=21087) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130355579=675743311 :=
  positive_midpoint (a:=15129968640) (b:=15130355579) (c:=15130705920) (lo:=675726805) (mid:=675743311) (hi:=675758322) (u:=16506) (v:=15011) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130214400=675737319 :=
  positive_midpoint (a:=15129968640) (b:=15130214400) (c:=15130355579) (lo:=675726805) (mid:=675737319) (hi:=675743311) (u:=10514) (v:=5992) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130091520=675732098 :=
  positive_midpoint (a:=15129968640) (b:=15130091520) (c:=15130214400) (lo:=675726805) (mid:=675732098) (hi:=675737319) (u:=5293) (v:=5221) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130337280=675742503 :=
  positive_midpoint (a:=15130214400) (b:=15130337280) (c:=15130355579) (lo:=675737319) (mid:=675742503) (hi:=675743311) (u:=5184) (v:=808) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130492937=675749214 :=
  positive_midpoint (a:=15130355579) (b:=15130492937) (c:=15130705920) (lo:=675743311) (mid:=675749214) (hi:=675758322) (u:=5903) (v:=9108) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130460160=675747842 :=
  positive_midpoint (a:=15130355579) (b:=15130460160) (c:=15130492937) (lo:=675743311) (mid:=675747842) (hi:=675749214) (u:=4531) (v:=1372) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130583040=675753122 :=
  positive_midpoint (a:=15130492937) (b:=15130583040) (c:=15130705920) (lo:=675749214) (mid:=675753122) (hi:=675758322) (u:=3908) (v:=5200) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130951680=675768884 :=
  positive_midpoint (a:=15130705920) (b:=15130951680) (c:=15131197440) (lo:=675758322) (mid:=675768884) (hi:=675779409) (u:=10562) (v:=10525) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130859237=675764938 :=
  positive_midpoint (a:=15130705920) (b:=15130859237) (c:=15130951680) (lo:=675758322) (mid:=675764938) (hi:=675768884) (u:=6616) (v:=3946) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130828800=675763610 :=
  positive_midpoint (a:=15130705920) (b:=15130828800) (c:=15130859237) (lo:=675758322) (mid:=675763610) (hi:=675764938) (u:=5288) (v:=1328) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15130905025=675766870 :=
  positive_midpoint (a:=15130859237) (b:=15130905025) (c:=15130951680) (lo:=675764938) (mid:=675766870) (hi:=675768884) (u:=1932) (v:=2014) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131074560=675774170 :=
  positive_midpoint (a:=15130951680) (b:=15131074560) (c:=15131197440) (lo:=675768884) (mid:=675774170) (hi:=675779409) (u:=5286) (v:=5239) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131042393=675772755 :=
  positive_midpoint (a:=15130951680) (b:=15131042393) (c:=15131074560) (lo:=675768884) (mid:=675772755) (hi:=675774170) (u:=3871) (v:=1415) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131179763=675778659 :=
  positive_midpoint (a:=15131074560) (b:=15131179763) (c:=15131197440) (lo:=675774170) (mid:=675778659) (hi:=675779409) (u:=4489) (v:=750) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132004038=675814039 :=
  positive_midpoint (a:=15131197440) (b:=15132004038) (c:=15132782601) (lo:=675779409) (mid:=675814039) (hi:=675847020) (u:=34630) (v:=32981) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131688960=675800538 :=
  positive_midpoint (a:=15131197440) (b:=15131688960) (c:=15132004038) (lo:=675779409) (mid:=675800538) (hi:=675814039) (u:=21129) (v:=13501) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131443200=675789927 :=
  positive_midpoint (a:=15131197440) (b:=15131443200) (c:=15131688960) (lo:=675779409) (mid:=675789927) (hi:=675800538) (u:=10518) (v:=10611) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131320320=675784653 :=
  positive_midpoint (a:=15131197440) (b:=15131320320) (c:=15131443200) (lo:=675779409) (mid:=675784653) (hi:=675789927) (u:=5244) (v:=5274) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131566080=675795256 :=
  positive_midpoint (a:=15131443200) (b:=15131566080) (c:=15131688960) (lo:=675789927) (mid:=675795256) (hi:=675800538) (u:=5329) (v:=5282) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131934720=675811038 :=
  positive_midpoint (a:=15131688960) (b:=15131934720) (c:=15132004038) (lo:=675800538) (mid:=675811038) (hi:=675814039) (u:=10500) (v:=3001) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131811840=675805777 :=
  positive_midpoint (a:=15131688960) (b:=15131811840) (c:=15131934720) (lo:=675800538) (mid:=675805777) (hi:=675811038) (u:=5239) (v:=5261) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15131958242=675812059 :=
  positive_midpoint (a:=15131934720) (b:=15131958242) (c:=15132004038) (lo:=675811038) (mid:=675812059) (hi:=675814039) (u:=1021) (v:=1980) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132416209=675831491 :=
  positive_midpoint (a:=15132004038) (b:=15132416209) (c:=15132782601) (lo:=675814039) (mid:=675831491) (hi:=675847020) (u:=17452) (v:=15529) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132180480=675821483 :=
  positive_midpoint (a:=15132004038) (b:=15132180480) (c:=15132416209) (lo:=675814039) (mid:=675821483) (hi:=675831491) (u:=7444) (v:=10008) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132057600=675816317 :=
  positive_midpoint (a:=15132004038) (b:=15132057600) (c:=15132180480) (lo:=675814039) (mid:=675816317) (hi:=675821483) (u:=2278) (v:=5166) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132303360=675826699 :=
  positive_midpoint (a:=15132180480) (b:=15132303360) (c:=15132416209) (lo:=675821483) (mid:=675826699) (hi:=675831491) (u:=5216) (v:=4792) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132549120=675837097 :=
  positive_midpoint (a:=15132416209) (b:=15132549120) (c:=15132782601) (lo:=675831491) (mid:=675837097) (hi:=675847020) (u:=5606) (v:=9923) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132426240=675831892 :=
  positive_midpoint (a:=15132416209) (b:=15132426240) (c:=15132549120) (lo:=675831491) (mid:=675831892) (hi:=675837097) (u:=401) (v:=5205) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132672000=675842378 :=
  positive_midpoint (a:=15132549120) (b:=15132672000) (c:=15132782601) (lo:=675837097) (mid:=675842378) (hi:=675847020) (u:=5281) (v:=4642) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank661061FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15127197036:ℕ).primeCounting=675608929 := c1 h0 h1
theorem rank661049FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15127471639:ℕ).primeCounting=675620582 := c4 h0 h1
theorem rank661027FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15127975105:ℕ).primeCounting=675642071 := c9 h0 h1
theorem rank661019FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15128158192:ℕ).primeCounting=675649954 := c12 h0 h1
theorem rank661009FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15128387056:ℕ).primeCounting=675659586 := c15 h0 h1
theorem rank660983FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15128982137:ℕ).primeCounting=675685029 := c20 h0 h1
theorem rank660973FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15129211026:ℕ).primeCounting=675694761 := c23 h0 h1
theorem rank660949FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15129760389:ℕ).primeCounting=675718004 := c29 h0 h1
theorem rank660941FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15129943519:ℕ).primeCounting=675725758 := c31 h0 h1
theorem rank660923FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15130355578:ℕ).primeCounting=675743311 := c36 h0 h1
theorem rank660917FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15130492936:ℕ).primeCounting=675749214 := c38 h0 h1
theorem rank660901FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15130859236:ℕ).primeCounting=675764938 := c42 h0 h1
theorem rank660899FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15130905024:ℕ).primeCounting=675766870 := c43 h0 h1
theorem rank660893FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15131042392:ℕ).primeCounting=675772755 := c45 h0 h1
theorem rank660887FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15131179762:ℕ).primeCounting=675778659 := c47 h0 h1
theorem rank660853FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15131958241:ℕ).primeCounting=675812059 := c55 h0 h1
theorem rank660851FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15132004037:ℕ).primeCounting=675814039 := c56 h0 h1
theorem rank660833FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15132416208:ℕ).primeCounting=675831491 := c60 h0 h1
end ConfirmedCensus15127142400To15630458880
