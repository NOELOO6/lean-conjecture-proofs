module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c160 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196794880=1016556412 :=
  positive_midpoint (a:=23193477120) (b:=23196794880) (c:=23200112640) (lo:=1016417250) (mid:=1016556412) (hi:=1016695638) (u:=139162) (v:=139226) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195074560=1016484284 :=
  positive_midpoint (a:=23193477120) (b:=23195074560) (c:=23196794880) (lo:=1016417250) (mid:=1016484284) (hi:=1016556412) (u:=67034) (v:=72128) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194214400=1016448204 :=
  positive_midpoint (a:=23193477120) (b:=23194214400) (c:=23195074560) (lo:=1016417250) (mid:=1016448204) (hi:=1016484284) (u:=30954) (v:=36080) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193845760=1016432711 :=
  positive_midpoint (a:=23193477120) (b:=23193845760) (c:=23194214400) (lo:=1016417250) (mid:=1016432711) (hi:=1016448204) (u:=15461) (v:=15493) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193622682=1016423356 :=
  positive_midpoint (a:=23193477120) (b:=23193622682) (c:=23193845760) (lo:=1016417250) (mid:=1016423356) (hi:=1016432711) (u:=6106) (v:=9355) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193600000=1016422410 :=
  positive_midpoint (a:=23193477120) (b:=23193600000) (c:=23193622682) (lo:=1016417250) (mid:=1016422410) (hi:=1016423356) (u:=5160) (v:=946) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193722880=1016427587 :=
  positive_midpoint (a:=23193622682) (b:=23193722880) (c:=23193845760) (lo:=1016423356) (mid:=1016427587) (hi:=1016432711) (u:=4231) (v:=5124) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193968640=1016437868 :=
  positive_midpoint (a:=23193845760) (b:=23193968640) (c:=23194214400) (lo:=1016432711) (mid:=1016437868) (hi:=1016448204) (u:=5157) (v:=10336) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193945453=1016436893 :=
  positive_midpoint (a:=23193845760) (b:=23193945453) (c:=23193968640) (lo:=1016432711) (mid:=1016436893) (hi:=1016437868) (u:=4182) (v:=975) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194091520=1016443085 :=
  positive_midpoint (a:=23193968640) (b:=23194091520) (c:=23194214400) (lo:=1016437868) (mid:=1016443085) (hi:=1016448204) (u:=5217) (v:=5119) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194583040=1016463641 :=
  positive_midpoint (a:=23194214400) (b:=23194583040) (c:=23195074560) (lo:=1016448204) (mid:=1016463641) (hi:=1016484284) (u:=15437) (v:=20643) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194337280=1016453448 :=
  positive_midpoint (a:=23194214400) (b:=23194337280) (c:=23194583040) (lo:=1016448204) (mid:=1016453448) (hi:=1016463641) (u:=5244) (v:=10193) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194268233=1016450490 :=
  positive_midpoint (a:=23194214400) (b:=23194268233) (c:=23194337280) (lo:=1016448204) (mid:=1016450490) (hi:=1016453448) (u:=2286) (v:=2958) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194460160=1016458545 :=
  positive_midpoint (a:=23194337280) (b:=23194460160) (c:=23194583040) (lo:=1016453448) (mid:=1016458545) (hi:=1016463641) (u:=5097) (v:=5096) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194828800=1016473885 :=
  positive_midpoint (a:=23194583040) (b:=23194828800) (c:=23195074560) (lo:=1016463641) (mid:=1016473885) (hi:=1016484284) (u:=10244) (v:=10399) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194705920=1016468794 :=
  positive_midpoint (a:=23194583040) (b:=23194705920) (c:=23194828800) (lo:=1016463641) (mid:=1016468794) (hi:=1016473885) (u:=5153) (v:=5091) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23194951680=1016479188 :=
  positive_midpoint (a:=23194828800) (b:=23194951680) (c:=23195074560) (lo:=1016473885) (mid:=1016479188) (hi:=1016484284) (u:=5303) (v:=5096) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196057600=1016525554 :=
  positive_midpoint (a:=23195074560) (b:=23196057600) (c:=23196794880) (lo:=1016484284) (mid:=1016525554) (hi:=1016556412) (u:=41270) (v:=30858) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195566080=1016504876 :=
  positive_midpoint (a:=23195074560) (b:=23195566080) (c:=23196057600) (lo:=1016484284) (mid:=1016504876) (hi:=1016525554) (u:=20592) (v:=20678) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195320320=1016494554 :=
  positive_midpoint (a:=23195074560) (b:=23195320320) (c:=23195566080) (lo:=1016484284) (mid:=1016494554) (hi:=1016504876) (u:=10270) (v:=10322) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195197440=1016489395 :=
  positive_midpoint (a:=23195074560) (b:=23195197440) (c:=23195320320) (lo:=1016484284) (mid:=1016489395) (hi:=1016494554) (u:=5111) (v:=5159) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195443200=1016499678 :=
  positive_midpoint (a:=23195320320) (b:=23195443200) (c:=23195566080) (lo:=1016494554) (mid:=1016499678) (hi:=1016504876) (u:=5124) (v:=5198) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195811840=1016515304 :=
  positive_midpoint (a:=23195566080) (b:=23195811840) (c:=23196057600) (lo:=1016504876) (mid:=1016515304) (hi:=1016525554) (u:=10428) (v:=10250) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195688960=1016510142 :=
  positive_midpoint (a:=23195566080) (b:=23195688960) (c:=23195811840) (lo:=1016504876) (mid:=1016510142) (hi:=1016515304) (u:=5266) (v:=5162) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23195934720=1016520447 :=
  positive_midpoint (a:=23195811840) (b:=23195934720) (c:=23196057600) (lo:=1016515304) (mid:=1016520447) (hi:=1016525554) (u:=5143) (v:=5107) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196426240=1016541057 :=
  positive_midpoint (a:=23196057600) (b:=23196426240) (c:=23196794880) (lo:=1016525554) (mid:=1016541057) (hi:=1016556412) (u:=15503) (v:=15355) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196180480=1016530741 :=
  positive_midpoint (a:=23196057600) (b:=23196180480) (c:=23196426240) (lo:=1016525554) (mid:=1016530741) (hi:=1016541057) (u:=5187) (v:=10316) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196097489=1016527224 :=
  positive_midpoint (a:=23196057600) (b:=23196097489) (c:=23196180480) (lo:=1016525554) (mid:=1016527224) (hi:=1016530741) (u:=1670) (v:=3517) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196303360=1016535821 :=
  positive_midpoint (a:=23196180480) (b:=23196303360) (c:=23196426240) (lo:=1016530741) (mid:=1016535821) (hi:=1016541057) (u:=5080) (v:=5236) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196549120=1016546166 :=
  positive_midpoint (a:=23196426240) (b:=23196549120) (c:=23196794880) (lo:=1016541057) (mid:=1016546166) (hi:=1016556412) (u:=5109) (v:=10246) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196527944=1016545263 :=
  positive_midpoint (a:=23196426240) (b:=23196527944) (c:=23196549120) (lo:=1016541057) (mid:=1016545263) (hi:=1016546166) (u:=4206) (v:=903) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196672000=1016551256 :=
  positive_midpoint (a:=23196549120) (b:=23196672000) (c:=23196794880) (lo:=1016546166) (mid:=1016551256) (hi:=1016556412) (u:=5090) (v:=5156) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198465190=1016626361 :=
  positive_midpoint (a:=23196794880) (b:=23198465190) (c:=23200112640) (lo:=1016556412) (mid:=1016626361) (hi:=1016695638) (u:=69949) (v:=69277) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197655040=1016592363 :=
  positive_midpoint (a:=23196794880) (b:=23197655040) (c:=23198465190) (lo:=1016556412) (mid:=1016592363) (hi:=1016626361) (u:=35951) (v:=33998) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197286400=1016576985 :=
  positive_midpoint (a:=23196794880) (b:=23197286400) (c:=23197655040) (lo:=1016556412) (mid:=1016576985) (hi:=1016592363) (u:=20573) (v:=15378) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197040640=1016566724 :=
  positive_midpoint (a:=23196794880) (b:=23197040640) (c:=23197286400) (lo:=1016556412) (mid:=1016566724) (hi:=1016576985) (u:=10312) (v:=10261) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23196917760=1016561518 :=
  positive_midpoint (a:=23196794880) (b:=23196917760) (c:=23197040640) (lo:=1016556412) (mid:=1016561518) (hi:=1016566724) (u:=5106) (v:=5206) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197163520=1016571877 :=
  positive_midpoint (a:=23197040640) (b:=23197163520) (c:=23197286400) (lo:=1016566724) (mid:=1016571877) (hi:=1016576985) (u:=5153) (v:=5108) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197409280=1016582084 :=
  positive_midpoint (a:=23197286400) (b:=23197409280) (c:=23197655040) (lo:=1016576985) (mid:=1016582084) (hi:=1016592363) (u:=5099) (v:=10279) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197388902=1016581229 :=
  positive_midpoint (a:=23197286400) (b:=23197388902) (c:=23197409280) (lo:=1016576985) (mid:=1016581229) (hi:=1016582084) (u:=4244) (v:=855) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197532160=1016587270 :=
  positive_midpoint (a:=23197409280) (b:=23197532160) (c:=23197655040) (lo:=1016582084) (mid:=1016587270) (hi:=1016592363) (u:=5186) (v:=5093) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198023680=1016607816 :=
  positive_midpoint (a:=23197655040) (b:=23198023680) (c:=23198465190) (lo:=1016592363) (mid:=1016607816) (hi:=1016626361) (u:=15453) (v:=18545) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197777920=1016597539 :=
  positive_midpoint (a:=23197655040) (b:=23197777920) (c:=23198023680) (lo:=1016592363) (mid:=1016597539) (hi:=1016607816) (u:=5176) (v:=10277) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197711778=1016594745 :=
  positive_midpoint (a:=23197655040) (b:=23197711778) (c:=23197777920) (lo:=1016592363) (mid:=1016594745) (hi:=1016597539) (u:=2382) (v:=2794) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23197900800=1016602693 :=
  positive_midpoint (a:=23197777920) (b:=23197900800) (c:=23198023680) (lo:=1016597539) (mid:=1016602693) (hi:=1016607816) (u:=5154) (v:=5123) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198269440=1016618126 :=
  positive_midpoint (a:=23198023680) (b:=23198269440) (c:=23198465190) (lo:=1016607816) (mid:=1016618126) (hi:=1016626361) (u:=10310) (v:=8235) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198146560=1016612984 :=
  positive_midpoint (a:=23198023680) (b:=23198146560) (c:=23198269440) (lo:=1016607816) (mid:=1016612984) (hi:=1016618126) (u:=5168) (v:=5142) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198392320=1016623315 :=
  positive_midpoint (a:=23198269440) (b:=23198392320) (c:=23198465190) (lo:=1016618126) (mid:=1016623315) (hi:=1016626361) (u:=5189) (v:=3046) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199252480=1016659330 :=
  positive_midpoint (a:=23198465190) (b:=23199252480) (c:=23200112640) (lo:=1016626361) (mid:=1016659330) (hi:=1016695638) (u:=32969) (v:=36308) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198883840=1016643857 :=
  positive_midpoint (a:=23198465190) (b:=23198883840) (c:=23199252480) (lo:=1016626361) (mid:=1016643857) (hi:=1016659330) (u:=17496) (v:=15473) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198638080=1016633556 :=
  positive_midpoint (a:=23198465190) (b:=23198638080) (c:=23198883840) (lo:=1016626361) (mid:=1016633556) (hi:=1016643857) (u:=7195) (v:=10301) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198515200=1016628450 :=
  positive_midpoint (a:=23198465190) (b:=23198515200) (c:=23198638080) (lo:=1016626361) (mid:=1016628450) (hi:=1016633556) (u:=2089) (v:=5106) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23198760960=1016638697 :=
  positive_midpoint (a:=23198638080) (b:=23198760960) (c:=23198883840) (lo:=1016633556) (mid:=1016638697) (hi:=1016643857) (u:=5141) (v:=5160) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199111011=1016653404 :=
  positive_midpoint (a:=23198883840) (b:=23199111011) (c:=23199252480) (lo:=1016643857) (mid:=1016653404) (hi:=1016659330) (u:=9547) (v:=5926) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199006720=1016648957 :=
  positive_midpoint (a:=23198883840) (b:=23199006720) (c:=23199111011) (lo:=1016643857) (mid:=1016648957) (hi:=1016653404) (u:=5100) (v:=4447) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199129600=1016654202 :=
  positive_midpoint (a:=23199111011) (b:=23199129600) (c:=23199252480) (lo:=1016653404) (mid:=1016654202) (hi:=1016659330) (u:=798) (v:=5128) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199621120=1016674828 :=
  positive_midpoint (a:=23199252480) (b:=23199621120) (c:=23200112640) (lo:=1016659330) (mid:=1016674828) (hi:=1016695638) (u:=15498) (v:=20810) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199375360=1016664547 :=
  positive_midpoint (a:=23199252480) (b:=23199375360) (c:=23199621120) (lo:=1016659330) (mid:=1016664547) (hi:=1016674828) (u:=5217) (v:=10281) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199326292=1016662455 :=
  positive_midpoint (a:=23199252480) (b:=23199326292) (c:=23199375360) (lo:=1016659330) (mid:=1016662455) (hi:=1016664547) (u:=3125) (v:=2092) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199498240=1016669702 :=
  positive_midpoint (a:=23199375360) (b:=23199498240) (c:=23199621120) (lo:=1016664547) (mid:=1016669702) (hi:=1016674828) (u:=5155) (v:=5126) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199866880=1016685241 :=
  positive_midpoint (a:=23199621120) (b:=23199866880) (c:=23200112640) (lo:=1016674828) (mid:=1016685241) (hi:=1016695638) (u:=10413) (v:=10397) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199744000=1016680052 :=
  positive_midpoint (a:=23199621120) (b:=23199744000) (c:=23199866880) (lo:=1016674828) (mid:=1016680052) (hi:=1016685241) (u:=5224) (v:=5189) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23199989760=1016690503 :=
  positive_midpoint (a:=23199866880) (b:=23199989760) (c:=23200112640) (lo:=1016685241) (mid:=1016690503) (hi:=1016695638) (u:=5262) (v:=5135) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank431153FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23193622681:ℕ).primeCounting=1016423356 := c130 h0 h1
theorem rank431147FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23193945452:ℕ).primeCounting=1016436893 := c133 h0 h1
theorem rank431141FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23194268232:ℕ).primeCounting=1016450490 := c137 h0 h1
theorem rank431107FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23196097488:ℕ).primeCounting=1016527224 := c153 h0 h1
theorem rank431099FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23196527943:ℕ).primeCounting=1016545263 := c157 h0 h1
theorem rank431083FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23197388901:ℕ).primeCounting=1016581229 := c165 h0 h1
theorem rank431077FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23197711777:ℕ).primeCounting=1016594745 := c169 h0 h1
theorem rank431063FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23198465189:ℕ).primeCounting=1016626361 := c176 h0 h1
theorem rank431051FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23199111010:ℕ).primeCounting=1016653404 := c182 h0 h1
theorem rank431047FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23199326291:ℕ).primeCounting=1016662455 := c185 h0 h1
end ConfirmedCensus23180206080To23683522560
