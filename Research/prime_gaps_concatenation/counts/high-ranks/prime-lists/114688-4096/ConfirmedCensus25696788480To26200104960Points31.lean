module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c2016 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914408960=1130148522 :=
  positive_midpoint (a:=25910968320) (b:=25914408960) (c:=25917849600) (lo:=1130004903) (mid:=1130148522) (hi:=1130292155) (u:=143619) (v:=143633) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912811520=1130081815 :=
  positive_midpoint (a:=25910968320) (b:=25912811520) (c:=25914408960) (lo:=1130004903) (mid:=1130081815) (hi:=1130148522) (u:=76912) (v:=66707) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911828480=1130040966 :=
  positive_midpoint (a:=25910968320) (b:=25911828480) (c:=25912811520) (lo:=1130004903) (mid:=1130040966) (hi:=1130081815) (u:=36063) (v:=40849) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911459840=1130025518 :=
  positive_midpoint (a:=25910968320) (b:=25911459840) (c:=25911828480) (lo:=1130004903) (mid:=1130025518) (hi:=1130040966) (u:=20615) (v:=15448) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911214080=1130015208 :=
  positive_midpoint (a:=25910968320) (b:=25911214080) (c:=25911459840) (lo:=1130004903) (mid:=1130015208) (hi:=1130025518) (u:=10305) (v:=10310) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911091200=1130010064 :=
  positive_midpoint (a:=25910968320) (b:=25911091200) (c:=25911214080) (lo:=1130004903) (mid:=1130010064) (hi:=1130015208) (u:=5161) (v:=5144) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911336960=1130020337 :=
  positive_midpoint (a:=25911214080) (b:=25911336960) (c:=25911459840) (lo:=1130015208) (mid:=1130020337) (hi:=1130025518) (u:=5129) (v:=5181) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911636139=1130032847 :=
  positive_midpoint (a:=25911459840) (b:=25911636139) (c:=25911828480) (lo:=1130025518) (mid:=1130032847) (hi:=1130040966) (u:=7329) (v:=8119) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911582720=1130030662 :=
  positive_midpoint (a:=25911459840) (b:=25911582720) (c:=25911636139) (lo:=1130025518) (mid:=1130030662) (hi:=1130032847) (u:=5144) (v:=2185) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911705600=1130035780 :=
  positive_midpoint (a:=25911636139) (b:=25911705600) (c:=25911828480) (lo:=1130032847) (mid:=1130035780) (hi:=1130040966) (u:=2933) (v:=5186) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912320000=1130061434 :=
  positive_midpoint (a:=25911828480) (b:=25912320000) (c:=25912811520) (lo:=1130040966) (mid:=1130061434) (hi:=1130081815) (u:=20468) (v:=20381) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912074240=1130051196 :=
  positive_midpoint (a:=25911828480) (b:=25912074240) (c:=25912320000) (lo:=1130040966) (mid:=1130051196) (hi:=1130061434) (u:=10230) (v:=10238) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25911951360=1130046101 :=
  positive_midpoint (a:=25911828480) (b:=25911951360) (c:=25912074240) (lo:=1130040966) (mid:=1130046101) (hi:=1130051196) (u:=5135) (v:=5095) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912197120=1130056322 :=
  positive_midpoint (a:=25912074240) (b:=25912197120) (c:=25912320000) (lo:=1130051196) (mid:=1130056322) (hi:=1130061434) (u:=5126) (v:=5112) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912565760=1130071559 :=
  positive_midpoint (a:=25912320000) (b:=25912565760) (c:=25912811520) (lo:=1130061434) (mid:=1130071559) (hi:=1130081815) (u:=10125) (v:=10256) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912442880=1130066532 :=
  positive_midpoint (a:=25912320000) (b:=25912442880) (c:=25912565760) (lo:=1130061434) (mid:=1130066532) (hi:=1130071559) (u:=5098) (v:=5027) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912688640=1130076697 :=
  positive_midpoint (a:=25912565760) (b:=25912688640) (c:=25912811520) (lo:=1130071559) (mid:=1130076697) (hi:=1130081815) (u:=5138) (v:=5118) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913548800=1130112562 :=
  positive_midpoint (a:=25912811520) (b:=25913548800) (c:=25914408960) (lo:=1130081815) (mid:=1130112562) (hi:=1130148522) (u:=30747) (v:=35960) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913180160=1130097248 :=
  positive_midpoint (a:=25912811520) (b:=25913180160) (c:=25913548800) (lo:=1130081815) (mid:=1130097248) (hi:=1130112562) (u:=15433) (v:=15314) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912979034=1130088868 :=
  positive_midpoint (a:=25912811520) (b:=25912979034) (c:=25913180160) (lo:=1130081815) (mid:=1130088868) (hi:=1130097248) (u:=7053) (v:=8380) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25912934400=1130086958 :=
  positive_midpoint (a:=25912811520) (b:=25912934400) (c:=25912979034) (lo:=1130081815) (mid:=1130086958) (hi:=1130088868) (u:=5143) (v:=1910) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913057280=1130092109 :=
  positive_midpoint (a:=25912979034) (b:=25913057280) (c:=25913180160) (lo:=1130088868) (mid:=1130092109) (hi:=1130097248) (u:=3241) (v:=5139) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913381930=1130105633 :=
  positive_midpoint (a:=25913180160) (b:=25913381930) (c:=25913548800) (lo:=1130097248) (mid:=1130105633) (hi:=1130112562) (u:=8385) (v:=6929) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913303040=1130102382 :=
  positive_midpoint (a:=25913180160) (b:=25913303040) (c:=25913381930) (lo:=1130097248) (mid:=1130102382) (hi:=1130105633) (u:=5134) (v:=3251) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913425920=1130107452 :=
  positive_midpoint (a:=25913381930) (b:=25913425920) (c:=25913548800) (lo:=1130105633) (mid:=1130107452) (hi:=1130112562) (u:=1819) (v:=5110) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913917440=1130127961 :=
  positive_midpoint (a:=25913548800) (b:=25913917440) (c:=25914408960) (lo:=1130112562) (mid:=1130127961) (hi:=1130148522) (u:=15399) (v:=20561) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913671680=1130117698 :=
  positive_midpoint (a:=25913548800) (b:=25913671680) (c:=25913917440) (lo:=1130112562) (mid:=1130117698) (hi:=1130127961) (u:=5136) (v:=10263) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913650534=1130116808 :=
  positive_midpoint (a:=25913548800) (b:=25913650534) (c:=25913671680) (lo:=1130112562) (mid:=1130116808) (hi:=1130117698) (u:=4246) (v:=890) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25913794560=1130122724 :=
  positive_midpoint (a:=25913671680) (b:=25913794560) (c:=25913917440) (lo:=1130117698) (mid:=1130122724) (hi:=1130127961) (u:=5026) (v:=5237) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914163200=1130138232 :=
  positive_midpoint (a:=25913917440) (b:=25914163200) (c:=25914408960) (lo:=1130127961) (mid:=1130138232) (hi:=1130148522) (u:=10271) (v:=10290) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914040320=1130133110 :=
  positive_midpoint (a:=25913917440) (b:=25914040320) (c:=25914163200) (lo:=1130127961) (mid:=1130133110) (hi:=1130138232) (u:=5149) (v:=5122) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914286080=1130143316 :=
  positive_midpoint (a:=25914163200) (b:=25914286080) (c:=25914408960) (lo:=1130138232) (mid:=1130143316) (hi:=1130148522) (u:=5084) (v:=5206) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916202551=1130223372 :=
  positive_midpoint (a:=25914408960) (b:=25916202551) (c:=25917849600) (lo:=1130148522) (mid:=1130223372) (hi:=1130292155) (u:=74850) (v:=68783) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915269120=1130184464 :=
  positive_midpoint (a:=25914408960) (b:=25915269120) (c:=25916202551) (lo:=1130148522) (mid:=1130184464) (hi:=1130223372) (u:=35942) (v:=38908) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914900480=1130168933 :=
  positive_midpoint (a:=25914408960) (b:=25914900480) (c:=25915269120) (lo:=1130148522) (mid:=1130168933) (hi:=1130184464) (u:=20411) (v:=15531) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914654720=1130158736 :=
  positive_midpoint (a:=25914408960) (b:=25914654720) (c:=25914900480) (lo:=1130148522) (mid:=1130158736) (hi:=1130168933) (u:=10214) (v:=10197) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914531840=1130153631 :=
  positive_midpoint (a:=25914408960) (b:=25914531840) (c:=25914654720) (lo:=1130148522) (mid:=1130153631) (hi:=1130158736) (u:=5109) (v:=5105) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914777600=1130163829 :=
  positive_midpoint (a:=25914654720) (b:=25914777600) (c:=25914900480) (lo:=1130158736) (mid:=1130163829) (hi:=1130168933) (u:=5093) (v:=5104) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915023360=1130174143 :=
  positive_midpoint (a:=25914900480) (b:=25915023360) (c:=25915269120) (lo:=1130168933) (mid:=1130174143) (hi:=1130184464) (u:=5210) (v:=10321) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25914993638=1130172859 :=
  positive_midpoint (a:=25914900480) (b:=25914993638) (c:=25915023360) (lo:=1130168933) (mid:=1130172859) (hi:=1130174143) (u:=3926) (v:=1284) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915146240=1130179321 :=
  positive_midpoint (a:=25915023360) (b:=25915146240) (c:=25915269120) (lo:=1130174143) (mid:=1130179321) (hi:=1130184464) (u:=5178) (v:=5143) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915760640=1130205010 :=
  positive_midpoint (a:=25915269120) (b:=25915760640) (c:=25916202551) (lo:=1130184464) (mid:=1130205010) (hi:=1130223372) (u:=20546) (v:=18362) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915514880=1130194718 :=
  positive_midpoint (a:=25915269120) (b:=25915514880) (c:=25915760640) (lo:=1130184464) (mid:=1130194718) (hi:=1130205010) (u:=10254) (v:=10292) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915392000=1130189564 :=
  positive_midpoint (a:=25915269120) (b:=25915392000) (c:=25915514880) (lo:=1130184464) (mid:=1130189564) (hi:=1130194718) (u:=5100) (v:=5154) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915637760=1130199814 :=
  positive_midpoint (a:=25915514880) (b:=25915637760) (c:=25915760640) (lo:=1130194718) (mid:=1130199814) (hi:=1130205010) (u:=5096) (v:=5196) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916006400=1130215230 :=
  positive_midpoint (a:=25915760640) (b:=25916006400) (c:=25916202551) (lo:=1130205010) (mid:=1130215230) (hi:=1130223372) (u:=10220) (v:=8142) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25915883520=1130210127 :=
  positive_midpoint (a:=25915760640) (b:=25915883520) (c:=25916006400) (lo:=1130205010) (mid:=1130210127) (hi:=1130215230) (u:=5117) (v:=5103) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916129280=1130220352 :=
  positive_midpoint (a:=25916006400) (b:=25916129280) (c:=25916202551) (lo:=1130215230) (mid:=1130220352) (hi:=1130223372) (u:=5122) (v:=3020) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917112320=1130261396 :=
  positive_midpoint (a:=25916202551) (b:=25917112320) (c:=25917849600) (lo:=1130223372) (mid:=1130261396) (hi:=1130292155) (u:=38024) (v:=30759) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916620800=1130240875 :=
  positive_midpoint (a:=25916202551) (b:=25916620800) (c:=25917112320) (lo:=1130223372) (mid:=1130240875) (hi:=1130261396) (u:=17503) (v:=20521) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916375040=1130230500 :=
  positive_midpoint (a:=25916202551) (b:=25916375040) (c:=25916620800) (lo:=1130223372) (mid:=1130230500) (hi:=1130240875) (u:=7128) (v:=10375) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916252160=1130225419 :=
  positive_midpoint (a:=25916202551) (b:=25916252160) (c:=25916375040) (lo:=1130223372) (mid:=1130225419) (hi:=1130230500) (u:=2047) (v:=5081) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916497920=1130235752 :=
  positive_midpoint (a:=25916375040) (b:=25916497920) (c:=25916620800) (lo:=1130230500) (mid:=1130235752) (hi:=1130240875) (u:=5252) (v:=5123) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916866560=1130251104 :=
  positive_midpoint (a:=25916620800) (b:=25916866560) (c:=25917112320) (lo:=1130240875) (mid:=1130251104) (hi:=1130261396) (u:=10229) (v:=10292) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916743680=1130246026 :=
  positive_midpoint (a:=25916620800) (b:=25916743680) (c:=25916866560) (lo:=1130240875) (mid:=1130246026) (hi:=1130251104) (u:=5151) (v:=5078) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25916989440=1130256241 :=
  positive_midpoint (a:=25916866560) (b:=25916989440) (c:=25917112320) (lo:=1130251104) (mid:=1130256241) (hi:=1130261396) (u:=5137) (v:=5155) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917480960=1130276670 :=
  positive_midpoint (a:=25917112320) (b:=25917480960) (c:=25917849600) (lo:=1130261396) (mid:=1130276670) (hi:=1130292155) (u:=15274) (v:=15485) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917277235=1130268282 :=
  positive_midpoint (a:=25917112320) (b:=25917277235) (c:=25917480960) (lo:=1130261396) (mid:=1130268282) (hi:=1130276670) (u:=6886) (v:=8388) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917235200=1130266542 :=
  positive_midpoint (a:=25917112320) (b:=25917235200) (c:=25917277235) (lo:=1130261396) (mid:=1130266542) (hi:=1130268282) (u:=5146) (v:=1740) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917358080=1130271602 :=
  positive_midpoint (a:=25917277235) (b:=25917358080) (c:=25917480960) (lo:=1130268282) (mid:=1130271602) (hi:=1130276670) (u:=3320) (v:=5068) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917680264=1130285105 :=
  positive_midpoint (a:=25917480960) (b:=25917680264) (c:=25917849600) (lo:=1130276670) (mid:=1130285105) (hi:=1130292155) (u:=8435) (v:=7050) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917603840=1130281868 :=
  positive_midpoint (a:=25917480960) (b:=25917603840) (c:=25917680264) (lo:=1130276670) (mid:=1130281868) (hi:=1130285105) (u:=5198) (v:=3237) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917726720=1130287021 :=
  positive_midpoint (a:=25917680264) (b:=25917726720) (c:=25917849600) (lo:=1130285105) (mid:=1130287021) (hi:=1130292155) (u:=1916) (v:=5134) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank385927FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25911636138:ℕ).primeCounting=1130032847 := c1990 h0 h1
theorem rank385907FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25912979033:ℕ).primeCounting=1130088868 := c2002 h0 h1
theorem rank385901FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25913381929:ℕ).primeCounting=1130105633 := c2006 h0 h1
theorem rank385897FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25913650533:ℕ).primeCounting=1130116808 := c2009 h0 h1
theorem rank385877FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25914993637:ℕ).primeCounting=1130172859 := c2021 h0 h1
theorem rank385859FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25916202550:ℕ).primeCounting=1130223372 := c2032 h0 h1
theorem rank385843FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25917277234:ℕ).primeCounting=1130268282 := c2042 h0 h1
theorem rank385837FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25917680263:ℕ).primeCounting=1130285105 := c2046 h0 h1
end ConfirmedCensus25696788480To26200104960
