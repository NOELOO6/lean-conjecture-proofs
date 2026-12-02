module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c2016 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489710080=1526754656 :=
  positive_midpoint (a:=35486269440) (b:=35489710080) (c:=35493273600) (lo:=1526612664) (mid:=1526754656) (hi:=1526901166) (u:=141992) (v:=146510) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487989760=1526683563 :=
  positive_midpoint (a:=35486269440) (b:=35487989760) (c:=35489710080) (lo:=1526612664) (mid:=1526683563) (hi:=1526754656) (u:=70899) (v:=71093) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487129600=1526648075 :=
  positive_midpoint (a:=35486269440) (b:=35487129600) (c:=35487989760) (lo:=1526612664) (mid:=1526648075) (hi:=1526683563) (u:=35411) (v:=35488) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486638080=1526627830 :=
  positive_midpoint (a:=35486269440) (b:=35486638080) (c:=35487129600) (lo:=1526612664) (mid:=1526627830) (hi:=1526648075) (u:=15166) (v:=20245) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486515200=1526622735 :=
  positive_midpoint (a:=35486269440) (b:=35486515200) (c:=35486638080) (lo:=1526612664) (mid:=1526622735) (hi:=1526627830) (u:=10071) (v:=5095) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486392320=1526617741 :=
  positive_midpoint (a:=35486269440) (b:=35486392320) (c:=35486515200) (lo:=1526612664) (mid:=1526617741) (hi:=1526622735) (u:=5077) (v:=4994) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486538182=1526623663 :=
  positive_midpoint (a:=35486515200) (b:=35486538182) (c:=35486638080) (lo:=1526622735) (mid:=1526623663) (hi:=1526627830) (u:=928) (v:=4167) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486883840=1526637922 :=
  positive_midpoint (a:=35486638080) (b:=35486883840) (c:=35487129600) (lo:=1526627830) (mid:=1526637922) (hi:=1526648075) (u:=10092) (v:=10153) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486760960=1526632861 :=
  positive_midpoint (a:=35486638080) (b:=35486760960) (c:=35486883840) (lo:=1526627830) (mid:=1526632861) (hi:=1526637922) (u:=5031) (v:=5061) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487006720=1526643055 :=
  positive_midpoint (a:=35486883840) (b:=35487006720) (c:=35487129600) (lo:=1526637922) (mid:=1526643055) (hi:=1526648075) (u:=5133) (v:=5020) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487498240=1526663297 :=
  positive_midpoint (a:=35487129600) (b:=35487498240) (c:=35487989760) (lo:=1526648075) (mid:=1526663297) (hi:=1526683563) (u:=15222) (v:=20266) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487293775=1526654890 :=
  positive_midpoint (a:=35487129600) (b:=35487293775) (c:=35487498240) (lo:=1526648075) (mid:=1526654890) (hi:=1526663297) (u:=6815) (v:=8407) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487252480=1526653155 :=
  positive_midpoint (a:=35487129600) (b:=35487252480) (c:=35487293775) (lo:=1526648075) (mid:=1526653155) (hi:=1526654890) (u:=5080) (v:=1735) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487375360=1526658241 :=
  positive_midpoint (a:=35487293775) (b:=35487375360) (c:=35487498240) (lo:=1526654890) (mid:=1526658241) (hi:=1526663297) (u:=3351) (v:=5056) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487744000=1526673424 :=
  positive_midpoint (a:=35487498240) (b:=35487744000) (c:=35487989760) (lo:=1526663297) (mid:=1526673424) (hi:=1526683563) (u:=10127) (v:=10139) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487621120=1526668342 :=
  positive_midpoint (a:=35487498240) (b:=35487621120) (c:=35487744000) (lo:=1526663297) (mid:=1526668342) (hi:=1526673424) (u:=5045) (v:=5082) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35487866880=1526678512 :=
  positive_midpoint (a:=35487744000) (b:=35487866880) (c:=35487989760) (lo:=1526673424) (mid:=1526678512) (hi:=1526683563) (u:=5088) (v:=5051) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488849920=1526719255 :=
  positive_midpoint (a:=35487989760) (b:=35488849920) (c:=35489710080) (lo:=1526683563) (mid:=1526719255) (hi:=1526754656) (u:=35692) (v:=35401) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488358400=1526698943 :=
  positive_midpoint (a:=35487989760) (b:=35488358400) (c:=35488849920) (lo:=1526683563) (mid:=1526698943) (hi:=1526719255) (u:=15380) (v:=20312) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488235520=1526693827 :=
  positive_midpoint (a:=35487989760) (b:=35488235520) (c:=35488358400) (lo:=1526683563) (mid:=1526693827) (hi:=1526698943) (u:=10264) (v:=5116) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488112640=1526688723 :=
  positive_midpoint (a:=35487989760) (b:=35488112640) (c:=35488235520) (lo:=1526683563) (mid:=1526688723) (hi:=1526693827) (u:=5160) (v:=5104) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488301282=1526696579 :=
  positive_midpoint (a:=35488235520) (b:=35488301282) (c:=35488358400) (lo:=1526693827) (mid:=1526696579) (hi:=1526698943) (u:=2752) (v:=2364) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488604160=1526709056 :=
  positive_midpoint (a:=35488358400) (b:=35488604160) (c:=35488849920) (lo:=1526698943) (mid:=1526709056) (hi:=1526719255) (u:=10113) (v:=10199) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488481280=1526704024 :=
  positive_midpoint (a:=35488358400) (b:=35488481280) (c:=35488604160) (lo:=1526698943) (mid:=1526704024) (hi:=1526709056) (u:=5081) (v:=5032) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488727040=1526714185 :=
  positive_midpoint (a:=35488604160) (b:=35488727040) (c:=35488849920) (lo:=1526709056) (mid:=1526714185) (hi:=1526719255) (u:=5129) (v:=5070) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489218560=1526734379 :=
  positive_midpoint (a:=35488849920) (b:=35489218560) (c:=35489710080) (lo:=1526719255) (mid:=1526734379) (hi:=1526754656) (u:=15124) (v:=20277) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489056950=1526727798 :=
  positive_midpoint (a:=35488849920) (b:=35489056950) (c:=35489218560) (lo:=1526719255) (mid:=1526727798) (hi:=1526734379) (u:=8543) (v:=6581) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35488972800=1526724359 :=
  positive_midpoint (a:=35488849920) (b:=35488972800) (c:=35489056950) (lo:=1526719255) (mid:=1526724359) (hi:=1526727798) (u:=5104) (v:=3439) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489095680=1526729347 :=
  positive_midpoint (a:=35489056950) (b:=35489095680) (c:=35489218560) (lo:=1526727798) (mid:=1526729347) (hi:=1526734379) (u:=1549) (v:=5032) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489464320=1526744580 :=
  positive_midpoint (a:=35489218560) (b:=35489464320) (c:=35489710080) (lo:=1526734379) (mid:=1526744580) (hi:=1526754656) (u:=10201) (v:=10076) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489341440=1526739458 :=
  positive_midpoint (a:=35489218560) (b:=35489341440) (c:=35489464320) (lo:=1526734379) (mid:=1526739458) (hi:=1526744580) (u:=5079) (v:=5122) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489587200=1526749632 :=
  positive_midpoint (a:=35489464320) (b:=35489587200) (c:=35489710080) (lo:=1526744580) (mid:=1526749632) (hi:=1526754656) (u:=5052) (v:=5024) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491430400=1526825408 :=
  positive_midpoint (a:=35489710080) (b:=35491430400) (c:=35493273600) (lo:=1526754656) (mid:=1526825408) (hi:=1526901166) (u:=70752) (v:=75758) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490570240=1526790138 :=
  positive_midpoint (a:=35489710080) (b:=35490570240) (c:=35491430400) (lo:=1526754656) (mid:=1526790138) (hi:=1526825408) (u:=35482) (v:=35270) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490201600=1526774890 :=
  positive_midpoint (a:=35489710080) (b:=35490201600) (c:=35490570240) (lo:=1526754656) (mid:=1526774890) (hi:=1526790138) (u:=20234) (v:=15248) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489955840=1526764752 :=
  positive_midpoint (a:=35489710080) (b:=35489955840) (c:=35490201600) (lo:=1526754656) (mid:=1526764752) (hi:=1526774890) (u:=10096) (v:=10138) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35489832960=1526759694 :=
  positive_midpoint (a:=35489710080) (b:=35489832960) (c:=35489955840) (lo:=1526754656) (mid:=1526759694) (hi:=1526764752) (u:=5038) (v:=5058) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490078720=1526769845 :=
  positive_midpoint (a:=35489955840) (b:=35490078720) (c:=35490201600) (lo:=1526764752) (mid:=1526769845) (hi:=1526774890) (u:=5093) (v:=5045) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490324480=1526779977 :=
  positive_midpoint (a:=35490201600) (b:=35490324480) (c:=35490570240) (lo:=1526774890) (mid:=1526779977) (hi:=1526790138) (u:=5087) (v:=10161) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490316468=1526779636 :=
  positive_midpoint (a:=35490201600) (b:=35490316468) (c:=35490324480) (lo:=1526774890) (mid:=1526779636) (hi:=1526779977) (u:=4746) (v:=341) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490447360=1526785052 :=
  positive_midpoint (a:=35490324480) (b:=35490447360) (c:=35490570240) (lo:=1526779977) (mid:=1526785052) (hi:=1526790138) (u:=5075) (v:=5086) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491061760=1526810333 :=
  positive_midpoint (a:=35490570240) (b:=35491061760) (c:=35491430400) (lo:=1526790138) (mid:=1526810333) (hi:=1526825408) (u:=20195) (v:=15075) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490816000=1526800222 :=
  positive_midpoint (a:=35490570240) (b:=35490816000) (c:=35491061760) (lo:=1526790138) (mid:=1526800222) (hi:=1526810333) (u:=10084) (v:=10111) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490693120=1526795197 :=
  positive_midpoint (a:=35490570240) (b:=35490693120) (c:=35490816000) (lo:=1526790138) (mid:=1526795197) (hi:=1526800222) (u:=5059) (v:=5025) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35490938880=1526805268 :=
  positive_midpoint (a:=35490816000) (b:=35490938880) (c:=35491061760) (lo:=1526800222) (mid:=1526805268) (hi:=1526810333) (u:=5046) (v:=5065) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491184640=1526815356 :=
  positive_midpoint (a:=35491061760) (b:=35491184640) (c:=35491430400) (lo:=1526810333) (mid:=1526815356) (hi:=1526825408) (u:=5023) (v:=10052) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491072221=1526810768 :=
  positive_midpoint (a:=35491061760) (b:=35491072221) (c:=35491184640) (lo:=1526810333) (mid:=1526810768) (hi:=1526815356) (u:=435) (v:=4588) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491307520=1526820364 :=
  positive_midpoint (a:=35491184640) (b:=35491307520) (c:=35491430400) (lo:=1526815356) (mid:=1526820364) (hi:=1526825408) (u:=5008) (v:=5044) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492413440=1526865761 :=
  positive_midpoint (a:=35491430400) (b:=35492413440) (c:=35493273600) (lo:=1526825408) (mid:=1526865761) (hi:=1526901166) (u:=40353) (v:=35405) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491921920=1526845570 :=
  positive_midpoint (a:=35491430400) (b:=35491921920) (c:=35492413440) (lo:=1526825408) (mid:=1526845570) (hi:=1526865761) (u:=20162) (v:=20191) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491676160=1526835503 :=
  positive_midpoint (a:=35491430400) (b:=35491676160) (c:=35491921920) (lo:=1526825408) (mid:=1526835503) (hi:=1526845570) (u:=10095) (v:=10067) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491553280=1526830433 :=
  positive_midpoint (a:=35491430400) (b:=35491553280) (c:=35491676160) (lo:=1526825408) (mid:=1526830433) (hi:=1526835503) (u:=5025) (v:=5070) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35491799040=1526840625 :=
  positive_midpoint (a:=35491676160) (b:=35491799040) (c:=35491921920) (lo:=1526835503) (mid:=1526840625) (hi:=1526845570) (u:=5122) (v:=4945) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492167680=1526855677 :=
  positive_midpoint (a:=35491921920) (b:=35492167680) (c:=35492413440) (lo:=1526845570) (mid:=1526855677) (hi:=1526865761) (u:=10107) (v:=10084) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492044800=1526850605 :=
  positive_midpoint (a:=35491921920) (b:=35492044800) (c:=35492167680) (lo:=1526845570) (mid:=1526850605) (hi:=1526855677) (u:=5035) (v:=5072) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492290560=1526860703 :=
  positive_midpoint (a:=35492167680) (b:=35492290560) (c:=35492413440) (lo:=1526855677) (mid:=1526860703) (hi:=1526865761) (u:=5026) (v:=5058) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492835772=1526883167 :=
  positive_midpoint (a:=35492413440) (b:=35492835772) (c:=35493273600) (lo:=1526865761) (mid:=1526883167) (hi:=1526901166) (u:=17406) (v:=17999) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492659200=1526875900 :=
  positive_midpoint (a:=35492413440) (b:=35492659200) (c:=35492835772) (lo:=1526865761) (mid:=1526875900) (hi:=1526883167) (u:=10139) (v:=7267) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492536320=1526870785 :=
  positive_midpoint (a:=35492413440) (b:=35492536320) (c:=35492659200) (lo:=1526865761) (mid:=1526870785) (hi:=1526875900) (u:=5024) (v:=5115) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492782080=1526880951 :=
  positive_midpoint (a:=35492659200) (b:=35492782080) (c:=35492835772) (lo:=1526875900) (mid:=1526880951) (hi:=1526883167) (u:=5051) (v:=2216) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493027840=1526890976 :=
  positive_midpoint (a:=35492835772) (b:=35493027840) (c:=35493273600) (lo:=1526883167) (mid:=1526890976) (hi:=1526901166) (u:=7809) (v:=10190) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35492904960=1526886002 :=
  positive_midpoint (a:=35492835772) (b:=35492904960) (c:=35493027840) (lo:=1526883167) (mid:=1526886002) (hi:=1526890976) (u:=2835) (v:=4974) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493150720=1526896045 :=
  positive_midpoint (a:=35493027840) (b:=35493150720) (c:=35493273600) (lo:=1526890976) (mid:=1526896045) (hi:=1526901166) (u:=5069) (v:=5121) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank281797FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35486538181:ℕ).primeCounting=1526623663 := c1987 h0 h1
theorem rank281791FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35487293774:ℕ).primeCounting=1526654890 := c1994 h0 h1
theorem rank281783FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35488301281:ℕ).primeCounting=1526696579 := c2003 h0 h1
theorem rank281777FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35489056949:ℕ).primeCounting=1526727798 := c2010 h0 h1
theorem rank281767FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35490316467:ℕ).primeCounting=1526779636 := c2021 h0 h1
theorem rank281761FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35491072220:ℕ).primeCounting=1526810768 := c2029 h0 h1
theorem rank281747FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35492835771:ℕ).primeCounting=1526883167 := c2044 h0 h1
end ConfirmedCensus35259801600To35763118080
