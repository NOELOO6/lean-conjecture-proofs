module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c2016 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349913600=854780458 :=
  positive_midpoint (a:=19346841600) (b:=19349913600) (c:=19353231360) (lo:=854650964) (mid:=854780458) (hi:=854920846) (u:=129494) (v:=140388) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348385088=854716017 :=
  positive_midpoint (a:=19346841600) (b:=19348385088) (c:=19349913600) (lo:=854650964) (mid:=854716017) (hi:=854780458) (u:=65053) (v:=64441) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347578880=854682107 :=
  positive_midpoint (a:=19346841600) (b:=19347578880) (c:=19348385088) (lo:=854650964) (mid:=854682107) (hi:=854716017) (u:=31143) (v:=33910) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347187210=854665560 :=
  positive_midpoint (a:=19346841600) (b:=19347187210) (c:=19347578880) (lo:=854650964) (mid:=854665560) (hi:=854682107) (u:=14596) (v:=16547) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19346964480=854656187 :=
  positive_midpoint (a:=19346841600) (b:=19346964480) (c:=19347187210) (lo:=854650964) (mid:=854656187) (hi:=854665560) (u:=5223) (v:=9373) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19346962624=854656103 :=
  positive_midpoint (a:=19346841600) (b:=19346962624) (c:=19346964480) (lo:=854650964) (mid:=854656103) (hi:=854656187) (u:=5139) (v:=84) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347087360=854661331 :=
  positive_midpoint (a:=19346964480) (b:=19347087360) (c:=19347187210) (lo:=854656187) (mid:=854661331) (hi:=854665560) (u:=5144) (v:=4229) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347333120=854671728 :=
  positive_midpoint (a:=19347187210) (b:=19347333120) (c:=19347578880) (lo:=854665560) (mid:=854671728) (hi:=854682107) (u:=6168) (v:=10379) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347210240=854666545 :=
  positive_midpoint (a:=19347187210) (b:=19347210240) (c:=19347333120) (lo:=854665560) (mid:=854666545) (hi:=854671728) (u:=985) (v:=5183) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347456000=854676918 :=
  positive_midpoint (a:=19347333120) (b:=19347456000) (c:=19347578880) (lo:=854671728) (mid:=854676918) (hi:=854682107) (u:=5190) (v:=5189) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348070400=854702819 :=
  positive_midpoint (a:=19347578880) (b:=19348070400) (c:=19348385088) (lo:=854682107) (mid:=854702819) (hi:=854716017) (u:=20712) (v:=13198) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347824640=854692490 :=
  positive_midpoint (a:=19347578880) (b:=19347824640) (c:=19348070400) (lo:=854682107) (mid:=854692490) (hi:=854702819) (u:=10383) (v:=10329) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347701760=854687327 :=
  positive_midpoint (a:=19347578880) (b:=19347701760) (c:=19347824640) (lo:=854682107) (mid:=854687327) (hi:=854692490) (u:=5220) (v:=5163) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19347947520=854697641 :=
  positive_midpoint (a:=19347824640) (b:=19347947520) (c:=19348070400) (lo:=854692490) (mid:=854697641) (hi:=854702819) (u:=5151) (v:=5178) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348193280=854707956 :=
  positive_midpoint (a:=19348070400) (b:=19348193280) (c:=19348385088) (lo:=854702819) (mid:=854707956) (hi:=854716017) (u:=5137) (v:=8061) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348085604=854703479 :=
  positive_midpoint (a:=19348070400) (b:=19348085604) (c:=19348193280) (lo:=854702819) (mid:=854703479) (hi:=854707956) (u:=660) (v:=4477) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348316160=854713164 :=
  positive_midpoint (a:=19348193280) (b:=19348316160) (c:=19348385088) (lo:=854707956) (mid:=854713164) (hi:=854716017) (u:=5208) (v:=2853) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349058959=854744410 :=
  positive_midpoint (a:=19348385088) (b:=19349058959) (c:=19349913600) (lo:=854716017) (mid:=854744410) (hi:=854780458) (u:=28393) (v:=36048) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348759455=854731805 :=
  positive_midpoint (a:=19348385088) (b:=19348759455) (c:=19349058959) (lo:=854716017) (mid:=854731805) (hi:=854744410) (u:=15788) (v:=12605) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348561920=854723456 :=
  positive_midpoint (a:=19348385088) (b:=19348561920) (c:=19348759455) (lo:=854716017) (mid:=854723456) (hi:=854731805) (u:=7439) (v:=8349) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348439040=854718295 :=
  positive_midpoint (a:=19348385088) (b:=19348439040) (c:=19348561920) (lo:=854716017) (mid:=854718295) (hi:=854723456) (u:=2278) (v:=5161) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348684800=854728674 :=
  positive_midpoint (a:=19348561920) (b:=19348684800) (c:=19348759455) (lo:=854723456) (mid:=854728674) (hi:=854731805) (u:=5218) (v:=3131) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348930560=854738954 :=
  positive_midpoint (a:=19348759455) (b:=19348930560) (c:=19349058959) (lo:=854731805) (mid:=854738954) (hi:=854744410) (u:=7149) (v:=5456) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19348807680=854733850 :=
  positive_midpoint (a:=19348759455) (b:=19348807680) (c:=19348930560) (lo:=854731805) (mid:=854733850) (hi:=854738954) (u:=2045) (v:=5104) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349053440=854744204 :=
  positive_midpoint (a:=19348930560) (b:=19349053440) (c:=19349058959) (lo:=854738954) (mid:=854744204) (hi:=854744410) (u:=5250) (v:=206) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349433352=854760214 :=
  positive_midpoint (a:=19349058959) (b:=19349433352) (c:=19349913600) (lo:=854744410) (mid:=854760214) (hi:=854780458) (u:=15804) (v:=20244) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349299200=854754596 :=
  positive_midpoint (a:=19349058959) (b:=19349299200) (c:=19349433352) (lo:=854744410) (mid:=854754596) (hi:=854760214) (u:=10186) (v:=5618) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349176320=854749322 :=
  positive_midpoint (a:=19349058959) (b:=19349176320) (c:=19349299200) (lo:=854744410) (mid:=854749322) (hi:=854754596) (u:=4912) (v:=5274) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349422080=854759739 :=
  positive_midpoint (a:=19349299200) (b:=19349422080) (c:=19349433352) (lo:=854754596) (mid:=854759739) (hi:=854760214) (u:=5143) (v:=475) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349667840=854770135 :=
  positive_midpoint (a:=19349433352) (b:=19349667840) (c:=19349913600) (lo:=854760214) (mid:=854770135) (hi:=854780458) (u:=9921) (v:=10323) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349544960=854764965 :=
  positive_midpoint (a:=19349433352) (b:=19349544960) (c:=19349667840) (lo:=854760214) (mid:=854764965) (hi:=854770135) (u:=4751) (v:=5170) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19349790720=854775351 :=
  positive_midpoint (a:=19349667840) (b:=19349790720) (c:=19349913600) (lo:=854770135) (mid:=854775351) (hi:=854780458) (u:=5216) (v:=5107) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351633920=854853333 :=
  positive_midpoint (a:=19349913600) (b:=19351633920) (c:=19353231360) (lo:=854780458) (mid:=854853333) (hi:=854920846) (u:=72875) (v:=67513) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350773760=854816783 :=
  positive_midpoint (a:=19349913600) (b:=19350773760) (c:=19351633920) (lo:=854780458) (mid:=854816783) (hi:=854853333) (u:=36325) (v:=36550) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350282240=854796021 :=
  positive_midpoint (a:=19349913600) (b:=19350282240) (c:=19350773760) (lo:=854780458) (mid:=854796021) (hi:=854816783) (u:=15563) (v:=20762) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350107297=854788654 :=
  positive_midpoint (a:=19349913600) (b:=19350107297) (c:=19350282240) (lo:=854780458) (mid:=854788654) (hi:=854796021) (u:=8196) (v:=7367) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350036480=854785637 :=
  positive_midpoint (a:=19349913600) (b:=19350036480) (c:=19350107297) (lo:=854780458) (mid:=854785637) (hi:=854788654) (u:=5179) (v:=3017) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350159360=854790802 :=
  positive_midpoint (a:=19350107297) (b:=19350159360) (c:=19350282240) (lo:=854788654) (mid:=854790802) (hi:=854796021) (u:=2148) (v:=5219) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350528000=854806347 :=
  positive_midpoint (a:=19350282240) (b:=19350528000) (c:=19350773760) (lo:=854796021) (mid:=854806347) (hi:=854816783) (u:=10326) (v:=10436) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350405120=854801154 :=
  positive_midpoint (a:=19350282240) (b:=19350405120) (c:=19350528000) (lo:=854796021) (mid:=854801154) (hi:=854806347) (u:=5133) (v:=5193) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350650880=854811573 :=
  positive_midpoint (a:=19350528000) (b:=19350650880) (c:=19350773760) (lo:=854806347) (mid:=854811573) (hi:=854816783) (u:=5226) (v:=5210) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351265280=854837671 :=
  positive_midpoint (a:=19350773760) (b:=19351265280) (c:=19351633920) (lo:=854816783) (mid:=854837671) (hi:=854853333) (u:=20888) (v:=15662) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351019520=854827246 :=
  positive_midpoint (a:=19350773760) (b:=19351019520) (c:=19351265280) (lo:=854816783) (mid:=854827246) (hi:=854837671) (u:=10463) (v:=10425) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19350896640=854822034 :=
  positive_midpoint (a:=19350773760) (b:=19350896640) (c:=19351019520) (lo:=854816783) (mid:=854822034) (hi:=854827246) (u:=5251) (v:=5212) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351142400=854832549 :=
  positive_midpoint (a:=19351019520) (b:=19351142400) (c:=19351265280) (lo:=854827246) (mid:=854832549) (hi:=854837671) (u:=5303) (v:=5122) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351455327=854845761 :=
  positive_midpoint (a:=19351265280) (b:=19351455327) (c:=19351633920) (lo:=854837671) (mid:=854845761) (hi:=854853333) (u:=8090) (v:=7572) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351388160=854842915 :=
  positive_midpoint (a:=19351265280) (b:=19351388160) (c:=19351455327) (lo:=854837671) (mid:=854842915) (hi:=854845761) (u:=5244) (v:=2846) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351511040=854848130 :=
  positive_midpoint (a:=19351455327) (b:=19351511040) (c:=19351633920) (lo:=854845761) (mid:=854848130) (hi:=854853333) (u:=2369) (v:=5203) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352578828=854893246 :=
  positive_midpoint (a:=19351633920) (b:=19352578828) (c:=19353231360) (lo:=854853333) (mid:=854893246) (hi:=854920846) (u:=39913) (v:=27600) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352125440=854874128 :=
  positive_midpoint (a:=19351633920) (b:=19352125440) (c:=19352578828) (lo:=854853333) (mid:=854874128) (hi:=854893246) (u:=20795) (v:=19118) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351879680=854863817 :=
  positive_midpoint (a:=19351633920) (b:=19351879680) (c:=19352125440) (lo:=854853333) (mid:=854863817) (hi:=854874128) (u:=10484) (v:=10311) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19351756800=854858588 :=
  positive_midpoint (a:=19351633920) (b:=19351756800) (c:=19351879680) (lo:=854853333) (mid:=854858588) (hi:=854863817) (u:=5255) (v:=5229) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352002560=854868988 :=
  positive_midpoint (a:=19351879680) (b:=19352002560) (c:=19352125440) (lo:=854863817) (mid:=854868988) (hi:=854874128) (u:=5171) (v:=5140) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352371200=854884479 :=
  positive_midpoint (a:=19352125440) (b:=19352371200) (c:=19352578828) (lo:=854874128) (mid:=854884479) (hi:=854893246) (u:=10351) (v:=8767) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352248320=854879358 :=
  positive_midpoint (a:=19352125440) (b:=19352248320) (c:=19352371200) (lo:=854874128) (mid:=854879358) (hi:=854884479) (u:=5230) (v:=5121) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352494080=854889661 :=
  positive_midpoint (a:=19352371200) (b:=19352494080) (c:=19352578828) (lo:=854884479) (mid:=854889661) (hi:=854893246) (u:=5182) (v:=3585) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352862720=854905227 :=
  positive_midpoint (a:=19352578828) (b:=19352862720) (c:=19353231360) (lo:=854893246) (mid:=854905227) (hi:=854920846) (u:=11981) (v:=15619) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352739840=854900071 :=
  positive_midpoint (a:=19352578828) (b:=19352739840) (c:=19352862720) (lo:=854893246) (mid:=854900071) (hi:=854905227) (u:=6825) (v:=5156) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352616960=854894896 :=
  positive_midpoint (a:=19352578828) (b:=19352616960) (c:=19352739840) (lo:=854893246) (mid:=854894896) (hi:=854900071) (u:=1650) (v:=5175) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352803544=854902783 :=
  positive_midpoint (a:=19352739840) (b:=19352803544) (c:=19352862720) (lo:=854900071) (mid:=854902783) (hi:=854905227) (u:=2712) (v:=2444) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353103174=854915425 :=
  positive_midpoint (a:=19352862720) (b:=19353103174) (c:=19353231360) (lo:=854905227) (mid:=854915425) (hi:=854920846) (u:=10198) (v:=5421) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19352985600=854910413 :=
  positive_midpoint (a:=19352862720) (b:=19352985600) (c:=19353103174) (lo:=854905227) (mid:=854910413) (hi:=854915425) (u:=5186) (v:=5012) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353108480=854915652 :=
  positive_midpoint (a:=19353103174) (b:=19353108480) (c:=19353231360) (lo:=854915425) (mid:=854915652) (hi:=854920846) (u:=227) (v:=5194) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank516877FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19346962623:ℕ).primeCounting=854656103 := c1985 h0 h1
theorem rank516871FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19347187209:ℕ).primeCounting=854665560 := c1988 h0 h1
theorem rank516847FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19348085603:ℕ).primeCounting=854703479 := c1997 h0 h1
theorem rank516839FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19348385087:ℕ).primeCounting=854716017 := c2000 h0 h1
theorem rank516829FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19348759454:ℕ).primeCounting=854731805 := c2004 h0 h1
theorem rank516821FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19349058958:ℕ).primeCounting=854744410 := c2008 h0 h1
theorem rank516811FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19349433351:ℕ).primeCounting=854760214 := c2012 h0 h1
theorem rank516793FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19350107296:ℕ).primeCounting=854788654 := c2018 h0 h1
theorem rank516757FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19351455326:ℕ).primeCounting=854845761 := c2030 h0 h1
theorem rank516727FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19352578827:ℕ).primeCounting=854893246 := c2040 h0 h1
theorem rank516721FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19352803543:ℕ).primeCounting=854902783 := c2043 h0 h1
theorem rank516713FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19353103173:ℕ).primeCounting=854915425 := c2046 h0 h1
end ConfirmedCensus19153674240To19656990720
