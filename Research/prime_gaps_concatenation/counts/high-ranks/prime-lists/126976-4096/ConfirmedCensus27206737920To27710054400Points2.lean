module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27206737920To27710054400Boundaries
import ConfirmedCensus27206737920To27710054400Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27206737920To27710054400
theorem c160 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224678400=1184738311 :=
  positive_midpoint (a:=27220992000) (b:=27224678400) (c:=27227996160) (lo:=1184584515) (mid:=1184738311) (hi:=1184876457) (u:=153796) (v:=138146) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222835200=1184661496 :=
  positive_midpoint (a:=27220992000) (b:=27222835200) (c:=27224678400) (lo:=1184584515) (mid:=1184661496) (hi:=1184738311) (u:=76981) (v:=76815) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221852160=1184620406 :=
  positive_midpoint (a:=27220992000) (b:=27221852160) (c:=27222835200) (lo:=1184584515) (mid:=1184620406) (hi:=1184661496) (u:=35891) (v:=41090) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221476657=1184604757 :=
  positive_midpoint (a:=27220992000) (b:=27221476657) (c:=27221852160) (lo:=1184584515) (mid:=1184604757) (hi:=1184620406) (u:=20242) (v:=15649) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221237760=1184594811 :=
  positive_midpoint (a:=27220992000) (b:=27221237760) (c:=27221476657) (lo:=1184584515) (mid:=1184594811) (hi:=1184604757) (u:=10296) (v:=9946) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221114880=1184589680 :=
  positive_midpoint (a:=27220992000) (b:=27221114880) (c:=27221237760) (lo:=1184584515) (mid:=1184589680) (hi:=1184594811) (u:=5165) (v:=5131) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221360640=1184599918 :=
  positive_midpoint (a:=27221237760) (b:=27221360640) (c:=27221476657) (lo:=1184594811) (mid:=1184599918) (hi:=1184604757) (u:=5107) (v:=4839) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221606400=1184610209 :=
  positive_midpoint (a:=27221476657) (b:=27221606400) (c:=27221852160) (lo:=1184604757) (mid:=1184610209) (hi:=1184620406) (u:=5452) (v:=10197) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221483520=1184605034 :=
  positive_midpoint (a:=27221476657) (b:=27221483520) (c:=27221606400) (lo:=1184604757) (mid:=1184605034) (hi:=1184610209) (u:=277) (v:=5175) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221729280=1184615320 :=
  positive_midpoint (a:=27221606400) (b:=27221729280) (c:=27221852160) (lo:=1184610209) (mid:=1184615320) (hi:=1184620406) (u:=5111) (v:=5086) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222343680=1184641065 :=
  positive_midpoint (a:=27221852160) (b:=27222343680) (c:=27222835200) (lo:=1184620406) (mid:=1184641065) (hi:=1184661496) (u:=20659) (v:=20431) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222097920=1184630776 :=
  positive_midpoint (a:=27221852160) (b:=27222097920) (c:=27222343680) (lo:=1184620406) (mid:=1184630776) (hi:=1184641065) (u:=10370) (v:=10289) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27221975040=1184625517 :=
  positive_midpoint (a:=27221852160) (b:=27221975040) (c:=27222097920) (lo:=1184620406) (mid:=1184625517) (hi:=1184630776) (u:=5111) (v:=5259) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222220800=1184635958 :=
  positive_midpoint (a:=27222097920) (b:=27222220800) (c:=27222343680) (lo:=1184630776) (mid:=1184635958) (hi:=1184641065) (u:=5182) (v:=5107) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222589440=1184651308 :=
  positive_midpoint (a:=27222343680) (b:=27222589440) (c:=27222835200) (lo:=1184641065) (mid:=1184651308) (hi:=1184661496) (u:=10243) (v:=10188) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222466560=1184646191 :=
  positive_midpoint (a:=27222343680) (b:=27222466560) (c:=27222589440) (lo:=1184641065) (mid:=1184646191) (hi:=1184651308) (u:=5126) (v:=5117) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222712320=1184656430 :=
  positive_midpoint (a:=27222589440) (b:=27222712320) (c:=27222835200) (lo:=1184651308) (mid:=1184656430) (hi:=1184661496) (u:=5122) (v:=5066) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223818240=1184702439 :=
  positive_midpoint (a:=27222835200) (b:=27223818240) (c:=27224678400) (lo:=1184661496) (mid:=1184702439) (hi:=1184738311) (u:=40943) (v:=35872) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223326720=1184681979 :=
  positive_midpoint (a:=27222835200) (b:=27223326720) (c:=27223818240) (lo:=1184661496) (mid:=1184681979) (hi:=1184702439) (u:=20483) (v:=20460) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223080960=1184671748 :=
  positive_midpoint (a:=27222835200) (b:=27223080960) (c:=27223326720) (lo:=1184661496) (mid:=1184671748) (hi:=1184681979) (u:=10252) (v:=10231) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27222958080=1184666582 :=
  positive_midpoint (a:=27222835200) (b:=27222958080) (c:=27223080960) (lo:=1184661496) (mid:=1184666582) (hi:=1184671748) (u:=5086) (v:=5166) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223203840=1184676862 :=
  positive_midpoint (a:=27223080960) (b:=27223203840) (c:=27223326720) (lo:=1184671748) (mid:=1184676862) (hi:=1184681979) (u:=5114) (v:=5117) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223572480=1184692174 :=
  positive_midpoint (a:=27223326720) (b:=27223572480) (c:=27223818240) (lo:=1184681979) (mid:=1184692174) (hi:=1184702439) (u:=10195) (v:=10265) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223449600=1184687126 :=
  positive_midpoint (a:=27223326720) (b:=27223449600) (c:=27223572480) (lo:=1184681979) (mid:=1184687126) (hi:=1184692174) (u:=5147) (v:=5048) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223695360=1184697243 :=
  positive_midpoint (a:=27223572480) (b:=27223695360) (c:=27223818240) (lo:=1184692174) (mid:=1184697243) (hi:=1184702439) (u:=5069) (v:=5196) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224186880=1184717761 :=
  positive_midpoint (a:=27223818240) (b:=27224186880) (c:=27224678400) (lo:=1184702439) (mid:=1184717761) (hi:=1184738311) (u:=15322) (v:=20550) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224064000=1184712632 :=
  positive_midpoint (a:=27223818240) (b:=27224064000) (c:=27224186880) (lo:=1184702439) (mid:=1184712632) (hi:=1184717761) (u:=10193) (v:=5129) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27223941120=1184707474 :=
  positive_midpoint (a:=27223818240) (b:=27223941120) (c:=27224064000) (lo:=1184702439) (mid:=1184707474) (hi:=1184712632) (u:=5035) (v:=5158) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224144550=1184715966 :=
  positive_midpoint (a:=27224064000) (b:=27224144550) (c:=27224186880) (lo:=1184712632) (mid:=1184715966) (hi:=1184717761) (u:=3334) (v:=1795) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224432640=1184728006 :=
  positive_midpoint (a:=27224186880) (b:=27224432640) (c:=27224678400) (lo:=1184717761) (mid:=1184728006) (hi:=1184738311) (u:=10245) (v:=10305) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224309760=1184722866 :=
  positive_midpoint (a:=27224186880) (b:=27224309760) (c:=27224432640) (lo:=1184717761) (mid:=1184722866) (hi:=1184728006) (u:=5105) (v:=5140) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224555520=1184733177 :=
  positive_midpoint (a:=27224432640) (b:=27224555520) (c:=27224678400) (lo:=1184728006) (mid:=1184733177) (hi:=1184738311) (u:=5171) (v:=5134) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226275840=1184804767 :=
  positive_midpoint (a:=27224678400) (b:=27226275840) (c:=27227996160) (lo:=1184738311) (mid:=1184804767) (hi:=1184876457) (u:=66456) (v:=71690) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225292800=1184763931 :=
  positive_midpoint (a:=27224678400) (b:=27225292800) (c:=27226275840) (lo:=1184738311) (mid:=1184763931) (hi:=1184804767) (u:=25620) (v:=40836) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225033964=1184753082 :=
  positive_midpoint (a:=27224678400) (b:=27225033964) (c:=27225292800) (lo:=1184738311) (mid:=1184753082) (hi:=1184763931) (u:=14771) (v:=10849) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224801280=1184743439 :=
  positive_midpoint (a:=27224678400) (b:=27224801280) (c:=27225033964) (lo:=1184738311) (mid:=1184743439) (hi:=1184753082) (u:=5128) (v:=9643) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224737486=1184740741 :=
  positive_midpoint (a:=27224678400) (b:=27224737486) (c:=27224801280) (lo:=1184738311) (mid:=1184740741) (hi:=1184743439) (u:=2430) (v:=2698) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27224924160=1184748520 :=
  positive_midpoint (a:=27224801280) (b:=27224924160) (c:=27225033964) (lo:=1184743439) (mid:=1184748520) (hi:=1184753082) (u:=5081) (v:=4562) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225169920=1184758800 :=
  positive_midpoint (a:=27225033964) (b:=27225169920) (c:=27225292800) (lo:=1184753082) (mid:=1184758800) (hi:=1184763931) (u:=5718) (v:=5131) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225047040=1184753632 :=
  positive_midpoint (a:=27225033964) (b:=27225047040) (c:=27225169920) (lo:=1184753082) (mid:=1184753632) (hi:=1184758800) (u:=550) (v:=5168) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225182205=1184759339 :=
  positive_midpoint (a:=27225169920) (b:=27225182205) (c:=27225292800) (lo:=1184758800) (mid:=1184759339) (hi:=1184763931) (u:=539) (v:=4592) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225784320=1184784336 :=
  positive_midpoint (a:=27225292800) (b:=27225784320) (c:=27226275840) (lo:=1184763931) (mid:=1184784336) (hi:=1184804767) (u:=20405) (v:=20431) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225538560=1184774063 :=
  positive_midpoint (a:=27225292800) (b:=27225538560) (c:=27225784320) (lo:=1184763931) (mid:=1184774063) (hi:=1184784336) (u:=10132) (v:=10273) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225415680=1184769002 :=
  positive_midpoint (a:=27225292800) (b:=27225415680) (c:=27225538560) (lo:=1184763931) (mid:=1184769002) (hi:=1184774063) (u:=5071) (v:=5061) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225661440=1184779200 :=
  positive_midpoint (a:=27225538560) (b:=27225661440) (c:=27225784320) (lo:=1184774063) (mid:=1184779200) (hi:=1184784336) (u:=5137) (v:=5136) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226030080=1184794567 :=
  positive_midpoint (a:=27225784320) (b:=27226030080) (c:=27226275840) (lo:=1184784336) (mid:=1184794567) (hi:=1184804767) (u:=10231) (v:=10200) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27225907200=1184789432 :=
  positive_midpoint (a:=27225784320) (b:=27225907200) (c:=27226030080) (lo:=1184784336) (mid:=1184789432) (hi:=1184794567) (u:=5096) (v:=5135) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226152960=1184799666 :=
  positive_midpoint (a:=27226030080) (b:=27226152960) (c:=27226275840) (lo:=1184794567) (mid:=1184799666) (hi:=1184804767) (u:=5099) (v:=5101) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227258880=1184845912 :=
  positive_midpoint (a:=27226275840) (b:=27227258880) (c:=27227996160) (lo:=1184804767) (mid:=1184845912) (hi:=1184876457) (u:=41145) (v:=30545) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226767360=1184825418 :=
  positive_midpoint (a:=27226275840) (b:=27226767360) (c:=27227258880) (lo:=1184804767) (mid:=1184825418) (hi:=1184845912) (u:=20651) (v:=20494) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226521600=1184815050 :=
  positive_midpoint (a:=27226275840) (b:=27226521600) (c:=27226767360) (lo:=1184804767) (mid:=1184815050) (hi:=1184825418) (u:=10283) (v:=10368) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226398720=1184809951 :=
  positive_midpoint (a:=27226275840) (b:=27226398720) (c:=27226521600) (lo:=1184804767) (mid:=1184809951) (hi:=1184815050) (u:=5184) (v:=5099) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226644480=1184820191 :=
  positive_midpoint (a:=27226521600) (b:=27226644480) (c:=27226767360) (lo:=1184815050) (mid:=1184820191) (hi:=1184825418) (u:=5141) (v:=5227) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227013120=1184835681 :=
  positive_midpoint (a:=27226767360) (b:=27227013120) (c:=27227258880) (lo:=1184825418) (mid:=1184835681) (hi:=1184845912) (u:=10263) (v:=10231) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27226890240=1184830549 :=
  positive_midpoint (a:=27226767360) (b:=27226890240) (c:=27227013120) (lo:=1184825418) (mid:=1184830549) (hi:=1184835681) (u:=5131) (v:=5132) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227136000=1184840767 :=
  positive_midpoint (a:=27227013120) (b:=27227136000) (c:=27227258880) (lo:=1184835681) (mid:=1184840767) (hi:=1184845912) (u:=5086) (v:=5145) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227627520=1184861271 :=
  positive_midpoint (a:=27227258880) (b:=27227627520) (c:=27227996160) (lo:=1184845912) (mid:=1184861271) (hi:=1184876457) (u:=15359) (v:=15186) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227406018=1184851981 :=
  positive_midpoint (a:=27227258880) (b:=27227406018) (c:=27227627520) (lo:=1184845912) (mid:=1184851981) (hi:=1184861271) (u:=6069) (v:=9290) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227381760=1184850980 :=
  positive_midpoint (a:=27227258880) (b:=27227381760) (c:=27227406018) (lo:=1184845912) (mid:=1184850980) (hi:=1184851981) (u:=5068) (v:=1001) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227504640=1184856145 :=
  positive_midpoint (a:=27227406018) (b:=27227504640) (c:=27227627520) (lo:=1184851981) (mid:=1184856145) (hi:=1184861271) (u:=4164) (v:=5126) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227750400=1184866261 :=
  positive_midpoint (a:=27227627520) (b:=27227750400) (c:=27227996160) (lo:=1184861271) (mid:=1184866261) (hi:=1184876457) (u:=4990) (v:=10196) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227702554=1184864356 :=
  positive_midpoint (a:=27227627520) (b:=27227702554) (c:=27227750400) (lo:=1184861271) (mid:=1184864356) (hi:=1184866261) (u:=3085) (v:=1905) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227873280=1184871370 :=
  positive_midpoint (a:=27227750400) (b:=27227873280) (c:=27227996160) (lo:=1184866261) (mid:=1184871370) (hi:=1184876457) (u:=5109) (v:=5087) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank367357FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27221476656:ℕ).primeCounting=1184604757 := c132 h0 h1
theorem rank367321FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27224144549:ℕ).primeCounting=1184715966 := c155 h0 h1
theorem rank367313FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27224737485:ℕ).primeCounting=1184740741 := c161 h0 h1
theorem rank367309FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27225033963:ℕ).primeCounting=1184753082 := c164 h0 h1
theorem rank367307FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27225182204:ℕ).primeCounting=1184759339 := c167 h0 h1
theorem rank367277FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27227406017:ℕ).primeCounting=1184851981 := c186 h0 h1
theorem rank367273FromCounts (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : (27227702553:ℕ).primeCounting=1184864356 := c189 h0 h1
end ConfirmedCensus27206737920To27710054400
