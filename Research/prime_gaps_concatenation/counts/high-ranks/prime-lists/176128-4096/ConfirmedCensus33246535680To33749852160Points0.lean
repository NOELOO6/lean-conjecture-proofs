module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33246535680To33749852160Boundaries
import ConfirmedCensus33246535680To33749852160Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33246535680To33749852160
theorem c32 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250099200=1434439706 :=
  positive_midpoint (a:=33246535680) (b:=33250099200) (c:=33253416960) (lo:=1434292890) (mid:=1434439706) (hi:=1434576639) (u:=146816) (v:=136933) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248378880=1434368714 :=
  positive_midpoint (a:=33246535680) (b:=33248378880) (c:=33250099200) (lo:=1434292890) (mid:=1434368714) (hi:=1434439706) (u:=75824) (v:=70992) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247395840=1434328269 :=
  positive_midpoint (a:=33246535680) (b:=33247395840) (c:=33248378880) (lo:=1434292890) (mid:=1434328269) (hi:=1434368714) (u:=35379) (v:=40445) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247001952=1434312046 :=
  positive_midpoint (a:=33246535680) (b:=33247001952) (c:=33247395840) (lo:=1434292890) (mid:=1434312046) (hi:=1434328269) (u:=19156) (v:=16223) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33246781440=1434302981 :=
  positive_midpoint (a:=33246535680) (b:=33246781440) (c:=33247001952) (lo:=1434292890) (mid:=1434302981) (hi:=1434312046) (u:=10091) (v:=9065) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33246658560=1434297963 :=
  positive_midpoint (a:=33246535680) (b:=33246658560) (c:=33246781440) (lo:=1434292890) (mid:=1434297963) (hi:=1434302981) (u:=5073) (v:=5018) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33246904320=1434308042 :=
  positive_midpoint (a:=33246781440) (b:=33246904320) (c:=33247001952) (lo:=1434302981) (mid:=1434308042) (hi:=1434312046) (u:=5061) (v:=4004) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247150080=1434318232 :=
  positive_midpoint (a:=33247001952) (b:=33247150080) (c:=33247395840) (lo:=1434312046) (mid:=1434318232) (hi:=1434328269) (u:=6186) (v:=10037) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247027200=1434313109 :=
  positive_midpoint (a:=33247001952) (b:=33247027200) (c:=33247150080) (lo:=1434312046) (mid:=1434313109) (hi:=1434318232) (u:=1063) (v:=5123) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247272960=1434323171 :=
  positive_midpoint (a:=33247150080) (b:=33247272960) (c:=33247395840) (lo:=1434318232) (mid:=1434323171) (hi:=1434328269) (u:=4939) (v:=5098) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247887360=1434348653 :=
  positive_midpoint (a:=33247395840) (b:=33247887360) (c:=33248378880) (lo:=1434328269) (mid:=1434348653) (hi:=1434368714) (u:=20384) (v:=20061) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247641600=1434338507 :=
  positive_midpoint (a:=33247395840) (b:=33247641600) (c:=33247887360) (lo:=1434328269) (mid:=1434338507) (hi:=1434348653) (u:=10238) (v:=10146) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247518720=1434333350 :=
  positive_midpoint (a:=33247395840) (b:=33247518720) (c:=33247641600) (lo:=1434328269) (mid:=1434333350) (hi:=1434338507) (u:=5081) (v:=5157) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33247764480=1434343621 :=
  positive_midpoint (a:=33247641600) (b:=33247764480) (c:=33247887360) (lo:=1434338507) (mid:=1434343621) (hi:=1434348653) (u:=5114) (v:=5032) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248133120=1434358777 :=
  positive_midpoint (a:=33247887360) (b:=33248133120) (c:=33248378880) (lo:=1434348653) (mid:=1434358777) (hi:=1434368714) (u:=10124) (v:=9937) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248010240=1434353721 :=
  positive_midpoint (a:=33247887360) (b:=33248010240) (c:=33248133120) (lo:=1434348653) (mid:=1434353721) (hi:=1434358777) (u:=5068) (v:=5056) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248256000=1434363705 :=
  positive_midpoint (a:=33248133120) (b:=33248256000) (c:=33248378880) (lo:=1434358777) (mid:=1434363705) (hi:=1434368714) (u:=4928) (v:=5009) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249239040=1434404328 :=
  positive_midpoint (a:=33248378880) (b:=33249239040) (c:=33250099200) (lo:=1434368714) (mid:=1434404328) (hi:=1434439706) (u:=35614) (v:=35378) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248870400=1434389052 :=
  positive_midpoint (a:=33248378880) (b:=33248870400) (c:=33249239040) (lo:=1434368714) (mid:=1434389052) (hi:=1434404328) (u:=20338) (v:=15276) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248624640=1434378812 :=
  positive_midpoint (a:=33248378880) (b:=33248624640) (c:=33248870400) (lo:=1434368714) (mid:=1434378812) (hi:=1434389052) (u:=10098) (v:=10240) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248501760=1434373807 :=
  positive_midpoint (a:=33248378880) (b:=33248501760) (c:=33248624640) (lo:=1434368714) (mid:=1434373807) (hi:=1434378812) (u:=5093) (v:=5005) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248747520=1434383911 :=
  positive_midpoint (a:=33248624640) (b:=33248747520) (c:=33248870400) (lo:=1434378812) (mid:=1434383911) (hi:=1434389052) (u:=5099) (v:=5141) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248993280=1434394157 :=
  positive_midpoint (a:=33248870400) (b:=33248993280) (c:=33249239040) (lo:=1434389052) (mid:=1434394157) (hi:=1434404328) (u:=5105) (v:=10171) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33248991725=1434394081 :=
  positive_midpoint (a:=33248870400) (b:=33248991725) (c:=33248993280) (lo:=1434389052) (mid:=1434394081) (hi:=1434394157) (u:=5029) (v:=76) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249116160=1434399263 :=
  positive_midpoint (a:=33248993280) (b:=33249116160) (c:=33249239040) (lo:=1434394157) (mid:=1434399263) (hi:=1434404328) (u:=5106) (v:=5065) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249607680=1434419539 :=
  positive_midpoint (a:=33249239040) (b:=33249607680) (c:=33250099200) (lo:=1434404328) (mid:=1434419539) (hi:=1434439706) (u:=15211) (v:=20167) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249433929=1434412327 :=
  positive_midpoint (a:=33249239040) (b:=33249433929) (c:=33249607680) (lo:=1434404328) (mid:=1434412327) (hi:=1434419539) (u:=7999) (v:=7212) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249361920=1434409386 :=
  positive_midpoint (a:=33249239040) (b:=33249361920) (c:=33249433929) (lo:=1434404328) (mid:=1434409386) (hi:=1434412327) (u:=5058) (v:=2941) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249484800=1434414443 :=
  positive_midpoint (a:=33249433929) (b:=33249484800) (c:=33249607680) (lo:=1434412327) (mid:=1434414443) (hi:=1434419539) (u:=2116) (v:=5096) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249853440=1434429624 :=
  positive_midpoint (a:=33249607680) (b:=33249853440) (c:=33250099200) (lo:=1434419539) (mid:=1434429624) (hi:=1434439706) (u:=10085) (v:=10082) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249730560=1434424546 :=
  positive_midpoint (a:=33249607680) (b:=33249730560) (c:=33249853440) (lo:=1434419539) (mid:=1434424546) (hi:=1434429624) (u:=5007) (v:=5078) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33249976320=1434434699 :=
  positive_midpoint (a:=33249853440) (b:=33249976320) (c:=33250099200) (lo:=1434429624) (mid:=1434434699) (hi:=1434439706) (u:=5075) (v:=5007) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251696640=1434505515 :=
  positive_midpoint (a:=33250099200) (b:=33251696640) (c:=33253416960) (lo:=1434439706) (mid:=1434505515) (hi:=1434576639) (u:=65809) (v:=71124) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250959360=1434475190 :=
  positive_midpoint (a:=33250099200) (b:=33250959360) (c:=33251696640) (lo:=1434439706) (mid:=1434475190) (hi:=1434505515) (u:=35484) (v:=30325) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250467840=1434454941 :=
  positive_midpoint (a:=33250099200) (b:=33250467840) (c:=33250959360) (lo:=1434439706) (mid:=1434454941) (hi:=1434475190) (u:=15235) (v:=20249) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250318372=1434448700 :=
  positive_midpoint (a:=33250099200) (b:=33250318372) (c:=33250467840) (lo:=1434439706) (mid:=1434448700) (hi:=1434454941) (u:=8994) (v:=6241) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250222080=1434444684 :=
  positive_midpoint (a:=33250099200) (b:=33250222080) (c:=33250318372) (lo:=1434439706) (mid:=1434444684) (hi:=1434448700) (u:=4978) (v:=4016) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250344960=1434449818 :=
  positive_midpoint (a:=33250318372) (b:=33250344960) (c:=33250467840) (lo:=1434448700) (mid:=1434449818) (hi:=1434454941) (u:=1118) (v:=5123) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250713600=1434465080 :=
  positive_midpoint (a:=33250467840) (b:=33250713600) (c:=33250959360) (lo:=1434454941) (mid:=1434465080) (hi:=1434475190) (u:=10139) (v:=10110) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250590720=1434460037 :=
  positive_midpoint (a:=33250467840) (b:=33250590720) (c:=33250713600) (lo:=1434454941) (mid:=1434460037) (hi:=1434465080) (u:=5096) (v:=5043) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250836480=1434470156 :=
  positive_midpoint (a:=33250713600) (b:=33250836480) (c:=33250959360) (lo:=1434465080) (mid:=1434470156) (hi:=1434475190) (u:=5076) (v:=5034) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251328000=1434490354 :=
  positive_midpoint (a:=33250959360) (b:=33251328000) (c:=33251696640) (lo:=1434475190) (mid:=1434490354) (hi:=1434505515) (u:=15164) (v:=15161) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251082240=1434480248 :=
  positive_midpoint (a:=33250959360) (b:=33251082240) (c:=33251328000) (lo:=1434475190) (mid:=1434480248) (hi:=1434490354) (u:=5058) (v:=10106) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33250981736=1434476116 :=
  positive_midpoint (a:=33250959360) (b:=33250981736) (c:=33251082240) (lo:=1434475190) (mid:=1434476116) (hi:=1434480248) (u:=926) (v:=4132) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251205120=1434485308 :=
  positive_midpoint (a:=33251082240) (b:=33251205120) (c:=33251328000) (lo:=1434480248) (mid:=1434485308) (hi:=1434490354) (u:=5060) (v:=5046) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251450880=1434495363 :=
  positive_midpoint (a:=33251328000) (b:=33251450880) (c:=33251696640) (lo:=1434490354) (mid:=1434495363) (hi:=1434505515) (u:=5009) (v:=10152) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251423993=1434494284 :=
  positive_midpoint (a:=33251328000) (b:=33251423993) (c:=33251450880) (lo:=1434490354) (mid:=1434494284) (hi:=1434495363) (u:=3930) (v:=1079) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251573760=1434500441 :=
  positive_midpoint (a:=33251450880) (b:=33251573760) (c:=33251696640) (lo:=1434495363) (mid:=1434500441) (hi:=1434505515) (u:=5078) (v:=5074) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252556800=1434540984 :=
  positive_midpoint (a:=33251696640) (b:=33252556800) (c:=33253416960) (lo:=1434505515) (mid:=1434540984) (hi:=1434576639) (u:=35469) (v:=35655) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252087400=1434521720 :=
  positive_midpoint (a:=33251696640) (b:=33252087400) (c:=33252556800) (lo:=1434505515) (mid:=1434521720) (hi:=1434540984) (u:=16205) (v:=19264) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251942400=1434515666 :=
  positive_midpoint (a:=33251696640) (b:=33251942400) (c:=33252087400) (lo:=1434505515) (mid:=1434515666) (hi:=1434521720) (u:=10151) (v:=6054) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33251819520=1434510576 :=
  positive_midpoint (a:=33251696640) (b:=33251819520) (c:=33251942400) (lo:=1434505515) (mid:=1434510576) (hi:=1434515666) (u:=5061) (v:=5090) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252065280=1434520796 :=
  positive_midpoint (a:=33251942400) (b:=33252065280) (c:=33252087400) (lo:=1434515666) (mid:=1434520796) (hi:=1434521720) (u:=5130) (v:=924) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252311040=1434530870 :=
  positive_midpoint (a:=33252087400) (b:=33252311040) (c:=33252556800) (lo:=1434521720) (mid:=1434530870) (hi:=1434540984) (u:=9150) (v:=10114) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252188160=1434525809 :=
  positive_midpoint (a:=33252087400) (b:=33252188160) (c:=33252311040) (lo:=1434521720) (mid:=1434525809) (hi:=1434530870) (u:=4089) (v:=5061) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252433920=1434535909 :=
  positive_midpoint (a:=33252311040) (b:=33252433920) (c:=33252556800) (lo:=1434530870) (mid:=1434535909) (hi:=1434540984) (u:=5039) (v:=5075) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33253048320=1434561375 :=
  positive_midpoint (a:=33252556800) (b:=33253048320) (c:=33253416960) (lo:=1434540984) (mid:=1434561375) (hi:=1434576639) (u:=20391) (v:=15264) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252802560=1434551165 :=
  positive_midpoint (a:=33252556800) (b:=33252802560) (c:=33253048320) (lo:=1434540984) (mid:=1434551165) (hi:=1434561375) (u:=10181) (v:=10210) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252679680=1434546023 :=
  positive_midpoint (a:=33252556800) (b:=33252679680) (c:=33252802560) (lo:=1434540984) (mid:=1434546023) (hi:=1434551165) (u:=5039) (v:=5142) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33252925440=1434556225 :=
  positive_midpoint (a:=33252802560) (b:=33252925440) (c:=33253048320) (lo:=1434551165) (mid:=1434556225) (hi:=1434561375) (u:=5060) (v:=5150) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33253294080=1434571540 :=
  positive_midpoint (a:=33253048320) (b:=33253294080) (c:=33253416960) (lo:=1434561375) (mid:=1434571540) (hi:=1434576639) (u:=10165) (v:=5099) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33253171200=1434566461 :=
  positive_midpoint (a:=33253048320) (b:=33253171200) (c:=33253294080) (lo:=1434561375) (mid:=1434566461) (hi:=1434571540) (u:=5086) (v:=5079) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33253414295=1434576508 :=
  positive_midpoint (a:=33253294080) (b:=33253414295) (c:=33253416960) (lo:=1434571540) (mid:=1434576508) (hi:=1434576639) (u:=4968) (v:=131) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank300779FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33247001951:ℕ).primeCounting=1434312046 := c4 h0 h1
theorem rank300761FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33248991724:ℕ).primeCounting=1434394081 := c21 h0 h1
theorem rank300757FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33249433928:ℕ).primeCounting=1434412327 := c26 h0 h1
theorem rank300749FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33250318371:ℕ).primeCounting=1434448700 := c34 h0 h1
theorem rank300743FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33250981735:ℕ).primeCounting=1434476116 := c41 h0 h1
theorem rank300739FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33251423992:ℕ).primeCounting=1434494284 := c45 h0 h1
theorem rank300733FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33252087399:ℕ).primeCounting=1434521720 := c52 h0 h1
theorem rank300721FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33253414294:ℕ).primeCounting=1434576508 := c63 h0 h1
end ConfirmedCensus33246535680To33749852160
