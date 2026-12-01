module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c96 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638691840=697415570 :=
  positive_midpoint (a:=15635742720) (b:=15638691840) (c:=15641763840) (lo:=697289875) (mid:=697415570) (hi:=697546675) (u:=125695) (v:=131105) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637217280=697352743 :=
  positive_midpoint (a:=15635742720) (b:=15637217280) (c:=15638691840) (lo:=697289875) (mid:=697352743) (hi:=697415570) (u:=62868) (v:=62827) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636480000=697321335 :=
  positive_midpoint (a:=15635742720) (b:=15636480000) (c:=15637217280) (lo:=697289875) (mid:=697321335) (hi:=697352743) (u:=31460) (v:=31408) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636111360=697305663 :=
  positive_midpoint (a:=15635742720) (b:=15636111360) (c:=15636480000) (lo:=697289875) (mid:=697305663) (hi:=697321335) (u:=15788) (v:=15672) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635988480=697300388 :=
  positive_midpoint (a:=15635742720) (b:=15635988480) (c:=15636111360) (lo:=697289875) (mid:=697300388) (hi:=697305663) (u:=10513) (v:=5275) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635865600=697295134 :=
  positive_midpoint (a:=15635742720) (b:=15635865600) (c:=15635988480) (lo:=697289875) (mid:=697295134) (hi:=697300388) (u:=5259) (v:=5254) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636067404=697303729 :=
  positive_midpoint (a:=15635988480) (b:=15636067404) (c:=15636111360) (lo:=697300388) (mid:=697303729) (hi:=697305663) (u:=3341) (v:=1934) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636357120=697316025 :=
  positive_midpoint (a:=15636111360) (b:=15636357120) (c:=15636480000) (lo:=697305663) (mid:=697316025) (hi:=697321335) (u:=10362) (v:=5310) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636234240=697310841 :=
  positive_midpoint (a:=15636111360) (b:=15636234240) (c:=15636357120) (lo:=697305663) (mid:=697310841) (hi:=697316025) (u:=5178) (v:=5184) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636409693=697318295 :=
  positive_midpoint (a:=15636357120) (b:=15636409693) (c:=15636480000) (lo:=697316025) (mid:=697318295) (hi:=697321335) (u:=2270) (v:=3040) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636848640=697337019 :=
  positive_midpoint (a:=15636480000) (b:=15636848640) (c:=15637217280) (lo:=697321335) (mid:=697337019) (hi:=697352743) (u:=15684) (v:=15724) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636725760=697331747 :=
  positive_midpoint (a:=15636480000) (b:=15636725760) (c:=15636848640) (lo:=697321335) (mid:=697331747) (hi:=697337019) (u:=10412) (v:=5272) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636602880=697326518 :=
  positive_midpoint (a:=15636480000) (b:=15636602880) (c:=15636725760) (lo:=697321335) (mid:=697326518) (hi:=697331747) (u:=5183) (v:=5229) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636800899=697334975 :=
  positive_midpoint (a:=15636725760) (b:=15636800899) (c:=15636848640) (lo:=697331747) (mid:=697334975) (hi:=697337019) (u:=3228) (v:=2044) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636971520=697342233 :=
  positive_midpoint (a:=15636848640) (b:=15636971520) (c:=15637217280) (lo:=697337019) (mid:=697342233) (hi:=697352743) (u:=5214) (v:=10510) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15636947606=697341240 :=
  positive_midpoint (a:=15636848640) (b:=15636947606) (c:=15636971520) (lo:=697337019) (mid:=697341240) (hi:=697342233) (u:=4221) (v:=993) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637094400=697347487 :=
  positive_midpoint (a:=15636971520) (b:=15637094400) (c:=15637217280) (lo:=697342233) (mid:=697347487) (hi:=697352743) (u:=5254) (v:=5256) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637831680=697378831 :=
  positive_midpoint (a:=15637217280) (b:=15637831680) (c:=15638691840) (lo:=697352743) (mid:=697378831) (hi:=697415570) (u:=26088) (v:=36739) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637463040=697363154 :=
  positive_midpoint (a:=15637217280) (b:=15637463040) (c:=15637831680) (lo:=697352743) (mid:=697363154) (hi:=697378831) (u:=10411) (v:=15677) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637387744=697359969 :=
  positive_midpoint (a:=15637217280) (b:=15637387744) (c:=15637463040) (lo:=697352743) (mid:=697359969) (hi:=697363154) (u:=7226) (v:=3185) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637340160=697357952 :=
  positive_midpoint (a:=15637217280) (b:=15637340160) (c:=15637387744) (lo:=697352743) (mid:=697357952) (hi:=697359969) (u:=5209) (v:=2017) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637436649=697362048 :=
  positive_midpoint (a:=15637387744) (b:=15637436649) (c:=15637463040) (lo:=697359969) (mid:=697362048) (hi:=697363154) (u:=2079) (v:=1106) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637585920=697368356 :=
  positive_midpoint (a:=15637463040) (b:=15637585920) (c:=15637831680) (lo:=697363154) (mid:=697368356) (hi:=697378831) (u:=5202) (v:=10475) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637534462=697366176 :=
  positive_midpoint (a:=15637463040) (b:=15637534462) (c:=15637585920) (lo:=697363154) (mid:=697366176) (hi:=697368356) (u:=3022) (v:=2180) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637708800=697373595 :=
  positive_midpoint (a:=15637585920) (b:=15637708800) (c:=15637831680) (lo:=697368356) (mid:=697373595) (hi:=697378831) (u:=5239) (v:=5236) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638323200=697399816 :=
  positive_midpoint (a:=15637831680) (b:=15638323200) (c:=15638691840) (lo:=697378831) (mid:=697399816) (hi:=697415570) (u:=20985) (v:=15754) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638077440=697389313 :=
  positive_midpoint (a:=15637831680) (b:=15638077440) (c:=15638323200) (lo:=697378831) (mid:=697389313) (hi:=697399816) (u:=10482) (v:=10503) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15637954560=697384087 :=
  positive_midpoint (a:=15637831680) (b:=15637954560) (c:=15638077440) (lo:=697378831) (mid:=697384087) (hi:=697389313) (u:=5256) (v:=5226) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638200320=697394538 :=
  positive_midpoint (a:=15638077440) (b:=15638200320) (c:=15638323200) (lo:=697389313) (mid:=697394538) (hi:=697399816) (u:=5225) (v:=5278) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638446080=697405059 :=
  positive_midpoint (a:=15638323200) (b:=15638446080) (c:=15638691840) (lo:=697399816) (mid:=697405059) (hi:=697415570) (u:=5243) (v:=10511) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638414828=697403714 :=
  positive_midpoint (a:=15638323200) (b:=15638414828) (c:=15638446080) (lo:=697399816) (mid:=697403714) (hi:=697405059) (u:=3898) (v:=1345) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638568960=697410323 :=
  positive_midpoint (a:=15638446080) (b:=15638568960) (c:=15638691840) (lo:=697405059) (mid:=697410323) (hi:=697415570) (u:=5264) (v:=5247) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640289280=697483602 :=
  positive_midpoint (a:=15638691840) (b:=15640289280) (c:=15641763840) (lo:=697415570) (mid:=697483602) (hi:=697546675) (u:=68032) (v:=63073) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639429120=697446995 :=
  positive_midpoint (a:=15638691840) (b:=15639429120) (c:=15640289280) (lo:=697415570) (mid:=697446995) (hi:=697483602) (u:=31425) (v:=36607) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638937600=697426019 :=
  positive_midpoint (a:=15638691840) (b:=15638937600) (c:=15639429120) (lo:=697415570) (mid:=697426019) (hi:=697446995) (u:=10449) (v:=20976) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638814720=697420796 :=
  positive_midpoint (a:=15638691840) (b:=15638814720) (c:=15638937600) (lo:=697415570) (mid:=697420796) (hi:=697426019) (u:=5226) (v:=5223) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638708306=697416253 :=
  positive_midpoint (a:=15638691840) (b:=15638708306) (c:=15638814720) (lo:=697415570) (mid:=697416253) (hi:=697420796) (u:=683) (v:=4543) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15638855049=697422510 :=
  positive_midpoint (a:=15638814720) (b:=15638855049) (c:=15638937600) (lo:=697420796) (mid:=697422510) (hi:=697426019) (u:=1714) (v:=3509) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639183360=697436586 :=
  positive_midpoint (a:=15638937600) (b:=15639183360) (c:=15639429120) (lo:=697426019) (mid:=697436586) (hi:=697446995) (u:=10567) (v:=10409) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639060480=697431307 :=
  positive_midpoint (a:=15638937600) (b:=15639060480) (c:=15639183360) (lo:=697426019) (mid:=697431307) (hi:=697436586) (u:=5288) (v:=5279) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639306240=697441731 :=
  positive_midpoint (a:=15639183360) (b:=15639306240) (c:=15639429120) (lo:=697436586) (mid:=697441731) (hi:=697446995) (u:=5145) (v:=5264) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639882326=697466253 :=
  positive_midpoint (a:=15639429120) (b:=15639882326) (c:=15640289280) (lo:=697446995) (mid:=697466253) (hi:=697483602) (u:=19258) (v:=17349) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639674880=697457393 :=
  positive_midpoint (a:=15639429120) (b:=15639674880) (c:=15639882326) (lo:=697446995) (mid:=697457393) (hi:=697466253) (u:=10398) (v:=8860) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639552000=697452176 :=
  positive_midpoint (a:=15639429120) (b:=15639552000) (c:=15639674880) (lo:=697446995) (mid:=697452176) (hi:=697457393) (u:=5181) (v:=5217) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639797760=697462638 :=
  positive_midpoint (a:=15639674880) (b:=15639797760) (c:=15639882326) (lo:=697457393) (mid:=697462638) (hi:=697466253) (u:=5245) (v:=3615) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640043520=697473152 :=
  positive_midpoint (a:=15639882326) (b:=15640043520) (c:=15640289280) (lo:=697466253) (mid:=697473152) (hi:=697483602) (u:=6899) (v:=10450) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15639920640=697467885 :=
  positive_midpoint (a:=15639882326) (b:=15639920640) (c:=15640043520) (lo:=697466253) (mid:=697467885) (hi:=697473152) (u:=1632) (v:=5267) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640166400=697478407 :=
  positive_midpoint (a:=15640043520) (b:=15640166400) (c:=15640289280) (lo:=697473152) (mid:=697478407) (hi:=697483602) (u:=5255) (v:=5195) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641026560=697515178 :=
  positive_midpoint (a:=15640289280) (b:=15641026560) (c:=15641763840) (lo:=697483602) (mid:=697515178) (hi:=697546675) (u:=31576) (v:=31497) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640616178=697497585 :=
  positive_midpoint (a:=15640289280) (b:=15640616178) (c:=15641026560) (lo:=697483602) (mid:=697497585) (hi:=697515178) (u:=13983) (v:=17593) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640412160=697488865 :=
  positive_midpoint (a:=15640289280) (b:=15640412160) (c:=15640616178) (lo:=697483602) (mid:=697488865) (hi:=697497585) (u:=5263) (v:=8720) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640371553=697487120 :=
  positive_midpoint (a:=15640289280) (b:=15640371553) (c:=15640412160) (lo:=697483602) (mid:=697487120) (hi:=697488865) (u:=3518) (v:=1745) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640535040=697494112 :=
  positive_midpoint (a:=15640412160) (b:=15640535040) (c:=15640616178) (lo:=697488865) (mid:=697494112) (hi:=697497585) (u:=5247) (v:=3473) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640780800=697504581 :=
  positive_midpoint (a:=15640616178) (b:=15640780800) (c:=15641026560) (lo:=697497585) (mid:=697504581) (hi:=697515178) (u:=6996) (v:=10597) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640657920=697499342 :=
  positive_midpoint (a:=15640616178) (b:=15640657920) (c:=15640780800) (lo:=697497585) (mid:=697499342) (hi:=697504581) (u:=1757) (v:=5239) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15640903680=697509879 :=
  positive_midpoint (a:=15640780800) (b:=15640903680) (c:=15641026560) (lo:=697504581) (mid:=697509879) (hi:=697515178) (u:=5298) (v:=5299) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641395200=697530893 :=
  positive_midpoint (a:=15641026560) (b:=15641395200) (c:=15641763840) (lo:=697515178) (mid:=697530893) (hi:=697546675) (u:=15715) (v:=15782) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641203310=697522640 :=
  positive_midpoint (a:=15641026560) (b:=15641203310) (c:=15641395200) (lo:=697515178) (mid:=697522640) (hi:=697530893) (u:=7462) (v:=8253) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641149440=697520368 :=
  positive_midpoint (a:=15641026560) (b:=15641149440) (c:=15641203310) (lo:=697515178) (mid:=697520368) (hi:=697522640) (u:=5190) (v:=2272) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641272320=697525593 :=
  positive_midpoint (a:=15641203310) (b:=15641272320) (c:=15641395200) (lo:=697522640) (mid:=697525593) (hi:=697530893) (u:=2953) (v:=5300) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641518080=697536177 :=
  positive_midpoint (a:=15641395200) (b:=15641518080) (c:=15641763840) (lo:=697530893) (mid:=697536177) (hi:=697546675) (u:=5284) (v:=10498) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641399030=697531056 :=
  positive_midpoint (a:=15641395200) (b:=15641399030) (c:=15641518080) (lo:=697530893) (mid:=697531056) (hi:=697536177) (u:=163) (v:=5121) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641640960=697541459 :=
  positive_midpoint (a:=15641518080) (b:=15641640960) (c:=15641763840) (lo:=697536177) (mid:=697541459) (hi:=697546675) (u:=5282) (v:=5216) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank639547FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15636067403:ℕ).primeCounting=697303729 := c67 h0 h1
