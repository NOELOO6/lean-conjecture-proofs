module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c2016 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433448960=1234998167 :=
  positive_midpoint (a:=28430008320) (b:=28433448960) (c:=28437012480) (lo:=1234855229) (mid:=1234998167) (hi:=1235146430) (u:=142938) (v:=148263) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431605760=1234921548 :=
  positive_midpoint (a:=28430008320) (b:=28431605760) (c:=28433448960) (lo:=1234855229) (mid:=1234921548) (hi:=1234998167) (u:=66319) (v:=76619) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430817870=1234888731 :=
  positive_midpoint (a:=28430008320) (b:=28430817870) (c:=28431605760) (lo:=1234855229) (mid:=1234888731) (hi:=1234921548) (u:=33502) (v:=32817) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430499840=1234875626 :=
  positive_midpoint (a:=28430008320) (b:=28430499840) (c:=28430817870) (lo:=1234855229) (mid:=1234875626) (hi:=1234888731) (u:=20397) (v:=13105) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430254080=1234865468 :=
  positive_midpoint (a:=28430008320) (b:=28430254080) (c:=28430499840) (lo:=1234855229) (mid:=1234865468) (hi:=1234875626) (u:=10239) (v:=10158) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430131200=1234860398 :=
  positive_midpoint (a:=28430008320) (b:=28430131200) (c:=28430254080) (lo:=1234855229) (mid:=1234860398) (hi:=1234865468) (u:=5169) (v:=5070) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430376960=1234870535 :=
  positive_midpoint (a:=28430254080) (b:=28430376960) (c:=28430499840) (lo:=1234865468) (mid:=1234870535) (hi:=1234875626) (u:=5067) (v:=5091) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430656208=1234882133 :=
  positive_midpoint (a:=28430499840) (b:=28430656208) (c:=28430817870) (lo:=1234875626) (mid:=1234882133) (hi:=1234888731) (u:=6507) (v:=6598) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430622720=1234880735 :=
  positive_midpoint (a:=28430499840) (b:=28430622720) (c:=28430656208) (lo:=1234875626) (mid:=1234880735) (hi:=1234882133) (u:=5109) (v:=1398) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430745600=1234885770 :=
  positive_midpoint (a:=28430656208) (b:=28430745600) (c:=28430817870) (lo:=1234882133) (mid:=1234885770) (hi:=1234888731) (u:=3637) (v:=2961) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431141198=1234902180 :=
  positive_midpoint (a:=28430817870) (b:=28431141198) (c:=28431605760) (lo:=1234888731) (mid:=1234902180) (hi:=1234921548) (u:=13449) (v:=19368) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430991360=1234895868 :=
  positive_midpoint (a:=28430817870) (b:=28430991360) (c:=28431141198) (lo:=1234888731) (mid:=1234895868) (hi:=1234902180) (u:=7137) (v:=6312) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430868480=1234890825 :=
  positive_midpoint (a:=28430817870) (b:=28430868480) (c:=28430991360) (lo:=1234888731) (mid:=1234890825) (hi:=1234895868) (u:=2094) (v:=5043) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431114240=1234901020 :=
  positive_midpoint (a:=28430991360) (b:=28431114240) (c:=28431141198) (lo:=1234895868) (mid:=1234901020) (hi:=1234902180) (u:=5152) (v:=1160) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431360000=1234911274 :=
  positive_midpoint (a:=28431141198) (b:=28431360000) (c:=28431605760) (lo:=1234902180) (mid:=1234911274) (hi:=1234921548) (u:=9094) (v:=10274) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431237120=1234906191 :=
  positive_midpoint (a:=28431141198) (b:=28431237120) (c:=28431360000) (lo:=1234902180) (mid:=1234906191) (hi:=1234911274) (u:=4011) (v:=5083) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431482880=1234916373 :=
  positive_midpoint (a:=28431360000) (b:=28431482880) (c:=28431605760) (lo:=1234911274) (mid:=1234916373) (hi:=1234921548) (u:=5099) (v:=5175) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432588800=1234962320 :=
  positive_midpoint (a:=28431605760) (b:=28432588800) (c:=28433448960) (lo:=1234921548) (mid:=1234962320) (hi:=1234998167) (u:=40772) (v:=35847) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432097280=1234941832 :=
  positive_midpoint (a:=28431605760) (b:=28432097280) (c:=28432588800) (lo:=1234921548) (mid:=1234941832) (hi:=1234962320) (u:=20284) (v:=20488) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431851520=1234931778 :=
  positive_midpoint (a:=28431605760) (b:=28431851520) (c:=28432097280) (lo:=1234921548) (mid:=1234931778) (hi:=1234941832) (u:=10230) (v:=10054) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431728640=1234926702 :=
  positive_midpoint (a:=28431605760) (b:=28431728640) (c:=28431851520) (lo:=1234921548) (mid:=1234926702) (hi:=1234931778) (u:=5154) (v:=5076) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28431974400=1234936793 :=
  positive_midpoint (a:=28431851520) (b:=28431974400) (c:=28432097280) (lo:=1234931778) (mid:=1234936793) (hi:=1234941832) (u:=5015) (v:=5039) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432343040=1234952033 :=
  positive_midpoint (a:=28432097280) (b:=28432343040) (c:=28432588800) (lo:=1234941832) (mid:=1234952033) (hi:=1234962320) (u:=10201) (v:=10287) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432220160=1234946891 :=
  positive_midpoint (a:=28432097280) (b:=28432220160) (c:=28432343040) (lo:=1234941832) (mid:=1234946891) (hi:=1234952033) (u:=5059) (v:=5142) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432465920=1234957212 :=
  positive_midpoint (a:=28432343040) (b:=28432465920) (c:=28432588800) (lo:=1234952033) (mid:=1234957212) (hi:=1234962320) (u:=5179) (v:=5108) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432957440=1234977760 :=
  positive_midpoint (a:=28432588800) (b:=28432957440) (c:=28433448960) (lo:=1234962320) (mid:=1234977760) (hi:=1234998167) (u:=15440) (v:=20407) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432757950=1234969383 :=
  positive_midpoint (a:=28432588800) (b:=28432757950) (c:=28432957440) (lo:=1234962320) (mid:=1234969383) (hi:=1234977760) (u:=7063) (v:=8377) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432711680=1234967439 :=
  positive_midpoint (a:=28432588800) (b:=28432711680) (c:=28432757950) (lo:=1234962320) (mid:=1234967439) (hi:=1234969383) (u:=5119) (v:=1944) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28432834560=1234972568 :=
  positive_midpoint (a:=28432757950) (b:=28432834560) (c:=28432957440) (lo:=1234969383) (mid:=1234972568) (hi:=1234977760) (u:=3185) (v:=5192) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433203200=1234987959 :=
  positive_midpoint (a:=28432957440) (b:=28433203200) (c:=28433448960) (lo:=1234977760) (mid:=1234987959) (hi:=1234998167) (u:=10199) (v:=10208) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433080320=1234982858 :=
  positive_midpoint (a:=28432957440) (b:=28433080320) (c:=28433203200) (lo:=1234977760) (mid:=1234982858) (hi:=1234987959) (u:=5098) (v:=5101) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433326080=1234993102 :=
  positive_midpoint (a:=28433203200) (b:=28433326080) (c:=28433448960) (lo:=1234987959) (mid:=1234993102) (hi:=1234998167) (u:=5143) (v:=5065) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435292160=1235074891 :=
  positive_midpoint (a:=28433448960) (b:=28435292160) (c:=28437012480) (lo:=1234998167) (mid:=1235074891) (hi:=1235146430) (u:=76724) (v:=71539) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434309120=1235033988 :=
  positive_midpoint (a:=28433448960) (b:=28434309120) (c:=28435292160) (lo:=1234998167) (mid:=1235033988) (hi:=1235074891) (u:=35821) (v:=40903) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433940480=1235018692 :=
  positive_midpoint (a:=28433448960) (b:=28433940480) (c:=28434309120) (lo:=1234998167) (mid:=1235018692) (hi:=1235033988) (u:=20525) (v:=15296) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433694720=1235008462 :=
  positive_midpoint (a:=28433448960) (b:=28433694720) (c:=28433940480) (lo:=1234998167) (mid:=1235008462) (hi:=1235018692) (u:=10295) (v:=10230) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433571840=1235003318 :=
  positive_midpoint (a:=28433448960) (b:=28433571840) (c:=28433694720) (lo:=1234998167) (mid:=1235003318) (hi:=1235008462) (u:=5151) (v:=5144) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28433817600=1235013605 :=
  positive_midpoint (a:=28433694720) (b:=28433817600) (c:=28433940480) (lo:=1235008462) (mid:=1235013605) (hi:=1235018692) (u:=5143) (v:=5087) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434063360=1235023710 :=
  positive_midpoint (a:=28433940480) (b:=28434063360) (c:=28434309120) (lo:=1235018692) (mid:=1235023710) (hi:=1235033988) (u:=5018) (v:=10278) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434051483=1235023215 :=
  positive_midpoint (a:=28433940480) (b:=28434051483) (c:=28434063360) (lo:=1235018692) (mid:=1235023215) (hi:=1235023710) (u:=4523) (v:=495) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434186240=1235028829 :=
  positive_midpoint (a:=28434063360) (b:=28434186240) (c:=28434309120) (lo:=1235023710) (mid:=1235028829) (hi:=1235033988) (u:=5119) (v:=5159) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434800640=1235054392 :=
  positive_midpoint (a:=28434309120) (b:=28434800640) (c:=28435292160) (lo:=1235033988) (mid:=1235054392) (hi:=1235074891) (u:=20404) (v:=20499) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434554880=1235044056 :=
  positive_midpoint (a:=28434309120) (b:=28434554880) (c:=28434800640) (lo:=1235033988) (mid:=1235044056) (hi:=1235054392) (u:=10068) (v:=10336) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434432000=1235039014 :=
  positive_midpoint (a:=28434309120) (b:=28434432000) (c:=28434554880) (lo:=1235033988) (mid:=1235039014) (hi:=1235044056) (u:=5026) (v:=5042) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434677760=1235049225 :=
  positive_midpoint (a:=28434554880) (b:=28434677760) (c:=28434800640) (lo:=1235044056) (mid:=1235049225) (hi:=1235054392) (u:=5169) (v:=5167) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435046400=1235064656 :=
  positive_midpoint (a:=28434800640) (b:=28435046400) (c:=28435292160) (lo:=1235054392) (mid:=1235064656) (hi:=1235074891) (u:=10264) (v:=10235) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28434923520=1235059477 :=
  positive_midpoint (a:=28434800640) (b:=28434923520) (c:=28435046400) (lo:=1235054392) (mid:=1235059477) (hi:=1235064656) (u:=5085) (v:=5179) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435169280=1235069726 :=
  positive_midpoint (a:=28435046400) (b:=28435169280) (c:=28435292160) (lo:=1235064656) (mid:=1235069726) (hi:=1235074891) (u:=5070) (v:=5165) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436152320=1235110581 :=
  positive_midpoint (a:=28435292160) (b:=28436152320) (c:=28437012480) (lo:=1235074891) (mid:=1235110581) (hi:=1235146430) (u:=35690) (v:=35849) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435783680=1235095384 :=
  positive_midpoint (a:=28435292160) (b:=28435783680) (c:=28436152320) (lo:=1235074891) (mid:=1235095384) (hi:=1235110581) (u:=20493) (v:=15197) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435537920=1235085052 :=
  positive_midpoint (a:=28435292160) (b:=28435537920) (c:=28435783680) (lo:=1235074891) (mid:=1235085052) (hi:=1235095384) (u:=10161) (v:=10332) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435415040=1235080006 :=
  positive_midpoint (a:=28435292160) (b:=28435415040) (c:=28435537920) (lo:=1235074891) (mid:=1235080006) (hi:=1235085052) (u:=5115) (v:=5046) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435660800=1235090214 :=
  positive_midpoint (a:=28435537920) (b:=28435660800) (c:=28435783680) (lo:=1235085052) (mid:=1235090214) (hi:=1235095384) (u:=5162) (v:=5170) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435992004=1235103993 :=
  positive_midpoint (a:=28435783680) (b:=28435992004) (c:=28436152320) (lo:=1235095384) (mid:=1235103993) (hi:=1235110581) (u:=8609) (v:=6588) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28435906560=1235100434 :=
  positive_midpoint (a:=28435783680) (b:=28435906560) (c:=28435992004) (lo:=1235095384) (mid:=1235100434) (hi:=1235103993) (u:=5050) (v:=3559) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436029440=1235105620 :=
  positive_midpoint (a:=28435992004) (b:=28436029440) (c:=28436152320) (lo:=1235103993) (mid:=1235105620) (hi:=1235110581) (u:=1627) (v:=4961) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436520960=1235125986 :=
  positive_midpoint (a:=28436152320) (b:=28436520960) (c:=28437012480) (lo:=1235110581) (mid:=1235125986) (hi:=1235146430) (u:=15405) (v:=20444) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436398080=1235120894 :=
  positive_midpoint (a:=28436152320) (b:=28436398080) (c:=28436520960) (lo:=1235110581) (mid:=1235120894) (hi:=1235125986) (u:=10313) (v:=5092) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436275200=1235115756 :=
  positive_midpoint (a:=28436152320) (b:=28436275200) (c:=28436398080) (lo:=1235110581) (mid:=1235115756) (hi:=1235120894) (u:=5175) (v:=5138) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436477176=1235124160 :=
  positive_midpoint (a:=28436398080) (b:=28436477176) (c:=28436520960) (lo:=1235120894) (mid:=1235124160) (hi:=1235125986) (u:=3266) (v:=1826) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436766720=1235136152 :=
  positive_midpoint (a:=28436520960) (b:=28436766720) (c:=28437012480) (lo:=1235125986) (mid:=1235136152) (hi:=1235146430) (u:=10166) (v:=10278) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436643840=1235131078 :=
  positive_midpoint (a:=28436520960) (b:=28436643840) (c:=28436766720) (lo:=1235125986) (mid:=1235131078) (hi:=1235136152) (u:=5092) (v:=5074) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28436889600=1235141254 :=
  positive_midpoint (a:=28436766720) (b:=28436889600) (c:=28437012480) (lo:=1235136152) (mid:=1235141254) (hi:=1235146430) (u:=5102) (v:=5176) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank351733FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28430656207:ℕ).primeCounting=1234882133 := c1990 h0 h1
theorem rank351731FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28430817869:ℕ).primeCounting=1234888731 := c1992 h0 h1
theorem rank351727FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28431141197:ℕ).primeCounting=1234902180 := c1996 h0 h1
theorem rank351707FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28432757949:ℕ).primeCounting=1234969383 := c2010 h0 h1
theorem rank351691FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28434051482:ℕ).primeCounting=1235023215 := c2021 h0 h1
theorem rank351667FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28435992003:ℕ).primeCounting=1235103993 := c2038 h0 h1
theorem rank351661FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28436477175:ℕ).primeCounting=1235124160 := c2043 h0 h1
end ConfirmedCensus28213370880To28716687360
