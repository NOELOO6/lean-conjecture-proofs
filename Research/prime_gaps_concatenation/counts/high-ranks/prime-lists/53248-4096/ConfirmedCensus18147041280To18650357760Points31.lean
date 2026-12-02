module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c2016 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340823040=812129210 :=
  positive_midpoint (a:=18337505280) (b:=18340823040) (c:=18343895040) (lo:=811988846) (mid:=812129210) (hi:=812258819) (u:=140364) (v:=129609) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339225600=812061427 :=
  positive_midpoint (a:=18337505280) (b:=18339225600) (c:=18340823040) (lo:=811988846) (mid:=812061427) (hi:=812129210) (u:=72581) (v:=67783) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338365440=812025139 :=
  positive_midpoint (a:=18337505280) (b:=18338365440) (c:=18339225600) (lo:=811988846) (mid:=812025139) (hi:=812061427) (u:=36293) (v:=36288) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18337873920=812004401 :=
  positive_midpoint (a:=18337505280) (b:=18337873920) (c:=18338365440) (lo:=811988846) (mid:=812004401) (hi:=812025139) (u:=15555) (v:=20738) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18337628160=811994051 :=
  positive_midpoint (a:=18337505280) (b:=18337628160) (c:=18337873920) (lo:=811988846) (mid:=811994051) (hi:=812004401) (u:=5205) (v:=10350) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18337554028=811990884 :=
  positive_midpoint (a:=18337505280) (b:=18337554028) (c:=18337628160) (lo:=811988846) (mid:=811990884) (hi:=811994051) (u:=2038) (v:=3167) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18337751040=811999236 :=
  positive_midpoint (a:=18337628160) (b:=18337751040) (c:=18337873920) (lo:=811994051) (mid:=811999236) (hi:=812004401) (u:=5185) (v:=5165) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338119680=812014777 :=
  positive_midpoint (a:=18337873920) (b:=18338119680) (c:=18338365440) (lo:=812004401) (mid:=812014777) (hi:=812025139) (u:=10376) (v:=10362) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18337996800=812009585 :=
  positive_midpoint (a:=18337873920) (b:=18337996800) (c:=18338119680) (lo:=812004401) (mid:=812009585) (hi:=812014777) (u:=5184) (v:=5192) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338242560=812019886 :=
  positive_midpoint (a:=18338119680) (b:=18338242560) (c:=18338365440) (lo:=812014777) (mid:=812019886) (hi:=812025139) (u:=5109) (v:=5253) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338831927=812044843 :=
  positive_midpoint (a:=18338365440) (b:=18338831927) (c:=18339225600) (lo:=812025139) (mid:=812044843) (hi:=812061427) (u:=19704) (v:=16584) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338611200=812035586 :=
  positive_midpoint (a:=18338365440) (b:=18338611200) (c:=18338831927) (lo:=812025139) (mid:=812035586) (hi:=812044843) (u:=10447) (v:=9257) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338488320=812030310 :=
  positive_midpoint (a:=18338365440) (b:=18338488320) (c:=18338611200) (lo:=812025139) (mid:=812030310) (hi:=812035586) (u:=5171) (v:=5276) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338734080=812040715 :=
  positive_midpoint (a:=18338611200) (b:=18338734080) (c:=18338831927) (lo:=812035586) (mid:=812040715) (hi:=812044843) (u:=5129) (v:=4128) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338979840=812051063 :=
  positive_midpoint (a:=18338831927) (b:=18338979840) (c:=18339225600) (lo:=812044843) (mid:=812051063) (hi:=812061427) (u:=6220) (v:=10364) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18338856960=812045924 :=
  positive_midpoint (a:=18338831927) (b:=18338856960) (c:=18338979840) (lo:=812044843) (mid:=812045924) (hi:=812051063) (u:=1081) (v:=5139) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339102720=812056238 :=
  positive_midpoint (a:=18338979840) (b:=18339102720) (c:=18339225600) (lo:=812051063) (mid:=812056238) (hi:=812061427) (u:=5175) (v:=5189) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339975462=812093182 :=
  positive_midpoint (a:=18339225600) (b:=18339975462) (c:=18340823040) (lo:=812061427) (mid:=812093182) (hi:=812129210) (u:=31755) (v:=36028) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339639113=812078950 :=
  positive_midpoint (a:=18339225600) (b:=18339639113) (c:=18339975462) (lo:=812061427) (mid:=812078950) (hi:=812093182) (u:=17523) (v:=14232) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339471360=812071831 :=
  positive_midpoint (a:=18339225600) (b:=18339471360) (c:=18339639113) (lo:=812061427) (mid:=812071831) (hi:=812078950) (u:=10404) (v:=7119) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339348480=812066612 :=
  positive_midpoint (a:=18339225600) (b:=18339348480) (c:=18339471360) (lo:=812061427) (mid:=812066612) (hi:=812071831) (u:=5185) (v:=5219) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339594240=812077031 :=
  positive_midpoint (a:=18339471360) (b:=18339594240) (c:=18339639113) (lo:=812071831) (mid:=812077031) (hi:=812078950) (u:=5200) (v:=1919) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339840000=812087455 :=
  positive_midpoint (a:=18339639113) (b:=18339840000) (c:=18339975462) (lo:=812078950) (mid:=812087455) (hi:=812093182) (u:=8505) (v:=5727) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339717120=812082241 :=
  positive_midpoint (a:=18339639113) (b:=18339717120) (c:=18339840000) (lo:=812078950) (mid:=812082241) (hi:=812087455) (u:=3291) (v:=5214) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18339962880=812092663 :=
  positive_midpoint (a:=18339840000) (b:=18339962880) (c:=18339975462) (lo:=812087455) (mid:=812092663) (hi:=812093182) (u:=5208) (v:=519) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340454400=812113485 :=
  positive_midpoint (a:=18339975462) (b:=18340454400) (c:=18340823040) (lo:=812093182) (mid:=812113485) (hi:=812129210) (u:=20303) (v:=15725) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340208640=812103085 :=
  positive_midpoint (a:=18339975462) (b:=18340208640) (c:=18340454400) (lo:=812093182) (mid:=812103085) (hi:=812113485) (u:=9903) (v:=10400) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340085760=812097870 :=
  positive_midpoint (a:=18339975462) (b:=18340085760) (c:=18340208640) (lo:=812093182) (mid:=812097870) (hi:=812103085) (u:=4688) (v:=5215) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340331520=812108251 :=
  positive_midpoint (a:=18340208640) (b:=18340331520) (c:=18340454400) (lo:=812103085) (mid:=812108251) (hi:=812113485) (u:=5166) (v:=5234) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340580920=812118907 :=
  positive_midpoint (a:=18340454400) (b:=18340580920) (c:=18340823040) (lo:=812113485) (mid:=812118907) (hi:=812129210) (u:=5422) (v:=10303) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340577280=812118747 :=
  positive_midpoint (a:=18340454400) (b:=18340577280) (c:=18340580920) (lo:=812113485) (mid:=812118747) (hi:=812118907) (u:=5262) (v:=160) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340700160=812123941 :=
  positive_midpoint (a:=18340580920) (b:=18340700160) (c:=18340823040) (lo:=812118907) (mid:=812123941) (hi:=812129210) (u:=5034) (v:=5269) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342297600=812191356 :=
  positive_midpoint (a:=18340823040) (b:=18342297600) (c:=18343895040) (lo:=812129210) (mid:=812191356) (hi:=812258819) (u:=62146) (v:=67463) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341560320=812160231 :=
  positive_midpoint (a:=18340823040) (b:=18341560320) (c:=18342297600) (lo:=812129210) (mid:=812160231) (hi:=812191356) (u:=31021) (v:=31125) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341191680=812144656 :=
  positive_midpoint (a:=18340823040) (b:=18341191680) (c:=18341560320) (lo:=812129210) (mid:=812144656) (hi:=812160231) (u:=15446) (v:=15575) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340945920=812134403 :=
  positive_midpoint (a:=18340823040) (b:=18340945920) (c:=18341191680) (lo:=812129210) (mid:=812134403) (hi:=812144656) (u:=5193) (v:=10253) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18340850026=812130323 :=
  positive_midpoint (a:=18340823040) (b:=18340850026) (c:=18340945920) (lo:=812129210) (mid:=812130323) (hi:=812134403) (u:=1113) (v:=4080) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341068800=812139501 :=
  positive_midpoint (a:=18340945920) (b:=18341068800) (c:=18341191680) (lo:=812134403) (mid:=812139501) (hi:=812144656) (u:=5098) (v:=5155) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341437440=812155041 :=
  positive_midpoint (a:=18341191680) (b:=18341437440) (c:=18341560320) (lo:=812144656) (mid:=812155041) (hi:=812160231) (u:=10385) (v:=5190) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341314560=812149865 :=
  positive_midpoint (a:=18341191680) (b:=18341314560) (c:=18341437440) (lo:=812144656) (mid:=812149865) (hi:=812155041) (u:=5209) (v:=5176) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341455542=812155788 :=
  positive_midpoint (a:=18341437440) (b:=18341455542) (c:=18341560320) (lo:=812155041) (mid:=812155788) (hi:=812160231) (u:=747) (v:=4443) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341928960=812175824 :=
  positive_midpoint (a:=18341560320) (b:=18341928960) (c:=18342297600) (lo:=812160231) (mid:=812175824) (hi:=812191356) (u:=15593) (v:=15532) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341791957=812170027 :=
  positive_midpoint (a:=18341560320) (b:=18341791957) (c:=18341928960) (lo:=812160231) (mid:=812170027) (hi:=812175824) (u:=9796) (v:=5797) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341683200=812165401 :=
  positive_midpoint (a:=18341560320) (b:=18341683200) (c:=18341791957) (lo:=812160231) (mid:=812165401) (hi:=812170027) (u:=5170) (v:=4626) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18341806080=812170621 :=
  positive_midpoint (a:=18341791957) (b:=18341806080) (c:=18341928960) (lo:=812170027) (mid:=812170621) (hi:=812175824) (u:=594) (v:=5203) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342174720=812186250 :=
  positive_midpoint (a:=18341928960) (b:=18342174720) (c:=18342297600) (lo:=812175824) (mid:=812186250) (hi:=812191356) (u:=10426) (v:=5106) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342051840=812180970 :=
  positive_midpoint (a:=18341928960) (b:=18342051840) (c:=18342174720) (lo:=812175824) (mid:=812180970) (hi:=812186250) (u:=5146) (v:=5280) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342262959=812189933 :=
  positive_midpoint (a:=18342174720) (b:=18342262959) (c:=18342297600) (lo:=812186250) (mid:=812189933) (hi:=812191356) (u:=3683) (v:=1423) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343205035=812229790 :=
  positive_midpoint (a:=18342297600) (b:=18343205035) (c:=18343895040) (lo:=812191356) (mid:=812229790) (hi:=812258819) (u:=38434) (v:=29029) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342789120=812212240 :=
  positive_midpoint (a:=18342297600) (b:=18342789120) (c:=18343205035) (lo:=812191356) (mid:=812212240) (hi:=812229790) (u:=20884) (v:=17550) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342543360=812201789 :=
  positive_midpoint (a:=18342297600) (b:=18342543360) (c:=18342789120) (lo:=812191356) (mid:=812201789) (hi:=812212240) (u:=10433) (v:=10451) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342420480=812196608 :=
  positive_midpoint (a:=18342297600) (b:=18342420480) (c:=18342543360) (lo:=812191356) (mid:=812196608) (hi:=812201789) (u:=5252) (v:=5181) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342666240=812207017 :=
  positive_midpoint (a:=18342543360) (b:=18342666240) (c:=18342789120) (lo:=812201789) (mid:=812207017) (hi:=812212240) (u:=5228) (v:=5223) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343034880=812222681 :=
  positive_midpoint (a:=18342789120) (b:=18343034880) (c:=18343205035) (lo:=812212240) (mid:=812222681) (hi:=812229790) (u:=10441) (v:=7109) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18342912000=812217406 :=
  positive_midpoint (a:=18342789120) (b:=18342912000) (c:=18343034880) (lo:=812212240) (mid:=812217406) (hi:=812222681) (u:=5166) (v:=5275) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343157760=812227857 :=
  positive_midpoint (a:=18343034880) (b:=18343157760) (c:=18343205035) (lo:=812222681) (mid:=812227857) (hi:=812229790) (u:=5176) (v:=1933) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343649280=812248508 :=
  positive_midpoint (a:=18343205035) (b:=18343649280) (c:=18343895040) (lo:=812229790) (mid:=812248508) (hi:=812258819) (u:=18718) (v:=10311) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343403520=812238180 :=
  positive_midpoint (a:=18343205035) (b:=18343403520) (c:=18343649280) (lo:=812229790) (mid:=812238180) (hi:=812248508) (u:=8390) (v:=10328) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343280640=812232993 :=
  positive_midpoint (a:=18343205035) (b:=18343280640) (c:=18343403520) (lo:=812229790) (mid:=812232993) (hi:=812238180) (u:=3203) (v:=5187) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343526400=812243334 :=
  positive_midpoint (a:=18343403520) (b:=18343526400) (c:=18343649280) (lo:=812238180) (mid:=812243334) (hi:=812248508) (u:=5154) (v:=5174) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343810707=812255343 :=
  positive_midpoint (a:=18343649280) (b:=18343810707) (c:=18343895040) (lo:=812248508) (mid:=812255343) (hi:=812258819) (u:=6835) (v:=3476) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343772160=812253703 :=
  positive_midpoint (a:=18343649280) (b:=18343772160) (c:=18343810707) (lo:=812248508) (mid:=812253703) (hi:=812255343) (u:=5195) (v:=1640) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18343878006=812258146 :=
  positive_midpoint (a:=18343810707) (b:=18343878006) (c:=18343895040) (lo:=812255343) (mid:=812258146) (hi:=812258819) (u:=2803) (v:=673) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank545329FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18337554027:ℕ).primeCounting=811990884 := c1985 h0 h1
theorem rank545291FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18338831926:ℕ).primeCounting=812044843 := c1996 h0 h1
theorem rank545267FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18339639112:ℕ).primeCounting=812078950 := c2004 h0 h1
theorem rank545257FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18339975461:ℕ).primeCounting=812093182 := c2008 h0 h1
theorem rank545239FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18340580919:ℕ).primeCounting=812118907 := c2014 h0 h1
theorem rank545231FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18340850025:ℕ).primeCounting=812130323 := c2017 h0 h1
theorem rank545213FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18341455541:ℕ).primeCounting=812155788 := c2023 h0 h1
theorem rank545203FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18341791956:ℕ).primeCounting=812170027 := c2026 h0 h1
theorem rank545189FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18342262958:ℕ).primeCounting=812189933 := c2031 h0 h1
theorem rank545161FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18343205034:ℕ).primeCounting=812229790 := c2040 h0 h1
theorem rank545143FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18343810706:ℕ).primeCounting=812255343 := c2046 h0 h1
theorem rank545141FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18343878005:ℕ).primeCounting=812258146 := c2047 h0 h1
end ConfirmedCensus18147041280To18650357760
