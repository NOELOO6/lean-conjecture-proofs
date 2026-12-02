module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34253168640To34756485120Boundaries
import ConfirmedCensus34253168640To34756485120Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34253168640To34756485120
theorem c32 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256977920=1475970339 :=
  positive_midpoint (a:=34253168640) (b:=34256977920) (c:=34260541440) (lo:=1475813141) (mid:=1475970339) (hi:=1476117106) (u:=157198) (v:=146767) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255134720=1475894218 :=
  positive_midpoint (a:=34253168640) (b:=34255134720) (c:=34256977920) (lo:=1475813141) (mid:=1475894218) (hi:=1475970339) (u:=81077) (v:=76121) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254151680=1475853943 :=
  positive_midpoint (a:=34253168640) (b:=34254151680) (c:=34255134720) (lo:=1475813141) (mid:=1475853943) (hi:=1475894218) (u:=40802) (v:=40275) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253660160=1475833400 :=
  positive_midpoint (a:=34253168640) (b:=34253660160) (c:=34254151680) (lo:=1475813141) (mid:=1475833400) (hi:=1475853943) (u:=20259) (v:=20543) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253414400=1475823281 :=
  positive_midpoint (a:=34253168640) (b:=34253414400) (c:=34253660160) (lo:=1475813141) (mid:=1475823281) (hi:=1475833400) (u:=10140) (v:=10119) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253291520=1475818228 :=
  positive_midpoint (a:=34253168640) (b:=34253291520) (c:=34253414400) (lo:=1475813141) (mid:=1475818228) (hi:=1475823281) (u:=5087) (v:=5053) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253537280=1475828344 :=
  positive_midpoint (a:=34253414400) (b:=34253537280) (c:=34253660160) (lo:=1475823281) (mid:=1475828344) (hi:=1475833400) (u:=5063) (v:=5056) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253905920=1475843642 :=
  positive_midpoint (a:=34253660160) (b:=34253905920) (c:=34254151680) (lo:=1475833400) (mid:=1475843642) (hi:=1475853943) (u:=10242) (v:=10301) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253783040=1475838513 :=
  positive_midpoint (a:=34253660160) (b:=34253783040) (c:=34253905920) (lo:=1475833400) (mid:=1475838513) (hi:=1475843642) (u:=5113) (v:=5129) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254028800=1475848760 :=
  positive_midpoint (a:=34253905920) (b:=34254028800) (c:=34254151680) (lo:=1475843642) (mid:=1475848760) (hi:=1475853943) (u:=5118) (v:=5183) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254643200=1475874144 :=
  positive_midpoint (a:=34254151680) (b:=34254643200) (c:=34255134720) (lo:=1475853943) (mid:=1475874144) (hi:=1475894218) (u:=20201) (v:=20074) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254397440=1475864147 :=
  positive_midpoint (a:=34254151680) (b:=34254397440) (c:=34254643200) (lo:=1475853943) (mid:=1475864147) (hi:=1475874144) (u:=10204) (v:=9997) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254274560=1475859034 :=
  positive_midpoint (a:=34254151680) (b:=34254274560) (c:=34254397440) (lo:=1475853943) (mid:=1475859034) (hi:=1475864147) (u:=5091) (v:=5113) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254520320=1475869133 :=
  positive_midpoint (a:=34254397440) (b:=34254520320) (c:=34254643200) (lo:=1475864147) (mid:=1475869133) (hi:=1475874144) (u:=4986) (v:=5011) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254888960=1475884237 :=
  positive_midpoint (a:=34254643200) (b:=34254888960) (c:=34255134720) (lo:=1475874144) (mid:=1475884237) (hi:=1475894218) (u:=10093) (v:=9981) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34254766080=1475879185 :=
  positive_midpoint (a:=34254643200) (b:=34254766080) (c:=34254888960) (lo:=1475874144) (mid:=1475879185) (hi:=1475884237) (u:=5041) (v:=5052) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255011840=1475889211 :=
  positive_midpoint (a:=34254888960) (b:=34255011840) (c:=34255134720) (lo:=1475884237) (mid:=1475889211) (hi:=1475894218) (u:=4974) (v:=5007) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255994880=1475929640 :=
  positive_midpoint (a:=34255134720) (b:=34255994880) (c:=34256977920) (lo:=1475894218) (mid:=1475929640) (hi:=1475970339) (u:=35422) (v:=40699) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255608500=1475913703 :=
  positive_midpoint (a:=34255134720) (b:=34255608500) (c:=34255994880) (lo:=1475894218) (mid:=1475913703) (hi:=1475929640) (u:=19485) (v:=15937) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255380480=1475904397 :=
  positive_midpoint (a:=34255134720) (b:=34255380480) (c:=34255608500) (lo:=1475894218) (mid:=1475904397) (hi:=1475913703) (u:=10179) (v:=9306) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255257600=1475899335 :=
  positive_midpoint (a:=34255134720) (b:=34255257600) (c:=34255380480) (lo:=1475894218) (mid:=1475899335) (hi:=1475904397) (u:=5117) (v:=5062) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255503360=1475909355 :=
  positive_midpoint (a:=34255380480) (b:=34255503360) (c:=34255608500) (lo:=1475904397) (mid:=1475909355) (hi:=1475913703) (u:=4958) (v:=4348) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255749120=1475919527 :=
  positive_midpoint (a:=34255608500) (b:=34255749120) (c:=34255994880) (lo:=1475913703) (mid:=1475919527) (hi:=1475929640) (u:=5824) (v:=10113) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255626240=1475914416 :=
  positive_midpoint (a:=34255608500) (b:=34255626240) (c:=34255749120) (lo:=1475913703) (mid:=1475914416) (hi:=1475919527) (u:=713) (v:=5111) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34255872000=1475924616 :=
  positive_midpoint (a:=34255749120) (b:=34255872000) (c:=34255994880) (lo:=1475919527) (mid:=1475924616) (hi:=1475929640) (u:=5089) (v:=5024) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256486400=1475949968 :=
  positive_midpoint (a:=34255994880) (b:=34256486400) (c:=34256977920) (lo:=1475929640) (mid:=1475949968) (hi:=1475970339) (u:=20328) (v:=20371) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256240640=1475939787 :=
  positive_midpoint (a:=34255994880) (b:=34256240640) (c:=34256486400) (lo:=1475929640) (mid:=1475939787) (hi:=1475949968) (u:=10147) (v:=10181) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256117760=1475934725 :=
  positive_midpoint (a:=34255994880) (b:=34256117760) (c:=34256240640) (lo:=1475929640) (mid:=1475934725) (hi:=1475939787) (u:=5085) (v:=5062) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256363520=1475944866 :=
  positive_midpoint (a:=34256240640) (b:=34256363520) (c:=34256486400) (lo:=1475939787) (mid:=1475944866) (hi:=1475949968) (u:=5079) (v:=5102) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256732160=1475960193 :=
  positive_midpoint (a:=34256486400) (b:=34256732160) (c:=34256977920) (lo:=1475949968) (mid:=1475960193) (hi:=1475970339) (u:=10225) (v:=10146) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256609280=1475955058 :=
  positive_midpoint (a:=34256486400) (b:=34256609280) (c:=34256732160) (lo:=1475949968) (mid:=1475955058) (hi:=1475960193) (u:=5090) (v:=5135) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34256855040=1475965354 :=
  positive_midpoint (a:=34256732160) (b:=34256855040) (c:=34256977920) (lo:=1475960193) (mid:=1475965354) (hi:=1475970339) (u:=5161) (v:=4985) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258698240=1476041266 :=
  positive_midpoint (a:=34256977920) (b:=34258698240) (c:=34260541440) (lo:=1475970339) (mid:=1476041266) (hi:=1476117106) (u:=70927) (v:=75840) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257960960=1476011018 :=
  positive_midpoint (a:=34256977920) (b:=34257960960) (c:=34258698240) (lo:=1475970339) (mid:=1476011018) (hi:=1476041266) (u:=40679) (v:=30248) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257469440=1475990738 :=
  positive_midpoint (a:=34256977920) (b:=34257469440) (c:=34257960960) (lo:=1475970339) (mid:=1475990738) (hi:=1476011018) (u:=20399) (v:=20280) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257223680=1475980552 :=
  positive_midpoint (a:=34256977920) (b:=34257223680) (c:=34257469440) (lo:=1475970339) (mid:=1475980552) (hi:=1475990738) (u:=10213) (v:=10186) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257100800=1475975423 :=
  positive_midpoint (a:=34256977920) (b:=34257100800) (c:=34257223680) (lo:=1475970339) (mid:=1475975423) (hi:=1475980552) (u:=5084) (v:=5129) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257346560=1475985652 :=
  positive_midpoint (a:=34257223680) (b:=34257346560) (c:=34257469440) (lo:=1475980552) (mid:=1475985652) (hi:=1475990738) (u:=5100) (v:=5086) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257715200=1476000873 :=
  positive_midpoint (a:=34257469440) (b:=34257715200) (c:=34257960960) (lo:=1475990738) (mid:=1476000873) (hi:=1476011018) (u:=10135) (v:=10145) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257592320=1475995805 :=
  positive_midpoint (a:=34257469440) (b:=34257592320) (c:=34257715200) (lo:=1475990738) (mid:=1475995805) (hi:=1476000873) (u:=5067) (v:=5068) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34257838080=1476005972 :=
  positive_midpoint (a:=34257715200) (b:=34257838080) (c:=34257960960) (lo:=1476000873) (mid:=1476005972) (hi:=1476011018) (u:=5099) (v:=5046) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258329600=1476026048 :=
  positive_midpoint (a:=34257960960) (b:=34258329600) (c:=34258698240) (lo:=1476011018) (mid:=1476026048) (hi:=1476041266) (u:=15030) (v:=15218) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258190277=1476020307 :=
  positive_midpoint (a:=34257960960) (b:=34258190277) (c:=34258329600) (lo:=1476011018) (mid:=1476020307) (hi:=1476026048) (u:=9289) (v:=5741) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258083840=1476015984 :=
  positive_midpoint (a:=34257960960) (b:=34258083840) (c:=34258190277) (lo:=1476011018) (mid:=1476015984) (hi:=1476020307) (u:=4966) (v:=4323) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258206720=1476021010 :=
  positive_midpoint (a:=34258190277) (b:=34258206720) (c:=34258329600) (lo:=1476020307) (mid:=1476021010) (hi:=1476026048) (u:=703) (v:=5038) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258452480=1476031115 :=
  positive_midpoint (a:=34258329600) (b:=34258452480) (c:=34258698240) (lo:=1476026048) (mid:=1476031115) (hi:=1476041266) (u:=5067) (v:=10151) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258425004=1476029981 :=
  positive_midpoint (a:=34258329600) (b:=34258425004) (c:=34258452480) (lo:=1476026048) (mid:=1476029981) (hi:=1476031115) (u:=3933) (v:=1134) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258575360=1476036158 :=
  positive_midpoint (a:=34258452480) (b:=34258575360) (c:=34258698240) (lo:=1476031115) (mid:=1476036158) (hi:=1476041266) (u:=5043) (v:=5108) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259681280=1476081672 :=
  positive_midpoint (a:=34258698240) (b:=34259681280) (c:=34260541440) (lo:=1476041266) (mid:=1476081672) (hi:=1476117106) (u:=40406) (v:=35434) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259189760=1476061504 :=
  positive_midpoint (a:=34258698240) (b:=34259189760) (c:=34259681280) (lo:=1476041266) (mid:=1476061504) (hi:=1476081672) (u:=20238) (v:=20168) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258944000=1476051417 :=
  positive_midpoint (a:=34258698240) (b:=34258944000) (c:=34259189760) (lo:=1476041266) (mid:=1476051417) (hi:=1476061504) (u:=10151) (v:=10087) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34258821120=1476046293 :=
  positive_midpoint (a:=34258698240) (b:=34258821120) (c:=34258944000) (lo:=1476041266) (mid:=1476046293) (hi:=1476051417) (u:=5027) (v:=5124) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259066880=1476056468 :=
  positive_midpoint (a:=34258944000) (b:=34259066880) (c:=34259189760) (lo:=1476051417) (mid:=1476056468) (hi:=1476061504) (u:=5051) (v:=5036) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259435520=1476071604 :=
  positive_midpoint (a:=34259189760) (b:=34259435520) (c:=34259681280) (lo:=1476061504) (mid:=1476071604) (hi:=1476081672) (u:=10100) (v:=10068) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259312640=1476066538 :=
  positive_midpoint (a:=34259189760) (b:=34259312640) (c:=34259435520) (lo:=1476061504) (mid:=1476066538) (hi:=1476071604) (u:=5034) (v:=5066) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259558400=1476076613 :=
  positive_midpoint (a:=34259435520) (b:=34259558400) (c:=34259681280) (lo:=1476071604) (mid:=1476076613) (hi:=1476081672) (u:=5009) (v:=5059) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34260049920=1476096918 :=
  positive_midpoint (a:=34259681280) (b:=34260049920) (c:=34260541440) (lo:=1476081672) (mid:=1476096918) (hi:=1476117106) (u:=15246) (v:=20188) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259833429=1476088008 :=
  positive_midpoint (a:=34259681280) (b:=34259833429) (c:=34260049920) (lo:=1476081672) (mid:=1476088008) (hi:=1476096918) (u:=6336) (v:=8910) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259804160=1476086818 :=
  positive_midpoint (a:=34259681280) (b:=34259804160) (c:=34259833429) (lo:=1476081672) (mid:=1476086818) (hi:=1476088008) (u:=5146) (v:=1190) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34259927040=1476091883 :=
  positive_midpoint (a:=34259833429) (b:=34259927040) (c:=34260049920) (lo:=1476088008) (mid:=1476091883) (hi:=1476096918) (u:=3875) (v:=5035) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34260295680=1476107060 :=
  positive_midpoint (a:=34260049920) (b:=34260295680) (c:=34260541440) (lo:=1476096918) (mid:=1476107060) (hi:=1476117106) (u:=10142) (v:=10046) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34260172800=1476101986 :=
  positive_midpoint (a:=34260049920) (b:=34260172800) (c:=34260295680) (lo:=1476096918) (mid:=1476101986) (hi:=1476107060) (u:=5068) (v:=5074) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34260418560=1476112060 :=
  positive_midpoint (a:=34260295680) (b:=34260418560) (c:=34260541440) (lo:=1476107060) (mid:=1476112060) (hi:=1476117106) (u:=5000) (v:=5046) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank291923FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34255608499:ℕ).primeCounting=1475913703 := c20 h0 h1
theorem rank291901FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34258190276:ℕ).primeCounting=1476020307 := c42 h0 h1
theorem rank291899FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34258425003:ℕ).primeCounting=1476029981 := c45 h0 h1
theorem rank291887FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34259833428:ℕ).primeCounting=1476088008 := c58 h0 h1
end ConfirmedCensus34253168640To34756485120
