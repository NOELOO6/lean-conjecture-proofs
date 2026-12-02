module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c2016 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328950265=769264085 :=
  positive_midpoint (a:=17325957120) (b:=17328950265) (c:=17331978240) (lo:=769136918) (mid:=769264085) (hi:=769392393) (u:=127167) (v:=128308) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327431680=769199709 :=
  positive_midpoint (a:=17325957120) (b:=17327431680) (c:=17328950265) (lo:=769136918) (mid:=769199709) (hi:=769264085) (u:=62791) (v:=64376) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326608300=769164693 :=
  positive_midpoint (a:=17325957120) (b:=17326608300) (c:=17327431680) (lo:=769136918) (mid:=769164693) (hi:=769199709) (u:=27775) (v:=35016) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326428175=769156965 :=
  positive_midpoint (a:=17325957120) (b:=17326428175) (c:=17326608300) (lo:=769136918) (mid:=769156965) (hi:=769164693) (u:=20047) (v:=7728) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326202880=769147396 :=
  positive_midpoint (a:=17325957120) (b:=17326202880) (c:=17326428175) (lo:=769136918) (mid:=769147396) (hi:=769156965) (u:=10478) (v:=9569) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326080000=769142194 :=
  positive_midpoint (a:=17325957120) (b:=17326080000) (c:=17326202880) (lo:=769136918) (mid:=769142194) (hi:=769147396) (u:=5276) (v:=5202) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326325760=769152621 :=
  positive_midpoint (a:=17326202880) (b:=17326325760) (c:=17326428175) (lo:=769147396) (mid:=769152621) (hi:=769156965) (u:=5225) (v:=4344) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326488216=769159545 :=
  positive_midpoint (a:=17326428175) (b:=17326488216) (c:=17326608300) (lo:=769156965) (mid:=769159545) (hi:=769164693) (u:=2580) (v:=5148) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326448640=769157880 :=
  positive_midpoint (a:=17326428175) (b:=17326448640) (c:=17326488216) (lo:=769156965) (mid:=769157880) (hi:=769159545) (u:=915) (v:=1665) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326571520=769163132 :=
  positive_midpoint (a:=17326488216) (b:=17326571520) (c:=17326608300) (lo:=769159545) (mid:=769163132) (hi:=769164693) (u:=3587) (v:=1561) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327063040=769184067 :=
  positive_midpoint (a:=17326608300) (b:=17327063040) (c:=17327431680) (lo:=769164693) (mid:=769184067) (hi:=769199709) (u:=19374) (v:=15642) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326817280=769173587 :=
  positive_midpoint (a:=17326608300) (b:=17326817280) (c:=17327063040) (lo:=769164693) (mid:=769173587) (hi:=769184067) (u:=8894) (v:=10480) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326694400=769168314 :=
  positive_midpoint (a:=17326608300) (b:=17326694400) (c:=17326817280) (lo:=769164693) (mid:=769168314) (hi:=769173587) (u:=3621) (v:=5273) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17326940160=769178839 :=
  positive_midpoint (a:=17326817280) (b:=17326940160) (c:=17327063040) (lo:=769173587) (mid:=769178839) (hi:=769184067) (u:=5252) (v:=5228) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327308800=769194522 :=
  positive_midpoint (a:=17327063040) (b:=17327308800) (c:=17327431680) (lo:=769184067) (mid:=769194522) (hi:=769199709) (u:=10455) (v:=5187) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327185920=769189324 :=
  positive_midpoint (a:=17327063040) (b:=17327185920) (c:=17327308800) (lo:=769184067) (mid:=769189324) (hi:=769194522) (u:=5257) (v:=5198) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327328837=769195341 :=
  positive_midpoint (a:=17327308800) (b:=17327328837) (c:=17327431680) (lo:=769194522) (mid:=769195341) (hi:=769199709) (u:=819) (v:=4368) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328168960=769230979 :=
  positive_midpoint (a:=17327431680) (b:=17328168960) (c:=17328950265) (lo:=769199709) (mid:=769230979) (hi:=769264085) (u:=31270) (v:=33106) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327800320=769215373 :=
  positive_midpoint (a:=17327431680) (b:=17327800320) (c:=17328168960) (lo:=769199709) (mid:=769215373) (hi:=769230979) (u:=15664) (v:=15606) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327677440=769210117 :=
  positive_midpoint (a:=17327431680) (b:=17327677440) (c:=17327800320) (lo:=769199709) (mid:=769210117) (hi:=769215373) (u:=10408) (v:=5256) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327554560=769204877 :=
  positive_midpoint (a:=17327431680) (b:=17327554560) (c:=17327677440) (lo:=769199709) (mid:=769204877) (hi:=769210117) (u:=5168) (v:=5240) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327689128=769210625 :=
  positive_midpoint (a:=17327677440) (b:=17327689128) (c:=17327800320) (lo:=769210117) (mid:=769210625) (hi:=769215373) (u:=508) (v:=4748) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328046080=769225761 :=
  positive_midpoint (a:=17327800320) (b:=17328046080) (c:=17328168960) (lo:=769215373) (mid:=769225761) (hi:=769230979) (u:=10388) (v:=5218) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17327923200=769220526 :=
  positive_midpoint (a:=17327800320) (b:=17327923200) (c:=17328046080) (lo:=769215373) (mid:=769220526) (hi:=769225761) (u:=5153) (v:=5235) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328109486=769228434 :=
  positive_midpoint (a:=17328046080) (b:=17328109486) (c:=17328168960) (lo:=769225761) (mid:=769228434) (hi:=769230979) (u:=2673) (v:=2545) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328589921=769248821 :=
  positive_midpoint (a:=17328168960) (b:=17328589921) (c:=17328950265) (lo:=769230979) (mid:=769248821) (hi:=769264085) (u:=17842) (v:=15264) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328414720=769241357 :=
  positive_midpoint (a:=17328168960) (b:=17328414720) (c:=17328589921) (lo:=769230979) (mid:=769241357) (hi:=769248821) (u:=10378) (v:=7464) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328291840=769236190 :=
  positive_midpoint (a:=17328168960) (b:=17328291840) (c:=17328414720) (lo:=769230979) (mid:=769236190) (hi:=769241357) (u:=5211) (v:=5167) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328537600=769246591 :=
  positive_midpoint (a:=17328414720) (b:=17328537600) (c:=17328589921) (lo:=769241357) (mid:=769246591) (hi:=769248821) (u:=5234) (v:=2230) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328783360=769256954 :=
  positive_midpoint (a:=17328589921) (b:=17328783360) (c:=17328950265) (lo:=769248821) (mid:=769256954) (hi:=769264085) (u:=8133) (v:=7131) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328660480=769251788 :=
  positive_midpoint (a:=17328589921) (b:=17328660480) (c:=17328783360) (lo:=769248821) (mid:=769251788) (hi:=769256954) (u:=2967) (v:=5166) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17328906240=769262185 :=
  positive_midpoint (a:=17328783360) (b:=17328906240) (c:=17328950265) (lo:=769256954) (mid:=769262185) (hi:=769264085) (u:=5231) (v:=1900) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330380800=769324849 :=
  positive_midpoint (a:=17328950265) (b:=17330380800) (c:=17331978240) (lo:=769264085) (mid:=769324849) (hi:=769392393) (u:=60764) (v:=67544) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329643520=769293498 :=
  positive_midpoint (a:=17328950265) (b:=17329643520) (c:=17330380800) (lo:=769264085) (mid:=769293498) (hi:=769324849) (u:=29413) (v:=31351) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329152000=769272649 :=
  positive_midpoint (a:=17328950265) (b:=17329152000) (c:=17329643520) (lo:=769264085) (mid:=769272649) (hi:=769293498) (u:=8564) (v:=20849) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329029120=769267473 :=
  positive_midpoint (a:=17328950265) (b:=17329029120) (c:=17329152000) (lo:=769264085) (mid:=769267473) (hi:=769272649) (u:=3388) (v:=5176) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329010323=769266678 :=
  positive_midpoint (a:=17328950265) (b:=17329010323) (c:=17329029120) (lo:=769264085) (mid:=769266678) (hi:=769267473) (u:=2593) (v:=795) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329130442=769271785 :=
  positive_midpoint (a:=17329029120) (b:=17329130442) (c:=17329152000) (lo:=769267473) (mid:=769271785) (hi:=769272649) (u:=4312) (v:=864) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329397760=769283042 :=
  positive_midpoint (a:=17329152000) (b:=17329397760) (c:=17329643520) (lo:=769272649) (mid:=769283042) (hi:=769293498) (u:=10393) (v:=10456) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329274880=769277840 :=
  positive_midpoint (a:=17329152000) (b:=17329274880) (c:=17329397760) (lo:=769272649) (mid:=769277840) (hi:=769283042) (u:=5191) (v:=5202) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329520640=769288244 :=
  positive_midpoint (a:=17329397760) (b:=17329520640) (c:=17329643520) (lo:=769283042) (mid:=769288244) (hi:=769293498) (u:=5202) (v:=5254) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330012160=769309180 :=
  positive_midpoint (a:=17329643520) (b:=17330012160) (c:=17330380800) (lo:=769293498) (mid:=769309180) (hi:=769324849) (u:=15682) (v:=15669) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329766400=769298795 :=
  positive_midpoint (a:=17329643520) (b:=17329766400) (c:=17330012160) (lo:=769293498) (mid:=769298795) (hi:=769309180) (u:=5297) (v:=10385) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329731060=769297274 :=
  positive_midpoint (a:=17329643520) (b:=17329731060) (c:=17329766400) (lo:=769293498) (mid:=769297274) (hi:=769298795) (u:=3776) (v:=1521) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17329889280=769303983 :=
  positive_midpoint (a:=17329766400) (b:=17329889280) (c:=17330012160) (lo:=769298795) (mid:=769303983) (hi:=769309180) (u:=5188) (v:=5197) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330135040=769314447 :=
  positive_midpoint (a:=17330012160) (b:=17330135040) (c:=17330380800) (lo:=769309180) (mid:=769314447) (hi:=769324849) (u:=5267) (v:=10402) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330031385=769310020 :=
  positive_midpoint (a:=17330012160) (b:=17330031385) (c:=17330135040) (lo:=769309180) (mid:=769310020) (hi:=769314447) (u:=840) (v:=4427) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330257920=769319721 :=
  positive_midpoint (a:=17330135040) (b:=17330257920) (c:=17330380800) (lo:=769314447) (mid:=769319721) (hi:=769324849) (u:=5274) (v:=5128) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331118080=769356002 :=
  positive_midpoint (a:=17330380800) (b:=17331118080) (c:=17331978240) (lo:=769324849) (mid:=769356002) (hi:=769392393) (u:=31153) (v:=36391) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330752207=769340533 :=
  positive_midpoint (a:=17330380800) (b:=17330752207) (c:=17331118080) (lo:=769324849) (mid:=769340533) (hi:=769356002) (u:=15684) (v:=15469) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330626560=769335214 :=
  positive_midpoint (a:=17330380800) (b:=17330626560) (c:=17330752207) (lo:=769324849) (mid:=769335214) (hi:=769340533) (u:=10365) (v:=5319) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330503680=769329996 :=
  positive_midpoint (a:=17330380800) (b:=17330503680) (c:=17330626560) (lo:=769324849) (mid:=769329996) (hi:=769335214) (u:=5147) (v:=5218) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330749440=769340410 :=
  positive_midpoint (a:=17330626560) (b:=17330749440) (c:=17330752207) (lo:=769335214) (mid:=769340410) (hi:=769340533) (u:=5196) (v:=123) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330872320=769345668 :=
  positive_midpoint (a:=17330752207) (b:=17330872320) (c:=17331118080) (lo:=769340533) (mid:=769345668) (hi:=769356002) (u:=5135) (v:=10334) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330812278=769343130 :=
  positive_midpoint (a:=17330752207) (b:=17330812278) (c:=17330872320) (lo:=769340533) (mid:=769343130) (hi:=769345668) (u:=2597) (v:=2538) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17330995200=769350880 :=
  positive_midpoint (a:=17330872320) (b:=17330995200) (c:=17331118080) (lo:=769345668) (mid:=769350880) (hi:=769356002) (u:=5212) (v:=5122) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331609600=769376797 :=
  positive_midpoint (a:=17331118080) (b:=17331609600) (c:=17331978240) (lo:=769356002) (mid:=769376797) (hi:=769392393) (u:=20795) (v:=15596) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331363840=769366421 :=
  positive_midpoint (a:=17331118080) (b:=17331363840) (c:=17331609600) (lo:=769356002) (mid:=769366421) (hi:=769376797) (u:=10419) (v:=10376) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331240960=769361282 :=
  positive_midpoint (a:=17331118080) (b:=17331240960) (c:=17331363840) (lo:=769356002) (mid:=769361282) (hi:=769366421) (u:=5280) (v:=5139) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331486720=769371632 :=
  positive_midpoint (a:=17331363840) (b:=17331486720) (c:=17331609600) (lo:=769366421) (mid:=769371632) (hi:=769376797) (u:=5211) (v:=5165) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331732480=769382058 :=
  positive_midpoint (a:=17331609600) (b:=17331732480) (c:=17331978240) (lo:=769376797) (mid:=769382058) (hi:=769392393) (u:=5261) (v:=10335) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331713396=769381180 :=
  positive_midpoint (a:=17331609600) (b:=17331713396) (c:=17331732480) (lo:=769376797) (mid:=769381180) (hi:=769382058) (u:=4383) (v:=878) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331855360=769387223 :=
  positive_midpoint (a:=17331732480) (b:=17331855360) (c:=17331978240) (lo:=769382058) (mid:=769387223) (hi:=769392393) (u:=5165) (v:=5170) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank577153FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17326428174:ℕ).primeCounting=769156965 := c1988 h0 h1
