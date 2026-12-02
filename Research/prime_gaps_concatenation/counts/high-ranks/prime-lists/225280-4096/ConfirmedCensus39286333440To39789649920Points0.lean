module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39286333440To39789649920Boundaries
import ConfirmedCensus39286333440To39789649920Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39286333440To39789649920
theorem c32 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290019840=1682861327 :=
  positive_midpoint (a:=39286333440) (b:=39290019840) (c:=39293952000) (lo:=1682709867) (mid:=1682861327) (hi:=1683022395) (u:=151460) (v:=161068) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288176640=1682785503 :=
  positive_midpoint (a:=39286333440) (b:=39288176640) (c:=39290019840) (lo:=1682709867) (mid:=1682785503) (hi:=1682861327) (u:=75636) (v:=75824) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287193600=1682745190 :=
  positive_midpoint (a:=39286333440) (b:=39287193600) (c:=39288176640) (lo:=1682709867) (mid:=1682745190) (hi:=1682785503) (u:=35323) (v:=40313) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286824960=1682730092 :=
  positive_midpoint (a:=39286333440) (b:=39286824960) (c:=39287193600) (lo:=1682709867) (mid:=1682730092) (hi:=1682745190) (u:=20225) (v:=15098) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286579200=1682720084 :=
  positive_midpoint (a:=39286333440) (b:=39286579200) (c:=39286824960) (lo:=1682709867) (mid:=1682720084) (hi:=1682730092) (u:=10217) (v:=10008) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286456320=1682714982 :=
  positive_midpoint (a:=39286333440) (b:=39286456320) (c:=39286579200) (lo:=1682709867) (mid:=1682714982) (hi:=1682720084) (u:=5115) (v:=5102) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286702080=1682725067 :=
  positive_midpoint (a:=39286579200) (b:=39286702080) (c:=39286824960) (lo:=1682720084) (mid:=1682725067) (hi:=1682730092) (u:=4983) (v:=5025) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287019176=1682738051 :=
  positive_midpoint (a:=39286824960) (b:=39287019176) (c:=39287193600) (lo:=1682730092) (mid:=1682738051) (hi:=1682745190) (u:=7959) (v:=7139) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286947840=1682735142 :=
  positive_midpoint (a:=39286824960) (b:=39286947840) (c:=39287019176) (lo:=1682730092) (mid:=1682735142) (hi:=1682738051) (u:=5050) (v:=2909) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287070720=1682740155 :=
  positive_midpoint (a:=39287019176) (b:=39287070720) (c:=39287193600) (lo:=1682738051) (mid:=1682740155) (hi:=1682745190) (u:=2104) (v:=5035) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287685120=1682765441 :=
  positive_midpoint (a:=39287193600) (b:=39287685120) (c:=39288176640) (lo:=1682745190) (mid:=1682765441) (hi:=1682785503) (u:=20251) (v:=20062) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287439360=1682755348 :=
  positive_midpoint (a:=39287193600) (b:=39287439360) (c:=39287685120) (lo:=1682745190) (mid:=1682755348) (hi:=1682765441) (u:=10158) (v:=10093) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287316480=1682750260 :=
  positive_midpoint (a:=39287193600) (b:=39287316480) (c:=39287439360) (lo:=1682745190) (mid:=1682750260) (hi:=1682755348) (u:=5070) (v:=5088) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287562240=1682760377 :=
  positive_midpoint (a:=39287439360) (b:=39287562240) (c:=39287685120) (lo:=1682755348) (mid:=1682760377) (hi:=1682765441) (u:=5029) (v:=5064) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287930880=1682775456 :=
  positive_midpoint (a:=39287685120) (b:=39287930880) (c:=39288176640) (lo:=1682765441) (mid:=1682775456) (hi:=1682785503) (u:=10015) (v:=10047) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39287808000=1682770549 :=
  positive_midpoint (a:=39287685120) (b:=39287808000) (c:=39287930880) (lo:=1682765441) (mid:=1682770549) (hi:=1682775456) (u:=5108) (v:=4907) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288053760=1682780473 :=
  positive_midpoint (a:=39287930880) (b:=39288053760) (c:=39288176640) (lo:=1682775456) (mid:=1682780473) (hi:=1682785503) (u:=5017) (v:=5030) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289159680=1682825802 :=
  positive_midpoint (a:=39288176640) (b:=39289159680) (c:=39290019840) (lo:=1682785503) (mid:=1682825802) (hi:=1682861327) (u:=40299) (v:=35525) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288668160=1682805757 :=
  positive_midpoint (a:=39288176640) (b:=39288668160) (c:=39289159680) (lo:=1682785503) (mid:=1682805757) (hi:=1682825802) (u:=20254) (v:=20045) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288422400=1682795632 :=
  positive_midpoint (a:=39288176640) (b:=39288422400) (c:=39288668160) (lo:=1682785503) (mid:=1682795632) (hi:=1682805757) (u:=10129) (v:=10125) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288299520=1682790512 :=
  positive_midpoint (a:=39288176640) (b:=39288299520) (c:=39288422400) (lo:=1682785503) (mid:=1682790512) (hi:=1682795632) (u:=5009) (v:=5120) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288545280=1682800778 :=
  positive_midpoint (a:=39288422400) (b:=39288545280) (c:=39288668160) (lo:=1682795632) (mid:=1682800778) (hi:=1682805757) (u:=5146) (v:=4979) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288913920=1682815722 :=
  positive_midpoint (a:=39288668160) (b:=39288913920) (c:=39289159680) (lo:=1682805757) (mid:=1682815722) (hi:=1682825802) (u:=9965) (v:=10080) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39288791040=1682810757 :=
  positive_midpoint (a:=39288668160) (b:=39288791040) (c:=39288913920) (lo:=1682805757) (mid:=1682810757) (hi:=1682815722) (u:=5000) (v:=4965) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289036800=1682820743 :=
  positive_midpoint (a:=39288913920) (b:=39289036800) (c:=39289159680) (lo:=1682815722) (mid:=1682820743) (hi:=1682825802) (u:=5021) (v:=5059) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289651200=1682846048 :=
  positive_midpoint (a:=39289159680) (b:=39289651200) (c:=39290019840) (lo:=1682825802) (mid:=1682846048) (hi:=1682861327) (u:=20246) (v:=15279) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289405440=1682835966 :=
  positive_midpoint (a:=39289159680) (b:=39289405440) (c:=39289651200) (lo:=1682825802) (mid:=1682835966) (hi:=1682846048) (u:=10164) (v:=10082) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289282560=1682830810 :=
  positive_midpoint (a:=39289159680) (b:=39289282560) (c:=39289405440) (lo:=1682825802) (mid:=1682830810) (hi:=1682835966) (u:=5008) (v:=5156) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289528320=1682840976 :=
  positive_midpoint (a:=39289405440) (b:=39289528320) (c:=39289651200) (lo:=1682835966) (mid:=1682840976) (hi:=1682846048) (u:=5010) (v:=5072) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289797619=1682852074 :=
  positive_midpoint (a:=39289651200) (b:=39289797619) (c:=39290019840) (lo:=1682846048) (mid:=1682852074) (hi:=1682861327) (u:=6026) (v:=9253) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289774080=1682851104 :=
  positive_midpoint (a:=39289651200) (b:=39289774080) (c:=39289797619) (lo:=1682846048) (mid:=1682851104) (hi:=1682852074) (u:=5056) (v:=970) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39289896960=1682856250 :=
  positive_midpoint (a:=39289797619) (b:=39289896960) (c:=39290019840) (lo:=1682852074) (mid:=1682856250) (hi:=1682861327) (u:=4176) (v:=5077) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291985920=1682941650 :=
  positive_midpoint (a:=39290019840) (b:=39291985920) (c:=39293952000) (lo:=1682861327) (mid:=1682941650) (hi:=1683022395) (u:=80323) (v:=80745) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291002880=1682901443 :=
  positive_midpoint (a:=39290019840) (b:=39291002880) (c:=39291985920) (lo:=1682861327) (mid:=1682901443) (hi:=1682941650) (u:=40116) (v:=40207) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290511360=1682881366 :=
  positive_midpoint (a:=39290019840) (b:=39290511360) (c:=39291002880) (lo:=1682861327) (mid:=1682881366) (hi:=1682901443) (u:=20039) (v:=20077) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290265600=1682871359 :=
  positive_midpoint (a:=39290019840) (b:=39290265600) (c:=39290511360) (lo:=1682861327) (mid:=1682871359) (hi:=1682881366) (u:=10032) (v:=10007) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290142720=1682866354 :=
  positive_midpoint (a:=39290019840) (b:=39290142720) (c:=39290265600) (lo:=1682861327) (mid:=1682866354) (hi:=1682871359) (u:=5027) (v:=5005) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290388480=1682876387 :=
  positive_midpoint (a:=39290265600) (b:=39290388480) (c:=39290511360) (lo:=1682871359) (mid:=1682876387) (hi:=1682881366) (u:=5028) (v:=4979) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290757120=1682891380 :=
  positive_midpoint (a:=39290511360) (b:=39290757120) (c:=39291002880) (lo:=1682881366) (mid:=1682891380) (hi:=1682901443) (u:=10014) (v:=10063) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290634240=1682886361 :=
  positive_midpoint (a:=39290511360) (b:=39290634240) (c:=39290757120) (lo:=1682881366) (mid:=1682886361) (hi:=1682891380) (u:=4995) (v:=5019) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39290880000=1682896410 :=
  positive_midpoint (a:=39290757120) (b:=39290880000) (c:=39291002880) (lo:=1682891380) (mid:=1682896410) (hi:=1682901443) (u:=5030) (v:=5033) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291494400=1682921474 :=
  positive_midpoint (a:=39291002880) (b:=39291494400) (c:=39291985920) (lo:=1682901443) (mid:=1682921474) (hi:=1682941650) (u:=20031) (v:=20176) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291248640=1682911434 :=
  positive_midpoint (a:=39291002880) (b:=39291248640) (c:=39291494400) (lo:=1682901443) (mid:=1682911434) (hi:=1682921474) (u:=9991) (v:=10040) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291125760=1682906401 :=
  positive_midpoint (a:=39291002880) (b:=39291125760) (c:=39291248640) (lo:=1682901443) (mid:=1682906401) (hi:=1682911434) (u:=4958) (v:=5033) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291371520=1682916421 :=
  positive_midpoint (a:=39291248640) (b:=39291371520) (c:=39291494400) (lo:=1682911434) (mid:=1682916421) (hi:=1682921474) (u:=4987) (v:=5053) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291740160=1682931451 :=
  positive_midpoint (a:=39291494400) (b:=39291740160) (c:=39291985920) (lo:=1682921474) (mid:=1682931451) (hi:=1682941650) (u:=9977) (v:=10199) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291617280=1682926470 :=
  positive_midpoint (a:=39291494400) (b:=39291617280) (c:=39291740160) (lo:=1682921474) (mid:=1682926470) (hi:=1682931451) (u:=4996) (v:=4981) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39291863040=1682936573 :=
  positive_midpoint (a:=39291740160) (b:=39291863040) (c:=39291985920) (lo:=1682931451) (mid:=1682936573) (hi:=1682941650) (u:=5122) (v:=5077) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292968960=1682981907 :=
  positive_midpoint (a:=39291985920) (b:=39292968960) (c:=39293952000) (lo:=1682941650) (mid:=1682981907) (hi:=1683022395) (u:=40257) (v:=40488) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292477440=1682961679 :=
  positive_midpoint (a:=39291985920) (b:=39292477440) (c:=39292968960) (lo:=1682941650) (mid:=1682961679) (hi:=1682981907) (u:=20029) (v:=20228) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292231680=1682951661 :=
  positive_midpoint (a:=39291985920) (b:=39292231680) (c:=39292477440) (lo:=1682941650) (mid:=1682951661) (hi:=1682961679) (u:=10011) (v:=10018) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292108800=1682946610 :=
  positive_midpoint (a:=39291985920) (b:=39292108800) (c:=39292231680) (lo:=1682941650) (mid:=1682946610) (hi:=1682951661) (u:=4960) (v:=5051) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292354560=1682956614 :=
  positive_midpoint (a:=39292231680) (b:=39292354560) (c:=39292477440) (lo:=1682951661) (mid:=1682956614) (hi:=1682961679) (u:=4953) (v:=5065) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292723200=1682971780 :=
  positive_midpoint (a:=39292477440) (b:=39292723200) (c:=39292968960) (lo:=1682961679) (mid:=1682971780) (hi:=1682981907) (u:=10101) (v:=10127) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292600320=1682966672 :=
  positive_midpoint (a:=39292477440) (b:=39292600320) (c:=39292723200) (lo:=1682961679) (mid:=1682966672) (hi:=1682971780) (u:=4993) (v:=5108) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39292846080=1682976831 :=
  positive_midpoint (a:=39292723200) (b:=39292846080) (c:=39292968960) (lo:=1682971780) (mid:=1682976831) (hi:=1682981907) (u:=5051) (v:=5076) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293460480=1683002056 :=
  positive_midpoint (a:=39292968960) (b:=39293460480) (c:=39293952000) (lo:=1682981907) (mid:=1683002056) (hi:=1683022395) (u:=20149) (v:=20339) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293214720=1682991987 :=
  positive_midpoint (a:=39292968960) (b:=39293214720) (c:=39293460480) (lo:=1682981907) (mid:=1682991987) (hi:=1683002056) (u:=10080) (v:=10069) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293091840=1682986974 :=
  positive_midpoint (a:=39292968960) (b:=39293091840) (c:=39293214720) (lo:=1682981907) (mid:=1682986974) (hi:=1682991987) (u:=5067) (v:=5013) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293337600=1682997010 :=
  positive_midpoint (a:=39293214720) (b:=39293337600) (c:=39293460480) (lo:=1682991987) (mid:=1682997010) (hi:=1683002056) (u:=5023) (v:=5046) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293706240=1683012232 :=
  positive_midpoint (a:=39293460480) (b:=39293706240) (c:=39293952000) (lo:=1683002056) (mid:=1683012232) (hi:=1683022395) (u:=10176) (v:=10163) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293583360=1683007116 :=
  positive_midpoint (a:=39293460480) (b:=39293583360) (c:=39293706240) (lo:=1683002056) (mid:=1683007116) (hi:=1683012232) (u:=5060) (v:=5116) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293829120=1683017259 :=
  positive_midpoint (a:=39293706240) (b:=39293829120) (c:=39293952000) (lo:=1683012232) (mid:=1683017259) (hi:=1683022395) (u:=5027) (v:=5136) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank254537FromCounts (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : (39287019175:ℕ).primeCounting=1682738051 := c6 h0 h1
theorem rank254519FromCounts (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : (39289797618:ℕ).primeCounting=1682852074 := c30 h0 h1
end ConfirmedCensus39286333440To39789649920
