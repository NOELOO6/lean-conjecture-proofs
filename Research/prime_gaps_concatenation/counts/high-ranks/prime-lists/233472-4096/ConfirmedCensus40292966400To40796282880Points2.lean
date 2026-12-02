module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c160 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311152640=1724698134 :=
  positive_midpoint (a:=40307589120) (b:=40311152640) (c:=40314716160) (lo:=1724552338) (mid:=1724698134) (hi:=1724843942) (u:=145796) (v:=145808) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309432320=1724627557 :=
  positive_midpoint (a:=40307589120) (b:=40309432320) (c:=40311152640) (lo:=1724552338) (mid:=1724627557) (hi:=1724698134) (u:=75219) (v:=70577) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308449280=1724587497 :=
  positive_midpoint (a:=40307589120) (b:=40308449280) (c:=40309432320) (lo:=1724552338) (mid:=1724587497) (hi:=1724627557) (u:=35159) (v:=40060) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308080640=1724572393 :=
  positive_midpoint (a:=40307589120) (b:=40308080640) (c:=40308449280) (lo:=1724552338) (mid:=1724572393) (hi:=1724587497) (u:=20055) (v:=15104) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40307834880=1724562350 :=
  positive_midpoint (a:=40307589120) (b:=40307834880) (c:=40308080640) (lo:=1724552338) (mid:=1724562350) (hi:=1724572393) (u:=10012) (v:=10043) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40307712000=1724557381 :=
  positive_midpoint (a:=40307589120) (b:=40307712000) (c:=40307834880) (lo:=1724552338) (mid:=1724557381) (hi:=1724562350) (u:=5043) (v:=4969) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40307957760=1724567428 :=
  positive_midpoint (a:=40307834880) (b:=40307957760) (c:=40308080640) (lo:=1724562350) (mid:=1724567428) (hi:=1724572393) (u:=5078) (v:=4965) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308203520=1724577452 :=
  positive_midpoint (a:=40308080640) (b:=40308203520) (c:=40308449280) (lo:=1724572393) (mid:=1724577452) (hi:=1724587497) (u:=5059) (v:=10045) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308115233=1724573828 :=
  positive_midpoint (a:=40308080640) (b:=40308115233) (c:=40308203520) (lo:=1724572393) (mid:=1724573828) (hi:=1724577452) (u:=1435) (v:=3624) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308326400=1724582520 :=
  positive_midpoint (a:=40308203520) (b:=40308326400) (c:=40308449280) (lo:=1724577452) (mid:=1724582520) (hi:=1724587497) (u:=5068) (v:=4977) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308940800=1724607444 :=
  positive_midpoint (a:=40308449280) (b:=40308940800) (c:=40309432320) (lo:=1724587497) (mid:=1724607444) (hi:=1724627557) (u:=19947) (v:=20113) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308695040=1724597514 :=
  positive_midpoint (a:=40308449280) (b:=40308695040) (c:=40308940800) (lo:=1724587497) (mid:=1724597514) (hi:=1724607444) (u:=10017) (v:=9930) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308572160=1724592554 :=
  positive_midpoint (a:=40308449280) (b:=40308572160) (c:=40308695040) (lo:=1724587497) (mid:=1724592554) (hi:=1724597514) (u:=5057) (v:=4960) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40308817920=1724602498 :=
  positive_midpoint (a:=40308695040) (b:=40308817920) (c:=40308940800) (lo:=1724597514) (mid:=1724602498) (hi:=1724607444) (u:=4984) (v:=4946) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309186560=1724617563 :=
  positive_midpoint (a:=40308940800) (b:=40309186560) (c:=40309432320) (lo:=1724607444) (mid:=1724617563) (hi:=1724627557) (u:=10119) (v:=9994) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309063680=1724612410 :=
  positive_midpoint (a:=40308940800) (b:=40309063680) (c:=40309186560) (lo:=1724607444) (mid:=1724612410) (hi:=1724617563) (u:=4966) (v:=5153) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309309440=1724622568 :=
  positive_midpoint (a:=40309186560) (b:=40309309440) (c:=40309432320) (lo:=1724617563) (mid:=1724622568) (hi:=1724627557) (u:=5005) (v:=4989) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310292480=1724662788 :=
  positive_midpoint (a:=40309432320) (b:=40310292480) (c:=40311152640) (lo:=1724627557) (mid:=1724662788) (hi:=1724698134) (u:=35231) (v:=35346) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309923840=1724647608 :=
  positive_midpoint (a:=40309432320) (b:=40309923840) (c:=40310292480) (lo:=1724627557) (mid:=1724647608) (hi:=1724662788) (u:=20051) (v:=15180) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309678080=1724637513 :=
  positive_midpoint (a:=40309432320) (b:=40309678080) (c:=40309923840) (lo:=1724627557) (mid:=1724637513) (hi:=1724647608) (u:=9956) (v:=10095) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309555200=1724632538 :=
  positive_midpoint (a:=40309432320) (b:=40309555200) (c:=40309678080) (lo:=1724627557) (mid:=1724632538) (hi:=1724637513) (u:=4981) (v:=4975) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40309800960=1724642602 :=
  positive_midpoint (a:=40309678080) (b:=40309800960) (c:=40309923840) (lo:=1724637513) (mid:=1724642602) (hi:=1724647608) (u:=5089) (v:=5006) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310065021=1724653391 :=
  positive_midpoint (a:=40309923840) (b:=40310065021) (c:=40310292480) (lo:=1724647608) (mid:=1724653391) (hi:=1724662788) (u:=5783) (v:=9397) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310046720=1724652635 :=
  positive_midpoint (a:=40309923840) (b:=40310046720) (c:=40310065021) (lo:=1724647608) (mid:=1724652635) (hi:=1724653391) (u:=5027) (v:=756) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310169600=1724657741 :=
  positive_midpoint (a:=40310065021) (b:=40310169600) (c:=40310292480) (lo:=1724653391) (mid:=1724657741) (hi:=1724662788) (u:=4350) (v:=5047) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310784000=1724683062 :=
  positive_midpoint (a:=40310292480) (b:=40310784000) (c:=40311152640) (lo:=1724662788) (mid:=1724683062) (hi:=1724698134) (u:=20274) (v:=15072) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310538240=1724672908 :=
  positive_midpoint (a:=40310292480) (b:=40310538240) (c:=40310784000) (lo:=1724662788) (mid:=1724672908) (hi:=1724683062) (u:=10120) (v:=10154) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310415360=1724667783 :=
  positive_midpoint (a:=40310292480) (b:=40310415360) (c:=40310538240) (lo:=1724662788) (mid:=1724667783) (hi:=1724672908) (u:=4995) (v:=5125) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310661120=1724678001 :=
  positive_midpoint (a:=40310538240) (b:=40310661120) (c:=40310784000) (lo:=1724672908) (mid:=1724678001) (hi:=1724683062) (u:=5093) (v:=5061) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311029760=1724693051 :=
  positive_midpoint (a:=40310784000) (b:=40311029760) (c:=40311152640) (lo:=1724683062) (mid:=1724693051) (hi:=1724698134) (u:=9989) (v:=5083) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40310906880=1724688043 :=
  positive_midpoint (a:=40310784000) (b:=40310906880) (c:=40311029760) (lo:=1724683062) (mid:=1724688043) (hi:=1724693051) (u:=4981) (v:=5008) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311039985=1724693481 :=
  positive_midpoint (a:=40311029760) (b:=40311039985) (c:=40311152640) (lo:=1724693051) (mid:=1724693481) (hi:=1724698134) (u:=430) (v:=4653) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312995840=1724773575 :=
  positive_midpoint (a:=40311152640) (b:=40312995840) (c:=40314716160) (lo:=1724698134) (mid:=1724773575) (hi:=1724843942) (u:=75441) (v:=70367) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312135680=1724738270 :=
  positive_midpoint (a:=40311152640) (b:=40312135680) (c:=40312995840) (lo:=1724698134) (mid:=1724738270) (hi:=1724773575) (u:=40136) (v:=35305) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311644160=1724718082 :=
  positive_midpoint (a:=40311152640) (b:=40311644160) (c:=40312135680) (lo:=1724698134) (mid:=1724718082) (hi:=1724738270) (u:=19948) (v:=20188) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311398400=1724708107 :=
  positive_midpoint (a:=40311152640) (b:=40311398400) (c:=40311644160) (lo:=1724698134) (mid:=1724708107) (hi:=1724718082) (u:=9973) (v:=9975) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311275520=1724703044 :=
  positive_midpoint (a:=40311152640) (b:=40311275520) (c:=40311398400) (lo:=1724698134) (mid:=1724703044) (hi:=1724708107) (u:=4910) (v:=5063) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311521280=1724713071 :=
  positive_midpoint (a:=40311398400) (b:=40311521280) (c:=40311644160) (lo:=1724708107) (mid:=1724713071) (hi:=1724718082) (u:=4964) (v:=5011) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311889920=1724728168 :=
  positive_midpoint (a:=40311644160) (b:=40311889920) (c:=40312135680) (lo:=1724718082) (mid:=1724728168) (hi:=1724738270) (u:=10086) (v:=10102) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40311767040=1724723123 :=
  positive_midpoint (a:=40311644160) (b:=40311767040) (c:=40311889920) (lo:=1724718082) (mid:=1724723123) (hi:=1724728168) (u:=5041) (v:=5045) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312012800=1724733241 :=
  positive_midpoint (a:=40311889920) (b:=40312012800) (c:=40312135680) (lo:=1724728168) (mid:=1724733241) (hi:=1724738270) (u:=5073) (v:=5029) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312504320=1724753493 :=
  positive_midpoint (a:=40312135680) (b:=40312504320) (c:=40312995840) (lo:=1724738270) (mid:=1724753493) (hi:=1724773575) (u:=15223) (v:=20082) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312340011=1724746711 :=
  positive_midpoint (a:=40312135680) (b:=40312340011) (c:=40312504320) (lo:=1724738270) (mid:=1724746711) (hi:=1724753493) (u:=8441) (v:=6782) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312258560=1724743384 :=
  positive_midpoint (a:=40312135680) (b:=40312258560) (c:=40312340011) (lo:=1724738270) (mid:=1724743384) (hi:=1724746711) (u:=5114) (v:=3327) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312381440=1724748471 :=
  positive_midpoint (a:=40312340011) (b:=40312381440) (c:=40312504320) (lo:=1724746711) (mid:=1724748471) (hi:=1724753493) (u:=1760) (v:=5022) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312750080=1724763533 :=
  positive_midpoint (a:=40312504320) (b:=40312750080) (c:=40312995840) (lo:=1724753493) (mid:=1724763533) (hi:=1724773575) (u:=10040) (v:=10042) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312627200=1724758522 :=
  positive_midpoint (a:=40312504320) (b:=40312627200) (c:=40312750080) (lo:=1724753493) (mid:=1724758522) (hi:=1724763533) (u:=5029) (v:=5011) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40312872960=1724768511 :=
  positive_midpoint (a:=40312750080) (b:=40312872960) (c:=40312995840) (lo:=1724763533) (mid:=1724768511) (hi:=1724773575) (u:=4978) (v:=5064) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313856000=1724808744 :=
  positive_midpoint (a:=40312995840) (b:=40313856000) (c:=40314716160) (lo:=1724773575) (mid:=1724808744) (hi:=1724843942) (u:=35169) (v:=35198) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313364480=1724788614 :=
  positive_midpoint (a:=40312995840) (b:=40313364480) (c:=40313856000) (lo:=1724773575) (mid:=1724788614) (hi:=1724808744) (u:=15039) (v:=20130) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313241600=1724783678 :=
  positive_midpoint (a:=40312995840) (b:=40313241600) (c:=40313364480) (lo:=1724773575) (mid:=1724783678) (hi:=1724788614) (u:=10103) (v:=4936) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313118720=1724778692 :=
  positive_midpoint (a:=40312995840) (b:=40313118720) (c:=40313241600) (lo:=1724773575) (mid:=1724778692) (hi:=1724783678) (u:=5117) (v:=4986) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313315085=1724786631 :=
  positive_midpoint (a:=40313241600) (b:=40313315085) (c:=40313364480) (lo:=1724783678) (mid:=1724786631) (hi:=1724788614) (u:=2953) (v:=1983) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313610240=1724798647 :=
  positive_midpoint (a:=40313364480) (b:=40313610240) (c:=40313856000) (lo:=1724788614) (mid:=1724798647) (hi:=1724808744) (u:=10033) (v:=10097) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313487360=1724793638 :=
  positive_midpoint (a:=40313364480) (b:=40313487360) (c:=40313610240) (lo:=1724788614) (mid:=1724793638) (hi:=1724798647) (u:=5024) (v:=5009) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313733120=1724803694 :=
  positive_midpoint (a:=40313610240) (b:=40313733120) (c:=40313856000) (lo:=1724798647) (mid:=1724803694) (hi:=1724808744) (u:=5047) (v:=5050) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314290207=1724826493 :=
  positive_midpoint (a:=40313856000) (b:=40314290207) (c:=40314716160) (lo:=1724808744) (mid:=1724826493) (hi:=1724843942) (u:=17749) (v:=17449) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314101760=1724818866 :=
  positive_midpoint (a:=40313856000) (b:=40314101760) (c:=40314290207) (lo:=1724808744) (mid:=1724818866) (hi:=1724826493) (u:=10122) (v:=7627) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40313978880=1724813747 :=
  positive_midpoint (a:=40313856000) (b:=40313978880) (c:=40314101760) (lo:=1724808744) (mid:=1724813747) (hi:=1724818866) (u:=5003) (v:=5119) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314224640=1724823868 :=
  positive_midpoint (a:=40314101760) (b:=40314224640) (c:=40314290207) (lo:=1724818866) (mid:=1724823868) (hi:=1724826493) (u:=5002) (v:=2625) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314470400=1724833893 :=
  positive_midpoint (a:=40314290207) (b:=40314470400) (c:=40314716160) (lo:=1724826493) (mid:=1724833893) (hi:=1724843942) (u:=7400) (v:=10049) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314347520=1724828826 :=
  positive_midpoint (a:=40314290207) (b:=40314347520) (c:=40314470400) (lo:=1724826493) (mid:=1724828826) (hi:=1724833893) (u:=2333) (v:=5067) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314593280=1724838998 :=
  positive_midpoint (a:=40314470400) (b:=40314593280) (c:=40314716160) (lo:=1724833893) (mid:=1724838998) (hi:=1724843942) (u:=5105) (v:=4944) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank248089FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40308115232:ℕ).primeCounting=1724573828 := c133 h0 h1
theorem rank248077FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40310065020:ℕ).primeCounting=1724653391 := c150 h0 h1
theorem rank248071FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40311039984:ℕ).primeCounting=1724693481 := c159 h0 h1
theorem rank248063FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40312340010:ℕ).primeCounting=1724746711 := c170 h0 h1
theorem rank248057FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40313315084:ℕ).primeCounting=1724786631 := c179 h0 h1
theorem rank248051FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40314290206:ℕ).primeCounting=1724826493 := c188 h0 h1
end ConfirmedCensus40292966400To40796282880
