module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c32 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653552640=825357660 :=
  positive_midpoint (a:=18650357760) (b:=18653552640) (c:=18656624640) (lo:=825222430) (mid:=825357660) (hi:=825487142) (u:=135230) (v:=129482) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651955200=825289928 :=
  positive_midpoint (a:=18650357760) (b:=18651955200) (c:=18653552640) (lo:=825222430) (mid:=825289928) (hi:=825357660) (u:=67498) (v:=67732) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651340800=825263871 :=
  positive_midpoint (a:=18650357760) (b:=18651340800) (c:=18651955200) (lo:=825222430) (mid:=825263871) (hi:=825289928) (u:=41441) (v:=26057) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650849280=825243268 :=
  positive_midpoint (a:=18650357760) (b:=18650849280) (c:=18651340800) (lo:=825222430) (mid:=825243268) (hi:=825263871) (u:=20838) (v:=20603) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650603520=825232808 :=
  positive_midpoint (a:=18650357760) (b:=18650603520) (c:=18650849280) (lo:=825222430) (mid:=825232808) (hi:=825243268) (u:=10378) (v:=10460) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650480640=825227650 :=
  positive_midpoint (a:=18650357760) (b:=18650480640) (c:=18650603520) (lo:=825222430) (mid:=825227650) (hi:=825232808) (u:=5220) (v:=5158) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650726400=825238000 :=
  positive_midpoint (a:=18650603520) (b:=18650726400) (c:=18650849280) (lo:=825232808) (mid:=825238000) (hi:=825243268) (u:=5192) (v:=5268) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651095040=825253634 :=
  positive_midpoint (a:=18650849280) (b:=18651095040) (c:=18651340800) (lo:=825243268) (mid:=825253634) (hi:=825263871) (u:=10366) (v:=10237) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650972160=825248454 :=
  positive_midpoint (a:=18650849280) (b:=18650972160) (c:=18651095040) (lo:=825243268) (mid:=825248454) (hi:=825253634) (u:=5186) (v:=5180) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651217920=825258773 :=
  positive_midpoint (a:=18651095040) (b:=18651217920) (c:=18651340800) (lo:=825253634) (mid:=825258773) (hi:=825263871) (u:=5139) (v:=5098) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651601147=825274834 :=
  positive_midpoint (a:=18651340800) (b:=18651601147) (c:=18651955200) (lo:=825263871) (mid:=825274834) (hi:=825289928) (u:=10963) (v:=15094) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651531571=825271943 :=
  positive_midpoint (a:=18651340800) (b:=18651531571) (c:=18651601147) (lo:=825263871) (mid:=825271943) (hi:=825274834) (u:=8072) (v:=2891) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651463680=825269064 :=
  positive_midpoint (a:=18651340800) (b:=18651463680) (c:=18651531571) (lo:=825263871) (mid:=825269064) (hi:=825271943) (u:=5193) (v:=2879) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651586560=825274235 :=
  positive_midpoint (a:=18651531571) (b:=18651586560) (c:=18651601147) (lo:=825271943) (mid:=825274235) (hi:=825274834) (u:=2292) (v:=599) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651809879=825283702 :=
  positive_midpoint (a:=18651601147) (b:=18651809879) (c:=18651955200) (lo:=825274834) (mid:=825283702) (hi:=825289928) (u:=8868) (v:=6226) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651709440=825279466 :=
  positive_midpoint (a:=18651601147) (b:=18651709440) (c:=18651809879) (lo:=825274834) (mid:=825279466) (hi:=825283702) (u:=4632) (v:=4236) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18651832320=825284651 :=
  positive_midpoint (a:=18651809879) (b:=18651832320) (c:=18651955200) (lo:=825283702) (mid:=825284651) (hi:=825289928) (u:=949) (v:=5277) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652853607=825328081 :=
  positive_midpoint (a:=18651955200) (b:=18652853607) (c:=18653552640) (lo:=825289928) (mid:=825328081) (hi:=825357660) (u:=38153) (v:=29579) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652446720=825310742 :=
  positive_midpoint (a:=18651955200) (b:=18652446720) (c:=18652853607) (lo:=825289928) (mid:=825310742) (hi:=825328081) (u:=20814) (v:=17339) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652200960=825300402 :=
  positive_midpoint (a:=18651955200) (b:=18652200960) (c:=18652446720) (lo:=825289928) (mid:=825300402) (hi:=825310742) (u:=10474) (v:=10340) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652078080=825295204 :=
  positive_midpoint (a:=18651955200) (b:=18652078080) (c:=18652200960) (lo:=825289928) (mid:=825295204) (hi:=825300402) (u:=5276) (v:=5198) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652323840=825305603 :=
  positive_midpoint (a:=18652200960) (b:=18652323840) (c:=18652446720) (lo:=825300402) (mid:=825305603) (hi:=825310742) (u:=5201) (v:=5139) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652692480=825321228 :=
  positive_midpoint (a:=18652446720) (b:=18652692480) (c:=18652853607) (lo:=825310742) (mid:=825321228) (hi:=825328081) (u:=10486) (v:=6853) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652569600=825315998 :=
  positive_midpoint (a:=18652446720) (b:=18652569600) (c:=18652692480) (lo:=825310742) (mid:=825315998) (hi:=825321228) (u:=5256) (v:=5230) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652815360=825326422 :=
  positive_midpoint (a:=18652692480) (b:=18652815360) (c:=18652853607) (lo:=825321228) (mid:=825326422) (hi:=825328081) (u:=5194) (v:=1659) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653201543=825342740 :=
  positive_midpoint (a:=18652853607) (b:=18653201543) (c:=18653552640) (lo:=825328081) (mid:=825342740) (hi:=825357660) (u:=14659) (v:=14920) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653061120=825336809 :=
  positive_midpoint (a:=18652853607) (b:=18653061120) (c:=18653201543) (lo:=825328081) (mid:=825336809) (hi:=825342740) (u:=8728) (v:=5931) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18652938240=825331604 :=
  positive_midpoint (a:=18652853607) (b:=18652938240) (c:=18653061120) (lo:=825328081) (mid:=825331604) (hi:=825336809) (u:=3523) (v:=5205) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653184000=825341995 :=
  positive_midpoint (a:=18653061120) (b:=18653184000) (c:=18653201543) (lo:=825336809) (mid:=825341995) (hi:=825342740) (u:=5186) (v:=745) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653306880=825347194 :=
  positive_midpoint (a:=18653201543) (b:=18653306880) (c:=18653552640) (lo:=825342740) (mid:=825347194) (hi:=825357660) (u:=4454) (v:=10466) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653271131=825345647 :=
  positive_midpoint (a:=18653201543) (b:=18653271131) (c:=18653306880) (lo:=825342740) (mid:=825345647) (hi:=825347194) (u:=2907) (v:=1547) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653429760=825352449 :=
  positive_midpoint (a:=18653306880) (b:=18653429760) (c:=18653552640) (lo:=825347194) (mid:=825352449) (hi:=825357660) (u:=5255) (v:=5211) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654941415=825416108 :=
  positive_midpoint (a:=18653552640) (b:=18654941415) (c:=18656624640) (lo:=825357660) (mid:=825416108) (hi:=825487142) (u:=58448) (v:=71034) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654315023=825389738 :=
  positive_midpoint (a:=18653552640) (b:=18654315023) (c:=18654941415) (lo:=825357660) (mid:=825389738) (hi:=825416108) (u:=32078) (v:=26370) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653921280=825373231 :=
  positive_midpoint (a:=18653552640) (b:=18653921280) (c:=18654315023) (lo:=825357660) (mid:=825373231) (hi:=825389738) (u:=15571) (v:=16507) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653688674=825363418 :=
  positive_midpoint (a:=18653552640) (b:=18653688674) (c:=18653921280) (lo:=825357660) (mid:=825363418) (hi:=825373231) (u:=5758) (v:=9813) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653675520=825362882 :=
  positive_midpoint (a:=18653552640) (b:=18653675520) (c:=18653688674) (lo:=825357660) (mid:=825362882) (hi:=825363418) (u:=5222) (v:=536) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18653798400=825368005 :=
  positive_midpoint (a:=18653688674) (b:=18653798400) (c:=18653921280) (lo:=825363418) (mid:=825368005) (hi:=825373231) (u:=4587) (v:=5226) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654167040=825383505 :=
  positive_midpoint (a:=18653921280) (b:=18654167040) (c:=18654315023) (lo:=825373231) (mid:=825383505) (hi:=825389738) (u:=10274) (v:=6233) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654044160=825378332 :=
  positive_midpoint (a:=18653921280) (b:=18654044160) (c:=18654167040) (lo:=825373231) (mid:=825378332) (hi:=825383505) (u:=5101) (v:=5173) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654289920=825388690 :=
  positive_midpoint (a:=18654167040) (b:=18654289920) (c:=18654315023) (lo:=825383505) (mid:=825388690) (hi:=825389738) (u:=5185) (v:=1048) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654663013=825404392 :=
  positive_midpoint (a:=18654315023) (b:=18654663013) (c:=18654941415) (lo:=825389738) (mid:=825404392) (hi:=825416108) (u:=14654) (v:=11716) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654535680=825399101 :=
  positive_midpoint (a:=18654315023) (b:=18654535680) (c:=18654663013) (lo:=825389738) (mid:=825399101) (hi:=825404392) (u:=9363) (v:=5291) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654412800=825393855 :=
  positive_midpoint (a:=18654315023) (b:=18654412800) (c:=18654535680) (lo:=825389738) (mid:=825393855) (hi:=825399101) (u:=4117) (v:=5246) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654658560=825404200 :=
  positive_midpoint (a:=18654535680) (b:=18654658560) (c:=18654663013) (lo:=825399101) (mid:=825404200) (hi:=825404392) (u:=5099) (v:=192) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654781440=825409379 :=
  positive_midpoint (a:=18654663013) (b:=18654781440) (c:=18654941415) (lo:=825404392) (mid:=825409379) (hi:=825416108) (u:=4987) (v:=6729) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654732613=825407358 :=
  positive_midpoint (a:=18654663013) (b:=18654732613) (c:=18654781440) (lo:=825404392) (mid:=825407358) (hi:=825409379) (u:=2966) (v:=2021) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18654904320=825414578 :=
  positive_midpoint (a:=18654781440) (b:=18654904320) (c:=18654941415) (lo:=825409379) (mid:=825414578) (hi:=825416108) (u:=5199) (v:=1530) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655887360=825456005 :=
  positive_midpoint (a:=18654941415) (b:=18655887360) (c:=18656624640) (lo:=825416108) (mid:=825456005) (hi:=825487142) (u:=39897) (v:=31137) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655395840=825435266 :=
  positive_midpoint (a:=18654941415) (b:=18655395840) (c:=18655887360) (lo:=825416108) (mid:=825435266) (hi:=825456005) (u:=19158) (v:=20739) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655150080=825424874 :=
  positive_midpoint (a:=18654941415) (b:=18655150080) (c:=18655395840) (lo:=825416108) (mid:=825424874) (hi:=825435266) (u:=8766) (v:=10392) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655027200=825419730 :=
  positive_midpoint (a:=18654941415) (b:=18655027200) (c:=18655150080) (lo:=825416108) (mid:=825419730) (hi:=825424874) (u:=3622) (v:=5144) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655272960=825430105 :=
  positive_midpoint (a:=18655150080) (b:=18655272960) (c:=18655395840) (lo:=825424874) (mid:=825430105) (hi:=825435266) (u:=5231) (v:=5161) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655641600=825445782 :=
  positive_midpoint (a:=18655395840) (b:=18655641600) (c:=18655887360) (lo:=825435266) (mid:=825445782) (hi:=825456005) (u:=10516) (v:=10223) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655518720=825440514 :=
  positive_midpoint (a:=18655395840) (b:=18655518720) (c:=18655641600) (lo:=825435266) (mid:=825440514) (hi:=825445782) (u:=5248) (v:=5268) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655764480=825450870 :=
  positive_midpoint (a:=18655641600) (b:=18655764480) (c:=18655887360) (lo:=825445782) (mid:=825450870) (hi:=825456005) (u:=5088) (v:=5135) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656133120=825466379 :=
  positive_midpoint (a:=18655887360) (b:=18656133120) (c:=18656624640) (lo:=825456005) (mid:=825466379) (hi:=825487142) (u:=10374) (v:=20763) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656010240=825461178 :=
  positive_midpoint (a:=18655887360) (b:=18656010240) (c:=18656133120) (lo:=825456005) (mid:=825461178) (hi:=825466379) (u:=5173) (v:=5201) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18655915885=825457248 :=
  positive_midpoint (a:=18655887360) (b:=18655915885) (c:=18656010240) (lo:=825456005) (mid:=825457248) (hi:=825461178) (u:=1243) (v:=3930) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656124713=825466024 :=
  positive_midpoint (a:=18656010240) (b:=18656124713) (c:=18656133120) (lo:=825461178) (mid:=825466024) (hi:=825466379) (u:=4846) (v:=355) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656378880=825476780 :=
  positive_midpoint (a:=18656133120) (b:=18656378880) (c:=18656624640) (lo:=825466379) (mid:=825476780) (hi:=825487142) (u:=10401) (v:=10362) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656256000=825471568 :=
  positive_midpoint (a:=18656133120) (b:=18656256000) (c:=18656378880) (lo:=825466379) (mid:=825471568) (hi:=825476780) (u:=5189) (v:=5212) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656501760=825481964 :=
  positive_midpoint (a:=18656378880) (b:=18656501760) (c:=18656624640) (lo:=825476780) (mid:=825481964) (hi:=825487142) (u:=5184) (v:=5178) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank536149FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18651531570:ℕ).primeCounting=825271943 := c10 h0 h1
theorem rank536147FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18651601146:ℕ).primeCounting=825274834 := c12 h0 h1
theorem rank536141FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18651809878:ℕ).primeCounting=825283702 := c14 h0 h1
theorem rank536111FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18652853606:ℕ).primeCounting=825328081 := c24 h0 h1
theorem rank536101FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18653201542:ℕ).primeCounting=825342740 := c28 h0 h1
theorem rank536099FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18653271130:ℕ).primeCounting=825345647 := c29 h0 h1
theorem rank536087FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18653688673:ℕ).primeCounting=825363418 := c34 h0 h1
theorem rank536069FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18654315022:ℕ).primeCounting=825389738 := c40 h0 h1
theorem rank536059FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18654663012:ℕ).primeCounting=825404392 := c44 h0 h1
theorem rank536057FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18654732612:ℕ).primeCounting=825407358 := c45 h0 h1
theorem rank536051FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18654941414:ℕ).primeCounting=825416108 := c48 h0 h1
theorem rank536023FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18655915884:ℕ).primeCounting=825457248 := c57 h0 h1
theorem rank536017FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18656124712:ℕ).primeCounting=825466024 := c59 h0 h1
end ConfirmedCensus18650357760To19153674240
