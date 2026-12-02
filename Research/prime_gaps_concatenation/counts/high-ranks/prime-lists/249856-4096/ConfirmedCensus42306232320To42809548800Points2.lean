module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42306232320To42809548800Boundaries
import ConfirmedCensus42306232320To42809548800Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42306232320To42809548800
theorem c160 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325032960=1807085108 :=
  positive_midpoint (a:=42321223680) (b:=42325032960) (c:=42328842240) (lo:=1806929161) (mid:=1807085108) (hi:=1807240914) (u:=155947) (v:=155806) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323066880=1807004558 :=
  positive_midpoint (a:=42321223680) (b:=42323066880) (c:=42325032960) (lo:=1806929161) (mid:=1807004558) (hi:=1807085108) (u:=75397) (v:=80550) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322083840=1806964164 :=
  positive_midpoint (a:=42321223680) (b:=42322083840) (c:=42323066880) (lo:=1806929161) (mid:=1806964164) (hi:=1807004558) (u:=35003) (v:=40394) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321592320=1806944117 :=
  positive_midpoint (a:=42321223680) (b:=42321592320) (c:=42322083840) (lo:=1806929161) (mid:=1806944117) (hi:=1806964164) (u:=14956) (v:=20047) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321414213=1806936935 :=
  positive_midpoint (a:=42321223680) (b:=42321414213) (c:=42321592320) (lo:=1806929161) (mid:=1806936935) (hi:=1806944117) (u:=7774) (v:=7182) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321346560=1806934156 :=
  positive_midpoint (a:=42321223680) (b:=42321346560) (c:=42321414213) (lo:=1806929161) (mid:=1806934156) (hi:=1806936935) (u:=4995) (v:=2779) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321469440=1806939158 :=
  positive_midpoint (a:=42321414213) (b:=42321469440) (c:=42321592320) (lo:=1806936935) (mid:=1806939158) (hi:=1806944117) (u:=2223) (v:=4959) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321838080=1806954129 :=
  positive_midpoint (a:=42321592320) (b:=42321838080) (c:=42322083840) (lo:=1806944117) (mid:=1806954129) (hi:=1806964164) (u:=10012) (v:=10035) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321715200=1806949075 :=
  positive_midpoint (a:=42321592320) (b:=42321715200) (c:=42321838080) (lo:=1806944117) (mid:=1806949075) (hi:=1806954129) (u:=4958) (v:=5054) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321960960=1806959106 :=
  positive_midpoint (a:=42321838080) (b:=42321960960) (c:=42322083840) (lo:=1806954129) (mid:=1806959106) (hi:=1806964164) (u:=4977) (v:=5058) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322575360=1806984364 :=
  positive_midpoint (a:=42322083840) (b:=42322575360) (c:=42323066880) (lo:=1806964164) (mid:=1806984364) (hi:=1807004558) (u:=20200) (v:=20194) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322329600=1806974274 :=
  positive_midpoint (a:=42322083840) (b:=42322329600) (c:=42322575360) (lo:=1806964164) (mid:=1806974274) (hi:=1806984364) (u:=10110) (v:=10090) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322206720=1806969222 :=
  positive_midpoint (a:=42322083840) (b:=42322206720) (c:=42322329600) (lo:=1806964164) (mid:=1806969222) (hi:=1806974274) (u:=5058) (v:=5052) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322452480=1806979317 :=
  positive_midpoint (a:=42322329600) (b:=42322452480) (c:=42322575360) (lo:=1806974274) (mid:=1806979317) (hi:=1806984364) (u:=5043) (v:=5047) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322821120=1806994472 :=
  positive_midpoint (a:=42322575360) (b:=42322821120) (c:=42323066880) (lo:=1806984364) (mid:=1806994472) (hi:=1807004558) (u:=10108) (v:=10086) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322698240=1806989440 :=
  positive_midpoint (a:=42322575360) (b:=42322698240) (c:=42322821120) (lo:=1806984364) (mid:=1806989440) (hi:=1806994472) (u:=5076) (v:=5032) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42322944000=1806999511 :=
  positive_midpoint (a:=42322821120) (b:=42322944000) (c:=42323066880) (lo:=1806994472) (mid:=1806999511) (hi:=1807004558) (u:=5039) (v:=5047) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324049920=1807044819 :=
  positive_midpoint (a:=42323066880) (b:=42324049920) (c:=42325032960) (lo:=1807004558) (mid:=1807044819) (hi:=1807085108) (u:=40261) (v:=40289) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323558400=1807024727 :=
  positive_midpoint (a:=42323066880) (b:=42323558400) (c:=42324049920) (lo:=1807004558) (mid:=1807024727) (hi:=1807044819) (u:=20169) (v:=20092) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323312640=1807014624 :=
  positive_midpoint (a:=42323066880) (b:=42323312640) (c:=42323558400) (lo:=1807004558) (mid:=1807014624) (hi:=1807024727) (u:=10066) (v:=10103) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323189760=1807009590 :=
  positive_midpoint (a:=42323066880) (b:=42323189760) (c:=42323312640) (lo:=1807004558) (mid:=1807009590) (hi:=1807014624) (u:=5032) (v:=5034) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323435520=1807019690 :=
  positive_midpoint (a:=42323312640) (b:=42323435520) (c:=42323558400) (lo:=1807014624) (mid:=1807019690) (hi:=1807024727) (u:=5066) (v:=5037) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323804160=1807034792 :=
  positive_midpoint (a:=42323558400) (b:=42323804160) (c:=42324049920) (lo:=1807024727) (mid:=1807034792) (hi:=1807044819) (u:=10065) (v:=10027) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323681280=1807029813 :=
  positive_midpoint (a:=42323558400) (b:=42323681280) (c:=42323804160) (lo:=1807024727) (mid:=1807029813) (hi:=1807034792) (u:=5086) (v:=4979) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42323927040=1807039766 :=
  positive_midpoint (a:=42323804160) (b:=42323927040) (c:=42324049920) (lo:=1807034792) (mid:=1807039766) (hi:=1807044819) (u:=4974) (v:=5053) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324541440=1807065019 :=
  positive_midpoint (a:=42324049920) (b:=42324541440) (c:=42325032960) (lo:=1807044819) (mid:=1807065019) (hi:=1807085108) (u:=20200) (v:=20089) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324295680=1807054897 :=
  positive_midpoint (a:=42324049920) (b:=42324295680) (c:=42324541440) (lo:=1807044819) (mid:=1807054897) (hi:=1807065019) (u:=10078) (v:=10122) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324172800=1807049899 :=
  positive_midpoint (a:=42324049920) (b:=42324172800) (c:=42324295680) (lo:=1807044819) (mid:=1807049899) (hi:=1807054897) (u:=5080) (v:=4998) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324418560=1807059993 :=
  positive_midpoint (a:=42324295680) (b:=42324418560) (c:=42324541440) (lo:=1807054897) (mid:=1807059993) (hi:=1807065019) (u:=5096) (v:=5026) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324787200=1807075041 :=
  positive_midpoint (a:=42324541440) (b:=42324787200) (c:=42325032960) (lo:=1807065019) (mid:=1807075041) (hi:=1807085108) (u:=10022) (v:=10067) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324664320=1807070076 :=
  positive_midpoint (a:=42324541440) (b:=42324664320) (c:=42324787200) (lo:=1807065019) (mid:=1807070076) (hi:=1807075041) (u:=5057) (v:=4965) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42324910080=1807080085 :=
  positive_midpoint (a:=42324787200) (b:=42324910080) (c:=42325032960) (lo:=1807075041) (mid:=1807080085) (hi:=1807085108) (u:=5044) (v:=5023) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326876160=1807160569 :=
  positive_midpoint (a:=42325032960) (b:=42326876160) (c:=42328842240) (lo:=1807085108) (mid:=1807160569) (hi:=1807240914) (u:=75461) (v:=80345) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326016000=1807125152 :=
  positive_midpoint (a:=42325032960) (b:=42326016000) (c:=42326876160) (lo:=1807085108) (mid:=1807125152) (hi:=1807160569) (u:=40044) (v:=35417) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325524480=1807105115 :=
  positive_midpoint (a:=42325032960) (b:=42325524480) (c:=42326016000) (lo:=1807085108) (mid:=1807105115) (hi:=1807125152) (u:=20007) (v:=20037) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325278720=1807095123 :=
  positive_midpoint (a:=42325032960) (b:=42325278720) (c:=42325524480) (lo:=1807085108) (mid:=1807095123) (hi:=1807105115) (u:=10015) (v:=9992) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325155840=1807090103 :=
  positive_midpoint (a:=42325032960) (b:=42325155840) (c:=42325278720) (lo:=1807085108) (mid:=1807090103) (hi:=1807095123) (u:=4995) (v:=5020) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325401600=1807100109 :=
  positive_midpoint (a:=42325278720) (b:=42325401600) (c:=42325524480) (lo:=1807095123) (mid:=1807100109) (hi:=1807105115) (u:=4986) (v:=5006) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325770240=1807115118 :=
  positive_midpoint (a:=42325524480) (b:=42325770240) (c:=42326016000) (lo:=1807105115) (mid:=1807115118) (hi:=1807125152) (u:=10003) (v:=10034) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325647360=1807110125 :=
  positive_midpoint (a:=42325524480) (b:=42325647360) (c:=42325770240) (lo:=1807105115) (mid:=1807110125) (hi:=1807115118) (u:=5010) (v:=4993) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42325893120=1807120128 :=
  positive_midpoint (a:=42325770240) (b:=42325893120) (c:=42326016000) (lo:=1807115118) (mid:=1807120128) (hi:=1807125152) (u:=5010) (v:=5024) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326384640=1807140407 :=
  positive_midpoint (a:=42326016000) (b:=42326384640) (c:=42326876160) (lo:=1807125152) (mid:=1807140407) (hi:=1807160569) (u:=15255) (v:=20162) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326138880=1807130260 :=
  positive_midpoint (a:=42326016000) (b:=42326138880) (c:=42326384640) (lo:=1807125152) (mid:=1807130260) (hi:=1807140407) (u:=5108) (v:=10147) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326071591=1807127473 :=
  positive_midpoint (a:=42326016000) (b:=42326071591) (c:=42326138880) (lo:=1807125152) (mid:=1807127473) (hi:=1807130260) (u:=2321) (v:=2787) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326261760=1807135318 :=
  positive_midpoint (a:=42326138880) (b:=42326261760) (c:=42326384640) (lo:=1807130260) (mid:=1807135318) (hi:=1807140407) (u:=5058) (v:=5089) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326630400=1807150474 :=
  positive_midpoint (a:=42326384640) (b:=42326630400) (c:=42326876160) (lo:=1807140407) (mid:=1807150474) (hi:=1807160569) (u:=10067) (v:=10095) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326507520=1807145418 :=
  positive_midpoint (a:=42326384640) (b:=42326507520) (c:=42326630400) (lo:=1807140407) (mid:=1807145418) (hi:=1807150474) (u:=5011) (v:=5056) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326753280=1807155534 :=
  positive_midpoint (a:=42326630400) (b:=42326753280) (c:=42326876160) (lo:=1807150474) (mid:=1807155534) (hi:=1807160569) (u:=5060) (v:=5035) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327859200=1807200685 :=
  positive_midpoint (a:=42326876160) (b:=42327859200) (c:=42328842240) (lo:=1807160569) (mid:=1807200685) (hi:=1807240914) (u:=40116) (v:=40229) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327367680=1807180617 :=
  positive_midpoint (a:=42326876160) (b:=42327367680) (c:=42327859200) (lo:=1807160569) (mid:=1807180617) (hi:=1807200685) (u:=20048) (v:=20068) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327121920=1807170691 :=
  positive_midpoint (a:=42326876160) (b:=42327121920) (c:=42327367680) (lo:=1807160569) (mid:=1807170691) (hi:=1807180617) (u:=10122) (v:=9926) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42326999040=1807165640 :=
  positive_midpoint (a:=42326876160) (b:=42326999040) (c:=42327121920) (lo:=1807160569) (mid:=1807165640) (hi:=1807170691) (u:=5071) (v:=5051) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327244800=1807175662 :=
  positive_midpoint (a:=42327121920) (b:=42327244800) (c:=42327367680) (lo:=1807170691) (mid:=1807175662) (hi:=1807180617) (u:=4971) (v:=4955) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327613440=1807190589 :=
  positive_midpoint (a:=42327367680) (b:=42327613440) (c:=42327859200) (lo:=1807180617) (mid:=1807190589) (hi:=1807200685) (u:=9972) (v:=10096) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327490560=1807185555 :=
  positive_midpoint (a:=42327367680) (b:=42327490560) (c:=42327613440) (lo:=1807180617) (mid:=1807185555) (hi:=1807190589) (u:=4938) (v:=5034) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327736320=1807195663 :=
  positive_midpoint (a:=42327613440) (b:=42327736320) (c:=42327859200) (lo:=1807190589) (mid:=1807195663) (hi:=1807200685) (u:=5074) (v:=5022) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328350720=1807220857 :=
  positive_midpoint (a:=42327859200) (b:=42328350720) (c:=42328842240) (lo:=1807200685) (mid:=1807220857) (hi:=1807240914) (u:=20172) (v:=20057) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328104960=1807210709 :=
  positive_midpoint (a:=42327859200) (b:=42328104960) (c:=42328350720) (lo:=1807200685) (mid:=1807210709) (hi:=1807220857) (u:=10024) (v:=10148) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42327982080=1807205626 :=
  positive_midpoint (a:=42327859200) (b:=42327982080) (c:=42328104960) (lo:=1807200685) (mid:=1807205626) (hi:=1807210709) (u:=4941) (v:=5083) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328227840=1807215775 :=
  positive_midpoint (a:=42328104960) (b:=42328227840) (c:=42328350720) (lo:=1807210709) (mid:=1807215775) (hi:=1807220857) (u:=5066) (v:=5082) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328596480=1807230896 :=
  positive_midpoint (a:=42328350720) (b:=42328596480) (c:=42328842240) (lo:=1807220857) (mid:=1807230896) (hi:=1807240914) (u:=10039) (v:=10018) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328473600=1807225910 :=
  positive_midpoint (a:=42328350720) (b:=42328473600) (c:=42328596480) (lo:=1807220857) (mid:=1807225910) (hi:=1807230896) (u:=5053) (v:=4986) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328719360=1807235984 :=
  positive_midpoint (a:=42328596480) (b:=42328719360) (c:=42328842240) (lo:=1807230896) (mid:=1807235984) (hi:=1807240914) (u:=5088) (v:=4930) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank236287FromCounts (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : (42321414212:ℕ).primeCounting=1806936935 := c130 h0 h1
theorem rank236261FromCounts (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : (42326071590:ℕ).primeCounting=1807127473 := c169 h0 h1
end ConfirmedCensus42306232320To42809548800
