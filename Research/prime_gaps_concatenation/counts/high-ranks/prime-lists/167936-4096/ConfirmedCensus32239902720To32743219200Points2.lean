module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Boundaries
import ConfirmedCensus32239902720To32743219200Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem c160 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257966080=1393462103 :=
  positive_midpoint (a:=32254402560) (b:=32257966080) (c:=32261652480) (lo:=1393314661) (mid:=1393462103) (hi:=1393614305) (u:=147442) (v:=152202) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256087531=1393384534 :=
  positive_midpoint (a:=32254402560) (b:=32256087531) (c:=32257966080) (lo:=1393314661) (mid:=1393384534) (hi:=1393462103) (u:=69873) (v:=77569) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255262720=1393350280 :=
  positive_midpoint (a:=32254402560) (b:=32255262720) (c:=32256087531) (lo:=1393314661) (mid:=1393350280) (hi:=1393384534) (u:=35619) (v:=34254) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254894080=1393335035 :=
  positive_midpoint (a:=32254402560) (b:=32254894080) (c:=32255262720) (lo:=1393314661) (mid:=1393335035) (hi:=1393350280) (u:=20374) (v:=15245) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254648320=1393324803 :=
  positive_midpoint (a:=32254402560) (b:=32254648320) (c:=32254894080) (lo:=1393314661) (mid:=1393324803) (hi:=1393335035) (u:=10142) (v:=10232) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254525440=1393319709 :=
  positive_midpoint (a:=32254402560) (b:=32254525440) (c:=32254648320) (lo:=1393314661) (mid:=1393319709) (hi:=1393324803) (u:=5048) (v:=5094) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254771200=1393329943 :=
  positive_midpoint (a:=32254648320) (b:=32254771200) (c:=32254894080) (lo:=1393324803) (mid:=1393329943) (hi:=1393335035) (u:=5140) (v:=5092) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255139840=1393345215 :=
  positive_midpoint (a:=32254894080) (b:=32255139840) (c:=32255262720) (lo:=1393335035) (mid:=1393345215) (hi:=1393350280) (u:=10180) (v:=5065) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255016960=1393340150 :=
  positive_midpoint (a:=32254894080) (b:=32255016960) (c:=32255139840) (lo:=1393335035) (mid:=1393340150) (hi:=1393345215) (u:=5115) (v:=5065) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255255188=1393349988 :=
  positive_midpoint (a:=32255139840) (b:=32255255188) (c:=32255262720) (lo:=1393345215) (mid:=1393349988) (hi:=1393350280) (u:=4773) (v:=292) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255754240=1393370693 :=
  positive_midpoint (a:=32255262720) (b:=32255754240) (c:=32256087531) (lo:=1393350280) (mid:=1393370693) (hi:=1393384534) (u:=20413) (v:=13841) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255508480=1393360518 :=
  positive_midpoint (a:=32255262720) (b:=32255508480) (c:=32255754240) (lo:=1393350280) (mid:=1393360518) (hi:=1393370693) (u:=10238) (v:=10175) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255385600=1393355389 :=
  positive_midpoint (a:=32255262720) (b:=32255385600) (c:=32255508480) (lo:=1393350280) (mid:=1393355389) (hi:=1393360518) (u:=5109) (v:=5129) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255631360=1393365609 :=
  positive_midpoint (a:=32255508480) (b:=32255631360) (c:=32255754240) (lo:=1393360518) (mid:=1393365609) (hi:=1393370693) (u:=5091) (v:=5084) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255879441=1393375963 :=
  positive_midpoint (a:=32255754240) (b:=32255879441) (c:=32256087531) (lo:=1393370693) (mid:=1393375963) (hi:=1393384534) (u:=5270) (v:=8571) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32255877120=1393375865 :=
  positive_midpoint (a:=32255754240) (b:=32255877120) (c:=32255879441) (lo:=1393370693) (mid:=1393375865) (hi:=1393375963) (u:=5172) (v:=98) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256000000=1393380936 :=
  positive_midpoint (a:=32255879441) (b:=32256000000) (c:=32256087531) (lo:=1393375963) (mid:=1393380936) (hi:=1393384534) (u:=4973) (v:=3598) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256983040=1393421526 :=
  positive_midpoint (a:=32256087531) (b:=32256983040) (c:=32257966080) (lo:=1393384534) (mid:=1393421526) (hi:=1393462103) (u:=36992) (v:=40577) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256491520=1393401322 :=
  positive_midpoint (a:=32256087531) (b:=32256491520) (c:=32256983040) (lo:=1393384534) (mid:=1393401322) (hi:=1393421526) (u:=16788) (v:=20204) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256245760=1393391075 :=
  positive_midpoint (a:=32256087531) (b:=32256245760) (c:=32256491520) (lo:=1393384534) (mid:=1393391075) (hi:=1393401322) (u:=6541) (v:=10247) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256122880=1393385980 :=
  positive_midpoint (a:=32256087531) (b:=32256122880) (c:=32256245760) (lo:=1393384534) (mid:=1393385980) (hi:=1393391075) (u:=1446) (v:=5095) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256368640=1393396278 :=
  positive_midpoint (a:=32256245760) (b:=32256368640) (c:=32256491520) (lo:=1393391075) (mid:=1393396278) (hi:=1393401322) (u:=5203) (v:=5044) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256737280=1393411460 :=
  positive_midpoint (a:=32256491520) (b:=32256737280) (c:=32256983040) (lo:=1393401322) (mid:=1393411460) (hi:=1393421526) (u:=10138) (v:=10066) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256614400=1393406394 :=
  positive_midpoint (a:=32256491520) (b:=32256614400) (c:=32256737280) (lo:=1393401322) (mid:=1393406394) (hi:=1393411460) (u:=5072) (v:=5066) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32256860160=1393416533 :=
  positive_midpoint (a:=32256737280) (b:=32256860160) (c:=32256983040) (lo:=1393411460) (mid:=1393416533) (hi:=1393421526) (u:=5073) (v:=4993) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257474560=1393441810 :=
  positive_midpoint (a:=32256983040) (b:=32257474560) (c:=32257966080) (lo:=1393421526) (mid:=1393441810) (hi:=1393462103) (u:=20284) (v:=20293) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257228800=1393431588 :=
  positive_midpoint (a:=32256983040) (b:=32257228800) (c:=32257474560) (lo:=1393421526) (mid:=1393431588) (hi:=1393441810) (u:=10062) (v:=10222) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257105920=1393426552 :=
  positive_midpoint (a:=32256983040) (b:=32257105920) (c:=32257228800) (lo:=1393421526) (mid:=1393426552) (hi:=1393431588) (u:=5026) (v:=5036) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257351680=1393436642 :=
  positive_midpoint (a:=32257228800) (b:=32257351680) (c:=32257474560) (lo:=1393431588) (mid:=1393436642) (hi:=1393441810) (u:=5054) (v:=5168) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257720320=1393451914 :=
  positive_midpoint (a:=32257474560) (b:=32257720320) (c:=32257966080) (lo:=1393441810) (mid:=1393451914) (hi:=1393462103) (u:=10104) (v:=10189) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257597440=1393446883 :=
  positive_midpoint (a:=32257474560) (b:=32257597440) (c:=32257720320) (lo:=1393441810) (mid:=1393446883) (hi:=1393451914) (u:=5073) (v:=5031) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32257843200=1393457048 :=
  positive_midpoint (a:=32257720320) (b:=32257843200) (c:=32257966080) (lo:=1393451914) (mid:=1393457048) (hi:=1393462103) (u:=5134) (v:=5055) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259809280=1393538303 :=
  positive_midpoint (a:=32257966080) (b:=32259809280) (c:=32261652480) (lo:=1393462103) (mid:=1393538303) (hi:=1393614305) (u:=76200) (v:=76002) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258949120=1393502802 :=
  positive_midpoint (a:=32257966080) (b:=32258949120) (c:=32259809280) (lo:=1393462103) (mid:=1393502802) (hi:=1393538303) (u:=40699) (v:=35501) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258457600=1393482460 :=
  positive_midpoint (a:=32257966080) (b:=32258457600) (c:=32258949120) (lo:=1393462103) (mid:=1393482460) (hi:=1393502802) (u:=20357) (v:=20342) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258211840=1393472312 :=
  positive_midpoint (a:=32257966080) (b:=32258211840) (c:=32258457600) (lo:=1393462103) (mid:=1393472312) (hi:=1393482460) (u:=10209) (v:=10148) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258088960=1393467229 :=
  positive_midpoint (a:=32257966080) (b:=32258088960) (c:=32258211840) (lo:=1393462103) (mid:=1393467229) (hi:=1393472312) (u:=5126) (v:=5083) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258334720=1393477401 :=
  positive_midpoint (a:=32258211840) (b:=32258334720) (c:=32258457600) (lo:=1393472312) (mid:=1393477401) (hi:=1393482460) (u:=5089) (v:=5059) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258703360=1393492648 :=
  positive_midpoint (a:=32258457600) (b:=32258703360) (c:=32258949120) (lo:=1393482460) (mid:=1393492648) (hi:=1393502802) (u:=10188) (v:=10154) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258580480=1393487527 :=
  positive_midpoint (a:=32258457600) (b:=32258580480) (c:=32258703360) (lo:=1393482460) (mid:=1393487527) (hi:=1393492648) (u:=5067) (v:=5121) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32258826240=1393497699 :=
  positive_midpoint (a:=32258703360) (b:=32258826240) (c:=32258949120) (lo:=1393492648) (mid:=1393497699) (hi:=1393502802) (u:=5051) (v:=5103) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259317760=1393517986 :=
  positive_midpoint (a:=32258949120) (b:=32259317760) (c:=32259809280) (lo:=1393502802) (mid:=1393517986) (hi:=1393538303) (u:=15184) (v:=20317) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259194880=1393512975 :=
  positive_midpoint (a:=32258949120) (b:=32259194880) (c:=32259317760) (lo:=1393502802) (mid:=1393512975) (hi:=1393517986) (u:=10173) (v:=5011) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259072000=1393507882 :=
  positive_midpoint (a:=32258949120) (b:=32259072000) (c:=32259194880) (lo:=1393502802) (mid:=1393507882) (hi:=1393512975) (u:=5080) (v:=5093) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259209198=1393513574 :=
  positive_midpoint (a:=32259194880) (b:=32259209198) (c:=32259317760) (lo:=1393512975) (mid:=1393513574) (hi:=1393517986) (u:=599) (v:=4412) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259563520=1393528123 :=
  positive_midpoint (a:=32259317760) (b:=32259563520) (c:=32259809280) (lo:=1393517986) (mid:=1393528123) (hi:=1393538303) (u:=10137) (v:=10180) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259440640=1393523036 :=
  positive_midpoint (a:=32259317760) (b:=32259440640) (c:=32259563520) (lo:=1393517986) (mid:=1393523036) (hi:=1393528123) (u:=5050) (v:=5087) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259686400=1393533223 :=
  positive_midpoint (a:=32259563520) (b:=32259686400) (c:=32259809280) (lo:=1393528123) (mid:=1393533223) (hi:=1393538303) (u:=5100) (v:=5080) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260669440=1393573836 :=
  positive_midpoint (a:=32259809280) (b:=32260669440) (c:=32261652480) (lo:=1393538303) (mid:=1393573836) (hi:=1393614305) (u:=35533) (v:=40469) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260300800=1393558710 :=
  positive_midpoint (a:=32259809280) (b:=32260300800) (c:=32260669440) (lo:=1393538303) (mid:=1393558710) (hi:=1393573836) (u:=20407) (v:=15126) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260055040=1393548547 :=
  positive_midpoint (a:=32259809280) (b:=32260055040) (c:=32260300800) (lo:=1393538303) (mid:=1393548547) (hi:=1393558710) (u:=10244) (v:=10163) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32259932160=1393543385 :=
  positive_midpoint (a:=32259809280) (b:=32259932160) (c:=32260055040) (lo:=1393538303) (mid:=1393543385) (hi:=1393548547) (u:=5082) (v:=5162) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260177920=1393553607 :=
  positive_midpoint (a:=32260055040) (b:=32260177920) (c:=32260300800) (lo:=1393548547) (mid:=1393553607) (hi:=1393558710) (u:=5060) (v:=5103) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260458034=1393565182 :=
  positive_midpoint (a:=32260300800) (b:=32260458034) (c:=32260669440) (lo:=1393558710) (mid:=1393565182) (hi:=1393573836) (u:=6472) (v:=8654) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260423680=1393563760 :=
  positive_midpoint (a:=32260300800) (b:=32260423680) (c:=32260458034) (lo:=1393558710) (mid:=1393563760) (hi:=1393565182) (u:=5050) (v:=1422) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260546560=1393568773 :=
  positive_midpoint (a:=32260458034) (b:=32260546560) (c:=32260669440) (lo:=1393565182) (mid:=1393568773) (hi:=1393573836) (u:=3591) (v:=5063) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261160960=1393594006 :=
  positive_midpoint (a:=32260669440) (b:=32261160960) (c:=32261652480) (lo:=1393573836) (mid:=1393594006) (hi:=1393614305) (u:=20170) (v:=20299) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260915200=1393583983 :=
  positive_midpoint (a:=32260669440) (b:=32260915200) (c:=32261160960) (lo:=1393573836) (mid:=1393583983) (hi:=1393594006) (u:=10147) (v:=10023) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32260792320=1393578951 :=
  positive_midpoint (a:=32260669440) (b:=32260792320) (c:=32260915200) (lo:=1393573836) (mid:=1393578951) (hi:=1393583983) (u:=5115) (v:=5032) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261038080=1393589019 :=
  positive_midpoint (a:=32260915200) (b:=32261038080) (c:=32261160960) (lo:=1393583983) (mid:=1393589019) (hi:=1393594006) (u:=5036) (v:=4987) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261406720=1393604120 :=
  positive_midpoint (a:=32261160960) (b:=32261406720) (c:=32261652480) (lo:=1393594006) (mid:=1393604120) (hi:=1393614305) (u:=10114) (v:=10185) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261283840=1393599093 :=
  positive_midpoint (a:=32261160960) (b:=32261283840) (c:=32261406720) (lo:=1393594006) (mid:=1393599093) (hi:=1393604120) (u:=5087) (v:=5027) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261529600=1393609223 :=
  positive_midpoint (a:=32261406720) (b:=32261529600) (c:=32261652480) (lo:=1393604120) (mid:=1393609223) (hi:=1393614305) (u:=5103) (v:=5082) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank310027FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32255255187:ℕ).primeCounting=1393349988 := c135 h0 h1
theorem rank310021FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32255879440:ℕ).primeCounting=1393375963 := c142 h0 h1
theorem rank310019FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32256087530:ℕ).primeCounting=1393384534 := c144 h0 h1
theorem rank309989FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32259209197:ℕ).primeCounting=1393513574 := c171 h0 h1
theorem rank309977FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32260458033:ℕ).primeCounting=1393565182 := c182 h0 h1
end ConfirmedCensus32239902720To32743219200
