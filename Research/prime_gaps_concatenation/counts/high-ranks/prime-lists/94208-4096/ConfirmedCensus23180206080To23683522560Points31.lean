module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c2016 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390576640=1024673019 :=
  positive_midpoint (a:=23387136000) (b:=23390576640) (c:=23394140160) (lo:=1024529091) (mid:=1024673019) (hi:=1024822195) (u:=143928) (v:=149176) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388979200=1024606148 :=
  positive_midpoint (a:=23387136000) (b:=23388979200) (c:=23390576640) (lo:=1024529091) (mid:=1024606148) (hi:=1024673019) (u:=77057) (v:=66871) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387996160=1024564998 :=
  positive_midpoint (a:=23387136000) (b:=23387996160) (c:=23388979200) (lo:=1024529091) (mid:=1024564998) (hi:=1024606148) (u:=35907) (v:=41150) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387504640=1024544510 :=
  positive_midpoint (a:=23387136000) (b:=23387504640) (c:=23387996160) (lo:=1024529091) (mid:=1024544510) (hi:=1024564998) (u:=15419) (v:=20488) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387381760=1024539446 :=
  positive_midpoint (a:=23387136000) (b:=23387381760) (c:=23387504640) (lo:=1024529091) (mid:=1024539446) (hi:=1024544510) (u:=10355) (v:=5064) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387258880=1024534270 :=
  positive_midpoint (a:=23387136000) (b:=23387258880) (c:=23387381760) (lo:=1024529091) (mid:=1024534270) (hi:=1024539446) (u:=5179) (v:=5176) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387490967=1024543934 :=
  positive_midpoint (a:=23387381760) (b:=23387490967) (c:=23387504640) (lo:=1024539446) (mid:=1024543934) (hi:=1024544510) (u:=4488) (v:=576) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387750400=1024554787 :=
  positive_midpoint (a:=23387504640) (b:=23387750400) (c:=23387996160) (lo:=1024544510) (mid:=1024554787) (hi:=1024564998) (u:=10277) (v:=10211) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387627520=1024549734 :=
  positive_midpoint (a:=23387504640) (b:=23387627520) (c:=23387750400) (lo:=1024544510) (mid:=1024549734) (hi:=1024554787) (u:=5224) (v:=5053) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387873280=1024559885 :=
  positive_midpoint (a:=23387750400) (b:=23387873280) (c:=23387996160) (lo:=1024554787) (mid:=1024559885) (hi:=1024564998) (u:=5098) (v:=5113) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388487680=1024585685 :=
  positive_midpoint (a:=23387996160) (b:=23388487680) (c:=23388979200) (lo:=1024564998) (mid:=1024585685) (hi:=1024606148) (u:=20687) (v:=20463) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388241920=1024575390 :=
  positive_midpoint (a:=23387996160) (b:=23388241920) (c:=23388487680) (lo:=1024564998) (mid:=1024575390) (hi:=1024585685) (u:=10392) (v:=10295) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388119040=1024570206 :=
  positive_midpoint (a:=23387996160) (b:=23388119040) (c:=23388241920) (lo:=1024564998) (mid:=1024570206) (hi:=1024575390) (u:=5208) (v:=5184) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388364800=1024580532 :=
  positive_midpoint (a:=23388241920) (b:=23388364800) (c:=23388487680) (lo:=1024575390) (mid:=1024580532) (hi:=1024585685) (u:=5142) (v:=5153) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388733440=1024595965 :=
  positive_midpoint (a:=23388487680) (b:=23388733440) (c:=23388979200) (lo:=1024585685) (mid:=1024595965) (hi:=1024606148) (u:=10280) (v:=10183) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388610560=1024590836 :=
  positive_midpoint (a:=23388487680) (b:=23388610560) (c:=23388733440) (lo:=1024585685) (mid:=1024590836) (hi:=1024595965) (u:=5151) (v:=5129) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23388856320=1024601047 :=
  positive_midpoint (a:=23388733440) (b:=23388856320) (c:=23388979200) (lo:=1024595965) (mid:=1024601047) (hi:=1024606148) (u:=5082) (v:=5101) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389839360=1024642200 :=
  positive_midpoint (a:=23388979200) (b:=23389839360) (c:=23390576640) (lo:=1024606148) (mid:=1024642200) (hi:=1024673019) (u:=36052) (v:=30819) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389470720=1024626630 :=
  positive_midpoint (a:=23388979200) (b:=23389470720) (c:=23389839360) (lo:=1024606148) (mid:=1024626630) (hi:=1024642200) (u:=20482) (v:=15570) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389224960=1024616423 :=
  positive_midpoint (a:=23388979200) (b:=23389224960) (c:=23389470720) (lo:=1024606148) (mid:=1024616423) (hi:=1024626630) (u:=10275) (v:=10207) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389102080=1024611303 :=
  positive_midpoint (a:=23388979200) (b:=23389102080) (c:=23389224960) (lo:=1024606148) (mid:=1024611303) (hi:=1024616423) (u:=5155) (v:=5120) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389347840=1024621511 :=
  positive_midpoint (a:=23389224960) (b:=23389347840) (c:=23389470720) (lo:=1024616423) (mid:=1024621511) (hi:=1024626630) (u:=5088) (v:=5119) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389593600=1024631818 :=
  positive_midpoint (a:=23389470720) (b:=23389593600) (c:=23389839360) (lo:=1024626630) (mid:=1024631818) (hi:=1024642200) (u:=5188) (v:=10382) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389569656=1024630795 :=
  positive_midpoint (a:=23389470720) (b:=23389569656) (c:=23389593600) (lo:=1024626630) (mid:=1024630795) (hi:=1024631818) (u:=4165) (v:=1023) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389716480=1024637025 :=
  positive_midpoint (a:=23389593600) (b:=23389716480) (c:=23389839360) (lo:=1024631818) (mid:=1024637025) (hi:=1024642200) (u:=5207) (v:=5175) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390226161=1024658437 :=
  positive_midpoint (a:=23389839360) (b:=23390226161) (c:=23390576640) (lo:=1024642200) (mid:=1024658437) (hi:=1024673019) (u:=16237) (v:=14582) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390085120=1024652545 :=
  positive_midpoint (a:=23389839360) (b:=23390085120) (c:=23390226161) (lo:=1024642200) (mid:=1024652545) (hi:=1024658437) (u:=10345) (v:=5892) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23389962240=1024647330 :=
  positive_midpoint (a:=23389839360) (b:=23389962240) (c:=23390085120) (lo:=1024642200) (mid:=1024647330) (hi:=1024652545) (u:=5130) (v:=5215) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390208000=1024657663 :=
  positive_midpoint (a:=23390085120) (b:=23390208000) (c:=23390226161) (lo:=1024652545) (mid:=1024657663) (hi:=1024658437) (u:=5118) (v:=774) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390453760=1024667965 :=
  positive_midpoint (a:=23390226161) (b:=23390453760) (c:=23390576640) (lo:=1024658437) (mid:=1024667965) (hi:=1024673019) (u:=9528) (v:=5054) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390330880=1024662851 :=
  positive_midpoint (a:=23390226161) (b:=23390330880) (c:=23390453760) (lo:=1024658437) (mid:=1024662851) (hi:=1024667965) (u:=4414) (v:=5114) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390554427=1024672117 :=
  positive_midpoint (a:=23390453760) (b:=23390554427) (c:=23390576640) (lo:=1024667965) (mid:=1024672117) (hi:=1024673019) (u:=4152) (v:=902) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392296960=1024744968 :=
  positive_midpoint (a:=23390576640) (b:=23392296960) (c:=23394140160) (lo:=1024673019) (mid:=1024744968) (hi:=1024822195) (u:=71949) (v:=77227) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391313920=1024703812 :=
  positive_midpoint (a:=23390576640) (b:=23391313920) (c:=23392296960) (lo:=1024673019) (mid:=1024703812) (hi:=1024744968) (u:=30793) (v:=41156) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390945280=1024688539 :=
  positive_midpoint (a:=23390576640) (b:=23390945280) (c:=23391313920) (lo:=1024673019) (mid:=1024688539) (hi:=1024703812) (u:=15520) (v:=15273) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390822400=1024683338 :=
  positive_midpoint (a:=23390576640) (b:=23390822400) (c:=23390945280) (lo:=1024673019) (mid:=1024683338) (hi:=1024688539) (u:=10319) (v:=5201) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390699520=1024678144 :=
  positive_midpoint (a:=23390576640) (b:=23390699520) (c:=23390822400) (lo:=1024673019) (mid:=1024678144) (hi:=1024683338) (u:=5125) (v:=5194) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23390882702=1024685826 :=
  positive_midpoint (a:=23390822400) (b:=23390882702) (c:=23390945280) (lo:=1024683338) (mid:=1024685826) (hi:=1024688539) (u:=2488) (v:=2713) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391101558=1024694937 :=
  positive_midpoint (a:=23390945280) (b:=23391101558) (c:=23391313920) (lo:=1024688539) (mid:=1024694937) (hi:=1024703812) (u:=6398) (v:=8875) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391068160=1024693590 :=
  positive_midpoint (a:=23390945280) (b:=23391068160) (c:=23391101558) (lo:=1024688539) (mid:=1024693590) (hi:=1024694937) (u:=5051) (v:=1347) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391191040=1024698647 :=
  positive_midpoint (a:=23391101558) (b:=23391191040) (c:=23391313920) (lo:=1024694937) (mid:=1024698647) (hi:=1024703812) (u:=3710) (v:=5165) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391805440=1024724482 :=
  positive_midpoint (a:=23391313920) (b:=23391805440) (c:=23392296960) (lo:=1024703812) (mid:=1024724482) (hi:=1024744968) (u:=20670) (v:=20486) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391559680=1024714123 :=
  positive_midpoint (a:=23391313920) (b:=23391559680) (c:=23391805440) (lo:=1024703812) (mid:=1024714123) (hi:=1024724482) (u:=10311) (v:=10359) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391436800=1024708997 :=
  positive_midpoint (a:=23391313920) (b:=23391436800) (c:=23391559680) (lo:=1024703812) (mid:=1024708997) (hi:=1024714123) (u:=5185) (v:=5126) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391682560=1024719356 :=
  positive_midpoint (a:=23391559680) (b:=23391682560) (c:=23391805440) (lo:=1024714123) (mid:=1024719356) (hi:=1024724482) (u:=5233) (v:=5126) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392051200=1024734705 :=
  positive_midpoint (a:=23391805440) (b:=23392051200) (c:=23392296960) (lo:=1024724482) (mid:=1024734705) (hi:=1024744968) (u:=10223) (v:=10263) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23391928320=1024729594 :=
  positive_midpoint (a:=23391805440) (b:=23391928320) (c:=23392051200) (lo:=1024724482) (mid:=1024729594) (hi:=1024734705) (u:=5112) (v:=5111) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392174080=1024739859 :=
  positive_midpoint (a:=23392051200) (b:=23392174080) (c:=23392296960) (lo:=1024734705) (mid:=1024739859) (hi:=1024744968) (u:=5154) (v:=5109) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393157120=1024780886 :=
  positive_midpoint (a:=23392296960) (b:=23393157120) (c:=23394140160) (lo:=1024744968) (mid:=1024780886) (hi:=1024822195) (u:=35918) (v:=41309) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392788480=1024765513 :=
  positive_midpoint (a:=23392296960) (b:=23392788480) (c:=23393157120) (lo:=1024744968) (mid:=1024765513) (hi:=1024780886) (u:=20545) (v:=15373) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392542720=1024755254 :=
  positive_midpoint (a:=23392296960) (b:=23392542720) (c:=23392788480) (lo:=1024744968) (mid:=1024755254) (hi:=1024765513) (u:=10286) (v:=10259) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392419840=1024750017 :=
  positive_midpoint (a:=23392296960) (b:=23392419840) (c:=23392542720) (lo:=1024744968) (mid:=1024750017) (hi:=1024755254) (u:=5049) (v:=5237) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392665600=1024760382 :=
  positive_midpoint (a:=23392542720) (b:=23392665600) (c:=23392788480) (lo:=1024755254) (mid:=1024760382) (hi:=1024765513) (u:=5128) (v:=5131) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393034240=1024775732 :=
  positive_midpoint (a:=23392788480) (b:=23393034240) (c:=23393157120) (lo:=1024765513) (mid:=1024775732) (hi:=1024780886) (u:=10219) (v:=5154) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23392911360=1024770596 :=
  positive_midpoint (a:=23392788480) (b:=23392911360) (c:=23393034240) (lo:=1024765513) (mid:=1024770596) (hi:=1024775732) (u:=5083) (v:=5136) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393071441=1024777282 :=
  positive_midpoint (a:=23393034240) (b:=23393071441) (c:=23393157120) (lo:=1024775732) (mid:=1024777282) (hi:=1024780886) (u:=1550) (v:=3604) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393648640=1024801509 :=
  positive_midpoint (a:=23393157120) (b:=23393648640) (c:=23394140160) (lo:=1024780886) (mid:=1024801509) (hi:=1024822195) (u:=20623) (v:=20686) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393402880=1024791174 :=
  positive_midpoint (a:=23393157120) (b:=23393402880) (c:=23393648640) (lo:=1024780886) (mid:=1024791174) (hi:=1024801509) (u:=10288) (v:=10335) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393280000=1024786032 :=
  positive_midpoint (a:=23393157120) (b:=23393280000) (c:=23393402880) (lo:=1024780886) (mid:=1024786032) (hi:=1024791174) (u:=5146) (v:=5142) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393525760=1024796412 :=
  positive_midpoint (a:=23393402880) (b:=23393525760) (c:=23393648640) (lo:=1024791174) (mid:=1024796412) (hi:=1024801509) (u:=5238) (v:=5097) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393894400=1024811820 :=
  positive_midpoint (a:=23393648640) (b:=23393894400) (c:=23394140160) (lo:=1024801509) (mid:=1024811820) (hi:=1024822195) (u:=10311) (v:=10375) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23393771520=1024806685 :=
  positive_midpoint (a:=23393648640) (b:=23393771520) (c:=23393894400) (lo:=1024801509) (mid:=1024806685) (hi:=1024811820) (u:=5176) (v:=5135) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394017280=1024816972 :=
  positive_midpoint (a:=23393894400) (b:=23394017280) (c:=23394140160) (lo:=1024811820) (mid:=1024816972) (hi:=1024822195) (u:=5152) (v:=5223) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank427579FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23387490966:ℕ).primeCounting=1024543934 := c1987 h0 h1
theorem rank427541FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23389569655:ℕ).primeCounting=1024630795 := c2005 h0 h1
theorem rank427529FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23390226160:ℕ).primeCounting=1024658437 := c2012 h0 h1
theorem rank427523FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23390554426:ℕ).primeCounting=1024672117 := c2015 h0 h1
theorem rank427517FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23390882701:ℕ).primeCounting=1024685826 := c2019 h0 h1
theorem rank427513FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23391101557:ℕ).primeCounting=1024694937 := c2022 h0 h1
theorem rank427477FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23393071440:ℕ).primeCounting=1024777282 := c2039 h0 h1
end ConfirmedCensus23180206080To23683522560
