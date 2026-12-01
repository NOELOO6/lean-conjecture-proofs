module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c2016 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303720960=683137665 :=
  positive_midpoint (a:=15300894720) (b:=15303720960) (c:=15306915840) (lo:=683017740) (mid:=683137665) (hi:=683273692) (u:=119925) (v:=136027) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302195406=683072877 :=
  positive_midpoint (a:=15300894720) (b:=15302195406) (c:=15303720960) (lo:=683017740) (mid:=683072877) (hi:=683137665) (u:=55137) (v:=64788) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301632000=683048941 :=
  positive_midpoint (a:=15300894720) (b:=15301632000) (c:=15302195406) (lo:=683017740) (mid:=683048941) (hi:=683072877) (u:=31201) (v:=23936) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301305661=683035087 :=
  positive_midpoint (a:=15300894720) (b:=15301305661) (c:=15301632000) (lo:=683017740) (mid:=683035087) (hi:=683048941) (u:=17347) (v:=13854) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301140480=683028059 :=
  positive_midpoint (a:=15300894720) (b:=15301140480) (c:=15301305661) (lo:=683017740) (mid:=683028059) (hi:=683035087) (u:=10319) (v:=7028) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301017600=683022854 :=
  positive_midpoint (a:=15300894720) (b:=15301017600) (c:=15301140480) (lo:=683017740) (mid:=683022854) (hi:=683028059) (u:=5114) (v:=5205) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301263360=683033288 :=
  positive_midpoint (a:=15301140480) (b:=15301263360) (c:=15301305661) (lo:=683028059) (mid:=683033288) (hi:=683035087) (u:=5229) (v:=1799) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301386240=683038505 :=
  positive_midpoint (a:=15301305661) (b:=15301386240) (c:=15301632000) (lo:=683035087) (mid:=683038505) (hi:=683048941) (u:=3418) (v:=10436) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301352487=683037074 :=
  positive_midpoint (a:=15301305661) (b:=15301352487) (c:=15301386240) (lo:=683035087) (mid:=683037074) (hi:=683038505) (u:=1987) (v:=1431) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301509120=683043709 :=
  positive_midpoint (a:=15301386240) (b:=15301509120) (c:=15301632000) (lo:=683038505) (mid:=683043709) (hi:=683048941) (u:=5204) (v:=5232) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302000640=683064612 :=
  positive_midpoint (a:=15301632000) (b:=15302000640) (c:=15302195406) (lo:=683048941) (mid:=683064612) (hi:=683072877) (u:=15671) (v:=8265) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301773935=683054971 :=
  positive_midpoint (a:=15301632000) (b:=15301773935) (c:=15302000640) (lo:=683048941) (mid:=683054971) (hi:=683064612) (u:=6030) (v:=9641) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301754880=683054166 :=
  positive_midpoint (a:=15301632000) (b:=15301754880) (c:=15301773935) (lo:=683048941) (mid:=683054166) (hi:=683054971) (u:=5225) (v:=805) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15301877760=683059400 :=
  positive_midpoint (a:=15301773935) (b:=15301877760) (c:=15302000640) (lo:=683054971) (mid:=683059400) (hi:=683064612) (u:=4429) (v:=5212) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302123520=683069840 :=
  positive_midpoint (a:=15302000640) (b:=15302123520) (c:=15302195406) (lo:=683064612) (mid:=683069840) (hi:=683072877) (u:=5228) (v:=3037) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302054913=683066921 :=
  positive_midpoint (a:=15302000640) (b:=15302054913) (c:=15302123520) (lo:=683064612) (mid:=683066921) (hi:=683069840) (u:=2309) (v:=2919) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302148575=683070879 :=
  positive_midpoint (a:=15302123520) (b:=15302148575) (c:=15302195406) (lo:=683069840) (mid:=683070879) (hi:=683072877) (u:=1039) (v:=1998) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302860800=683101199 :=
  positive_midpoint (a:=15302195406) (b:=15302860800) (c:=15303720960) (lo:=683072877) (mid:=683101199) (hi:=683137665) (u:=28322) (v:=36466) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302492160=683085552 :=
  positive_midpoint (a:=15302195406) (b:=15302492160) (c:=15302860800) (lo:=683072877) (mid:=683085552) (hi:=683101199) (u:=12675) (v:=15647) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302369280=683080259 :=
  positive_midpoint (a:=15302195406) (b:=15302369280) (c:=15302492160) (lo:=683072877) (mid:=683080259) (hi:=683085552) (u:=7382) (v:=5293) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302246400=683075058 :=
  positive_midpoint (a:=15302195406) (b:=15302246400) (c:=15302369280) (lo:=683072877) (mid:=683075058) (hi:=683080259) (u:=2181) (v:=5201) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302429567=683082873 :=
  positive_midpoint (a:=15302369280) (b:=15302429567) (c:=15302492160) (lo:=683080259) (mid:=683082873) (hi:=683085552) (u:=2614) (v:=2679) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302737920=683096051 :=
  positive_midpoint (a:=15302492160) (b:=15302737920) (c:=15302860800) (lo:=683085552) (mid:=683096051) (hi:=683101199) (u:=10499) (v:=5148) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302615040=683090806 :=
  positive_midpoint (a:=15302492160) (b:=15302615040) (c:=15302737920) (lo:=683085552) (mid:=683090806) (hi:=683096051) (u:=5254) (v:=5245) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302851075=683100823 :=
  positive_midpoint (a:=15302737920) (b:=15302851075) (c:=15302860800) (lo:=683096051) (mid:=683100823) (hi:=683101199) (u:=4772) (v:=376) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303229440=683116930 :=
  positive_midpoint (a:=15302860800) (b:=15303229440) (c:=15303720960) (lo:=683101199) (mid:=683116930) (hi:=683137665) (u:=15731) (v:=20735) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303106560=683111692 :=
  positive_midpoint (a:=15302860800) (b:=15303106560) (c:=15303229440) (lo:=683101199) (mid:=683111692) (hi:=683116930) (u:=10493) (v:=5238) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15302983680=683106456 :=
  positive_midpoint (a:=15302860800) (b:=15302983680) (c:=15303106560) (lo:=683101199) (mid:=683106456) (hi:=683111692) (u:=5257) (v:=5236) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303132093=683112819 :=
  positive_midpoint (a:=15303106560) (b:=15303132093) (c:=15303229440) (lo:=683111692) (mid:=683112819) (hi:=683116930) (u:=1127) (v:=4111) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303475200=683127234 :=
  positive_midpoint (a:=15303229440) (b:=15303475200) (c:=15303720960) (lo:=683116930) (mid:=683127234) (hi:=683137665) (u:=10304) (v:=10431) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303352320=683122108 :=
  positive_midpoint (a:=15303229440) (b:=15303352320) (c:=15303475200) (lo:=683116930) (mid:=683122108) (hi:=683127234) (u:=5178) (v:=5126) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303598080=683132467 :=
  positive_midpoint (a:=15303475200) (b:=15303598080) (c:=15303720960) (lo:=683127234) (mid:=683132467) (hi:=683137665) (u:=5233) (v:=5198) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305441280=683210867 :=
  positive_midpoint (a:=15303720960) (b:=15305441280) (c:=15306915840) (lo:=683137665) (mid:=683210867) (hi:=683273692) (u:=73202) (v:=62825) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304581120=683174211 :=
  positive_midpoint (a:=15303720960) (b:=15304581120) (c:=15305441280) (lo:=683137665) (mid:=683174211) (hi:=683210867) (u:=36546) (v:=36656) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304089600=683153349 :=
  positive_midpoint (a:=15303720960) (b:=15304089600) (c:=15304581120) (lo:=683137665) (mid:=683153349) (hi:=683174211) (u:=15684) (v:=20862) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303843840=683142949 :=
  positive_midpoint (a:=15303720960) (b:=15303843840) (c:=15304089600) (lo:=683137665) (mid:=683142949) (hi:=683153349) (u:=5284) (v:=10400) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303834682=683142564 :=
  positive_midpoint (a:=15303720960) (b:=15303834682) (c:=15303843840) (lo:=683137665) (mid:=683142564) (hi:=683142949) (u:=4899) (v:=385) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15303966720=683148110 :=
  positive_midpoint (a:=15303843840) (b:=15303966720) (c:=15304089600) (lo:=683142949) (mid:=683148110) (hi:=683153349) (u:=5161) (v:=5239) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304335360=683163799 :=
  positive_midpoint (a:=15304089600) (b:=15304335360) (c:=15304581120) (lo:=683153349) (mid:=683163799) (hi:=683174211) (u:=10450) (v:=10412) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304212480=683158615 :=
  positive_midpoint (a:=15304089600) (b:=15304212480) (c:=15304335360) (lo:=683153349) (mid:=683158615) (hi:=683163799) (u:=5266) (v:=5184) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304458240=683169000 :=
  positive_midpoint (a:=15304335360) (b:=15304458240) (c:=15304581120) (lo:=683163799) (mid:=683169000) (hi:=683174211) (u:=5201) (v:=5211) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305072640=683195182 :=
  positive_midpoint (a:=15304581120) (b:=15305072640) (c:=15305441280) (lo:=683174211) (mid:=683195182) (hi:=683210867) (u:=20971) (v:=15685) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304826880=683184667 :=
  positive_midpoint (a:=15304581120) (b:=15304826880) (c:=15305072640) (lo:=683174211) (mid:=683184667) (hi:=683195182) (u:=10456) (v:=10515) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304704000=683179464 :=
  positive_midpoint (a:=15304581120) (b:=15304704000) (c:=15304826880) (lo:=683174211) (mid:=683179464) (hi:=683184667) (u:=5253) (v:=5203) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15304949760=683189920 :=
  positive_midpoint (a:=15304826880) (b:=15304949760) (c:=15305072640) (lo:=683184667) (mid:=683189920) (hi:=683195182) (u:=5253) (v:=5262) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305318400=683205679 :=
  positive_midpoint (a:=15305072640) (b:=15305318400) (c:=15305441280) (lo:=683195182) (mid:=683205679) (hi:=683210867) (u:=10497) (v:=5188) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305195520=683200484 :=
  positive_midpoint (a:=15305072640) (b:=15305195520) (c:=15305318400) (lo:=683195182) (mid:=683200484) (hi:=683205679) (u:=5302) (v:=5195) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305427458=683210264 :=
  positive_midpoint (a:=15305318400) (b:=15305427458) (c:=15305441280) (lo:=683205679) (mid:=683210264) (hi:=683210867) (u:=4585) (v:=603) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306178560=683242298 :=
  positive_midpoint (a:=15305441280) (b:=15306178560) (c:=15306915840) (lo:=683210867) (mid:=683242298) (hi:=683273692) (u:=31431) (v:=31394) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305809920=683226528 :=
  positive_midpoint (a:=15305441280) (b:=15305809920) (c:=15306178560) (lo:=683210867) (mid:=683226528) (hi:=683242298) (u:=15661) (v:=15770) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305568013=683216219 :=
  positive_midpoint (a:=15305441280) (b:=15305568013) (c:=15305809920) (lo:=683210867) (mid:=683216219) (hi:=683226528) (u:=5352) (v:=10309) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305564160=683216054 :=
  positive_midpoint (a:=15305441280) (b:=15305564160) (c:=15305568013) (lo:=683210867) (mid:=683216054) (hi:=683216219) (u:=5187) (v:=165) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305687040=683221288 :=
  positive_midpoint (a:=15305568013) (b:=15305687040) (c:=15305809920) (lo:=683216219) (mid:=683221288) (hi:=683226528) (u:=5069) (v:=5240) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305989693=683234264 :=
  positive_midpoint (a:=15305809920) (b:=15305989693) (c:=15306178560) (lo:=683226528) (mid:=683234264) (hi:=683242298) (u:=7736) (v:=8034) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15305932800=683231827 :=
  positive_midpoint (a:=15305809920) (b:=15305932800) (c:=15305989693) (lo:=683226528) (mid:=683231827) (hi:=683234264) (u:=5299) (v:=2437) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306055680=683237091 :=
  positive_midpoint (a:=15305989693) (b:=15306055680) (c:=15306178560) (lo:=683234264) (mid:=683237091) (hi:=683242298) (u:=2827) (v:=5207) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306547200=683257974 :=
  positive_midpoint (a:=15306178560) (b:=15306547200) (c:=15306915840) (lo:=683242298) (mid:=683257974) (hi:=683273692) (u:=15676) (v:=15718) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306411397=683252255 :=
  positive_midpoint (a:=15306178560) (b:=15306411397) (c:=15306547200) (lo:=683242298) (mid:=683252255) (hi:=683257974) (u:=9957) (v:=5719) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306301440=683247566 :=
  positive_midpoint (a:=15306178560) (b:=15306301440) (c:=15306411397) (lo:=683242298) (mid:=683247566) (hi:=683252255) (u:=5268) (v:=4689) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306424320=683252774 :=
  positive_midpoint (a:=15306411397) (b:=15306424320) (c:=15306547200) (lo:=683252255) (mid:=683252774) (hi:=683257974) (u:=519) (v:=5200) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306670080=683263223 :=
  positive_midpoint (a:=15306547200) (b:=15306670080) (c:=15306915840) (lo:=683257974) (mid:=683263223) (hi:=683273692) (u:=5249) (v:=10469) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306645687=683262182 :=
  positive_midpoint (a:=15306547200) (b:=15306645687) (c:=15306670080) (lo:=683257974) (mid:=683262182) (hi:=683263223) (u:=4208) (v:=1041) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306792960=683268460 :=
  positive_midpoint (a:=15306670080) (b:=15306792960) (c:=15306915840) (lo:=683263223) (mid:=683268460) (hi:=683273692) (u:=5237) (v:=5232) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank653539FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15301305660:ℕ).primeCounting=683035087 := c1988 h0 h1
