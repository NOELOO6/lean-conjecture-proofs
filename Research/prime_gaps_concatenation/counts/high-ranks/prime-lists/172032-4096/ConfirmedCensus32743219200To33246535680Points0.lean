module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32743219200To33246535680Boundaries
import ConfirmedCensus32743219200To33246535680Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32743219200To33246535680
theorem c32 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746905600=1413661316 :=
  positive_midpoint (a:=32743219200) (b:=32746905600) (c:=32750346240) (lo:=1413509260) (mid:=1413661316) (hi:=1413803713) (u:=152056) (v:=142397) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745062400=1413585104 :=
  positive_midpoint (a:=32743219200) (b:=32745062400) (c:=32746905600) (lo:=1413509260) (mid:=1413585104) (hi:=1413661316) (u:=75844) (v:=76212) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744079360=1413544741 :=
  positive_midpoint (a:=32743219200) (b:=32744079360) (c:=32745062400) (lo:=1413509260) (mid:=1413544741) (hi:=1413585104) (u:=35481) (v:=40363) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743710720=1413529624 :=
  positive_midpoint (a:=32743219200) (b:=32743710720) (c:=32744079360) (lo:=1413509260) (mid:=1413529624) (hi:=1413544741) (u:=20364) (v:=15117) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743464960=1413519492 :=
  positive_midpoint (a:=32743219200) (b:=32743464960) (c:=32743710720) (lo:=1413509260) (mid:=1413519492) (hi:=1413529624) (u:=10232) (v:=10132) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743342080=1413514357 :=
  positive_midpoint (a:=32743219200) (b:=32743342080) (c:=32743464960) (lo:=1413509260) (mid:=1413514357) (hi:=1413519492) (u:=5097) (v:=5135) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743587840=1413524575 :=
  positive_midpoint (a:=32743464960) (b:=32743587840) (c:=32743710720) (lo:=1413519492) (mid:=1413524575) (hi:=1413529624) (u:=5083) (v:=5049) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743835155=1413534684 :=
  positive_midpoint (a:=32743710720) (b:=32743835155) (c:=32744079360) (lo:=1413529624) (mid:=1413534684) (hi:=1413544741) (u:=5060) (v:=10057) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743833600=1413534616 :=
  positive_midpoint (a:=32743710720) (b:=32743833600) (c:=32743835155) (lo:=1413529624) (mid:=1413534616) (hi:=1413534684) (u:=4992) (v:=68) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743956480=1413539668 :=
  positive_midpoint (a:=32743835155) (b:=32743956480) (c:=32744079360) (lo:=1413534684) (mid:=1413539668) (hi:=1413544741) (u:=4984) (v:=5073) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744570880=1413564904 :=
  positive_midpoint (a:=32744079360) (b:=32744570880) (c:=32745062400) (lo:=1413544741) (mid:=1413564904) (hi:=1413585104) (u:=20163) (v:=20200) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744325120=1413554926 :=
  positive_midpoint (a:=32744079360) (b:=32744325120) (c:=32744570880) (lo:=1413544741) (mid:=1413554926) (hi:=1413564904) (u:=10185) (v:=9978) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744202240=1413549777 :=
  positive_midpoint (a:=32744079360) (b:=32744202240) (c:=32744325120) (lo:=1413544741) (mid:=1413549777) (hi:=1413554926) (u:=5036) (v:=5149) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744448000=1413559869 :=
  positive_midpoint (a:=32744325120) (b:=32744448000) (c:=32744570880) (lo:=1413554926) (mid:=1413559869) (hi:=1413564904) (u:=4943) (v:=5035) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744816640=1413574945 :=
  positive_midpoint (a:=32744570880) (b:=32744816640) (c:=32745062400) (lo:=1413564904) (mid:=1413574945) (hi:=1413585104) (u:=10041) (v:=10159) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744693760=1413569906 :=
  positive_midpoint (a:=32744570880) (b:=32744693760) (c:=32744816640) (lo:=1413564904) (mid:=1413569906) (hi:=1413574945) (u:=5002) (v:=5039) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32744939520=1413580018 :=
  positive_midpoint (a:=32744816640) (b:=32744939520) (c:=32745062400) (lo:=1413574945) (mid:=1413580018) (hi:=1413585104) (u:=5073) (v:=5086) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746045440=1413625722 :=
  positive_midpoint (a:=32745062400) (b:=32746045440) (c:=32746905600) (lo:=1413585104) (mid:=1413625722) (hi:=1413661316) (u:=40618) (v:=35594) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745553920=1413605416 :=
  positive_midpoint (a:=32745062400) (b:=32745553920) (c:=32746045440) (lo:=1413585104) (mid:=1413605416) (hi:=1413625722) (u:=20312) (v:=20306) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745308160=1413595292 :=
  positive_midpoint (a:=32745062400) (b:=32745308160) (c:=32745553920) (lo:=1413585104) (mid:=1413595292) (hi:=1413605416) (u:=10188) (v:=10124) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745185280=1413590160 :=
  positive_midpoint (a:=32745062400) (b:=32745185280) (c:=32745308160) (lo:=1413585104) (mid:=1413590160) (hi:=1413595292) (u:=5056) (v:=5132) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745431040=1413600365 :=
  positive_midpoint (a:=32745308160) (b:=32745431040) (c:=32745553920) (lo:=1413595292) (mid:=1413600365) (hi:=1413605416) (u:=5073) (v:=5051) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745799680=1413615584 :=
  positive_midpoint (a:=32745553920) (b:=32745799680) (c:=32746045440) (lo:=1413605416) (mid:=1413615584) (hi:=1413625722) (u:=10168) (v:=10138) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745676800=1413610526 :=
  positive_midpoint (a:=32745553920) (b:=32745676800) (c:=32745799680) (lo:=1413605416) (mid:=1413610526) (hi:=1413615584) (u:=5110) (v:=5058) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32745922560=1413620687 :=
  positive_midpoint (a:=32745799680) (b:=32745922560) (c:=32746045440) (lo:=1413615584) (mid:=1413620687) (hi:=1413625722) (u:=5103) (v:=5035) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746414080=1413640862 :=
  positive_midpoint (a:=32746045440) (b:=32746414080) (c:=32746905600) (lo:=1413625722) (mid:=1413640862) (hi:=1413661316) (u:=15140) (v:=20454) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746291200=1413635759 :=
  positive_midpoint (a:=32746045440) (b:=32746291200) (c:=32746414080) (lo:=1413625722) (mid:=1413635759) (hi:=1413640862) (u:=10037) (v:=5103) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746168320=1413630781 :=
  positive_midpoint (a:=32746045440) (b:=32746168320) (c:=32746291200) (lo:=1413625722) (mid:=1413630781) (hi:=1413635759) (u:=5059) (v:=4978) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746408538=1413640641 :=
  positive_midpoint (a:=32746291200) (b:=32746408538) (c:=32746414080) (lo:=1413635759) (mid:=1413640641) (hi:=1413640862) (u:=4882) (v:=221) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746659840=1413651072 :=
  positive_midpoint (a:=32746414080) (b:=32746659840) (c:=32746905600) (lo:=1413640862) (mid:=1413651072) (hi:=1413661316) (u:=10210) (v:=10244) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746536960=1413645934 :=
  positive_midpoint (a:=32746414080) (b:=32746536960) (c:=32746659840) (lo:=1413640862) (mid:=1413645934) (hi:=1413651072) (u:=5072) (v:=5138) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32746782720=1413656120 :=
  positive_midpoint (a:=32746659840) (b:=32746782720) (c:=32746905600) (lo:=1413651072) (mid:=1413656120) (hi:=1413661316) (u:=5048) (v:=5196) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748625920=1413732571 :=
  positive_midpoint (a:=32746905600) (b:=32748625920) (c:=32750346240) (lo:=1413661316) (mid:=1413732571) (hi:=1413803713) (u:=71255) (v:=71142) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747765760=1413696942 :=
  positive_midpoint (a:=32746905600) (b:=32747765760) (c:=32748625920) (lo:=1413661316) (mid:=1413696942) (hi:=1413732571) (u:=35626) (v:=35629) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747274240=1413676588 :=
  positive_midpoint (a:=32746905600) (b:=32747274240) (c:=32747765760) (lo:=1413661316) (mid:=1413676588) (hi:=1413696942) (u:=15272) (v:=20354) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747151360=1413671462 :=
  positive_midpoint (a:=32746905600) (b:=32747151360) (c:=32747274240) (lo:=1413661316) (mid:=1413671462) (hi:=1413676588) (u:=10146) (v:=5126) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747028480=1413666395 :=
  positive_midpoint (a:=32746905600) (b:=32747028480) (c:=32747151360) (lo:=1413661316) (mid:=1413666395) (hi:=1413671462) (u:=5079) (v:=5067) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747266422=1413676257 :=
  positive_midpoint (a:=32747151360) (b:=32747266422) (c:=32747274240) (lo:=1413671462) (mid:=1413676257) (hi:=1413676588) (u:=4795) (v:=331) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747520000=1413686835 :=
  positive_midpoint (a:=32747274240) (b:=32747520000) (c:=32747765760) (lo:=1413676588) (mid:=1413686835) (hi:=1413696942) (u:=10247) (v:=10107) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747397120=1413681691 :=
  positive_midpoint (a:=32747274240) (b:=32747397120) (c:=32747520000) (lo:=1413676588) (mid:=1413681691) (hi:=1413686835) (u:=5103) (v:=5144) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747642880=1413691936 :=
  positive_midpoint (a:=32747520000) (b:=32747642880) (c:=32747765760) (lo:=1413686835) (mid:=1413691936) (hi:=1413696942) (u:=5101) (v:=5006) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748134400=1413712246 :=
  positive_midpoint (a:=32747765760) (b:=32748134400) (c:=32748625920) (lo:=1413696942) (mid:=1413712246) (hi:=1413732571) (u:=15304) (v:=20325) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747909865=1413702896 :=
  positive_midpoint (a:=32747765760) (b:=32747909865) (c:=32748134400) (lo:=1413696942) (mid:=1413702896) (hi:=1413712246) (u:=5954) (v:=9350) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32747888640=1413702022 :=
  positive_midpoint (a:=32747765760) (b:=32747888640) (c:=32747909865) (lo:=1413696942) (mid:=1413702022) (hi:=1413702896) (u:=5080) (v:=874) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748011520=1413707153 :=
  positive_midpoint (a:=32747909865) (b:=32748011520) (c:=32748134400) (lo:=1413702896) (mid:=1413707153) (hi:=1413712246) (u:=4257) (v:=5093) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748380160=1413722404 :=
  positive_midpoint (a:=32748134400) (b:=32748380160) (c:=32748625920) (lo:=1413712246) (mid:=1413722404) (hi:=1413732571) (u:=10158) (v:=10167) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748257280=1413717325 :=
  positive_midpoint (a:=32748134400) (b:=32748257280) (c:=32748380160) (lo:=1413712246) (mid:=1413717325) (hi:=1413722404) (u:=5079) (v:=5079) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748503040=1413727489 :=
  positive_midpoint (a:=32748380160) (b:=32748503040) (c:=32748625920) (lo:=1413722404) (mid:=1413727489) (hi:=1413732571) (u:=5085) (v:=5082) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749363200=1413763043 :=
  positive_midpoint (a:=32748625920) (b:=32749363200) (c:=32750346240) (lo:=1413732571) (mid:=1413763043) (hi:=1413803713) (u:=30472) (v:=40670) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748994560=1413747755 :=
  positive_midpoint (a:=32748625920) (b:=32748994560) (c:=32749363200) (lo:=1413732571) (mid:=1413747755) (hi:=1413763043) (u:=15184) (v:=15288) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748871680=1413742698 :=
  positive_midpoint (a:=32748625920) (b:=32748871680) (c:=32748994560) (lo:=1413732571) (mid:=1413742698) (hi:=1413747755) (u:=10127) (v:=5057) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748748800=1413737672 :=
  positive_midpoint (a:=32748625920) (b:=32748748800) (c:=32748871680) (lo:=1413732571) (mid:=1413737672) (hi:=1413742698) (u:=5101) (v:=5026) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32748982326=1413747273 :=
  positive_midpoint (a:=32748871680) (b:=32748982326) (c:=32748994560) (lo:=1413742698) (mid:=1413747273) (hi:=1413747755) (u:=4575) (v:=482) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749196826=1413756138 :=
  positive_midpoint (a:=32748994560) (b:=32749196826) (c:=32749363200) (lo:=1413747755) (mid:=1413756138) (hi:=1413763043) (u:=8383) (v:=6905) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749117440=1413752829 :=
  positive_midpoint (a:=32748994560) (b:=32749117440) (c:=32749196826) (lo:=1413747755) (mid:=1413752829) (hi:=1413756138) (u:=5074) (v:=3309) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749240320=1413757960 :=
  positive_midpoint (a:=32749196826) (b:=32749240320) (c:=32749363200) (lo:=1413756138) (mid:=1413757960) (hi:=1413763043) (u:=1822) (v:=5083) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749854720=1413783410 :=
  positive_midpoint (a:=32749363200) (b:=32749854720) (c:=32750346240) (lo:=1413763043) (mid:=1413783410) (hi:=1413803713) (u:=20367) (v:=20303) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749608960=1413773193 :=
  positive_midpoint (a:=32749363200) (b:=32749608960) (c:=32749854720) (lo:=1413763043) (mid:=1413773193) (hi:=1413783410) (u:=10150) (v:=10217) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749486080=1413768158 :=
  positive_midpoint (a:=32749363200) (b:=32749486080) (c:=32749608960) (lo:=1413763043) (mid:=1413768158) (hi:=1413773193) (u:=5115) (v:=5035) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749731840=1413778275 :=
  positive_midpoint (a:=32749608960) (b:=32749731840) (c:=32749854720) (lo:=1413773193) (mid:=1413778275) (hi:=1413783410) (u:=5082) (v:=5135) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32750100480=1413793538 :=
  positive_midpoint (a:=32749854720) (b:=32750100480) (c:=32750346240) (lo:=1413783410) (mid:=1413793538) (hi:=1413803713) (u:=10128) (v:=10175) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32749977600=1413788490 :=
  positive_midpoint (a:=32749854720) (b:=32749977600) (c:=32750100480) (lo:=1413783410) (mid:=1413788490) (hi:=1413793538) (u:=5080) (v:=5048) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32750223360=1413798612 :=
  positive_midpoint (a:=32750100480) (b:=32750223360) (c:=32750346240) (lo:=1413793538) (mid:=1413798612) (hi:=1413803713) (u:=5074) (v:=5101) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank305401FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32743835154:ℕ).primeCounting=1413534684 := c6 h0 h1
theorem rank305377FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32746408537:ℕ).primeCounting=1413640641 := c27 h0 h1
theorem rank305369FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32747266421:ℕ).primeCounting=1413676257 := c35 h0 h1
theorem rank305363FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32747909864:ℕ).primeCounting=1413702896 := c42 h0 h1
theorem rank305353FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32748982325:ℕ).primeCounting=1413747273 := c51 h0 h1
theorem rank305351FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32749196825:ℕ).primeCounting=1413756138 := c54 h0 h1
end ConfirmedCensus32743219200To33246535680
