module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus22676889600To23180206080Boundaries
import ConfirmedCensus22676889600To23180206080Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22676889600To23180206080
theorem c160 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693593372=995464996 :=
  positive_midpoint (a:=22690297856) (b:=22693593372) (c:=22697164800) (lo:=995326815) (mid:=995464996) (hi:=995614273) (u:=138181) (v:=149277) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692048480=995400101 :=
  positive_midpoint (a:=22690297856) (b:=22692048480) (c:=22693593372) (lo:=995326815) (mid:=995400101) (hi:=995464996) (u:=73286) (v:=64895) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691143680=995362184 :=
  positive_midpoint (a:=22690297856) (b:=22691143680) (c:=22692048480) (lo:=995326815) (mid:=995362184) (hi:=995400101) (u:=35369) (v:=37917) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690652160=995341559 :=
  positive_midpoint (a:=22690297856) (b:=22690652160) (c:=22691143680) (lo:=995326815) (mid:=995341559) (hi:=995362184) (u:=14744) (v:=20625) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690529280=995336438 :=
  positive_midpoint (a:=22690297856) (b:=22690529280) (c:=22690652160) (lo:=995326815) (mid:=995336438) (hi:=995341559) (u:=9623) (v:=5121) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690406400=995331338 :=
  positive_midpoint (a:=22690297856) (b:=22690406400) (c:=22690529280) (lo:=995326815) (mid:=995331338) (hi:=995336438) (u:=4523) (v:=5100) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690606770=995339644 :=
  positive_midpoint (a:=22690529280) (b:=22690606770) (c:=22690652160) (lo:=995336438) (mid:=995339644) (hi:=995341559) (u:=3206) (v:=1915) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690897920=995351860 :=
  positive_midpoint (a:=22690652160) (b:=22690897920) (c:=22691143680) (lo:=995341559) (mid:=995351860) (hi:=995362184) (u:=10301) (v:=10324) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22690775040=995346720 :=
  positive_midpoint (a:=22690652160) (b:=22690775040) (c:=22690897920) (lo:=995341559) (mid:=995346720) (hi:=995351860) (u:=5161) (v:=5140) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691020800=995357049 :=
  positive_midpoint (a:=22690897920) (b:=22691020800) (c:=22691143680) (lo:=995351860) (mid:=995357049) (hi:=995362184) (u:=5189) (v:=5135) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691635200=995382714 :=
  positive_midpoint (a:=22691143680) (b:=22691635200) (c:=22692048480) (lo:=995362184) (mid:=995382714) (hi:=995400101) (u:=20530) (v:=17387) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691389440=995372447 :=
  positive_midpoint (a:=22691143680) (b:=22691389440) (c:=22691635200) (lo:=995362184) (mid:=995372447) (hi:=995382714) (u:=10263) (v:=10267) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691266560=995367292 :=
  positive_midpoint (a:=22691143680) (b:=22691266560) (c:=22691389440) (lo:=995362184) (mid:=995367292) (hi:=995372447) (u:=5108) (v:=5155) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691512320=995377562 :=
  positive_midpoint (a:=22691389440) (b:=22691512320) (c:=22691635200) (lo:=995372447) (mid:=995377562) (hi:=995382714) (u:=5115) (v:=5152) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691880960=995393016 :=
  positive_midpoint (a:=22691635200) (b:=22691880960) (c:=22692048480) (lo:=995382714) (mid:=995393016) (hi:=995400101) (u:=10302) (v:=7085) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22691758080=995387880 :=
  positive_midpoint (a:=22691635200) (b:=22691758080) (c:=22691880960) (lo:=995382714) (mid:=995387880) (hi:=995393016) (u:=5166) (v:=5136) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692003840=995398202 :=
  positive_midpoint (a:=22691880960) (b:=22692003840) (c:=22692048480) (lo:=995393016) (mid:=995398202) (hi:=995400101) (u:=5186) (v:=1899) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692741120=995429117 :=
  positive_midpoint (a:=22692048480) (b:=22692741120) (c:=22693593372) (lo:=995400101) (mid:=995429117) (hi:=995464996) (u:=29016) (v:=35879) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692357441=995413011 :=
  positive_midpoint (a:=22692048480) (b:=22692357441) (c:=22692741120) (lo:=995400101) (mid:=995413011) (hi:=995429117) (u:=12910) (v:=16106) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692151466=995404428 :=
  positive_midpoint (a:=22692048480) (b:=22692151466) (c:=22692357441) (lo:=995400101) (mid:=995404428) (hi:=995413011) (u:=4327) (v:=8583) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692126720=995403401 :=
  positive_midpoint (a:=22692048480) (b:=22692126720) (c:=22692151466) (lo:=995400101) (mid:=995403401) (hi:=995404428) (u:=3300) (v:=1027) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692249600=995408527 :=
  positive_midpoint (a:=22692151466) (b:=22692249600) (c:=22692357441) (lo:=995404428) (mid:=995408527) (hi:=995413011) (u:=4099) (v:=4484) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692495360=995418826 :=
  positive_midpoint (a:=22692357441) (b:=22692495360) (c:=22692741120) (lo:=995413011) (mid:=995418826) (hi:=995429117) (u:=5815) (v:=10291) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692372480=995413630 :=
  positive_midpoint (a:=22692357441) (b:=22692372480) (c:=22692495360) (lo:=995413011) (mid:=995413630) (hi:=995418826) (u:=619) (v:=5196) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692618240=995423963 :=
  positive_midpoint (a:=22692495360) (b:=22692618240) (c:=22692741120) (lo:=995418826) (mid:=995423963) (hi:=995429117) (u:=5137) (v:=5154) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693109760=995444621 :=
  positive_midpoint (a:=22692741120) (b:=22693109760) (c:=22693593372) (lo:=995429117) (mid:=995444621) (hi:=995464996) (u:=15504) (v:=20375) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692864000=995434335 :=
  positive_midpoint (a:=22692741120) (b:=22692864000) (c:=22693109760) (lo:=995429117) (mid:=995434335) (hi:=995444621) (u:=5218) (v:=10286) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692769403=995430273 :=
  positive_midpoint (a:=22692741120) (b:=22692769403) (c:=22692864000) (lo:=995429117) (mid:=995430273) (hi:=995434335) (u:=1156) (v:=4062) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22692986880=995439428 :=
  positive_midpoint (a:=22692864000) (b:=22692986880) (c:=22693109760) (lo:=995434335) (mid:=995439428) (hi:=995444621) (u:=5093) (v:=5193) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693355520=995454929 :=
  positive_midpoint (a:=22693109760) (b:=22693355520) (c:=22693593372) (lo:=995444621) (mid:=995454929) (hi:=995464996) (u:=10308) (v:=10067) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693232640=995449783 :=
  positive_midpoint (a:=22693109760) (b:=22693232640) (c:=22693355520) (lo:=995444621) (mid:=995449783) (hi:=995454929) (u:=5162) (v:=5146) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693478400=995460074 :=
  positive_midpoint (a:=22693355520) (b:=22693478400) (c:=22693593372) (lo:=995454929) (mid:=995460074) (hi:=995464996) (u:=5145) (v:=4922) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695198720=995532034 :=
  positive_midpoint (a:=22693593372) (b:=22695198720) (c:=22697164800) (lo:=995464996) (mid:=995532034) (hi:=995614273) (u:=67038) (v:=82239) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694215680=995490844 :=
  positive_midpoint (a:=22693593372) (b:=22694215680) (c:=22695198720) (lo:=995464996) (mid:=995490844) (hi:=995532034) (u:=25848) (v:=41190) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693847040=995475586 :=
  positive_midpoint (a:=22693593372) (b:=22693847040) (c:=22694215680) (lo:=995464996) (mid:=995475586) (hi:=995490844) (u:=10590) (v:=15258) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693696372=995469306 :=
  positive_midpoint (a:=22693593372) (b:=22693696372) (c:=22693847040) (lo:=995464996) (mid:=995469306) (hi:=995475586) (u:=4310) (v:=6280) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693601280=995465326 :=
  positive_midpoint (a:=22693593372) (b:=22693601280) (c:=22693696372) (lo:=995464996) (mid:=995465326) (hi:=995469306) (u:=330) (v:=3980) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693724160=995470462 :=
  positive_midpoint (a:=22693696372) (b:=22693724160) (c:=22693847040) (lo:=995469306) (mid:=995470462) (hi:=995475586) (u:=1156) (v:=5124) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694092800=995485702 :=
  positive_midpoint (a:=22693847040) (b:=22694092800) (c:=22694215680) (lo:=995475586) (mid:=995485702) (hi:=995490844) (u:=10116) (v:=5142) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22693969920=995480719 :=
  positive_midpoint (a:=22693847040) (b:=22693969920) (c:=22694092800) (lo:=995475586) (mid:=995480719) (hi:=995485702) (u:=5133) (v:=4983) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694211388=995490654 :=
  positive_midpoint (a:=22694092800) (b:=22694211388) (c:=22694215680) (lo:=995485702) (mid:=995490654) (hi:=995490844) (u:=4952) (v:=190) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694707200=995511355 :=
  positive_midpoint (a:=22694215680) (b:=22694707200) (c:=22695198720) (lo:=995490844) (mid:=995511355) (hi:=995532034) (u:=20511) (v:=20679) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694461440=995501087 :=
  positive_midpoint (a:=22694215680) (b:=22694461440) (c:=22694707200) (lo:=995490844) (mid:=995501087) (hi:=995511355) (u:=10243) (v:=10268) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694338560=995496034 :=
  positive_midpoint (a:=22694215680) (b:=22694338560) (c:=22694461440) (lo:=995490844) (mid:=995496034) (hi:=995501087) (u:=5190) (v:=5053) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694584320=995506204 :=
  positive_midpoint (a:=22694461440) (b:=22694584320) (c:=22694707200) (lo:=995501087) (mid:=995506204) (hi:=995511355) (u:=5117) (v:=5151) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694952960=995521738 :=
  positive_midpoint (a:=22694707200) (b:=22694952960) (c:=22695198720) (lo:=995511355) (mid:=995521738) (hi:=995532034) (u:=10383) (v:=10296) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22694830080=995516557 :=
  positive_midpoint (a:=22694707200) (b:=22694830080) (c:=22694952960) (lo:=995511355) (mid:=995516557) (hi:=995521738) (u:=5202) (v:=5181) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695075840=995526909 :=
  positive_midpoint (a:=22694952960) (b:=22695075840) (c:=22695198720) (lo:=995521738) (mid:=995526909) (hi:=995532034) (u:=5171) (v:=5125) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696181760=995573113 :=
  positive_midpoint (a:=22695198720) (b:=22696181760) (c:=22697164800) (lo:=995532034) (mid:=995573113) (hi:=995614273) (u:=41079) (v:=41160) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695690240=995552667 :=
  positive_midpoint (a:=22695198720) (b:=22695690240) (c:=22696181760) (lo:=995532034) (mid:=995552667) (hi:=995573113) (u:=20633) (v:=20446) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695444480=995542431 :=
  positive_midpoint (a:=22695198720) (b:=22695444480) (c:=22695690240) (lo:=995532034) (mid:=995542431) (hi:=995552667) (u:=10397) (v:=10236) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695321600=995537195 :=
  positive_midpoint (a:=22695198720) (b:=22695321600) (c:=22695444480) (lo:=995532034) (mid:=995537195) (hi:=995542431) (u:=5161) (v:=5236) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695567360=995547550 :=
  positive_midpoint (a:=22695444480) (b:=22695567360) (c:=22695690240) (lo:=995542431) (mid:=995547550) (hi:=995552667) (u:=5119) (v:=5117) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695936000=995562908 :=
  positive_midpoint (a:=22695690240) (b:=22695936000) (c:=22696181760) (lo:=995552667) (mid:=995562908) (hi:=995573113) (u:=10241) (v:=10205) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22695813120=995557746 :=
  positive_midpoint (a:=22695690240) (b:=22695813120) (c:=22695936000) (lo:=995552667) (mid:=995557746) (hi:=995562908) (u:=5079) (v:=5162) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696058880=995567970 :=
  positive_midpoint (a:=22695936000) (b:=22696058880) (c:=22696181760) (lo:=995562908) (mid:=995567970) (hi:=995573113) (u:=5062) (v:=5143) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696673280=995593597 :=
  positive_midpoint (a:=22696181760) (b:=22696673280) (c:=22697164800) (lo:=995573113) (mid:=995593597) (hi:=995614273) (u:=20484) (v:=20676) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696427520=995583329 :=
  positive_midpoint (a:=22696181760) (b:=22696427520) (c:=22696673280) (lo:=995573113) (mid:=995583329) (hi:=995593597) (u:=10216) (v:=10268) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696304640=995578241 :=
  positive_midpoint (a:=22696181760) (b:=22696304640) (c:=22696427520) (lo:=995573113) (mid:=995578241) (hi:=995583329) (u:=5128) (v:=5088) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696550400=995588475 :=
  positive_midpoint (a:=22696427520) (b:=22696550400) (c:=22696673280) (lo:=995583329) (mid:=995588475) (hi:=995593597) (u:=5146) (v:=5122) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696919040=995603967 :=
  positive_midpoint (a:=22696673280) (b:=22696919040) (c:=22697164800) (lo:=995593597) (mid:=995603967) (hi:=995614273) (u:=10370) (v:=10306) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22696796160=995598806 :=
  positive_midpoint (a:=22696673280) (b:=22696796160) (c:=22696919040) (lo:=995593597) (mid:=995598806) (hi:=995603967) (u:=5209) (v:=5161) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22697041920=995609122 :=
  positive_midpoint (a:=22696919040) (b:=22697041920) (c:=22697164800) (lo:=995603967) (mid:=995609122) (hi:=995614273) (u:=5155) (v:=5151) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank440717FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22690297855:ℕ).primeCounting=995326815 := c128 h0 h1
theorem rank440711FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22690606769:ℕ).primeCounting=995339644 := c131 h0 h1
theorem rank440683FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22692048479:ℕ).primeCounting=995400101 := c144 h0 h1
theorem rank440681FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22692151465:ℕ).primeCounting=995404428 := c146 h0 h1
theorem rank440677FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22692357440:ℕ).primeCounting=995413011 := c148 h0 h1
theorem rank440669FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22692769402:ℕ).primeCounting=995430273 := c153 h0 h1
theorem rank440653FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22693593371:ℕ).primeCounting=995464996 := c160 h0 h1
theorem rank440651FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22693696371:ℕ).primeCounting=995469306 := c162 h0 h1
theorem rank440641FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22694211387:ℕ).primeCounting=995490654 := c167 h0 h1
end ConfirmedCensus22676889600To23180206080
