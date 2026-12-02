module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21670256640To22173573120Boundaries
import ConfirmedCensus21670256640To22173573120Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem c2016 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877923840=961231836 :=
  positive_midpoint (a:=21874728960) (b:=21877923840) (c:=21881241600) (lo:=961097624) (mid:=961231836) (hi:=961371086) (u:=134212) (v:=139250) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876449280=961169805 :=
  positive_midpoint (a:=21874728960) (b:=21876449280) (c:=21877923840) (lo:=961097624) (mid:=961169805) (hi:=961231836) (u:=72181) (v:=62031) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875589120=961133571 :=
  positive_midpoint (a:=21874728960) (b:=21875589120) (c:=21876449280) (lo:=961097624) (mid:=961133571) (hi:=961169805) (u:=35947) (v:=36234) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875184572=961116601 :=
  positive_midpoint (a:=21874728960) (b:=21875184572) (c:=21875589120) (lo:=961097624) (mid:=961116601) (hi:=961133571) (u:=18977) (v:=16970) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21874974720=961107836 :=
  positive_midpoint (a:=21874728960) (b:=21874974720) (c:=21875184572) (lo:=961097624) (mid:=961107836) (hi:=961116601) (u:=10212) (v:=8765) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21874851840=961102740 :=
  positive_midpoint (a:=21874728960) (b:=21874851840) (c:=21874974720) (lo:=961097624) (mid:=961102740) (hi:=961107836) (u:=5116) (v:=5096) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875097600=961112947 :=
  positive_midpoint (a:=21874974720) (b:=21875097600) (c:=21875184572) (lo:=961107836) (mid:=961112947) (hi:=961116601) (u:=5111) (v:=3654) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875343360=961123236 :=
  positive_midpoint (a:=21875184572) (b:=21875343360) (c:=21875589120) (lo:=961116601) (mid:=961123236) (hi:=961133571) (u:=6635) (v:=10335) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875220480=961118107 :=
  positive_midpoint (a:=21875184572) (b:=21875220480) (c:=21875343360) (lo:=961116601) (mid:=961118107) (hi:=961123236) (u:=1506) (v:=5129) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875466240=961128399 :=
  positive_midpoint (a:=21875343360) (b:=21875466240) (c:=21875589120) (lo:=961123236) (mid:=961128399) (hi:=961133571) (u:=5163) (v:=5172) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876080640=961154305 :=
  positive_midpoint (a:=21875589120) (b:=21876080640) (c:=21876449280) (lo:=961133571) (mid:=961154305) (hi:=961169805) (u:=20734) (v:=15500) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875834880=961143855 :=
  positive_midpoint (a:=21875589120) (b:=21875834880) (c:=21876080640) (lo:=961133571) (mid:=961143855) (hi:=961154305) (u:=10284) (v:=10450) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875712000=961138660 :=
  positive_midpoint (a:=21875589120) (b:=21875712000) (c:=21875834880) (lo:=961133571) (mid:=961138660) (hi:=961143855) (u:=5089) (v:=5195) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21875957760=961149046 :=
  positive_midpoint (a:=21875834880) (b:=21875957760) (c:=21876080640) (lo:=961143855) (mid:=961149046) (hi:=961154305) (u:=5191) (v:=5259) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876237375=961160847 :=
  positive_midpoint (a:=21876080640) (b:=21876237375) (c:=21876449280) (lo:=961154305) (mid:=961160847) (hi:=961169805) (u:=6542) (v:=8958) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876203520=961159462 :=
  positive_midpoint (a:=21876080640) (b:=21876203520) (c:=21876237375) (lo:=961154305) (mid:=961159462) (hi:=961160847) (u:=5157) (v:=1385) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876326400=961164638 :=
  positive_midpoint (a:=21876237375) (b:=21876326400) (c:=21876449280) (lo:=961160847) (mid:=961164638) (hi:=961169805) (u:=3791) (v:=5167) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877194557=961200959 :=
  positive_midpoint (a:=21876449280) (b:=21877194557) (c:=21877923840) (lo:=961169805) (mid:=961200959) (hi:=961231836) (u:=31154) (v:=30877) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876940800=961190338 :=
  positive_midpoint (a:=21876449280) (b:=21876940800) (c:=21877194557) (lo:=961169805) (mid:=961190338) (hi:=961200959) (u:=20533) (v:=10621) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876695040=961180112 :=
  positive_midpoint (a:=21876449280) (b:=21876695040) (c:=21876940800) (lo:=961169805) (mid:=961180112) (hi:=961190338) (u:=10307) (v:=10226) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876572160=961175016 :=
  positive_midpoint (a:=21876449280) (b:=21876572160) (c:=21876695040) (lo:=961169805) (mid:=961175016) (hi:=961180112) (u:=5211) (v:=5096) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21876817920=961185255 :=
  positive_midpoint (a:=21876695040) (b:=21876817920) (c:=21876940800) (lo:=961180112) (mid:=961185255) (hi:=961190338) (u:=5143) (v:=5083) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877098835=961196987 :=
  positive_midpoint (a:=21876940800) (b:=21877098835) (c:=21877194557) (lo:=961190338) (mid:=961196987) (hi:=961200959) (u:=6649) (v:=3972) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877063680=961195507 :=
  positive_midpoint (a:=21876940800) (b:=21877063680) (c:=21877098835) (lo:=961190338) (mid:=961195507) (hi:=961196987) (u:=5169) (v:=1480) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877186560=961200611 :=
  positive_midpoint (a:=21877098835) (b:=21877186560) (c:=21877194557) (lo:=961196987) (mid:=961200611) (hi:=961200959) (u:=3624) (v:=348) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877555200=961216190 :=
  positive_midpoint (a:=21877194557) (b:=21877555200) (c:=21877923840) (lo:=961200959) (mid:=961216190) (hi:=961231836) (u:=15231) (v:=15646) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877432320=961210962 :=
  positive_midpoint (a:=21877194557) (b:=21877432320) (c:=21877555200) (lo:=961200959) (mid:=961210962) (hi:=961216190) (u:=10003) (v:=5228) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877309440=961205849 :=
  positive_midpoint (a:=21877194557) (b:=21877309440) (c:=21877432320) (lo:=961200959) (mid:=961205849) (hi:=961210962) (u:=4890) (v:=5113) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877481727=961213067 :=
  positive_midpoint (a:=21877432320) (b:=21877481727) (c:=21877555200) (lo:=961210962) (mid:=961213067) (hi:=961216190) (u:=2105) (v:=3123) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877678080=961221449 :=
  positive_midpoint (a:=21877555200) (b:=21877678080) (c:=21877923840) (lo:=961216190) (mid:=961221449) (hi:=961231836) (u:=5259) (v:=10387) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877673179=961221221 :=
  positive_midpoint (a:=21877555200) (b:=21877673179) (c:=21877678080) (lo:=961216190) (mid:=961221221) (hi:=961221449) (u:=5031) (v:=228) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21877800960=961226678 :=
  positive_midpoint (a:=21877678080) (b:=21877800960) (c:=21877923840) (lo:=961221449) (mid:=961226678) (hi:=961231836) (u:=5229) (v:=5158) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879644160=961304480 :=
  positive_midpoint (a:=21877923840) (b:=21879644160) (c:=21881241600) (lo:=961231836) (mid:=961304480) (hi:=961371086) (u:=72644) (v:=66606) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878906880=961273359 :=
  positive_midpoint (a:=21877923840) (b:=21878906880) (c:=21879644160) (lo:=961231836) (mid:=961273359) (hi:=961304480) (u:=41523) (v:=31121) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878415360=961252480 :=
  positive_midpoint (a:=21877923840) (b:=21878415360) (c:=21878906880) (lo:=961231836) (mid:=961252480) (hi:=961273359) (u:=20644) (v:=20879) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878169600=961242130 :=
  positive_midpoint (a:=21877923840) (b:=21878169600) (c:=21878415360) (lo:=961231836) (mid:=961242130) (hi:=961252480) (u:=10294) (v:=10350) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878046720=961237024 :=
  positive_midpoint (a:=21877923840) (b:=21878046720) (c:=21878169600) (lo:=961231836) (mid:=961237024) (hi:=961242130) (u:=5188) (v:=5106) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878292480=961247293 :=
  positive_midpoint (a:=21878169600) (b:=21878292480) (c:=21878415360) (lo:=961242130) (mid:=961247293) (hi:=961252480) (u:=5163) (v:=5187) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878661120=961262985 :=
  positive_midpoint (a:=21878415360) (b:=21878661120) (c:=21878906880) (lo:=961252480) (mid:=961262985) (hi:=961273359) (u:=10505) (v:=10374) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878538240=961257745 :=
  positive_midpoint (a:=21878415360) (b:=21878538240) (c:=21878661120) (lo:=961252480) (mid:=961257745) (hi:=961262985) (u:=5265) (v:=5240) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21878784000=961268123 :=
  positive_midpoint (a:=21878661120) (b:=21878784000) (c:=21878906880) (lo:=961262985) (mid:=961268123) (hi:=961273359) (u:=5138) (v:=5236) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879275520=961288952 :=
  positive_midpoint (a:=21878906880) (b:=21879275520) (c:=21879644160) (lo:=961273359) (mid:=961288952) (hi:=961304480) (u:=15593) (v:=15528) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879109171=961281946 :=
  positive_midpoint (a:=21878906880) (b:=21879109171) (c:=21879275520) (lo:=961273359) (mid:=961281946) (hi:=961288952) (u:=8587) (v:=7006) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879029760=961278557 :=
  positive_midpoint (a:=21878906880) (b:=21879029760) (c:=21879109171) (lo:=961273359) (mid:=961278557) (hi:=961281946) (u:=5198) (v:=3389) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879152640=961283733 :=
  positive_midpoint (a:=21879109171) (b:=21879152640) (c:=21879275520) (lo:=961281946) (mid:=961283733) (hi:=961288952) (u:=1787) (v:=5219) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879492134=961298124 :=
  positive_midpoint (a:=21879275520) (b:=21879492134) (c:=21879644160) (lo:=961288952) (mid:=961298124) (hi:=961304480) (u:=9172) (v:=6356) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879398400=961294140 :=
  positive_midpoint (a:=21879275520) (b:=21879398400) (c:=21879492134) (lo:=961288952) (mid:=961294140) (hi:=961298124) (u:=5188) (v:=3984) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879521280=961299362 :=
  positive_midpoint (a:=21879492134) (b:=21879521280) (c:=21879644160) (lo:=961298124) (mid:=961299362) (hi:=961304480) (u:=1238) (v:=5118) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880504320=961340368 :=
  positive_midpoint (a:=21879644160) (b:=21880504320) (c:=21881241600) (lo:=961304480) (mid:=961340368) (hi:=961371086) (u:=35888) (v:=30718) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880012800=961319870 :=
  positive_midpoint (a:=21879644160) (b:=21880012800) (c:=21880504320) (lo:=961304480) (mid:=961319870) (hi:=961340368) (u:=15390) (v:=20498) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879779365=961310176 :=
  positive_midpoint (a:=21879644160) (b:=21879779365) (c:=21880012800) (lo:=961304480) (mid:=961310176) (hi:=961319870) (u:=5696) (v:=9694) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879767040=961309639 :=
  positive_midpoint (a:=21879644160) (b:=21879767040) (c:=21879779365) (lo:=961304480) (mid:=961309639) (hi:=961310176) (u:=5159) (v:=537) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21879889920=961314783 :=
  positive_midpoint (a:=21879779365) (b:=21879889920) (c:=21880012800) (lo:=961310176) (mid:=961314783) (hi:=961319870) (u:=4607) (v:=5087) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880258560=961329983 :=
  positive_midpoint (a:=21880012800) (b:=21880258560) (c:=21880504320) (lo:=961319870) (mid:=961329983) (hi:=961340368) (u:=10113) (v:=10385) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880135680=961324899 :=
  positive_midpoint (a:=21880012800) (b:=21880135680) (c:=21880258560) (lo:=961319870) (mid:=961324899) (hi:=961329983) (u:=5029) (v:=5084) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880381440=961335169 :=
  positive_midpoint (a:=21880258560) (b:=21880381440) (c:=21880504320) (lo:=961329983) (mid:=961335169) (hi:=961340368) (u:=5186) (v:=5199) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880872960=961355755 :=
  positive_midpoint (a:=21880504320) (b:=21880872960) (c:=21881241600) (lo:=961340368) (mid:=961355755) (hi:=961371086) (u:=15387) (v:=15331) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880750080=961350595 :=
  positive_midpoint (a:=21880504320) (b:=21880750080) (c:=21880872960) (lo:=961340368) (mid:=961350595) (hi:=961355755) (u:=10227) (v:=5160) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880627200=961345460 :=
  positive_midpoint (a:=21880504320) (b:=21880627200) (c:=21880750080) (lo:=961340368) (mid:=961345460) (hi:=961350595) (u:=5092) (v:=5135) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880832610=961354051 :=
  positive_midpoint (a:=21880750080) (b:=21880832610) (c:=21880872960) (lo:=961350595) (mid:=961354051) (hi:=961355755) (u:=3456) (v:=1704) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881118720=961365968 :=
  positive_midpoint (a:=21880872960) (b:=21881118720) (c:=21881241600) (lo:=961355755) (mid:=961365968) (hi:=961371086) (u:=10213) (v:=5118) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21880995840=961360880 :=
  positive_midpoint (a:=21880872960) (b:=21880995840) (c:=21881118720) (lo:=961355755) (mid:=961360880) (hi:=961365968) (u:=5125) (v:=5088) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881215633=961369969 :=
  positive_midpoint (a:=21881118720) (b:=21881215633) (c:=21881241600) (lo:=961365968) (mid:=961369969) (hi:=961371086) (u:=4001) (v:=1117) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank457139FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21875184571:ℕ).primeCounting=961116601 := c1988 h0 h1
theorem rank457117FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21876237374:ℕ).primeCounting=961160847 := c1998 h0 h1
theorem rank457099FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21877098834:ℕ).primeCounting=961196987 := c2006 h0 h1
theorem rank457097FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21877194556:ℕ).primeCounting=961200959 := c2008 h0 h1
theorem rank457091FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21877481726:ℕ).primeCounting=961213067 := c2011 h0 h1
theorem rank457087FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21877673178:ℕ).primeCounting=961221221 := c2013 h0 h1
theorem rank457057FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21879109170:ℕ).primeCounting=961281946 := c2026 h0 h1
theorem rank457049FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21879492133:ℕ).primeCounting=961298124 := c2030 h0 h1
theorem rank457043FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21879779364:ℕ).primeCounting=961310176 := c2034 h0 h1
theorem rank457021FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21880832609:ℕ).primeCounting=961354051 := c2043 h0 h1
theorem rank457013FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21881215632:ℕ).primeCounting=961369969 := c2047 h0 h1
end ConfirmedCensus21670256640To22173573120
