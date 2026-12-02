module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11729756160To12107243520Boundaries
import ConfirmedCensus11729756160To12107243520Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11729756160To12107243520
theorem c160 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742064420=530438103 :=
  positive_midpoint (a:=11739709440) (b:=11742064420) (c:=11744501760) (lo:=530336438) (mid:=530438103) (hi:=530542998) (u:=101665) (v:=104895) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740906375=530388041 :=
  positive_midpoint (a:=11739709440) (b:=11740906375) (c:=11742064420) (lo:=530336438) (mid:=530388041) (hi:=530438103) (u:=51603) (v:=50062) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740323840=530362843 :=
  positive_midpoint (a:=11739709440) (b:=11740323840) (c:=11740906375) (lo:=530336438) (mid:=530362843) (hi:=530388041) (u:=26405) (v:=25198) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11739886382=530344020 :=
  positive_midpoint (a:=11739709440) (b:=11739886382) (c:=11740323840) (lo:=530336438) (mid:=530344020) (hi:=530362843) (u:=7582) (v:=18823) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11739831252=530341698 :=
  positive_midpoint (a:=11739709440) (b:=11739831252) (c:=11739886382) (lo:=530336438) (mid:=530341698) (hi:=530344020) (u:=5260) (v:=2322) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11739803688=530340511 :=
  positive_midpoint (a:=11739709440) (b:=11739803688) (c:=11739831252) (lo:=530336438) (mid:=530340511) (hi:=530341698) (u:=4073) (v:=1187) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11739832320=530341745 :=
  positive_midpoint (a:=11739831252) (b:=11739832320) (c:=11739886382) (lo:=530341698) (mid:=530341745) (hi:=530344020) (u:=47) (v:=2275) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740078080=530352288 :=
  positive_midpoint (a:=11739886382) (b:=11740078080) (c:=11740323840) (lo:=530344020) (mid:=530352288) (hi:=530362843) (u:=8268) (v:=10555) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11739955200=530346937 :=
  positive_midpoint (a:=11739886382) (b:=11739955200) (c:=11740078080) (lo:=530344020) (mid:=530346937) (hi:=530352288) (u:=2917) (v:=5351) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740200960=530357555 :=
  positive_midpoint (a:=11740078080) (b:=11740200960) (c:=11740323840) (lo:=530352288) (mid:=530357555) (hi:=530362843) (u:=5267) (v:=5288) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740569600=530373461 :=
  positive_midpoint (a:=11740323840) (b:=11740569600) (c:=11740906375) (lo:=530362843) (mid:=530373461) (hi:=530388041) (u:=10618) (v:=14580) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740446720=530368227 :=
  positive_midpoint (a:=11740323840) (b:=11740446720) (c:=11740569600) (lo:=530362843) (mid:=530368227) (hi:=530373461) (u:=5384) (v:=5234) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740382573=530365394 :=
  positive_midpoint (a:=11740323840) (b:=11740382573) (c:=11740446720) (lo:=530362843) (mid:=530365394) (hi:=530368227) (u:=2551) (v:=2833) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740547979=530372554 :=
  positive_midpoint (a:=11740446720) (b:=11740547979) (c:=11740569600) (lo:=530368227) (mid:=530372554) (hi:=530373461) (u:=4327) (v:=907) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740796097=530383270 :=
  positive_midpoint (a:=11740569600) (b:=11740796097) (c:=11740906375) (lo:=530373461) (mid:=530383270) (hi:=530388041) (u:=9809) (v:=4771) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740692480=530378816 :=
  positive_midpoint (a:=11740569600) (b:=11740692480) (c:=11740796097) (lo:=530373461) (mid:=530378816) (hi:=530383270) (u:=5355) (v:=4454) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740815360=530384115 :=
  positive_midpoint (a:=11740796097) (b:=11740815360) (c:=11740906375) (lo:=530383270) (mid:=530384115) (hi:=530388041) (u:=845) (v:=3926) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741552640=530416021 :=
  positive_midpoint (a:=11740906375) (b:=11741552640) (c:=11742064420) (lo:=530388041) (mid:=530416021) (hi:=530438103) (u:=27980) (v:=22082) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741306880=530405434 :=
  positive_midpoint (a:=11740906375) (b:=11741306880) (c:=11741552640) (lo:=530388041) (mid:=530405434) (hi:=530416021) (u:=17393) (v:=10587) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741061120=530394709 :=
  positive_midpoint (a:=11740906375) (b:=11741061120) (c:=11741306880) (lo:=530388041) (mid:=530394709) (hi:=530405434) (u:=6668) (v:=10725) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11740938240=530389430 :=
  positive_midpoint (a:=11740906375) (b:=11740938240) (c:=11741061120) (lo:=530388041) (mid:=530389430) (hi:=530394709) (u:=1389) (v:=5279) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741184000=530400060 :=
  positive_midpoint (a:=11741061120) (b:=11741184000) (c:=11741306880) (lo:=530394709) (mid:=530400060) (hi:=530405434) (u:=5351) (v:=5374) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741429760=530410808 :=
  positive_midpoint (a:=11741306880) (b:=11741429760) (c:=11741552640) (lo:=530405434) (mid:=530410808) (hi:=530416021) (u:=5374) (v:=5213) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741375080=530408386 :=
  positive_midpoint (a:=11741306880) (b:=11741375080) (c:=11741429760) (lo:=530405434) (mid:=530408386) (hi:=530410808) (u:=2952) (v:=2422) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741540514=530415496 :=
  positive_midpoint (a:=11741429760) (b:=11741540514) (c:=11741552640) (lo:=530410808) (mid:=530415496) (hi:=530416021) (u:=4688) (v:=525) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741798400=530426680 :=
  positive_midpoint (a:=11741552640) (b:=11741798400) (c:=11742064420) (lo:=530416021) (mid:=530426680) (hi:=530438103) (u:=10659) (v:=11423) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741675520=530421362 :=
  positive_midpoint (a:=11741552640) (b:=11741675520) (c:=11741798400) (lo:=530416021) (mid:=530421362) (hi:=530426680) (u:=5341) (v:=5318) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741623233=530419093 :=
  positive_midpoint (a:=11741552640) (b:=11741623233) (c:=11741675520) (lo:=530416021) (mid:=530419093) (hi:=530421362) (u:=3072) (v:=2269) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741788674=530426238 :=
  positive_midpoint (a:=11741675520) (b:=11741788674) (c:=11741798400) (lo:=530421362) (mid:=530426238) (hi:=530426680) (u:=4876) (v:=442) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741954120=530433349 :=
  positive_midpoint (a:=11741798400) (b:=11741954120) (c:=11742064420) (lo:=530426680) (mid:=530433349) (hi:=530438103) (u:=6669) (v:=4754) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11741921280=530431914 :=
  positive_midpoint (a:=11741798400) (b:=11741921280) (c:=11741954120) (lo:=530426680) (mid:=530431914) (hi:=530433349) (u:=5234) (v:=1435) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742044160=530437239 :=
  positive_midpoint (a:=11741954120) (b:=11742044160) (c:=11742064420) (lo:=530433349) (mid:=530437239) (hi:=530438103) (u:=3890) (v:=864) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743272960=530490168 :=
  positive_midpoint (a:=11742064420) (b:=11743272960) (c:=11744501760) (lo:=530438103) (mid:=530490168) (hi:=530542998) (u:=52065) (v:=52830) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742643528=530463152 :=
  positive_midpoint (a:=11742064420) (b:=11742643528) (c:=11743272960) (lo:=530438103) (mid:=530463152) (hi:=530490168) (u:=25049) (v:=27016) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742289920=530447889 :=
  positive_midpoint (a:=11742064420) (b:=11742289920) (c:=11742643528) (lo:=530438103) (mid:=530447889) (hi:=530463152) (u:=9786) (v:=15263) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742167040=530442572 :=
  positive_midpoint (a:=11742064420) (b:=11742167040) (c:=11742289920) (lo:=530438103) (mid:=530442572) (hi:=530447889) (u:=4469) (v:=5317) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742147146=530441739 :=
  positive_midpoint (a:=11742064420) (b:=11742147146) (c:=11742167040) (lo:=530438103) (mid:=530441739) (hi:=530442572) (u:=3636) (v:=833) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742285026=530447676 :=
  positive_midpoint (a:=11742167040) (b:=11742285026) (c:=11742289920) (lo:=530442572) (mid:=530447676) (hi:=530447889) (u:=5104) (v:=213) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742535680=530458554 :=
  positive_midpoint (a:=11742289920) (b:=11742535680) (c:=11742643528) (lo:=530447889) (mid:=530458554) (hi:=530463152) (u:=10665) (v:=4598) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742412800=530453192 :=
  positive_midpoint (a:=11742289920) (b:=11742412800) (c:=11742535680) (lo:=530447889) (mid:=530453192) (hi:=530458554) (u:=5303) (v:=5362) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742560795=530459616 :=
  positive_midpoint (a:=11742535680) (b:=11742560795) (c:=11742643528) (lo:=530458554) (mid:=530459616) (hi:=530463152) (u:=1062) (v:=3536) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742974472=530477372 :=
  positive_midpoint (a:=11742643528) (b:=11742974472) (c:=11743272960) (lo:=530463152) (mid:=530477372) (hi:=530490168) (u:=14220) (v:=12796) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742781440=530469127 :=
  positive_midpoint (a:=11742643528) (b:=11742781440) (c:=11742974472) (lo:=530463152) (mid:=530469127) (hi:=530477372) (u:=5975) (v:=8245) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742658560=530463838 :=
  positive_midpoint (a:=11742643528) (b:=11742658560) (c:=11742781440) (lo:=530463152) (mid:=530463838) (hi:=530469127) (u:=686) (v:=5289) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11742904320=530474378 :=
  positive_midpoint (a:=11742781440) (b:=11742904320) (c:=11742974472) (lo:=530469127) (mid:=530474378) (hi:=530477372) (u:=5251) (v:=2994) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743029632=530479750 :=
  positive_midpoint (a:=11742974472) (b:=11743029632) (c:=11743272960) (lo:=530477372) (mid:=530479750) (hi:=530490168) (u:=2378) (v:=10418) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743027200=530479636 :=
  positive_midpoint (a:=11742974472) (b:=11743027200) (c:=11743029632) (lo:=530477372) (mid:=530479636) (hi:=530479750) (u:=2264) (v:=114) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743150080=530484891 :=
  positive_midpoint (a:=11743029632) (b:=11743150080) (c:=11743272960) (lo:=530479750) (mid:=530484891) (hi:=530490168) (u:=5141) (v:=5277) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743884666=530516321 :=
  positive_midpoint (a:=11743272960) (b:=11743884666) (c:=11744501760) (lo:=530490168) (mid:=530516321) (hi:=530542998) (u:=26153) (v:=26677) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743518720=530500677 :=
  positive_midpoint (a:=11743272960) (b:=11743518720) (c:=11743884666) (lo:=530490168) (mid:=530500677) (hi:=530516321) (u:=10509) (v:=15644) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743395840=530495437 :=
  positive_midpoint (a:=11743272960) (b:=11743395840) (c:=11743518720) (lo:=530490168) (mid:=530495437) (hi:=530500677) (u:=5269) (v:=5240) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743305436=530491542 :=
  positive_midpoint (a:=11743272960) (b:=11743305436) (c:=11743395840) (lo:=530490168) (mid:=530491542) (hi:=530495437) (u:=1374) (v:=3895) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743470924=530498672 :=
  positive_midpoint (a:=11743395840) (b:=11743470924) (c:=11743518720) (lo:=530495437) (mid:=530498672) (hi:=530500677) (u:=3235) (v:=2005) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743719166=530509238 :=
  positive_midpoint (a:=11743518720) (b:=11743719166) (c:=11743884666) (lo:=530500677) (mid:=530509238) (hi:=530516321) (u:=8561) (v:=7083) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743641600=530505921 :=
  positive_midpoint (a:=11743518720) (b:=11743641600) (c:=11743719166) (lo:=530500677) (mid:=530505921) (hi:=530509238) (u:=5244) (v:=3317) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743764480=530511163 :=
  positive_midpoint (a:=11743719166) (b:=11743764480) (c:=11743884666) (lo:=530509238) (mid:=530511163) (hi:=530516321) (u:=1925) (v:=5158) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744133120=530527074 :=
  positive_midpoint (a:=11743884666) (b:=11744133120) (c:=11744501760) (lo:=530516321) (mid:=530527074) (hi:=530542998) (u:=10753) (v:=15924) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744010240=530521753 :=
  positive_midpoint (a:=11743884666) (b:=11744010240) (c:=11744133120) (lo:=530516321) (mid:=530521753) (hi:=530527074) (u:=5432) (v:=5321) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11743887360=530516443 :=
  positive_midpoint (a:=11743884666) (b:=11743887360) (c:=11744010240) (lo:=530516321) (mid:=530516443) (hi:=530521753) (u:=122) (v:=5310) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744105340=530525864 :=
  positive_midpoint (a:=11744010240) (b:=11744105340) (c:=11744133120) (lo:=530521753) (mid:=530525864) (hi:=530527074) (u:=4111) (v:=1210) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744378880=530537702 :=
  positive_midpoint (a:=11744133120) (b:=11744378880) (c:=11744501760) (lo:=530527074) (mid:=530537702) (hi:=530542998) (u:=10628) (v:=5296) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744256000=530532388 :=
  positive_midpoint (a:=11744133120) (b:=11744256000) (c:=11744378880) (lo:=530527074) (mid:=530532388) (hi:=530537702) (u:=5314) (v:=5314) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11744381195=530537811 :=
  positive_midpoint (a:=11744378880) (b:=11744381195) (c:=11744501760) (lo:=530537702) (mid:=530537811) (hi:=530542998) (u:=109) (v:=5187) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank851803FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11739803687:ℕ).primeCounting=530340511 := c129 h0 h1
