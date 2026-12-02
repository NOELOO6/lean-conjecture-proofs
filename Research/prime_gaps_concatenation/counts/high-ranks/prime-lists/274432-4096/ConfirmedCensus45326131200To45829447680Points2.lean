module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45326131200To45829447680Boundaries
import ConfirmedCensus45326131200To45829447680Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45326131200To45829447680
theorem c160 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344808960=1930324092 :=
  positive_midpoint (a:=45341122560) (b:=45344808960) (c:=45348618240) (lo:=1930173641) (mid:=1930324092) (hi:=1930479224) (u:=150451) (v:=155132) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342965760=1930248800 :=
  positive_midpoint (a:=45341122560) (b:=45342965760) (c:=45344808960) (lo:=1930173641) (mid:=1930248800) (hi:=1930324092) (u:=75159) (v:=75292) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342105600=1930213761 :=
  positive_midpoint (a:=45341122560) (b:=45342105600) (c:=45342965760) (lo:=1930173641) (mid:=1930213761) (hi:=1930248800) (u:=40120) (v:=35039) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341614080=1930193628 :=
  positive_midpoint (a:=45341122560) (b:=45341614080) (c:=45342105600) (lo:=1930173641) (mid:=1930193628) (hi:=1930213761) (u:=19987) (v:=20133) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341368320=1930183705 :=
  positive_midpoint (a:=45341122560) (b:=45341368320) (c:=45341614080) (lo:=1930173641) (mid:=1930183705) (hi:=1930193628) (u:=10064) (v:=9923) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341245440=1930178645 :=
  positive_midpoint (a:=45341122560) (b:=45341245440) (c:=45341368320) (lo:=1930173641) (mid:=1930178645) (hi:=1930183705) (u:=5004) (v:=5060) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341491200=1930188660 :=
  positive_midpoint (a:=45341368320) (b:=45341491200) (c:=45341614080) (lo:=1930183705) (mid:=1930188660) (hi:=1930193628) (u:=4955) (v:=4968) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341859840=1930203730 :=
  positive_midpoint (a:=45341614080) (b:=45341859840) (c:=45342105600) (lo:=1930193628) (mid:=1930203730) (hi:=1930213761) (u:=10102) (v:=10031) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341736960=1930198676 :=
  positive_midpoint (a:=45341614080) (b:=45341736960) (c:=45341859840) (lo:=1930193628) (mid:=1930198676) (hi:=1930203730) (u:=5048) (v:=5054) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341982720=1930208761 :=
  positive_midpoint (a:=45341859840) (b:=45341982720) (c:=45342105600) (lo:=1930203730) (mid:=1930208761) (hi:=1930213761) (u:=5031) (v:=5000) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342597120=1930233759 :=
  positive_midpoint (a:=45342105600) (b:=45342597120) (c:=45342965760) (lo:=1930213761) (mid:=1930233759) (hi:=1930248800) (u:=19998) (v:=15041) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342351360=1930223790 :=
  positive_midpoint (a:=45342105600) (b:=45342351360) (c:=45342597120) (lo:=1930213761) (mid:=1930223790) (hi:=1930233759) (u:=10029) (v:=9969) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342228480=1930218849 :=
  positive_midpoint (a:=45342105600) (b:=45342228480) (c:=45342351360) (lo:=1930213761) (mid:=1930218849) (hi:=1930223790) (u:=5088) (v:=4941) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342474240=1930228841 :=
  positive_midpoint (a:=45342351360) (b:=45342474240) (c:=45342597120) (lo:=1930223790) (mid:=1930228841) (hi:=1930233759) (u:=5051) (v:=4918) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342720000=1930238764 :=
  positive_midpoint (a:=45342597120) (b:=45342720000) (c:=45342965760) (lo:=1930233759) (mid:=1930238764) (hi:=1930248800) (u:=5005) (v:=10036) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342631596=1930235204 :=
  positive_midpoint (a:=45342597120) (b:=45342631596) (c:=45342720000) (lo:=1930233759) (mid:=1930235204) (hi:=1930238764) (u:=1445) (v:=3560) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45342842880=1930243796 :=
  positive_midpoint (a:=45342720000) (b:=45342842880) (c:=45342965760) (lo:=1930238764) (mid:=1930243796) (hi:=1930248800) (u:=5032) (v:=5004) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343865202=1930285600 :=
  positive_midpoint (a:=45342965760) (b:=45343865202) (c:=45344808960) (lo:=1930248800) (mid:=1930285600) (hi:=1930324092) (u:=36800) (v:=38492) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343457280=1930268887 :=
  positive_midpoint (a:=45342965760) (b:=45343457280) (c:=45343865202) (lo:=1930248800) (mid:=1930268887) (hi:=1930285600) (u:=20087) (v:=16713) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343211520=1930258777 :=
  positive_midpoint (a:=45342965760) (b:=45343211520) (c:=45343457280) (lo:=1930248800) (mid:=1930258777) (hi:=1930268887) (u:=9977) (v:=10110) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343088640=1930253766 :=
  positive_midpoint (a:=45342965760) (b:=45343088640) (c:=45343211520) (lo:=1930248800) (mid:=1930253766) (hi:=1930258777) (u:=4966) (v:=5011) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343334400=1930263829 :=
  positive_midpoint (a:=45343211520) (b:=45343334400) (c:=45343457280) (lo:=1930258777) (mid:=1930263829) (hi:=1930268887) (u:=5052) (v:=5058) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343703040=1930278954 :=
  positive_midpoint (a:=45343457280) (b:=45343703040) (c:=45343865202) (lo:=1930268887) (mid:=1930278954) (hi:=1930285600) (u:=10067) (v:=6646) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343580160=1930273906 :=
  positive_midpoint (a:=45343457280) (b:=45343580160) (c:=45343703040) (lo:=1930268887) (mid:=1930273906) (hi:=1930278954) (u:=5019) (v:=5048) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343825920=1930283984 :=
  positive_midpoint (a:=45343703040) (b:=45343825920) (c:=45343865202) (lo:=1930278954) (mid:=1930283984) (hi:=1930285600) (u:=5030) (v:=1616) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344317440=1930304018 :=
  positive_midpoint (a:=45343865202) (b:=45344317440) (c:=45344808960) (lo:=1930285600) (mid:=1930304018) (hi:=1930324092) (u:=18418) (v:=20074) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344071680=1930293915 :=
  positive_midpoint (a:=45343865202) (b:=45344071680) (c:=45344317440) (lo:=1930285600) (mid:=1930293915) (hi:=1930304018) (u:=8315) (v:=10103) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45343948800=1930289012 :=
  positive_midpoint (a:=45343865202) (b:=45343948800) (c:=45344071680) (lo:=1930285600) (mid:=1930289012) (hi:=1930293915) (u:=3412) (v:=4903) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344194560=1930298968 :=
  positive_midpoint (a:=45344071680) (b:=45344194560) (c:=45344317440) (lo:=1930293915) (mid:=1930298968) (hi:=1930304018) (u:=5053) (v:=5050) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344563200=1930314098 :=
  positive_midpoint (a:=45344317440) (b:=45344563200) (c:=45344808960) (lo:=1930304018) (mid:=1930314098) (hi:=1930324092) (u:=10080) (v:=9994) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344440320=1930309009 :=
  positive_midpoint (a:=45344317440) (b:=45344440320) (c:=45344563200) (lo:=1930304018) (mid:=1930309009) (hi:=1930314098) (u:=4991) (v:=5089) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344686080=1930319032 :=
  positive_midpoint (a:=45344563200) (b:=45344686080) (c:=45344808960) (lo:=1930314098) (mid:=1930319032) (hi:=1930324092) (u:=4934) (v:=5060) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346652160=1930399261 :=
  positive_midpoint (a:=45344808960) (b:=45346652160) (c:=45348618240) (lo:=1930324092) (mid:=1930399261) (hi:=1930479224) (u:=75169) (v:=79963) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345669120=1930359229 :=
  positive_midpoint (a:=45344808960) (b:=45345669120) (c:=45346652160) (lo:=1930324092) (mid:=1930359229) (hi:=1930399261) (u:=35137) (v:=40032) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345300480=1930344053 :=
  positive_midpoint (a:=45344808960) (b:=45345300480) (c:=45345669120) (lo:=1930324092) (mid:=1930344053) (hi:=1930359229) (u:=19961) (v:=15176) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345054720=1930334098 :=
  positive_midpoint (a:=45344808960) (b:=45345054720) (c:=45345300480) (lo:=1930324092) (mid:=1930334098) (hi:=1930344053) (u:=10006) (v:=9955) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45344931840=1930329027 :=
  positive_midpoint (a:=45344808960) (b:=45344931840) (c:=45345054720) (lo:=1930324092) (mid:=1930329027) (hi:=1930334098) (u:=4935) (v:=5071) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345177600=1930339033 :=
  positive_midpoint (a:=45345054720) (b:=45345177600) (c:=45345300480) (lo:=1930334098) (mid:=1930339033) (hi:=1930344053) (u:=4935) (v:=5020) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345510115=1930352618 :=
  positive_midpoint (a:=45345300480) (b:=45345510115) (c:=45345669120) (lo:=1930344053) (mid:=1930352618) (hi:=1930359229) (u:=8565) (v:=6611) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345423360=1930349106 :=
  positive_midpoint (a:=45345300480) (b:=45345423360) (c:=45345510115) (lo:=1930344053) (mid:=1930349106) (hi:=1930352618) (u:=5053) (v:=3512) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345546240=1930354130 :=
  positive_midpoint (a:=45345510115) (b:=45345546240) (c:=45345669120) (lo:=1930352618) (mid:=1930354130) (hi:=1930359229) (u:=1512) (v:=5099) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346160640=1930379349 :=
  positive_midpoint (a:=45345669120) (b:=45346160640) (c:=45346652160) (lo:=1930359229) (mid:=1930379349) (hi:=1930399261) (u:=20120) (v:=19912) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345914880=1930369239 :=
  positive_midpoint (a:=45345669120) (b:=45345914880) (c:=45346160640) (lo:=1930359229) (mid:=1930369239) (hi:=1930379349) (u:=10010) (v:=10110) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45345792000=1930364229 :=
  positive_midpoint (a:=45345669120) (b:=45345792000) (c:=45345914880) (lo:=1930359229) (mid:=1930364229) (hi:=1930369239) (u:=5000) (v:=5010) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346037760=1930374245 :=
  positive_midpoint (a:=45345914880) (b:=45346037760) (c:=45346160640) (lo:=1930369239) (mid:=1930374245) (hi:=1930379349) (u:=5006) (v:=5104) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346406400=1930389349 :=
  positive_midpoint (a:=45346160640) (b:=45346406400) (c:=45346652160) (lo:=1930379349) (mid:=1930389349) (hi:=1930399261) (u:=10000) (v:=9912) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346283520=1930384317 :=
  positive_midpoint (a:=45346160640) (b:=45346283520) (c:=45346406400) (lo:=1930379349) (mid:=1930384317) (hi:=1930389349) (u:=4968) (v:=5032) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346529280=1930394330 :=
  positive_midpoint (a:=45346406400) (b:=45346529280) (c:=45346652160) (lo:=1930389349) (mid:=1930394330) (hi:=1930399261) (u:=4981) (v:=4931) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347635200=1930439266 :=
  positive_midpoint (a:=45346652160) (b:=45347635200) (c:=45348618240) (lo:=1930399261) (mid:=1930439266) (hi:=1930479224) (u:=40005) (v:=39958) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347143680=1930419209 :=
  positive_midpoint (a:=45346652160) (b:=45347143680) (c:=45347635200) (lo:=1930399261) (mid:=1930419209) (hi:=1930439266) (u:=19948) (v:=20057) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346897920=1930409209 :=
  positive_midpoint (a:=45346652160) (b:=45346897920) (c:=45347143680) (lo:=1930399261) (mid:=1930409209) (hi:=1930419209) (u:=9948) (v:=10000) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45346775040=1930404301 :=
  positive_midpoint (a:=45346652160) (b:=45346775040) (c:=45346897920) (lo:=1930399261) (mid:=1930404301) (hi:=1930409209) (u:=5040) (v:=4908) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347020800=1930414184 :=
  positive_midpoint (a:=45346897920) (b:=45347020800) (c:=45347143680) (lo:=1930409209) (mid:=1930414184) (hi:=1930419209) (u:=4975) (v:=5025) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347389440=1930429272 :=
  positive_midpoint (a:=45347143680) (b:=45347389440) (c:=45347635200) (lo:=1930419209) (mid:=1930429272) (hi:=1930439266) (u:=10063) (v:=9994) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347266560=1930424212 :=
  positive_midpoint (a:=45347143680) (b:=45347266560) (c:=45347389440) (lo:=1930419209) (mid:=1930424212) (hi:=1930429272) (u:=5003) (v:=5060) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347512320=1930434300 :=
  positive_midpoint (a:=45347389440) (b:=45347512320) (c:=45347635200) (lo:=1930429272) (mid:=1930434300) (hi:=1930439266) (u:=5028) (v:=4966) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348126720=1930459272 :=
  positive_midpoint (a:=45347635200) (b:=45348126720) (c:=45348618240) (lo:=1930439266) (mid:=1930459272) (hi:=1930479224) (u:=20006) (v:=19952) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347880960=1930449286 :=
  positive_midpoint (a:=45347635200) (b:=45347880960) (c:=45348126720) (lo:=1930439266) (mid:=1930449286) (hi:=1930459272) (u:=10020) (v:=9986) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45347758080=1930444262 :=
  positive_midpoint (a:=45347635200) (b:=45347758080) (c:=45347880960) (lo:=1930439266) (mid:=1930444262) (hi:=1930449286) (u:=4996) (v:=5024) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348003840=1930454244 :=
  positive_midpoint (a:=45347880960) (b:=45348003840) (c:=45348126720) (lo:=1930449286) (mid:=1930454244) (hi:=1930459272) (u:=4958) (v:=5028) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348372480=1930469250 :=
  positive_midpoint (a:=45348126720) (b:=45348372480) (c:=45348618240) (lo:=1930459272) (mid:=1930469250) (hi:=1930479224) (u:=9978) (v:=9974) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348249600=1930464215 :=
  positive_midpoint (a:=45348126720) (b:=45348249600) (c:=45348372480) (lo:=1930459272) (mid:=1930464215) (hi:=1930469250) (u:=4943) (v:=5035) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348495360=1930474253 :=
  positive_midpoint (a:=45348372480) (b:=45348495360) (c:=45348618240) (lo:=1930469250) (mid:=1930474253) (hi:=1930479224) (u:=5003) (v:=4971) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank220543FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45342631595:ℕ).primeCounting=1930235204 := c141 h0 h1
theorem rank220537FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45343865201:ℕ).primeCounting=1930285600 := c152 h0 h1
theorem rank220529FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45345510114:ℕ).primeCounting=1930352618 := c166 h0 h1
end ConfirmedCensus45326131200To45829447680
