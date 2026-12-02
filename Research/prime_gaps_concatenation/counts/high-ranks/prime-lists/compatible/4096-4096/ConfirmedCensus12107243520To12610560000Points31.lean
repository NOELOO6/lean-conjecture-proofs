module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12107243520To12610560000Boundaries
import ConfirmedCensus12107243520To12610560000Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12107243520To12610560000
theorem c2016 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259983360=552753685 :=
  positive_midpoint (a:=12257440573) (b:=12259983360) (c:=12262400660) (lo:=552644259) (mid:=552753685) (hi:=552858028) (u:=109426) (v:=104343) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258973262=552710281 :=
  positive_midpoint (a:=12257440573) (b:=12258973262) (c:=12259983360) (lo:=552644259) (mid:=552710281) (hi:=552753685) (u:=66022) (v:=43404) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258017280=552669169 :=
  positive_midpoint (a:=12257440573) (b:=12258017280) (c:=12258973262) (lo:=552644259) (mid:=552669169) (hi:=552710281) (u:=24910) (v:=41112) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257648640=552653337 :=
  positive_midpoint (a:=12257440573) (b:=12257648640) (c:=12258017280) (lo:=552644259) (mid:=552653337) (hi:=552669169) (u:=9078) (v:=15832) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257590820=552650850 :=
  positive_midpoint (a:=12257440573) (b:=12257590820) (c:=12257648640) (lo:=552644259) (mid:=552650850) (hi:=552653337) (u:=6591) (v:=2487) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257525760=552647996 :=
  positive_midpoint (a:=12257440573) (b:=12257525760) (c:=12257590820) (lo:=552644259) (mid:=552647996) (hi:=552650850) (u:=3737) (v:=2854) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257620870=552652150 :=
  positive_midpoint (a:=12257590820) (b:=12257620870) (c:=12257648640) (lo:=552650850) (mid:=552652150) (hi:=552653337) (u:=1300) (v:=1187) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257771520=552658654 :=
  positive_midpoint (a:=12257648640) (b:=12257771520) (c:=12258017280) (lo:=552653337) (mid:=552658654) (hi:=552669169) (u:=5317) (v:=10515) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257771121=552658636 :=
  positive_midpoint (a:=12257648640) (b:=12257771121) (c:=12257771520) (lo:=552653337) (mid:=552658636) (hi:=552658654) (u:=5299) (v:=18) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12257894400=552663963 :=
  positive_midpoint (a:=12257771520) (b:=12257894400) (c:=12258017280) (lo:=552658654) (mid:=552663963) (hi:=552669169) (u:=5309) (v:=5206) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258508800=552690346 :=
  positive_midpoint (a:=12258017280) (b:=12258508800) (c:=12258973262) (lo:=552669169) (mid:=552690346) (hi:=552710281) (u:=21177) (v:=19935) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258263040=552679802 :=
  positive_midpoint (a:=12258017280) (b:=12258263040) (c:=12258508800) (lo:=552669169) (mid:=552679802) (hi:=552690346) (u:=10633) (v:=10544) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258140160=552674549 :=
  positive_midpoint (a:=12258017280) (b:=12258140160) (c:=12258263040) (lo:=552669169) (mid:=552674549) (hi:=552679802) (u:=5380) (v:=5253) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258385920=552685070 :=
  positive_midpoint (a:=12258263040) (b:=12258385920) (c:=12258508800) (lo:=552679802) (mid:=552685070) (hi:=552690346) (u:=5268) (v:=5276) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258754560=552700941 :=
  positive_midpoint (a:=12258508800) (b:=12258754560) (c:=12258973262) (lo:=552690346) (mid:=552700941) (hi:=552710281) (u:=10595) (v:=9340) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258631680=552695677 :=
  positive_midpoint (a:=12258508800) (b:=12258631680) (c:=12258754560) (lo:=552690346) (mid:=552695677) (hi:=552700941) (u:=5331) (v:=5264) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12258877440=552706178 :=
  positive_midpoint (a:=12258754560) (b:=12258877440) (c:=12258973262) (lo:=552700941) (mid:=552706178) (hi:=552710281) (u:=5237) (v:=4103) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259604481=552737506 :=
  positive_midpoint (a:=12258973262) (b:=12259604481) (c:=12259983360) (lo:=552710281) (mid:=552737506) (hi:=552753685) (u:=27225) (v:=16179) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259246080=552722133 :=
  positive_midpoint (a:=12258973262) (b:=12259246080) (c:=12259604481) (lo:=552710281) (mid:=552722133) (hi:=552737506) (u:=11852) (v:=15373) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259123200=552716811 :=
  positive_midpoint (a:=12258973262) (b:=12259123200) (c:=12259246080) (lo:=552710281) (mid:=552716811) (hi:=552722133) (u:=6530) (v:=5322) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259000320=552711464 :=
  positive_midpoint (a:=12258973262) (b:=12259000320) (c:=12259123200) (lo:=552710281) (mid:=552711464) (hi:=552716811) (u:=1183) (v:=5347) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259213719=552720742 :=
  positive_midpoint (a:=12259123200) (b:=12259213719) (c:=12259246080) (lo:=552716811) (mid:=552720742) (hi:=552722133) (u:=3931) (v:=1391) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259491840=552732667 :=
  positive_midpoint (a:=12259246080) (b:=12259491840) (c:=12259604481) (lo:=552722133) (mid:=552732667) (hi:=552737506) (u:=10534) (v:=4839) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259368960=552727398 :=
  positive_midpoint (a:=12259246080) (b:=12259368960) (c:=12259491840) (lo:=552722133) (mid:=552727398) (hi:=552732667) (u:=5265) (v:=5269) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259514303=552733681 :=
  positive_midpoint (a:=12259491840) (b:=12259514303) (c:=12259604481) (lo:=552732667) (mid:=552733681) (hi:=552737506) (u:=1014) (v:=3825) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259844963=552747698 :=
  positive_midpoint (a:=12259604481) (b:=12259844963) (c:=12259983360) (lo:=552737506) (mid:=552747698) (hi:=552753685) (u:=10192) (v:=5987) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259694661=552741253 :=
  positive_midpoint (a:=12259604481) (b:=12259694661) (c:=12259844963) (lo:=552737506) (mid:=552741253) (hi:=552747698) (u:=3747) (v:=6445) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259614720=552737918 :=
  positive_midpoint (a:=12259604481) (b:=12259614720) (c:=12259694661) (lo:=552737506) (mid:=552737918) (hi:=552741253) (u:=412) (v:=3335) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259737600=552743075 :=
  positive_midpoint (a:=12259694661) (b:=12259737600) (c:=12259844963) (lo:=552741253) (mid:=552743075) (hi:=552747698) (u:=1822) (v:=4623) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259875023=552749021 :=
  positive_midpoint (a:=12259844963) (b:=12259875023) (c:=12259983360) (lo:=552747698) (mid:=552749021) (hi:=552753685) (u:=1323) (v:=4664) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259860480=552748378 :=
  positive_midpoint (a:=12259844963) (b:=12259860480) (c:=12259875023) (lo:=552747698) (mid:=552748378) (hi:=552749021) (u:=680) (v:=643) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12259965207=552752905 :=
  positive_midpoint (a:=12259875023) (b:=12259965207) (c:=12259983360) (lo:=552749021) (mid:=552752905) (hi:=552753685) (u:=3884) (v:=780) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261212160=552806744 :=
  positive_midpoint (a:=12259983360) (b:=12261212160) (c:=12262400660) (lo:=552753685) (mid:=552806744) (hi:=552858028) (u:=53059) (v:=51284) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260596528=552780209 :=
  positive_midpoint (a:=12259983360) (b:=12260596528) (c:=12261212160) (lo:=552753685) (mid:=552780209) (hi:=552806744) (u:=26524) (v:=26535) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260352000=552769643 :=
  positive_midpoint (a:=12259983360) (b:=12260352000) (c:=12260596528) (lo:=552753685) (mid:=552769643) (hi:=552780209) (u:=15958) (v:=10566) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260115515=552759435 :=
  positive_midpoint (a:=12259983360) (b:=12260115515) (c:=12260352000) (lo:=552753685) (mid:=552759435) (hi:=552769643) (u:=5750) (v:=10208) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260106240=552759027 :=
  positive_midpoint (a:=12259983360) (b:=12260106240) (c:=12260115515) (lo:=552753685) (mid:=552759027) (hi:=552759435) (u:=5342) (v:=408) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260229120=552764352 :=
  positive_midpoint (a:=12260115515) (b:=12260229120) (c:=12260352000) (lo:=552759435) (mid:=552764352) (hi:=552769643) (u:=4917) (v:=5291) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260506335=552776304 :=
  positive_midpoint (a:=12260352000) (b:=12260506335) (c:=12260596528) (lo:=552769643) (mid:=552776304) (hi:=552780209) (u:=6661) (v:=3905) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260474880=552774957 :=
  positive_midpoint (a:=12260352000) (b:=12260474880) (c:=12260506335) (lo:=552769643) (mid:=552774957) (hi:=552776304) (u:=5314) (v:=1347) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260566463=552778903 :=
  positive_midpoint (a:=12260506335) (b:=12260566463) (c:=12260596528) (lo:=552776304) (mid:=552778903) (hi:=552780209) (u:=2599) (v:=1306) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260927245=552794413 :=
  positive_midpoint (a:=12260596528) (b:=12260927245) (c:=12261212160) (lo:=552780209) (mid:=552794413) (hi:=552806744) (u:=14204) (v:=12331) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260720640=552785636 :=
  positive_midpoint (a:=12260596528) (b:=12260720640) (c:=12260927245) (lo:=552780209) (mid:=552785636) (hi:=552794413) (u:=5427) (v:=8777) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260597760=552780257 :=
  positive_midpoint (a:=12260596528) (b:=12260597760) (c:=12260720640) (lo:=552780209) (mid:=552780257) (hi:=552785636) (u:=48) (v:=5379) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260843520=552790883 :=
  positive_midpoint (a:=12260720640) (b:=12260843520) (c:=12260927245) (lo:=552785636) (mid:=552790883) (hi:=552794413) (u:=5247) (v:=3530) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261089280=552801431 :=
  positive_midpoint (a:=12260927245) (b:=12261089280) (c:=12261212160) (lo:=552794413) (mid:=552801431) (hi:=552806744) (u:=7018) (v:=5313) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12260966400=552796126 :=
  positive_midpoint (a:=12260927245) (b:=12260966400) (c:=12261089280) (lo:=552794413) (mid:=552796126) (hi:=552801431) (u:=1713) (v:=5305) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261107644=552802231 :=
  positive_midpoint (a:=12261089280) (b:=12261107644) (c:=12261212160) (lo:=552801431) (mid:=552802231) (hi:=552806744) (u:=800) (v:=4513) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261829294=552833399 :=
  positive_midpoint (a:=12261212160) (b:=12261829294) (c:=12262400660) (lo:=552806744) (mid:=552833399) (hi:=552858028) (u:=26655) (v:=24629) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261580800=552822586 :=
  positive_midpoint (a:=12261212160) (b:=12261580800) (c:=12261829294) (lo:=552806744) (mid:=552822586) (hi:=552833399) (u:=15842) (v:=10813) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261378253=552813842 :=
  positive_midpoint (a:=12261212160) (b:=12261378253) (c:=12261580800) (lo:=552806744) (mid:=552813842) (hi:=552822586) (u:=7098) (v:=8744) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261335040=552811988 :=
  positive_midpoint (a:=12261212160) (b:=12261335040) (c:=12261378253) (lo:=552806744) (mid:=552811988) (hi:=552813842) (u:=5244) (v:=1854) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261457920=552817311 :=
  positive_midpoint (a:=12261378253) (b:=12261457920) (c:=12261580800) (lo:=552813842) (mid:=552817311) (hi:=552822586) (u:=3469) (v:=5275) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261769153=552830815 :=
  positive_midpoint (a:=12261580800) (b:=12261769153) (c:=12261829294) (lo:=552822586) (mid:=552830815) (hi:=552833399) (u:=8229) (v:=2584) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261703680=552827929 :=
  positive_midpoint (a:=12261580800) (b:=12261703680) (c:=12261769153) (lo:=552822586) (mid:=552827929) (hi:=552830815) (u:=5343) (v:=2886) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261826560=552833290 :=
  positive_midpoint (a:=12261769153) (b:=12261826560) (c:=12261829294) (lo:=552830815) (mid:=552833290) (hi:=552833399) (u:=2475) (v:=109) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12262072320=552843835 :=
  positive_midpoint (a:=12261829294) (b:=12262072320) (c:=12262400660) (lo:=552833399) (mid:=552843835) (hi:=552858028) (u:=10436) (v:=14193) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261949440=552838548 :=
  positive_midpoint (a:=12261829294) (b:=12261949440) (c:=12262072320) (lo:=552833399) (mid:=552838548) (hi:=552843835) (u:=5149) (v:=5287) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12261919506=552837294 :=
  positive_midpoint (a:=12261829294) (b:=12261919506) (c:=12261949440) (lo:=552833399) (mid:=552837294) (hi:=552838548) (u:=3895) (v:=1254) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12262009719=552841146 :=
  positive_midpoint (a:=12261949440) (b:=12262009719) (c:=12262072320) (lo:=552838548) (mid:=552841146) (hi:=552843835) (u:=2598) (v:=2689) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12262195200=552849181 :=
  positive_midpoint (a:=12262072320) (b:=12262195200) (c:=12262400660) (lo:=552843835) (mid:=552849181) (hi:=552858028) (u:=5346) (v:=8847) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12262130006=552846364 :=
  positive_midpoint (a:=12262072320) (b:=12262130006) (c:=12262195200) (lo:=552843835) (mid:=552846364) (hi:=552849181) (u:=2529) (v:=2817) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12262318080=552854515 :=
  positive_midpoint (a:=12262195200) (b:=12262318080) (c:=12262400660) (lo:=552849181) (mid:=552854515) (hi:=552858028) (u:=5334) (v:=3513) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank815831FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12257440572:ℕ).primeCounting=552644259 := c1984 h0 h1
