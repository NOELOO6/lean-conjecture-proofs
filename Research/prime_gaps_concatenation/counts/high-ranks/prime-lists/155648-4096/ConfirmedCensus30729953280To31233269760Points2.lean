module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c160 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748016640=1330999534 :=
  positive_midpoint (a:=30744453120) (b:=30748016640) (c:=30751457280) (lo:=1330851843) (mid:=1330999534) (hi:=1331141761) (u:=147691) (v:=142227) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746296320=1330928332 :=
  positive_midpoint (a:=30744453120) (b:=30746296320) (c:=30748016640) (lo:=1330851843) (mid:=1330928332) (hi:=1330999534) (u:=76489) (v:=71202) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745436160=1330892726 :=
  positive_midpoint (a:=30744453120) (b:=30745436160) (c:=30746296320) (lo:=1330851843) (mid:=1330892726) (hi:=1330928332) (u:=40883) (v:=35606) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744944640=1330872271 :=
  positive_midpoint (a:=30744453120) (b:=30744944640) (c:=30745436160) (lo:=1330851843) (mid:=1330872271) (hi:=1330892726) (u:=20428) (v:=20455) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744698880=1330861996 :=
  positive_midpoint (a:=30744453120) (b:=30744698880) (c:=30744944640) (lo:=1330851843) (mid:=1330861996) (hi:=1330872271) (u:=10153) (v:=10275) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744576000=1330856920 :=
  positive_midpoint (a:=30744453120) (b:=30744576000) (c:=30744698880) (lo:=1330851843) (mid:=1330856920) (hi:=1330861996) (u:=5077) (v:=5076) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744821760=1330867159 :=
  positive_midpoint (a:=30744698880) (b:=30744821760) (c:=30744944640) (lo:=1330861996) (mid:=1330867159) (hi:=1330872271) (u:=5163) (v:=5112) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745190400=1330882410 :=
  positive_midpoint (a:=30744944640) (b:=30745190400) (c:=30745436160) (lo:=1330872271) (mid:=1330882410) (hi:=1330892726) (u:=10139) (v:=10316) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745067520=1330877299 :=
  positive_midpoint (a:=30744944640) (b:=30745067520) (c:=30745190400) (lo:=1330872271) (mid:=1330877299) (hi:=1330882410) (u:=5028) (v:=5111) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745313280=1330887535 :=
  positive_midpoint (a:=30745190400) (b:=30745313280) (c:=30745436160) (lo:=1330882410) (mid:=1330887535) (hi:=1330892726) (u:=5125) (v:=5191) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745804800=1330907962 :=
  positive_midpoint (a:=30745436160) (b:=30745804800) (c:=30746296320) (lo:=1330892726) (mid:=1330907962) (hi:=1330928332) (u:=15236) (v:=20370) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745674853=1330902625 :=
  positive_midpoint (a:=30745436160) (b:=30745674853) (c:=30745804800) (lo:=1330892726) (mid:=1330902625) (hi:=1330907962) (u:=9899) (v:=5337) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745559040=1330897790 :=
  positive_midpoint (a:=30745436160) (b:=30745559040) (c:=30745674853) (lo:=1330892726) (mid:=1330897790) (hi:=1330902625) (u:=5064) (v:=4835) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745681920=1330902916 :=
  positive_midpoint (a:=30745674853) (b:=30745681920) (c:=30745804800) (lo:=1330902625) (mid:=1330902916) (hi:=1330907962) (u:=291) (v:=5046) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746050560=1330918014 :=
  positive_midpoint (a:=30745804800) (b:=30746050560) (c:=30746296320) (lo:=1330907962) (mid:=1330918014) (hi:=1330928332) (u:=10052) (v:=10318) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30745927680=1330912958 :=
  positive_midpoint (a:=30745804800) (b:=30745927680) (c:=30746050560) (lo:=1330907962) (mid:=1330912958) (hi:=1330918014) (u:=4996) (v:=5056) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746173440=1330923170 :=
  positive_midpoint (a:=30746050560) (b:=30746173440) (c:=30746296320) (lo:=1330918014) (mid:=1330923170) (hi:=1330928332) (u:=5156) (v:=5162) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747279360=1330968847 :=
  positive_midpoint (a:=30746296320) (b:=30747279360) (c:=30748016640) (lo:=1330928332) (mid:=1330968847) (hi:=1330999534) (u:=40515) (v:=30687) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746787840=1330948741 :=
  positive_midpoint (a:=30746296320) (b:=30746787840) (c:=30747279360) (lo:=1330928332) (mid:=1330948741) (hi:=1330968847) (u:=20409) (v:=20106) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746542080=1330938555 :=
  positive_midpoint (a:=30746296320) (b:=30746542080) (c:=30746787840) (lo:=1330928332) (mid:=1330938555) (hi:=1330948741) (u:=10223) (v:=10186) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746419200=1330933457 :=
  positive_midpoint (a:=30746296320) (b:=30746419200) (c:=30746542080) (lo:=1330928332) (mid:=1330933457) (hi:=1330938555) (u:=5125) (v:=5098) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746664960=1330943625 :=
  positive_midpoint (a:=30746542080) (b:=30746664960) (c:=30746787840) (lo:=1330938555) (mid:=1330943625) (hi:=1330948741) (u:=5070) (v:=5116) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747033600=1330958849 :=
  positive_midpoint (a:=30746787840) (b:=30747033600) (c:=30747279360) (lo:=1330948741) (mid:=1330958849) (hi:=1330968847) (u:=10108) (v:=9998) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30746910720=1330953784 :=
  positive_midpoint (a:=30746787840) (b:=30746910720) (c:=30747033600) (lo:=1330948741) (mid:=1330953784) (hi:=1330958849) (u:=5043) (v:=5065) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747156480=1330963872 :=
  positive_midpoint (a:=30747033600) (b:=30747156480) (c:=30747279360) (lo:=1330958849) (mid:=1330963872) (hi:=1330968847) (u:=5023) (v:=4975) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747565562=1330980805 :=
  positive_midpoint (a:=30747279360) (b:=30747565562) (c:=30748016640) (lo:=1330968847) (mid:=1330980805) (hi:=1330999534) (u:=11958) (v:=18729) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747402240=1330973928 :=
  positive_midpoint (a:=30747279360) (b:=30747402240) (c:=30747565562) (lo:=1330968847) (mid:=1330973928) (hi:=1330980805) (u:=5081) (v:=6877) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747376481=1330972852 :=
  positive_midpoint (a:=30747279360) (b:=30747376481) (c:=30747402240) (lo:=1330968847) (mid:=1330972852) (hi:=1330973928) (u:=4005) (v:=1076) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747525120=1330979097 :=
  positive_midpoint (a:=30747402240) (b:=30747525120) (c:=30747565562) (lo:=1330973928) (mid:=1330979097) (hi:=1330980805) (u:=5169) (v:=1708) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747770880=1330989324 :=
  positive_midpoint (a:=30747565562) (b:=30747770880) (c:=30748016640) (lo:=1330980805) (mid:=1330989324) (hi:=1330999534) (u:=8519) (v:=10210) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747648000=1330984224 :=
  positive_midpoint (a:=30747565562) (b:=30747648000) (c:=30747770880) (lo:=1330980805) (mid:=1330984224) (hi:=1330989324) (u:=3419) (v:=5100) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30747893760=1330994480 :=
  positive_midpoint (a:=30747770880) (b:=30747893760) (c:=30748016640) (lo:=1330989324) (mid:=1330994480) (hi:=1330999534) (u:=5156) (v:=5054) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749736960=1331070750 :=
  positive_midpoint (a:=30748016640) (b:=30749736960) (c:=30751457280) (lo:=1330999534) (mid:=1331070750) (hi:=1331141761) (u:=71216) (v:=71011) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748753920=1331029982 :=
  positive_midpoint (a:=30748016640) (b:=30748753920) (c:=30749736960) (lo:=1330999534) (mid:=1331029982) (hi:=1331070750) (u:=30448) (v:=40768) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748508160=1331019820 :=
  positive_midpoint (a:=30748016640) (b:=30748508160) (c:=30748753920) (lo:=1330999534) (mid:=1331019820) (hi:=1331029982) (u:=20286) (v:=10162) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748262400=1331009668 :=
  positive_midpoint (a:=30748016640) (b:=30748262400) (c:=30748508160) (lo:=1330999534) (mid:=1331009668) (hi:=1331019820) (u:=10134) (v:=10152) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748139520=1331004655 :=
  positive_midpoint (a:=30748016640) (b:=30748139520) (c:=30748262400) (lo:=1330999534) (mid:=1331004655) (hi:=1331009668) (u:=5121) (v:=5013) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748385280=1331014764 :=
  positive_midpoint (a:=30748262400) (b:=30748385280) (c:=30748508160) (lo:=1331009668) (mid:=1331014764) (hi:=1331019820) (u:=5096) (v:=5056) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748631040=1331024897 :=
  positive_midpoint (a:=30748508160) (b:=30748631040) (c:=30748753920) (lo:=1331019820) (mid:=1331024897) (hi:=1331029982) (u:=5077) (v:=5085) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748511004=1331019928 :=
  positive_midpoint (a:=30748508160) (b:=30748511004) (c:=30748631040) (lo:=1331019820) (mid:=1331019928) (hi:=1331024897) (u:=108) (v:=4969) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748700099=1331027736 :=
  positive_midpoint (a:=30748631040) (b:=30748700099) (c:=30748753920) (lo:=1331024897) (mid:=1331027736) (hi:=1331029982) (u:=2839) (v:=2246) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749245440=1331050355 :=
  positive_midpoint (a:=30748753920) (b:=30749245440) (c:=30749736960) (lo:=1331029982) (mid:=1331050355) (hi:=1331070750) (u:=20373) (v:=20395) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748999680=1331040236 :=
  positive_midpoint (a:=30748753920) (b:=30748999680) (c:=30749245440) (lo:=1331029982) (mid:=1331040236) (hi:=1331050355) (u:=10254) (v:=10119) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30748876800=1331035130 :=
  positive_midpoint (a:=30748753920) (b:=30748876800) (c:=30748999680) (lo:=1331029982) (mid:=1331035130) (hi:=1331040236) (u:=5148) (v:=5106) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749122560=1331045335 :=
  positive_midpoint (a:=30748999680) (b:=30749122560) (c:=30749245440) (lo:=1331040236) (mid:=1331045335) (hi:=1331050355) (u:=5099) (v:=5020) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749491200=1331060547 :=
  positive_midpoint (a:=30749245440) (b:=30749491200) (c:=30749736960) (lo:=1331050355) (mid:=1331060547) (hi:=1331070750) (u:=10192) (v:=10203) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749368320=1331055455 :=
  positive_midpoint (a:=30749245440) (b:=30749368320) (c:=30749491200) (lo:=1331050355) (mid:=1331055455) (hi:=1331060547) (u:=5100) (v:=5092) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749614080=1331065683 :=
  positive_midpoint (a:=30749491200) (b:=30749614080) (c:=30749736960) (lo:=1331060547) (mid:=1331065683) (hi:=1331070750) (u:=5136) (v:=5067) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750597120=1331106177 :=
  positive_midpoint (a:=30749736960) (b:=30750597120) (c:=30751457280) (lo:=1331070750) (mid:=1331106177) (hi:=1331141761) (u:=35427) (v:=35584) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750212946=1331090235 :=
  positive_midpoint (a:=30749736960) (b:=30750212946) (c:=30750597120) (lo:=1331070750) (mid:=1331090235) (hi:=1331106177) (u:=19485) (v:=15942) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749982720=1331080794 :=
  positive_midpoint (a:=30749736960) (b:=30749982720) (c:=30750212946) (lo:=1331070750) (mid:=1331080794) (hi:=1331090235) (u:=10044) (v:=9441) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30749859840=1331075760 :=
  positive_midpoint (a:=30749736960) (b:=30749859840) (c:=30749982720) (lo:=1331070750) (mid:=1331075760) (hi:=1331080794) (u:=5010) (v:=5034) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750105600=1331085834 :=
  positive_midpoint (a:=30749982720) (b:=30750105600) (c:=30750212946) (lo:=1331080794) (mid:=1331085834) (hi:=1331090235) (u:=5040) (v:=4401) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750351360=1331096011 :=
  positive_midpoint (a:=30750212946) (b:=30750351360) (c:=30750597120) (lo:=1331090235) (mid:=1331096011) (hi:=1331106177) (u:=5776) (v:=10166) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750228480=1331090879 :=
  positive_midpoint (a:=30750212946) (b:=30750228480) (c:=30750351360) (lo:=1331090235) (mid:=1331090879) (hi:=1331096011) (u:=644) (v:=5132) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750474240=1331101107 :=
  positive_midpoint (a:=30750351360) (b:=30750474240) (c:=30750597120) (lo:=1331096011) (mid:=1331101107) (hi:=1331106177) (u:=5096) (v:=5070) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751088640=1331126507 :=
  positive_midpoint (a:=30750597120) (b:=30751088640) (c:=30751457280) (lo:=1331106177) (mid:=1331126507) (hi:=1331141761) (u:=20330) (v:=15254) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750842880=1331116390 :=
  positive_midpoint (a:=30750597120) (b:=30750842880) (c:=30751088640) (lo:=1331106177) (mid:=1331116390) (hi:=1331126507) (u:=10213) (v:=10117) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750720000=1331111302 :=
  positive_midpoint (a:=30750597120) (b:=30750720000) (c:=30750842880) (lo:=1331106177) (mid:=1331111302) (hi:=1331116390) (u:=5125) (v:=5088) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30750965760=1331121413 :=
  positive_midpoint (a:=30750842880) (b:=30750965760) (c:=30751088640) (lo:=1331116390) (mid:=1331121413) (hi:=1331126507) (u:=5023) (v:=5094) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751334400=1331136721 :=
  positive_midpoint (a:=30751088640) (b:=30751334400) (c:=30751457280) (lo:=1331126507) (mid:=1331136721) (hi:=1331141761) (u:=10214) (v:=5040) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751211520=1331131596 :=
  positive_midpoint (a:=30751088640) (b:=30751211520) (c:=30751334400) (lo:=1331126507) (mid:=1331131596) (hi:=1331136721) (u:=5089) (v:=5125) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751347678=1331137278 :=
  positive_midpoint (a:=30751334400) (b:=30751347678) (c:=30751457280) (lo:=1331136721) (mid:=1331137278) (hi:=1331141761) (u:=557) (v:=4483) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank325249FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30745674852:ℕ).primeCounting=1330902625 := c138 h0 h1
theorem rank325231FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30747376480:ℕ).primeCounting=1330972852 := c153 h0 h1
theorem rank325229FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30747565561:ℕ).primeCounting=1330980805 := c156 h0 h1
theorem rank325219FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30748511003:ℕ).primeCounting=1331019928 := c165 h0 h1
theorem rank325217FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30748700098:ℕ).primeCounting=1331027736 := c167 h0 h1
theorem rank325201FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30750212945:ℕ).primeCounting=1331090235 := c180 h0 h1
theorem rank325189FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30751347677:ℕ).primeCounting=1331137278 := c191 h0 h1
end ConfirmedCensus30729953280To31233269760
