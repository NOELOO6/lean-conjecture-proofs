module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c160 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672965120=868414743 :=
  positive_midpoint (a:=19669822362) (b:=19672965120) (c:=19676037120) (lo:=868282051) (mid:=868414743) (hi:=868544475) (u:=132692) (v:=129732) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671367680=868347160 :=
  positive_midpoint (a:=19669822362) (b:=19671367680) (c:=19672965120) (lo:=868282051) (mid:=868347160) (hi:=868414743) (u:=65109) (v:=67583) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670630400=868316140 :=
  positive_midpoint (a:=19669822362) (b:=19670630400) (c:=19671367680) (lo:=868282051) (mid:=868316140) (hi:=868347160) (u:=34089) (v:=31020) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670261760=868300683 :=
  positive_midpoint (a:=19669822362) (b:=19670261760) (c:=19670630400) (lo:=868282051) (mid:=868300683) (hi:=868316140) (u:=18632) (v:=15457) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670016000=868290266 :=
  positive_midpoint (a:=19669822362) (b:=19670016000) (c:=19670261760) (lo:=868282051) (mid:=868290266) (hi:=868300683) (u:=8215) (v:=10417) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669893120=868285036 :=
  positive_midpoint (a:=19669822362) (b:=19669893120) (c:=19670016000) (lo:=868282051) (mid:=868285036) (hi:=868290266) (u:=2985) (v:=5230) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670138880=868295491 :=
  positive_midpoint (a:=19670016000) (b:=19670138880) (c:=19670261760) (lo:=868290266) (mid:=868295491) (hi:=868300683) (u:=5225) (v:=5192) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670507520=868310999 :=
  positive_midpoint (a:=19670261760) (b:=19670507520) (c:=19670630400) (lo:=868300683) (mid:=868310999) (hi:=868316140) (u:=10316) (v:=5141) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670384640=868305807 :=
  positive_midpoint (a:=19670261760) (b:=19670384640) (c:=19670507520) (lo:=868300683) (mid:=868305807) (hi:=868310999) (u:=5124) (v:=5192) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670596197=868314692 :=
  positive_midpoint (a:=19670507520) (b:=19670596197) (c:=19670630400) (lo:=868310999) (mid:=868314692) (hi:=868316140) (u:=3693) (v:=1448) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670983137=868331024 :=
  positive_midpoint (a:=19670630400) (b:=19670983137) (c:=19671367680) (lo:=868316140) (mid:=868331024) (hi:=868347160) (u:=14884) (v:=16136) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670828359=868324586 :=
  positive_midpoint (a:=19670630400) (b:=19670828359) (c:=19670983137) (lo:=868316140) (mid:=868324586) (hi:=868331024) (u:=8446) (v:=6438) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670753280=868321359 :=
  positive_midpoint (a:=19670630400) (b:=19670753280) (c:=19670828359) (lo:=868316140) (mid:=868321359) (hi:=868324586) (u:=5219) (v:=3227) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670876160=868326567 :=
  positive_midpoint (a:=19670828359) (b:=19670876160) (c:=19670983137) (lo:=868324586) (mid:=868326567) (hi:=868331024) (u:=1981) (v:=4457) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671121920=868336744 :=
  positive_midpoint (a:=19670983137) (b:=19671121920) (c:=19671367680) (lo:=868331024) (mid:=868336744) (hi:=868347160) (u:=5720) (v:=10416) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19670999040=868331680 :=
  positive_midpoint (a:=19670983137) (b:=19670999040) (c:=19671121920) (lo:=868331024) (mid:=868331680) (hi:=868336744) (u:=656) (v:=5064) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671244800=868342000 :=
  positive_midpoint (a:=19671121920) (b:=19671244800) (c:=19671367680) (lo:=868336744) (mid:=868342000) (hi:=868347160) (u:=5256) (v:=5160) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672221447=868383339 :=
  positive_midpoint (a:=19671367680) (b:=19672221447) (c:=19672965120) (lo:=868347160) (mid:=868383339) (hi:=868414743) (u:=36179) (v:=31404) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671736320=868362734 :=
  positive_midpoint (a:=19671367680) (b:=19671736320) (c:=19672221447) (lo:=868347160) (mid:=868362734) (hi:=868383339) (u:=15574) (v:=20605) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671524878=868353837 :=
  positive_midpoint (a:=19671367680) (b:=19671524878) (c:=19671736320) (lo:=868347160) (mid:=868353837) (hi:=868362734) (u:=6677) (v:=8897) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671490560=868352394 :=
  positive_midpoint (a:=19671367680) (b:=19671490560) (c:=19671524878) (lo:=868347160) (mid:=868352394) (hi:=868353837) (u:=5234) (v:=1443) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671613440=868357536 :=
  positive_midpoint (a:=19671524878) (b:=19671613440) (c:=19671736320) (lo:=868353837) (mid:=868357536) (hi:=868362734) (u:=3699) (v:=5198) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671982080=868373089 :=
  positive_midpoint (a:=19671736320) (b:=19671982080) (c:=19672221447) (lo:=868362734) (mid:=868373089) (hi:=868383339) (u:=10355) (v:=10250) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19671859200=868367940 :=
  positive_midpoint (a:=19671736320) (b:=19671859200) (c:=19671982080) (lo:=868362734) (mid:=868367940) (hi:=868373089) (u:=5206) (v:=5149) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672104960=868378407 :=
  positive_midpoint (a:=19671982080) (b:=19672104960) (c:=19672221447) (lo:=868373089) (mid:=868378407) (hi:=868383339) (u:=5318) (v:=4932) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672473600=868393915 :=
  positive_midpoint (a:=19672221447) (b:=19672473600) (c:=19672965120) (lo:=868383339) (mid:=868393915) (hi:=868414743) (u:=10576) (v:=20828) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672350720=868388852 :=
  positive_midpoint (a:=19672221447) (b:=19672350720) (c:=19672473600) (lo:=868383339) (mid:=868388852) (hi:=868393915) (u:=5513) (v:=5063) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672227840=868383588 :=
  positive_midpoint (a:=19672221447) (b:=19672227840) (c:=19672350720) (lo:=868383339) (mid:=868383588) (hi:=868388852) (u:=249) (v:=5264) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672376246=868389912 :=
  positive_midpoint (a:=19672350720) (b:=19672376246) (c:=19672473600) (lo:=868388852) (mid:=868389912) (hi:=868393915) (u:=1060) (v:=4003) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672719360=868404237 :=
  positive_midpoint (a:=19672473600) (b:=19672719360) (c:=19672965120) (lo:=868393915) (mid:=868404237) (hi:=868414743) (u:=10322) (v:=10506) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672596480=868399085 :=
  positive_midpoint (a:=19672473600) (b:=19672596480) (c:=19672719360) (lo:=868393915) (mid:=868399085) (hi:=868404237) (u:=5170) (v:=5152) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19672842240=868409484 :=
  positive_midpoint (a:=19672719360) (b:=19672842240) (c:=19672965120) (lo:=868404237) (mid:=868409484) (hi:=868414743) (u:=5247) (v:=5259) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674543699=868481392 :=
  positive_midpoint (a:=19672965120) (b:=19674543699) (c:=19676037120) (lo:=868414743) (mid:=868481392) (hi:=868544475) (u:=66649) (v:=63083) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673702400=868445908 :=
  positive_midpoint (a:=19672965120) (b:=19673702400) (c:=19674543699) (lo:=868414743) (mid:=868445908) (hi:=868481392) (u:=31165) (v:=35484) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673382504=868432316 :=
  positive_midpoint (a:=19672965120) (b:=19673382504) (c:=19673702400) (lo:=868414743) (mid:=868432316) (hi:=868445908) (u:=17573) (v:=13592) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673210880=868425137 :=
  positive_midpoint (a:=19672965120) (b:=19673210880) (c:=19673382504) (lo:=868414743) (mid:=868425137) (hi:=868432316) (u:=10394) (v:=7179) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673088000=868419898 :=
  positive_midpoint (a:=19672965120) (b:=19673088000) (c:=19673210880) (lo:=868414743) (mid:=868419898) (hi:=868425137) (u:=5155) (v:=5239) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673333760=868430301 :=
  positive_midpoint (a:=19673210880) (b:=19673333760) (c:=19673382504) (lo:=868425137) (mid:=868430301) (hi:=868432316) (u:=5164) (v:=2015) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673537322=868438956 :=
  positive_midpoint (a:=19673382504) (b:=19673537322) (c:=19673702400) (lo:=868432316) (mid:=868438956) (hi:=868445908) (u:=6640) (v:=6952) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673456640=868435469 :=
  positive_midpoint (a:=19673382504) (b:=19673456640) (c:=19673537322) (lo:=868432316) (mid:=868435469) (hi:=868438956) (u:=3153) (v:=3487) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673579520=868440688 :=
  positive_midpoint (a:=19673537322) (b:=19673579520) (c:=19673702400) (lo:=868438956) (mid:=868440688) (hi:=868445908) (u:=1732) (v:=5220) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674193920=868466606 :=
  positive_midpoint (a:=19673702400) (b:=19674193920) (c:=19674543699) (lo:=868445908) (mid:=868466606) (hi:=868481392) (u:=20698) (v:=14786) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673948160=868456333 :=
  positive_midpoint (a:=19673702400) (b:=19673948160) (c:=19674193920) (lo:=868445908) (mid:=868456333) (hi:=868466606) (u:=10425) (v:=10273) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19673825280=868451133 :=
  positive_midpoint (a:=19673702400) (b:=19673825280) (c:=19673948160) (lo:=868445908) (mid:=868451133) (hi:=868456333) (u:=5225) (v:=5200) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674071040=868461454 :=
  positive_midpoint (a:=19673948160) (b:=19674071040) (c:=19674193920) (lo:=868456333) (mid:=868461454) (hi:=868466606) (u:=5121) (v:=5152) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674439680=868476962 :=
  positive_midpoint (a:=19674193920) (b:=19674439680) (c:=19674543699) (lo:=868466606) (mid:=868476962) (hi:=868481392) (u:=10356) (v:=4430) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674316800=868471759 :=
  positive_midpoint (a:=19674193920) (b:=19674316800) (c:=19674439680) (lo:=868466606) (mid:=868471759) (hi:=868476962) (u:=5153) (v:=5203) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674466281=868478097 :=
  positive_midpoint (a:=19674439680) (b:=19674466281) (c:=19674543699) (lo:=868476962) (mid:=868478097) (hi:=868481392) (u:=1135) (v:=3295) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675299840=868513286 :=
  positive_midpoint (a:=19674543699) (b:=19675299840) (c:=19676037120) (lo:=868481392) (mid:=868513286) (hi:=868544475) (u:=31894) (v:=31189) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674931200=868497713 :=
  positive_midpoint (a:=19674543699) (b:=19674931200) (c:=19675299840) (lo:=868481392) (mid:=868497713) (hi:=868513286) (u:=16321) (v:=15573) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674685440=868487412 :=
  positive_midpoint (a:=19674543699) (b:=19674685440) (c:=19674931200) (lo:=868481392) (mid:=868487412) (hi:=868497713) (u:=6020) (v:=10301) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674562560=868482188 :=
  positive_midpoint (a:=19674543699) (b:=19674562560) (c:=19674685440) (lo:=868481392) (mid:=868482188) (hi:=868487412) (u:=796) (v:=5224) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19674808320=868492562 :=
  positive_midpoint (a:=19674685440) (b:=19674808320) (c:=19674931200) (lo:=868487412) (mid:=868492562) (hi:=868497713) (u:=5150) (v:=5151) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675054080=868502902 :=
  positive_midpoint (a:=19674931200) (b:=19675054080) (c:=19675299840) (lo:=868497713) (mid:=868502902) (hi:=868513286) (u:=5189) (v:=10384) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675008215=868500966 :=
  positive_midpoint (a:=19674931200) (b:=19675008215) (c:=19675054080) (lo:=868497713) (mid:=868500966) (hi:=868502902) (u:=3253) (v:=1936) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675176960=868508129 :=
  positive_midpoint (a:=19675054080) (b:=19675176960) (c:=19675299840) (lo:=868502902) (mid:=868508129) (hi:=868513286) (u:=5227) (v:=5157) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675668480=868528838 :=
  positive_midpoint (a:=19675299840) (b:=19675668480) (c:=19676037120) (lo:=868513286) (mid:=868528838) (hi:=868544475) (u:=15552) (v:=15637) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675545600=868523639 :=
  positive_midpoint (a:=19675299840) (b:=19675545600) (c:=19675668480) (lo:=868513286) (mid:=868523639) (hi:=868528838) (u:=10353) (v:=5199) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675422720=868518481 :=
  positive_midpoint (a:=19675299840) (b:=19675422720) (c:=19675545600) (lo:=868513286) (mid:=868518481) (hi:=868523639) (u:=5195) (v:=5158) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675627604=868527096 :=
  positive_midpoint (a:=19675545600) (b:=19675627604) (c:=19675668480) (lo:=868523639) (mid:=868527096) (hi:=868528838) (u:=3457) (v:=1742) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675859885=868536976 :=
  positive_midpoint (a:=19675668480) (b:=19675859885) (c:=19676037120) (lo:=868528838) (mid:=868536976) (hi:=868544475) (u:=8138) (v:=7499) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675791360=868534049 :=
  positive_midpoint (a:=19675668480) (b:=19675791360) (c:=19675859885) (lo:=868528838) (mid:=868534049) (hi:=868536976) (u:=5211) (v:=2927) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19675914240=868539327 :=
  positive_midpoint (a:=19675859885) (b:=19675914240) (c:=19676037120) (lo:=868536976) (mid:=868539327) (hi:=868544475) (u:=2351) (v:=5148) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank508393FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19669822361:ℕ).primeCounting=868282051 := c128 h0 h1
