module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c96 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210464791=1142492470 :=
  positive_midpoint (a:=26207232000) (b:=26210464791) (c:=26213867520) (lo:=1142357673) (mid:=1142492470) (hi:=1142633942) (u:=134797) (v:=141472) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208952320=1142429302 :=
  positive_midpoint (a:=26207232000) (b:=26208952320) (c:=26210464791) (lo:=1142357673) (mid:=1142429302) (hi:=1142492470) (u:=71629) (v:=63168) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208092160=1142393574 :=
  positive_midpoint (a:=26207232000) (b:=26208092160) (c:=26208952320) (lo:=1142357673) (mid:=1142393574) (hi:=1142429302) (u:=35901) (v:=35728) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207600640=1142373124 :=
  positive_midpoint (a:=26207232000) (b:=26207600640) (c:=26208092160) (lo:=1142357673) (mid:=1142373124) (hi:=1142393574) (u:=15451) (v:=20450) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207477760=1142367923 :=
  positive_midpoint (a:=26207232000) (b:=26207477760) (c:=26207600640) (lo:=1142357673) (mid:=1142367923) (hi:=1142373124) (u:=10250) (v:=5201) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207354880=1142362789 :=
  positive_midpoint (a:=26207232000) (b:=26207354880) (c:=26207477760) (lo:=1142357673) (mid:=1142362789) (hi:=1142367923) (u:=5116) (v:=5134) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207579757=1142372244 :=
  positive_midpoint (a:=26207477760) (b:=26207579757) (c:=26207600640) (lo:=1142367923) (mid:=1142372244) (hi:=1142373124) (u:=4321) (v:=880) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207846400=1142383379 :=
  positive_midpoint (a:=26207600640) (b:=26207846400) (c:=26208092160) (lo:=1142373124) (mid:=1142383379) (hi:=1142393574) (u:=10255) (v:=10195) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207723520=1142378234 :=
  positive_midpoint (a:=26207600640) (b:=26207723520) (c:=26207846400) (lo:=1142373124) (mid:=1142378234) (hi:=1142383379) (u:=5110) (v:=5145) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207969280=1142388472 :=
  positive_midpoint (a:=26207846400) (b:=26207969280) (c:=26208092160) (lo:=1142383379) (mid:=1142388472) (hi:=1142393574) (u:=5093) (v:=5102) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208460800=1142408841 :=
  positive_midpoint (a:=26208092160) (b:=26208460800) (c:=26208952320) (lo:=1142393574) (mid:=1142408841) (hi:=1142429302) (u:=15267) (v:=20461) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208266612=1142400796 :=
  positive_midpoint (a:=26208092160) (b:=26208266612) (c:=26208460800) (lo:=1142393574) (mid:=1142400796) (hi:=1142408841) (u:=7222) (v:=8045) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208215040=1142398630 :=
  positive_midpoint (a:=26208092160) (b:=26208215040) (c:=26208266612) (lo:=1142393574) (mid:=1142398630) (hi:=1142400796) (u:=5056) (v:=2166) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208337920=1142403722 :=
  positive_midpoint (a:=26208266612) (b:=26208337920) (c:=26208460800) (lo:=1142400796) (mid:=1142403722) (hi:=1142408841) (u:=2926) (v:=5119) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208706560=1142419039 :=
  positive_midpoint (a:=26208460800) (b:=26208706560) (c:=26208952320) (lo:=1142408841) (mid:=1142419039) (hi:=1142429302) (u:=10198) (v:=10263) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208583680=1142413912 :=
  positive_midpoint (a:=26208460800) (b:=26208583680) (c:=26208706560) (lo:=1142408841) (mid:=1142413912) (hi:=1142419039) (u:=5071) (v:=5127) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26208829440=1142424190 :=
  positive_midpoint (a:=26208706560) (b:=26208829440) (c:=26208952320) (lo:=1142419039) (mid:=1142424190) (hi:=1142429302) (u:=5151) (v:=5112) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209812480=1142465106 :=
  positive_midpoint (a:=26208952320) (b:=26209812480) (c:=26210464791) (lo:=1142429302) (mid:=1142465106) (hi:=1142492470) (u:=35804) (v:=27364) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209443840=1142449757 :=
  positive_midpoint (a:=26208952320) (b:=26209443840) (c:=26209812480) (lo:=1142429302) (mid:=1142449757) (hi:=1142465106) (u:=20455) (v:=15349) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209198080=1142439557 :=
  positive_midpoint (a:=26208952320) (b:=26209198080) (c:=26209443840) (lo:=1142429302) (mid:=1142439557) (hi:=1142449757) (u:=10255) (v:=10200) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209075200=1142434377 :=
  positive_midpoint (a:=26208952320) (b:=26209075200) (c:=26209198080) (lo:=1142429302) (mid:=1142434377) (hi:=1142439557) (u:=5075) (v:=5180) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209320960=1142444630 :=
  positive_midpoint (a:=26209198080) (b:=26209320960) (c:=26209443840) (lo:=1142439557) (mid:=1142444630) (hi:=1142449757) (u:=5073) (v:=5127) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209566720=1142454839 :=
  positive_midpoint (a:=26209443840) (b:=26209566720) (c:=26209812480) (lo:=1142449757) (mid:=1142454839) (hi:=1142465106) (u:=5082) (v:=10267) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209503042=1142452233 :=
  positive_midpoint (a:=26209443840) (b:=26209503042) (c:=26209566720) (lo:=1142449757) (mid:=1142452233) (hi:=1142454839) (u:=2476) (v:=2606) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209689600=1142459983 :=
  positive_midpoint (a:=26209566720) (b:=26209689600) (c:=26209812480) (lo:=1142454839) (mid:=1142459983) (hi:=1142465106) (u:=5144) (v:=5123) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210181120=1142480567 :=
  positive_midpoint (a:=26209812480) (b:=26210181120) (c:=26210464791) (lo:=1142465106) (mid:=1142480567) (hi:=1142492470) (u:=15461) (v:=11903) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210052604=1142475186 :=
  positive_midpoint (a:=26209812480) (b:=26210052604) (c:=26210181120) (lo:=1142465106) (mid:=1142475186) (hi:=1142480567) (u:=10080) (v:=5381) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26209935360=1142470253 :=
  positive_midpoint (a:=26209812480) (b:=26209935360) (c:=26210052604) (lo:=1142465106) (mid:=1142470253) (hi:=1142475186) (u:=5147) (v:=4933) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210058240=1142475428 :=
  positive_midpoint (a:=26210052604) (b:=26210058240) (c:=26210181120) (lo:=1142475186) (mid:=1142475428) (hi:=1142480567) (u:=242) (v:=5139) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210327394=1142486762 :=
  positive_midpoint (a:=26210181120) (b:=26210327394) (c:=26210464791) (lo:=1142480567) (mid:=1142486762) (hi:=1142492470) (u:=6195) (v:=5708) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210304000=1142485759 :=
  positive_midpoint (a:=26210181120) (b:=26210304000) (c:=26210327394) (lo:=1142480567) (mid:=1142485759) (hi:=1142486762) (u:=5192) (v:=1003) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210426880=1142490867 :=
  positive_midpoint (a:=26210327394) (b:=26210426880) (c:=26210464791) (lo:=1142486762) (mid:=1142490867) (hi:=1142492470) (u:=4105) (v:=1603) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212147200=1142562433 :=
  positive_midpoint (a:=26210464791) (b:=26212147200) (c:=26213867520) (lo:=1142492470) (mid:=1142562433) (hi:=1142633942) (u:=69963) (v:=71509) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211287040=1142526550 :=
  positive_midpoint (a:=26210464791) (b:=26211287040) (c:=26212147200) (lo:=1142492470) (mid:=1142526550) (hi:=1142562433) (u:=34080) (v:=35883) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210795520=1142506156 :=
  positive_midpoint (a:=26210464791) (b:=26210795520) (c:=26211287040) (lo:=1142492470) (mid:=1142506156) (hi:=1142526550) (u:=13686) (v:=20394) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210672640=1142501072 :=
  positive_midpoint (a:=26210464791) (b:=26210672640) (c:=26210795520) (lo:=1142492470) (mid:=1142501072) (hi:=1142506156) (u:=8602) (v:=5084) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210549760=1142495938 :=
  positive_midpoint (a:=26210464791) (b:=26210549760) (c:=26210672640) (lo:=1142492470) (mid:=1142495938) (hi:=1142501072) (u:=3468) (v:=5134) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210739589=1142503795 :=
  positive_midpoint (a:=26210672640) (b:=26210739589) (c:=26210795520) (lo:=1142501072) (mid:=1142503795) (hi:=1142506156) (u:=2723) (v:=2361) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211041280=1142516390 :=
  positive_midpoint (a:=26210795520) (b:=26211041280) (c:=26211287040) (lo:=1142506156) (mid:=1142516390) (hi:=1142526550) (u:=10234) (v:=10160) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26210918400=1142511220 :=
  positive_midpoint (a:=26210795520) (b:=26210918400) (c:=26211041280) (lo:=1142506156) (mid:=1142511220) (hi:=1142516390) (u:=5064) (v:=5170) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211164160=1142521480 :=
  positive_midpoint (a:=26211041280) (b:=26211164160) (c:=26211287040) (lo:=1142516390) (mid:=1142521480) (hi:=1142526550) (u:=5090) (v:=5070) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211701428=1142543867 :=
  positive_midpoint (a:=26211287040) (b:=26211701428) (c:=26212147200) (lo:=1142526550) (mid:=1142543867) (hi:=1142562433) (u:=17317) (v:=18566) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211532800=1142536775 :=
  positive_midpoint (a:=26211287040) (b:=26211532800) (c:=26211701428) (lo:=1142526550) (mid:=1142536775) (hi:=1142543867) (u:=10225) (v:=7092) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211409920=1142531639 :=
  positive_midpoint (a:=26211287040) (b:=26211409920) (c:=26211532800) (lo:=1142526550) (mid:=1142531639) (hi:=1142536775) (u:=5089) (v:=5136) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211655680=1142541973 :=
  positive_midpoint (a:=26211532800) (b:=26211655680) (c:=26211701428) (lo:=1142536775) (mid:=1142541973) (hi:=1142543867) (u:=5198) (v:=1894) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211901440=1142552195 :=
  positive_midpoint (a:=26211701428) (b:=26211901440) (c:=26212147200) (lo:=1142543867) (mid:=1142552195) (hi:=1142562433) (u:=8328) (v:=10238) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26211778560=1142547054 :=
  positive_midpoint (a:=26211701428) (b:=26211778560) (c:=26211901440) (lo:=1142543867) (mid:=1142547054) (hi:=1142552195) (u:=3187) (v:=5141) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212024320=1142557285 :=
  positive_midpoint (a:=26211901440) (b:=26212024320) (c:=26212147200) (lo:=1142552195) (mid:=1142557285) (hi:=1142562433) (u:=5090) (v:=5148) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213130240=1142603248 :=
  positive_midpoint (a:=26212147200) (b:=26213130240) (c:=26213867520) (lo:=1142562433) (mid:=1142603248) (hi:=1142633942) (u:=40815) (v:=30694) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212638720=1142582852 :=
  positive_midpoint (a:=26212147200) (b:=26212638720) (c:=26213130240) (lo:=1142562433) (mid:=1142582852) (hi:=1142603248) (u:=20419) (v:=20396) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212392960=1142572629 :=
  positive_midpoint (a:=26212147200) (b:=26212392960) (c:=26212638720) (lo:=1142562433) (mid:=1142572629) (hi:=1142582852) (u:=10196) (v:=10223) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212270080=1142567521 :=
  positive_midpoint (a:=26212147200) (b:=26212270080) (c:=26212392960) (lo:=1142562433) (mid:=1142567521) (hi:=1142572629) (u:=5088) (v:=5108) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212515840=1142577742 :=
  positive_midpoint (a:=26212392960) (b:=26212515840) (c:=26212638720) (lo:=1142572629) (mid:=1142577742) (hi:=1142582852) (u:=5113) (v:=5110) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212884480=1142593157 :=
  positive_midpoint (a:=26212638720) (b:=26212884480) (c:=26213130240) (lo:=1142582852) (mid:=1142593157) (hi:=1142603248) (u:=10305) (v:=10091) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26212761600=1142588056 :=
  positive_midpoint (a:=26212638720) (b:=26212761600) (c:=26212884480) (lo:=1142582852) (mid:=1142588056) (hi:=1142593157) (u:=5204) (v:=5101) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213007360=1142598159 :=
  positive_midpoint (a:=26212884480) (b:=26213007360) (c:=26213130240) (lo:=1142593157) (mid:=1142598159) (hi:=1142603248) (u:=5002) (v:=5089) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213498880=1142618637 :=
  positive_midpoint (a:=26213130240) (b:=26213498880) (c:=26213867520) (lo:=1142603248) (mid:=1142618637) (hi:=1142633942) (u:=15389) (v:=15305) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213253120=1142608349 :=
  positive_midpoint (a:=26213130240) (b:=26213253120) (c:=26213498880) (lo:=1142603248) (mid:=1142608349) (hi:=1142618637) (u:=5101) (v:=10288) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213213033=1142606680 :=
  positive_midpoint (a:=26213130240) (b:=26213213033) (c:=26213253120) (lo:=1142603248) (mid:=1142606680) (hi:=1142608349) (u:=3432) (v:=1669) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213376000=1142613524 :=
  positive_midpoint (a:=26213253120) (b:=26213376000) (c:=26213498880) (lo:=1142608349) (mid:=1142613524) (hi:=1142618637) (u:=5175) (v:=5113) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213625319=1142623892 :=
  positive_midpoint (a:=26213498880) (b:=26213625319) (c:=26213867520) (lo:=1142618637) (mid:=1142623892) (hi:=1142633942) (u:=5255) (v:=10050) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213621760=1142623743 :=
  positive_midpoint (a:=26213498880) (b:=26213621760) (c:=26213625319) (lo:=1142618637) (mid:=1142623743) (hi:=1142623892) (u:=5106) (v:=149) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213744640=1142628843 :=
  positive_midpoint (a:=26213625319) (b:=26213744640) (c:=26213867520) (lo:=1142623892) (mid:=1142628843) (hi:=1142633942) (u:=4951) (v:=5099) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank381569FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26207579756:ℕ).primeCounting=1142372244 := c67 h0 h1
theorem rank381559FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26208266611:ℕ).primeCounting=1142400796 := c74 h0 h1
theorem rank381541FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26209503041:ℕ).primeCounting=1142452233 := c85 h0 h1
theorem rank381533FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26210052603:ℕ).primeCounting=1142475186 := c90 h0 h1
theorem rank381529FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26210327393:ℕ).primeCounting=1142486762 := c94 h0 h1
theorem rank381527FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26210464790:ℕ).primeCounting=1142492470 := c96 h0 h1
theorem rank381523FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26210739588:ℕ).primeCounting=1142503795 := c99 h0 h1
theorem rank381509FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26211701427:ℕ).primeCounting=1142543867 := c108 h0 h1
theorem rank381487FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26213213032:ℕ).primeCounting=1142606680 := c121 h0 h1
theorem rank381481FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26213625318:ℕ).primeCounting=1142623892 := c126 h0 h1
end ConfirmedCensus26200104960To26703421440
