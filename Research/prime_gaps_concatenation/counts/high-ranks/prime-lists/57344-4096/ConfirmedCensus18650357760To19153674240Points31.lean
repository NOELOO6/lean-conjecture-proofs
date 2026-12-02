module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c2016 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847580160=833558308 :=
  positive_midpoint (a:=18844493357) (b:=18847580160) (c:=18850406400) (lo:=833427875) (mid:=833558308) (hi:=833677810) (u:=130433) (v:=119502) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846105600=833495924 :=
  positive_midpoint (a:=18844493357) (b:=18846105600) (c:=18847580160) (lo:=833427875) (mid:=833495924) (hi:=833558308) (u:=68049) (v:=62384) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845132585=833454915 :=
  positive_midpoint (a:=18844493357) (b:=18845132585) (c:=18846105600) (lo:=833427875) (mid:=833454915) (hi:=833495924) (u:=27040) (v:=41009) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844753920=833438886 :=
  positive_midpoint (a:=18844493357) (b:=18844753920) (c:=18845132585) (lo:=833427875) (mid:=833438886) (hi:=833454915) (u:=11011) (v:=16029) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844631040=833433700 :=
  positive_midpoint (a:=18844493357) (b:=18844631040) (c:=18844753920) (lo:=833427875) (mid:=833433700) (hi:=833438886) (u:=5825) (v:=5186) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844508160=833428479 :=
  positive_midpoint (a:=18844493357) (b:=18844508160) (c:=18844631040) (lo:=833427875) (mid:=833428479) (hi:=833433700) (u:=604) (v:=5221) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844706428=833436866 :=
  positive_midpoint (a:=18844631040) (b:=18844706428) (c:=18844753920) (lo:=833433700) (mid:=833436866) (hi:=833438886) (u:=3166) (v:=2020) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844999680=833449263 :=
  positive_midpoint (a:=18844753920) (b:=18844999680) (c:=18845132585) (lo:=833438886) (mid:=833449263) (hi:=833454915) (u:=10377) (v:=5652) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844876800=833444044 :=
  positive_midpoint (a:=18844753920) (b:=18844876800) (c:=18844999680) (lo:=833438886) (mid:=833444044) (hi:=833449263) (u:=5158) (v:=5219) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845122560=833454475 :=
  positive_midpoint (a:=18844999680) (b:=18845122560) (c:=18845132585) (lo:=833449263) (mid:=833454475) (hi:=833454915) (u:=5212) (v:=440) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845614080=833475280 :=
  positive_midpoint (a:=18845132585) (b:=18845614080) (c:=18846105600) (lo:=833454915) (mid:=833475280) (hi:=833495924) (u:=20365) (v:=20644) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845368320=833464861 :=
  positive_midpoint (a:=18845132585) (b:=18845368320) (c:=18845614080) (lo:=833454915) (mid:=833464861) (hi:=833475280) (u:=9946) (v:=10419) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845245440=833459699 :=
  positive_midpoint (a:=18845132585) (b:=18845245440) (c:=18845368320) (lo:=833454915) (mid:=833459699) (hi:=833464861) (u:=4784) (v:=5162) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845491200=833470039 :=
  positive_midpoint (a:=18845368320) (b:=18845491200) (c:=18845614080) (lo:=833464861) (mid:=833470039) (hi:=833475280) (u:=5178) (v:=5241) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845859840=833485585 :=
  positive_midpoint (a:=18845614080) (b:=18845859840) (c:=18846105600) (lo:=833475280) (mid:=833485585) (hi:=833495924) (u:=10305) (v:=10339) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845736960=833480508 :=
  positive_midpoint (a:=18845614080) (b:=18845736960) (c:=18845859840) (lo:=833475280) (mid:=833480508) (hi:=833485585) (u:=5228) (v:=5077) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18845982720=833490774 :=
  positive_midpoint (a:=18845859840) (b:=18845982720) (c:=18846105600) (lo:=833485585) (mid:=833490774) (hi:=833495924) (u:=5189) (v:=5150) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846695327=833520776 :=
  positive_midpoint (a:=18846105600) (b:=18846695327) (c:=18847580160) (lo:=833495924) (mid:=833520776) (hi:=833558308) (u:=24852) (v:=37532) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846474240=833511429 :=
  positive_midpoint (a:=18846105600) (b:=18846474240) (c:=18846695327) (lo:=833495924) (mid:=833511429) (hi:=833520776) (u:=15505) (v:=9347) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846269099=833502872 :=
  positive_midpoint (a:=18846105600) (b:=18846269099) (c:=18846474240) (lo:=833495924) (mid:=833502872) (hi:=833511429) (u:=6948) (v:=8557) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846228480=833501110 :=
  positive_midpoint (a:=18846105600) (b:=18846228480) (c:=18846269099) (lo:=833495924) (mid:=833501110) (hi:=833502872) (u:=5186) (v:=1762) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846351360=833506291 :=
  positive_midpoint (a:=18846269099) (b:=18846351360) (c:=18846474240) (lo:=833502872) (mid:=833506291) (hi:=833511429) (u:=3419) (v:=5138) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846597120=833516588 :=
  positive_midpoint (a:=18846474240) (b:=18846597120) (c:=18846695327) (lo:=833511429) (mid:=833516588) (hi:=833520776) (u:=5159) (v:=4188) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846482210=833511781 :=
  positive_midpoint (a:=18846474240) (b:=18846482210) (c:=18846597120) (lo:=833511429) (mid:=833511781) (hi:=833516588) (u:=352) (v:=4807) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846624287=833517722 :=
  positive_midpoint (a:=18846597120) (b:=18846624287) (c:=18846695327) (lo:=833516588) (mid:=833517722) (hi:=833520776) (u:=1134) (v:=3054) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847088640=833537468 :=
  positive_midpoint (a:=18846695327) (b:=18847088640) (c:=18847580160) (lo:=833520776) (mid:=833537468) (hi:=833558308) (u:=16692) (v:=20840) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846842880=833526994 :=
  positive_midpoint (a:=18846695327) (b:=18846842880) (c:=18847088640) (lo:=833520776) (mid:=833526994) (hi:=833537468) (u:=6218) (v:=10474) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846720000=833521804 :=
  positive_midpoint (a:=18846695327) (b:=18846720000) (c:=18846842880) (lo:=833520776) (mid:=833521804) (hi:=833526994) (u:=1028) (v:=5190) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18846965760=833532295 :=
  positive_midpoint (a:=18846842880) (b:=18846965760) (c:=18847088640) (lo:=833526994) (mid:=833532295) (hi:=833537468) (u:=5301) (v:=5173) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847334400=833547874 :=
  positive_midpoint (a:=18847088640) (b:=18847334400) (c:=18847580160) (lo:=833537468) (mid:=833547874) (hi:=833558308) (u:=10406) (v:=10434) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847211520=833542703 :=
  positive_midpoint (a:=18847088640) (b:=18847211520) (c:=18847334400) (lo:=833537468) (mid:=833542703) (hi:=833547874) (u:=5235) (v:=5171) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847457280=833553075 :=
  positive_midpoint (a:=18847334400) (b:=18847457280) (c:=18847580160) (lo:=833547874) (mid:=833553075) (hi:=833558308) (u:=5201) (v:=5233) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849039925=833620023 :=
  positive_midpoint (a:=18847580160) (b:=18849039925) (c:=18850406400) (lo:=833558308) (mid:=833620023) (hi:=833677810) (u:=61715) (v:=57787) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848400431=833593013 :=
  positive_midpoint (a:=18847580160) (b:=18848400431) (c:=18849039925) (lo:=833558308) (mid:=833593013) (hi:=833620023) (u:=34705) (v:=27010) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847948800=833573951 :=
  positive_midpoint (a:=18847580160) (b:=18847948800) (c:=18848400431) (lo:=833558308) (mid:=833573951) (hi:=833593013) (u:=15643) (v:=19062) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847760981=833565893 :=
  positive_midpoint (a:=18847580160) (b:=18847760981) (c:=18847948800) (lo:=833558308) (mid:=833565893) (hi:=833573951) (u:=7585) (v:=8058) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847703040=833563440 :=
  positive_midpoint (a:=18847580160) (b:=18847703040) (c:=18847760981) (lo:=833558308) (mid:=833563440) (hi:=833565893) (u:=5132) (v:=2453) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18847825920=833568698 :=
  positive_midpoint (a:=18847760981) (b:=18847825920) (c:=18847948800) (lo:=833565893) (mid:=833568698) (hi:=833573951) (u:=2805) (v:=5253) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848194560=833584373 :=
  positive_midpoint (a:=18847948800) (b:=18848194560) (c:=18848400431) (lo:=833573951) (mid:=833584373) (hi:=833593013) (u:=10422) (v:=8640) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848071680=833579150 :=
  positive_midpoint (a:=18847948800) (b:=18848071680) (c:=18848194560) (lo:=833573951) (mid:=833579150) (hi:=833584373) (u:=5199) (v:=5223) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848317440=833589541 :=
  positive_midpoint (a:=18848194560) (b:=18848317440) (c:=18848400431) (lo:=833584373) (mid:=833589541) (hi:=833593013) (u:=5168) (v:=3472) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848755700=833607888 :=
  positive_midpoint (a:=18848400431) (b:=18848755700) (c:=18849039925) (lo:=833593013) (mid:=833607888) (hi:=833620023) (u:=14875) (v:=12135) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848563200=833599821 :=
  positive_midpoint (a:=18848400431) (b:=18848563200) (c:=18848755700) (lo:=833593013) (mid:=833599821) (hi:=833607888) (u:=6808) (v:=8067) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848440320=833594703 :=
  positive_midpoint (a:=18848400431) (b:=18848440320) (c:=18848563200) (lo:=833593013) (mid:=833594703) (hi:=833599821) (u:=1690) (v:=5118) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848686080=833604965 :=
  positive_midpoint (a:=18848563200) (b:=18848686080) (c:=18848755700) (lo:=833599821) (mid:=833604965) (hi:=833607888) (u:=5144) (v:=2923) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848931840=833615443 :=
  positive_midpoint (a:=18848755700) (b:=18848931840) (c:=18849039925) (lo:=833607888) (mid:=833615443) (hi:=833620023) (u:=7555) (v:=4580) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848808960=833610174 :=
  positive_midpoint (a:=18848755700) (b:=18848808960) (c:=18848931840) (lo:=833607888) (mid:=833610174) (hi:=833615443) (u:=2286) (v:=5269) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18848968868=833617010 :=
  positive_midpoint (a:=18848931840) (b:=18848968868) (c:=18849039925) (lo:=833615443) (mid:=833617010) (hi:=833620023) (u:=1567) (v:=3013) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849679462=833647102 :=
  positive_midpoint (a:=18849039925) (b:=18849679462) (c:=18850406400) (lo:=833620023) (mid:=833647102) (hi:=833677810) (u:=27079) (v:=30708) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849300480=833631019 :=
  positive_midpoint (a:=18849039925) (b:=18849300480) (c:=18849679462) (lo:=833620023) (mid:=833631019) (hi:=833647102) (u:=10996) (v:=16083) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849177600=833625812 :=
  positive_midpoint (a:=18849039925) (b:=18849177600) (c:=18849300480) (lo:=833620023) (mid:=833625812) (hi:=833631019) (u:=5789) (v:=5207) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849054720=833620643 :=
  positive_midpoint (a:=18849039925) (b:=18849054720) (c:=18849177600) (lo:=833620023) (mid:=833620643) (hi:=833625812) (u:=620) (v:=5169) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849182040=833625990 :=
  positive_midpoint (a:=18849177600) (b:=18849182040) (c:=18849300480) (lo:=833625812) (mid:=833625990) (hi:=833631019) (u:=178) (v:=5029) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849546240=833641388 :=
  positive_midpoint (a:=18849300480) (b:=18849546240) (c:=18849679462) (lo:=833631019) (mid:=833641388) (hi:=833647102) (u:=10369) (v:=5714) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849423360=833636233 :=
  positive_midpoint (a:=18849300480) (b:=18849423360) (c:=18849546240) (lo:=833631019) (mid:=833636233) (hi:=833641388) (u:=5214) (v:=5155) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849669120=833646637 :=
  positive_midpoint (a:=18849546240) (b:=18849669120) (c:=18849679462) (lo:=833641388) (mid:=833646637) (hi:=833647102) (u:=5249) (v:=465) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850037760=833662162 :=
  positive_midpoint (a:=18849679462) (b:=18850037760) (c:=18850406400) (lo:=833647102) (mid:=833662162) (hi:=833677810) (u:=15060) (v:=15648) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849892650=833656056 :=
  positive_midpoint (a:=18849679462) (b:=18849892650) (c:=18850037760) (lo:=833647102) (mid:=833656056) (hi:=833662162) (u:=8954) (v:=6106) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849792000=833651824 :=
  positive_midpoint (a:=18849679462) (b:=18849792000) (c:=18849892650) (lo:=833647102) (mid:=833651824) (hi:=833656056) (u:=4722) (v:=4232) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18849914880=833656978 :=
  positive_midpoint (a:=18849892650) (b:=18849914880) (c:=18850037760) (lo:=833656056) (mid:=833656978) (hi:=833662162) (u:=922) (v:=5184) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850160640=833667365 :=
  positive_midpoint (a:=18850037760) (b:=18850160640) (c:=18850406400) (lo:=833662162) (mid:=833667365) (hi:=833677810) (u:=5203) (v:=10445) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850105844=833665102 :=
  positive_midpoint (a:=18850037760) (b:=18850105844) (c:=18850160640) (lo:=833662162) (mid:=833665102) (hi:=833667365) (u:=2940) (v:=2263) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850283520=833672597 :=
  positive_midpoint (a:=18850160640) (b:=18850283520) (c:=18850406400) (lo:=833667365) (mid:=833672597) (hi:=833677810) (u:=5232) (v:=5213) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank530659FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18844493356:ℕ).primeCounting=833427875 := c1984 h0 h1
