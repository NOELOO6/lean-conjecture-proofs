module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c2016 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360601600=897403842 :=
  positive_midpoint (a:=20357518745) (b:=20360601600) (c:=20364042240) (lo:=897274070) (mid:=897403842) (hi:=897548746) (u:=129772) (v:=144904) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359127040=897341740 :=
  positive_midpoint (a:=20357518745) (b:=20359127040) (c:=20360601600) (lo:=897274070) (mid:=897341740) (hi:=897403842) (u:=67670) (v:=62102) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358264743=897305560 :=
  positive_midpoint (a:=20357518745) (b:=20358264743) (c:=20359127040) (lo:=897274070) (mid:=897305560) (hi:=897341740) (u:=31490) (v:=36180) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357775360=897284987 :=
  positive_midpoint (a:=20357518745) (b:=20357775360) (c:=20358264743) (lo:=897274070) (mid:=897284987) (hi:=897305560) (u:=10917) (v:=20573) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357652480=897279789 :=
  positive_midpoint (a:=20357518745) (b:=20357652480) (c:=20357775360) (lo:=897274070) (mid:=897279789) (hi:=897284987) (u:=5719) (v:=5198) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357529600=897274542 :=
  positive_midpoint (a:=20357518745) (b:=20357529600) (c:=20357652480) (lo:=897274070) (mid:=897274542) (hi:=897279789) (u:=472) (v:=5247) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357767405=897284667 :=
  positive_midpoint (a:=20357652480) (b:=20357767405) (c:=20357775360) (lo:=897279789) (mid:=897284667) (hi:=897284987) (u:=4878) (v:=320) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358021120=897295270 :=
  positive_midpoint (a:=20357775360) (b:=20358021120) (c:=20358264743) (lo:=897284987) (mid:=897295270) (hi:=897305560) (u:=10283) (v:=10290) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357898240=897290137 :=
  positive_midpoint (a:=20357775360) (b:=20357898240) (c:=20358021120) (lo:=897284987) (mid:=897290137) (hi:=897295270) (u:=5150) (v:=5133) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358144000=897300468 :=
  positive_midpoint (a:=20358021120) (b:=20358144000) (c:=20358264743) (lo:=897295270) (mid:=897300468) (hi:=897305560) (u:=5198) (v:=5092) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358635520=897321104 :=
  positive_midpoint (a:=20358264743) (b:=20358635520) (c:=20359127040) (lo:=897305560) (mid:=897321104) (hi:=897341740) (u:=15544) (v:=20636) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358389760=897310815 :=
  positive_midpoint (a:=20358264743) (b:=20358389760) (c:=20358635520) (lo:=897305560) (mid:=897310815) (hi:=897321104) (u:=5255) (v:=10289) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358266880=897305658 :=
  positive_midpoint (a:=20358264743) (b:=20358266880) (c:=20358389760) (lo:=897305560) (mid:=897305658) (hi:=897310815) (u:=98) (v:=5157) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358512640=897315950 :=
  positive_midpoint (a:=20358389760) (b:=20358512640) (c:=20358635520) (lo:=897310815) (mid:=897315950) (hi:=897321104) (u:=5135) (v:=5154) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358881280=897331461 :=
  positive_midpoint (a:=20358635520) (b:=20358881280) (c:=20359127040) (lo:=897321104) (mid:=897331461) (hi:=897341740) (u:=10357) (v:=10279) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20358758400=897326326 :=
  positive_midpoint (a:=20358635520) (b:=20358758400) (c:=20358881280) (lo:=897321104) (mid:=897326326) (hi:=897331461) (u:=5222) (v:=5135) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359004160=897336612 :=
  positive_midpoint (a:=20358881280) (b:=20359004160) (c:=20359127040) (lo:=897331461) (mid:=897336612) (hi:=897341740) (u:=5151) (v:=5128) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359864320=897372717 :=
  positive_midpoint (a:=20359127040) (b:=20359864320) (c:=20360601600) (lo:=897341740) (mid:=897372717) (hi:=897403842) (u:=30977) (v:=31125) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359508196=897357727 :=
  positive_midpoint (a:=20359127040) (b:=20359508196) (c:=20359864320) (lo:=897341740) (mid:=897357727) (hi:=897372717) (u:=15987) (v:=14990) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359372800=897352064 :=
  positive_midpoint (a:=20359127040) (b:=20359372800) (c:=20359508196) (lo:=897341740) (mid:=897352064) (hi:=897357727) (u:=10324) (v:=5663) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359249920=897346878 :=
  positive_midpoint (a:=20359127040) (b:=20359249920) (c:=20359372800) (lo:=897341740) (mid:=897346878) (hi:=897352064) (u:=5138) (v:=5186) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359495680=897357206 :=
  positive_midpoint (a:=20359372800) (b:=20359495680) (c:=20359508196) (lo:=897352064) (mid:=897357206) (hi:=897357727) (u:=5142) (v:=521) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359674001=897364662 :=
  positive_midpoint (a:=20359508196) (b:=20359674001) (c:=20359864320) (lo:=897357727) (mid:=897364662) (hi:=897372717) (u:=6935) (v:=8055) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359618560=897362322 :=
  positive_midpoint (a:=20359508196) (b:=20359618560) (c:=20359674001) (lo:=897357727) (mid:=897362322) (hi:=897364662) (u:=4595) (v:=2340) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359741440=897367561 :=
  positive_midpoint (a:=20359674001) (b:=20359741440) (c:=20359864320) (lo:=897364662) (mid:=897367561) (hi:=897372717) (u:=2899) (v:=5156) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360232960=897388242 :=
  positive_midpoint (a:=20359864320) (b:=20360232960) (c:=20360601600) (lo:=897372717) (mid:=897388242) (hi:=897403842) (u:=15525) (v:=15600) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360005620=897378652 :=
  positive_midpoint (a:=20359864320) (b:=20360005620) (c:=20360232960) (lo:=897372717) (mid:=897378652) (hi:=897388242) (u:=5935) (v:=9590) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20359987200=897377894 :=
  positive_midpoint (a:=20359864320) (b:=20359987200) (c:=20360005620) (lo:=897372717) (mid:=897377894) (hi:=897378652) (u:=5177) (v:=758) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360110080=897383074 :=
  positive_midpoint (a:=20360005620) (b:=20360110080) (c:=20360232960) (lo:=897378652) (mid:=897383074) (hi:=897388242) (u:=4422) (v:=5168) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360420158=897396222 :=
  positive_midpoint (a:=20360232960) (b:=20360420158) (c:=20360601600) (lo:=897388242) (mid:=897396222) (hi:=897403842) (u:=7980) (v:=7620) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360355840=897393460 :=
  positive_midpoint (a:=20360232960) (b:=20360355840) (c:=20360420158) (lo:=897388242) (mid:=897393460) (hi:=897396222) (u:=5218) (v:=2762) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360478720=897398675 :=
  positive_midpoint (a:=20360420158) (b:=20360478720) (c:=20360601600) (lo:=897396222) (mid:=897398675) (hi:=897403842) (u:=2453) (v:=5167) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362321920=897476232 :=
  positive_midpoint (a:=20360601600) (b:=20362321920) (c:=20364042240) (lo:=897403842) (mid:=897476232) (hi:=897548746) (u:=72390) (v:=72514) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361338880=897434934 :=
  positive_midpoint (a:=20360601600) (b:=20361338880) (c:=20362321920) (lo:=897403842) (mid:=897434934) (hi:=897476232) (u:=31092) (v:=41298) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360970240=897419362 :=
  positive_midpoint (a:=20360601600) (b:=20360970240) (c:=20361338880) (lo:=897403842) (mid:=897419362) (hi:=897434934) (u:=15520) (v:=15572) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360847360=897414243 :=
  positive_midpoint (a:=20360601600) (b:=20360847360) (c:=20360970240) (lo:=897403842) (mid:=897414243) (hi:=897419362) (u:=10401) (v:=5119) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360724480=897409048 :=
  positive_midpoint (a:=20360601600) (b:=20360724480) (c:=20360847360) (lo:=897403842) (mid:=897409048) (hi:=897414243) (u:=5206) (v:=5195) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20360917626=897417213 :=
  positive_midpoint (a:=20360847360) (b:=20360917626) (c:=20360970240) (lo:=897414243) (mid:=897417213) (hi:=897419362) (u:=2970) (v:=2149) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361216000=897429737 :=
  positive_midpoint (a:=20360970240) (b:=20361216000) (c:=20361338880) (lo:=897419362) (mid:=897429737) (hi:=897434934) (u:=10375) (v:=5197) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361093120=897424511 :=
  positive_midpoint (a:=20360970240) (b:=20361093120) (c:=20361216000) (lo:=897419362) (mid:=897424511) (hi:=897429737) (u:=5149) (v:=5226) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361249285=897431169 :=
  positive_midpoint (a:=20361216000) (b:=20361249285) (c:=20361338880) (lo:=897429737) (mid:=897431169) (hi:=897434934) (u:=1432) (v:=3765) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361830400=897455512 :=
  positive_midpoint (a:=20361338880) (b:=20361830400) (c:=20362321920) (lo:=897434934) (mid:=897455512) (hi:=897476232) (u:=20578) (v:=20720) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361584640=897445224 :=
  positive_midpoint (a:=20361338880) (b:=20361584640) (c:=20361830400) (lo:=897434934) (mid:=897445224) (hi:=897455512) (u:=10290) (v:=10288) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361461760=897440050 :=
  positive_midpoint (a:=20361338880) (b:=20361461760) (c:=20361584640) (lo:=897434934) (mid:=897440050) (hi:=897445224) (u:=5116) (v:=5174) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361707520=897450374 :=
  positive_midpoint (a:=20361584640) (b:=20361707520) (c:=20361830400) (lo:=897445224) (mid:=897450374) (hi:=897455512) (u:=5150) (v:=5138) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362076160=897465872 :=
  positive_midpoint (a:=20361830400) (b:=20362076160) (c:=20362321920) (lo:=897455512) (mid:=897465872) (hi:=897476232) (u:=10360) (v:=10360) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20361953280=897460669 :=
  positive_midpoint (a:=20361830400) (b:=20361953280) (c:=20362076160) (lo:=897455512) (mid:=897460669) (hi:=897465872) (u:=5157) (v:=5203) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362199040=897471076 :=
  positive_midpoint (a:=20362076160) (b:=20362199040) (c:=20362321920) (lo:=897465872) (mid:=897471076) (hi:=897476232) (u:=5204) (v:=5156) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363182080=897512478 :=
  positive_midpoint (a:=20362321920) (b:=20363182080) (c:=20364042240) (lo:=897476232) (mid:=897512478) (hi:=897548746) (u:=36246) (v:=36268) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362813440=897497034 :=
  positive_midpoint (a:=20362321920) (b:=20362813440) (c:=20363182080) (lo:=897476232) (mid:=897497034) (hi:=897512478) (u:=20802) (v:=15444) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362567680=897486637 :=
  positive_midpoint (a:=20362321920) (b:=20362567680) (c:=20362813440) (lo:=897476232) (mid:=897486637) (hi:=897497034) (u:=10405) (v:=10397) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362444800=897481465 :=
  positive_midpoint (a:=20362321920) (b:=20362444800) (c:=20362567680) (lo:=897476232) (mid:=897481465) (hi:=897486637) (u:=5233) (v:=5172) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362690560=897491803 :=
  positive_midpoint (a:=20362567680) (b:=20362690560) (c:=20362813440) (lo:=897486637) (mid:=897491803) (hi:=897497034) (u:=5166) (v:=5231) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363059200=897507377 :=
  positive_midpoint (a:=20362813440) (b:=20363059200) (c:=20363182080) (lo:=897497034) (mid:=897507377) (hi:=897512478) (u:=10343) (v:=5101) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20362936320=897502261 :=
  positive_midpoint (a:=20362813440) (b:=20362936320) (c:=20363059200) (lo:=897497034) (mid:=897502261) (hi:=897507377) (u:=5227) (v:=5116) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363156534=897511433 :=
  positive_midpoint (a:=20363059200) (b:=20363156534) (c:=20363182080) (lo:=897507377) (mid:=897511433) (hi:=897512478) (u:=4056) (v:=1045) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363550720=897528175 :=
  positive_midpoint (a:=20363182080) (b:=20363550720) (c:=20364042240) (lo:=897512478) (mid:=897528175) (hi:=897548746) (u:=15697) (v:=20571) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363304960=897517762 :=
  positive_midpoint (a:=20363182080) (b:=20363304960) (c:=20363550720) (lo:=897512478) (mid:=897517762) (hi:=897528175) (u:=5284) (v:=10413) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363239466=897514972 :=
  positive_midpoint (a:=20363182080) (b:=20363239466) (c:=20363304960) (lo:=897512478) (mid:=897514972) (hi:=897517762) (u:=2494) (v:=2790) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363427840=897522936 :=
  positive_midpoint (a:=20363304960) (b:=20363427840) (c:=20363550720) (lo:=897517762) (mid:=897522936) (hi:=897528175) (u:=5174) (v:=5239) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363796480=897538476 :=
  positive_midpoint (a:=20363550720) (b:=20363796480) (c:=20364042240) (lo:=897528175) (mid:=897538476) (hi:=897548746) (u:=10301) (v:=10270) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363673600=897533381 :=
  positive_midpoint (a:=20363550720) (b:=20363673600) (c:=20363796480) (lo:=897528175) (mid:=897533381) (hi:=897538476) (u:=5206) (v:=5095) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20363919360=897543637 :=
  positive_midpoint (a:=20363796480) (b:=20363919360) (c:=20364042240) (lo:=897538476) (mid:=897543637) (hi:=897548746) (u:=5161) (v:=5109) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank491219FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20357518744:ℕ).primeCounting=897274070 := c1984 h0 h1
theorem rank491213FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20357767404:ℕ).primeCounting=897284667 := c1987 h0 h1
theorem rank491201FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20358264742:ℕ).primeCounting=897305560 := c1992 h0 h1
theorem rank491171FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20359508195:ℕ).primeCounting=897357727 := c2004 h0 h1
theorem rank491167FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20359674000:ℕ).primeCounting=897364662 := c2006 h0 h1
theorem rank491159FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20360005619:ℕ).primeCounting=897378652 := c2010 h0 h1
theorem rank491149FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20360420157:ℕ).primeCounting=897396222 := c2014 h0 h1
theorem rank491137FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20360917625:ℕ).primeCounting=897417213 := c2019 h0 h1
theorem rank491129FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20361249284:ℕ).primeCounting=897431169 := c2023 h0 h1
theorem rank491083FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20363156533:ℕ).primeCounting=897511433 := c2039 h0 h1
theorem rank491081FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20363239465:ℕ).primeCounting=897514972 := c2041 h0 h1
end ConfirmedCensus20160307200To20663623680