theorem rank639533FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15636409692:ℕ).primeCounting=697318295 := c71 h0 h1
theorem rank639517FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15636800898:ℕ).primeCounting=697334975 := c75 h0 h1
theorem rank639511FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15636947605:ℕ).primeCounting=697341240 := c77 h0 h1
theorem rank639493FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15637387743:ℕ).primeCounting=697359969 := c82 h0 h1
theorem rank639491FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15637436648:ℕ).primeCounting=697362048 := c83 h0 h1
theorem rank639487FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15637534461:ℕ).primeCounting=697366176 := c85 h0 h1
theorem rank639451FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15638414827:ℕ).primeCounting=697403714 := c93 h0 h1
theorem rank639439FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15638708305:ℕ).primeCounting=697416253 := c97 h0 h1
theorem rank639433FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15638855048:ℕ).primeCounting=697422510 := c99 h0 h1
theorem rank639391FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15639882325:ℕ).primeCounting=697466253 := c108 h0 h1
theorem rank639371FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15640371552:ℕ).primeCounting=697487120 := c113 h0 h1
theorem rank639361FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15640616177:ℕ).primeCounting=697497585 := c116 h0 h1
theorem rank639337FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15641203309:ℕ).primeCounting=697522640 := c122 h0 h1
theorem rank639329FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15641399029:ℕ).primeCounting=697531056 := c125 h0 h1
end ConfirmedCensus15630458880To16133775360