theorem rank815821FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12257590819:ℕ).primeCounting=552650850 := c1986 h0 h1
theorem rank815819FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12257620869:ℕ).primeCounting=552652150 := c1987 h0 h1
theorem rank815809FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12257771120:ℕ).primeCounting=552658636 := c1989 h0 h1
theorem rank815729FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12258973261:ℕ).primeCounting=552710281 := c2000 h0 h1
theorem rank815713FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259213718:ℕ).primeCounting=552720742 := c2003 h0 h1
theorem rank815693FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259514302:ℕ).primeCounting=552733681 := c2007 h0 h1
theorem rank815687FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259604480:ℕ).primeCounting=552737506 := c2008 h0 h1
theorem rank815681FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259694660:ℕ).primeCounting=552741253 := c2010 h0 h1
theorem rank815671FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259844962:ℕ).primeCounting=552747698 := c2012 h0 h1
theorem rank815669FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259875022:ℕ).primeCounting=552749021 := c2014 h0 h1
theorem rank815663FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12259965206:ℕ).primeCounting=552752905 := c2015 h0 h1
theorem rank815653FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12260115514:ℕ).primeCounting=552759435 := c2018 h0 h1
theorem rank815627FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12260506334:ℕ).primeCounting=552776304 := c2022 h0 h1
theorem rank815623FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12260566462:ℕ).primeCounting=552778903 := c2023 h0 h1
theorem rank815621FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12260596527:ℕ).primeCounting=552780209 := c2024 h0 h1
theorem rank815599FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12260927244:ℕ).primeCounting=552794413 := c2028 h0 h1
theorem rank815587FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12261107643:ℕ).primeCounting=552802231 := c2031 h0 h1
theorem rank815569FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12261378252:ℕ).primeCounting=552813842 := c2034 h0 h1
theorem rank815543FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12261769152:ℕ).primeCounting=552830815 := c2038 h0 h1
theorem rank815539FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12261829293:ℕ).primeCounting=552833399 := c2040 h0 h1
theorem rank815533FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12261919505:ℕ).primeCounting=552837294 := c2041 h0 h1
theorem rank815527FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12262009718:ℕ).primeCounting=552841146 := c2043 h0 h1
theorem rank815519FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12262130005:ℕ).primeCounting=552846364 := c2045 h0 h1
end ConfirmedCensus12107243520To12610560000
