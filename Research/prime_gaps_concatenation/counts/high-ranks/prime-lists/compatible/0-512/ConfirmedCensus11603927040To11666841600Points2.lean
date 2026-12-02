module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11603927040To11666841600Boundaries
import ConfirmedCensus11603927040To11666841600Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11603927040To11666841600
theorem c160 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615723520=524987106 :=
  positive_midpoint (a:=11613757440) (b:=11615723520) (c:=11618058240) (lo:=524902448) (mid:=524987106) (hi:=525087628) (u:=84658) (v:=100522) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614820046=524948081 :=
  positive_midpoint (a:=11613757440) (b:=11614820046) (c:=11615723520) (lo:=524902448) (mid:=524948081) (hi:=524987106) (u:=45633) (v:=39025) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614226499=524922559 :=
  positive_midpoint (a:=11613757440) (b:=11614226499) (c:=11614820046) (lo:=524902448) (mid:=524922559) (hi:=524948081) (u:=20111) (v:=25522) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11613983701=524912157 :=
  positive_midpoint (a:=11613757440) (b:=11613983701) (c:=11614226499) (lo:=524902448) (mid:=524912157) (hi:=524922559) (u:=9709) (v:=10402) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11613880320=524907697 :=
  positive_midpoint (a:=11613757440) (b:=11613880320) (c:=11613983701) (lo:=524902448) (mid:=524907697) (hi:=524912157) (u:=5249) (v:=4460) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11613821842=524905202 :=
  positive_midpoint (a:=11613757440) (b:=11613821842) (c:=11613880320) (lo:=524902448) (mid:=524905202) (hi:=524907697) (u:=2754) (v:=2495) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11613902771=524908703 :=
  positive_midpoint (a:=11613880320) (b:=11613902771) (c:=11613983701) (lo:=524907697) (mid:=524908703) (hi:=524912157) (u:=1006) (v:=3454) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614126080=524918260 :=
  positive_midpoint (a:=11613983701) (b:=11614126080) (c:=11614226499) (lo:=524912157) (mid:=524918260) (hi:=524922559) (u:=6103) (v:=4299) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614003200=524912980 :=
  positive_midpoint (a:=11613983701) (b:=11614003200) (c:=11614126080) (lo:=524912157) (mid:=524912980) (hi:=524918260) (u:=823) (v:=5280) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614145565=524919098 :=
  positive_midpoint (a:=11614126080) (b:=11614145565) (c:=11614226499) (lo:=524918260) (mid:=524919098) (hi:=524922559) (u:=838) (v:=3461) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614494720=524934052 :=
  positive_midpoint (a:=11614226499) (b:=11614494720) (c:=11614820046) (lo:=524922559) (mid:=524934052) (hi:=524948081) (u:=11493) (v:=14029) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614371840=524928886 :=
  positive_midpoint (a:=11614226499) (b:=11614371840) (c:=11614494720) (lo:=524922559) (mid:=524928886) (hi:=524934052) (u:=6327) (v:=5166) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614248960=524923541 :=
  positive_midpoint (a:=11614226499) (b:=11614248960) (c:=11614371840) (lo:=524922559) (mid:=524923541) (hi:=524928886) (u:=982) (v:=5345) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614388369=524929604 :=
  positive_midpoint (a:=11614371840) (b:=11614388369) (c:=11614494720) (lo:=524928886) (mid:=524929604) (hi:=524934052) (u:=718) (v:=4448) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614740480=524944648 :=
  positive_midpoint (a:=11614494720) (b:=11614740480) (c:=11614820046) (lo:=524934052) (mid:=524944648) (hi:=524948081) (u:=10596) (v:=3433) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614617600=524939264 :=
  positive_midpoint (a:=11614494720) (b:=11614617600) (c:=11614740480) (lo:=524934052) (mid:=524939264) (hi:=524944648) (u:=5212) (v:=5384) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614793066=524946872 :=
  positive_midpoint (a:=11614740480) (b:=11614793066) (c:=11614820046) (lo:=524944648) (mid:=524946872) (hi:=524948081) (u:=2224) (v:=1209) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615354880=524971214 :=
  positive_midpoint (a:=11614820046) (b:=11615354880) (c:=11615723520) (lo:=524948081) (mid:=524971214) (hi:=524987106) (u:=23133) (v:=15892) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615109120=524960596 :=
  positive_midpoint (a:=11614820046) (b:=11615109120) (c:=11615354880) (lo:=524948081) (mid:=524960596) (hi:=524971214) (u:=12515) (v:=10618) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614981933=524955044 :=
  positive_midpoint (a:=11614820046) (b:=11614981933) (c:=11615109120) (lo:=524948081) (mid:=524955044) (hi:=524960596) (u:=6963) (v:=5552) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614863360=524949951 :=
  positive_midpoint (a:=11614820046) (b:=11614863360) (c:=11614981933) (lo:=524948081) (mid:=524949951) (hi:=524955044) (u:=1870) (v:=5093) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11614986240=524955230 :=
  positive_midpoint (a:=11614981933) (b:=11614986240) (c:=11615109120) (lo:=524955044) (mid:=524955230) (hi:=524960596) (u:=186) (v:=5366) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615224773=524965603 :=
  positive_midpoint (a:=11615109120) (b:=11615224773) (c:=11615354880) (lo:=524960596) (mid:=524965603) (hi:=524971214) (u:=5007) (v:=5611) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615197790=524964434 :=
  positive_midpoint (a:=11615109120) (b:=11615197790) (c:=11615224773) (lo:=524960596) (mid:=524964434) (hi:=524965603) (u:=3838) (v:=1169) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615232000=524965926 :=
  positive_midpoint (a:=11615224773) (b:=11615232000) (c:=11615354880) (lo:=524965603) (mid:=524965926) (hi:=524971214) (u:=323) (v:=5288) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615477760=524976547 :=
  positive_midpoint (a:=11615354880) (b:=11615477760) (c:=11615723520) (lo:=524971214) (mid:=524976547) (hi:=524987106) (u:=5333) (v:=10559) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615386671=524972596 :=
  positive_midpoint (a:=11615354880) (b:=11615386671) (c:=11615477760) (lo:=524971214) (mid:=524972596) (hi:=524976547) (u:=1382) (v:=3951) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615359688=524971429 :=
  positive_midpoint (a:=11615354880) (b:=11615359688) (c:=11615386671) (lo:=524971214) (mid:=524971429) (hi:=524972596) (u:=215) (v:=1167) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615467622=524976087 :=
  positive_midpoint (a:=11615386671) (b:=11615467622) (c:=11615477760) (lo:=524972596) (mid:=524976087) (hi:=524976547) (u:=3491) (v:=460) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615600640=524981798 :=
  positive_midpoint (a:=11615477760) (b:=11615600640) (c:=11615723520) (lo:=524976547) (mid:=524981798) (hi:=524987106) (u:=5251) (v:=5308) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615521590=524978377 :=
  positive_midpoint (a:=11615477760) (b:=11615521590) (c:=11615600640) (lo:=524976547) (mid:=524978377) (hi:=524981798) (u:=1830) (v:=3421) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615602542=524981883 :=
  positive_midpoint (a:=11615600640) (b:=11615602542) (c:=11615723520) (lo:=524981798) (mid:=524981883) (hi:=524987106) (u:=85) (v:=5223) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616952320=525040069 :=
  positive_midpoint (a:=11615723520) (b:=11616952320) (c:=11618058240) (lo:=524987106) (mid:=525040069) (hi:=525087628) (u:=52963) (v:=47559) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616337920=525013637 :=
  positive_midpoint (a:=11615723520) (b:=11616337920) (c:=11616952320) (lo:=524987106) (mid:=525013637) (hi:=525040069) (u:=26531) (v:=26432) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615969280=524997801 :=
  positive_midpoint (a:=11615723520) (b:=11615969280) (c:=11616337920) (lo:=524987106) (mid:=524997801) (hi:=525013637) (u:=10695) (v:=15836) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615872393=524993582 :=
  positive_midpoint (a:=11615723520) (b:=11615872393) (c:=11615969280) (lo:=524987106) (mid:=524993582) (hi:=524997801) (u:=6476) (v:=4219) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615846400=524992427 :=
  positive_midpoint (a:=11615723520) (b:=11615846400) (c:=11615872393) (lo:=524987106) (mid:=524992427) (hi:=524993582) (u:=5321) (v:=1155) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11615926365=524995927 :=
  positive_midpoint (a:=11615872393) (b:=11615926365) (c:=11615969280) (lo:=524993582) (mid:=524995927) (hi:=524997801) (u:=2345) (v:=1874) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616215040=525008411 :=
  positive_midpoint (a:=11615969280) (b:=11616215040) (c:=11616337920) (lo:=524997801) (mid:=525008411) (hi:=525013637) (u:=10610) (v:=5226) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616092160=525003078 :=
  positive_midpoint (a:=11615969280) (b:=11616092160) (c:=11616215040) (lo:=524997801) (mid:=525003078) (hi:=525008411) (u:=5277) (v:=5333) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616277193=525011017 :=
  positive_midpoint (a:=11616215040) (b:=11616277193) (c:=11616337920) (lo:=525008411) (mid:=525011017) (hi:=525013637) (u:=2606) (v:=2620) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616706560=525029449 :=
  positive_midpoint (a:=11616337920) (b:=11616706560) (c:=11616952320) (lo:=525013637) (mid:=525029449) (hi:=525040069) (u:=15812) (v:=10620) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616520086=525021416 :=
  positive_midpoint (a:=11616337920) (b:=11616520086) (c:=11616706560) (lo:=525013637) (mid:=525021416) (hi:=525029449) (u:=7779) (v:=8033) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616460800=525018900 :=
  positive_midpoint (a:=11616337920) (b:=11616460800) (c:=11616520086) (lo:=525013637) (mid:=525018900) (hi:=525021416) (u:=5263) (v:=2516) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616583680=525024201 :=
  positive_midpoint (a:=11616520086) (b:=11616583680) (c:=11616706560) (lo:=525021416) (mid:=525024201) (hi:=525029449) (u:=2785) (v:=5248) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616843960=525035373 :=
  positive_midpoint (a:=11616706560) (b:=11616843960) (c:=11616952320) (lo:=525029449) (mid:=525035373) (hi:=525040069) (u:=5924) (v:=4696) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616829440=525034750 :=
  positive_midpoint (a:=11616706560) (b:=11616829440) (c:=11616843960) (lo:=525029449) (mid:=525034750) (hi:=525035373) (u:=5301) (v:=623) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616924931=525038865 :=
  positive_midpoint (a:=11616843960) (b:=11616924931) (c:=11616952320) (lo:=525035373) (mid:=525038865) (hi:=525040069) (u:=3492) (v:=1204) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617443840=525061306 :=
  positive_midpoint (a:=11616952320) (b:=11617443840) (c:=11618058240) (lo:=525040069) (mid:=525061306) (hi:=525087628) (u:=21237) (v:=26322) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617221835=525051710 :=
  positive_midpoint (a:=11616952320) (b:=11617221835) (c:=11617443840) (lo:=525040069) (mid:=525051710) (hi:=525061306) (u:=11641) (v:=9596) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617075200=525045350 :=
  positive_midpoint (a:=11616952320) (b:=11617075200) (c:=11617221835) (lo:=525040069) (mid:=525045350) (hi:=525051710) (u:=5281) (v:=6360) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11616978912=525041183 :=
  positive_midpoint (a:=11616952320) (b:=11616978912) (c:=11617075200) (lo:=525040069) (mid:=525041183) (hi:=525045350) (u:=1114) (v:=4167) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617198080=525050682 :=
  positive_midpoint (a:=11617075200) (b:=11617198080) (c:=11617221835) (lo:=525045350) (mid:=525050682) (hi:=525051710) (u:=5332) (v:=1028) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617320960=525055997 :=
  positive_midpoint (a:=11617221835) (b:=11617320960) (c:=11617443840) (lo:=525051710) (mid:=525055997) (hi:=525061306) (u:=4287) (v:=5309) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617248827=525052862 :=
  positive_midpoint (a:=11617221835) (b:=11617248827) (c:=11617320960) (lo:=525051710) (mid:=525052862) (hi:=525055997) (u:=1152) (v:=3135) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617383789=525058680 :=
  positive_midpoint (a:=11617320960) (b:=11617383789) (c:=11617443840) (lo:=525055997) (mid:=525058680) (hi:=525061306) (u:=2683) (v:=2626) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617734705=525073849 :=
  positive_midpoint (a:=11617443840) (b:=11617734705) (c:=11618058240) (lo:=525061306) (mid:=525073849) (hi:=525087628) (u:=12543) (v:=13779) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617653722=525070305 :=
  positive_midpoint (a:=11617443840) (b:=11617653722) (c:=11617734705) (lo:=525061306) (mid:=525070305) (hi:=525073849) (u:=8999) (v:=3544) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617566720=525066553 :=
  positive_midpoint (a:=11617443840) (b:=11617566720) (c:=11617653722) (lo:=525061306) (mid:=525066553) (hi:=525070305) (u:=5247) (v:=3752) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617689600=525071900 :=
  positive_midpoint (a:=11617653722) (b:=11617689600) (c:=11617734705) (lo:=525070305) (mid:=525071900) (hi:=525073849) (u:=1595) (v:=1949) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617815689=525077296 :=
  positive_midpoint (a:=11617734705) (b:=11617815689) (c:=11618058240) (lo:=525073849) (mid:=525077296) (hi:=525087628) (u:=3447) (v:=10332) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617812480=525077170 :=
  positive_midpoint (a:=11617734705) (b:=11617812480) (c:=11617815689) (lo:=525073849) (mid:=525077170) (hi:=525077296) (u:=3321) (v:=126) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11617935360=525082382 :=
  positive_midpoint (a:=11617815689) (b:=11617935360) (c:=11618058240) (lo:=525077296) (mid:=525082382) (hi:=525087628) (u:=5086) (v:=5246) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank861043FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11613821841:ℕ).primeCounting=524905202 := c129 h0 h1
