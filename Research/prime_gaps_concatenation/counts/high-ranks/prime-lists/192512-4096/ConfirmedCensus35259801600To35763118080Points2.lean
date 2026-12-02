module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c160 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277742080=1518026793 :=
  positive_midpoint (a:=35274055680) (b:=35277742080) (c:=35281428480) (lo:=1517875437) (mid:=1518026793) (hi:=1518178600) (u:=151356) (v:=151807) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275776000=1517946030 :=
  positive_midpoint (a:=35274055680) (b:=35275776000) (c:=35277742080) (lo:=1517875437) (mid:=1517946030) (hi:=1518026793) (u:=70593) (v:=80763) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274915840=1517910843 :=
  positive_midpoint (a:=35274055680) (b:=35274915840) (c:=35275776000) (lo:=1517875437) (mid:=1517910843) (hi:=1517946030) (u:=35406) (v:=35187) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274547200=1517895605 :=
  positive_midpoint (a:=35274055680) (b:=35274547200) (c:=35274915840) (lo:=1517875437) (mid:=1517895605) (hi:=1517910843) (u:=20168) (v:=15238) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274301440=1517885452 :=
  positive_midpoint (a:=35274055680) (b:=35274301440) (c:=35274547200) (lo:=1517875437) (mid:=1517885452) (hi:=1517895605) (u:=10015) (v:=10153) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274178560=1517880464 :=
  positive_midpoint (a:=35274055680) (b:=35274178560) (c:=35274301440) (lo:=1517875437) (mid:=1517880464) (hi:=1517885452) (u:=5027) (v:=4988) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274424320=1517890514 :=
  positive_midpoint (a:=35274301440) (b:=35274424320) (c:=35274547200) (lo:=1517885452) (mid:=1517890514) (hi:=1517895605) (u:=5062) (v:=5091) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274737292=1517903475 :=
  positive_midpoint (a:=35274547200) (b:=35274737292) (c:=35274915840) (lo:=1517895605) (mid:=1517903475) (hi:=1517910843) (u:=7870) (v:=7368) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274670080=1517900685 :=
  positive_midpoint (a:=35274547200) (b:=35274670080) (c:=35274737292) (lo:=1517895605) (mid:=1517900685) (hi:=1517903475) (u:=5080) (v:=2790) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274792960=1517905784 :=
  positive_midpoint (a:=35274737292) (b:=35274792960) (c:=35274915840) (lo:=1517903475) (mid:=1517905784) (hi:=1517910843) (u:=2309) (v:=5059) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275284480=1517925833 :=
  positive_midpoint (a:=35274915840) (b:=35275284480) (c:=35275776000) (lo:=1517910843) (mid:=1517925833) (hi:=1517946030) (u:=14990) (v:=20197) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275038720=1517915825 :=
  positive_midpoint (a:=35274915840) (b:=35275038720) (c:=35275284480) (lo:=1517910843) (mid:=1517915825) (hi:=1517925833) (u:=4982) (v:=10008) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274986155=1517913751 :=
  positive_midpoint (a:=35274915840) (b:=35274986155) (c:=35275038720) (lo:=1517910843) (mid:=1517913751) (hi:=1517915825) (u:=2908) (v:=2074) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275161600=1517920876 :=
  positive_midpoint (a:=35275038720) (b:=35275161600) (c:=35275284480) (lo:=1517915825) (mid:=1517920876) (hi:=1517925833) (u:=5051) (v:=4957) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275530240=1517935957 :=
  positive_midpoint (a:=35275284480) (b:=35275530240) (c:=35275776000) (lo:=1517925833) (mid:=1517935957) (hi:=1517946030) (u:=10124) (v:=10073) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275407360=1517930914 :=
  positive_midpoint (a:=35275284480) (b:=35275407360) (c:=35275530240) (lo:=1517925833) (mid:=1517930914) (hi:=1517935957) (u:=5081) (v:=5043) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275653120=1517940958 :=
  positive_midpoint (a:=35275530240) (b:=35275653120) (c:=35275776000) (lo:=1517935957) (mid:=1517940958) (hi:=1517946030) (u:=5001) (v:=5072) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276759040=1517986346 :=
  positive_midpoint (a:=35275776000) (b:=35276759040) (c:=35277742080) (lo:=1517946030) (mid:=1517986346) (hi:=1518026793) (u:=40316) (v:=40447) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276267520=1517966104 :=
  positive_midpoint (a:=35275776000) (b:=35276267520) (c:=35276759040) (lo:=1517946030) (mid:=1517966104) (hi:=1517986346) (u:=20074) (v:=20242) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276021760=1517956045 :=
  positive_midpoint (a:=35275776000) (b:=35276021760) (c:=35276267520) (lo:=1517946030) (mid:=1517956045) (hi:=1517966104) (u:=10015) (v:=10059) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35275898880=1517950960 :=
  positive_midpoint (a:=35275776000) (b:=35275898880) (c:=35276021760) (lo:=1517946030) (mid:=1517950960) (hi:=1517956045) (u:=4930) (v:=5085) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276144640=1517961064 :=
  positive_midpoint (a:=35276021760) (b:=35276144640) (c:=35276267520) (lo:=1517956045) (mid:=1517961064) (hi:=1517966104) (u:=5019) (v:=5040) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276513280=1517976242 :=
  positive_midpoint (a:=35276267520) (b:=35276513280) (c:=35276759040) (lo:=1517966104) (mid:=1517976242) (hi:=1517986346) (u:=10138) (v:=10104) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276390400=1517971171 :=
  positive_midpoint (a:=35276267520) (b:=35276390400) (c:=35276513280) (lo:=1517966104) (mid:=1517971171) (hi:=1517976242) (u:=5067) (v:=5071) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276636160=1517981258 :=
  positive_midpoint (a:=35276513280) (b:=35276636160) (c:=35276759040) (lo:=1517976242) (mid:=1517981258) (hi:=1517986346) (u:=5016) (v:=5088) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277250560=1518006606 :=
  positive_midpoint (a:=35276759040) (b:=35277250560) (c:=35277742080) (lo:=1517986346) (mid:=1518006606) (hi:=1518026793) (u:=20260) (v:=20187) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277004800=1517996538 :=
  positive_midpoint (a:=35276759040) (b:=35277004800) (c:=35277250560) (lo:=1517986346) (mid:=1517996538) (hi:=1518006606) (u:=10192) (v:=10068) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35276881920=1517991464 :=
  positive_midpoint (a:=35276759040) (b:=35276881920) (c:=35277004800) (lo:=1517986346) (mid:=1517991464) (hi:=1517996538) (u:=5118) (v:=5074) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277127680=1518001538 :=
  positive_midpoint (a:=35277004800) (b:=35277127680) (c:=35277250560) (lo:=1517996538) (mid:=1518001538) (hi:=1518006606) (u:=5000) (v:=5068) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277496320=1518016669 :=
  positive_midpoint (a:=35277250560) (b:=35277496320) (c:=35277742080) (lo:=1518006606) (mid:=1518016669) (hi:=1518026793) (u:=10063) (v:=10124) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277373440=1518011677 :=
  positive_midpoint (a:=35277250560) (b:=35277373440) (c:=35277496320) (lo:=1518006606) (mid:=1518011677) (hi:=1518016669) (u:=5071) (v:=4992) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277619200=1518021738 :=
  positive_midpoint (a:=35277496320) (b:=35277619200) (c:=35277742080) (lo:=1518016669) (mid:=1518021738) (hi:=1518026793) (u:=5069) (v:=5055) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279585280=1518102856 :=
  positive_midpoint (a:=35277742080) (b:=35279585280) (c:=35281428480) (lo:=1518026793) (mid:=1518102856) (hi:=1518178600) (u:=76063) (v:=75744) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278602240=1518062273 :=
  positive_midpoint (a:=35277742080) (b:=35278602240) (c:=35279585280) (lo:=1518026793) (mid:=1518062273) (hi:=1518102856) (u:=35480) (v:=40583) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278110720=1518041953 :=
  positive_midpoint (a:=35277742080) (b:=35278110720) (c:=35278602240) (lo:=1518026793) (mid:=1518041953) (hi:=1518062273) (u:=15160) (v:=20320) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277972787=1518036241 :=
  positive_midpoint (a:=35277742080) (b:=35277972787) (c:=35278110720) (lo:=1518026793) (mid:=1518036241) (hi:=1518041953) (u:=9448) (v:=5712) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277864960=1518031848 :=
  positive_midpoint (a:=35277742080) (b:=35277864960) (c:=35277972787) (lo:=1518026793) (mid:=1518031848) (hi:=1518036241) (u:=5055) (v:=4393) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35277987840=1518036857 :=
  positive_midpoint (a:=35277972787) (b:=35277987840) (c:=35278110720) (lo:=1518036241) (mid:=1518036857) (hi:=1518041953) (u:=616) (v:=5096) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278356480=1518052082 :=
  positive_midpoint (a:=35278110720) (b:=35278356480) (c:=35278602240) (lo:=1518041953) (mid:=1518052082) (hi:=1518062273) (u:=10129) (v:=10191) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278233600=1518046979 :=
  positive_midpoint (a:=35278110720) (b:=35278233600) (c:=35278356480) (lo:=1518041953) (mid:=1518046979) (hi:=1518052082) (u:=5026) (v:=5103) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278479360=1518057253 :=
  positive_midpoint (a:=35278356480) (b:=35278479360) (c:=35278602240) (lo:=1518052082) (mid:=1518057253) (hi:=1518062273) (u:=5171) (v:=5020) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279093760=1518082611 :=
  positive_midpoint (a:=35278602240) (b:=35279093760) (c:=35279585280) (lo:=1518062273) (mid:=1518082611) (hi:=1518102856) (u:=20338) (v:=20245) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278848000=1518072397 :=
  positive_midpoint (a:=35278602240) (b:=35278848000) (c:=35279093760) (lo:=1518062273) (mid:=1518072397) (hi:=1518082611) (u:=10124) (v:=10214) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278725120=1518067338 :=
  positive_midpoint (a:=35278602240) (b:=35278725120) (c:=35278848000) (lo:=1518062273) (mid:=1518067338) (hi:=1518072397) (u:=5065) (v:=5059) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35278970880=1518077527 :=
  positive_midpoint (a:=35278848000) (b:=35278970880) (c:=35279093760) (lo:=1518072397) (mid:=1518077527) (hi:=1518082611) (u:=5130) (v:=5084) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279339520=1518092744 :=
  positive_midpoint (a:=35279093760) (b:=35279339520) (c:=35279585280) (lo:=1518082611) (mid:=1518092744) (hi:=1518102856) (u:=10133) (v:=10112) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279216640=1518087646 :=
  positive_midpoint (a:=35279093760) (b:=35279216640) (c:=35279339520) (lo:=1518082611) (mid:=1518087646) (hi:=1518092744) (u:=5035) (v:=5098) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279462400=1518097817 :=
  positive_midpoint (a:=35279339520) (b:=35279462400) (c:=35279585280) (lo:=1518092744) (mid:=1518097817) (hi:=1518102856) (u:=5073) (v:=5039) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280445440=1518138166 :=
  positive_midpoint (a:=35279585280) (b:=35280445440) (c:=35281428480) (lo:=1518102856) (mid:=1518138166) (hi:=1518178600) (u:=35310) (v:=40434) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279964156=1518118267 :=
  positive_midpoint (a:=35279585280) (b:=35279964156) (c:=35280445440) (lo:=1518102856) (mid:=1518118267) (hi:=1518138166) (u:=15411) (v:=19899) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279831040=1518112824 :=
  positive_midpoint (a:=35279585280) (b:=35279831040) (c:=35279964156) (lo:=1518102856) (mid:=1518112824) (hi:=1518118267) (u:=9968) (v:=5443) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279708160=1518107779 :=
  positive_midpoint (a:=35279585280) (b:=35279708160) (c:=35279831040) (lo:=1518102856) (mid:=1518107779) (hi:=1518112824) (u:=4923) (v:=5045) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35279953920=1518117836 :=
  positive_midpoint (a:=35279831040) (b:=35279953920) (c:=35279964156) (lo:=1518112824) (mid:=1518117836) (hi:=1518118267) (u:=5012) (v:=431) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280199680=1518127968 :=
  positive_midpoint (a:=35279964156) (b:=35280199680) (c:=35280445440) (lo:=1518118267) (mid:=1518127968) (hi:=1518138166) (u:=9701) (v:=10198) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280076800=1518122866 :=
  positive_midpoint (a:=35279964156) (b:=35280076800) (c:=35280199680) (lo:=1518118267) (mid:=1518122866) (hi:=1518127968) (u:=4599) (v:=5102) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280322560=1518133056 :=
  positive_midpoint (a:=35280199680) (b:=35280322560) (c:=35280445440) (lo:=1518127968) (mid:=1518133056) (hi:=1518138166) (u:=5088) (v:=5110) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280936960=1518158416 :=
  positive_midpoint (a:=35280445440) (b:=35280936960) (c:=35281428480) (lo:=1518138166) (mid:=1518158416) (hi:=1518178600) (u:=20250) (v:=20184) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280691200=1518148217 :=
  positive_midpoint (a:=35280445440) (b:=35280691200) (c:=35280936960) (lo:=1518138166) (mid:=1518148217) (hi:=1518158416) (u:=10051) (v:=10199) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280568320=1518143202 :=
  positive_midpoint (a:=35280445440) (b:=35280568320) (c:=35280691200) (lo:=1518138166) (mid:=1518143202) (hi:=1518148217) (u:=5036) (v:=5015) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35280814080=1518153295 :=
  positive_midpoint (a:=35280691200) (b:=35280814080) (c:=35280936960) (lo:=1518148217) (mid:=1518153295) (hi:=1518158416) (u:=5078) (v:=5121) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281182720=1518168447 :=
  positive_midpoint (a:=35280936960) (b:=35281182720) (c:=35281428480) (lo:=1518158416) (mid:=1518168447) (hi:=1518178600) (u:=10031) (v:=10153) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281059840=1518163416 :=
  positive_midpoint (a:=35280936960) (b:=35281059840) (c:=35281182720) (lo:=1518158416) (mid:=1518163416) (hi:=1518168447) (u:=5000) (v:=5031) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281305600=1518173441 :=
  positive_midpoint (a:=35281182720) (b:=35281305600) (c:=35281428480) (lo:=1518168447) (mid:=1518173441) (hi:=1518178600) (u:=4994) (v:=5159) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank283489FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35274737291:ℕ).primeCounting=1517903475 := c134 h0 h1
theorem rank283487FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35274986154:ℕ).primeCounting=1517913751 := c137 h0 h1
theorem rank283463FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35277972786:ℕ).primeCounting=1518036241 := c162 h0 h1
theorem rank283447FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35279964155:ℕ).primeCounting=1518118267 := c180 h0 h1
end ConfirmedCensus35259801600To35763118080
