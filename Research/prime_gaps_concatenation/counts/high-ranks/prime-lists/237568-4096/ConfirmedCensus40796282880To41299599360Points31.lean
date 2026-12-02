module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c2016 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030000640=1754124929 :=
  positive_midpoint (a:=41026068480) (b:=41030000640) (c:=41033564160) (lo:=1753964182) (mid:=1754124929) (hi:=1754270654) (u:=160747) (v:=145725) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028034560=1754044538 :=
  positive_midpoint (a:=41026068480) (b:=41028034560) (c:=41030000640) (lo:=1753964182) (mid:=1754044538) (hi:=1754124929) (u:=80356) (v:=80391) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027051520=1754004247 :=
  positive_midpoint (a:=41026068480) (b:=41027051520) (c:=41028034560) (lo:=1753964182) (mid:=1754004247) (hi:=1754044538) (u:=40065) (v:=40291) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026560000=1753984281 :=
  positive_midpoint (a:=41026068480) (b:=41026560000) (c:=41027051520) (lo:=1753964182) (mid:=1753984281) (hi:=1754004247) (u:=20099) (v:=19966) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026314240=1753974157 :=
  positive_midpoint (a:=41026068480) (b:=41026314240) (c:=41026560000) (lo:=1753964182) (mid:=1753974157) (hi:=1753984281) (u:=9975) (v:=10124) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026191360=1753969214 :=
  positive_midpoint (a:=41026068480) (b:=41026191360) (c:=41026314240) (lo:=1753964182) (mid:=1753969214) (hi:=1753974157) (u:=5032) (v:=4943) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026437120=1753979200 :=
  positive_midpoint (a:=41026314240) (b:=41026437120) (c:=41026560000) (lo:=1753974157) (mid:=1753979200) (hi:=1753984281) (u:=5043) (v:=5081) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026805760=1753994258 :=
  positive_midpoint (a:=41026560000) (b:=41026805760) (c:=41027051520) (lo:=1753984281) (mid:=1753994258) (hi:=1754004247) (u:=9977) (v:=9989) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026682880=1753989328 :=
  positive_midpoint (a:=41026560000) (b:=41026682880) (c:=41026805760) (lo:=1753984281) (mid:=1753989328) (hi:=1753994258) (u:=5047) (v:=4930) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026928640=1753999215 :=
  positive_midpoint (a:=41026805760) (b:=41026928640) (c:=41027051520) (lo:=1753994258) (mid:=1753999215) (hi:=1754004247) (u:=4957) (v:=5032) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027543040=1754024345 :=
  positive_midpoint (a:=41027051520) (b:=41027543040) (c:=41028034560) (lo:=1754004247) (mid:=1754024345) (hi:=1754044538) (u:=20098) (v:=20193) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027297280=1754014259 :=
  positive_midpoint (a:=41027051520) (b:=41027297280) (c:=41027543040) (lo:=1754004247) (mid:=1754014259) (hi:=1754024345) (u:=10012) (v:=10086) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027174400=1754009288 :=
  positive_midpoint (a:=41027051520) (b:=41027174400) (c:=41027297280) (lo:=1754004247) (mid:=1754009288) (hi:=1754014259) (u:=5041) (v:=4971) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027420160=1754019296 :=
  positive_midpoint (a:=41027297280) (b:=41027420160) (c:=41027543040) (lo:=1754014259) (mid:=1754019296) (hi:=1754024345) (u:=5037) (v:=5049) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027788800=1754034497 :=
  positive_midpoint (a:=41027543040) (b:=41027788800) (c:=41028034560) (lo:=1754024345) (mid:=1754034497) (hi:=1754044538) (u:=10152) (v:=10041) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027665920=1754029391 :=
  positive_midpoint (a:=41027543040) (b:=41027665920) (c:=41027788800) (lo:=1754024345) (mid:=1754029391) (hi:=1754034497) (u:=5046) (v:=5106) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41027911680=1754039527 :=
  positive_midpoint (a:=41027788800) (b:=41027911680) (c:=41028034560) (lo:=1754034497) (mid:=1754039527) (hi:=1754044538) (u:=5030) (v:=5011) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029017600=1754084730 :=
  positive_midpoint (a:=41028034560) (b:=41029017600) (c:=41030000640) (lo:=1754044538) (mid:=1754084730) (hi:=1754124929) (u:=40192) (v:=40199) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028526080=1754064623 :=
  positive_midpoint (a:=41028034560) (b:=41028526080) (c:=41029017600) (lo:=1754044538) (mid:=1754064623) (hi:=1754084730) (u:=20085) (v:=20107) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028280320=1754054566 :=
  positive_midpoint (a:=41028034560) (b:=41028280320) (c:=41028526080) (lo:=1754044538) (mid:=1754054566) (hi:=1754064623) (u:=10028) (v:=10057) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028157440=1754049569 :=
  positive_midpoint (a:=41028034560) (b:=41028157440) (c:=41028280320) (lo:=1754044538) (mid:=1754049569) (hi:=1754054566) (u:=5031) (v:=4997) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028403200=1754059620 :=
  positive_midpoint (a:=41028280320) (b:=41028403200) (c:=41028526080) (lo:=1754054566) (mid:=1754059620) (hi:=1754064623) (u:=5054) (v:=5003) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028771840=1754074671 :=
  positive_midpoint (a:=41028526080) (b:=41028771840) (c:=41029017600) (lo:=1754064623) (mid:=1754074671) (hi:=1754084730) (u:=10048) (v:=10059) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028648960=1754069641 :=
  positive_midpoint (a:=41028526080) (b:=41028648960) (c:=41028771840) (lo:=1754064623) (mid:=1754069641) (hi:=1754074671) (u:=5018) (v:=5030) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41028894720=1754079682 :=
  positive_midpoint (a:=41028771840) (b:=41028894720) (c:=41029017600) (lo:=1754074671) (mid:=1754079682) (hi:=1754084730) (u:=5011) (v:=5048) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029509120=1754104783 :=
  positive_midpoint (a:=41029017600) (b:=41029509120) (c:=41030000640) (lo:=1754084730) (mid:=1754104783) (hi:=1754124929) (u:=20053) (v:=20146) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029263360=1754094818 :=
  positive_midpoint (a:=41029017600) (b:=41029263360) (c:=41029509120) (lo:=1754084730) (mid:=1754094818) (hi:=1754104783) (u:=10088) (v:=9965) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029140480=1754089804 :=
  positive_midpoint (a:=41029017600) (b:=41029140480) (c:=41029263360) (lo:=1754084730) (mid:=1754089804) (hi:=1754094818) (u:=5074) (v:=5014) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029386240=1754099799 :=
  positive_midpoint (a:=41029263360) (b:=41029386240) (c:=41029509120) (lo:=1754094818) (mid:=1754099799) (hi:=1754104783) (u:=4981) (v:=4984) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029754880=1754114819 :=
  positive_midpoint (a:=41029509120) (b:=41029754880) (c:=41030000640) (lo:=1754104783) (mid:=1754114819) (hi:=1754124929) (u:=10036) (v:=10110) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029632000=1754109823 :=
  positive_midpoint (a:=41029509120) (b:=41029632000) (c:=41029754880) (lo:=1754104783) (mid:=1754109823) (hi:=1754114819) (u:=5040) (v:=4996) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41029877760=1754119850 :=
  positive_midpoint (a:=41029754880) (b:=41029877760) (c:=41030000640) (lo:=1754114819) (mid:=1754119850) (hi:=1754124929) (u:=5031) (v:=5079) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031966720=1754205185 :=
  positive_midpoint (a:=41030000640) (b:=41031966720) (c:=41033564160) (lo:=1754124929) (mid:=1754205185) (hi:=1754270654) (u:=80256) (v:=65469) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030983680=1754165077 :=
  positive_midpoint (a:=41030000640) (b:=41030983680) (c:=41031966720) (lo:=1754124929) (mid:=1754165077) (hi:=1754205185) (u:=40148) (v:=40108) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030492160=1754144985 :=
  positive_midpoint (a:=41030000640) (b:=41030492160) (c:=41030983680) (lo:=1754124929) (mid:=1754144985) (hi:=1754165077) (u:=20056) (v:=20092) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030246400=1754134860 :=
  positive_midpoint (a:=41030000640) (b:=41030246400) (c:=41030492160) (lo:=1754124929) (mid:=1754134860) (hi:=1754144985) (u:=9931) (v:=10125) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030123520=1754129942 :=
  positive_midpoint (a:=41030000640) (b:=41030123520) (c:=41030246400) (lo:=1754124929) (mid:=1754129942) (hi:=1754134860) (u:=5013) (v:=4918) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030369280=1754140030 :=
  positive_midpoint (a:=41030246400) (b:=41030369280) (c:=41030492160) (lo:=1754134860) (mid:=1754140030) (hi:=1754144985) (u:=5170) (v:=4955) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030737920=1754155054 :=
  positive_midpoint (a:=41030492160) (b:=41030737920) (c:=41030983680) (lo:=1754144985) (mid:=1754155054) (hi:=1754165077) (u:=10069) (v:=10023) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030615040=1754150028 :=
  positive_midpoint (a:=41030492160) (b:=41030615040) (c:=41030737920) (lo:=1754144985) (mid:=1754150028) (hi:=1754155054) (u:=5043) (v:=5026) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41030860800=1754160024 :=
  positive_midpoint (a:=41030737920) (b:=41030860800) (c:=41030983680) (lo:=1754155054) (mid:=1754160024) (hi:=1754165077) (u:=4970) (v:=5053) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031475200=1754185090 :=
  positive_midpoint (a:=41030983680) (b:=41031475200) (c:=41031966720) (lo:=1754165077) (mid:=1754185090) (hi:=1754205185) (u:=20013) (v:=20095) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031229440=1754175187 :=
  positive_midpoint (a:=41030983680) (b:=41031229440) (c:=41031475200) (lo:=1754165077) (mid:=1754175187) (hi:=1754185090) (u:=10110) (v:=9903) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031106560=1754170167 :=
  positive_midpoint (a:=41030983680) (b:=41031106560) (c:=41031229440) (lo:=1754165077) (mid:=1754170167) (hi:=1754175187) (u:=5090) (v:=5020) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031352320=1754180068 :=
  positive_midpoint (a:=41031229440) (b:=41031352320) (c:=41031475200) (lo:=1754175187) (mid:=1754180068) (hi:=1754185090) (u:=4881) (v:=5022) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031720960=1754195139 :=
  positive_midpoint (a:=41031475200) (b:=41031720960) (c:=41031966720) (lo:=1754185090) (mid:=1754195139) (hi:=1754205185) (u:=10049) (v:=10046) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031598080=1754190118 :=
  positive_midpoint (a:=41031475200) (b:=41031598080) (c:=41031720960) (lo:=1754185090) (mid:=1754190118) (hi:=1754195139) (u:=5028) (v:=5021) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41031843840=1754200190 :=
  positive_midpoint (a:=41031720960) (b:=41031843840) (c:=41031966720) (lo:=1754195139) (mid:=1754200190) (hi:=1754205185) (u:=5051) (v:=4995) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032826880=1754240551 :=
  positive_midpoint (a:=41031966720) (b:=41032826880) (c:=41033564160) (lo:=1754205185) (mid:=1754240551) (hi:=1754270654) (u:=35366) (v:=30103) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032458240=1754225291 :=
  positive_midpoint (a:=41031966720) (b:=41032458240) (c:=41032826880) (lo:=1754205185) (mid:=1754225291) (hi:=1754240551) (u:=20106) (v:=15260) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032212480=1754215252 :=
  positive_midpoint (a:=41031966720) (b:=41032212480) (c:=41032458240) (lo:=1754205185) (mid:=1754215252) (hi:=1754225291) (u:=10067) (v:=10039) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032089600=1754210198 :=
  positive_midpoint (a:=41031966720) (b:=41032089600) (c:=41032212480) (lo:=1754205185) (mid:=1754210198) (hi:=1754215252) (u:=5013) (v:=5054) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032335360=1754220302 :=
  positive_midpoint (a:=41032212480) (b:=41032335360) (c:=41032458240) (lo:=1754215252) (mid:=1754220302) (hi:=1754225291) (u:=5050) (v:=4989) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032581120=1754230383 :=
  positive_midpoint (a:=41032458240) (b:=41032581120) (c:=41032826880) (lo:=1754225291) (mid:=1754230383) (hi:=1754240551) (u:=5092) (v:=10168) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032542910=1754228763 :=
  positive_midpoint (a:=41032458240) (b:=41032542910) (c:=41032581120) (lo:=1754225291) (mid:=1754228763) (hi:=1754230383) (u:=3472) (v:=1620) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032704000=1754235485 :=
  positive_midpoint (a:=41032581120) (b:=41032704000) (c:=41032826880) (lo:=1754230383) (mid:=1754235485) (hi:=1754240551) (u:=5102) (v:=5066) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033195520=1754255529 :=
  positive_midpoint (a:=41032826880) (b:=41033195520) (c:=41033564160) (lo:=1754240551) (mid:=1754255529) (hi:=1754270654) (u:=14978) (v:=15125) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032949760=1754245571 :=
  positive_midpoint (a:=41032826880) (b:=41032949760) (c:=41033195520) (lo:=1754240551) (mid:=1754245571) (hi:=1754255529) (u:=5020) (v:=9958) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41032879647=1754242681 :=
  positive_midpoint (a:=41032826880) (b:=41032879647) (c:=41032949760) (lo:=1754240551) (mid:=1754242681) (hi:=1754245571) (u:=2130) (v:=2890) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033072640=1754250561 :=
  positive_midpoint (a:=41032949760) (b:=41033072640) (c:=41033195520) (lo:=1754245571) (mid:=1754250561) (hi:=1754255529) (u:=4990) (v:=4968) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033441280=1754265564 :=
  positive_midpoint (a:=41033195520) (b:=41033441280) (c:=41033564160) (lo:=1754255529) (mid:=1754265564) (hi:=1754270654) (u:=10035) (v:=5090) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033318400=1754260536 :=
  positive_midpoint (a:=41033195520) (b:=41033318400) (c:=41033441280) (lo:=1754255529) (mid:=1754260536) (hi:=1754265564) (u:=5007) (v:=5028) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033553137=1754270195 :=
  positive_midpoint (a:=41033441280) (b:=41033553137) (c:=41033564160) (lo:=1754265564) (mid:=1754270195) (hi:=1754270654) (u:=4631) (v:=459) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank243709FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (41032542909:ℕ).primeCounting=1754228763 := c2037 h0 h1
theorem rank243707FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (41032879646:ℕ).primeCounting=1754242681 := c2041 h0 h1
theorem rank243703FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (41033553136:ℕ).primeCounting=1754270195 := c2047 h0 h1
end ConfirmedCensus40796282880To41299599360