theorem rank861037FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11613902770:ℕ).primeCounting=524908703 := c131 h0 h1
theorem rank861031FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11613983700:ℕ).primeCounting=524912157 := c132 h0 h1
theorem rank861019FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614145564:ℕ).primeCounting=524919098 := c135 h0 h1
theorem rank861013FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614226498:ℕ).primeCounting=524922559 := c136 h0 h1
theorem rank861001FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614388368:ℕ).primeCounting=524929604 := c139 h0 h1
theorem rank860971FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614793065:ℕ).primeCounting=524946872 := c143 h0 h1
theorem rank860969FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614820045:ℕ).primeCounting=524948081 := c144 h0 h1
theorem rank860957FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11614981932:ℕ).primeCounting=524955044 := c146 h0 h1
theorem rank860941FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615197789:ℕ).primeCounting=524964434 := c149 h0 h1
theorem rank860939FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615224772:ℕ).primeCounting=524965603 := c150 h0 h1
theorem rank860929FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615359687:ℕ).primeCounting=524971429 := c153 h0 h1
theorem rank860927FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615386670:ℕ).primeCounting=524972596 := c154 h0 h1
theorem rank860921FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615467621:ℕ).primeCounting=524976087 := c155 h0 h1
theorem rank860917FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615521589:ℕ).primeCounting=524978377 := c157 h0 h1
theorem rank860911FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615602541:ℕ).primeCounting=524981883 := c159 h0 h1
theorem rank860891FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615872392:ℕ).primeCounting=524993582 := c162 h0 h1
theorem rank860887FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11615926364:ℕ).primeCounting=524995927 := c163 h0 h1
theorem rank860861FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11616277192:ℕ).primeCounting=525011017 := c167 h0 h1
theorem rank860843FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11616520085:ℕ).primeCounting=525021416 := c170 h0 h1
theorem rank860819FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11616843959:ℕ).primeCounting=525035373 := c174 h0 h1
theorem rank860813FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11616924930:ℕ).primeCounting=525038865 := c175 h0 h1
theorem rank860809FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11616978911:ℕ).primeCounting=525041183 := c177 h0 h1
theorem rank860791FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617221834:ℕ).primeCounting=525051710 := c180 h0 h1
theorem rank860789FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617248826:ℕ).primeCounting=525052862 := c181 h0 h1
theorem rank860779FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617383788:ℕ).primeCounting=525058680 := c183 h0 h1
theorem rank860759FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617653721:ℕ).primeCounting=525070305 := c186 h0 h1
theorem rank860753FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617734704:ℕ).primeCounting=525073849 := c188 h0 h1
theorem rank860747FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11617815688:ℕ).primeCounting=525077296 := c190 h0 h1
end ConfirmedCensus11603927040To11666841600
