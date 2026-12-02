module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Boundaries
import ConfirmedCensus27710054400To28213370880Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem c2016 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931729920=1214149886 :=
  positive_midpoint (a:=27928043520) (b:=27931729920) (c:=27935170560) (lo:=1213996678) (mid:=1214149886) (hi:=1214293181) (u:=153208) (v:=143295) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929886720=1214073324 :=
  positive_midpoint (a:=27928043520) (b:=27929886720) (c:=27931729920) (lo:=1213996678) (mid:=1214073324) (hi:=1214149886) (u:=76646) (v:=76562) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928982185=1214035646 :=
  positive_midpoint (a:=27928043520) (b:=27928982185) (c:=27929886720) (lo:=1213996678) (mid:=1214035646) (hi:=1214073324) (u:=38968) (v:=37678) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928535040=1214017050 :=
  positive_midpoint (a:=27928043520) (b:=27928535040) (c:=27928982185) (lo:=1213996678) (mid:=1214017050) (hi:=1214035646) (u:=20372) (v:=18596) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928289280=1214006968 :=
  positive_midpoint (a:=27928043520) (b:=27928289280) (c:=27928535040) (lo:=1213996678) (mid:=1214006968) (hi:=1214017050) (u:=10290) (v:=10082) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928166400=1214001793 :=
  positive_midpoint (a:=27928043520) (b:=27928166400) (c:=27928289280) (lo:=1213996678) (mid:=1214001793) (hi:=1214006968) (u:=5115) (v:=5175) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928412160=1214012001 :=
  positive_midpoint (a:=27928289280) (b:=27928412160) (c:=27928535040) (lo:=1214006968) (mid:=1214012001) (hi:=1214017050) (u:=5033) (v:=5049) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928780800=1214027325 :=
  positive_midpoint (a:=27928535040) (b:=27928780800) (c:=27928982185) (lo:=1214017050) (mid:=1214027325) (hi:=1214035646) (u:=10275) (v:=8321) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928657920=1214022187 :=
  positive_midpoint (a:=27928535040) (b:=27928657920) (c:=27928780800) (lo:=1214017050) (mid:=1214022187) (hi:=1214027325) (u:=5137) (v:=5138) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928903680=1214032375 :=
  positive_midpoint (a:=27928780800) (b:=27928903680) (c:=27928982185) (lo:=1214027325) (mid:=1214032375) (hi:=1214035646) (u:=5050) (v:=3271) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929395200=1214052748 :=
  positive_midpoint (a:=27928982185) (b:=27929395200) (c:=27929886720) (lo:=1214035646) (mid:=1214052748) (hi:=1214073324) (u:=17102) (v:=20576) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929149440=1214042573 :=
  positive_midpoint (a:=27928982185) (b:=27929149440) (c:=27929395200) (lo:=1214035646) (mid:=1214042573) (hi:=1214052748) (u:=6927) (v:=10175) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929026560=1214037478 :=
  positive_midpoint (a:=27928982185) (b:=27929026560) (c:=27929149440) (lo:=1214035646) (mid:=1214037478) (hi:=1214042573) (u:=1832) (v:=5095) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929272320=1214047698 :=
  positive_midpoint (a:=27929149440) (b:=27929272320) (c:=27929395200) (lo:=1214042573) (mid:=1214047698) (hi:=1214052748) (u:=5125) (v:=5050) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929640960=1214063001 :=
  positive_midpoint (a:=27929395200) (b:=27929640960) (c:=27929886720) (lo:=1214052748) (mid:=1214063001) (hi:=1214073324) (u:=10253) (v:=10323) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929518080=1214057872 :=
  positive_midpoint (a:=27929395200) (b:=27929518080) (c:=27929640960) (lo:=1214052748) (mid:=1214057872) (hi:=1214063001) (u:=5124) (v:=5129) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27929763840=1214068084 :=
  positive_midpoint (a:=27929640960) (b:=27929763840) (c:=27929886720) (lo:=1214063001) (mid:=1214068084) (hi:=1214073324) (u:=5083) (v:=5240) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930746880=1214109050 :=
  positive_midpoint (a:=27929886720) (b:=27930746880) (c:=27931729920) (lo:=1214073324) (mid:=1214109050) (hi:=1214149886) (u:=35726) (v:=40836) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930378240=1214093788 :=
  positive_midpoint (a:=27929886720) (b:=27930378240) (c:=27930746880) (lo:=1214073324) (mid:=1214093788) (hi:=1214109050) (u:=20464) (v:=15262) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930132480=1214083585 :=
  positive_midpoint (a:=27929886720) (b:=27930132480) (c:=27930378240) (lo:=1214073324) (mid:=1214083585) (hi:=1214093788) (u:=10261) (v:=10203) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930009600=1214078445 :=
  positive_midpoint (a:=27929886720) (b:=27930009600) (c:=27930132480) (lo:=1214073324) (mid:=1214078445) (hi:=1214083585) (u:=5121) (v:=5140) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930255360=1214088639 :=
  positive_midpoint (a:=27930132480) (b:=27930255360) (c:=27930378240) (lo:=1214083585) (mid:=1214088639) (hi:=1214093788) (u:=5054) (v:=5149) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930542328=1214100582 :=
  positive_midpoint (a:=27930378240) (b:=27930542328) (c:=27930746880) (lo:=1214093788) (mid:=1214100582) (hi:=1214109050) (u:=6794) (v:=8468) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930501120=1214098868 :=
  positive_midpoint (a:=27930378240) (b:=27930501120) (c:=27930542328) (lo:=1214093788) (mid:=1214098868) (hi:=1214100582) (u:=5080) (v:=1714) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930624000=1214103960 :=
  positive_midpoint (a:=27930542328) (b:=27930624000) (c:=27930746880) (lo:=1214100582) (mid:=1214103960) (hi:=1214109050) (u:=3378) (v:=5090) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931238400=1214129500 :=
  positive_midpoint (a:=27930746880) (b:=27931238400) (c:=27931729920) (lo:=1214109050) (mid:=1214129500) (hi:=1214149886) (u:=20450) (v:=20386) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930992640=1214119359 :=
  positive_midpoint (a:=27930746880) (b:=27930992640) (c:=27931238400) (lo:=1214109050) (mid:=1214119359) (hi:=1214129500) (u:=10309) (v:=10141) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27930869760=1214114184 :=
  positive_midpoint (a:=27930746880) (b:=27930869760) (c:=27930992640) (lo:=1214109050) (mid:=1214114184) (hi:=1214119359) (u:=5134) (v:=5175) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931115520=1214124432 :=
  positive_midpoint (a:=27930992640) (b:=27931115520) (c:=27931238400) (lo:=1214119359) (mid:=1214124432) (hi:=1214129500) (u:=5073) (v:=5068) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931484160=1214139779 :=
  positive_midpoint (a:=27931238400) (b:=27931484160) (c:=27931729920) (lo:=1214129500) (mid:=1214139779) (hi:=1214149886) (u:=10279) (v:=10107) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931361280=1214134632 :=
  positive_midpoint (a:=27931238400) (b:=27931361280) (c:=27931484160) (lo:=1214129500) (mid:=1214134632) (hi:=1214139779) (u:=5132) (v:=5147) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931607040=1214144795 :=
  positive_midpoint (a:=27931484160) (b:=27931607040) (c:=27931729920) (lo:=1214139779) (mid:=1214144795) (hi:=1214149886) (u:=5016) (v:=5091) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933573120=1214226873 :=
  positive_midpoint (a:=27931729920) (b:=27933573120) (c:=27935170560) (lo:=1214149886) (mid:=1214226873) (hi:=1214293181) (u:=76987) (v:=66308) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932712960=1214191078 :=
  positive_midpoint (a:=27931729920) (b:=27932712960) (c:=27933573120) (lo:=1214149886) (mid:=1214191078) (hi:=1214226873) (u:=41192) (v:=35795) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932221440=1214170450 :=
  positive_midpoint (a:=27931729920) (b:=27932221440) (c:=27932712960) (lo:=1214149886) (mid:=1214170450) (hi:=1214191078) (u:=20564) (v:=20628) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931975680=1214160176 :=
  positive_midpoint (a:=27931729920) (b:=27931975680) (c:=27932221440) (lo:=1214149886) (mid:=1214160176) (hi:=1214170450) (u:=10290) (v:=10274) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27931852800=1214155071 :=
  positive_midpoint (a:=27931729920) (b:=27931852800) (c:=27931975680) (lo:=1214149886) (mid:=1214155071) (hi:=1214160176) (u:=5185) (v:=5105) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932098560=1214165318 :=
  positive_midpoint (a:=27931975680) (b:=27932098560) (c:=27932221440) (lo:=1214160176) (mid:=1214165318) (hi:=1214170450) (u:=5142) (v:=5132) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932467200=1214180732 :=
  positive_midpoint (a:=27932221440) (b:=27932467200) (c:=27932712960) (lo:=1214170450) (mid:=1214180732) (hi:=1214191078) (u:=10282) (v:=10346) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932344320=1214175627 :=
  positive_midpoint (a:=27932221440) (b:=27932344320) (c:=27932467200) (lo:=1214170450) (mid:=1214175627) (hi:=1214180732) (u:=5177) (v:=5105) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932590080=1214185813 :=
  positive_midpoint (a:=27932467200) (b:=27932590080) (c:=27932712960) (lo:=1214180732) (mid:=1214185813) (hi:=1214191078) (u:=5081) (v:=5265) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933194971=1214211045 :=
  positive_midpoint (a:=27932712960) (b:=27933194971) (c:=27933573120) (lo:=1214191078) (mid:=1214211045) (hi:=1214226873) (u:=19967) (v:=15828) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932958720=1214201276 :=
  positive_midpoint (a:=27932712960) (b:=27932958720) (c:=27933194971) (lo:=1214191078) (mid:=1214201276) (hi:=1214211045) (u:=10198) (v:=9769) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27932835840=1214196148 :=
  positive_midpoint (a:=27932712960) (b:=27932835840) (c:=27932958720) (lo:=1214191078) (mid:=1214196148) (hi:=1214201276) (u:=5070) (v:=5128) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933081600=1214206338 :=
  positive_midpoint (a:=27932958720) (b:=27933081600) (c:=27933194971) (lo:=1214201276) (mid:=1214206338) (hi:=1214211045) (u:=5062) (v:=4707) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933327360=1214216630 :=
  positive_midpoint (a:=27933194971) (b:=27933327360) (c:=27933573120) (lo:=1214211045) (mid:=1214216630) (hi:=1214226873) (u:=5585) (v:=10243) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933204480=1214211443 :=
  positive_midpoint (a:=27933194971) (b:=27933204480) (c:=27933327360) (lo:=1214211045) (mid:=1214211443) (hi:=1214216630) (u:=398) (v:=5187) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933450240=1214221709 :=
  positive_midpoint (a:=27933327360) (b:=27933450240) (c:=27933573120) (lo:=1214216630) (mid:=1214221709) (hi:=1214226873) (u:=5079) (v:=5164) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934310400=1214257354 :=
  positive_midpoint (a:=27933573120) (b:=27934310400) (c:=27935170560) (lo:=1214226873) (mid:=1214257354) (hi:=1214293181) (u:=30481) (v:=35827) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933941760=1214242061 :=
  positive_midpoint (a:=27933573120) (b:=27933941760) (c:=27934310400) (lo:=1214226873) (mid:=1214242061) (hi:=1214257354) (u:=15188) (v:=15293) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933818880=1214236983 :=
  positive_midpoint (a:=27933573120) (b:=27933818880) (c:=27933941760) (lo:=1214226873) (mid:=1214236983) (hi:=1214242061) (u:=10110) (v:=5078) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933696000=1214231958 :=
  positive_midpoint (a:=27933573120) (b:=27933696000) (c:=27933818880) (lo:=1214226873) (mid:=1214231958) (hi:=1214236983) (u:=5085) (v:=5025) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27933819196=1214236990 :=
  positive_midpoint (a:=27933818880) (b:=27933819196) (c:=27933941760) (lo:=1214236983) (mid:=1214236990) (hi:=1214242061) (u:=7) (v:=5071) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934187520=1214252247 :=
  positive_midpoint (a:=27933941760) (b:=27934187520) (c:=27934310400) (lo:=1214242061) (mid:=1214252247) (hi:=1214257354) (u:=10186) (v:=5107) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934064640=1214247185 :=
  positive_midpoint (a:=27933941760) (b:=27934064640) (c:=27934187520) (lo:=1214242061) (mid:=1214247185) (hi:=1214252247) (u:=5124) (v:=5062) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934287383=1214256383 :=
  positive_midpoint (a:=27934187520) (b:=27934287383) (c:=27934310400) (lo:=1214252247) (mid:=1214256383) (hi:=1214257354) (u:=4136) (v:=971) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934755585=1214275884 :=
  positive_midpoint (a:=27934310400) (b:=27934755585) (c:=27935170560) (lo:=1214257354) (mid:=1214275884) (hi:=1214293181) (u:=18530) (v:=17297) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934556160=1214267666 :=
  positive_midpoint (a:=27934310400) (b:=27934556160) (c:=27934755585) (lo:=1214257354) (mid:=1214267666) (hi:=1214275884) (u:=10312) (v:=8218) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934433280=1214262581 :=
  positive_midpoint (a:=27934310400) (b:=27934433280) (c:=27934556160) (lo:=1214257354) (mid:=1214262581) (hi:=1214267666) (u:=5227) (v:=5085) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934679040=1214272697 :=
  positive_midpoint (a:=27934556160) (b:=27934679040) (c:=27934755585) (lo:=1214267666) (mid:=1214272697) (hi:=1214275884) (u:=5031) (v:=3187) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934924800=1214282990 :=
  positive_midpoint (a:=27934755585) (b:=27934924800) (c:=27935170560) (lo:=1214275884) (mid:=1214282990) (hi:=1214293181) (u:=7106) (v:=10191) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27934801920=1214277864 :=
  positive_midpoint (a:=27934755585) (b:=27934801920) (c:=27934924800) (lo:=1214275884) (mid:=1214277864) (hi:=1214282990) (u:=1980) (v:=5126) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27935047680=1214288056 :=
  positive_midpoint (a:=27934924800) (b:=27935047680) (c:=27935170560) (lo:=1214282990) (mid:=1214288056) (hi:=1214293181) (u:=5066) (v:=5125) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank358051FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27928982184:ℕ).primeCounting=1214035646 := c1992 h0 h1
theorem rank358031FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27930542327:ℕ).primeCounting=1214100582 := c2006 h0 h1
theorem rank357997FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27933194970:ℕ).primeCounting=1214211045 := c2028 h0 h1
theorem rank357989FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27933819195:ℕ).primeCounting=1214236990 := c2035 h0 h1
theorem rank357983FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27934287382:ℕ).primeCounting=1214256383 := c2039 h0 h1
theorem rank357977FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27934755584:ℕ).primeCounting=1214275884 := c2044 h0 h1
end ConfirmedCensus27710054400To28213370880
