module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c160 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183037440=932025526 :=
  positive_midpoint (a:=21179842560) (b:=21183037440) (c:=21186232320) (lo:=931891131) (mid:=932025526) (hi:=932159488) (u:=134395) (v:=133962) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181317120=931953142 :=
  positive_midpoint (a:=21179842560) (b:=21181317120) (c:=21183037440) (lo:=931891131) (mid:=931953142) (hi:=932025526) (u:=62011) (v:=72384) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180579840=931922249 :=
  positive_midpoint (a:=21179842560) (b:=21180579840) (c:=21181317120) (lo:=931891131) (mid:=931922249) (hi:=931953142) (u:=31118) (v:=30893) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180211200=931906661 :=
  positive_midpoint (a:=21179842560) (b:=21180211200) (c:=21180579840) (lo:=931891131) (mid:=931906661) (hi:=931922249) (u:=15530) (v:=15588) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180088320=931901477 :=
  positive_midpoint (a:=21179842560) (b:=21180088320) (c:=21180211200) (lo:=931891131) (mid:=931901477) (hi:=931906661) (u:=10346) (v:=5184) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179965440=931896339 :=
  positive_midpoint (a:=21179842560) (b:=21179965440) (c:=21180088320) (lo:=931891131) (mid:=931896339) (hi:=931901477) (u:=5208) (v:=5138) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180203288=931906306 :=
  positive_midpoint (a:=21180088320) (b:=21180203288) (c:=21180211200) (lo:=931901477) (mid:=931906306) (hi:=931906661) (u:=4829) (v:=355) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180456960=931917089 :=
  positive_midpoint (a:=21180211200) (b:=21180456960) (c:=21180579840) (lo:=931906661) (mid:=931917089) (hi:=931922249) (u:=10428) (v:=5160) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180334080=931911865 :=
  positive_midpoint (a:=21180211200) (b:=21180334080) (c:=21180456960) (lo:=931906661) (mid:=931911865) (hi:=931917089) (u:=5204) (v:=5224) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180472452=931917719 :=
  positive_midpoint (a:=21180456960) (b:=21180472452) (c:=21180579840) (lo:=931917089) (mid:=931917719) (hi:=931922249) (u:=630) (v:=4530) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180921074=931936465 :=
  positive_midpoint (a:=21180579840) (b:=21180921074) (c:=21181317120) (lo:=931922249) (mid:=931936465) (hi:=931953142) (u:=14216) (v:=16677) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180741623=931928989 :=
  positive_midpoint (a:=21180579840) (b:=21180741623) (c:=21180921074) (lo:=931922249) (mid:=931928989) (hi:=931936465) (u:=6740) (v:=7476) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180702720=931927383 :=
  positive_midpoint (a:=21180579840) (b:=21180702720) (c:=21180741623) (lo:=931922249) (mid:=931927383) (hi:=931928989) (u:=5134) (v:=1606) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180825600=931932501 :=
  positive_midpoint (a:=21180741623) (b:=21180825600) (c:=21180921074) (lo:=931928989) (mid:=931932501) (hi:=931936465) (u:=3512) (v:=3964) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181071360=931942788 :=
  positive_midpoint (a:=21180921074) (b:=21181071360) (c:=21181317120) (lo:=931936465) (mid:=931942788) (hi:=931953142) (u:=6323) (v:=10354) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21180948480=931937652 :=
  positive_midpoint (a:=21180921074) (b:=21180948480) (c:=21181071360) (lo:=931936465) (mid:=931937652) (hi:=931942788) (u:=1187) (v:=5136) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181194240=931948025 :=
  positive_midpoint (a:=21181071360) (b:=21181194240) (c:=21181317120) (lo:=931942788) (mid:=931948025) (hi:=931953142) (u:=5237) (v:=5117) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182054400=931984180 :=
  positive_midpoint (a:=21181317120) (b:=21182054400) (c:=21183037440) (lo:=931953142) (mid:=931984180) (hi:=932025526) (u:=31038) (v:=41346) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181685760=931968576 :=
  positive_midpoint (a:=21181317120) (b:=21181685760) (c:=21182054400) (lo:=931953142) (mid:=931968576) (hi:=931984180) (u:=15434) (v:=15604) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181459445=931959117 :=
  positive_midpoint (a:=21181317120) (b:=21181459445) (c:=21181685760) (lo:=931953142) (mid:=931959117) (hi:=931968576) (u:=5975) (v:=9459) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181440000=931958277 :=
  positive_midpoint (a:=21181317120) (b:=21181440000) (c:=21181459445) (lo:=931953142) (mid:=931958277) (hi:=931959117) (u:=5135) (v:=840) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181562880=931963472 :=
  positive_midpoint (a:=21181459445) (b:=21181562880) (c:=21181685760) (lo:=931959117) (mid:=931963472) (hi:=931968576) (u:=4355) (v:=5104) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181818375=931974188 :=
  positive_midpoint (a:=21181685760) (b:=21181818375) (c:=21182054400) (lo:=931968576) (mid:=931974188) (hi:=931984180) (u:=5612) (v:=9992) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181808640=931973769 :=
  positive_midpoint (a:=21181685760) (b:=21181808640) (c:=21181818375) (lo:=931968576) (mid:=931973769) (hi:=931974188) (u:=5193) (v:=419) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21181931520=931978966 :=
  positive_midpoint (a:=21181818375) (b:=21181931520) (c:=21182054400) (lo:=931974188) (mid:=931978966) (hi:=931984180) (u:=4778) (v:=5214) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182545920=932004832 :=
  positive_midpoint (a:=21182054400) (b:=21182545920) (c:=21183037440) (lo:=931984180) (mid:=932004832) (hi:=932025526) (u:=20652) (v:=20694) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182300160=931994508 :=
  positive_midpoint (a:=21182054400) (b:=21182300160) (c:=21182545920) (lo:=931984180) (mid:=931994508) (hi:=932004832) (u:=10328) (v:=10324) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182177280=931989334 :=
  positive_midpoint (a:=21182054400) (b:=21182177280) (c:=21182300160) (lo:=931984180) (mid:=931989334) (hi:=931994508) (u:=5154) (v:=5174) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182423040=931999746 :=
  positive_midpoint (a:=21182300160) (b:=21182423040) (c:=21182545920) (lo:=931994508) (mid:=931999746) (hi:=932004832) (u:=5238) (v:=5086) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182791680=932015286 :=
  positive_midpoint (a:=21182545920) (b:=21182791680) (c:=21183037440) (lo:=932004832) (mid:=932015286) (hi:=932025526) (u:=10454) (v:=10240) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182668800=932010049 :=
  positive_midpoint (a:=21182545920) (b:=21182668800) (c:=21182791680) (lo:=932004832) (mid:=932010049) (hi:=932015286) (u:=5217) (v:=5237) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21182914560=932020369 :=
  positive_midpoint (a:=21182791680) (b:=21182914560) (c:=21183037440) (lo:=932015286) (mid:=932020369) (hi:=932025526) (u:=5083) (v:=5157) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184512000=932087409 :=
  positive_midpoint (a:=21183037440) (b:=21184512000) (c:=21186232320) (lo:=932025526) (mid:=932087409) (hi:=932159488) (u:=61883) (v:=72079) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183774720=932056436 :=
  positive_midpoint (a:=21183037440) (b:=21183774720) (c:=21184512000) (lo:=932025526) (mid:=932056436) (hi:=932087409) (u:=30910) (v:=30973) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183433708=932042156 :=
  positive_midpoint (a:=21183037440) (b:=21183433708) (c:=21183774720) (lo:=932025526) (mid:=932042156) (hi:=932056436) (u:=16630) (v:=14280) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183283200=932035795 :=
  positive_midpoint (a:=21183037440) (b:=21183283200) (c:=21183433708) (lo:=932025526) (mid:=932035795) (hi:=932042156) (u:=10269) (v:=6361) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183160320=932030677 :=
  positive_midpoint (a:=21183037440) (b:=21183160320) (c:=21183283200) (lo:=932025526) (mid:=932030677) (hi:=932035795) (u:=5151) (v:=5118) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183406080=932041040 :=
  positive_midpoint (a:=21183283200) (b:=21183406080) (c:=21183433708) (lo:=932035795) (mid:=932041040) (hi:=932042156) (u:=5245) (v:=1116) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183613205=932049742 :=
  positive_midpoint (a:=21183433708) (b:=21183613205) (c:=21183774720) (lo:=932042156) (mid:=932049742) (hi:=932056436) (u:=7586) (v:=6694) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183528960=932046070 :=
  positive_midpoint (a:=21183433708) (b:=21183528960) (c:=21183613205) (lo:=932042156) (mid:=932046070) (hi:=932049742) (u:=3914) (v:=3672) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183651840=932051316 :=
  positive_midpoint (a:=21183613205) (b:=21183651840) (c:=21183774720) (lo:=932049742) (mid:=932051316) (hi:=932056436) (u:=1574) (v:=5120) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184143360=932071981 :=
  positive_midpoint (a:=21183774720) (b:=21184143360) (c:=21184512000) (lo:=932056436) (mid:=932071981) (hi:=932087409) (u:=15545) (v:=15428) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183897600=932061638 :=
  positive_midpoint (a:=21183774720) (b:=21183897600) (c:=21184143360) (lo:=932056436) (mid:=932061638) (hi:=932071981) (u:=5202) (v:=10343) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21183882455=932061003 :=
  positive_midpoint (a:=21183774720) (b:=21183882455) (c:=21183897600) (lo:=932056436) (mid:=932061003) (hi:=932061638) (u:=4567) (v:=635) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184020480=932066788 :=
  positive_midpoint (a:=21183897600) (b:=21184020480) (c:=21184143360) (lo:=932061638) (mid:=932066788) (hi:=932071981) (u:=5150) (v:=5193) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184266240=932077136 :=
  positive_midpoint (a:=21184143360) (b:=21184266240) (c:=21184512000) (lo:=932071981) (mid:=932077136) (hi:=932087409) (u:=5155) (v:=10273) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184151713=932072344 :=
  positive_midpoint (a:=21184143360) (b:=21184151713) (c:=21184266240) (lo:=932071981) (mid:=932072344) (hi:=932077136) (u:=363) (v:=4792) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184389120=932082331 :=
  positive_midpoint (a:=21184266240) (b:=21184389120) (c:=21184512000) (lo:=932077136) (mid:=932082331) (hi:=932087409) (u:=5195) (v:=5078) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185372160=932123503 :=
  positive_midpoint (a:=21184512000) (b:=21185372160) (c:=21186232320) (lo:=932087409) (mid:=932123503) (hi:=932159488) (u:=36094) (v:=35985) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185003520=932108023 :=
  positive_midpoint (a:=21184512000) (b:=21185003520) (c:=21185372160) (lo:=932087409) (mid:=932108023) (hi:=932123503) (u:=20614) (v:=15480) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184757760=932097687 :=
  positive_midpoint (a:=21184512000) (b:=21184757760) (c:=21185003520) (lo:=932087409) (mid:=932097687) (hi:=932108023) (u:=10278) (v:=10336) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184634880=932092533 :=
  positive_midpoint (a:=21184512000) (b:=21184634880) (c:=21184757760) (lo:=932087409) (mid:=932092533) (hi:=932097687) (u:=5124) (v:=5154) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21184880640=932102844 :=
  positive_midpoint (a:=21184757760) (b:=21184880640) (c:=21185003520) (lo:=932097687) (mid:=932102844) (hi:=932108023) (u:=5157) (v:=5179) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185228812=932117538 :=
  positive_midpoint (a:=21185003520) (b:=21185228812) (c:=21185372160) (lo:=932108023) (mid:=932117538) (hi:=932123503) (u:=9515) (v:=5965) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185126400=932113227 :=
  positive_midpoint (a:=21185003520) (b:=21185126400) (c:=21185228812) (lo:=932108023) (mid:=932113227) (hi:=932117538) (u:=5204) (v:=4311) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185249280=932118357 :=
  positive_midpoint (a:=21185228812) (b:=21185249280) (c:=21185372160) (lo:=932117538) (mid:=932118357) (hi:=932123503) (u:=819) (v:=5146) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185740800=932139035 :=
  positive_midpoint (a:=21185372160) (b:=21185740800) (c:=21186232320) (lo:=932123503) (mid:=932139035) (hi:=932159488) (u:=15532) (v:=20453) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185587869=932132503 :=
  positive_midpoint (a:=21185372160) (b:=21185587869) (c:=21185740800) (lo:=932123503) (mid:=932132503) (hi:=932139035) (u:=9000) (v:=6532) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185495040=932128632 :=
  positive_midpoint (a:=21185372160) (b:=21185495040) (c:=21185587869) (lo:=932123503) (mid:=932128632) (hi:=932132503) (u:=5129) (v:=3871) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185617920=932133802 :=
  positive_midpoint (a:=21185587869) (b:=21185617920) (c:=21185740800) (lo:=932132503) (mid:=932133802) (hi:=932139035) (u:=1299) (v:=5233) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185986560=932149251 :=
  positive_midpoint (a:=21185740800) (b:=21185986560) (c:=21186232320) (lo:=932139035) (mid:=932149251) (hi:=932159488) (u:=10216) (v:=10237) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21185863680=932144192 :=
  positive_midpoint (a:=21185740800) (b:=21185863680) (c:=21185986560) (lo:=932139035) (mid:=932144192) (hi:=932149251) (u:=5157) (v:=5059) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186109440=932154371 :=
  positive_midpoint (a:=21185986560) (b:=21186109440) (c:=21186232320) (lo:=932149251) (mid:=932154371) (hi:=932159488) (u:=5120) (v:=5117) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank472139FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21180203287:ℕ).primeCounting=931906306 := c131 h0 h1
theorem rank472133FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21180472451:ℕ).primeCounting=931917719 := c135 h0 h1
theorem rank472127FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21180741622:ℕ).primeCounting=931928989 := c138 h0 h1
theorem rank472123FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21180921073:ℕ).primeCounting=931936465 := c140 h0 h1
theorem rank472111FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21181459444:ℕ).primeCounting=931959117 := c146 h0 h1
theorem rank472103FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21181818374:ℕ).primeCounting=931974188 := c150 h0 h1
theorem rank472067FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21183433707:ℕ).primeCounting=932042156 := c164 h0 h1
theorem rank472063FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21183613204:ℕ).primeCounting=932049742 := c166 h0 h1
theorem rank472057FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21183882454:ℕ).primeCounting=932061003 := c169 h0 h1
theorem rank472051FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21184151712:ℕ).primeCounting=932072344 := c173 h0 h1
theorem rank472027FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21185228811:ℕ).primeCounting=932117538 := c182 h0 h1
theorem rank472019FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21185587868:ℕ).primeCounting=932132503 := c186 h0 h1
end ConfirmedCensus21166940160To21670256640
