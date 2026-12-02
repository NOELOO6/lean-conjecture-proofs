module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38279700480To38783016960Boundaries
import ConfirmedCensus38279700480To38783016960Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem c2016 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512680960=1650985041 :=
  positive_midpoint (a:=38508994560) (b:=38512680960) (c:=38516244480) (lo:=1650833451) (mid:=1650985041) (hi:=1651131705) (u:=151590) (v:=146664) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510861989=1650910117 :=
  positive_midpoint (a:=38508994560) (b:=38510861989) (c:=38512680960) (lo:=1650833451) (mid:=1650910117) (hi:=1650985041) (u:=76666) (v:=74924) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509977600=1650873821 :=
  positive_midpoint (a:=38508994560) (b:=38509977600) (c:=38510861989) (lo:=1650833451) (mid:=1650873821) (hi:=1650910117) (u:=40370) (v:=36296) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509486080=1650853715 :=
  positive_midpoint (a:=38508994560) (b:=38509486080) (c:=38509977600) (lo:=1650833451) (mid:=1650853715) (hi:=1650873821) (u:=20264) (v:=20106) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509240320=1650843584 :=
  positive_midpoint (a:=38508994560) (b:=38509240320) (c:=38509486080) (lo:=1650833451) (mid:=1650843584) (hi:=1650853715) (u:=10133) (v:=10131) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509117440=1650838489 :=
  positive_midpoint (a:=38508994560) (b:=38509117440) (c:=38509240320) (lo:=1650833451) (mid:=1650838489) (hi:=1650843584) (u:=5038) (v:=5095) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509363200=1650848642 :=
  positive_midpoint (a:=38509240320) (b:=38509363200) (c:=38509486080) (lo:=1650843584) (mid:=1650848642) (hi:=1650853715) (u:=5058) (v:=5073) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509731840=1650863708 :=
  positive_midpoint (a:=38509486080) (b:=38509731840) (c:=38509977600) (lo:=1650853715) (mid:=1650863708) (hi:=1650873821) (u:=9993) (v:=10113) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509608960=1650858704 :=
  positive_midpoint (a:=38509486080) (b:=38509608960) (c:=38509731840) (lo:=1650853715) (mid:=1650858704) (hi:=1650863708) (u:=4989) (v:=5004) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38509854720=1650868771 :=
  positive_midpoint (a:=38509731840) (b:=38509854720) (c:=38509977600) (lo:=1650863708) (mid:=1650868771) (hi:=1650873821) (u:=5063) (v:=5050) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510469120=1650893970 :=
  positive_midpoint (a:=38509977600) (b:=38510469120) (c:=38510861989) (lo:=1650873821) (mid:=1650893970) (hi:=1650910117) (u:=20149) (v:=16147) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510223360=1650883982 :=
  positive_midpoint (a:=38509977600) (b:=38510223360) (c:=38510469120) (lo:=1650873821) (mid:=1650883982) (hi:=1650893970) (u:=10161) (v:=9988) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510100480=1650878851 :=
  positive_midpoint (a:=38509977600) (b:=38510100480) (c:=38510223360) (lo:=1650873821) (mid:=1650878851) (hi:=1650883982) (u:=5030) (v:=5131) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510346240=1650888978 :=
  positive_midpoint (a:=38510223360) (b:=38510346240) (c:=38510469120) (lo:=1650883982) (mid:=1650888978) (hi:=1650893970) (u:=4996) (v:=4992) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510714880=1650904123 :=
  positive_midpoint (a:=38510469120) (b:=38510714880) (c:=38510861989) (lo:=1650893970) (mid:=1650904123) (hi:=1650910117) (u:=10153) (v:=5994) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510592000=1650899021 :=
  positive_midpoint (a:=38510469120) (b:=38510592000) (c:=38510714880) (lo:=1650893970) (mid:=1650899021) (hi:=1650904123) (u:=5051) (v:=5102) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510837760=1650909123 :=
  positive_midpoint (a:=38510714880) (b:=38510837760) (c:=38510861989) (lo:=1650904123) (mid:=1650909123) (hi:=1650910117) (u:=5000) (v:=994) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511820800=1650949626 :=
  positive_midpoint (a:=38510861989) (b:=38511820800) (c:=38512680960) (lo:=1650910117) (mid:=1650949626) (hi:=1650985041) (u:=39509) (v:=35415) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511329280=1650929295 :=
  positive_midpoint (a:=38510861989) (b:=38511329280) (c:=38511820800) (lo:=1650910117) (mid:=1650929295) (hi:=1650949626) (u:=19178) (v:=20331) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511083520=1650919276 :=
  positive_midpoint (a:=38510861989) (b:=38511083520) (c:=38511329280) (lo:=1650910117) (mid:=1650919276) (hi:=1650929295) (u:=9159) (v:=10019) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38510960640=1650914193 :=
  positive_midpoint (a:=38510861989) (b:=38510960640) (c:=38511083520) (lo:=1650910117) (mid:=1650914193) (hi:=1650919276) (u:=4076) (v:=5083) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511206400=1650924305 :=
  positive_midpoint (a:=38511083520) (b:=38511206400) (c:=38511329280) (lo:=1650919276) (mid:=1650924305) (hi:=1650929295) (u:=5029) (v:=4990) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511575040=1650939463 :=
  positive_midpoint (a:=38511329280) (b:=38511575040) (c:=38511820800) (lo:=1650929295) (mid:=1650939463) (hi:=1650949626) (u:=10168) (v:=10163) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511452160=1650934377 :=
  positive_midpoint (a:=38511329280) (b:=38511452160) (c:=38511575040) (lo:=1650929295) (mid:=1650934377) (hi:=1650939463) (u:=5082) (v:=5086) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511697920=1650944576 :=
  positive_midpoint (a:=38511575040) (b:=38511697920) (c:=38511820800) (lo:=1650939463) (mid:=1650944576) (hi:=1650949626) (u:=5113) (v:=5050) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512312320=1650969851 :=
  positive_midpoint (a:=38511820800) (b:=38512312320) (c:=38512680960) (lo:=1650949626) (mid:=1650969851) (hi:=1650985041) (u:=20225) (v:=15190) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512066560=1650959675 :=
  positive_midpoint (a:=38511820800) (b:=38512066560) (c:=38512312320) (lo:=1650949626) (mid:=1650959675) (hi:=1650969851) (u:=10049) (v:=10176) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38511943680=1650954621 :=
  positive_midpoint (a:=38511820800) (b:=38511943680) (c:=38512066560) (lo:=1650949626) (mid:=1650954621) (hi:=1650959675) (u:=4995) (v:=5054) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512189440=1650964792 :=
  positive_midpoint (a:=38512066560) (b:=38512189440) (c:=38512312320) (lo:=1650959675) (mid:=1650964792) (hi:=1650969851) (u:=5117) (v:=5059) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512435200=1650974909 :=
  positive_midpoint (a:=38512312320) (b:=38512435200) (c:=38512680960) (lo:=1650969851) (mid:=1650974909) (hi:=1650985041) (u:=5058) (v:=10132) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512345133=1650971230 :=
  positive_midpoint (a:=38512312320) (b:=38512345133) (c:=38512435200) (lo:=1650969851) (mid:=1650971230) (hi:=1650974909) (u:=1379) (v:=3679) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512558080=1650980009 :=
  positive_midpoint (a:=38512435200) (b:=38512558080) (c:=38512680960) (lo:=1650974909) (mid:=1650980009) (hi:=1650985041) (u:=5100) (v:=5032) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514524160=1651060804 :=
  positive_midpoint (a:=38512680960) (b:=38514524160) (c:=38516244480) (lo:=1650985041) (mid:=1651060804) (hi:=1651131705) (u:=75763) (v:=70901) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513664000=1651025402 :=
  positive_midpoint (a:=38512680960) (b:=38513664000) (c:=38514524160) (lo:=1650985041) (mid:=1651025402) (hi:=1651060804) (u:=40361) (v:=35402) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513172480=1651005204 :=
  positive_midpoint (a:=38512680960) (b:=38513172480) (c:=38513664000) (lo:=1650985041) (mid:=1651005204) (hi:=1651025402) (u:=20163) (v:=20198) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512926720=1650995053 :=
  positive_midpoint (a:=38512680960) (b:=38512926720) (c:=38513172480) (lo:=1650985041) (mid:=1650995053) (hi:=1651005204) (u:=10012) (v:=10151) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38512803840=1650990075 :=
  positive_midpoint (a:=38512680960) (b:=38512803840) (c:=38512926720) (lo:=1650985041) (mid:=1650990075) (hi:=1650995053) (u:=5034) (v:=4978) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513049600=1651000079 :=
  positive_midpoint (a:=38512926720) (b:=38513049600) (c:=38513172480) (lo:=1650995053) (mid:=1651000079) (hi:=1651005204) (u:=5026) (v:=5125) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513418240=1651015341 :=
  positive_midpoint (a:=38513172480) (b:=38513418240) (c:=38513664000) (lo:=1651005204) (mid:=1651015341) (hi:=1651025402) (u:=10137) (v:=10061) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513295360=1651010277 :=
  positive_midpoint (a:=38513172480) (b:=38513295360) (c:=38513418240) (lo:=1651005204) (mid:=1651010277) (hi:=1651015341) (u:=5073) (v:=5064) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513541120=1651020413 :=
  positive_midpoint (a:=38513418240) (b:=38513541120) (c:=38513664000) (lo:=1651015341) (mid:=1651020413) (hi:=1651025402) (u:=5072) (v:=4989) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514155520=1651045629 :=
  positive_midpoint (a:=38513664000) (b:=38514155520) (c:=38514524160) (lo:=1651025402) (mid:=1651045629) (hi:=1651060804) (u:=20227) (v:=15175) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513909760=1651035477 :=
  positive_midpoint (a:=38513664000) (b:=38513909760) (c:=38514155520) (lo:=1651025402) (mid:=1651035477) (hi:=1651045629) (u:=10075) (v:=10152) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38513786880=1651030446 :=
  positive_midpoint (a:=38513664000) (b:=38513786880) (c:=38513909760) (lo:=1651025402) (mid:=1651030446) (hi:=1651035477) (u:=5044) (v:=5031) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514032640=1651040543 :=
  positive_midpoint (a:=38513909760) (b:=38514032640) (c:=38514155520) (lo:=1651035477) (mid:=1651040543) (hi:=1651045629) (u:=5066) (v:=5086) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514401280=1651055700 :=
  positive_midpoint (a:=38514155520) (b:=38514401280) (c:=38514524160) (lo:=1651045629) (mid:=1651055700) (hi:=1651060804) (u:=10071) (v:=5104) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514278400=1651050655 :=
  positive_midpoint (a:=38514155520) (b:=38514278400) (c:=38514401280) (lo:=1651045629) (mid:=1651050655) (hi:=1651055700) (u:=5026) (v:=5045) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514421726=1651056573 :=
  positive_midpoint (a:=38514401280) (b:=38514421726) (c:=38514524160) (lo:=1651055700) (mid:=1651056573) (hi:=1651060804) (u:=873) (v:=4231) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515384320=1651096447 :=
  positive_midpoint (a:=38514524160) (b:=38515384320) (c:=38516244480) (lo:=1651060804) (mid:=1651096447) (hi:=1651131705) (u:=35643) (v:=35258) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515015079=1651081207 :=
  positive_midpoint (a:=38514524160) (b:=38515015079) (c:=38515384320) (lo:=1651060804) (mid:=1651081207) (hi:=1651096447) (u:=20403) (v:=15240) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514769920=1651070992 :=
  positive_midpoint (a:=38514524160) (b:=38514769920) (c:=38515015079) (lo:=1651060804) (mid:=1651070992) (hi:=1651081207) (u:=10188) (v:=10215) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514647040=1651065969 :=
  positive_midpoint (a:=38514524160) (b:=38514647040) (c:=38514769920) (lo:=1651060804) (mid:=1651065969) (hi:=1651070992) (u:=5165) (v:=5023) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38514892800=1651076117 :=
  positive_midpoint (a:=38514769920) (b:=38514892800) (c:=38515015079) (lo:=1651070992) (mid:=1651076117) (hi:=1651081207) (u:=5125) (v:=5090) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515138560=1651086406 :=
  positive_midpoint (a:=38515015079) (b:=38515138560) (c:=38515384320) (lo:=1651081207) (mid:=1651086406) (hi:=1651096447) (u:=5199) (v:=10041) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515015680=1651081235 :=
  positive_midpoint (a:=38515015079) (b:=38515015680) (c:=38515138560) (lo:=1651081207) (mid:=1651081235) (hi:=1651086406) (u:=28) (v:=5171) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515261440=1651091381 :=
  positive_midpoint (a:=38515138560) (b:=38515261440) (c:=38515384320) (lo:=1651086406) (mid:=1651091381) (hi:=1651096447) (u:=4975) (v:=5066) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515875840=1651116490 :=
  positive_midpoint (a:=38515384320) (b:=38515875840) (c:=38516244480) (lo:=1651096447) (mid:=1651116490) (hi:=1651131705) (u:=20043) (v:=15215) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515630080=1651106501 :=
  positive_midpoint (a:=38515384320) (b:=38515630080) (c:=38515875840) (lo:=1651096447) (mid:=1651106501) (hi:=1651116490) (u:=10054) (v:=9989) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515507200=1651101404 :=
  positive_midpoint (a:=38515384320) (b:=38515507200) (c:=38515630080) (lo:=1651096447) (mid:=1651101404) (hi:=1651106501) (u:=4957) (v:=5097) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515752960=1651111542 :=
  positive_midpoint (a:=38515630080) (b:=38515752960) (c:=38515875840) (lo:=1651106501) (mid:=1651111542) (hi:=1651116490) (u:=5041) (v:=4948) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38516121600=1651126581 :=
  positive_midpoint (a:=38515875840) (b:=38516121600) (c:=38516244480) (lo:=1651116490) (mid:=1651126581) (hi:=1651131705) (u:=10091) (v:=5124) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38515998720=1651121522 :=
  positive_midpoint (a:=38515875840) (b:=38515998720) (c:=38516121600) (lo:=1651116490) (mid:=1651121522) (hi:=1651126581) (u:=5032) (v:=5059) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38516201841=1651129924 :=
  positive_midpoint (a:=38516121600) (b:=38516201841) (c:=38516244480) (lo:=1651126581) (mid:=1651129924) (hi:=1651131705) (u:=3343) (v:=1781) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank259667FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38510861988:ℕ).primeCounting=1650910117 := c2000 h0 h1
theorem rank259657FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38512345132:ℕ).primeCounting=1650971230 := c2013 h0 h1
theorem rank259643FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38514421725:ℕ).primeCounting=1651056573 := c2031 h0 h1
theorem rank259639FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38515015078:ℕ).primeCounting=1651081207 := c2036 h0 h1
theorem rank259631FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38516201840:ℕ).primeCounting=1651129924 := c2047 h0 h1
end ConfirmedCensus38279700480To38783016960
