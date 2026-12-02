module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c2016 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370306560=939899735 :=
  positive_midpoint (a:=21367019152) (b:=21370306560) (c:=21373378560) (lo:=939761434) (mid:=939899735) (hi:=940028682) (u:=138301) (v:=128947) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368709120=939832593 :=
  positive_midpoint (a:=21367019152) (b:=21368709120) (c:=21370306560) (lo:=939761434) (mid:=939832593) (hi:=939899735) (u:=71159) (v:=67142) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367848960=939796311 :=
  positive_midpoint (a:=21367019152) (b:=21367848960) (c:=21368709120) (lo:=939761434) (mid:=939796311) (hi:=939832593) (u:=34877) (v:=36282) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367475711=939780596 :=
  positive_midpoint (a:=21367019152) (b:=21367475711) (c:=21367848960) (lo:=939761434) (mid:=939780596) (hi:=939796311) (u:=19162) (v:=15715) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367234560=939770553 :=
  positive_midpoint (a:=21367019152) (b:=21367234560) (c:=21367475711) (lo:=939761434) (mid:=939770553) (hi:=939780596) (u:=9119) (v:=10043) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367111680=939765374 :=
  positive_midpoint (a:=21367019152) (b:=21367111680) (c:=21367234560) (lo:=939761434) (mid:=939765374) (hi:=939770553) (u:=3940) (v:=5179) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367357440=939775700 :=
  positive_midpoint (a:=21367234560) (b:=21367357440) (c:=21367475711) (lo:=939770553) (mid:=939775700) (hi:=939780596) (u:=5147) (v:=4896) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367603200=939785963 :=
  positive_midpoint (a:=21367475711) (b:=21367603200) (c:=21367848960) (lo:=939780596) (mid:=939785963) (hi:=939796311) (u:=5367) (v:=10348) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367480320=939780809 :=
  positive_midpoint (a:=21367475711) (b:=21367480320) (c:=21367603200) (lo:=939780596) (mid:=939780809) (hi:=939785963) (u:=213) (v:=5154) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367726080=939791143 :=
  positive_midpoint (a:=21367603200) (b:=21367726080) (c:=21367848960) (lo:=939785963) (mid:=939791143) (hi:=939796311) (u:=5180) (v:=5168) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368340480=939817051 :=
  positive_midpoint (a:=21367848960) (b:=21368340480) (c:=21368709120) (lo:=939796311) (mid:=939817051) (hi:=939832593) (u:=20740) (v:=15542) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368094720=939806567 :=
  positive_midpoint (a:=21367848960) (b:=21368094720) (c:=21368340480) (lo:=939796311) (mid:=939806567) (hi:=939817051) (u:=10256) (v:=10484) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367971840=939801431 :=
  positive_midpoint (a:=21367848960) (b:=21367971840) (c:=21368094720) (lo:=939796311) (mid:=939801431) (hi:=939806567) (u:=5120) (v:=5136) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368217600=939811802 :=
  positive_midpoint (a:=21368094720) (b:=21368217600) (c:=21368340480) (lo:=939806567) (mid:=939811802) (hi:=939817051) (u:=5235) (v:=5249) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368571533=939826826 :=
  positive_midpoint (a:=21368340480) (b:=21368571533) (c:=21368709120) (lo:=939817051) (mid:=939826826) (hi:=939832593) (u:=9775) (v:=5767) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368463360=939822257 :=
  positive_midpoint (a:=21368340480) (b:=21368463360) (c:=21368571533) (lo:=939817051) (mid:=939822257) (hi:=939826826) (u:=5206) (v:=4569) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368586240=939827405 :=
  positive_midpoint (a:=21368571533) (b:=21368586240) (c:=21368709120) (lo:=939826826) (mid:=939827405) (hi:=939832593) (u:=579) (v:=5188) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369569280=939868844 :=
  positive_midpoint (a:=21368709120) (b:=21369569280) (c:=21370306560) (lo:=939832593) (mid:=939868844) (hi:=939899735) (u:=36251) (v:=30891) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369200640=939853202 :=
  positive_midpoint (a:=21368709120) (b:=21369200640) (c:=21369569280) (lo:=939832593) (mid:=939853202) (hi:=939868844) (u:=20609) (v:=15642) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368954880=939842910 :=
  positive_midpoint (a:=21368709120) (b:=21368954880) (c:=21369200640) (lo:=939832593) (mid:=939842910) (hi:=939853202) (u:=10317) (v:=10292) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21368832000=939837741 :=
  positive_midpoint (a:=21368709120) (b:=21368832000) (c:=21368954880) (lo:=939832593) (mid:=939837741) (hi:=939842910) (u:=5148) (v:=5169) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369077760=939848041 :=
  positive_midpoint (a:=21368954880) (b:=21369077760) (c:=21369200640) (lo:=939842910) (mid:=939848041) (hi:=939853202) (u:=5131) (v:=5161) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369323520=939858409 :=
  positive_midpoint (a:=21369200640) (b:=21369323520) (c:=21369569280) (lo:=939853202) (mid:=939858409) (hi:=939868844) (u:=5207) (v:=10435) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369210814=939853647 :=
  positive_midpoint (a:=21369200640) (b:=21369210814) (c:=21369323520) (lo:=939853202) (mid:=939853647) (hi:=939858409) (u:=445) (v:=4762) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369446400=939863623 :=
  positive_midpoint (a:=21369323520) (b:=21369446400) (c:=21369569280) (lo:=939858409) (mid:=939863623) (hi:=939868844) (u:=5214) (v:=5221) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369937920=939884287 :=
  positive_midpoint (a:=21369569280) (b:=21369937920) (c:=21370306560) (lo:=939868844) (mid:=939884287) (hi:=939899735) (u:=15443) (v:=15448) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369692160=939874047 :=
  positive_midpoint (a:=21369569280) (b:=21369692160) (c:=21369937920) (lo:=939868844) (mid:=939874047) (hi:=939884287) (u:=5203) (v:=10240) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369667467=939873010 :=
  positive_midpoint (a:=21369569280) (b:=21369667467) (c:=21369692160) (lo:=939868844) (mid:=939873010) (hi:=939874047) (u:=4166) (v:=1037) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21369815040=939879209 :=
  positive_midpoint (a:=21369692160) (b:=21369815040) (c:=21369937920) (lo:=939874047) (mid:=939879209) (hi:=939884287) (u:=5162) (v:=5078) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370183680=939894562 :=
  positive_midpoint (a:=21369937920) (b:=21370183680) (c:=21370306560) (lo:=939884287) (mid:=939894562) (hi:=939899735) (u:=10275) (v:=5173) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370060800=939889492 :=
  positive_midpoint (a:=21369937920) (b:=21370060800) (c:=21370183680) (lo:=939884287) (mid:=939889492) (hi:=939894562) (u:=5205) (v:=5070) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370215476=939895918 :=
  positive_midpoint (a:=21370183680) (b:=21370215476) (c:=21370306560) (lo:=939894562) (mid:=939895918) (hi:=939899735) (u:=1356) (v:=3817) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372026880=939971956 :=
  positive_midpoint (a:=21370306560) (b:=21372026880) (c:=21373378560) (lo:=939899735) (mid:=939971956) (hi:=940028682) (u:=72221) (v:=56726) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371166720=939935968 :=
  positive_midpoint (a:=21370306560) (b:=21371166720) (c:=21372026880) (lo:=939899735) (mid:=939935968) (hi:=939971956) (u:=36233) (v:=35988) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370798080=939920459 :=
  positive_midpoint (a:=21370306560) (b:=21370798080) (c:=21371166720) (lo:=939899735) (mid:=939920459) (hi:=939935968) (u:=20724) (v:=15509) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370552320=939910088 :=
  positive_midpoint (a:=21370306560) (b:=21370552320) (c:=21370798080) (lo:=939899735) (mid:=939910088) (hi:=939920459) (u:=10353) (v:=10371) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370429440=939904935 :=
  positive_midpoint (a:=21370306560) (b:=21370429440) (c:=21370552320) (lo:=939899735) (mid:=939904935) (hi:=939910088) (u:=5200) (v:=5153) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370675200=939915305 :=
  positive_midpoint (a:=21370552320) (b:=21370675200) (c:=21370798080) (lo:=939910088) (mid:=939915305) (hi:=939920459) (u:=5217) (v:=5154) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370920960=939925613 :=
  positive_midpoint (a:=21370798080) (b:=21370920960) (c:=21371166720) (lo:=939920459) (mid:=939925613) (hi:=939935968) (u:=5154) (v:=10355) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21370854856=939922864 :=
  positive_midpoint (a:=21370798080) (b:=21370854856) (c:=21370920960) (lo:=939920459) (mid:=939922864) (hi:=939925613) (u:=2405) (v:=2749) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371043840=939930839 :=
  positive_midpoint (a:=21370920960) (b:=21371043840) (c:=21371166720) (lo:=939925613) (mid:=939930839) (hi:=939935968) (u:=5226) (v:=5129) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371658240=939956572 :=
  positive_midpoint (a:=21371166720) (b:=21371658240) (c:=21372026880) (lo:=939935968) (mid:=939956572) (hi:=939971956) (u:=20604) (v:=15384) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371412480=939946363 :=
  positive_midpoint (a:=21371166720) (b:=21371412480) (c:=21371658240) (lo:=939935968) (mid:=939946363) (hi:=939956572) (u:=10395) (v:=10209) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371289600=939941166 :=
  positive_midpoint (a:=21371166720) (b:=21371289600) (c:=21371412480) (lo:=939935968) (mid:=939941166) (hi:=939946363) (u:=5198) (v:=5197) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371535360=939951497 :=
  positive_midpoint (a:=21371412480) (b:=21371535360) (c:=21371658240) (lo:=939946363) (mid:=939951497) (hi:=939956572) (u:=5134) (v:=5075) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371904000=939966828 :=
  positive_midpoint (a:=21371658240) (b:=21371904000) (c:=21372026880) (lo:=939956572) (mid:=939966828) (hi:=939971956) (u:=10256) (v:=5128) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371781120=939961687 :=
  positive_midpoint (a:=21371658240) (b:=21371781120) (c:=21371904000) (lo:=939956572) (mid:=939961687) (hi:=939966828) (u:=5115) (v:=5141) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21371951025=939968805 :=
  positive_midpoint (a:=21371904000) (b:=21371951025) (c:=21372026880) (lo:=939966828) (mid:=939968805) (hi:=939971956) (u:=1977) (v:=3151) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372641280=939997633 :=
  positive_midpoint (a:=21372026880) (b:=21372641280) (c:=21373378560) (lo:=939971956) (mid:=939997633) (hi:=940028682) (u:=25677) (v:=31049) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372272640=939982202 :=
  positive_midpoint (a:=21372026880) (b:=21372272640) (c:=21372641280) (lo:=939971956) (mid:=939982202) (hi:=939997633) (u:=10246) (v:=15431) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372149760=939977126 :=
  positive_midpoint (a:=21372026880) (b:=21372149760) (c:=21372272640) (lo:=939971956) (mid:=939977126) (hi:=939982202) (u:=5170) (v:=5076) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372133730=939976464 :=
  positive_midpoint (a:=21372026880) (b:=21372133730) (c:=21372149760) (lo:=939971956) (mid:=939976464) (hi:=939977126) (u:=4508) (v:=662) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372225084=939980282 :=
  positive_midpoint (a:=21372149760) (b:=21372225084) (c:=21372272640) (lo:=939977126) (mid:=939980282) (hi:=939982202) (u:=3156) (v:=1920) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372407795=939987909 :=
  positive_midpoint (a:=21372272640) (b:=21372407795) (c:=21372641280) (lo:=939982202) (mid:=939987909) (hi:=939997633) (u:=5707) (v:=9724) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372395520=939987382 :=
  positive_midpoint (a:=21372272640) (b:=21372395520) (c:=21372407795) (lo:=939982202) (mid:=939987382) (hi:=939987909) (u:=5180) (v:=527) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372518400=939992510 :=
  positive_midpoint (a:=21372407795) (b:=21372518400) (c:=21372641280) (lo:=939987909) (mid:=939992510) (hi:=939997633) (u:=4601) (v:=5123) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373009920=940013220 :=
  positive_midpoint (a:=21372641280) (b:=21373009920) (c:=21373378560) (lo:=939997633) (mid:=940013220) (hi:=940028682) (u:=15587) (v:=15462) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372887040=940008028 :=
  positive_midpoint (a:=21372641280) (b:=21372887040) (c:=21373009920) (lo:=939997633) (mid:=940008028) (hi:=940013220) (u:=10395) (v:=5192) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372764160=940002807 :=
  positive_midpoint (a:=21372641280) (b:=21372764160) (c:=21372887040) (lo:=939997633) (mid:=940002807) (hi:=940008028) (u:=5174) (v:=5221) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21372955944=940010907 :=
  positive_midpoint (a:=21372887040) (b:=21372955944) (c:=21373009920) (lo:=940008028) (mid:=940010907) (hi:=940013220) (u:=2879) (v:=2313) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373132800=940018344 :=
  positive_midpoint (a:=21373009920) (b:=21373132800) (c:=21373378560) (lo:=940013220) (mid:=940018344) (hi:=940028682) (u:=5124) (v:=10338) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373047305=940014759 :=
  positive_midpoint (a:=21373009920) (b:=21373047305) (c:=21373132800) (lo:=940013220) (mid:=940014759) (hi:=940018344) (u:=1539) (v:=3585) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373255680=940023552 :=
  positive_midpoint (a:=21373132800) (b:=21373255680) (c:=21373378560) (lo:=940018344) (mid:=940023552) (hi:=940028682) (u:=5208) (v:=5130) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank468011FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21367019151:ℕ).primeCounting=939761434 := c1984 h0 h1
theorem rank468001FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21367475710:ℕ).primeCounting=939780596 := c1988 h0 h1
theorem rank467977FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21368571532:ℕ).primeCounting=939826826 := c1998 h0 h1
theorem rank467963FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21369210813:ℕ).primeCounting=939853647 := c2005 h0 h1
theorem rank467953FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21369667466:ℕ).primeCounting=939873010 := c2009 h0 h1
theorem rank467941FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21370215475:ℕ).primeCounting=939895918 := c2015 h0 h1
theorem rank467927FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21370854855:ℕ).primeCounting=939922864 := c2021 h0 h1
theorem rank467903FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21371951024:ℕ).primeCounting=939968805 := c2031 h0 h1
theorem rank467899FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21372133729:ℕ).primeCounting=939976464 := c2033 h0 h1
theorem rank467897FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21372225083:ℕ).primeCounting=939980282 := c2035 h0 h1
theorem rank467893FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21372407794:ℕ).primeCounting=939987909 := c2038 h0 h1
theorem rank467881FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21372955943:ℕ).primeCounting=940010907 := c2043 h0 h1
theorem rank467879FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21373047304:ℕ).primeCounting=940014759 := c2045 h0 h1
end ConfirmedCensus21166940160To21670256640
