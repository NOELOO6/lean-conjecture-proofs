module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c2016 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823132160=747795740 :=
  positive_midpoint (a:=16820263709) (b:=16823132160) (c:=16826150531) (lo:=747673950) (mid:=747795740) (hi:=747923628) (u:=121790) (v:=127888) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821780480=747738247 :=
  positive_midpoint (a:=16820263709) (b:=16821780480) (c:=16823132160) (lo:=747673950) (mid:=747738247) (hi:=747795740) (u:=64297) (v:=57493) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820920320=747701707 :=
  positive_midpoint (a:=16820263709) (b:=16820920320) (c:=16821780480) (lo:=747673950) (mid:=747701707) (hi:=747738247) (u:=27757) (v:=36540) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820551680=747686133 :=
  positive_midpoint (a:=16820263709) (b:=16820551680) (c:=16820920320) (lo:=747673950) (mid:=747686133) (hi:=747701707) (u:=12183) (v:=15574) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820428800=747680892 :=
  positive_midpoint (a:=16820263709) (b:=16820428800) (c:=16820551680) (lo:=747673950) (mid:=747680892) (hi:=747686133) (u:=6942) (v:=5241) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820305920=747675706 :=
  positive_midpoint (a:=16820263709) (b:=16820305920) (c:=16820428800) (lo:=747673950) (mid:=747675706) (hi:=747680892) (u:=1756) (v:=5186) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820546635=747685923 :=
  positive_midpoint (a:=16820428800) (b:=16820546635) (c:=16820551680) (lo:=747680892) (mid:=747685923) (hi:=747686133) (u:=5031) (v:=210) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820797440=747696595 :=
  positive_midpoint (a:=16820551680) (b:=16820797440) (c:=16820920320) (lo:=747686133) (mid:=747696595) (hi:=747701707) (u:=10462) (v:=5112) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820674560=747691393 :=
  positive_midpoint (a:=16820551680) (b:=16820674560) (c:=16820797440) (lo:=747686133) (mid:=747691393) (hi:=747696595) (u:=5260) (v:=5202) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820886158=747700241 :=
  positive_midpoint (a:=16820797440) (b:=16820886158) (c:=16820920320) (lo:=747696595) (mid:=747700241) (hi:=747701707) (u:=3646) (v:=1466) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821411840=747722672 :=
  positive_midpoint (a:=16820920320) (b:=16821411840) (c:=16821780480) (lo:=747701707) (mid:=747722672) (hi:=747738247) (u:=20965) (v:=15575) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821166080=747712141 :=
  positive_midpoint (a:=16820920320) (b:=16821166080) (c:=16821411840) (lo:=747701707) (mid:=747712141) (hi:=747722672) (u:=10434) (v:=10531) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821043200=747706911 :=
  positive_midpoint (a:=16820920320) (b:=16821043200) (c:=16821166080) (lo:=747701707) (mid:=747706911) (hi:=747712141) (u:=5204) (v:=5230) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821288960=747717408 :=
  positive_midpoint (a:=16821166080) (b:=16821288960) (c:=16821411840) (lo:=747712141) (mid:=747717408) (hi:=747722672) (u:=5267) (v:=5264) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821657600=747732978 :=
  positive_midpoint (a:=16821411840) (b:=16821657600) (c:=16821780480) (lo:=747722672) (mid:=747732978) (hi:=747738247) (u:=10306) (v:=5269) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821534720=747727835 :=
  positive_midpoint (a:=16821411840) (b:=16821534720) (c:=16821657600) (lo:=747722672) (mid:=747727835) (hi:=747732978) (u:=5163) (v:=5143) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821735028=747736277 :=
  positive_midpoint (a:=16821657600) (b:=16821735028) (c:=16821780480) (lo:=747732978) (mid:=747736277) (hi:=747738247) (u:=3299) (v:=1970) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822394880=747764478 :=
  positive_midpoint (a:=16821780480) (b:=16822394880) (c:=16823132160) (lo:=747738247) (mid:=747764478) (hi:=747795740) (u:=26231) (v:=31262) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822074600=747750825 :=
  positive_midpoint (a:=16821780480) (b:=16822074600) (c:=16822394880) (lo:=747738247) (mid:=747750825) (hi:=747764478) (u:=12578) (v:=13653) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821903360=747743471 :=
  positive_midpoint (a:=16821780480) (b:=16821903360) (c:=16822074600) (lo:=747738247) (mid:=747743471) (hi:=747750825) (u:=5224) (v:=7354) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16821791622=747738709 :=
  positive_midpoint (a:=16821780480) (b:=16821791622) (c:=16821903360) (lo:=747738247) (mid:=747738709) (hi:=747743471) (u:=462) (v:=4762) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822026240=747748745 :=
  positive_midpoint (a:=16821903360) (b:=16822026240) (c:=16822074600) (lo:=747743471) (mid:=747748745) (hi:=747750825) (u:=5274) (v:=2080) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822272000=747759226 :=
  positive_midpoint (a:=16822074600) (b:=16822272000) (c:=16822394880) (lo:=747750825) (mid:=747759226) (hi:=747764478) (u:=8401) (v:=5252) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822149120=747753942 :=
  positive_midpoint (a:=16822074600) (b:=16822149120) (c:=16822272000) (lo:=747750825) (mid:=747753942) (hi:=747759226) (u:=3117) (v:=5284) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822300988=747760467 :=
  positive_midpoint (a:=16822272000) (b:=16822300988) (c:=16822394880) (lo:=747759226) (mid:=747760467) (hi:=747764478) (u:=1241) (v:=4011) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822886400=747785351 :=
  positive_midpoint (a:=16822394880) (b:=16822886400) (c:=16823132160) (lo:=747764478) (mid:=747785351) (hi:=747795740) (u:=20873) (v:=10389) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822640640=747774971 :=
  positive_midpoint (a:=16822394880) (b:=16822640640) (c:=16822886400) (lo:=747764478) (mid:=747774971) (hi:=747785351) (u:=10493) (v:=10380) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822517760=747769768 :=
  positive_midpoint (a:=16822394880) (b:=16822517760) (c:=16822640640) (lo:=747764478) (mid:=747769768) (hi:=747774971) (u:=5290) (v:=5203) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822763520=747780157 :=
  positive_midpoint (a:=16822640640) (b:=16822763520) (c:=16822886400) (lo:=747774971) (mid:=747780157) (hi:=747785351) (u:=5186) (v:=5194) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823009280=747790519 :=
  positive_midpoint (a:=16822886400) (b:=16823009280) (c:=16823132160) (lo:=747785351) (mid:=747790519) (hi:=747795740) (u:=5168) (v:=5221) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16822923589=747786890 :=
  positive_midpoint (a:=16822886400) (b:=16822923589) (c:=16823009280) (lo:=747785351) (mid:=747786890) (hi:=747790519) (u:=1539) (v:=3629) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823093397=747794083 :=
  positive_midpoint (a:=16823009280) (b:=16823093397) (c:=16823132160) (lo:=747790519) (mid:=747794083) (hi:=747795740) (u:=3564) (v:=1657) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824606720=747858263 :=
  positive_midpoint (a:=16823132160) (b:=16824606720) (c:=16826150531) (lo:=747795740) (mid:=747858263) (hi:=747923628) (u:=62523) (v:=65365) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823772664=747822702 :=
  positive_midpoint (a:=16823132160) (b:=16823772664) (c:=16824606720) (lo:=747795740) (mid:=747822702) (hi:=747858263) (u:=26962) (v:=35561) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823602842=747815511 :=
  positive_midpoint (a:=16823132160) (b:=16823602842) (c:=16823772664) (lo:=747795740) (mid:=747815511) (hi:=747822702) (u:=19771) (v:=7191) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823377920=747806048 :=
  positive_midpoint (a:=16823132160) (b:=16823377920) (c:=16823602842) (lo:=747795740) (mid:=747806048) (hi:=747815511) (u:=10308) (v:=9463) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823255040=747800861 :=
  positive_midpoint (a:=16823132160) (b:=16823255040) (c:=16823377920) (lo:=747795740) (mid:=747800861) (hi:=747806048) (u:=5121) (v:=5187) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823500800=747811190 :=
  positive_midpoint (a:=16823377920) (b:=16823500800) (c:=16823602842) (lo:=747806048) (mid:=747811190) (hi:=747815511) (u:=5142) (v:=4321) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823659449=747817925 :=
  positive_midpoint (a:=16823602842) (b:=16823659449) (c:=16823772664) (lo:=747815511) (mid:=747817925) (hi:=747822702) (u:=2414) (v:=4777) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823623680=747816415 :=
  positive_midpoint (a:=16823602842) (b:=16823623680) (c:=16823659449) (lo:=747815511) (mid:=747816415) (hi:=747817925) (u:=904) (v:=1510) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823746560=747821600 :=
  positive_midpoint (a:=16823659449) (b:=16823746560) (c:=16823772664) (lo:=747817925) (mid:=747821600) (hi:=747822702) (u:=3675) (v:=1102) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824238080=747842554 :=
  positive_midpoint (a:=16823772664) (b:=16824238080) (c:=16824606720) (lo:=747822702) (mid:=747842554) (hi:=747858263) (u:=19852) (v:=15709) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823992320=747832064 :=
  positive_midpoint (a:=16823772664) (b:=16823992320) (c:=16824238080) (lo:=747822702) (mid:=747832064) (hi:=747842554) (u:=9362) (v:=10490) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16823869440=747826818 :=
  positive_midpoint (a:=16823772664) (b:=16823869440) (c:=16823992320) (lo:=747822702) (mid:=747826818) (hi:=747832064) (u:=4116) (v:=5246) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824115200=747837315 :=
  positive_midpoint (a:=16823992320) (b:=16824115200) (c:=16824238080) (lo:=747832064) (mid:=747837315) (hi:=747842554) (u:=5251) (v:=5239) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824360960=747847786 :=
  positive_midpoint (a:=16824238080) (b:=16824360960) (c:=16824606720) (lo:=747842554) (mid:=747847786) (hi:=747858263) (u:=5232) (v:=10477) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824282150=747844431 :=
  positive_midpoint (a:=16824238080) (b:=16824282150) (c:=16824360960) (lo:=747842554) (mid:=747844431) (hi:=747847786) (u:=1877) (v:=3355) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824483840=747853048 :=
  positive_midpoint (a:=16824360960) (b:=16824483840) (c:=16824606720) (lo:=747847786) (mid:=747853048) (hi:=747858263) (u:=5262) (v:=5215) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825344000=747889494 :=
  positive_midpoint (a:=16824606720) (b:=16825344000) (c:=16826150531) (lo:=747858263) (mid:=747889494) (hi:=747923628) (u:=31231) (v:=34134) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824852480=747868670 :=
  positive_midpoint (a:=16824606720) (b:=16824852480) (c:=16825344000) (lo:=747858263) (mid:=747868670) (hi:=747889494) (u:=10407) (v:=20824) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824729600=747863545 :=
  positive_midpoint (a:=16824606720) (b:=16824729600) (c:=16824852480) (lo:=747858263) (mid:=747863545) (hi:=747868670) (u:=5282) (v:=5125) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824621825=747858897 :=
  positive_midpoint (a:=16824606720) (b:=16824621825) (c:=16824729600) (lo:=747858263) (mid:=747858897) (hi:=747863545) (u:=634) (v:=4648) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824848282=747868490 :=
  positive_midpoint (a:=16824729600) (b:=16824848282) (c:=16824852480) (lo:=747863545) (mid:=747868490) (hi:=747868670) (u:=4945) (v:=180) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825098240=747879026 :=
  positive_midpoint (a:=16824852480) (b:=16825098240) (c:=16825344000) (lo:=747868670) (mid:=747879026) (hi:=747889494) (u:=10356) (v:=10468) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16824975360=747873888 :=
  positive_midpoint (a:=16824852480) (b:=16824975360) (c:=16825098240) (lo:=747868670) (mid:=747873888) (hi:=747879026) (u:=5218) (v:=5138) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825221120=747884294 :=
  positive_midpoint (a:=16825098240) (b:=16825221120) (c:=16825344000) (lo:=747879026) (mid:=747884294) (hi:=747889494) (u:=5268) (v:=5200) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825712640=747905107 :=
  positive_midpoint (a:=16825344000) (b:=16825712640) (c:=16826150531) (lo:=747889494) (mid:=747905107) (hi:=747923628) (u:=15613) (v:=18521) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825589760=747899945 :=
  positive_midpoint (a:=16825344000) (b:=16825589760) (c:=16825712640) (lo:=747889494) (mid:=747899945) (hi:=747905107) (u:=10451) (v:=5162) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825466880=747894728 :=
  positive_midpoint (a:=16825344000) (b:=16825466880) (c:=16825589760) (lo:=747889494) (mid:=747894728) (hi:=747899945) (u:=5234) (v:=5217) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825697552=747904469 :=
  positive_midpoint (a:=16825589760) (b:=16825697552) (c:=16825712640) (lo:=747899945) (mid:=747904469) (hi:=747905107) (u:=4524) (v:=638) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825958400=747915415 :=
  positive_midpoint (a:=16825712640) (b:=16825958400) (c:=16826150531) (lo:=747905107) (mid:=747915415) (hi:=747923628) (u:=10308) (v:=8213) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16825835520=747910210 :=
  positive_midpoint (a:=16825712640) (b:=16825835520) (c:=16825958400) (lo:=747905107) (mid:=747910210) (hi:=747915415) (u:=5103) (v:=5205) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826081280=747920686 :=
  positive_midpoint (a:=16825958400) (b:=16826081280) (c:=16826150531) (lo:=747915415) (mid:=747920686) (hi:=747923628) (u:=5271) (v:=2942) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank594521FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16820263708:ℕ).primeCounting=747673950 := c1984 h0 h1
