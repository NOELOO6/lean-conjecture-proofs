module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c2016 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547197440=1857001190 :=
  positive_midpoint (a:=43543511040) (b:=43547197440) (c:=43550883840) (lo:=1856850663) (mid:=1857001190) (hi:=1857151242) (u:=150527) (v:=150052) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545477120=1856930801 :=
  positive_midpoint (a:=43543511040) (b:=43545477120) (c:=43547197440) (lo:=1856850663) (mid:=1856930801) (hi:=1857001190) (u:=80138) (v:=70389) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544494080=1856890761 :=
  positive_midpoint (a:=43543511040) (b:=43544494080) (c:=43545477120) (lo:=1856850663) (mid:=1856890761) (hi:=1856930801) (u:=40098) (v:=40040) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544002560=1856870566 :=
  positive_midpoint (a:=43543511040) (b:=43544002560) (c:=43544494080) (lo:=1856850663) (mid:=1856870566) (hi:=1856890761) (u:=19903) (v:=20195) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43543756800=1856860652 :=
  positive_midpoint (a:=43543511040) (b:=43543756800) (c:=43544002560) (lo:=1856850663) (mid:=1856860652) (hi:=1856870566) (u:=9989) (v:=9914) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43543633920=1856855625 :=
  positive_midpoint (a:=43543511040) (b:=43543633920) (c:=43543756800) (lo:=1856850663) (mid:=1856855625) (hi:=1856860652) (u:=4962) (v:=5027) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43543879680=1856865614 :=
  positive_midpoint (a:=43543756800) (b:=43543879680) (c:=43544002560) (lo:=1856860652) (mid:=1856865614) (hi:=1856870566) (u:=4962) (v:=4952) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544248320=1856880606 :=
  positive_midpoint (a:=43544002560) (b:=43544248320) (c:=43544494080) (lo:=1856870566) (mid:=1856880606) (hi:=1856890761) (u:=10040) (v:=10155) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544125440=1856875631 :=
  positive_midpoint (a:=43544002560) (b:=43544125440) (c:=43544248320) (lo:=1856870566) (mid:=1856875631) (hi:=1856880606) (u:=5065) (v:=4975) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544371200=1856885783 :=
  positive_midpoint (a:=43544248320) (b:=43544371200) (c:=43544494080) (lo:=1856880606) (mid:=1856885783) (hi:=1856890761) (u:=5177) (v:=4978) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544985600=1856910679 :=
  positive_midpoint (a:=43544494080) (b:=43544985600) (c:=43545477120) (lo:=1856890761) (mid:=1856910679) (hi:=1856930801) (u:=19918) (v:=20122) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544739840=1856900660 :=
  positive_midpoint (a:=43544494080) (b:=43544739840) (c:=43544985600) (lo:=1856890761) (mid:=1856900660) (hi:=1856910679) (u:=9899) (v:=10019) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544616960=1856895677 :=
  positive_midpoint (a:=43544494080) (b:=43544616960) (c:=43544739840) (lo:=1856890761) (mid:=1856895677) (hi:=1856900660) (u:=4916) (v:=4983) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43544862720=1856905645 :=
  positive_midpoint (a:=43544739840) (b:=43544862720) (c:=43544985600) (lo:=1856900660) (mid:=1856905645) (hi:=1856910679) (u:=4985) (v:=5034) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545231360=1856920755 :=
  positive_midpoint (a:=43544985600) (b:=43545231360) (c:=43545477120) (lo:=1856910679) (mid:=1856920755) (hi:=1856930801) (u:=10076) (v:=10046) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545108480=1856915716 :=
  positive_midpoint (a:=43544985600) (b:=43545108480) (c:=43545231360) (lo:=1856910679) (mid:=1856915716) (hi:=1856920755) (u:=5037) (v:=5039) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545354240=1856925840 :=
  positive_midpoint (a:=43545231360) (b:=43545354240) (c:=43545477120) (lo:=1856920755) (mid:=1856925840) (hi:=1856930801) (u:=5085) (v:=4961) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546460160=1856970920 :=
  positive_midpoint (a:=43545477120) (b:=43546460160) (c:=43547197440) (lo:=1856930801) (mid:=1856970920) (hi:=1857001190) (u:=40119) (v:=30270) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545968640=1856951006 :=
  positive_midpoint (a:=43545477120) (b:=43545968640) (c:=43546460160) (lo:=1856930801) (mid:=1856951006) (hi:=1856970920) (u:=20205) (v:=19914) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545722880=1856940957 :=
  positive_midpoint (a:=43545477120) (b:=43545722880) (c:=43545968640) (lo:=1856930801) (mid:=1856940957) (hi:=1856951006) (u:=10156) (v:=10049) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545600000=1856935886 :=
  positive_midpoint (a:=43545477120) (b:=43545600000) (c:=43545722880) (lo:=1856930801) (mid:=1856935886) (hi:=1856940957) (u:=5085) (v:=5071) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43545845760=1856946014 :=
  positive_midpoint (a:=43545722880) (b:=43545845760) (c:=43545968640) (lo:=1856940957) (mid:=1856946014) (hi:=1856951006) (u:=5057) (v:=4992) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546214400=1856960912 :=
  positive_midpoint (a:=43545968640) (b:=43546214400) (c:=43546460160) (lo:=1856951006) (mid:=1856960912) (hi:=1856970920) (u:=9906) (v:=10008) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546091520=1856955940 :=
  positive_midpoint (a:=43545968640) (b:=43546091520) (c:=43546214400) (lo:=1856951006) (mid:=1856955940) (hi:=1856960912) (u:=4934) (v:=4972) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546337280=1856965961 :=
  positive_midpoint (a:=43546214400) (b:=43546337280) (c:=43546460160) (lo:=1856960912) (mid:=1856965961) (hi:=1856970920) (u:=5049) (v:=4959) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546828800=1856986086 :=
  positive_midpoint (a:=43546460160) (b:=43546828800) (c:=43547197440) (lo:=1856970920) (mid:=1856986086) (hi:=1857001190) (u:=15166) (v:=15104) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546610115=1856977120 :=
  positive_midpoint (a:=43546460160) (b:=43546610115) (c:=43546828800) (lo:=1856970920) (mid:=1856977120) (hi:=1856986086) (u:=6200) (v:=8966) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546583040=1856976002 :=
  positive_midpoint (a:=43546460160) (b:=43546583040) (c:=43546610115) (lo:=1856970920) (mid:=1856976002) (hi:=1856977120) (u:=5082) (v:=1118) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546705920=1856981002 :=
  positive_midpoint (a:=43546610115) (b:=43546705920) (c:=43546828800) (lo:=1856977120) (mid:=1856981002) (hi:=1856986086) (u:=3882) (v:=5084) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546989379=1856992653 :=
  positive_midpoint (a:=43546828800) (b:=43546989379) (c:=43547197440) (lo:=1856986086) (mid:=1856992653) (hi:=1857001190) (u:=6567) (v:=8537) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43546951680=1856991139 :=
  positive_midpoint (a:=43546828800) (b:=43546951680) (c:=43546989379) (lo:=1856986086) (mid:=1856991139) (hi:=1856992653) (u:=5053) (v:=1514) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547074560=1856996148 :=
  positive_midpoint (a:=43546989379) (b:=43547074560) (c:=43547197440) (lo:=1856992653) (mid:=1856996148) (hi:=1857001190) (u:=3495) (v:=5042) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548917760=1857071343 :=
  positive_midpoint (a:=43547197440) (b:=43548917760) (c:=43550883840) (lo:=1857001190) (mid:=1857071343) (hi:=1857151242) (u:=70153) (v:=79899) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548127213=1857039147 :=
  positive_midpoint (a:=43547197440) (b:=43548127213) (c:=43548917760) (lo:=1857001190) (mid:=1857039147) (hi:=1857071343) (u:=37957) (v:=32196) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547688960=1857021355 :=
  positive_midpoint (a:=43547197440) (b:=43547688960) (c:=43548127213) (lo:=1857001190) (mid:=1857021355) (hi:=1857039147) (u:=20165) (v:=17792) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547443200=1857011340 :=
  positive_midpoint (a:=43547197440) (b:=43547443200) (c:=43547688960) (lo:=1857001190) (mid:=1857011340) (hi:=1857021355) (u:=10150) (v:=10015) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547320320=1857006277 :=
  positive_midpoint (a:=43547197440) (b:=43547320320) (c:=43547443200) (lo:=1857001190) (mid:=1857006277) (hi:=1857011340) (u:=5087) (v:=5063) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547566080=1857016412 :=
  positive_midpoint (a:=43547443200) (b:=43547566080) (c:=43547688960) (lo:=1857011340) (mid:=1857016412) (hi:=1857021355) (u:=5072) (v:=4943) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547934720=1857031366 :=
  positive_midpoint (a:=43547688960) (b:=43547934720) (c:=43548127213) (lo:=1857021355) (mid:=1857031366) (hi:=1857039147) (u:=10011) (v:=7781) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43547811840=1857026354 :=
  positive_midpoint (a:=43547688960) (b:=43547811840) (c:=43547934720) (lo:=1857021355) (mid:=1857026354) (hi:=1857031366) (u:=4999) (v:=5012) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548057600=1857036356 :=
  positive_midpoint (a:=43547934720) (b:=43548057600) (c:=43548127213) (lo:=1857031366) (mid:=1857036356) (hi:=1857039147) (u:=4990) (v:=2791) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548549120=1857056390 :=
  positive_midpoint (a:=43548127213) (b:=43548549120) (c:=43548917760) (lo:=1857039147) (mid:=1857056390) (hi:=1857071343) (u:=17243) (v:=14953) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548303360=1857046376 :=
  positive_midpoint (a:=43548127213) (b:=43548303360) (c:=43548549120) (lo:=1857039147) (mid:=1857046376) (hi:=1857056390) (u:=7229) (v:=10014) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548180480=1857041363 :=
  positive_midpoint (a:=43548127213) (b:=43548180480) (c:=43548303360) (lo:=1857039147) (mid:=1857041363) (hi:=1857046376) (u:=2216) (v:=5013) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548426240=1857051336 :=
  positive_midpoint (a:=43548303360) (b:=43548426240) (c:=43548549120) (lo:=1857046376) (mid:=1857051336) (hi:=1857056390) (u:=4960) (v:=5054) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548794880=1857066370 :=
  positive_midpoint (a:=43548549120) (b:=43548794880) (c:=43548917760) (lo:=1857056390) (mid:=1857066370) (hi:=1857071343) (u:=9980) (v:=4973) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548672000=1857061372 :=
  positive_midpoint (a:=43548549120) (b:=43548672000) (c:=43548794880) (lo:=1857056390) (mid:=1857061372) (hi:=1857066370) (u:=4982) (v:=4998) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43548885802=1857070063 :=
  positive_midpoint (a:=43548794880) (b:=43548885802) (c:=43548917760) (lo:=1857066370) (mid:=1857070063) (hi:=1857071343) (u:=3693) (v:=1280) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549900800=1857111418 :=
  positive_midpoint (a:=43548917760) (b:=43549900800) (c:=43550883840) (lo:=1857071343) (mid:=1857111418) (hi:=1857151242) (u:=40075) (v:=39824) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549409280=1857091275 :=
  positive_midpoint (a:=43548917760) (b:=43549409280) (c:=43549900800) (lo:=1857071343) (mid:=1857091275) (hi:=1857111418) (u:=19932) (v:=20143) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549163520=1857081279 :=
  positive_midpoint (a:=43548917760) (b:=43549163520) (c:=43549409280) (lo:=1857071343) (mid:=1857081279) (hi:=1857091275) (u:=9936) (v:=9996) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549040640=1857076339 :=
  positive_midpoint (a:=43548917760) (b:=43549040640) (c:=43549163520) (lo:=1857071343) (mid:=1857076339) (hi:=1857081279) (u:=4996) (v:=4940) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549286400=1857086270 :=
  positive_midpoint (a:=43549163520) (b:=43549286400) (c:=43549409280) (lo:=1857081279) (mid:=1857086270) (hi:=1857091275) (u:=4991) (v:=5005) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549655040=1857101327 :=
  positive_midpoint (a:=43549409280) (b:=43549655040) (c:=43549900800) (lo:=1857091275) (mid:=1857101327) (hi:=1857111418) (u:=10052) (v:=10091) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549532160=1857096336 :=
  positive_midpoint (a:=43549409280) (b:=43549532160) (c:=43549655040) (lo:=1857091275) (mid:=1857096336) (hi:=1857101327) (u:=5061) (v:=4991) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43549777920=1857106406 :=
  positive_midpoint (a:=43549655040) (b:=43549777920) (c:=43549900800) (lo:=1857101327) (mid:=1857106406) (hi:=1857111418) (u:=5079) (v:=5012) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550392320=1857131300 :=
  positive_midpoint (a:=43549900800) (b:=43550392320) (c:=43550883840) (lo:=1857111418) (mid:=1857131300) (hi:=1857151242) (u:=19882) (v:=19942) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550146560=1857121412 :=
  positive_midpoint (a:=43549900800) (b:=43550146560) (c:=43550392320) (lo:=1857111418) (mid:=1857121412) (hi:=1857131300) (u:=9994) (v:=9888) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550023680=1857116434 :=
  positive_midpoint (a:=43549900800) (b:=43550023680) (c:=43550146560) (lo:=1857111418) (mid:=1857116434) (hi:=1857121412) (u:=5016) (v:=4978) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550269440=1857126376 :=
  positive_midpoint (a:=43550146560) (b:=43550269440) (c:=43550392320) (lo:=1857121412) (mid:=1857126376) (hi:=1857131300) (u:=4964) (v:=4924) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550638080=1857141236 :=
  positive_midpoint (a:=43550392320) (b:=43550638080) (c:=43550883840) (lo:=1857131300) (mid:=1857141236) (hi:=1857151242) (u:=9936) (v:=10006) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550515200=1857136328 :=
  positive_midpoint (a:=43550392320) (b:=43550515200) (c:=43550638080) (lo:=1857131300) (mid:=1857136328) (hi:=1857141236) (u:=5028) (v:=4908) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550760960=1857146222 :=
  positive_midpoint (a:=43550638080) (b:=43550760960) (c:=43550883840) (lo:=1857141236) (mid:=1857146222) (hi:=1857151242) (u:=4986) (v:=5020) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank229639FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43546610114:ℕ).primeCounting=1856977120 := c2010 h0 h1
theorem rank229637FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43546989378:ℕ).primeCounting=1856992653 := c2014 h0 h1
theorem rank229631FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43548127212:ℕ).primeCounting=1857039147 := c2024 h0 h1
theorem rank229627FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43548885801:ℕ).primeCounting=1857070063 := c2031 h0 h1
end ConfirmedCensus43312865280To43816181760