theorem rank577151FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17326488215:ℕ).primeCounting=769159545 := c1990 h0 h1
theorem rank577147FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17326608299:ℕ).primeCounting=769164693 := c1992 h0 h1
theorem rank577123FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17327328836:ℕ).primeCounting=769195341 := c1999 h0 h1
theorem rank577111FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17327689127:ℕ).primeCounting=769210625 := c2003 h0 h1
theorem rank577097FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17328109485:ℕ).primeCounting=769228434 := c2007 h0 h1
theorem rank577081FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17328589920:ℕ).primeCounting=769248821 := c2012 h0 h1
theorem rank577069FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17328950264:ℕ).primeCounting=769264085 := c2016 h0 h1
theorem rank577067FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17329010322:ℕ).primeCounting=769266678 := c2017 h0 h1
theorem rank577063FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17329130441:ℕ).primeCounting=769271785 := c2019 h0 h1
theorem rank577043FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17329731059:ℕ).primeCounting=769297274 := c2025 h0 h1
theorem rank577033FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17330031384:ℕ).primeCounting=769310020 := c2029 h0 h1
theorem rank577009FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17330752206:ℕ).primeCounting=769340533 := c2036 h0 h1
theorem rank577007FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17330812277:ℕ).primeCounting=769343130 := c2037 h0 h1
theorem rank576977FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17331713395:ℕ).primeCounting=769381180 := c2045 h0 h1
end ConfirmedCensus17140408320To17643724800
