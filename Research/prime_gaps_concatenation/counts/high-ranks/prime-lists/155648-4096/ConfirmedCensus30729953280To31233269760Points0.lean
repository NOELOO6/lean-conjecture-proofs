module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c32 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733639680=1330403985 :=
  positive_midpoint (a:=30729953280) (b:=30733639680) (c:=30737326080) (lo:=1330251179) (mid:=1330403985) (hi:=1330556820) (u:=152806) (v:=152835) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731796480=1330327601 :=
  positive_midpoint (a:=30729953280) (b:=30731796480) (c:=30733639680) (lo:=1330251179) (mid:=1330327601) (hi:=1330403985) (u:=76422) (v:=76384) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730813440=1330286908 :=
  positive_midpoint (a:=30729953280) (b:=30730813440) (c:=30731796480) (lo:=1330251179) (mid:=1330286908) (hi:=1330327601) (u:=35729) (v:=40693) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730368673=1330268329 :=
  positive_midpoint (a:=30729953280) (b:=30730368673) (c:=30730813440) (lo:=1330251179) (mid:=1330268329) (hi:=1330286908) (u:=17150) (v:=18579) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730199040=1330261359 :=
  positive_midpoint (a:=30729953280) (b:=30730199040) (c:=30730368673) (lo:=1330251179) (mid:=1330261359) (hi:=1330268329) (u:=10180) (v:=6970) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730076160=1330256270 :=
  positive_midpoint (a:=30729953280) (b:=30730076160) (c:=30730199040) (lo:=1330251179) (mid:=1330256270) (hi:=1330261359) (u:=5091) (v:=5089) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730321920=1330266457 :=
  positive_midpoint (a:=30730199040) (b:=30730321920) (c:=30730368673) (lo:=1330261359) (mid:=1330266457) (hi:=1330268329) (u:=5098) (v:=1872) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730567680=1330276551 :=
  positive_midpoint (a:=30730368673) (b:=30730567680) (c:=30730813440) (lo:=1330268329) (mid:=1330276551) (hi:=1330286908) (u:=8222) (v:=10357) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730444800=1330271480 :=
  positive_midpoint (a:=30730368673) (b:=30730444800) (c:=30730567680) (lo:=1330268329) (mid:=1330271480) (hi:=1330276551) (u:=3151) (v:=5071) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730690560=1330281718 :=
  positive_midpoint (a:=30730567680) (b:=30730690560) (c:=30730813440) (lo:=1330276551) (mid:=1330281718) (hi:=1330286908) (u:=5167) (v:=5190) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731304960=1330307158 :=
  positive_midpoint (a:=30730813440) (b:=30731304960) (c:=30731796480) (lo:=1330286908) (mid:=1330307158) (hi:=1330327601) (u:=20250) (v:=20443) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731059200=1330297002 :=
  positive_midpoint (a:=30730813440) (b:=30731059200) (c:=30731304960) (lo:=1330286908) (mid:=1330297002) (hi:=1330307158) (u:=10094) (v:=10156) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30730936320=1330291924 :=
  positive_midpoint (a:=30730813440) (b:=30730936320) (c:=30731059200) (lo:=1330286908) (mid:=1330291924) (hi:=1330297002) (u:=5016) (v:=5078) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731182080=1330302120 :=
  positive_midpoint (a:=30731059200) (b:=30731182080) (c:=30731304960) (lo:=1330297002) (mid:=1330302120) (hi:=1330307158) (u:=5118) (v:=5038) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731550720=1330317390 :=
  positive_midpoint (a:=30731304960) (b:=30731550720) (c:=30731796480) (lo:=1330307158) (mid:=1330317390) (hi:=1330327601) (u:=10232) (v:=10211) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731427840=1330312319 :=
  positive_midpoint (a:=30731304960) (b:=30731427840) (c:=30731550720) (lo:=1330307158) (mid:=1330312319) (hi:=1330317390) (u:=5161) (v:=5071) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731673600=1330322459 :=
  positive_midpoint (a:=30731550720) (b:=30731673600) (c:=30731796480) (lo:=1330317390) (mid:=1330322459) (hi:=1330327601) (u:=5069) (v:=5142) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732779520=1330368377 :=
  positive_midpoint (a:=30731796480) (b:=30732779520) (c:=30733639680) (lo:=1330327601) (mid:=1330368377) (hi:=1330403985) (u:=40776) (v:=35608) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732288000=1330348061 :=
  positive_midpoint (a:=30731796480) (b:=30732288000) (c:=30732779520) (lo:=1330327601) (mid:=1330348061) (hi:=1330368377) (u:=20460) (v:=20316) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732042240=1330337905 :=
  positive_midpoint (a:=30731796480) (b:=30732042240) (c:=30732288000) (lo:=1330327601) (mid:=1330337905) (hi:=1330348061) (u:=10304) (v:=10156) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30731919360=1330332677 :=
  positive_midpoint (a:=30731796480) (b:=30731919360) (c:=30732042240) (lo:=1330327601) (mid:=1330332677) (hi:=1330337905) (u:=5076) (v:=5228) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732165120=1330342948 :=
  positive_midpoint (a:=30732042240) (b:=30732165120) (c:=30732288000) (lo:=1330337905) (mid:=1330342948) (hi:=1330348061) (u:=5043) (v:=5113) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732533760=1330358208 :=
  positive_midpoint (a:=30732288000) (b:=30732533760) (c:=30732779520) (lo:=1330348061) (mid:=1330358208) (hi:=1330368377) (u:=10147) (v:=10169) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732410880=1330353130 :=
  positive_midpoint (a:=30732288000) (b:=30732410880) (c:=30732533760) (lo:=1330348061) (mid:=1330353130) (hi:=1330358208) (u:=5069) (v:=5078) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732656640=1330363248 :=
  positive_midpoint (a:=30732533760) (b:=30732656640) (c:=30732779520) (lo:=1330358208) (mid:=1330363248) (hi:=1330368377) (u:=5040) (v:=5129) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733271040=1330388627 :=
  positive_midpoint (a:=30732779520) (b:=30733271040) (c:=30733639680) (lo:=1330368377) (mid:=1330388627) (hi:=1330403985) (u:=20250) (v:=15358) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733025280=1330378508 :=
  positive_midpoint (a:=30732779520) (b:=30733025280) (c:=30733271040) (lo:=1330368377) (mid:=1330378508) (hi:=1330388627) (u:=10131) (v:=10119) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30732902400=1330373411 :=
  positive_midpoint (a:=30732779520) (b:=30732902400) (c:=30733025280) (lo:=1330368377) (mid:=1330373411) (hi:=1330378508) (u:=5034) (v:=5097) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733148160=1330383544 :=
  positive_midpoint (a:=30733025280) (b:=30733148160) (c:=30733271040) (lo:=1330378508) (mid:=1330383544) (hi:=1330388627) (u:=5036) (v:=5083) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733393920=1330393790 :=
  positive_midpoint (a:=30733271040) (b:=30733393920) (c:=30733639680) (lo:=1330388627) (mid:=1330393790) (hi:=1330403985) (u:=5163) (v:=10195) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733390908=1330393640 :=
  positive_midpoint (a:=30733271040) (b:=30733390908) (c:=30733393920) (lo:=1330388627) (mid:=1330393640) (hi:=1330393790) (u:=5013) (v:=150) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733516800=1330398871 :=
  positive_midpoint (a:=30733393920) (b:=30733516800) (c:=30733639680) (lo:=1330393790) (mid:=1330398871) (hi:=1330403985) (u:=5081) (v:=5114) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735605760=1330485612 :=
  positive_midpoint (a:=30733639680) (b:=30735605760) (c:=30737326080) (lo:=1330403985) (mid:=1330485612) (hi:=1330556820) (u:=81627) (v:=71208) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734622720=1330444841 :=
  positive_midpoint (a:=30733639680) (b:=30734622720) (c:=30735605760) (lo:=1330403985) (mid:=1330444841) (hi:=1330485612) (u:=40856) (v:=40771) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734131200=1330424478 :=
  positive_midpoint (a:=30733639680) (b:=30734131200) (c:=30734622720) (lo:=1330403985) (mid:=1330424478) (hi:=1330444841) (u:=20493) (v:=20363) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733885440=1330414216 :=
  positive_midpoint (a:=30733639680) (b:=30733885440) (c:=30734131200) (lo:=1330403985) (mid:=1330414216) (hi:=1330424478) (u:=10231) (v:=10262) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30733762560=1330409125 :=
  positive_midpoint (a:=30733639680) (b:=30733762560) (c:=30733885440) (lo:=1330403985) (mid:=1330409125) (hi:=1330414216) (u:=5140) (v:=5091) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734008320=1330419356 :=
  positive_midpoint (a:=30733885440) (b:=30734008320) (c:=30734131200) (lo:=1330414216) (mid:=1330419356) (hi:=1330424478) (u:=5140) (v:=5122) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734376960=1330434596 :=
  positive_midpoint (a:=30734131200) (b:=30734376960) (c:=30734622720) (lo:=1330424478) (mid:=1330434596) (hi:=1330444841) (u:=10118) (v:=10245) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734254080=1330429603 :=
  positive_midpoint (a:=30734131200) (b:=30734254080) (c:=30734376960) (lo:=1330424478) (mid:=1330429603) (hi:=1330434596) (u:=5125) (v:=4993) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734499840=1330439744 :=
  positive_midpoint (a:=30734376960) (b:=30734499840) (c:=30734622720) (lo:=1330434596) (mid:=1330439744) (hi:=1330444841) (u:=5148) (v:=5097) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735114240=1330465277 :=
  positive_midpoint (a:=30734622720) (b:=30735114240) (c:=30735605760) (lo:=1330444841) (mid:=1330465277) (hi:=1330485612) (u:=20436) (v:=20335) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734868480=1330455131 :=
  positive_midpoint (a:=30734622720) (b:=30734868480) (c:=30735114240) (lo:=1330444841) (mid:=1330455131) (hi:=1330465277) (u:=10290) (v:=10146) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734745600=1330450002 :=
  positive_midpoint (a:=30734622720) (b:=30734745600) (c:=30734868480) (lo:=1330444841) (mid:=1330450002) (hi:=1330455131) (u:=5161) (v:=5129) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30734991360=1330460177 :=
  positive_midpoint (a:=30734868480) (b:=30734991360) (c:=30735114240) (lo:=1330455131) (mid:=1330460177) (hi:=1330465277) (u:=5046) (v:=5100) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735360000=1330475311 :=
  positive_midpoint (a:=30735114240) (b:=30735360000) (c:=30735605760) (lo:=1330465277) (mid:=1330475311) (hi:=1330485612) (u:=10034) (v:=10301) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735237120=1330470290 :=
  positive_midpoint (a:=30735114240) (b:=30735237120) (c:=30735360000) (lo:=1330465277) (mid:=1330470290) (hi:=1330475311) (u:=5013) (v:=5021) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735482880=1330480501 :=
  positive_midpoint (a:=30735360000) (b:=30735482880) (c:=30735605760) (lo:=1330475311) (mid:=1330480501) (hi:=1330485612) (u:=5190) (v:=5111) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736465920=1330521185 :=
  positive_midpoint (a:=30735605760) (b:=30736465920) (c:=30737326080) (lo:=1330485612) (mid:=1330521185) (hi:=1330556820) (u:=35573) (v:=35635) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736097280=1330505843 :=
  positive_midpoint (a:=30735605760) (b:=30736097280) (c:=30736465920) (lo:=1330485612) (mid:=1330505843) (hi:=1330521185) (u:=20231) (v:=15342) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735851520=1330495792 :=
  positive_midpoint (a:=30735605760) (b:=30735851520) (c:=30736097280) (lo:=1330485612) (mid:=1330495792) (hi:=1330505843) (u:=10180) (v:=10051) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735728640=1330490674 :=
  positive_midpoint (a:=30735605760) (b:=30735728640) (c:=30735851520) (lo:=1330485612) (mid:=1330490674) (hi:=1330495792) (u:=5062) (v:=5118) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30735974400=1330500851 :=
  positive_midpoint (a:=30735851520) (b:=30735974400) (c:=30736097280) (lo:=1330495792) (mid:=1330500851) (hi:=1330505843) (u:=5059) (v:=4992) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736224793=1330511192 :=
  positive_midpoint (a:=30736097280) (b:=30736224793) (c:=30736465920) (lo:=1330505843) (mid:=1330511192) (hi:=1330521185) (u:=5349) (v:=9993) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736220160=1330511002 :=
  positive_midpoint (a:=30736097280) (b:=30736220160) (c:=30736224793) (lo:=1330505843) (mid:=1330511002) (hi:=1330511192) (u:=5159) (v:=190) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736343040=1330516111 :=
  positive_midpoint (a:=30736224793) (b:=30736343040) (c:=30736465920) (lo:=1330511192) (mid:=1330516111) (hi:=1330521185) (u:=4919) (v:=5074) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736834560=1330536316 :=
  positive_midpoint (a:=30736465920) (b:=30736834560) (c:=30737326080) (lo:=1330521185) (mid:=1330536316) (hi:=1330556820) (u:=15131) (v:=20504) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736711680=1330531235 :=
  positive_midpoint (a:=30736465920) (b:=30736711680) (c:=30736834560) (lo:=1330521185) (mid:=1330531235) (hi:=1330536316) (u:=10050) (v:=5081) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736588800=1330526257 :=
  positive_midpoint (a:=30736465920) (b:=30736588800) (c:=30736711680) (lo:=1330521185) (mid:=1330526257) (hi:=1330531235) (u:=5072) (v:=4978) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736791633=1330534529 :=
  positive_midpoint (a:=30736711680) (b:=30736791633) (c:=30736834560) (lo:=1330531235) (mid:=1330534529) (hi:=1330536316) (u:=3294) (v:=1787) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737080320=1330546546 :=
  positive_midpoint (a:=30736834560) (b:=30737080320) (c:=30737326080) (lo:=1330536316) (mid:=1330546546) (hi:=1330556820) (u:=10230) (v:=10274) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30736957440=1330541464 :=
  positive_midpoint (a:=30736834560) (b:=30736957440) (c:=30737080320) (lo:=1330536316) (mid:=1330541464) (hi:=1330546546) (u:=5148) (v:=5082) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737203200=1330551685 :=
  positive_midpoint (a:=30737080320) (b:=30737203200) (c:=30737326080) (lo:=1330546546) (mid:=1330551685) (hi:=1330556820) (u:=5139) (v:=5135) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank325411FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30730368672:ℕ).primeCounting=1330268329 := c4 h0 h1
theorem rank325379FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30733390907:ℕ).primeCounting=1330393640 := c29 h0 h1
theorem rank325349FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30736224792:ℕ).primeCounting=1330511192 := c54 h0 h1
theorem rank325343FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30736791632:ℕ).primeCounting=1330534529 := c59 h0 h1
end ConfirmedCensus30729953280To31233269760