theorem rank851801FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11739831251:ℕ).primeCounting=530341698 := c130 h0 h1
theorem rank851797FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11739886381:ℕ).primeCounting=530344020 := c132 h0 h1
theorem rank851761FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11740382572:ℕ).primeCounting=530365394 := c137 h0 h1
theorem rank851749FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11740547978:ℕ).primeCounting=530372554 := c139 h0 h1
theorem rank851731FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11740796096:ℕ).primeCounting=530383270 := c142 h0 h1
theorem rank851723FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11740906374:ℕ).primeCounting=530388041 := c144 h0 h1
theorem rank851689FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11741375079:ℕ).primeCounting=530408386 := c149 h0 h1
theorem rank851677FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11741540513:ℕ).primeCounting=530415496 := c151 h0 h1
theorem rank851671FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11741623232:ℕ).primeCounting=530419093 := c153 h0 h1
theorem rank851659FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11741788673:ℕ).primeCounting=530426238 := c155 h0 h1
theorem rank851647FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11741954119:ℕ).primeCounting=530433349 := c158 h0 h1
theorem rank851639FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742064419:ℕ).primeCounting=530438103 := c160 h0 h1
theorem rank851633FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742147145:ℕ).primeCounting=530441739 := c161 h0 h1
theorem rank851623FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742285025:ℕ).primeCounting=530447676 := c163 h0 h1
theorem rank851603FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742560794:ℕ).primeCounting=530459616 := c167 h0 h1
theorem rank851597FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742643527:ℕ).primeCounting=530463152 := c168 h0 h1
theorem rank851573FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11742974471:ℕ).primeCounting=530477372 := c172 h0 h1
theorem rank851569FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11743029631:ℕ).primeCounting=530479750 := c174 h0 h1
theorem rank851549FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11743305435:ℕ).primeCounting=530491542 := c177 h0 h1
theorem rank851537FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11743470923:ℕ).primeCounting=530498672 := c179 h0 h1
theorem rank851519FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11743719165:ℕ).primeCounting=530509238 := c182 h0 h1
theorem rank851507FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11743884665:ℕ).primeCounting=530516321 := c184 h0 h1
theorem rank851491FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11744105339:ℕ).primeCounting=530525864 := c187 h0 h1
theorem rank851471FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11744381194:ℕ).primeCounting=530537811 := c191 h0 h1
end ConfirmedCensus11729756160To12107243520
