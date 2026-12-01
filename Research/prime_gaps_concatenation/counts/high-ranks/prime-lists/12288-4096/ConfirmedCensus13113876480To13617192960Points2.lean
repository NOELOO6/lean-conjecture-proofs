module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c160 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127201268=590030406 :=
  positive_midpoint (a:=13124567040) (b:=13127201268) (c:=13129855585) (lo:=589917163) (mid:=590030406) (hi:=590144384) (u:=113243) (v:=113978) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125795840=589969967 :=
  positive_midpoint (a:=13124567040) (b:=13125795840) (c:=13127201268) (lo:=589917163) (mid:=589969967) (hi:=590030406) (u:=52804) (v:=60439) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125304320=589948810 :=
  positive_midpoint (a:=13124567040) (b:=13125304320) (c:=13125795840) (lo:=589917163) (mid:=589948810) (hi:=589969967) (u:=31647) (v:=21157) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13124935680=589932906 :=
  positive_midpoint (a:=13124567040) (b:=13124935680) (c:=13125304320) (lo:=589917163) (mid:=589932906) (hi:=589948810) (u:=15743) (v:=15904) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13124689920=589922413 :=
  positive_midpoint (a:=13124567040) (b:=13124689920) (c:=13124935680) (lo:=589917163) (mid:=589922413) (hi:=589932906) (u:=5250) (v:=10493) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13124616926=589919313 :=
  positive_midpoint (a:=13124567040) (b:=13124616926) (c:=13124689920) (lo:=589917163) (mid:=589919313) (hi:=589922413) (u:=2150) (v:=3100) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13124812800=589927649 :=
  positive_midpoint (a:=13124689920) (b:=13124812800) (c:=13124935680) (lo:=589922413) (mid:=589927649) (hi:=589932906) (u:=5236) (v:=5257) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125133713=589941412 :=
  positive_midpoint (a:=13124935680) (b:=13125133713) (c:=13125304320) (lo:=589932906) (mid:=589941412) (hi:=589948810) (u:=8506) (v:=7398) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125058560=589938235 :=
  positive_midpoint (a:=13124935680) (b:=13125058560) (c:=13125133713) (lo:=589932906) (mid:=589938235) (hi:=589941412) (u:=5329) (v:=3177) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125181440=589943483 :=
  positive_midpoint (a:=13125133713) (b:=13125181440) (c:=13125304320) (lo:=589941412) (mid:=589943483) (hi:=589948810) (u:=2071) (v:=5327) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125616084=589962205 :=
  positive_midpoint (a:=13125304320) (b:=13125616084) (c:=13125795840) (lo:=589948810) (mid:=589962205) (hi:=589969967) (u:=13395) (v:=7762) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125443805=589954739 :=
  positive_midpoint (a:=13125304320) (b:=13125443805) (c:=13125616084) (lo:=589948810) (mid:=589954739) (hi:=589962205) (u:=5929) (v:=7466) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125427200=589954046 :=
  positive_midpoint (a:=13125304320) (b:=13125427200) (c:=13125443805) (lo:=589948810) (mid:=589954046) (hi:=589954739) (u:=5236) (v:=693) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125550080=589959349 :=
  positive_midpoint (a:=13125443805) (b:=13125550080) (c:=13125616084) (lo:=589954739) (mid:=589959349) (hi:=589962205) (u:=4610) (v:=2856) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125719454=589966664 :=
  positive_midpoint (a:=13125616084) (b:=13125719454) (c:=13125795840) (lo:=589962205) (mid:=589966664) (hi:=589969967) (u:=4459) (v:=3303) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125672960=589964654 :=
  positive_midpoint (a:=13125616084) (b:=13125672960) (c:=13125719454) (lo:=589962205) (mid:=589964654) (hi:=589966664) (u:=2449) (v:=2010) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125753911=589968162 :=
  positive_midpoint (a:=13125719454) (b:=13125753911) (c:=13125795840) (lo:=589966664) (mid:=589968162) (hi:=589969967) (u:=1498) (v:=1805) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126649856=590006740 :=
  positive_midpoint (a:=13125795840) (b:=13126649856) (c:=13127201268) (lo:=589969967) (mid:=590006740) (hi:=590030406) (u:=36773) (v:=23666) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126236328=589988868 :=
  positive_midpoint (a:=13125795840) (b:=13126236328) (c:=13126649856) (lo:=589969967) (mid:=589988868) (hi:=590006740) (u:=18901) (v:=17872) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126041600=589980668 :=
  positive_midpoint (a:=13125795840) (b:=13126041600) (c:=13126236328) (lo:=589969967) (mid:=589980668) (hi:=589988868) (u:=10701) (v:=8200) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13125918720=589975345 :=
  positive_midpoint (a:=13125795840) (b:=13125918720) (c:=13126041600) (lo:=589969967) (mid:=589975345) (hi:=589980668) (u:=5378) (v:=5323) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126164480=589985811 :=
  positive_midpoint (a:=13126041600) (b:=13126164480) (c:=13126236328) (lo:=589980668) (mid:=589985811) (hi:=589988868) (u:=5143) (v:=3057) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126410240=589996427 :=
  positive_midpoint (a:=13126236328) (b:=13126410240) (c:=13126649856) (lo:=589988868) (mid:=589996427) (hi:=590006740) (u:=7559) (v:=10313) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126287360=589991084 :=
  positive_midpoint (a:=13126236328) (b:=13126287360) (c:=13126410240) (lo:=589988868) (mid:=589991084) (hi:=589996427) (u:=2216) (v:=5343) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126533120=590001728 :=
  positive_midpoint (a:=13126410240) (b:=13126533120) (c:=13126649856) (lo:=589996427) (mid:=590001728) (hi:=590006740) (u:=5301) (v:=5012) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126901760=590017550 :=
  positive_midpoint (a:=13126649856) (b:=13126901760) (c:=13127201268) (lo:=590006740) (mid:=590017550) (hi:=590030406) (u:=10810) (v:=12856) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126684318=590008183 :=
  positive_midpoint (a:=13126649856) (b:=13126684318) (c:=13126901760) (lo:=590006740) (mid:=590008183) (hi:=590017550) (u:=1443) (v:=9367) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126656000=590006994 :=
  positive_midpoint (a:=13126649856) (b:=13126656000) (c:=13126684318) (lo:=590006740) (mid:=590006994) (hi:=590008183) (u:=254) (v:=1189) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13126778880=590012260 :=
  positive_midpoint (a:=13126684318) (b:=13126778880) (c:=13126901760) (lo:=590008183) (mid:=590012260) (hi:=590017550) (u:=4077) (v:=5290) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127147520=590028100 :=
  positive_midpoint (a:=13126901760) (b:=13127147520) (c:=13127201268) (lo:=590017550) (mid:=590028100) (hi:=590030406) (u:=10550) (v:=2306) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127024640=590022833 :=
  positive_midpoint (a:=13126901760) (b:=13127024640) (c:=13127147520) (lo:=590017550) (mid:=590022833) (hi:=590028100) (u:=5283) (v:=5267) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127166803=590028899 :=
  positive_midpoint (a:=13127147520) (b:=13127166803) (c:=13127201268) (lo:=590028100) (mid:=590028899) (hi:=590030406) (u:=799) (v:=1507) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128622080=590091368 :=
  positive_midpoint (a:=13127201268) (b:=13128622080) (c:=13129855585) (lo:=590030406) (mid:=590091368) (hi:=590144384) (u:=60962) (v:=53016) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127994004=590064352 :=
  positive_midpoint (a:=13127201268) (b:=13127994004) (c:=13128622080) (lo:=590030406) (mid:=590064352) (hi:=590091368) (u:=33946) (v:=27016) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127516160=590043819 :=
  positive_midpoint (a:=13127201268) (b:=13127516160) (c:=13127994004) (lo:=590030406) (mid:=590043819) (hi:=590064352) (u:=13413) (v:=20533) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127270400=590033286 :=
  positive_midpoint (a:=13127201268) (b:=13127270400) (c:=13127516160) (lo:=590030406) (mid:=590033286) (hi:=590043819) (u:=2880) (v:=10533) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127270198=590033278 :=
  positive_midpoint (a:=13127201268) (b:=13127270198) (c:=13127270400) (lo:=590030406) (mid:=590033278) (hi:=590033286) (u:=2872) (v:=8) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127393280=590038528 :=
  positive_midpoint (a:=13127270400) (b:=13127393280) (c:=13127516160) (lo:=590033286) (mid:=590038528) (hi:=590043819) (u:=5242) (v:=5291) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127761920=590054378 :=
  positive_midpoint (a:=13127516160) (b:=13127761920) (c:=13127994004) (lo:=590043819) (mid:=590054378) (hi:=590064352) (u:=10559) (v:=9974) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127639040=590049079 :=
  positive_midpoint (a:=13127516160) (b:=13127639040) (c:=13127761920) (lo:=590043819) (mid:=590049079) (hi:=590054378) (u:=5260) (v:=5299) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13127884800=590059654 :=
  positive_midpoint (a:=13127761920) (b:=13127884800) (c:=13127994004) (lo:=590054378) (mid:=590059654) (hi:=590064352) (u:=5276) (v:=4698) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128304231=590077693 :=
  positive_midpoint (a:=13127994004) (b:=13128304231) (c:=13128622080) (lo:=590064352) (mid:=590077693) (hi:=590091368) (u:=13341) (v:=13675) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128130560=590070224 :=
  positive_midpoint (a:=13127994004) (b:=13128130560) (c:=13128304231) (lo:=590064352) (mid:=590070224) (hi:=590077693) (u:=5872) (v:=7469) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128007680=590064906 :=
  positive_midpoint (a:=13127994004) (b:=13128007680) (c:=13128130560) (lo:=590064352) (mid:=590064906) (hi:=590070224) (u:=554) (v:=5318) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128253440=590075518 :=
  positive_midpoint (a:=13128130560) (b:=13128253440) (c:=13128304231) (lo:=590070224) (mid:=590075518) (hi:=590077693) (u:=5294) (v:=2175) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128376320=590080807 :=
  positive_midpoint (a:=13128304231) (b:=13128376320) (c:=13128622080) (lo:=590077693) (mid:=590080807) (hi:=590091368) (u:=3114) (v:=10561) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128338701=590079220 :=
  positive_midpoint (a:=13128304231) (b:=13128338701) (c:=13128376320) (lo:=590077693) (mid:=590079220) (hi:=590080807) (u:=1527) (v:=1587) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128499200=590086106 :=
  positive_midpoint (a:=13128376320) (b:=13128499200) (c:=13128622080) (lo:=590080807) (mid:=590086106) (hi:=590091368) (u:=5299) (v:=5262) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129113600=590112432 :=
  positive_midpoint (a:=13128622080) (b:=13129113600) (c:=13129855585) (lo:=590091368) (mid:=590112432) (hi:=590144384) (u:=21064) (v:=31952) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128867840=590101877 :=
  positive_midpoint (a:=13128622080) (b:=13128867840) (c:=13129113600) (lo:=590091368) (mid:=590101877) (hi:=590112432) (u:=10509) (v:=10555) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128744960=590096638 :=
  positive_midpoint (a:=13128622080) (b:=13128744960) (c:=13128867840) (lo:=590091368) (mid:=590096638) (hi:=590101877) (u:=5270) (v:=5239) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128717889=590095496 :=
  positive_midpoint (a:=13128622080) (b:=13128717889) (c:=13128744960) (lo:=590091368) (mid:=590095496) (hi:=590096638) (u:=4128) (v:=1142) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128855781=590101362 :=
  positive_midpoint (a:=13128744960) (b:=13128855781) (c:=13128867840) (lo:=590096638) (mid:=590101362) (hi:=590101877) (u:=4724) (v:=515) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129028150=590108747 :=
  positive_midpoint (a:=13128867840) (b:=13129028150) (c:=13129113600) (lo:=590101877) (mid:=590108747) (hi:=590112432) (u:=6870) (v:=3685) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13128990720=590107130 :=
  positive_midpoint (a:=13128867840) (b:=13128990720) (c:=13129028150) (lo:=590101877) (mid:=590107130) (hi:=590108747) (u:=5253) (v:=1617) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129062625=590110226 :=
  positive_midpoint (a:=13129028150) (b:=13129062625) (c:=13129113600) (lo:=590108747) (mid:=590110226) (hi:=590112432) (u:=1479) (v:=2206) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129605120=590133572 :=
  positive_midpoint (a:=13129113600) (b:=13129605120) (c:=13129855585) (lo:=590112432) (mid:=590133572) (hi:=590144384) (u:=21140) (v:=10812) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129359360=590122931 :=
  positive_midpoint (a:=13129113600) (b:=13129359360) (c:=13129605120) (lo:=590112432) (mid:=590122931) (hi:=590133572) (u:=10499) (v:=10641) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129236480=590117673 :=
  positive_midpoint (a:=13129113600) (b:=13129236480) (c:=13129359360) (lo:=590112432) (mid:=590117673) (hi:=590122931) (u:=5241) (v:=5258) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129482240=590128247 :=
  positive_midpoint (a:=13129359360) (b:=13129482240) (c:=13129605120) (lo:=590122931) (mid:=590128247) (hi:=590133572) (u:=5316) (v:=5325) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129728000=590138906 :=
  positive_midpoint (a:=13129605120) (b:=13129728000) (c:=13129855585) (lo:=590133572) (mid:=590138906) (hi:=590144384) (u:=5334) (v:=5478) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129683194=590136961 :=
  positive_midpoint (a:=13129605120) (b:=13129683194) (c:=13129728000) (lo:=590133572) (mid:=590136961) (hi:=590138906) (u:=3389) (v:=1945) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129850880=590144168 :=
  positive_midpoint (a:=13129728000) (b:=13129850880) (c:=13129855585) (lo:=590138906) (mid:=590144168) (hi:=590144384) (u:=5262) (v:=216) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank761927FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13124616925:ℕ).primeCounting=589919313 := c129 h0 h1
