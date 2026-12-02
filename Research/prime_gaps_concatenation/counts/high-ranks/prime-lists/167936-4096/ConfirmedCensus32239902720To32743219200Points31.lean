module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Boundaries
import ConfirmedCensus32239902720To32743219200Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem c2016 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466984960=1402099795 :=
  positive_midpoint (a:=32463298560) (b:=32466984960) (c:=32470794240) (lo:=1401947739) (mid:=1402099795) (hi:=1402257462) (u:=152056) (v:=157667) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465141760=1402023956 :=
  positive_midpoint (a:=32463298560) (b:=32465141760) (c:=32466984960) (lo:=1401947739) (mid:=1402023956) (hi:=1402099795) (u:=76217) (v:=75839) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464281600=1401988266 :=
  positive_midpoint (a:=32463298560) (b:=32464281600) (c:=32465141760) (lo:=1401947739) (mid:=1401988266) (hi:=1402023956) (u:=40527) (v:=35690) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463790080=1401968060 :=
  positive_midpoint (a:=32463298560) (b:=32463790080) (c:=32464281600) (lo:=1401947739) (mid:=1401968060) (hi:=1401988266) (u:=20321) (v:=20206) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463544320=1401957953 :=
  positive_midpoint (a:=32463298560) (b:=32463544320) (c:=32463790080) (lo:=1401947739) (mid:=1401957953) (hi:=1401968060) (u:=10214) (v:=10107) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463421440=1401952878 :=
  positive_midpoint (a:=32463298560) (b:=32463421440) (c:=32463544320) (lo:=1401947739) (mid:=1401952878) (hi:=1401957953) (u:=5139) (v:=5075) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463667200=1401963039 :=
  positive_midpoint (a:=32463544320) (b:=32463667200) (c:=32463790080) (lo:=1401957953) (mid:=1401963039) (hi:=1401968060) (u:=5086) (v:=5021) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464035840=1401978224 :=
  positive_midpoint (a:=32463790080) (b:=32464035840) (c:=32464281600) (lo:=1401968060) (mid:=1401978224) (hi:=1401988266) (u:=10164) (v:=10042) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463912960=1401973137 :=
  positive_midpoint (a:=32463790080) (b:=32463912960) (c:=32464035840) (lo:=1401968060) (mid:=1401973137) (hi:=1401978224) (u:=5077) (v:=5087) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464158720=1401983245 :=
  positive_midpoint (a:=32464035840) (b:=32464158720) (c:=32464281600) (lo:=1401978224) (mid:=1401983245) (hi:=1401988266) (u:=5021) (v:=5021) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464686538=1402005040 :=
  positive_midpoint (a:=32464281600) (b:=32464686538) (c:=32465141760) (lo:=1401988266) (mid:=1402005040) (hi:=1402023956) (u:=16774) (v:=18916) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464527360=1401998395 :=
  positive_midpoint (a:=32464281600) (b:=32464527360) (c:=32464686538) (lo:=1401988266) (mid:=1401998395) (hi:=1402005040) (u:=10129) (v:=6645) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464404480=1401993345 :=
  positive_midpoint (a:=32464281600) (b:=32464404480) (c:=32464527360) (lo:=1401988266) (mid:=1401993345) (hi:=1401998395) (u:=5079) (v:=5050) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464650240=1402003547 :=
  positive_midpoint (a:=32464527360) (b:=32464650240) (c:=32464686538) (lo:=1401998395) (mid:=1402003547) (hi:=1402005040) (u:=5152) (v:=1493) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464896000=1402013740 :=
  positive_midpoint (a:=32464686538) (b:=32464896000) (c:=32465141760) (lo:=1402005040) (mid:=1402013740) (hi:=1402023956) (u:=8700) (v:=10216) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32464773120=1402008654 :=
  positive_midpoint (a:=32464686538) (b:=32464773120) (c:=32464896000) (lo:=1402005040) (mid:=1402008654) (hi:=1402013740) (u:=3614) (v:=5086) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465018880=1402018853 :=
  positive_midpoint (a:=32464896000) (b:=32465018880) (c:=32465141760) (lo:=1402013740) (mid:=1402018853) (hi:=1402023956) (u:=5113) (v:=5103) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466001920=1402059323 :=
  positive_midpoint (a:=32465141760) (b:=32466001920) (c:=32466984960) (lo:=1402023956) (mid:=1402059323) (hi:=1402099795) (u:=35367) (v:=40472) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465633280=1402044134 :=
  positive_midpoint (a:=32465141760) (b:=32465633280) (c:=32466001920) (lo:=1402023956) (mid:=1402044134) (hi:=1402059323) (u:=20178) (v:=15189) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465387520=1402034048 :=
  positive_midpoint (a:=32465141760) (b:=32465387520) (c:=32465633280) (lo:=1402023956) (mid:=1402034048) (hi:=1402044134) (u:=10092) (v:=10086) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465264640=1402029071 :=
  positive_midpoint (a:=32465141760) (b:=32465264640) (c:=32465387520) (lo:=1402023956) (mid:=1402029071) (hi:=1402034048) (u:=5115) (v:=4977) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465510400=1402039194 :=
  positive_midpoint (a:=32465387520) (b:=32465510400) (c:=32465633280) (lo:=1402034048) (mid:=1402039194) (hi:=1402044134) (u:=5146) (v:=4940) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465756160=1402049166 :=
  positive_midpoint (a:=32465633280) (b:=32465756160) (c:=32466001920) (lo:=1402044134) (mid:=1402049166) (hi:=1402059323) (u:=5032) (v:=10157) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465740528=1402048516 :=
  positive_midpoint (a:=32465633280) (b:=32465740528) (c:=32465756160) (lo:=1402044134) (mid:=1402048516) (hi:=1402049166) (u:=4382) (v:=650) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32465879040=1402054243 :=
  positive_midpoint (a:=32465756160) (b:=32465879040) (c:=32466001920) (lo:=1402049166) (mid:=1402054243) (hi:=1402059323) (u:=5077) (v:=5080) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466493440=1402079525 :=
  positive_midpoint (a:=32466001920) (b:=32466493440) (c:=32466984960) (lo:=1402059323) (mid:=1402079525) (hi:=1402099795) (u:=20202) (v:=20270) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466247680=1402069420 :=
  positive_midpoint (a:=32466001920) (b:=32466247680) (c:=32466493440) (lo:=1402059323) (mid:=1402069420) (hi:=1402079525) (u:=10097) (v:=10105) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466124800=1402064368 :=
  positive_midpoint (a:=32466001920) (b:=32466124800) (c:=32466247680) (lo:=1402059323) (mid:=1402064368) (hi:=1402069420) (u:=5045) (v:=5052) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466370560=1402074528 :=
  positive_midpoint (a:=32466247680) (b:=32466370560) (c:=32466493440) (lo:=1402069420) (mid:=1402074528) (hi:=1402079525) (u:=5108) (v:=4997) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466739200=1402089716 :=
  positive_midpoint (a:=32466493440) (b:=32466739200) (c:=32466984960) (lo:=1402079525) (mid:=1402089716) (hi:=1402099795) (u:=10191) (v:=10079) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466616320=1402084635 :=
  positive_midpoint (a:=32466493440) (b:=32466616320) (c:=32466739200) (lo:=1402079525) (mid:=1402084635) (hi:=1402089716) (u:=5110) (v:=5081) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32466862080=1402094747 :=
  positive_midpoint (a:=32466739200) (b:=32466862080) (c:=32466984960) (lo:=1402089716) (mid:=1402094747) (hi:=1402099795) (u:=5031) (v:=5048) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468828160=1402176131 :=
  positive_midpoint (a:=32466984960) (b:=32468828160) (c:=32470794240) (lo:=1402099795) (mid:=1402176131) (hi:=1402257462) (u:=76336) (v:=81331) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467845120=1402135544 :=
  positive_midpoint (a:=32466984960) (b:=32467845120) (c:=32468828160) (lo:=1402099795) (mid:=1402135544) (hi:=1402176131) (u:=35749) (v:=40587) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467353600=1402115128 :=
  positive_midpoint (a:=32466984960) (b:=32467353600) (c:=32467845120) (lo:=1402099795) (mid:=1402115128) (hi:=1402135544) (u:=15333) (v:=20416) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467216229=1402109344 :=
  positive_midpoint (a:=32466984960) (b:=32467216229) (c:=32467353600) (lo:=1402099795) (mid:=1402109344) (hi:=1402115128) (u:=9549) (v:=5784) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467107840=1402104787 :=
  positive_midpoint (a:=32466984960) (b:=32467107840) (c:=32467216229) (lo:=1402099795) (mid:=1402104787) (hi:=1402109344) (u:=4992) (v:=4557) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467230720=1402109956 :=
  positive_midpoint (a:=32467216229) (b:=32467230720) (c:=32467353600) (lo:=1402109344) (mid:=1402109956) (hi:=1402115128) (u:=612) (v:=5172) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467599360=1402125265 :=
  positive_midpoint (a:=32467353600) (b:=32467599360) (c:=32467845120) (lo:=1402115128) (mid:=1402125265) (hi:=1402135544) (u:=10137) (v:=10279) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467476480=1402120210 :=
  positive_midpoint (a:=32467353600) (b:=32467476480) (c:=32467599360) (lo:=1402115128) (mid:=1402120210) (hi:=1402125265) (u:=5082) (v:=5055) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467722240=1402130364 :=
  positive_midpoint (a:=32467599360) (b:=32467722240) (c:=32467845120) (lo:=1402125265) (mid:=1402130364) (hi:=1402135544) (u:=5099) (v:=5180) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468336640=1402155765 :=
  positive_midpoint (a:=32467845120) (b:=32468336640) (c:=32468828160) (lo:=1402135544) (mid:=1402155765) (hi:=1402176131) (u:=20221) (v:=20366) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468090880=1402145651 :=
  positive_midpoint (a:=32467845120) (b:=32468090880) (c:=32468336640) (lo:=1402135544) (mid:=1402145651) (hi:=1402155765) (u:=10107) (v:=10114) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32467968000=1402140563 :=
  positive_midpoint (a:=32467845120) (b:=32467968000) (c:=32468090880) (lo:=1402135544) (mid:=1402140563) (hi:=1402145651) (u:=5019) (v:=5088) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468213760=1402150754 :=
  positive_midpoint (a:=32468090880) (b:=32468213760) (c:=32468336640) (lo:=1402145651) (mid:=1402150754) (hi:=1402155765) (u:=5103) (v:=5011) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468582400=1402165976 :=
  positive_midpoint (a:=32468336640) (b:=32468582400) (c:=32468828160) (lo:=1402155765) (mid:=1402165976) (hi:=1402176131) (u:=10211) (v:=10155) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468459520=1402160837 :=
  positive_midpoint (a:=32468336640) (b:=32468459520) (c:=32468582400) (lo:=1402155765) (mid:=1402160837) (hi:=1402165976) (u:=5072) (v:=5139) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468705280=1402171109 :=
  positive_midpoint (a:=32468582400) (b:=32468705280) (c:=32468828160) (lo:=1402165976) (mid:=1402171109) (hi:=1402176131) (u:=5133) (v:=5022) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469811200=1402216746 :=
  positive_midpoint (a:=32468828160) (b:=32469811200) (c:=32470794240) (lo:=1402176131) (mid:=1402216746) (hi:=1402257462) (u:=40615) (v:=40716) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469319680=1402196455 :=
  positive_midpoint (a:=32468828160) (b:=32469319680) (c:=32469811200) (lo:=1402176131) (mid:=1402196455) (hi:=1402216746) (u:=20324) (v:=20291) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469073920=1402186337 :=
  positive_midpoint (a:=32468828160) (b:=32469073920) (c:=32469319680) (lo:=1402176131) (mid:=1402186337) (hi:=1402196455) (u:=10206) (v:=10118) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32468951040=1402181187 :=
  positive_midpoint (a:=32468828160) (b:=32468951040) (c:=32469073920) (lo:=1402176131) (mid:=1402181187) (hi:=1402186337) (u:=5056) (v:=5150) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469196800=1402191379 :=
  positive_midpoint (a:=32469073920) (b:=32469196800) (c:=32469319680) (lo:=1402186337) (mid:=1402191379) (hi:=1402196455) (u:=5042) (v:=5076) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469565440=1402206643 :=
  positive_midpoint (a:=32469319680) (b:=32469565440) (c:=32469811200) (lo:=1402196455) (mid:=1402206643) (hi:=1402216746) (u:=10188) (v:=10103) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469442560=1402201543 :=
  positive_midpoint (a:=32469319680) (b:=32469442560) (c:=32469565440) (lo:=1402196455) (mid:=1402201543) (hi:=1402206643) (u:=5088) (v:=5100) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469688320=1402211691 :=
  positive_midpoint (a:=32469565440) (b:=32469688320) (c:=32469811200) (lo:=1402206643) (mid:=1402211691) (hi:=1402216746) (u:=5048) (v:=5055) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470302720=1402237034 :=
  positive_midpoint (a:=32469811200) (b:=32470302720) (c:=32470794240) (lo:=1402216746) (mid:=1402237034) (hi:=1402257462) (u:=20288) (v:=20428) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470056960=1402226968 :=
  positive_midpoint (a:=32469811200) (b:=32470056960) (c:=32470302720) (lo:=1402216746) (mid:=1402226968) (hi:=1402237034) (u:=10222) (v:=10066) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32469934080=1402221869 :=
  positive_midpoint (a:=32469811200) (b:=32469934080) (c:=32470056960) (lo:=1402216746) (mid:=1402221869) (hi:=1402226968) (u:=5123) (v:=5099) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470179840=1402232027 :=
  positive_midpoint (a:=32470056960) (b:=32470179840) (c:=32470302720) (lo:=1402226968) (mid:=1402232027) (hi:=1402237034) (u:=5059) (v:=5007) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470548480=1402247181 :=
  positive_midpoint (a:=32470302720) (b:=32470548480) (c:=32470794240) (lo:=1402237034) (mid:=1402247181) (hi:=1402257462) (u:=10147) (v:=10281) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470425600=1402242164 :=
  positive_midpoint (a:=32470302720) (b:=32470425600) (c:=32470548480) (lo:=1402237034) (mid:=1402242164) (hi:=1402247181) (u:=5130) (v:=5017) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470671360=1402252315 :=
  positive_midpoint (a:=32470548480) (b:=32470671360) (c:=32470794240) (lo:=1402247181) (mid:=1402252315) (hi:=1402257462) (u:=5134) (v:=5147) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank308027FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32464686537:ℕ).primeCounting=1402005040 := c1996 h0 h1
theorem rank308017FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32465740527:ℕ).primeCounting=1402048516 := c2005 h0 h1
theorem rank308003FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32467216228:ℕ).primeCounting=1402109344 := c2018 h0 h1
end ConfirmedCensus32239902720To32743219200