theorem rank594511FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16820546634:ℕ).primeCounting=747685923 := c1987 h0 h1
theorem rank594499FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16820886157:ℕ).primeCounting=747700241 := c1991 h0 h1
theorem rank594469FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16821735027:ℕ).primeCounting=747736277 := c1999 h0 h1
theorem rank594467FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16821791621:ℕ).primeCounting=747738709 := c2001 h0 h1
theorem rank594457FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16822074599:ℕ).primeCounting=747750825 := c2004 h0 h1
theorem rank594449FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16822300987:ℕ).primeCounting=747760467 := c2007 h0 h1
theorem rank594427FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16822923588:ℕ).primeCounting=747786890 := c2013 h0 h1
theorem rank594421FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16823093396:ℕ).primeCounting=747794083 := c2015 h0 h1
theorem rank594403FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16823602841:ℕ).primeCounting=747815511 := c2020 h0 h1
theorem rank594401FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16823659448:ℕ).primeCounting=747817925 := c2022 h0 h1
theorem rank594397FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16823772663:ℕ).primeCounting=747822702 := c2024 h0 h1
theorem rank594379FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16824282149:ℕ).primeCounting=747844431 := c2029 h0 h1
theorem rank594367FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16824621824:ℕ).primeCounting=747858897 := c2033 h0 h1
theorem rank594359FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16824848281:ℕ).primeCounting=747868490 := c2035 h0 h1
theorem rank594329FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16825697551:ℕ).primeCounting=747904469 := c2043 h0 h1
end ConfirmedCensus16637091840To17140408320
