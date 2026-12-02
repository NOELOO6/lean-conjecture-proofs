module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37273067520To37776384000Boundaries
import ConfirmedCensus37273067520To37776384000Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37273067520To37776384000
theorem c160 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291499520=1600850411 :=
  positive_midpoint (a:=37287690240) (b:=37291499520) (c:=37295185920) (lo:=1600693778) (mid:=1600850411) (hi:=1601001873) (u:=156633) (v:=151462) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289639820=1600774011 :=
  positive_midpoint (a:=37287690240) (b:=37289639820) (c:=37291499520) (lo:=1600693778) (mid:=1600774011) (hi:=1600850411) (u:=80233) (v:=76400) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288673280=1600734128 :=
  positive_midpoint (a:=37287690240) (b:=37288673280) (c:=37289639820) (lo:=1600693778) (mid:=1600734128) (hi:=1600774011) (u:=40350) (v:=39883) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288181760=1600713979 :=
  positive_midpoint (a:=37287690240) (b:=37288181760) (c:=37288673280) (lo:=1600693778) (mid:=1600713979) (hi:=1600734128) (u:=20201) (v:=20149) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37287936000=1600703930 :=
  positive_midpoint (a:=37287690240) (b:=37287936000) (c:=37288181760) (lo:=1600693778) (mid:=1600703930) (hi:=1600713979) (u:=10152) (v:=10049) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37287813120=1600698897 :=
  positive_midpoint (a:=37287690240) (b:=37287813120) (c:=37287936000) (lo:=1600693778) (mid:=1600698897) (hi:=1600703930) (u:=5119) (v:=5033) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288058880=1600708980 :=
  positive_midpoint (a:=37287936000) (b:=37288058880) (c:=37288181760) (lo:=1600703930) (mid:=1600708980) (hi:=1600713979) (u:=5050) (v:=4999) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288427520=1600724000 :=
  positive_midpoint (a:=37288181760) (b:=37288427520) (c:=37288673280) (lo:=1600713979) (mid:=1600724000) (hi:=1600734128) (u:=10021) (v:=10128) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288304640=1600719014 :=
  positive_midpoint (a:=37288181760) (b:=37288304640) (c:=37288427520) (lo:=1600713979) (mid:=1600719014) (hi:=1600724000) (u:=5035) (v:=4986) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288550400=1600729069 :=
  positive_midpoint (a:=37288427520) (b:=37288550400) (c:=37288673280) (lo:=1600724000) (mid:=1600729069) (hi:=1600734128) (u:=5069) (v:=5059) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289164800=1600754453 :=
  positive_midpoint (a:=37288673280) (b:=37289164800) (c:=37289639820) (lo:=1600734128) (mid:=1600754453) (hi:=1600774011) (u:=20325) (v:=19558) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288919040=1600744327 :=
  positive_midpoint (a:=37288673280) (b:=37288919040) (c:=37289164800) (lo:=1600734128) (mid:=1600744327) (hi:=1600754453) (u:=10199) (v:=10126) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37288796160=1600739231 :=
  positive_midpoint (a:=37288673280) (b:=37288796160) (c:=37288919040) (lo:=1600734128) (mid:=1600739231) (hi:=1600744327) (u:=5103) (v:=5096) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289041920=1600749387 :=
  positive_midpoint (a:=37288919040) (b:=37289041920) (c:=37289164800) (lo:=1600744327) (mid:=1600749387) (hi:=1600754453) (u:=5060) (v:=5066) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289410560=1600764704 :=
  positive_midpoint (a:=37289164800) (b:=37289410560) (c:=37289639820) (lo:=1600754453) (mid:=1600764704) (hi:=1600774011) (u:=10251) (v:=9307) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289287680=1600759518 :=
  positive_midpoint (a:=37289164800) (b:=37289287680) (c:=37289410560) (lo:=1600754453) (mid:=1600759518) (hi:=1600764704) (u:=5065) (v:=5186) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289533440=1600769713 :=
  positive_midpoint (a:=37289410560) (b:=37289533440) (c:=37289639820) (lo:=1600764704) (mid:=1600769713) (hi:=1600774011) (u:=5009) (v:=4298) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290516480=1600809995 :=
  positive_midpoint (a:=37289639820) (b:=37290516480) (c:=37291499520) (lo:=1600774011) (mid:=1600809995) (hi:=1600850411) (u:=35984) (v:=40416) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290024960=1600789852 :=
  positive_midpoint (a:=37289639820) (b:=37290024960) (c:=37290516480) (lo:=1600774011) (mid:=1600789852) (hi:=1600809995) (u:=15841) (v:=20143) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289779200=1600779733 :=
  positive_midpoint (a:=37289639820) (b:=37289779200) (c:=37290024960) (lo:=1600774011) (mid:=1600779733) (hi:=1600789852) (u:=5722) (v:=10119) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289656320=1600774700 :=
  positive_midpoint (a:=37289639820) (b:=37289656320) (c:=37289779200) (lo:=1600774011) (mid:=1600774700) (hi:=1600779733) (u:=689) (v:=5033) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37289902080=1600784796 :=
  positive_midpoint (a:=37289779200) (b:=37289902080) (c:=37290024960) (lo:=1600779733) (mid:=1600784796) (hi:=1600789852) (u:=5063) (v:=5056) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290270720=1600799879 :=
  positive_midpoint (a:=37290024960) (b:=37290270720) (c:=37290516480) (lo:=1600789852) (mid:=1600799879) (hi:=1600809995) (u:=10027) (v:=10116) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290147840=1600794870 :=
  positive_midpoint (a:=37290024960) (b:=37290147840) (c:=37290270720) (lo:=1600789852) (mid:=1600794870) (hi:=1600799879) (u:=5018) (v:=5009) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290393600=1600804970 :=
  positive_midpoint (a:=37290270720) (b:=37290393600) (c:=37290516480) (lo:=1600799879) (mid:=1600804970) (hi:=1600809995) (u:=5091) (v:=5025) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291008000=1600830120 :=
  positive_midpoint (a:=37290516480) (b:=37291008000) (c:=37291499520) (lo:=1600809995) (mid:=1600830120) (hi:=1600850411) (u:=20125) (v:=20291) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290762240=1600820025 :=
  positive_midpoint (a:=37290516480) (b:=37290762240) (c:=37291008000) (lo:=1600809995) (mid:=1600820025) (hi:=1600830120) (u:=10030) (v:=10095) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290639360=1600814969 :=
  positive_midpoint (a:=37290516480) (b:=37290639360) (c:=37290762240) (lo:=1600809995) (mid:=1600814969) (hi:=1600820025) (u:=4974) (v:=5056) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37290885120=1600825030 :=
  positive_midpoint (a:=37290762240) (b:=37290885120) (c:=37291008000) (lo:=1600820025) (mid:=1600825030) (hi:=1600830120) (u:=5005) (v:=5090) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291253760=1600840288 :=
  positive_midpoint (a:=37291008000) (b:=37291253760) (c:=37291499520) (lo:=1600830120) (mid:=1600840288) (hi:=1600850411) (u:=10168) (v:=10123) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291130880=1600835175 :=
  positive_midpoint (a:=37291008000) (b:=37291130880) (c:=37291253760) (lo:=1600830120) (mid:=1600835175) (hi:=1600840288) (u:=5055) (v:=5113) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291376640=1600845309 :=
  positive_midpoint (a:=37291253760) (b:=37291376640) (c:=37291499520) (lo:=1600840288) (mid:=1600845309) (hi:=1600850411) (u:=5021) (v:=5102) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293342720=1600926168 :=
  positive_midpoint (a:=37291499520) (b:=37293342720) (c:=37295185920) (lo:=1600850411) (mid:=1600926168) (hi:=1601001873) (u:=75757) (v:=75705) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292359680=1600885710 :=
  positive_midpoint (a:=37291499520) (b:=37292359680) (c:=37293342720) (lo:=1600850411) (mid:=1600885710) (hi:=1600926168) (u:=35299) (v:=40458) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291991040=1600870507 :=
  positive_midpoint (a:=37291499520) (b:=37291991040) (c:=37292359680) (lo:=1600850411) (mid:=1600870507) (hi:=1600885710) (u:=20096) (v:=15203) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291745280=1600860464 :=
  positive_midpoint (a:=37291499520) (b:=37291745280) (c:=37291991040) (lo:=1600850411) (mid:=1600860464) (hi:=1600870507) (u:=10053) (v:=10043) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291622400=1600855411 :=
  positive_midpoint (a:=37291499520) (b:=37291622400) (c:=37291745280) (lo:=1600850411) (mid:=1600855411) (hi:=1600860464) (u:=5000) (v:=5053) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37291868160=1600865452 :=
  positive_midpoint (a:=37291745280) (b:=37291868160) (c:=37291991040) (lo:=1600860464) (mid:=1600865452) (hi:=1600870507) (u:=4988) (v:=5055) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292142919=1600876828 :=
  positive_midpoint (a:=37291991040) (b:=37292142919) (c:=37292359680) (lo:=1600870507) (mid:=1600876828) (hi:=1600885710) (u:=6321) (v:=8882) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292113920=1600875641 :=
  positive_midpoint (a:=37291991040) (b:=37292113920) (c:=37292142919) (lo:=1600870507) (mid:=1600875641) (hi:=1600876828) (u:=5134) (v:=1187) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292236800=1600880673 :=
  positive_midpoint (a:=37292142919) (b:=37292236800) (c:=37292359680) (lo:=1600876828) (mid:=1600880673) (hi:=1600885710) (u:=3845) (v:=5037) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292851200=1600905927 :=
  positive_midpoint (a:=37292359680) (b:=37292851200) (c:=37293342720) (lo:=1600885710) (mid:=1600905927) (hi:=1600926168) (u:=20217) (v:=20241) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292605440=1600895756 :=
  positive_midpoint (a:=37292359680) (b:=37292605440) (c:=37292851200) (lo:=1600885710) (mid:=1600895756) (hi:=1600905927) (u:=10046) (v:=10171) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292482560=1600890708 :=
  positive_midpoint (a:=37292359680) (b:=37292482560) (c:=37292605440) (lo:=1600885710) (mid:=1600890708) (hi:=1600895756) (u:=4998) (v:=5048) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292728320=1600900886 :=
  positive_midpoint (a:=37292605440) (b:=37292728320) (c:=37292851200) (lo:=1600895756) (mid:=1600900886) (hi:=1600905927) (u:=5130) (v:=5041) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293096960=1600916057 :=
  positive_midpoint (a:=37292851200) (b:=37293096960) (c:=37293342720) (lo:=1600905927) (mid:=1600916057) (hi:=1600926168) (u:=10130) (v:=10111) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37292974080=1600910975 :=
  positive_midpoint (a:=37292851200) (b:=37292974080) (c:=37293096960) (lo:=1600905927) (mid:=1600910975) (hi:=1600916057) (u:=5048) (v:=5082) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293219840=1600921097 :=
  positive_midpoint (a:=37293096960) (b:=37293219840) (c:=37293342720) (lo:=1600916057) (mid:=1600921097) (hi:=1600926168) (u:=5040) (v:=5071) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294325760=1600966547 :=
  positive_midpoint (a:=37293342720) (b:=37294325760) (c:=37295185920) (lo:=1600926168) (mid:=1600966547) (hi:=1601001873) (u:=40379) (v:=35326) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293834240=1600946283 :=
  positive_midpoint (a:=37293342720) (b:=37293834240) (c:=37294325760) (lo:=1600926168) (mid:=1600946283) (hi:=1600966547) (u:=20115) (v:=20264) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293588480=1600936277 :=
  positive_midpoint (a:=37293342720) (b:=37293588480) (c:=37293834240) (lo:=1600926168) (mid:=1600936277) (hi:=1600946283) (u:=10109) (v:=10006) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293465600=1600931214 :=
  positive_midpoint (a:=37293342720) (b:=37293465600) (c:=37293588480) (lo:=1600926168) (mid:=1600931214) (hi:=1600936277) (u:=5046) (v:=5063) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293711360=1600941271 :=
  positive_midpoint (a:=37293588480) (b:=37293711360) (c:=37293834240) (lo:=1600936277) (mid:=1600941271) (hi:=1600946283) (u:=4994) (v:=5012) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294080000=1600956443 :=
  positive_midpoint (a:=37293834240) (b:=37294080000) (c:=37294325760) (lo:=1600946283) (mid:=1600956443) (hi:=1600966547) (u:=10160) (v:=10104) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37293957120=1600951340 :=
  positive_midpoint (a:=37293834240) (b:=37293957120) (c:=37294080000) (lo:=1600946283) (mid:=1600951340) (hi:=1600956443) (u:=5057) (v:=5103) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294202880=1600961508 :=
  positive_midpoint (a:=37294080000) (b:=37294202880) (c:=37294325760) (lo:=1600956443) (mid:=1600961508) (hi:=1600966547) (u:=5065) (v:=5039) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294817280=1600986622 :=
  positive_midpoint (a:=37294325760) (b:=37294817280) (c:=37295185920) (lo:=1600966547) (mid:=1600986622) (hi:=1601001873) (u:=20075) (v:=15251) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294571520=1600976499 :=
  positive_midpoint (a:=37294325760) (b:=37294571520) (c:=37294817280) (lo:=1600966547) (mid:=1600976499) (hi:=1600986622) (u:=9952) (v:=10123) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294448640=1600971474 :=
  positive_midpoint (a:=37294325760) (b:=37294448640) (c:=37294571520) (lo:=1600966547) (mid:=1600971474) (hi:=1600976499) (u:=4927) (v:=5025) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294694400=1600981649 :=
  positive_midpoint (a:=37294571520) (b:=37294694400) (c:=37294817280) (lo:=1600976499) (mid:=1600981649) (hi:=1600986622) (u:=5150) (v:=4973) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294940160=1600991708 :=
  positive_midpoint (a:=37294817280) (b:=37294940160) (c:=37295185920) (lo:=1600986622) (mid:=1600991708) (hi:=1601001873) (u:=5086) (v:=10165) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37294924534=1600991087 :=
  positive_midpoint (a:=37294817280) (b:=37294924534) (c:=37294940160) (lo:=1600986622) (mid:=1600991087) (hi:=1600991708) (u:=4465) (v:=621) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295063040=1600996834 :=
  positive_midpoint (a:=37294940160) (b:=37295063040) (c:=37295185920) (lo:=1600991708) (mid:=1600996834) (hi:=1601001873) (u:=5126) (v:=5039) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank268171FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37289639819:ℕ).primeCounting=1600774011 := c144 h0 h1
theorem rank268153FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37292142918:ℕ).primeCounting=1600876828 := c166 h0 h1
theorem rank268133FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37294924533:ℕ).primeCounting=1600991087 := c189 h0 h1
end ConfirmedCensus37273067520To37776384000
