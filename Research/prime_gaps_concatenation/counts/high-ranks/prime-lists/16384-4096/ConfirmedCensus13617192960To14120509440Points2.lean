module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c160 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630459170=611614534 :=
  positive_midpoint (a:=13627514880) (b:=13630459170) (c:=13633290240) (lo:=611488107) (mid:=611614534) (hi:=611735899) (u:=126427) (v:=121365) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628787270=611542791 :=
  positive_midpoint (a:=13627514880) (b:=13628787270) (c:=13630459170) (lo:=611488107) (mid:=611542791) (hi:=611614534) (u:=54684) (v:=71743) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628252160=611519826 :=
  positive_midpoint (a:=13627514880) (b:=13628252160) (c:=13628787270) (lo:=611488107) (mid:=611519826) (hi:=611542791) (u:=31719) (v:=22965) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13627821471=611501268 :=
  positive_midpoint (a:=13627514880) (b:=13627821471) (c:=13628252160) (lo:=611488107) (mid:=611501268) (hi:=611519826) (u:=13161) (v:=18558) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13627637760=611493402 :=
  positive_midpoint (a:=13627514880) (b:=13627637760) (c:=13627821471) (lo:=611488107) (mid:=611493402) (hi:=611501268) (u:=5295) (v:=7866) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13627561471=611490062 :=
  positive_midpoint (a:=13627514880) (b:=13627561471) (c:=13627637760) (lo:=611488107) (mid:=611490062) (hi:=611493402) (u:=1955) (v:=3340) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13627760640=611498674 :=
  positive_midpoint (a:=13627637760) (b:=13627760640) (c:=13627821471) (lo:=611493402) (mid:=611498674) (hi:=611501268) (u:=5272) (v:=2594) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628006400=611509274 :=
  positive_midpoint (a:=13627821471) (b:=13628006400) (c:=13628252160) (lo:=611501268) (mid:=611509274) (hi:=611519826) (u:=8006) (v:=10552) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13627883520=611503941 :=
  positive_midpoint (a:=13627821471) (b:=13627883520) (c:=13628006400) (lo:=611501268) (mid:=611503941) (hi:=611509274) (u:=2673) (v:=5333) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628129280=611514617 :=
  positive_midpoint (a:=13628006400) (b:=13628129280) (c:=13628252160) (lo:=611509274) (mid:=611514617) (hi:=611519826) (u:=5343) (v:=5209) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628564381=611533275 :=
  positive_midpoint (a:=13628252160) (b:=13628564381) (c:=13628787270) (lo:=611519826) (mid:=611533275) (hi:=611542791) (u:=13449) (v:=9516) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628490086=611530097 :=
  positive_midpoint (a:=13628252160) (b:=13628490086) (c:=13628564381) (lo:=611519826) (mid:=611530097) (hi:=611533275) (u:=10271) (v:=3178) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628375040=611525131 :=
  positive_midpoint (a:=13628252160) (b:=13628375040) (c:=13628490086) (lo:=611519826) (mid:=611525131) (hi:=611530097) (u:=5305) (v:=4966) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628497920=611530429 :=
  positive_midpoint (a:=13628490086) (b:=13628497920) (c:=13628564381) (lo:=611530097) (mid:=611530429) (hi:=611533275) (u:=332) (v:=2846) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628620800=611535682 :=
  positive_midpoint (a:=13628564381) (b:=13628620800) (c:=13628787270) (lo:=611533275) (mid:=611535682) (hi:=611542791) (u:=2407) (v:=7109) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628601529=611534876 :=
  positive_midpoint (a:=13628564381) (b:=13628601529) (c:=13628620800) (lo:=611533275) (mid:=611534876) (hi:=611535682) (u:=1601) (v:=806) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628743680=611540923 :=
  positive_midpoint (a:=13628620800) (b:=13628743680) (c:=13628787270) (lo:=611535682) (mid:=611540923) (hi:=611542791) (u:=5241) (v:=1868) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629604592=611577864 :=
  positive_midpoint (a:=13628787270) (b:=13629604592) (c:=13630459170) (lo:=611542791) (mid:=611577864) (hi:=611614534) (u:=35073) (v:=36670) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629235200=611561969 :=
  positive_midpoint (a:=13628787270) (b:=13629235200) (c:=13629604592) (lo:=611542791) (mid:=611561969) (hi:=611577864) (u:=19178) (v:=15895) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628989440=611551408 :=
  positive_midpoint (a:=13628787270) (b:=13628989440) (c:=13629235200) (lo:=611542791) (mid:=611551408) (hi:=611561969) (u:=8617) (v:=10561) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13628866560=611546163 :=
  positive_midpoint (a:=13628787270) (b:=13628866560) (c:=13628989440) (lo:=611542791) (mid:=611546163) (hi:=611551408) (u:=3372) (v:=5245) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629112320=611556677 :=
  positive_midpoint (a:=13628989440) (b:=13629112320) (c:=13629235200) (lo:=611551408) (mid:=611556677) (hi:=611561969) (u:=5269) (v:=5292) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629480960=611572495 :=
  positive_midpoint (a:=13629235200) (b:=13629480960) (c:=13629604592) (lo:=611561969) (mid:=611572495) (hi:=611577864) (u:=10526) (v:=5369) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629358080=611567170 :=
  positive_midpoint (a:=13629235200) (b:=13629358080) (c:=13629480960) (lo:=611561969) (mid:=611567170) (hi:=611572495) (u:=5201) (v:=5325) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629603840=611577832 :=
  positive_midpoint (a:=13629480960) (b:=13629603840) (c:=13629604592) (lo:=611572495) (mid:=611577832) (hi:=611577864) (u:=5337) (v:=32) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629972480=611593658 :=
  positive_midpoint (a:=13629604592) (b:=13629972480) (c:=13630459170) (lo:=611577864) (mid:=611593658) (hi:=611614534) (u:=15794) (v:=20876) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629790361=611585899 :=
  positive_midpoint (a:=13629604592) (b:=13629790361) (c:=13629972480) (lo:=611577864) (mid:=611585899) (hi:=611593658) (u:=8035) (v:=7759) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629726720=611583117 :=
  positive_midpoint (a:=13629604592) (b:=13629726720) (c:=13629790361) (lo:=611577864) (mid:=611583117) (hi:=611585899) (u:=5253) (v:=2782) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13629849600=611588467 :=
  positive_midpoint (a:=13629790361) (b:=13629849600) (c:=13629972480) (lo:=611585899) (mid:=611588467) (hi:=611593658) (u:=2568) (v:=5191) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630218240=611604247 :=
  positive_midpoint (a:=13629972480) (b:=13630218240) (c:=13630459170) (lo:=611593658) (mid:=611604247) (hi:=611614534) (u:=10589) (v:=10287) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630095360=611598958 :=
  positive_midpoint (a:=13629972480) (b:=13630095360) (c:=13630218240) (lo:=611593658) (mid:=611598958) (hi:=611604247) (u:=5300) (v:=5289) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630341120=611609527 :=
  positive_midpoint (a:=13630218240) (b:=13630341120) (c:=13630459170) (lo:=611604247) (mid:=611609527) (hi:=611614534) (u:=5280) (v:=5007) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631938560=611677788 :=
  positive_midpoint (a:=13630459170) (b:=13631938560) (c:=13633290240) (lo:=611614534) (mid:=611677788) (hi:=611735899) (u:=63254) (v:=58111) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631078400=611640903 :=
  positive_midpoint (a:=13630459170) (b:=13631078400) (c:=13631938560) (lo:=611614534) (mid:=611640903) (hi:=611677788) (u:=26369) (v:=36885) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630709760=611625247 :=
  positive_midpoint (a:=13630459170) (b:=13630709760) (c:=13631078400) (lo:=611614534) (mid:=611625247) (hi:=611640903) (u:=10713) (v:=15656) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630586880=611619986 :=
  positive_midpoint (a:=13630459170) (b:=13630586880) (c:=13630709760) (lo:=611614534) (mid:=611619986) (hi:=611625247) (u:=5452) (v:=5261) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630464000=611614740 :=
  positive_midpoint (a:=13630459170) (b:=13630464000) (c:=13630586880) (lo:=611614534) (mid:=611614740) (hi:=611619986) (u:=206) (v:=5246) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630682121=611624094 :=
  positive_midpoint (a:=13630586880) (b:=13630682121) (c:=13630709760) (lo:=611619986) (mid:=611624094) (hi:=611625247) (u:=4108) (v:=1153) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630955520=611635735 :=
  positive_midpoint (a:=13630709760) (b:=13630955520) (c:=13631078400) (lo:=611625247) (mid:=611635735) (hi:=611640903) (u:=10488) (v:=5168) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13630832640=611630499 :=
  positive_midpoint (a:=13630709760) (b:=13630832640) (c:=13630955520) (lo:=611625247) (mid:=611630499) (hi:=611635735) (u:=5252) (v:=5236) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631053722=611639844 :=
  positive_midpoint (a:=13630955520) (b:=13631053722) (c:=13631078400) (lo:=611635735) (mid:=611639844) (hi:=611640903) (u:=4109) (v:=1059) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631569920=611661933 :=
  positive_midpoint (a:=13631078400) (b:=13631569920) (c:=13631938560) (lo:=611640903) (mid:=611661933) (hi:=611677788) (u:=21030) (v:=15855) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631324160=611651454 :=
  positive_midpoint (a:=13631078400) (b:=13631324160) (c:=13631569920) (lo:=611640903) (mid:=611651454) (hi:=611661933) (u:=10551) (v:=10479) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631201280=611646178 :=
  positive_midpoint (a:=13631078400) (b:=13631201280) (c:=13631324160) (lo:=611640903) (mid:=611646178) (hi:=611651454) (u:=5275) (v:=5276) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631447040=611656714 :=
  positive_midpoint (a:=13631324160) (b:=13631447040) (c:=13631569920) (lo:=611651454) (mid:=611656714) (hi:=611661933) (u:=5260) (v:=5219) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631692800=611667173 :=
  positive_midpoint (a:=13631569920) (b:=13631692800) (c:=13631938560) (lo:=611661933) (mid:=611667173) (hi:=611677788) (u:=5240) (v:=10615) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631573997=611662119 :=
  positive_midpoint (a:=13631569920) (b:=13631573997) (c:=13631692800) (lo:=611661933) (mid:=611662119) (hi:=611667173) (u:=186) (v:=5054) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13631815680=611672470 :=
  positive_midpoint (a:=13631692800) (b:=13631815680) (c:=13631938560) (lo:=611667173) (mid:=611672470) (hi:=611677788) (u:=5297) (v:=5318) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632675840=611709481 :=
  positive_midpoint (a:=13631938560) (b:=13632675840) (c:=13633290240) (lo:=611677788) (mid:=611709481) (hi:=611735899) (u:=31693) (v:=26418) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632184320=611688308 :=
  positive_midpoint (a:=13631938560) (b:=13632184320) (c:=13632675840) (lo:=611677788) (mid:=611688308) (hi:=611709481) (u:=10520) (v:=21173) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632131480=611686034 :=
  positive_midpoint (a:=13631938560) (b:=13632131480) (c:=13632184320) (lo:=611677788) (mid:=611686034) (hi:=611688308) (u:=8246) (v:=2274) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632061440=611683064 :=
  positive_midpoint (a:=13631938560) (b:=13632061440) (c:=13632131480) (lo:=611677788) (mid:=611683064) (hi:=611686034) (u:=5276) (v:=2970) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632168647=611687644 :=
  positive_midpoint (a:=13632131480) (b:=13632168647) (c:=13632184320) (lo:=611686034) (mid:=611687644) (hi:=611688308) (u:=1610) (v:=664) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632430080=611698904 :=
  positive_midpoint (a:=13632184320) (b:=13632430080) (c:=13632675840) (lo:=611688308) (mid:=611698904) (hi:=611709481) (u:=10596) (v:=10577) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632307200=611693630 :=
  positive_midpoint (a:=13632184320) (b:=13632307200) (c:=13632430080) (lo:=611688308) (mid:=611693630) (hi:=611698904) (u:=5322) (v:=5274) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632552960=611704217 :=
  positive_midpoint (a:=13632430080) (b:=13632552960) (c:=13632675840) (lo:=611698904) (mid:=611704217) (hi:=611709481) (u:=5313) (v:=5264) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632949203=611721230 :=
  positive_midpoint (a:=13632675840) (b:=13632949203) (c:=13633290240) (lo:=611709481) (mid:=611721230) (hi:=611735899) (u:=11749) (v:=14669) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632912031=611719618 :=
  positive_midpoint (a:=13632675840) (b:=13632912031) (c:=13632949203) (lo:=611709481) (mid:=611719618) (hi:=611721230) (u:=10137) (v:=1612) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632798720=611714768 :=
  positive_midpoint (a:=13632675840) (b:=13632798720) (c:=13632912031) (lo:=611709481) (mid:=611714768) (hi:=611719618) (u:=5287) (v:=4850) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13632921600=611720048 :=
  positive_midpoint (a:=13632912031) (b:=13632921600) (c:=13632949203) (lo:=611719618) (mid:=611720048) (hi:=611721230) (u:=430) (v:=1182) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633060718=611726088 :=
  positive_midpoint (a:=13632949203) (b:=13633060718) (c:=13633290240) (lo:=611721230) (mid:=611726088) (hi:=611735899) (u:=4858) (v:=9811) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633044480=611725412 :=
  positive_midpoint (a:=13632949203) (b:=13633044480) (c:=13633060718) (lo:=611721230) (mid:=611725412) (hi:=611726088) (u:=4182) (v:=676) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633167360=611730615 :=
  positive_midpoint (a:=13633060718) (b:=13633167360) (c:=13633290240) (lo:=611726088) (mid:=611730615) (hi:=611735899) (u:=4527) (v:=5284) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank733807FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13627561470:ℕ).primeCounting=611490062 := c129 h0 h1
