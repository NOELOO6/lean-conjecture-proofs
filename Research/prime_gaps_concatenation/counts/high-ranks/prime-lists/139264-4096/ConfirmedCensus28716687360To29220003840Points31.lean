module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Boundaries
import ConfirmedCensus28716687360To29220003840Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem c2016 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937748480=1255943551 :=
  positive_midpoint (a:=28934553600) (b:=28937748480) (c:=28941312000) (lo:=1255810840) (mid:=1255943551) (hi:=1256091651) (u:=132711) (v:=148100) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936151040=1255877162 :=
  positive_midpoint (a:=28934553600) (b:=28936151040) (c:=28937748480) (lo:=1255810840) (mid:=1255877162) (hi:=1255943551) (u:=66322) (v:=66389) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935268910=1255840517 :=
  positive_midpoint (a:=28934553600) (b:=28935268910) (c:=28936151040) (lo:=1255810840) (mid:=1255840517) (hi:=1255877162) (u:=29677) (v:=36645) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28934922240=1255826118 :=
  positive_midpoint (a:=28934553600) (b:=28934922240) (c:=28935268910) (lo:=1255810840) (mid:=1255826118) (hi:=1255840517) (u:=15278) (v:=14399) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28934676480=1255815982 :=
  positive_midpoint (a:=28934553600) (b:=28934676480) (c:=28934922240) (lo:=1255810840) (mid:=1255815982) (hi:=1255826118) (u:=5142) (v:=10136) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28934599126=1255812710 :=
  positive_midpoint (a:=28934553600) (b:=28934599126) (c:=28934676480) (lo:=1255810840) (mid:=1255812710) (hi:=1255815982) (u:=1870) (v:=3272) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28934799360=1255821006 :=
  positive_midpoint (a:=28934676480) (b:=28934799360) (c:=28934922240) (lo:=1255815982) (mid:=1255821006) (hi:=1255826118) (u:=5024) (v:=5112) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935101461=1255833587 :=
  positive_midpoint (a:=28934922240) (b:=28935101461) (c:=28935268910) (lo:=1255826118) (mid:=1255833587) (hi:=1255840517) (u:=7469) (v:=6930) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935045120=1255831192 :=
  positive_midpoint (a:=28934922240) (b:=28935045120) (c:=28935101461) (lo:=1255826118) (mid:=1255831192) (hi:=1255833587) (u:=5074) (v:=2395) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935168000=1255836312 :=
  positive_midpoint (a:=28935101461) (b:=28935168000) (c:=28935268910) (lo:=1255833587) (mid:=1255836312) (hi:=1255840517) (u:=2725) (v:=4205) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935659520=1255856760 :=
  positive_midpoint (a:=28935268910) (b:=28935659520) (c:=28936151040) (lo:=1255840517) (mid:=1255856760) (hi:=1255877162) (u:=16243) (v:=20402) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935413760=1255846498 :=
  positive_midpoint (a:=28935268910) (b:=28935413760) (c:=28935659520) (lo:=1255840517) (mid:=1255846498) (hi:=1255856760) (u:=5981) (v:=10262) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935290880=1255841429 :=
  positive_midpoint (a:=28935268910) (b:=28935290880) (c:=28935413760) (lo:=1255840517) (mid:=1255841429) (hi:=1255846498) (u:=912) (v:=5069) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935536640=1255851610 :=
  positive_midpoint (a:=28935413760) (b:=28935536640) (c:=28935659520) (lo:=1255846498) (mid:=1255851610) (hi:=1255856760) (u:=5112) (v:=5150) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935905280=1255866847 :=
  positive_midpoint (a:=28935659520) (b:=28935905280) (c:=28936151040) (lo:=1255856760) (mid:=1255866847) (hi:=1255877162) (u:=10087) (v:=10315) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28935782400=1255861846 :=
  positive_midpoint (a:=28935659520) (b:=28935782400) (c:=28935905280) (lo:=1255856760) (mid:=1255861846) (hi:=1255866847) (u:=5086) (v:=5001) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936028160=1255871966 :=
  positive_midpoint (a:=28935905280) (b:=28936028160) (c:=28936151040) (lo:=1255866847) (mid:=1255871966) (hi:=1255877162) (u:=5119) (v:=5196) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937011200=1255913027 :=
  positive_midpoint (a:=28936151040) (b:=28937011200) (c:=28937748480) (lo:=1255877162) (mid:=1255913027) (hi:=1255943551) (u:=35865) (v:=30524) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936642560=1255897608 :=
  positive_midpoint (a:=28936151040) (b:=28936642560) (c:=28937011200) (lo:=1255877162) (mid:=1255897608) (hi:=1255913027) (u:=20446) (v:=15419) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936396800=1255887396 :=
  positive_midpoint (a:=28936151040) (b:=28936396800) (c:=28936642560) (lo:=1255877162) (mid:=1255887396) (hi:=1255897608) (u:=10234) (v:=10212) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936273920=1255882341 :=
  positive_midpoint (a:=28936151040) (b:=28936273920) (c:=28936396800) (lo:=1255877162) (mid:=1255882341) (hi:=1255887396) (u:=5179) (v:=5055) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936519680=1255892468 :=
  positive_midpoint (a:=28936396800) (b:=28936519680) (c:=28936642560) (lo:=1255887396) (mid:=1255892468) (hi:=1255897608) (u:=5072) (v:=5140) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936776039=1255903197 :=
  positive_midpoint (a:=28936642560) (b:=28936776039) (c:=28937011200) (lo:=1255897608) (mid:=1255903197) (hi:=1255913027) (u:=5589) (v:=9830) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936765440=1255902784 :=
  positive_midpoint (a:=28936642560) (b:=28936765440) (c:=28936776039) (lo:=1255897608) (mid:=1255902784) (hi:=1255903197) (u:=5176) (v:=413) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28936888320=1255907878 :=
  positive_midpoint (a:=28936776039) (b:=28936888320) (c:=28937011200) (lo:=1255903197) (mid:=1255907878) (hi:=1255913027) (u:=4681) (v:=5149) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937379840=1255928322 :=
  positive_midpoint (a:=28937011200) (b:=28937379840) (c:=28937748480) (lo:=1255913027) (mid:=1255928322) (hi:=1255943551) (u:=15295) (v:=15229) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937134080=1255918105 :=
  positive_midpoint (a:=28937011200) (b:=28937134080) (c:=28937379840) (lo:=1255913027) (mid:=1255918105) (hi:=1255928322) (u:=5078) (v:=10217) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937110977=1255917177 :=
  positive_midpoint (a:=28937011200) (b:=28937110977) (c:=28937134080) (lo:=1255913027) (mid:=1255917177) (hi:=1255918105) (u:=4150) (v:=928) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937256960=1255923247 :=
  positive_midpoint (a:=28937134080) (b:=28937256960) (c:=28937379840) (lo:=1255918105) (mid:=1255923247) (hi:=1255928322) (u:=5142) (v:=5075) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937613400=1255937980 :=
  positive_midpoint (a:=28937379840) (b:=28937613400) (c:=28937748480) (lo:=1255928322) (mid:=1255937980) (hi:=1255943551) (u:=9658) (v:=5571) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937502720=1255933393 :=
  positive_midpoint (a:=28937379840) (b:=28937502720) (c:=28937613400) (lo:=1255928322) (mid:=1255933393) (hi:=1255937980) (u:=5071) (v:=4587) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937625600=1255938472 :=
  positive_midpoint (a:=28937613400) (b:=28937625600) (c:=28937748480) (lo:=1255937980) (mid:=1255938472) (hi:=1255943551) (u:=492) (v:=5079) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939591680=1256019887 :=
  positive_midpoint (a:=28937748480) (b:=28939591680) (c:=28941312000) (lo:=1255943551) (mid:=1256019887) (hi:=1256091651) (u:=76336) (v:=71764) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938731520=1255984284 :=
  positive_midpoint (a:=28937748480) (b:=28938731520) (c:=28939591680) (lo:=1255943551) (mid:=1255984284) (hi:=1256019887) (u:=40733) (v:=35603) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938240000=1255963971 :=
  positive_midpoint (a:=28937748480) (b:=28938240000) (c:=28938731520) (lo:=1255943551) (mid:=1255963971) (hi:=1255984284) (u:=20420) (v:=20313) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937994240=1255953729 :=
  positive_midpoint (a:=28937748480) (b:=28937994240) (c:=28938240000) (lo:=1255943551) (mid:=1255953729) (hi:=1255963971) (u:=10178) (v:=10242) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28937871360=1255948568 :=
  positive_midpoint (a:=28937748480) (b:=28937871360) (c:=28937994240) (lo:=1255943551) (mid:=1255948568) (hi:=1255953729) (u:=5017) (v:=5161) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938117120=1255958864 :=
  positive_midpoint (a:=28937994240) (b:=28938117120) (c:=28938240000) (lo:=1255953729) (mid:=1255958864) (hi:=1255963971) (u:=5135) (v:=5107) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938485760=1255974077 :=
  positive_midpoint (a:=28938240000) (b:=28938485760) (c:=28938731520) (lo:=1255963971) (mid:=1255974077) (hi:=1255984284) (u:=10106) (v:=10207) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938362880=1255968963 :=
  positive_midpoint (a:=28938240000) (b:=28938362880) (c:=28938485760) (lo:=1255963971) (mid:=1255968963) (hi:=1255974077) (u:=4992) (v:=5114) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938608640=1255979136 :=
  positive_midpoint (a:=28938485760) (b:=28938608640) (c:=28938731520) (lo:=1255974077) (mid:=1255979136) (hi:=1255984284) (u:=5059) (v:=5148) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939223040=1256004581 :=
  positive_midpoint (a:=28938731520) (b:=28939223040) (c:=28939591680) (lo:=1255984284) (mid:=1256004581) (hi:=1256019887) (u:=20297) (v:=15306) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938977280=1255994441 :=
  positive_midpoint (a:=28938731520) (b:=28938977280) (c:=28939223040) (lo:=1255984284) (mid:=1255994441) (hi:=1256004581) (u:=10157) (v:=10140) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28938854400=1255989363 :=
  positive_midpoint (a:=28938731520) (b:=28938854400) (c:=28938977280) (lo:=1255984284) (mid:=1255989363) (hi:=1255994441) (u:=5079) (v:=5078) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939100160=1255999546 :=
  positive_midpoint (a:=28938977280) (b:=28939100160) (c:=28939223040) (lo:=1255994441) (mid:=1255999546) (hi:=1256004581) (u:=5105) (v:=5035) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939345920=1256009657 :=
  positive_midpoint (a:=28939223040) (b:=28939345920) (c:=28939591680) (lo:=1256004581) (mid:=1256009657) (hi:=1256019887) (u:=5076) (v:=10230) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939288268=1256007290 :=
  positive_midpoint (a:=28939223040) (b:=28939288268) (c:=28939345920) (lo:=1256004581) (mid:=1256007290) (hi:=1256009657) (u:=2709) (v:=2367) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939468800=1256014735 :=
  positive_midpoint (a:=28939345920) (b:=28939468800) (c:=28939591680) (lo:=1256009657) (mid:=1256014735) (hi:=1256019887) (u:=5078) (v:=5152) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940451840=1256055764 :=
  positive_midpoint (a:=28939591680) (b:=28940451840) (c:=28941312000) (lo:=1256019887) (mid:=1256055764) (hi:=1256091651) (u:=35877) (v:=35887) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939960320=1256035352 :=
  positive_midpoint (a:=28939591680) (b:=28939960320) (c:=28940451840) (lo:=1256019887) (mid:=1256035352) (hi:=1256055764) (u:=15465) (v:=20412) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939714560=1256024997 :=
  positive_midpoint (a:=28939591680) (b:=28939714560) (c:=28939960320) (lo:=1256019887) (mid:=1256024997) (hi:=1256035352) (u:=5110) (v:=10355) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939623264=1256021167 :=
  positive_midpoint (a:=28939591680) (b:=28939623264) (c:=28939714560) (lo:=1256019887) (mid:=1256021167) (hi:=1256024997) (u:=1280) (v:=3830) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28939837440=1256030260 :=
  positive_midpoint (a:=28939714560) (b:=28939837440) (c:=28939960320) (lo:=1256024997) (mid:=1256030260) (hi:=1256035352) (u:=5263) (v:=5092) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940206080=1256045591 :=
  positive_midpoint (a:=28939960320) (b:=28940206080) (c:=28940451840) (lo:=1256035352) (mid:=1256045591) (hi:=1256055764) (u:=10239) (v:=10173) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940083200=1256040464 :=
  positive_midpoint (a:=28939960320) (b:=28940083200) (c:=28940206080) (lo:=1256035352) (mid:=1256040464) (hi:=1256045591) (u:=5112) (v:=5127) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940328960=1256050700 :=
  positive_midpoint (a:=28940206080) (b:=28940328960) (c:=28940451840) (lo:=1256045591) (mid:=1256050700) (hi:=1256055764) (u:=5109) (v:=5064) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940820480=1256071109 :=
  positive_midpoint (a:=28940451840) (b:=28940820480) (c:=28941312000) (lo:=1256055764) (mid:=1256071109) (hi:=1256091651) (u:=15345) (v:=20542) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940697600=1256066012 :=
  positive_midpoint (a:=28940451840) (b:=28940697600) (c:=28940820480) (lo:=1256055764) (mid:=1256066012) (hi:=1256071109) (u:=10248) (v:=5097) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940574720=1256060870 :=
  positive_midpoint (a:=28940451840) (b:=28940574720) (c:=28940697600) (lo:=1256055764) (mid:=1256060870) (hi:=1256066012) (u:=5106) (v:=5142) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940795815=1256070068 :=
  positive_midpoint (a:=28940697600) (b:=28940795815) (c:=28940820480) (lo:=1256066012) (mid:=1256070068) (hi:=1256071109) (u:=4056) (v:=1041) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28941066240=1256081456 :=
  positive_midpoint (a:=28940820480) (b:=28941066240) (c:=28941312000) (lo:=1256071109) (mid:=1256081456) (hi:=1256091651) (u:=10347) (v:=10195) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28940943360=1256076339 :=
  positive_midpoint (a:=28940820480) (b:=28940943360) (c:=28941066240) (lo:=1256071109) (mid:=1256076339) (hi:=1256081456) (u:=5230) (v:=5117) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28941189120=1256086538 :=
  positive_midpoint (a:=28941066240) (b:=28941189120) (c:=28941312000) (lo:=1256081456) (mid:=1256086538) (hi:=1256091651) (u:=5082) (v:=5113) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank345607FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28934599125:ℕ).primeCounting=1255812710 := c1985 h0 h1
theorem rank345601FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28935101460:ℕ).primeCounting=1255833587 := c1990 h0 h1
theorem rank345599FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28935268909:ℕ).primeCounting=1255840517 := c1992 h0 h1
theorem rank345581FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28936776038:ℕ).primeCounting=1255903197 := c2006 h0 h1
theorem rank345577FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28937110976:ℕ).primeCounting=1255917177 := c2009 h0 h1
theorem rank345571FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28937613399:ℕ).primeCounting=1255937980 := c2014 h0 h1
theorem rank345551FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28939288267:ℕ).primeCounting=1256007290 := c2029 h0 h1
theorem rank345547FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28939623263:ℕ).primeCounting=1256021167 := c2033 h0 h1
theorem rank345533FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28940795814:ℕ).primeCounting=1256070068 := c2043 h0 h1
end ConfirmedCensus28716687360To29220003840
