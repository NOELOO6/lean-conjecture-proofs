module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Boundaries
import ConfirmedCensus27710054400To28213370880Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem c32 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713495040=1205076156 :=
  positive_midpoint (a:=27710054400) (b:=27713495040) (c:=27716812800) (lo:=1204933133) (mid:=1205076156) (hi:=1205214254) (u:=143023) (v:=138098) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711774720=1205004626 :=
  positive_midpoint (a:=27710054400) (b:=27711774720) (c:=27713495040) (lo:=1204933133) (mid:=1205004626) (hi:=1205076156) (u:=71493) (v:=71530) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710914560=1204969015 :=
  positive_midpoint (a:=27710054400) (b:=27710914560) (c:=27711774720) (lo:=1204933133) (mid:=1204969015) (hi:=1205004626) (u:=35882) (v:=35611) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710545920=1204953627 :=
  positive_midpoint (a:=27710054400) (b:=27710545920) (c:=27710914560) (lo:=1204933133) (mid:=1204953627) (hi:=1204969015) (u:=20494) (v:=15388) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710300160=1204943409 :=
  positive_midpoint (a:=27710054400) (b:=27710300160) (c:=27710545920) (lo:=1204933133) (mid:=1204943409) (hi:=1204953627) (u:=10276) (v:=10218) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710177280=1204938250 :=
  positive_midpoint (a:=27710054400) (b:=27710177280) (c:=27710300160) (lo:=1204933133) (mid:=1204938250) (hi:=1204943409) (u:=5117) (v:=5159) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710423040=1204948541 :=
  positive_midpoint (a:=27710300160) (b:=27710423040) (c:=27710545920) (lo:=1204943409) (mid:=1204948541) (hi:=1204953627) (u:=5132) (v:=5086) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710791680=1204963899 :=
  positive_midpoint (a:=27710545920) (b:=27710791680) (c:=27710914560) (lo:=1204953627) (mid:=1204963899) (hi:=1204969015) (u:=10272) (v:=5116) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710668800=1204958816 :=
  positive_midpoint (a:=27710545920) (b:=27710668800) (c:=27710791680) (lo:=1204953627) (mid:=1204958816) (hi:=1204963899) (u:=5189) (v:=5083) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710886777=1204967838 :=
  positive_midpoint (a:=27710791680) (b:=27710886777) (c:=27710914560) (lo:=1204963899) (mid:=1204967838) (hi:=1204969015) (u:=3939) (v:=1177) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711347520=1204986925 :=
  positive_midpoint (a:=27710914560) (b:=27711347520) (c:=27711774720) (lo:=1204969015) (mid:=1204986925) (hi:=1205004626) (u:=17910) (v:=17701) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711160320=1204979094 :=
  positive_midpoint (a:=27710914560) (b:=27711160320) (c:=27711347520) (lo:=1204969015) (mid:=1204979094) (hi:=1204986925) (u:=10079) (v:=7831) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711037440=1204974082 :=
  positive_midpoint (a:=27710914560) (b:=27711037440) (c:=27711160320) (lo:=1204969015) (mid:=1204974082) (hi:=1204979094) (u:=5067) (v:=5012) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711283200=1204984233 :=
  positive_midpoint (a:=27711160320) (b:=27711283200) (c:=27711347520) (lo:=1204979094) (mid:=1204984233) (hi:=1204986925) (u:=5139) (v:=2692) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711528960=1204994504 :=
  positive_midpoint (a:=27711347520) (b:=27711528960) (c:=27711774720) (lo:=1204986925) (mid:=1204994504) (hi:=1205004626) (u:=7579) (v:=10122) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711406080=1204989367 :=
  positive_midpoint (a:=27711347520) (b:=27711406080) (c:=27711528960) (lo:=1204986925) (mid:=1204989367) (hi:=1204994504) (u:=2442) (v:=5137) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711651840=1204999507 :=
  positive_midpoint (a:=27711528960) (b:=27711651840) (c:=27711774720) (lo:=1204994504) (mid:=1204999507) (hi:=1205004626) (u:=5003) (v:=5119) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712512000=1205035301 :=
  positive_midpoint (a:=27711774720) (b:=27712512000) (c:=27713495040) (lo:=1205004626) (mid:=1205035301) (hi:=1205076156) (u:=30675) (v:=40855) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712143360=1205020118 :=
  positive_midpoint (a:=27711774720) (b:=27712143360) (c:=27712512000) (lo:=1205004626) (mid:=1205020118) (hi:=1205035301) (u:=15492) (v:=15183) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712020480=1205014928 :=
  positive_midpoint (a:=27711774720) (b:=27712020480) (c:=27712143360) (lo:=1205004626) (mid:=1205014928) (hi:=1205020118) (u:=10302) (v:=5190) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27711897600=1205009801 :=
  positive_midpoint (a:=27711774720) (b:=27711897600) (c:=27712020480) (lo:=1205004626) (mid:=1205009801) (hi:=1205014928) (u:=5175) (v:=5127) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712115460=1205018960 :=
  positive_midpoint (a:=27712020480) (b:=27712115460) (c:=27712143360) (lo:=1205014928) (mid:=1205018960) (hi:=1205020118) (u:=4032) (v:=1158) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712269053=1205025303 :=
  positive_midpoint (a:=27712143360) (b:=27712269053) (c:=27712512000) (lo:=1205020118) (mid:=1205025303) (hi:=1205035301) (u:=5185) (v:=9998) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712266240=1205025188 :=
  positive_midpoint (a:=27712143360) (b:=27712266240) (c:=27712269053) (lo:=1205020118) (mid:=1205025188) (hi:=1205025303) (u:=5070) (v:=115) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712389120=1205030199 :=
  positive_midpoint (a:=27712269053) (b:=27712389120) (c:=27712512000) (lo:=1205025303) (mid:=1205030199) (hi:=1205035301) (u:=4896) (v:=5102) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713003520=1205055691 :=
  positive_midpoint (a:=27712512000) (b:=27713003520) (c:=27713495040) (lo:=1205035301) (mid:=1205055691) (hi:=1205076156) (u:=20390) (v:=20465) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712757760=1205045600 :=
  positive_midpoint (a:=27712512000) (b:=27712757760) (c:=27713003520) (lo:=1205035301) (mid:=1205045600) (hi:=1205055691) (u:=10299) (v:=10091) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712634880=1205040468 :=
  positive_midpoint (a:=27712512000) (b:=27712634880) (c:=27712757760) (lo:=1205035301) (mid:=1205040468) (hi:=1205045600) (u:=5167) (v:=5132) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27712880640=1205050628 :=
  positive_midpoint (a:=27712757760) (b:=27712880640) (c:=27713003520) (lo:=1205045600) (mid:=1205050628) (hi:=1205055691) (u:=5028) (v:=5063) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713249280=1205065838 :=
  positive_midpoint (a:=27713003520) (b:=27713249280) (c:=27713495040) (lo:=1205055691) (mid:=1205065838) (hi:=1205076156) (u:=10147) (v:=10318) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713126400=1205060739 :=
  positive_midpoint (a:=27713003520) (b:=27713126400) (c:=27713249280) (lo:=1205055691) (mid:=1205060739) (hi:=1205065838) (u:=5048) (v:=5099) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713372160=1205070977 :=
  positive_midpoint (a:=27713249280) (b:=27713372160) (c:=27713495040) (lo:=1205065838) (mid:=1205070977) (hi:=1205076156) (u:=5139) (v:=5179) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714969600=1205137440 :=
  positive_midpoint (a:=27713495040) (b:=27714969600) (c:=27716812800) (lo:=1205076156) (mid:=1205137440) (hi:=1205214254) (u:=61284) (v:=76814) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714355200=1205111862 :=
  positive_midpoint (a:=27713495040) (b:=27714355200) (c:=27714969600) (lo:=1205076156) (mid:=1205111862) (hi:=1205137440) (u:=35706) (v:=25578) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713986560=1205096614 :=
  positive_midpoint (a:=27713495040) (b:=27713986560) (c:=27714355200) (lo:=1205076156) (mid:=1205096614) (hi:=1205111862) (u:=20458) (v:=15248) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713740800=1205086390 :=
  positive_midpoint (a:=27713495040) (b:=27713740800) (c:=27713986560) (lo:=1205076156) (mid:=1205086390) (hi:=1205096614) (u:=10234) (v:=10224) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713617920=1205081293 :=
  positive_midpoint (a:=27713495040) (b:=27713617920) (c:=27713740800) (lo:=1205076156) (mid:=1205081293) (hi:=1205086390) (u:=5137) (v:=5097) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27713863680=1205091472 :=
  positive_midpoint (a:=27713740800) (b:=27713863680) (c:=27713986560) (lo:=1205086390) (mid:=1205091472) (hi:=1205096614) (u:=5082) (v:=5142) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714112304=1205101797 :=
  positive_midpoint (a:=27713986560) (b:=27714112304) (c:=27714355200) (lo:=1205096614) (mid:=1205101797) (hi:=1205111862) (u:=5183) (v:=10065) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714109440=1205101669 :=
  positive_midpoint (a:=27713986560) (b:=27714109440) (c:=27714112304) (lo:=1205096614) (mid:=1205101669) (hi:=1205101797) (u:=5055) (v:=128) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714232320=1205106787 :=
  positive_midpoint (a:=27714112304) (b:=27714232320) (c:=27714355200) (lo:=1205101797) (mid:=1205106787) (hi:=1205111862) (u:=4990) (v:=5075) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714600960=1205122037 :=
  positive_midpoint (a:=27714355200) (b:=27714600960) (c:=27714969600) (lo:=1205111862) (mid:=1205122037) (hi:=1205137440) (u:=10175) (v:=15403) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714478080=1205116950 :=
  positive_midpoint (a:=27714355200) (b:=27714478080) (c:=27714600960) (lo:=1205111862) (mid:=1205116950) (hi:=1205122037) (u:=5088) (v:=5087) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714419536=1205114504 :=
  positive_midpoint (a:=27714355200) (b:=27714419536) (c:=27714478080) (lo:=1205111862) (mid:=1205114504) (hi:=1205116950) (u:=2642) (v:=2446) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714573155=1205120906 :=
  positive_midpoint (a:=27714478080) (b:=27714573155) (c:=27714600960) (lo:=1205116950) (mid:=1205120906) (hi:=1205122037) (u:=3956) (v:=1131) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714846720=1205132344 :=
  positive_midpoint (a:=27714600960) (b:=27714846720) (c:=27714969600) (lo:=1205122037) (mid:=1205132344) (hi:=1205137440) (u:=10307) (v:=5096) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714723840=1205127198 :=
  positive_midpoint (a:=27714600960) (b:=27714723840) (c:=27714846720) (lo:=1205122037) (mid:=1205127198) (hi:=1205132344) (u:=5161) (v:=5146) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27714880397=1205133766 :=
  positive_midpoint (a:=27714846720) (b:=27714880397) (c:=27714969600) (lo:=1205132344) (mid:=1205133766) (hi:=1205137440) (u:=1422) (v:=3674) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715952640=1205178447 :=
  positive_midpoint (a:=27714969600) (b:=27715952640) (c:=27716812800) (lo:=1205137440) (mid:=1205178447) (hi:=1205214254) (u:=41007) (v:=35807) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715461120=1205157959 :=
  positive_midpoint (a:=27714969600) (b:=27715461120) (c:=27715952640) (lo:=1205137440) (mid:=1205157959) (hi:=1205178447) (u:=20519) (v:=20488) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715215360=1205147620 :=
  positive_midpoint (a:=27714969600) (b:=27715215360) (c:=27715461120) (lo:=1205137440) (mid:=1205147620) (hi:=1205157959) (u:=10180) (v:=10339) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715092480=1205142529 :=
  positive_midpoint (a:=27714969600) (b:=27715092480) (c:=27715215360) (lo:=1205137440) (mid:=1205142529) (hi:=1205147620) (u:=5089) (v:=5091) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715338240=1205152742 :=
  positive_midpoint (a:=27715215360) (b:=27715338240) (c:=27715461120) (lo:=1205147620) (mid:=1205152742) (hi:=1205157959) (u:=5122) (v:=5217) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715706880=1205168246 :=
  positive_midpoint (a:=27715461120) (b:=27715706880) (c:=27715952640) (lo:=1205157959) (mid:=1205168246) (hi:=1205178447) (u:=10287) (v:=10201) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715584000=1205163067 :=
  positive_midpoint (a:=27715461120) (b:=27715584000) (c:=27715706880) (lo:=1205157959) (mid:=1205163067) (hi:=1205168246) (u:=5108) (v:=5179) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715829760=1205173328 :=
  positive_midpoint (a:=27715706880) (b:=27715829760) (c:=27715952640) (lo:=1205168246) (mid:=1205173328) (hi:=1205178447) (u:=5082) (v:=5119) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716321280=1205193790 :=
  positive_midpoint (a:=27715952640) (b:=27716321280) (c:=27716812800) (lo:=1205178447) (mid:=1205193790) (hi:=1205214254) (u:=15343) (v:=20464) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716075520=1205183517 :=
  positive_midpoint (a:=27715952640) (b:=27716075520) (c:=27716321280) (lo:=1205178447) (mid:=1205183517) (hi:=1205193790) (u:=5070) (v:=10273) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27715955799=1205178584 :=
  positive_midpoint (a:=27715952640) (b:=27715955799) (c:=27716075520) (lo:=1205178447) (mid:=1205178584) (hi:=1205183517) (u:=137) (v:=4933) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716198400=1205188638 :=
  positive_midpoint (a:=27716075520) (b:=27716198400) (c:=27716321280) (lo:=1205183517) (mid:=1205188638) (hi:=1205193790) (u:=5121) (v:=5152) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716567040=1205203881 :=
  positive_midpoint (a:=27716321280) (b:=27716567040) (c:=27716812800) (lo:=1205193790) (mid:=1205203881) (hi:=1205214254) (u:=10091) (v:=10373) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716444160=1205198891 :=
  positive_midpoint (a:=27716321280) (b:=27716444160) (c:=27716567040) (lo:=1205193790) (mid:=1205198891) (hi:=1205203881) (u:=5101) (v:=4990) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716689920=1205209034 :=
  positive_midpoint (a:=27716567040) (b:=27716689920) (c:=27716812800) (lo:=1205203881) (mid:=1205209034) (hi:=1205214254) (u:=5153) (v:=5220) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank360869FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27710886776:ℕ).primeCounting=1204967838 := c7 h0 h1
theorem rank360863FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27711347519:ℕ).primeCounting=1204986925 := c12 h0 h1
theorem rank360853FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27712115459:ℕ).primeCounting=1205018960 := c19 h0 h1
theorem rank360851FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27712269052:ℕ).primeCounting=1205025303 := c22 h0 h1
theorem rank360827FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27714112303:ℕ).primeCounting=1205101797 := c38 h0 h1
theorem rank360823FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27714419535:ℕ).primeCounting=1205114504 := c41 h0 h1
theorem rank360821FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27714573154:ℕ).primeCounting=1205120906 := c43 h0 h1
theorem rank360817FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27714880396:ℕ).primeCounting=1205133766 := c47 h0 h1
theorem rank360803FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27715955798:ℕ).primeCounting=1205178584 := c57 h0 h1
end ConfirmedCensus27710054400To28213370880