theorem rank761897FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13125133712:ℕ).primeCounting=589941412 := c134 h0 h1
theorem rank761879FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13125443804:ℕ).primeCounting=589954739 := c138 h0 h1
theorem rank761869FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13125616083:ℕ).primeCounting=589962205 := c140 h0 h1
theorem rank761863FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13125719453:ℕ).primeCounting=589966664 := c142 h0 h1
theorem rank761861FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13125753910:ℕ).primeCounting=589968162 := c143 h0 h1
theorem rank761833FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13126236327:ℕ).primeCounting=589988868 := c148 h0 h1
theorem rank761809FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13126649855:ℕ).primeCounting=590006740 := c152 h0 h1
theorem rank761807FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13126684317:ℕ).primeCounting=590008183 := c154 h0 h1
theorem rank761779FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13127166802:ℕ).primeCounting=590028899 := c159 h0 h1
theorem rank761777FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13127201267:ℕ).primeCounting=590030406 := c160 h0 h1
theorem rank761773FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13127270197:ℕ).primeCounting=590033278 := c161 h0 h1
theorem rank761731FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13127994003:ℕ).primeCounting=590064352 := c168 h0 h1
theorem rank761713FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13128304230:ℕ).primeCounting=590077693 := c172 h0 h1
theorem rank761711FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13128338700:ℕ).primeCounting=590079220 := c173 h0 h1
theorem rank761689FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13128717888:ℕ).primeCounting=590095496 := c177 h0 h1
theorem rank761681FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13128855780:ℕ).primeCounting=590101362 := c179 h0 h1
theorem rank761671FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13129028149:ℕ).primeCounting=590108747 := c182 h0 h1
theorem rank761669FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13129062624:ℕ).primeCounting=590110226 := c183 h0 h1
theorem rank761633FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13129683193:ℕ).primeCounting=590136961 := c189 h0 h1
end ConfirmedCensus13113876480To13617192960