theorem rank653537FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15301352486:ℕ).primeCounting=683037074 := c1989 h0 h1
theorem rank653519FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15301773934:ℕ).primeCounting=683054971 := c1994 h0 h1
theorem rank653507FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15302054912:ℕ).primeCounting=683066921 := c1997 h0 h1
theorem rank653503FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15302148574:ℕ).primeCounting=683070879 := c1999 h0 h1
theorem rank653501FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15302195405:ℕ).primeCounting=683072877 := c2000 h0 h1
theorem rank653491FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15302429566:ℕ).primeCounting=683082873 := c2003 h0 h1
theorem rank653473FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15302851074:ℕ).primeCounting=683100823 := c2007 h0 h1
theorem rank653461FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15303132092:ℕ).primeCounting=683112819 := c2011 h0 h1
theorem rank653431FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15303834681:ℕ).primeCounting=683142564 := c2017 h0 h1
theorem rank653363FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15305427457:ℕ).primeCounting=683210264 := c2031 h0 h1
theorem rank653357FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15305568012:ℕ).primeCounting=683216219 := c2034 h0 h1
theorem rank653339FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15305989692:ℕ).primeCounting=683234264 := c2038 h0 h1
theorem rank653321FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15306411396:ℕ).primeCounting=683252255 := c2042 h0 h1
theorem rank653311FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15306645686:ℕ).primeCounting=683262182 := c2045 h0 h1
end ConfirmedCensus15127142400To15630458880
