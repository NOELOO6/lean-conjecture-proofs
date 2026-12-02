module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c2016 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922639360=1172164113 :=
  positive_midpoint (a:=26919198720) (b:=26922639360) (c:=26926202880) (lo:=1172020696) (mid:=1172164113) (hi:=1172312300) (u:=143417) (v:=148187) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920919040=1172092372 :=
  positive_midpoint (a:=26919198720) (b:=26920919040) (c:=26922639360) (lo:=1172020696) (mid:=1172092372) (hi:=1172164113) (u:=71676) (v:=71741) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920001831=1172054365 :=
  positive_midpoint (a:=26919198720) (b:=26920001831) (c:=26920919040) (lo:=1172020696) (mid:=1172054365) (hi:=1172092372) (u:=33669) (v:=38007) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919567360=1172036073 :=
  positive_midpoint (a:=26919198720) (b:=26919567360) (c:=26920001831) (lo:=1172020696) (mid:=1172036073) (hi:=1172054365) (u:=15377) (v:=18292) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919422094=1172030021 :=
  positive_midpoint (a:=26919198720) (b:=26919422094) (c:=26919567360) (lo:=1172020696) (mid:=1172030021) (hi:=1172036073) (u:=9325) (v:=6052) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919321600=1172025750 :=
  positive_midpoint (a:=26919198720) (b:=26919321600) (c:=26919422094) (lo:=1172020696) (mid:=1172025750) (hi:=1172030021) (u:=5054) (v:=4271) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919444480=1172030981 :=
  positive_midpoint (a:=26919422094) (b:=26919444480) (c:=26919567360) (lo:=1172030021) (mid:=1172030981) (hi:=1172036073) (u:=960) (v:=5092) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919813120=1172046400 :=
  positive_midpoint (a:=26919567360) (b:=26919813120) (c:=26920001831) (lo:=1172036073) (mid:=1172046400) (hi:=1172054365) (u:=10327) (v:=7965) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919690240=1172041239 :=
  positive_midpoint (a:=26919567360) (b:=26919690240) (c:=26919813120) (lo:=1172036073) (mid:=1172041239) (hi:=1172046400) (u:=5166) (v:=5161) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919936000=1172051568 :=
  positive_midpoint (a:=26919813120) (b:=26919936000) (c:=26920001831) (lo:=1172046400) (mid:=1172051568) (hi:=1172054365) (u:=5168) (v:=2797) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920427520=1172072019 :=
  positive_midpoint (a:=26920001831) (b:=26920427520) (c:=26920919040) (lo:=1172054365) (mid:=1172072019) (hi:=1172092372) (u:=17654) (v:=20353) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920181760=1172061848 :=
  positive_midpoint (a:=26920001831) (b:=26920181760) (c:=26920427520) (lo:=1172054365) (mid:=1172061848) (hi:=1172072019) (u:=7483) (v:=10171) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920058880=1172056740 :=
  positive_midpoint (a:=26920001831) (b:=26920058880) (c:=26920181760) (lo:=1172054365) (mid:=1172056740) (hi:=1172061848) (u:=2375) (v:=5108) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920304640=1172066956 :=
  positive_midpoint (a:=26920181760) (b:=26920304640) (c:=26920427520) (lo:=1172061848) (mid:=1172066956) (hi:=1172072019) (u:=5108) (v:=5063) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920673280=1172082196 :=
  positive_midpoint (a:=26920427520) (b:=26920673280) (c:=26920919040) (lo:=1172072019) (mid:=1172082196) (hi:=1172092372) (u:=10177) (v:=10176) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920550400=1172077028 :=
  positive_midpoint (a:=26920427520) (b:=26920550400) (c:=26920673280) (lo:=1172072019) (mid:=1172077028) (hi:=1172082196) (u:=5009) (v:=5168) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26920796160=1172087305 :=
  positive_midpoint (a:=26920673280) (b:=26920796160) (c:=26920919040) (lo:=1172082196) (mid:=1172087305) (hi:=1172092372) (u:=5109) (v:=5067) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921741191=1172126628 :=
  positive_midpoint (a:=26920919040) (b:=26921741191) (c:=26922639360) (lo:=1172092372) (mid:=1172126628) (hi:=1172164113) (u:=34256) (v:=37485) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921306330=1172108579 :=
  positive_midpoint (a:=26920919040) (b:=26921306330) (c:=26921741191) (lo:=1172092372) (mid:=1172108579) (hi:=1172126628) (u:=16207) (v:=18049) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921164800=1172102579 :=
  positive_midpoint (a:=26920919040) (b:=26921164800) (c:=26921306330) (lo:=1172092372) (mid:=1172102579) (hi:=1172108579) (u:=10207) (v:=6000) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921041920=1172097533 :=
  positive_midpoint (a:=26920919040) (b:=26921041920) (c:=26921164800) (lo:=1172092372) (mid:=1172097533) (hi:=1172102579) (u:=5161) (v:=5046) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921287680=1172107794 :=
  positive_midpoint (a:=26921164800) (b:=26921287680) (c:=26921306330) (lo:=1172102579) (mid:=1172107794) (hi:=1172108579) (u:=5215) (v:=785) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921533440=1172117986 :=
  positive_midpoint (a:=26921306330) (b:=26921533440) (c:=26921741191) (lo:=1172108579) (mid:=1172117986) (hi:=1172126628) (u:=9407) (v:=8642) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921410560=1172112832 :=
  positive_midpoint (a:=26921306330) (b:=26921410560) (c:=26921533440) (lo:=1172108579) (mid:=1172112832) (hi:=1172117986) (u:=4253) (v:=5154) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921656320=1172123105 :=
  positive_midpoint (a:=26921533440) (b:=26921656320) (c:=26921741191) (lo:=1172117986) (mid:=1172123105) (hi:=1172126628) (u:=5119) (v:=3523) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922147840=1172143551 :=
  positive_midpoint (a:=26921741191) (b:=26922147840) (c:=26922639360) (lo:=1172126628) (mid:=1172143551) (hi:=1172164113) (u:=16923) (v:=20562) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921902080=1172133273 :=
  positive_midpoint (a:=26921741191) (b:=26921902080) (c:=26922147840) (lo:=1172126628) (mid:=1172133273) (hi:=1172143551) (u:=6645) (v:=10278) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26921779200=1172128285 :=
  positive_midpoint (a:=26921741191) (b:=26921779200) (c:=26921902080) (lo:=1172126628) (mid:=1172128285) (hi:=1172133273) (u:=1657) (v:=4988) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922024960=1172138433 :=
  positive_midpoint (a:=26921902080) (b:=26922024960) (c:=26922147840) (lo:=1172133273) (mid:=1172138433) (hi:=1172143551) (u:=5160) (v:=5118) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922393600=1172153954 :=
  positive_midpoint (a:=26922147840) (b:=26922393600) (c:=26922639360) (lo:=1172143551) (mid:=1172153954) (hi:=1172164113) (u:=10403) (v:=10159) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922270720=1172148738 :=
  positive_midpoint (a:=26922147840) (b:=26922270720) (c:=26922393600) (lo:=1172143551) (mid:=1172148738) (hi:=1172153954) (u:=5187) (v:=5216) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922516480=1172158994 :=
  positive_midpoint (a:=26922393600) (b:=26922516480) (c:=26922639360) (lo:=1172153954) (mid:=1172158994) (hi:=1172164113) (u:=5040) (v:=5119) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924482560=1172240801 :=
  positive_midpoint (a:=26922639360) (b:=26924482560) (c:=26926202880) (lo:=1172164113) (mid:=1172240801) (hi:=1172312300) (u:=76688) (v:=71499) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923622400=1172204987 :=
  positive_midpoint (a:=26922639360) (b:=26923622400) (c:=26924482560) (lo:=1172164113) (mid:=1172204987) (hi:=1172240801) (u:=40874) (v:=35814) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923130880=1172184533 :=
  positive_midpoint (a:=26922639360) (b:=26923130880) (c:=26923622400) (lo:=1172164113) (mid:=1172184533) (hi:=1172204987) (u:=20420) (v:=20454) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922885120=1172174328 :=
  positive_midpoint (a:=26922639360) (b:=26922885120) (c:=26923130880) (lo:=1172164113) (mid:=1172174328) (hi:=1172184533) (u:=10215) (v:=10205) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26922762240=1172169235 :=
  positive_midpoint (a:=26922639360) (b:=26922762240) (c:=26922885120) (lo:=1172164113) (mid:=1172169235) (hi:=1172174328) (u:=5122) (v:=5093) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923008000=1172179457 :=
  positive_midpoint (a:=26922885120) (b:=26923008000) (c:=26923130880) (lo:=1172174328) (mid:=1172179457) (hi:=1172184533) (u:=5129) (v:=5076) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923376640=1172194780 :=
  positive_midpoint (a:=26923130880) (b:=26923376640) (c:=26923622400) (lo:=1172184533) (mid:=1172194780) (hi:=1172204987) (u:=10247) (v:=10207) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923253760=1172189658 :=
  positive_midpoint (a:=26923130880) (b:=26923253760) (c:=26923376640) (lo:=1172184533) (mid:=1172189658) (hi:=1172194780) (u:=5125) (v:=5122) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923499520=1172199902 :=
  positive_midpoint (a:=26923376640) (b:=26923499520) (c:=26923622400) (lo:=1172194780) (mid:=1172199902) (hi:=1172204987) (u:=5122) (v:=5085) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923991040=1172220256 :=
  positive_midpoint (a:=26923622400) (b:=26923991040) (c:=26924482560) (lo:=1172204987) (mid:=1172220256) (hi:=1172240801) (u:=15269) (v:=20545) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923868160=1172215230 :=
  positive_midpoint (a:=26923622400) (b:=26923868160) (c:=26923991040) (lo:=1172204987) (mid:=1172215230) (hi:=1172220256) (u:=10243) (v:=5026) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923745280=1172210074 :=
  positive_midpoint (a:=26923622400) (b:=26923745280) (c:=26923868160) (lo:=1172204987) (mid:=1172210074) (hi:=1172215230) (u:=5087) (v:=5156) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26923915707=1172217138 :=
  positive_midpoint (a:=26923868160) (b:=26923915707) (c:=26923991040) (lo:=1172215230) (mid:=1172217138) (hi:=1172220256) (u:=1908) (v:=3118) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924236800=1172230561 :=
  positive_midpoint (a:=26923991040) (b:=26924236800) (c:=26924482560) (lo:=1172220256) (mid:=1172230561) (hi:=1172240801) (u:=10305) (v:=10240) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924113920=1172225394 :=
  positive_midpoint (a:=26923991040) (b:=26924113920) (c:=26924236800) (lo:=1172220256) (mid:=1172225394) (hi:=1172230561) (u:=5138) (v:=5167) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924359680=1172235716 :=
  positive_midpoint (a:=26924236800) (b:=26924359680) (c:=26924482560) (lo:=1172230561) (mid:=1172235716) (hi:=1172240801) (u:=5155) (v:=5085) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925465600=1172281585 :=
  positive_midpoint (a:=26924482560) (b:=26925465600) (c:=26926202880) (lo:=1172240801) (mid:=1172281585) (hi:=1172312300) (u:=40784) (v:=30715) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924974080=1172261146 :=
  positive_midpoint (a:=26924482560) (b:=26924974080) (c:=26925465600) (lo:=1172240801) (mid:=1172261146) (hi:=1172281585) (u:=20345) (v:=20439) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924728320=1172250918 :=
  positive_midpoint (a:=26924482560) (b:=26924728320) (c:=26924974080) (lo:=1172240801) (mid:=1172250918) (hi:=1172261146) (u:=10117) (v:=10228) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924605440=1172245882 :=
  positive_midpoint (a:=26924482560) (b:=26924605440) (c:=26924728320) (lo:=1172240801) (mid:=1172245882) (hi:=1172250918) (u:=5081) (v:=5036) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26924851200=1172256038 :=
  positive_midpoint (a:=26924728320) (b:=26924851200) (c:=26924974080) (lo:=1172250918) (mid:=1172256038) (hi:=1172261146) (u:=5120) (v:=5108) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925219840=1172271416 :=
  positive_midpoint (a:=26924974080) (b:=26925219840) (c:=26925465600) (lo:=1172261146) (mid:=1172271416) (hi:=1172281585) (u:=10270) (v:=10169) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925096960=1172266283 :=
  positive_midpoint (a:=26924974080) (b:=26925096960) (c:=26925219840) (lo:=1172261146) (mid:=1172266283) (hi:=1172271416) (u:=5137) (v:=5133) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925342720=1172276500 :=
  positive_midpoint (a:=26925219840) (b:=26925342720) (c:=26925465600) (lo:=1172271416) (mid:=1172276500) (hi:=1172281585) (u:=5084) (v:=5085) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925945572=1172301599 :=
  positive_midpoint (a:=26925465600) (b:=26925945572) (c:=26926202880) (lo:=1172281585) (mid:=1172301599) (hi:=1172312300) (u:=20014) (v:=10701) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925711360=1172291814 :=
  positive_midpoint (a:=26925465600) (b:=26925711360) (c:=26925945572) (lo:=1172281585) (mid:=1172291814) (hi:=1172301599) (u:=10229) (v:=9785) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925588480=1172286714 :=
  positive_midpoint (a:=26925465600) (b:=26925588480) (c:=26925711360) (lo:=1172281585) (mid:=1172286714) (hi:=1172291814) (u:=5129) (v:=5100) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925834240=1172296934 :=
  positive_midpoint (a:=26925711360) (b:=26925834240) (c:=26925945572) (lo:=1172291814) (mid:=1172296934) (hi:=1172301599) (u:=5120) (v:=4665) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26926080000=1172307173 :=
  positive_midpoint (a:=26925945572) (b:=26926080000) (c:=26926202880) (lo:=1172301599) (mid:=1172307173) (hi:=1172312300) (u:=5574) (v:=5127) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26925957120=1172302050 :=
  positive_midpoint (a:=26925945572) (b:=26925957120) (c:=26926080000) (lo:=1172301599) (mid:=1172302050) (hi:=1172307173) (u:=451) (v:=5123) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26926090574=1172307595 :=
  positive_midpoint (a:=26926080000) (b:=26926090574) (c:=26926202880) (lo:=1172307173) (mid:=1172307595) (hi:=1172312300) (u:=422) (v:=4705) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank371479FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26919422093:ℕ).primeCounting=1172030021 := c1986 h0 h1
theorem rank371471FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26920001830:ℕ).primeCounting=1172054365 := c1992 h0 h1
theorem rank371453FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26921306329:ℕ).primeCounting=1172108579 := c2004 h0 h1
theorem rank371447FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26921741190:ℕ).primeCounting=1172126628 := c2008 h0 h1
theorem rank371417FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26923915706:ℕ).primeCounting=1172217138 := c2027 h0 h1
theorem rank371389FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26925945571:ℕ).primeCounting=1172301599 := c2044 h0 h1
theorem rank371387FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26926090573:ℕ).primeCounting=1172307595 := c2047 h0 h1
end ConfirmedCensus26703421440To27206737920