theorem rank733793FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13627821470:ℕ).primeCounting=611501268 := c132 h0 h1
theorem rank733757FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13628490085:ℕ).primeCounting=611530097 := c138 h0 h1
theorem rank733753FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13628564380:ℕ).primeCounting=611533275 := c140 h0 h1
theorem rank733751FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13628601528:ℕ).primeCounting=611534876 := c141 h0 h1
theorem rank733741FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13628787269:ℕ).primeCounting=611542791 := c144 h0 h1
theorem rank733697FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13629604591:ℕ).primeCounting=611577864 := c152 h0 h1
theorem rank733687FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13629790360:ℕ).primeCounting=611585899 := c154 h0 h1
theorem rank733651FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13630459169:ℕ).primeCounting=611614534 := c160 h0 h1
theorem rank733639FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13630682120:ℕ).primeCounting=611624094 := c163 h0 h1
theorem rank733619FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13631053721:ℕ).primeCounting=611639844 := c167 h0 h1
theorem rank733591FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13631573996:ℕ).primeCounting=611662119 := c173 h0 h1
theorem rank733561FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13632131479:ℕ).primeCounting=611686034 := c178 h0 h1
theorem rank733559FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13632168646:ℕ).primeCounting=611687644 := c179 h0 h1
theorem rank733519FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13632912030:ℕ).primeCounting=611719618 := c186 h0 h1
theorem rank733517FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13632949202:ℕ).primeCounting=611721230 := c188 h0 h1
theorem rank733511FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13633060717:ℕ).primeCounting=611726088 := c190 h0 h1
end ConfirmedCensus13617192960To14120509440