theorem rank508373FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19670596196:ℕ).primeCounting=868314692 := c135 h0 h1
theorem rank508367FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19670828358:ℕ).primeCounting=868324586 := c138 h0 h1
theorem rank508363FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19670983136:ℕ).primeCounting=868331024 := c140 h0 h1
theorem rank508349FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19671524877:ℕ).primeCounting=868353837 := c146 h0 h1
theorem rank508331FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19672221446:ℕ).primeCounting=868383339 := c152 h0 h1
theorem rank508327FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19672376245:ℕ).primeCounting=868389912 := c155 h0 h1
theorem rank508301FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19673382503:ℕ).primeCounting=868432316 := c164 h0 h1
theorem rank508297FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19673537321:ℕ).primeCounting=868438956 := c166 h0 h1
theorem rank508273FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19674466280:ℕ).primeCounting=868478097 := c175 h0 h1
theorem rank508271FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19674543698:ℕ).primeCounting=868481392 := c176 h0 h1
theorem rank508259FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19675008214:ℕ).primeCounting=868500966 := c181 h0 h1
theorem rank508243FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19675627603:ℕ).primeCounting=868527096 := c187 h0 h1
theorem rank508237FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19675859884:ℕ).primeCounting=868536976 := c190 h0 h1
end ConfirmedCensus19656990720To20160307200
