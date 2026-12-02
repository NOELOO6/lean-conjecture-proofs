module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23683522560To24186839040Boundaries
import ConfirmedCensus23683522560To24186839040Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23683522560To24186839040
theorem c96 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693230080=1037348262 :=
  positive_midpoint (a:=23690403840) (b:=23693230080) (c:=23696793600) (lo:=1037229878) (mid:=1037348262) (hi:=1037497270) (u:=118384) (v:=149008) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691798137=1037288415 :=
  positive_midpoint (a:=23690403840) (b:=23691798137) (c:=23693230080) (lo:=1037229878) (mid:=1037288415) (hi:=1037348262) (u:=58537) (v:=59847) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691124594=1037259993 :=
  positive_midpoint (a:=23690403840) (b:=23691124594) (c:=23691798137) (lo:=1037229878) (mid:=1037259993) (hi:=1037288415) (u:=30115) (v:=28422) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690772480=1037245284 :=
  positive_midpoint (a:=23690403840) (b:=23690772480) (c:=23691124594) (lo:=1037229878) (mid:=1037245284) (hi:=1037259993) (u:=15406) (v:=14709) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690526720=1037234971 :=
  positive_midpoint (a:=23690403840) (b:=23690526720) (c:=23690772480) (lo:=1037229878) (mid:=1037234971) (hi:=1037245284) (u:=5093) (v:=10313) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690451090=1037231821 :=
  positive_midpoint (a:=23690403840) (b:=23690451090) (c:=23690526720) (lo:=1037229878) (mid:=1037231821) (hi:=1037234971) (u:=1943) (v:=3150) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690649600=1037240124 :=
  positive_midpoint (a:=23690526720) (b:=23690649600) (c:=23690772480) (lo:=1037234971) (mid:=1037240124) (hi:=1037245284) (u:=5153) (v:=5160) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691012341=1037255310 :=
  positive_midpoint (a:=23690772480) (b:=23691012341) (c:=23691124594) (lo:=1037245284) (mid:=1037255310) (hi:=1037259993) (u:=10026) (v:=4683) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690895360=1037250436 :=
  positive_midpoint (a:=23690772480) (b:=23690895360) (c:=23691012341) (lo:=1037245284) (mid:=1037250436) (hi:=1037255310) (u:=5152) (v:=4874) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691018240=1037255550 :=
  positive_midpoint (a:=23691012341) (b:=23691018240) (c:=23691124594) (lo:=1037255310) (mid:=1037255550) (hi:=1037259993) (u:=240) (v:=4443) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691509760=1037276235 :=
  positive_midpoint (a:=23691124594) (b:=23691509760) (c:=23691798137) (lo:=1037259993) (mid:=1037276235) (hi:=1037288415) (u:=16242) (v:=12180) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691264000=1037265868 :=
  positive_midpoint (a:=23691124594) (b:=23691264000) (c:=23691509760) (lo:=1037259993) (mid:=1037265868) (hi:=1037276235) (u:=5875) (v:=10367) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691141120=1037260663 :=
  positive_midpoint (a:=23691124594) (b:=23691141120) (c:=23691264000) (lo:=1037259993) (mid:=1037260663) (hi:=1037265868) (u:=670) (v:=5205) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691386880=1037271020 :=
  positive_midpoint (a:=23691264000) (b:=23691386880) (c:=23691509760) (lo:=1037265868) (mid:=1037271020) (hi:=1037276235) (u:=5152) (v:=5215) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691685877=1037283657 :=
  positive_midpoint (a:=23691509760) (b:=23691685877) (c:=23691798137) (lo:=1037276235) (mid:=1037283657) (hi:=1037288415) (u:=7422) (v:=4758) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691632640=1037281419 :=
  positive_midpoint (a:=23691509760) (b:=23691632640) (c:=23691685877) (lo:=1037276235) (mid:=1037281419) (hi:=1037283657) (u:=5184) (v:=2238) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691755520=1037286616 :=
  positive_midpoint (a:=23691685877) (b:=23691755520) (c:=23691798137) (lo:=1037283657) (mid:=1037286616) (hi:=1037288415) (u:=2959) (v:=1799) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692492800=1037317419 :=
  positive_midpoint (a:=23691798137) (b:=23692492800) (c:=23693230080) (lo:=1037288415) (mid:=1037317419) (hi:=1037348262) (u:=29004) (v:=30843) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692124160=1037302038 :=
  positive_midpoint (a:=23691798137) (b:=23692124160) (c:=23692492800) (lo:=1037288415) (mid:=1037302038) (hi:=1037317419) (u:=13623) (v:=15381) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692001280=1037296883 :=
  positive_midpoint (a:=23691798137) (b:=23692001280) (c:=23692124160) (lo:=1037288415) (mid:=1037296883) (hi:=1037302038) (u:=8468) (v:=5155) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23691878400=1037291769 :=
  positive_midpoint (a:=23691798137) (b:=23691878400) (c:=23692001280) (lo:=1037288415) (mid:=1037291769) (hi:=1037296883) (u:=3354) (v:=5114) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692022660=1037297758 :=
  positive_midpoint (a:=23692001280) (b:=23692022660) (c:=23692124160) (lo:=1037296883) (mid:=1037297758) (hi:=1037302038) (u:=875) (v:=4280) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692359452=1037311854 :=
  positive_midpoint (a:=23692124160) (b:=23692359452) (c:=23692492800) (lo:=1037302038) (mid:=1037311854) (hi:=1037317419) (u:=9816) (v:=5565) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692247040=1037307120 :=
  positive_midpoint (a:=23692124160) (b:=23692247040) (c:=23692359452) (lo:=1037302038) (mid:=1037307120) (hi:=1037311854) (u:=5082) (v:=4734) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692369920=1037312302 :=
  positive_midpoint (a:=23692359452) (b:=23692369920) (c:=23692492800) (lo:=1037311854) (mid:=1037312302) (hi:=1037317419) (u:=448) (v:=5117) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692861440=1037332813 :=
  positive_midpoint (a:=23692492800) (b:=23692861440) (c:=23693230080) (lo:=1037317419) (mid:=1037332813) (hi:=1037348262) (u:=15394) (v:=15449) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692738560=1037327668 :=
  positive_midpoint (a:=23692492800) (b:=23692738560) (c:=23692861440) (lo:=1037317419) (mid:=1037327668) (hi:=1037332813) (u:=10249) (v:=5145) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692615680=1037322580 :=
  positive_midpoint (a:=23692492800) (b:=23692615680) (c:=23692738560) (lo:=1037317419) (mid:=1037322580) (hi:=1037327668) (u:=5161) (v:=5088) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692808522=1037330590 :=
  positive_midpoint (a:=23692738560) (b:=23692808522) (c:=23692861440) (lo:=1037327668) (mid:=1037330590) (hi:=1037332813) (u:=2922) (v:=2223) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693107200=1037343118 :=
  positive_midpoint (a:=23692861440) (b:=23693107200) (c:=23693230080) (lo:=1037332813) (mid:=1037343118) (hi:=1037348262) (u:=10305) (v:=5144) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23692984320=1037337957 :=
  positive_midpoint (a:=23692861440) (b:=23692984320) (c:=23693107200) (lo:=1037332813) (mid:=1037337957) (hi:=1037343118) (u:=5144) (v:=5161) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693145337=1037344743 :=
  positive_midpoint (a:=23693107200) (b:=23693145337) (c:=23693230080) (lo:=1037343118) (mid:=1037344743) (hi:=1037348262) (u:=1625) (v:=3519) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694950400=1037420220 :=
  positive_midpoint (a:=23693230080) (b:=23694950400) (c:=23696793600) (lo:=1037348262) (mid:=1037420220) (hi:=1037497270) (u:=71958) (v:=77050) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694090240=1037384186 :=
  positive_midpoint (a:=23693230080) (b:=23694090240) (c:=23694950400) (lo:=1037348262) (mid:=1037384186) (hi:=1037420220) (u:=35924) (v:=36034) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693598720=1037363690 :=
  positive_midpoint (a:=23693230080) (b:=23693598720) (c:=23694090240) (lo:=1037348262) (mid:=1037363690) (hi:=1037384186) (u:=15428) (v:=20496) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693475840=1037358515 :=
  positive_midpoint (a:=23693230080) (b:=23693475840) (c:=23693598720) (lo:=1037348262) (mid:=1037358515) (hi:=1037363690) (u:=10253) (v:=5175) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693352960=1037353418 :=
  positive_midpoint (a:=23693230080) (b:=23693352960) (c:=23693475840) (lo:=1037348262) (mid:=1037353418) (hi:=1037358515) (u:=5156) (v:=5097) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693482160=1037358781 :=
  positive_midpoint (a:=23693475840) (b:=23693482160) (c:=23693598720) (lo:=1037358515) (mid:=1037358781) (hi:=1037363690) (u:=266) (v:=4909) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693844480=1037373988 :=
  positive_midpoint (a:=23693598720) (b:=23693844480) (c:=23694090240) (lo:=1037363690) (mid:=1037373988) (hi:=1037384186) (u:=10298) (v:=10198) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693721600=1037368819 :=
  positive_midpoint (a:=23693598720) (b:=23693721600) (c:=23693844480) (lo:=1037363690) (mid:=1037368819) (hi:=1037373988) (u:=5129) (v:=5169) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23693967360=1037379090 :=
  positive_midpoint (a:=23693844480) (b:=23693967360) (c:=23694090240) (lo:=1037373988) (mid:=1037379090) (hi:=1037384186) (u:=5102) (v:=5096) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694458880=1037399609 :=
  positive_midpoint (a:=23694090240) (b:=23694458880) (c:=23694950400) (lo:=1037384186) (mid:=1037399609) (hi:=1037420220) (u:=15423) (v:=20611) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694336000=1037394426 :=
  positive_midpoint (a:=23694090240) (b:=23694336000) (c:=23694458880) (lo:=1037384186) (mid:=1037394426) (hi:=1037399609) (u:=10240) (v:=5183) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694213120=1037389326 :=
  positive_midpoint (a:=23694090240) (b:=23694213120) (c:=23694336000) (lo:=1037384186) (mid:=1037389326) (hi:=1037394426) (u:=5140) (v:=5100) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694380404=1037396287 :=
  positive_midpoint (a:=23694336000) (b:=23694380404) (c:=23694458880) (lo:=1037394426) (mid:=1037396287) (hi:=1037399609) (u:=1861) (v:=3322) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694704640=1037409949 :=
  positive_midpoint (a:=23694458880) (b:=23694704640) (c:=23694950400) (lo:=1037399609) (mid:=1037409949) (hi:=1037420220) (u:=10340) (v:=10271) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694581760=1037404764 :=
  positive_midpoint (a:=23694458880) (b:=23694581760) (c:=23694704640) (lo:=1037399609) (mid:=1037404764) (hi:=1037409949) (u:=5155) (v:=5185) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23694827520=1037415049 :=
  positive_midpoint (a:=23694704640) (b:=23694827520) (c:=23694950400) (lo:=1037409949) (mid:=1037415049) (hi:=1037420220) (u:=5100) (v:=5171) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695810560=1037456210 :=
  positive_midpoint (a:=23694950400) (b:=23695810560) (c:=23696793600) (lo:=1037420220) (mid:=1037456210) (hi:=1037497270) (u:=35990) (v:=41060) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695319040=1037435724 :=
  positive_midpoint (a:=23694950400) (b:=23695319040) (c:=23695810560) (lo:=1037420220) (mid:=1037435724) (hi:=1037456210) (u:=15504) (v:=20486) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695073280=1037425368 :=
  positive_midpoint (a:=23694950400) (b:=23695073280) (c:=23695319040) (lo:=1037420220) (mid:=1037425368) (hi:=1037435724) (u:=5148) (v:=10356) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695054132=1037424583 :=
  positive_midpoint (a:=23694950400) (b:=23695054132) (c:=23695073280) (lo:=1037420220) (mid:=1037424583) (hi:=1037425368) (u:=4363) (v:=785) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695196160=1037430563 :=
  positive_midpoint (a:=23695073280) (b:=23695196160) (c:=23695319040) (lo:=1037425368) (mid:=1037430563) (hi:=1037435724) (u:=5195) (v:=5161) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695564800=1037446001 :=
  positive_midpoint (a:=23695319040) (b:=23695564800) (c:=23695810560) (lo:=1037435724) (mid:=1037446001) (hi:=1037456210) (u:=10277) (v:=10209) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695441920=1037440879 :=
  positive_midpoint (a:=23695319040) (b:=23695441920) (c:=23695564800) (lo:=1037435724) (mid:=1037440879) (hi:=1037446001) (u:=5155) (v:=5122) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695687680=1037451094 :=
  positive_midpoint (a:=23695564800) (b:=23695687680) (c:=23695810560) (lo:=1037446001) (mid:=1037451094) (hi:=1037456210) (u:=5093) (v:=5116) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696302080=1037476802 :=
  positive_midpoint (a:=23695810560) (b:=23696302080) (c:=23696793600) (lo:=1037456210) (mid:=1037476802) (hi:=1037497270) (u:=20592) (v:=20468) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696056320=1037466478 :=
  positive_midpoint (a:=23695810560) (b:=23696056320) (c:=23696302080) (lo:=1037456210) (mid:=1037466478) (hi:=1037476802) (u:=10268) (v:=10324) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23695933440=1037461276 :=
  positive_midpoint (a:=23695810560) (b:=23695933440) (c:=23696056320) (lo:=1037456210) (mid:=1037461276) (hi:=1037466478) (u:=5066) (v:=5202) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696179200=1037471650 :=
  positive_midpoint (a:=23696056320) (b:=23696179200) (c:=23696302080) (lo:=1037466478) (mid:=1037471650) (hi:=1037476802) (u:=5172) (v:=5152) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696547840=1037487009 :=
  positive_midpoint (a:=23696302080) (b:=23696547840) (c:=23696793600) (lo:=1037476802) (mid:=1037487009) (hi:=1037497270) (u:=10207) (v:=10261) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696424960=1037481964 :=
  positive_midpoint (a:=23696302080) (b:=23696424960) (c:=23696547840) (lo:=1037476802) (mid:=1037481964) (hi:=1037487009) (u:=5162) (v:=5045) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696670720=1037492168 :=
  positive_midpoint (a:=23696547840) (b:=23696670720) (c:=23696793600) (lo:=1037487009) (mid:=1037492168) (hi:=1037497270) (u:=5159) (v:=5102) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank422111FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23690451089:ℕ).primeCounting=1037231821 := c65 h0 h1
theorem rank422101FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23691012340:ℕ).primeCounting=1037255310 := c70 h0 h1
theorem rank422099FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23691124593:ℕ).primeCounting=1037259993 := c72 h0 h1
theorem rank422089FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23691685876:ℕ).primeCounting=1037283657 := c78 h0 h1
theorem rank422087FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23691798136:ℕ).primeCounting=1037288415 := c80 h0 h1
theorem rank422083FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23692022659:ℕ).primeCounting=1037297758 := c83 h0 h1
theorem rank422077FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23692359451:ℕ).primeCounting=1037311854 := c86 h0 h1
theorem rank422069FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23692808521:ℕ).primeCounting=1037330590 := c91 h0 h1
theorem rank422063FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23693145336:ℕ).primeCounting=1037344743 := c95 h0 h1
theorem rank422057FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23693482159:ℕ).primeCounting=1037358781 := c99 h0 h1
theorem rank422041FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23694380403:ℕ).primeCounting=1037396287 := c107 h0 h1
theorem rank422029FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23695054131:ℕ).primeCounting=1037424583 := c113 h0 h1
end ConfirmedCensus23683522560To24186839040
