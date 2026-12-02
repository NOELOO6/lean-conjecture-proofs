module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c2016 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045601280=1836520838 :=
  positive_midpoint (a:=43041669120) (b:=43045601280) (c:=43049287680) (lo:=1836360298) (mid:=1836520838) (hi:=1836671704) (u:=160540) (v:=150866) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043635200=1836440485 :=
  positive_midpoint (a:=43041669120) (b:=43043635200) (c:=43045601280) (lo:=1836360298) (mid:=1836440485) (hi:=1836520838) (u:=80187) (v:=80353) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042652160=1836400435 :=
  positive_midpoint (a:=43041669120) (b:=43042652160) (c:=43043635200) (lo:=1836360298) (mid:=1836400435) (hi:=1836440485) (u:=40137) (v:=40050) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042160640=1836380401 :=
  positive_midpoint (a:=43041669120) (b:=43042160640) (c:=43042652160) (lo:=1836360298) (mid:=1836380401) (hi:=1836400435) (u:=20103) (v:=20034) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43041914880=1836370327 :=
  positive_midpoint (a:=43041669120) (b:=43041914880) (c:=43042160640) (lo:=1836360298) (mid:=1836370327) (hi:=1836380401) (u:=10029) (v:=10074) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43041792000=1836365350 :=
  positive_midpoint (a:=43041669120) (b:=43041792000) (c:=43041914880) (lo:=1836360298) (mid:=1836365350) (hi:=1836370327) (u:=5052) (v:=4977) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042037760=1836375370 :=
  positive_midpoint (a:=43041914880) (b:=43042037760) (c:=43042160640) (lo:=1836370327) (mid:=1836375370) (hi:=1836380401) (u:=5043) (v:=5031) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042406400=1836390408 :=
  positive_midpoint (a:=43042160640) (b:=43042406400) (c:=43042652160) (lo:=1836380401) (mid:=1836390408) (hi:=1836400435) (u:=10007) (v:=10027) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042283520=1836385367 :=
  positive_midpoint (a:=43042160640) (b:=43042283520) (c:=43042406400) (lo:=1836380401) (mid:=1836385367) (hi:=1836390408) (u:=4966) (v:=5041) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042529280=1836395427 :=
  positive_midpoint (a:=43042406400) (b:=43042529280) (c:=43042652160) (lo:=1836390408) (mid:=1836395427) (hi:=1836400435) (u:=5019) (v:=5008) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043143680=1836420438 :=
  positive_midpoint (a:=43042652160) (b:=43043143680) (c:=43043635200) (lo:=1836400435) (mid:=1836420438) (hi:=1836440485) (u:=20003) (v:=20047) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042897920=1836410385 :=
  positive_midpoint (a:=43042652160) (b:=43042897920) (c:=43043143680) (lo:=1836400435) (mid:=1836410385) (hi:=1836420438) (u:=9950) (v:=10053) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43042775040=1836405458 :=
  positive_midpoint (a:=43042652160) (b:=43042775040) (c:=43042897920) (lo:=1836400435) (mid:=1836405458) (hi:=1836410385) (u:=5023) (v:=4927) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043020800=1836415430 :=
  positive_midpoint (a:=43042897920) (b:=43043020800) (c:=43043143680) (lo:=1836410385) (mid:=1836415430) (hi:=1836420438) (u:=5045) (v:=5008) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043389440=1836430471 :=
  positive_midpoint (a:=43043143680) (b:=43043389440) (c:=43043635200) (lo:=1836420438) (mid:=1836430471) (hi:=1836440485) (u:=10033) (v:=10014) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043266560=1836425432 :=
  positive_midpoint (a:=43043143680) (b:=43043266560) (c:=43043389440) (lo:=1836420438) (mid:=1836425432) (hi:=1836430471) (u:=4994) (v:=5039) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043512320=1836435511 :=
  positive_midpoint (a:=43043389440) (b:=43043512320) (c:=43043635200) (lo:=1836430471) (mid:=1836435511) (hi:=1836440485) (u:=5040) (v:=4974) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044618240=1836480726 :=
  positive_midpoint (a:=43043635200) (b:=43044618240) (c:=43045601280) (lo:=1836440485) (mid:=1836480726) (hi:=1836520838) (u:=40241) (v:=40112) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044126720=1836460676 :=
  positive_midpoint (a:=43043635200) (b:=43044126720) (c:=43044618240) (lo:=1836440485) (mid:=1836460676) (hi:=1836480726) (u:=20191) (v:=20050) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043880960=1836450633 :=
  positive_midpoint (a:=43043635200) (b:=43043880960) (c:=43044126720) (lo:=1836440485) (mid:=1836450633) (hi:=1836460676) (u:=10148) (v:=10043) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43043758080=1836445502 :=
  positive_midpoint (a:=43043635200) (b:=43043758080) (c:=43043880960) (lo:=1836440485) (mid:=1836445502) (hi:=1836450633) (u:=5017) (v:=5131) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044003840=1836455706 :=
  positive_midpoint (a:=43043880960) (b:=43044003840) (c:=43044126720) (lo:=1836450633) (mid:=1836455706) (hi:=1836460676) (u:=5073) (v:=4970) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044372480=1836470661 :=
  positive_midpoint (a:=43044126720) (b:=43044372480) (c:=43044618240) (lo:=1836460676) (mid:=1836470661) (hi:=1836480726) (u:=9985) (v:=10065) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044249600=1836465643 :=
  positive_midpoint (a:=43044126720) (b:=43044249600) (c:=43044372480) (lo:=1836460676) (mid:=1836465643) (hi:=1836470661) (u:=4967) (v:=5018) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044495360=1836475655 :=
  positive_midpoint (a:=43044372480) (b:=43044495360) (c:=43044618240) (lo:=1836470661) (mid:=1836475655) (hi:=1836480726) (u:=4994) (v:=5071) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045109760=1836500729 :=
  positive_midpoint (a:=43044618240) (b:=43045109760) (c:=43045601280) (lo:=1836480726) (mid:=1836500729) (hi:=1836520838) (u:=20003) (v:=20109) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044864000=1836490625 :=
  positive_midpoint (a:=43044618240) (b:=43044864000) (c:=43045109760) (lo:=1836480726) (mid:=1836490625) (hi:=1836500729) (u:=9899) (v:=10104) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044741120=1836485698 :=
  positive_midpoint (a:=43044618240) (b:=43044741120) (c:=43044864000) (lo:=1836480726) (mid:=1836485698) (hi:=1836490625) (u:=4972) (v:=4927) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43044986880=1836495707 :=
  positive_midpoint (a:=43044864000) (b:=43044986880) (c:=43045109760) (lo:=1836490625) (mid:=1836495707) (hi:=1836500729) (u:=5082) (v:=5022) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045355520=1836510842 :=
  positive_midpoint (a:=43045109760) (b:=43045355520) (c:=43045601280) (lo:=1836500729) (mid:=1836510842) (hi:=1836520838) (u:=10113) (v:=9996) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045232640=1836505778 :=
  positive_midpoint (a:=43045109760) (b:=43045232640) (c:=43045355520) (lo:=1836500729) (mid:=1836505778) (hi:=1836510842) (u:=5049) (v:=5064) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045478400=1836515836 :=
  positive_midpoint (a:=43045355520) (b:=43045478400) (c:=43045601280) (lo:=1836510842) (mid:=1836515836) (hi:=1836520838) (u:=4994) (v:=5002) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047321600=1836591261 :=
  positive_midpoint (a:=43045601280) (b:=43047321600) (c:=43049287680) (lo:=1836520838) (mid:=1836591261) (hi:=1836671704) (u:=70423) (v:=80443) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046485901=1836557095 :=
  positive_midpoint (a:=43045601280) (b:=43046485901) (c:=43047321600) (lo:=1836520838) (mid:=1836557095) (hi:=1836591261) (u:=36257) (v:=34166) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046092800=1836540908 :=
  positive_midpoint (a:=43045601280) (b:=43046092800) (c:=43046485901) (lo:=1836520838) (mid:=1836540908) (hi:=1836557095) (u:=20070) (v:=16187) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045847040=1836530834 :=
  positive_midpoint (a:=43045601280) (b:=43045847040) (c:=43046092800) (lo:=1836520838) (mid:=1836530834) (hi:=1836540908) (u:=9996) (v:=10074) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045724160=1836525806 :=
  positive_midpoint (a:=43045601280) (b:=43045724160) (c:=43045847040) (lo:=1836520838) (mid:=1836525806) (hi:=1836530834) (u:=4968) (v:=5028) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43045969920=1836535885 :=
  positive_midpoint (a:=43045847040) (b:=43045969920) (c:=43046092800) (lo:=1836530834) (mid:=1836535885) (hi:=1836540908) (u:=5051) (v:=5023) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046338560=1836550995 :=
  positive_midpoint (a:=43046092800) (b:=43046338560) (c:=43046485901) (lo:=1836540908) (mid:=1836550995) (hi:=1836557095) (u:=10087) (v:=6100) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046215680=1836545941 :=
  positive_midpoint (a:=43046092800) (b:=43046215680) (c:=43046338560) (lo:=1836540908) (mid:=1836545941) (hi:=1836550995) (u:=5033) (v:=5054) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046461440=1836556094 :=
  positive_midpoint (a:=43046338560) (b:=43046461440) (c:=43046485901) (lo:=1836550995) (mid:=1836556094) (hi:=1836557095) (u:=5099) (v:=1001) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046952960=1836576236 :=
  positive_midpoint (a:=43046485901) (b:=43046952960) (c:=43047321600) (lo:=1836557095) (mid:=1836576236) (hi:=1836591261) (u:=19141) (v:=15025) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046707200=1836566137 :=
  positive_midpoint (a:=43046485901) (b:=43046707200) (c:=43046952960) (lo:=1836557095) (mid:=1836566137) (hi:=1836576236) (u:=9042) (v:=10099) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046584320=1836561141 :=
  positive_midpoint (a:=43046485901) (b:=43046584320) (c:=43046707200) (lo:=1836557095) (mid:=1836561141) (hi:=1836566137) (u:=4046) (v:=4996) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43046830080=1836571122 :=
  positive_midpoint (a:=43046707200) (b:=43046830080) (c:=43046952960) (lo:=1836566137) (mid:=1836571122) (hi:=1836576236) (u:=4985) (v:=5114) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047198720=1836586211 :=
  positive_midpoint (a:=43046952960) (b:=43047198720) (c:=43047321600) (lo:=1836576236) (mid:=1836586211) (hi:=1836591261) (u:=9975) (v:=5050) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047075840=1836581219 :=
  positive_midpoint (a:=43046952960) (b:=43047075840) (c:=43047198720) (lo:=1836576236) (mid:=1836581219) (hi:=1836586211) (u:=4983) (v:=4992) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047227113=1836587392 :=
  positive_midpoint (a:=43047198720) (b:=43047227113) (c:=43047321600) (lo:=1836586211) (mid:=1836587392) (hi:=1836591261) (u:=1181) (v:=3869) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048304640=1836631511 :=
  positive_midpoint (a:=43047321600) (b:=43048304640) (c:=43049287680) (lo:=1836591261) (mid:=1836631511) (hi:=1836671704) (u:=40250) (v:=40193) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047813120=1836611465 :=
  positive_midpoint (a:=43047321600) (b:=43047813120) (c:=43048304640) (lo:=1836591261) (mid:=1836611465) (hi:=1836631511) (u:=20204) (v:=20046) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047567360=1836601366 :=
  positive_midpoint (a:=43047321600) (b:=43047567360) (c:=43047813120) (lo:=1836591261) (mid:=1836601366) (hi:=1836611465) (u:=10105) (v:=10099) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047444480=1836596332 :=
  positive_midpoint (a:=43047321600) (b:=43047444480) (c:=43047567360) (lo:=1836591261) (mid:=1836596332) (hi:=1836601366) (u:=5071) (v:=5034) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047690240=1836606410 :=
  positive_midpoint (a:=43047567360) (b:=43047690240) (c:=43047813120) (lo:=1836601366) (mid:=1836606410) (hi:=1836611465) (u:=5044) (v:=5055) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048058880=1836621539 :=
  positive_midpoint (a:=43047813120) (b:=43048058880) (c:=43048304640) (lo:=1836611465) (mid:=1836621539) (hi:=1836631511) (u:=10074) (v:=9972) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43047936000=1836616486 :=
  positive_midpoint (a:=43047813120) (b:=43047936000) (c:=43048058880) (lo:=1836611465) (mid:=1836616486) (hi:=1836621539) (u:=5021) (v:=5053) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048181760=1836626536 :=
  positive_midpoint (a:=43048058880) (b:=43048181760) (c:=43048304640) (lo:=1836621539) (mid:=1836626536) (hi:=1836631511) (u:=4997) (v:=4975) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048796160=1836651558 :=
  positive_midpoint (a:=43048304640) (b:=43048796160) (c:=43049287680) (lo:=1836631511) (mid:=1836651558) (hi:=1836671704) (u:=20047) (v:=20146) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048550400=1836641498 :=
  positive_midpoint (a:=43048304640) (b:=43048550400) (c:=43048796160) (lo:=1836631511) (mid:=1836641498) (hi:=1836651558) (u:=9987) (v:=10060) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048427520=1836636514 :=
  positive_midpoint (a:=43048304640) (b:=43048427520) (c:=43048550400) (lo:=1836631511) (mid:=1836636514) (hi:=1836641498) (u:=5003) (v:=4984) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048673280=1836646506 :=
  positive_midpoint (a:=43048550400) (b:=43048673280) (c:=43048796160) (lo:=1836641498) (mid:=1836646506) (hi:=1836651558) (u:=5008) (v:=5052) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43049041920=1836661630 :=
  positive_midpoint (a:=43048796160) (b:=43049041920) (c:=43049287680) (lo:=1836651558) (mid:=1836661630) (hi:=1836671704) (u:=10072) (v:=10074) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43048919040=1836656572 :=
  positive_midpoint (a:=43048796160) (b:=43048919040) (c:=43049041920) (lo:=1836651558) (mid:=1836656572) (hi:=1836661630) (u:=5014) (v:=5058) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43049164800=1836666721 :=
  positive_midpoint (a:=43049041920) (b:=43049164800) (c:=43049287680) (lo:=1836661630) (mid:=1836666721) (hi:=1836671704) (u:=5091) (v:=4983) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank232307FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (43046485900:ℕ).primeCounting=1836557095 := c2024 h0 h1
theorem rank232303FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (43047227112:ℕ).primeCounting=1836587392 := c2031 h0 h1
end ConfirmedCensus42809548800To43312865280