theorem rank530653FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18844706427:ℕ).primeCounting=833436866 := c1987 h0 h1
theorem rank530641FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18845132584:ℕ).primeCounting=833454915 := c1992 h0 h1
theorem rank530609FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18846269098:ℕ).primeCounting=833502872 := c2002 h0 h1
theorem rank530603FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18846482209:ℕ).primeCounting=833511781 := c2005 h0 h1
theorem rank530599FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18846624286:ℕ).primeCounting=833517722 := c2007 h0 h1
theorem rank530597FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18846695326:ℕ).primeCounting=833520776 := c2008 h0 h1
theorem rank530567FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18847760980:ℕ).primeCounting=833565893 := c2018 h0 h1
theorem rank530549FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18848400430:ℕ).primeCounting=833593013 := c2024 h0 h1
theorem rank530539FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18848755699:ℕ).primeCounting=833607888 := c2028 h0 h1
theorem rank530533FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18848968867:ℕ).primeCounting=833617010 := c2031 h0 h1
theorem rank530531FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18849039924:ℕ).primeCounting=833620023 := c2032 h0 h1
theorem rank530527FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18849182039:ℕ).primeCounting=833625990 := c2035 h0 h1
theorem rank530513FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18849679461:ℕ).primeCounting=833647102 := c2040 h0 h1
theorem rank530507FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18849892649:ℕ).primeCounting=833656056 := c2042 h0 h1
theorem rank530501FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18850105843:ℕ).primeCounting=833665102 := c2045 h0 h1
end ConfirmedCensus18650357760To19153674240
