module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Boundaries
import ConfirmedCensus32239902720To32743219200Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem c32 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243712000=1392873135 :=
  positive_midpoint (a:=32239902720) (b:=32243712000) (c:=32247152640) (lo:=1392715326) (mid:=1392873135) (hi:=1393015022) (u:=157809) (v:=141887) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241745920=1392791639 :=
  positive_midpoint (a:=32239902720) (b:=32241745920) (c:=32243712000) (lo:=1392715326) (mid:=1392791639) (hi:=1392873135) (u:=76313) (v:=81496) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240762880=1392751030 :=
  positive_midpoint (a:=32239902720) (b:=32240762880) (c:=32241745920) (lo:=1392715326) (mid:=1392751030) (hi:=1392791639) (u:=35704) (v:=40609) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240394240=1392735712 :=
  positive_midpoint (a:=32239902720) (b:=32240394240) (c:=32240762880) (lo:=1392715326) (mid:=1392735712) (hi:=1392751030) (u:=20386) (v:=15318) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240148480=1392725458 :=
  positive_midpoint (a:=32239902720) (b:=32240148480) (c:=32240394240) (lo:=1392715326) (mid:=1392725458) (hi:=1392735712) (u:=10132) (v:=10254) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240025600=1392720322 :=
  positive_midpoint (a:=32239902720) (b:=32240025600) (c:=32240148480) (lo:=1392715326) (mid:=1392720322) (hi:=1392725458) (u:=4996) (v:=5136) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240271360=1392730578 :=
  positive_midpoint (a:=32240148480) (b:=32240271360) (c:=32240394240) (lo:=1392725458) (mid:=1392730578) (hi:=1392735712) (u:=5120) (v:=5134) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240517120=1392740800 :=
  positive_midpoint (a:=32240394240) (b:=32240517120) (c:=32240762880) (lo:=1392735712) (mid:=1392740800) (hi:=1392751030) (u:=5088) (v:=10230) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240488250=1392739590 :=
  positive_midpoint (a:=32240394240) (b:=32240488250) (c:=32240517120) (lo:=1392735712) (mid:=1392739590) (hi:=1392740800) (u:=3878) (v:=1210) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240640000=1392745894 :=
  positive_midpoint (a:=32240517120) (b:=32240640000) (c:=32240762880) (lo:=1392740800) (mid:=1392745894) (hi:=1392751030) (u:=5094) (v:=5136) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241254400=1392771218 :=
  positive_midpoint (a:=32240762880) (b:=32241254400) (c:=32241745920) (lo:=1392751030) (mid:=1392771218) (hi:=1392791639) (u:=20188) (v:=20421) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241008640=1392761169 :=
  positive_midpoint (a:=32240762880) (b:=32241008640) (c:=32241254400) (lo:=1392751030) (mid:=1392761169) (hi:=1392771218) (u:=10139) (v:=10049) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32240885760=1392756128 :=
  positive_midpoint (a:=32240762880) (b:=32240885760) (c:=32241008640) (lo:=1392751030) (mid:=1392756128) (hi:=1392761169) (u:=5098) (v:=5041) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241131520=1392766227 :=
  positive_midpoint (a:=32241008640) (b:=32241131520) (c:=32241254400) (lo:=1392761169) (mid:=1392766227) (hi:=1392771218) (u:=5058) (v:=4991) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241500160=1392781519 :=
  positive_midpoint (a:=32241254400) (b:=32241500160) (c:=32241745920) (lo:=1392771218) (mid:=1392781519) (hi:=1392791639) (u:=10301) (v:=10120) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241377280=1392776352 :=
  positive_midpoint (a:=32241254400) (b:=32241377280) (c:=32241500160) (lo:=1392771218) (mid:=1392776352) (hi:=1392781519) (u:=5134) (v:=5167) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241623040=1392786578 :=
  positive_midpoint (a:=32241500160) (b:=32241623040) (c:=32241745920) (lo:=1392781519) (mid:=1392786578) (hi:=1392791639) (u:=5059) (v:=5061) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242728960=1392832371 :=
  positive_midpoint (a:=32241745920) (b:=32242728960) (c:=32243712000) (lo:=1392791639) (mid:=1392832371) (hi:=1392873135) (u:=40732) (v:=40764) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242237440=1392811927 :=
  positive_midpoint (a:=32241745920) (b:=32242237440) (c:=32242728960) (lo:=1392791639) (mid:=1392811927) (hi:=1392832371) (u:=20288) (v:=20444) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241991680=1392801792 :=
  positive_midpoint (a:=32241745920) (b:=32241991680) (c:=32242237440) (lo:=1392791639) (mid:=1392801792) (hi:=1392811927) (u:=10153) (v:=10135) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32241868800=1392796622 :=
  positive_midpoint (a:=32241745920) (b:=32241868800) (c:=32241991680) (lo:=1392791639) (mid:=1392796622) (hi:=1392801792) (u:=4983) (v:=5170) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242114560=1392806828 :=
  positive_midpoint (a:=32241991680) (b:=32242114560) (c:=32242237440) (lo:=1392801792) (mid:=1392806828) (hi:=1392811927) (u:=5036) (v:=5099) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242483200=1392822266 :=
  positive_midpoint (a:=32242237440) (b:=32242483200) (c:=32242728960) (lo:=1392811927) (mid:=1392822266) (hi:=1392832371) (u:=10339) (v:=10105) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242360320=1392817105 :=
  positive_midpoint (a:=32242237440) (b:=32242360320) (c:=32242483200) (lo:=1392811927) (mid:=1392817105) (hi:=1392822266) (u:=5178) (v:=5161) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242606080=1392827305 :=
  positive_midpoint (a:=32242483200) (b:=32242606080) (c:=32242728960) (lo:=1392822266) (mid:=1392827305) (hi:=1392832371) (u:=5039) (v:=5066) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243220480=1392852689 :=
  positive_midpoint (a:=32242728960) (b:=32243220480) (c:=32243712000) (lo:=1392832371) (mid:=1392852689) (hi:=1392873135) (u:=20318) (v:=20446) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242974720=1392842604 :=
  positive_midpoint (a:=32242728960) (b:=32242974720) (c:=32243220480) (lo:=1392832371) (mid:=1392842604) (hi:=1392852689) (u:=10233) (v:=10085) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32242851840=1392837472 :=
  positive_midpoint (a:=32242728960) (b:=32242851840) (c:=32242974720) (lo:=1392832371) (mid:=1392837472) (hi:=1392842604) (u:=5101) (v:=5132) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243097600=1392847614 :=
  positive_midpoint (a:=32242974720) (b:=32243097600) (c:=32243220480) (lo:=1392842604) (mid:=1392847614) (hi:=1392852689) (u:=5010) (v:=5075) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243466240=1392862902 :=
  positive_midpoint (a:=32243220480) (b:=32243466240) (c:=32243712000) (lo:=1392852689) (mid:=1392862902) (hi:=1392873135) (u:=10213) (v:=10233) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243343360=1392857748 :=
  positive_midpoint (a:=32243220480) (b:=32243343360) (c:=32243466240) (lo:=1392852689) (mid:=1392857748) (hi:=1392862902) (u:=5059) (v:=5154) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243589120=1392867975 :=
  positive_midpoint (a:=32243466240) (b:=32243589120) (c:=32243712000) (lo:=1392862902) (mid:=1392867975) (hi:=1392873135) (u:=5073) (v:=5160) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245432320=1392943958 :=
  positive_midpoint (a:=32243712000) (b:=32245432320) (c:=32247152640) (lo:=1392873135) (mid:=1392943958) (hi:=1393015022) (u:=70823) (v:=71064) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244646583=1392911740 :=
  positive_midpoint (a:=32243712000) (b:=32244646583) (c:=32245432320) (lo:=1392873135) (mid:=1392911740) (hi:=1392943958) (u:=38605) (v:=32218) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244203520=1392893317 :=
  positive_midpoint (a:=32243712000) (b:=32244203520) (c:=32244646583) (lo:=1392873135) (mid:=1392893317) (hi:=1392911740) (u:=20182) (v:=18423) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243957760=1392883235 :=
  positive_midpoint (a:=32243712000) (b:=32243957760) (c:=32244203520) (lo:=1392873135) (mid:=1392883235) (hi:=1392893317) (u:=10100) (v:=10082) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32243834880=1392878248 :=
  positive_midpoint (a:=32243712000) (b:=32243834880) (c:=32243957760) (lo:=1392873135) (mid:=1392878248) (hi:=1392883235) (u:=5113) (v:=4987) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244080640=1392888249 :=
  positive_midpoint (a:=32243957760) (b:=32244080640) (c:=32244203520) (lo:=1392883235) (mid:=1392888249) (hi:=1392893317) (u:=5014) (v:=5068) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244449280=1392903581 :=
  positive_midpoint (a:=32244203520) (b:=32244449280) (c:=32244646583) (lo:=1392893317) (mid:=1392903581) (hi:=1392911740) (u:=10264) (v:=8159) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244326400=1392898446 :=
  positive_midpoint (a:=32244203520) (b:=32244326400) (c:=32244449280) (lo:=1392893317) (mid:=1392898446) (hi:=1392903581) (u:=5129) (v:=5135) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244572160=1392908660 :=
  positive_midpoint (a:=32244449280) (b:=32244572160) (c:=32244646583) (lo:=1392903581) (mid:=1392908660) (hi:=1392911740) (u:=5079) (v:=3080) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244940800=1392923777 :=
  positive_midpoint (a:=32244646583) (b:=32244940800) (c:=32245432320) (lo:=1392911740) (mid:=1392923777) (hi:=1392943958) (u:=12037) (v:=20181) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244817920=1392918725 :=
  positive_midpoint (a:=32244646583) (b:=32244817920) (c:=32244940800) (lo:=1392911740) (mid:=1392918725) (hi:=1392923777) (u:=6985) (v:=5052) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244695040=1392913716 :=
  positive_midpoint (a:=32244646583) (b:=32244695040) (c:=32244817920) (lo:=1392911740) (mid:=1392913716) (hi:=1392918725) (u:=1976) (v:=5009) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32244854528=1392920223 :=
  positive_midpoint (a:=32244817920) (b:=32244854528) (c:=32244940800) (lo:=1392918725) (mid:=1392920223) (hi:=1392923777) (u:=1498) (v:=3554) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245186560=1392933948 :=
  positive_midpoint (a:=32244940800) (b:=32245186560) (c:=32245432320) (lo:=1392923777) (mid:=1392933948) (hi:=1392943958) (u:=10171) (v:=10010) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245063680=1392928896 :=
  positive_midpoint (a:=32244940800) (b:=32245063680) (c:=32245186560) (lo:=1392923777) (mid:=1392928896) (hi:=1392933948) (u:=5119) (v:=5052) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245309440=1392938934 :=
  positive_midpoint (a:=32245186560) (b:=32245309440) (c:=32245432320) (lo:=1392933948) (mid:=1392938934) (hi:=1392943958) (u:=4986) (v:=5024) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246292480=1392979631 :=
  positive_midpoint (a:=32245432320) (b:=32246292480) (c:=32247152640) (lo:=1392943958) (mid:=1392979631) (hi:=1393015022) (u:=35673) (v:=35391) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245894292=1392963135 :=
  positive_midpoint (a:=32245432320) (b:=32245894292) (c:=32246292480) (lo:=1392943958) (mid:=1392963135) (hi:=1392979631) (u:=19177) (v:=16496) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245678080=1392954181 :=
  positive_midpoint (a:=32245432320) (b:=32245678080) (c:=32245894292) (lo:=1392943958) (mid:=1392954181) (hi:=1392963135) (u:=10223) (v:=8954) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245555200=1392949049 :=
  positive_midpoint (a:=32245432320) (b:=32245555200) (c:=32245678080) (lo:=1392943958) (mid:=1392949049) (hi:=1392954181) (u:=5091) (v:=5132) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245800960=1392959244 :=
  positive_midpoint (a:=32245678080) (b:=32245800960) (c:=32245894292) (lo:=1392954181) (mid:=1392959244) (hi:=1392963135) (u:=5063) (v:=3891) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246046720=1392969419 :=
  positive_midpoint (a:=32245894292) (b:=32246046720) (c:=32246292480) (lo:=1392963135) (mid:=1392969419) (hi:=1392979631) (u:=6284) (v:=10212) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32245923840=1392964337 :=
  positive_midpoint (a:=32245894292) (b:=32245923840) (c:=32246046720) (lo:=1392963135) (mid:=1392964337) (hi:=1392969419) (u:=1202) (v:=5082) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246169600=1392974503 :=
  positive_midpoint (a:=32246046720) (b:=32246169600) (c:=32246292480) (lo:=1392969419) (mid:=1392974503) (hi:=1392979631) (u:=5084) (v:=5128) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246661120=1392994854 :=
  positive_midpoint (a:=32246292480) (b:=32246661120) (c:=32247152640) (lo:=1392979631) (mid:=1392994854) (hi:=1393015022) (u:=15223) (v:=20168) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246518183=1392988970 :=
  positive_midpoint (a:=32246292480) (b:=32246518183) (c:=32246661120) (lo:=1392979631) (mid:=1392988970) (hi:=1392994854) (u:=9339) (v:=5884) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246415360=1392984720 :=
  positive_midpoint (a:=32246292480) (b:=32246415360) (c:=32246518183) (lo:=1392979631) (mid:=1392984720) (hi:=1392988970) (u:=5089) (v:=4250) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246538240=1392989805 :=
  positive_midpoint (a:=32246518183) (b:=32246538240) (c:=32246661120) (lo:=1392988970) (mid:=1392989805) (hi:=1392994854) (u:=835) (v:=5049) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246906880=1393004900 :=
  positive_midpoint (a:=32246661120) (b:=32246906880) (c:=32247152640) (lo:=1392994854) (mid:=1393004900) (hi:=1393015022) (u:=10046) (v:=10122) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32246784000=1392999875 :=
  positive_midpoint (a:=32246661120) (b:=32246784000) (c:=32246906880) (lo:=1392994854) (mid:=1392999875) (hi:=1393004900) (u:=5021) (v:=5025) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247029760=1393009999 :=
  positive_midpoint (a:=32246906880) (b:=32247029760) (c:=32247152640) (lo:=1393004900) (mid:=1393009999) (hi:=1393015022) (u:=5099) (v:=5023) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank310169FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32240488249:ℕ).primeCounting=1392739590 := c5 h0 h1
theorem rank310129FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32244646582:ℕ).primeCounting=1392911740 := c40 h0 h1
theorem rank310127FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32244854527:ℕ).primeCounting=1392920223 := c43 h0 h1
theorem rank310117FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32245894291:ℕ).primeCounting=1392963135 := c52 h0 h1
theorem rank310111FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32246518182:ℕ).primeCounting=1392988970 := c58 h0 h1
end ConfirmedCensus32239902720To32743219200
