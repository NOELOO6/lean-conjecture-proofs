module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35763118080To36266434560Boundaries
import ConfirmedCensus35763118080To36266434560Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35763118080To36266434560
theorem c2016 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993763840=1547499916 :=
  positive_midpoint (a:=35990077440) (b:=35993763840) (c:=35997573120) (lo:=1547347708) (mid:=1547499916) (hi:=1547656788) (u:=152208) (v:=156872) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991920640=1547423931 :=
  positive_midpoint (a:=35990077440) (b:=35991920640) (c:=35993763840) (lo:=1547347708) (mid:=1547423931) (hi:=1547499916) (u:=76223) (v:=75985) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991031036=1547386977 :=
  positive_midpoint (a:=35990077440) (b:=35991031036) (c:=35991920640) (lo:=1547347708) (mid:=1547386977) (hi:=1547423931) (u:=39269) (v:=36954) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990568960=1547367918 :=
  positive_midpoint (a:=35990077440) (b:=35990568960) (c:=35991031036) (lo:=1547347708) (mid:=1547367918) (hi:=1547386977) (u:=20210) (v:=19059) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990323200=1547357843 :=
  positive_midpoint (a:=35990077440) (b:=35990323200) (c:=35990568960) (lo:=1547347708) (mid:=1547357843) (hi:=1547367918) (u:=10135) (v:=10075) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990200320=1547352772 :=
  positive_midpoint (a:=35990077440) (b:=35990200320) (c:=35990323200) (lo:=1547347708) (mid:=1547352772) (hi:=1547357843) (u:=5064) (v:=5071) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990446080=1547362897 :=
  positive_midpoint (a:=35990323200) (b:=35990446080) (c:=35990568960) (lo:=1547357843) (mid:=1547362897) (hi:=1547367918) (u:=5054) (v:=5021) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990814720=1547378003 :=
  positive_midpoint (a:=35990568960) (b:=35990814720) (c:=35991031036) (lo:=1547367918) (mid:=1547378003) (hi:=1547386977) (u:=10085) (v:=8974) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990691840=1547372972 :=
  positive_midpoint (a:=35990568960) (b:=35990691840) (c:=35990814720) (lo:=1547367918) (mid:=1547372972) (hi:=1547378003) (u:=5054) (v:=5031) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990937600=1547383106 :=
  positive_midpoint (a:=35990814720) (b:=35990937600) (c:=35991031036) (lo:=1547378003) (mid:=1547383106) (hi:=1547386977) (u:=5103) (v:=3871) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991429120=1547403515 :=
  positive_midpoint (a:=35991031036) (b:=35991429120) (c:=35991920640) (lo:=1547386977) (mid:=1547403515) (hi:=1547423931) (u:=16538) (v:=20416) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991183360=1547393294 :=
  positive_midpoint (a:=35991031036) (b:=35991183360) (c:=35991429120) (lo:=1547386977) (mid:=1547393294) (hi:=1547403515) (u:=6317) (v:=10221) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991060480=1547388202 :=
  positive_midpoint (a:=35991031036) (b:=35991060480) (c:=35991183360) (lo:=1547386977) (mid:=1547388202) (hi:=1547393294) (u:=1225) (v:=5092) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991306240=1547398422 :=
  positive_midpoint (a:=35991183360) (b:=35991306240) (c:=35991429120) (lo:=1547393294) (mid:=1547398422) (hi:=1547403515) (u:=5128) (v:=5093) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991674880=1547413736 :=
  positive_midpoint (a:=35991429120) (b:=35991674880) (c:=35991920640) (lo:=1547403515) (mid:=1547413736) (hi:=1547423931) (u:=10221) (v:=10195) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991552000=1547408609 :=
  positive_midpoint (a:=35991429120) (b:=35991552000) (c:=35991674880) (lo:=1547403515) (mid:=1547408609) (hi:=1547413736) (u:=5094) (v:=5127) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35991797760=1547418845 :=
  positive_midpoint (a:=35991674880) (b:=35991797760) (c:=35991920640) (lo:=1547413736) (mid:=1547418845) (hi:=1547423931) (u:=5109) (v:=5086) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992903680=1547464434 :=
  positive_midpoint (a:=35991920640) (b:=35992903680) (c:=35993763840) (lo:=1547423931) (mid:=1547464434) (hi:=1547499916) (u:=40503) (v:=35482) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992412160=1547444153 :=
  positive_midpoint (a:=35991920640) (b:=35992412160) (c:=35992903680) (lo:=1547423931) (mid:=1547444153) (hi:=1547464434) (u:=20222) (v:=20281) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992166400=1547434064 :=
  positive_midpoint (a:=35991920640) (b:=35992166400) (c:=35992412160) (lo:=1547423931) (mid:=1547434064) (hi:=1547444153) (u:=10133) (v:=10089) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992043520=1547428980 :=
  positive_midpoint (a:=35991920640) (b:=35992043520) (c:=35992166400) (lo:=1547423931) (mid:=1547428980) (hi:=1547434064) (u:=5049) (v:=5084) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992289280=1547439077 :=
  positive_midpoint (a:=35992166400) (b:=35992289280) (c:=35992412160) (lo:=1547434064) (mid:=1547439077) (hi:=1547444153) (u:=5013) (v:=5076) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992657920=1547454194 :=
  positive_midpoint (a:=35992412160) (b:=35992657920) (c:=35992903680) (lo:=1547444153) (mid:=1547454194) (hi:=1547464434) (u:=10041) (v:=10240) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992535040=1547449154 :=
  positive_midpoint (a:=35992412160) (b:=35992535040) (c:=35992657920) (lo:=1547444153) (mid:=1547449154) (hi:=1547454194) (u:=5001) (v:=5040) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35992780800=1547459353 :=
  positive_midpoint (a:=35992657920) (b:=35992780800) (c:=35992903680) (lo:=1547454194) (mid:=1547459353) (hi:=1547464434) (u:=5159) (v:=5081) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993362824=1547483480 :=
  positive_midpoint (a:=35992903680) (b:=35993362824) (c:=35993763840) (lo:=1547464434) (mid:=1547483480) (hi:=1547499916) (u:=19046) (v:=16436) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993149440=1547474639 :=
  positive_midpoint (a:=35992903680) (b:=35993149440) (c:=35993362824) (lo:=1547464434) (mid:=1547474639) (hi:=1547483480) (u:=10205) (v:=8841) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993026560=1547469537 :=
  positive_midpoint (a:=35992903680) (b:=35993026560) (c:=35993149440) (lo:=1547464434) (mid:=1547469537) (hi:=1547474639) (u:=5103) (v:=5102) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993272320=1547479743 :=
  positive_midpoint (a:=35993149440) (b:=35993272320) (c:=35993362824) (lo:=1547474639) (mid:=1547479743) (hi:=1547483480) (u:=5104) (v:=3737) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993518080=1547489800 :=
  positive_midpoint (a:=35993362824) (b:=35993518080) (c:=35993763840) (lo:=1547483480) (mid:=1547489800) (hi:=1547499916) (u:=6320) (v:=10116) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993395200=1547484805 :=
  positive_midpoint (a:=35993362824) (b:=35993395200) (c:=35993518080) (lo:=1547483480) (mid:=1547484805) (hi:=1547489800) (u:=1325) (v:=4995) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993640960=1547494888 :=
  positive_midpoint (a:=35993518080) (b:=35993640960) (c:=35993763840) (lo:=1547489800) (mid:=1547494888) (hi:=1547499916) (u:=5088) (v:=5028) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995607040=1547575722 :=
  positive_midpoint (a:=35993763840) (b:=35995607040) (c:=35997573120) (lo:=1547499916) (mid:=1547575722) (hi:=1547656788) (u:=75806) (v:=81066) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994746880=1547540435 :=
  positive_midpoint (a:=35993763840) (b:=35994746880) (c:=35995607040) (lo:=1547499916) (mid:=1547540435) (hi:=1547575722) (u:=40519) (v:=35287) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994255360=1547520120 :=
  positive_midpoint (a:=35993763840) (b:=35994255360) (c:=35994746880) (lo:=1547499916) (mid:=1547520120) (hi:=1547540435) (u:=20204) (v:=20315) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994009600=1547510025 :=
  positive_midpoint (a:=35993763840) (b:=35994009600) (c:=35994255360) (lo:=1547499916) (mid:=1547510025) (hi:=1547520120) (u:=10109) (v:=10095) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35993886720=1547504964 :=
  positive_midpoint (a:=35993763840) (b:=35993886720) (c:=35994009600) (lo:=1547499916) (mid:=1547504964) (hi:=1547510025) (u:=5048) (v:=5061) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994132480=1547515086 :=
  positive_midpoint (a:=35994009600) (b:=35994132480) (c:=35994255360) (lo:=1547510025) (mid:=1547515086) (hi:=1547520120) (u:=5061) (v:=5034) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994501120=1547530310 :=
  positive_midpoint (a:=35994255360) (b:=35994501120) (c:=35994746880) (lo:=1547520120) (mid:=1547530310) (hi:=1547540435) (u:=10190) (v:=10125) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994378240=1547525182 :=
  positive_midpoint (a:=35994255360) (b:=35994378240) (c:=35994501120) (lo:=1547520120) (mid:=1547525182) (hi:=1547530310) (u:=5062) (v:=5128) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994624000=1547535357 :=
  positive_midpoint (a:=35994501120) (b:=35994624000) (c:=35994746880) (lo:=1547530310) (mid:=1547535357) (hi:=1547540435) (u:=5047) (v:=5078) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995238400=1547560625 :=
  positive_midpoint (a:=35994746880) (b:=35995238400) (c:=35995607040) (lo:=1547540435) (mid:=1547560625) (hi:=1547575722) (u:=20190) (v:=15097) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994992640=1547550612 :=
  positive_midpoint (a:=35994746880) (b:=35994992640) (c:=35995238400) (lo:=1547540435) (mid:=1547550612) (hi:=1547560625) (u:=10177) (v:=10013) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35994869760=1547545486 :=
  positive_midpoint (a:=35994746880) (b:=35994869760) (c:=35994992640) (lo:=1547540435) (mid:=1547545486) (hi:=1547550612) (u:=5051) (v:=5126) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995115520=1547555611 :=
  positive_midpoint (a:=35994992640) (b:=35995115520) (c:=35995238400) (lo:=1547550612) (mid:=1547555611) (hi:=1547560625) (u:=4999) (v:=5014) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995435779=1547568770 :=
  positive_midpoint (a:=35995238400) (b:=35995435779) (c:=35995607040) (lo:=1547560625) (mid:=1547568770) (hi:=1547575722) (u:=8145) (v:=6952) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995361280=1547565658 :=
  positive_midpoint (a:=35995238400) (b:=35995361280) (c:=35995435779) (lo:=1547560625) (mid:=1547565658) (hi:=1547568770) (u:=5033) (v:=3112) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995484160=1547570703 :=
  positive_midpoint (a:=35995435779) (b:=35995484160) (c:=35995607040) (lo:=1547568770) (mid:=1547570703) (hi:=1547575722) (u:=1933) (v:=5019) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996590080=1547616296 :=
  positive_midpoint (a:=35995607040) (b:=35996590080) (c:=35997573120) (lo:=1547575722) (mid:=1547616296) (hi:=1547656788) (u:=40574) (v:=40492) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996098560=1547595947 :=
  positive_midpoint (a:=35995607040) (b:=35996098560) (c:=35996590080) (lo:=1547575722) (mid:=1547595947) (hi:=1547616296) (u:=20225) (v:=20349) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995852800=1547585911 :=
  positive_midpoint (a:=35995607040) (b:=35995852800) (c:=35996098560) (lo:=1547575722) (mid:=1547585911) (hi:=1547595947) (u:=10189) (v:=10036) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995729920=1547580794 :=
  positive_midpoint (a:=35995607040) (b:=35995729920) (c:=35995852800) (lo:=1547575722) (mid:=1547580794) (hi:=1547585911) (u:=5072) (v:=5117) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35995975680=1547590867 :=
  positive_midpoint (a:=35995852800) (b:=35995975680) (c:=35996098560) (lo:=1547585911) (mid:=1547590867) (hi:=1547595947) (u:=4956) (v:=5080) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996344320=1547606125 :=
  positive_midpoint (a:=35996098560) (b:=35996344320) (c:=35996590080) (lo:=1547595947) (mid:=1547606125) (hi:=1547616296) (u:=10178) (v:=10171) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996221440=1547601061 :=
  positive_midpoint (a:=35996098560) (b:=35996221440) (c:=35996344320) (lo:=1547595947) (mid:=1547601061) (hi:=1547606125) (u:=5114) (v:=5064) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996467200=1547611228 :=
  positive_midpoint (a:=35996344320) (b:=35996467200) (c:=35996590080) (lo:=1547606125) (mid:=1547611228) (hi:=1547616296) (u:=5103) (v:=5068) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35997081600=1547636555 :=
  positive_midpoint (a:=35996590080) (b:=35997081600) (c:=35997573120) (lo:=1547616296) (mid:=1547636555) (hi:=1547656788) (u:=20259) (v:=20233) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996835840=1547626383 :=
  positive_midpoint (a:=35996590080) (b:=35996835840) (c:=35997081600) (lo:=1547616296) (mid:=1547626383) (hi:=1547636555) (u:=10087) (v:=10172) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996712960=1547621344 :=
  positive_midpoint (a:=35996590080) (b:=35996712960) (c:=35996835840) (lo:=1547616296) (mid:=1547621344) (hi:=1547626383) (u:=5048) (v:=5039) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35996958720=1547631508 :=
  positive_midpoint (a:=35996835840) (b:=35996958720) (c:=35997081600) (lo:=1547626383) (mid:=1547631508) (hi:=1547636555) (u:=5125) (v:=5047) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35997327360=1547646632 :=
  positive_midpoint (a:=35997081600) (b:=35997327360) (c:=35997573120) (lo:=1547636555) (mid:=1547646632) (hi:=1547656788) (u:=10077) (v:=10156) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35997204480=1547641604 :=
  positive_midpoint (a:=35997081600) (b:=35997204480) (c:=35997327360) (lo:=1547636555) (mid:=1547641604) (hi:=1547646632) (u:=5049) (v:=5028) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35997450240=1547651737 :=
  positive_midpoint (a:=35997327360) (b:=35997450240) (c:=35997573120) (lo:=1547646632) (mid:=1547651737) (hi:=1547656788) (u:=5105) (v:=5051) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank277847FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35991031035:ℕ).primeCounting=1547386977 := c1992 h0 h1
theorem rank277829FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35993362823:ℕ).primeCounting=1547483480 := c2012 h0 h1
theorem rank277813FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35995435778:ℕ).primeCounting=1547568770 := c2030 h0 h1
end ConfirmedCensus35763118080To36266434560
