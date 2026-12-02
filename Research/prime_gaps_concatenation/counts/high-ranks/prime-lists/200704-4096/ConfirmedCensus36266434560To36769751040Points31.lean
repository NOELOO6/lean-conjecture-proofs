module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c2016 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496711680=1568184915 :=
  positive_midpoint (a:=36493025280) (b:=36496711680) (c:=36500275200) (lo:=1568033590) (mid:=1568184915) (hi:=1568331327) (u:=151325) (v:=146412) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494868480=1568109252 :=
  positive_midpoint (a:=36493025280) (b:=36494868480) (c:=36496711680) (lo:=1568033590) (mid:=1568109252) (hi:=1568184915) (u:=75662) (v:=75663) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493885440=1568069141 :=
  positive_midpoint (a:=36493025280) (b:=36493885440) (c:=36494868480) (lo:=1568033590) (mid:=1568069141) (hi:=1568109252) (u:=35551) (v:=40111) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493516800=1568053994 :=
  positive_midpoint (a:=36493025280) (b:=36493516800) (c:=36493885440) (lo:=1568033590) (mid:=1568053994) (hi:=1568069141) (u:=20404) (v:=15147) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493271040=1568043765 :=
  positive_midpoint (a:=36493025280) (b:=36493271040) (c:=36493516800) (lo:=1568033590) (mid:=1568043765) (hi:=1568053994) (u:=10175) (v:=10229) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493148160=1568038727 :=
  positive_midpoint (a:=36493025280) (b:=36493148160) (c:=36493271040) (lo:=1568033590) (mid:=1568038727) (hi:=1568043765) (u:=5137) (v:=5038) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493393920=1568048864 :=
  positive_midpoint (a:=36493271040) (b:=36493393920) (c:=36493516800) (lo:=1568043765) (mid:=1568048864) (hi:=1568053994) (u:=5099) (v:=5130) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493762560=1568064058 :=
  positive_midpoint (a:=36493516800) (b:=36493762560) (c:=36493885440) (lo:=1568053994) (mid:=1568064058) (hi:=1568069141) (u:=10064) (v:=5083) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493639680=1568059024 :=
  positive_midpoint (a:=36493516800) (b:=36493639680) (c:=36493762560) (lo:=1568053994) (mid:=1568059024) (hi:=1568064058) (u:=5030) (v:=5034) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493819772=1568066404 :=
  positive_midpoint (a:=36493762560) (b:=36493819772) (c:=36493885440) (lo:=1568064058) (mid:=1568066404) (hi:=1568069141) (u:=2346) (v:=2737) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494376960=1568089293 :=
  positive_midpoint (a:=36493885440) (b:=36494376960) (c:=36494868480) (lo:=1568069141) (mid:=1568089293) (hi:=1568109252) (u:=20152) (v:=19959) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494131200=1568079215 :=
  positive_midpoint (a:=36493885440) (b:=36494131200) (c:=36494376960) (lo:=1568069141) (mid:=1568079215) (hi:=1568089293) (u:=10074) (v:=10078) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494008320=1568074154 :=
  positive_midpoint (a:=36493885440) (b:=36494008320) (c:=36494131200) (lo:=1568069141) (mid:=1568074154) (hi:=1568079215) (u:=5013) (v:=5061) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494254080=1568084260 :=
  positive_midpoint (a:=36494131200) (b:=36494254080) (c:=36494376960) (lo:=1568079215) (mid:=1568084260) (hi:=1568089293) (u:=5045) (v:=5033) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494622720=1568099224 :=
  positive_midpoint (a:=36494376960) (b:=36494622720) (c:=36494868480) (lo:=1568089293) (mid:=1568099224) (hi:=1568109252) (u:=9931) (v:=10028) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494499840=1568094242 :=
  positive_midpoint (a:=36494376960) (b:=36494499840) (c:=36494622720) (lo:=1568089293) (mid:=1568094242) (hi:=1568099224) (u:=4949) (v:=4982) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494745600=1568104196 :=
  positive_midpoint (a:=36494622720) (b:=36494745600) (c:=36494868480) (lo:=1568099224) (mid:=1568104196) (hi:=1568109252) (u:=4972) (v:=5056) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495728640=1568144378 :=
  positive_midpoint (a:=36494868480) (b:=36495728640) (c:=36496711680) (lo:=1568109252) (mid:=1568144378) (hi:=1568184915) (u:=35126) (v:=40537) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495360000=1568129385 :=
  positive_midpoint (a:=36494868480) (b:=36495360000) (c:=36495728640) (lo:=1568109252) (mid:=1568129385) (hi:=1568144378) (u:=20133) (v:=14993) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495114240=1568119275 :=
  positive_midpoint (a:=36494868480) (b:=36495114240) (c:=36495360000) (lo:=1568109252) (mid:=1568119275) (hi:=1568129385) (u:=10023) (v:=10110) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36494991360=1568114253 :=
  positive_midpoint (a:=36494868480) (b:=36494991360) (c:=36495114240) (lo:=1568109252) (mid:=1568114253) (hi:=1568119275) (u:=5001) (v:=5022) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495237120=1568124275 :=
  positive_midpoint (a:=36495114240) (b:=36495237120) (c:=36495360000) (lo:=1568119275) (mid:=1568124275) (hi:=1568129385) (u:=5000) (v:=5110) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495482880=1568134364 :=
  positive_midpoint (a:=36495360000) (b:=36495482880) (c:=36495728640) (lo:=1568129385) (mid:=1568134364) (hi:=1568144378) (u:=4979) (v:=10014) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495418001=1568131699 :=
  positive_midpoint (a:=36495360000) (b:=36495418001) (c:=36495482880) (lo:=1568129385) (mid:=1568131699) (hi:=1568134364) (u:=2314) (v:=2665) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495605760=1568139359 :=
  positive_midpoint (a:=36495482880) (b:=36495605760) (c:=36495728640) (lo:=1568134364) (mid:=1568139359) (hi:=1568144378) (u:=4995) (v:=5019) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496220160=1568164544 :=
  positive_midpoint (a:=36495728640) (b:=36496220160) (c:=36496711680) (lo:=1568144378) (mid:=1568164544) (hi:=1568184915) (u:=20166) (v:=20371) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495974400=1568154450 :=
  positive_midpoint (a:=36495728640) (b:=36495974400) (c:=36496220160) (lo:=1568144378) (mid:=1568154450) (hi:=1568164544) (u:=10072) (v:=10094) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36495851520=1568149442 :=
  positive_midpoint (a:=36495728640) (b:=36495851520) (c:=36495974400) (lo:=1568144378) (mid:=1568149442) (hi:=1568154450) (u:=5064) (v:=5008) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496097280=1568159440 :=
  positive_midpoint (a:=36495974400) (b:=36496097280) (c:=36496220160) (lo:=1568154450) (mid:=1568159440) (hi:=1568164544) (u:=4990) (v:=5104) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496465920=1568174721 :=
  positive_midpoint (a:=36496220160) (b:=36496465920) (c:=36496711680) (lo:=1568164544) (mid:=1568174721) (hi:=1568184915) (u:=10177) (v:=10194) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496343040=1568169678 :=
  positive_midpoint (a:=36496220160) (b:=36496343040) (c:=36496465920) (lo:=1568164544) (mid:=1568169678) (hi:=1568174721) (u:=5134) (v:=5043) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496588800=1568179820 :=
  positive_midpoint (a:=36496465920) (b:=36496588800) (c:=36496711680) (lo:=1568174721) (mid:=1568179820) (hi:=1568184915) (u:=5099) (v:=5095) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498554880=1568260543 :=
  positive_midpoint (a:=36496711680) (b:=36498554880) (c:=36500275200) (lo:=1568184915) (mid:=1568260543) (hi:=1568331327) (u:=75628) (v:=70784) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497571840=1568220240 :=
  positive_midpoint (a:=36496711680) (b:=36497571840) (c:=36498554880) (lo:=1568184915) (mid:=1568220240) (hi:=1568260543) (u:=35325) (v:=40303) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497080320=1568200169 :=
  positive_midpoint (a:=36496711680) (b:=36497080320) (c:=36497571840) (lo:=1568184915) (mid:=1568200169) (hi:=1568220240) (u:=15254) (v:=20071) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496834560=1568190073 :=
  positive_midpoint (a:=36496711680) (b:=36496834560) (c:=36497080320) (lo:=1568184915) (mid:=1568190073) (hi:=1568200169) (u:=5158) (v:=10096) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496749965=1568186542 :=
  positive_midpoint (a:=36496711680) (b:=36496749965) (c:=36496834560) (lo:=1568184915) (mid:=1568186542) (hi:=1568190073) (u:=1627) (v:=3531) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36496957440=1568195093 :=
  positive_midpoint (a:=36496834560) (b:=36496957440) (c:=36497080320) (lo:=1568190073) (mid:=1568195093) (hi:=1568200169) (u:=5020) (v:=5076) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497326080=1568210207 :=
  positive_midpoint (a:=36497080320) (b:=36497326080) (c:=36497571840) (lo:=1568200169) (mid:=1568210207) (hi:=1568220240) (u:=10038) (v:=10033) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497203200=1568205183 :=
  positive_midpoint (a:=36497080320) (b:=36497203200) (c:=36497326080) (lo:=1568200169) (mid:=1568205183) (hi:=1568210207) (u:=5014) (v:=5024) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497448960=1568215229 :=
  positive_midpoint (a:=36497326080) (b:=36497448960) (c:=36497571840) (lo:=1568210207) (mid:=1568215229) (hi:=1568220240) (u:=5022) (v:=5011) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498063360=1568240411 :=
  positive_midpoint (a:=36497571840) (b:=36498063360) (c:=36498554880) (lo:=1568220240) (mid:=1568240411) (hi:=1568260543) (u:=20171) (v:=20132) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497817600=1568230384 :=
  positive_midpoint (a:=36497571840) (b:=36497817600) (c:=36498063360) (lo:=1568220240) (mid:=1568230384) (hi:=1568240411) (u:=10144) (v:=10027) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497694720=1568225280 :=
  positive_midpoint (a:=36497571840) (b:=36497694720) (c:=36497817600) (lo:=1568220240) (mid:=1568225280) (hi:=1568230384) (u:=5040) (v:=5104) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36497940480=1568235413 :=
  positive_midpoint (a:=36497817600) (b:=36497940480) (c:=36498063360) (lo:=1568230384) (mid:=1568235413) (hi:=1568240411) (u:=5029) (v:=4998) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498309120=1568250427 :=
  positive_midpoint (a:=36498063360) (b:=36498309120) (c:=36498554880) (lo:=1568240411) (mid:=1568250427) (hi:=1568260543) (u:=10016) (v:=10116) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498186240=1568245404 :=
  positive_midpoint (a:=36498063360) (b:=36498186240) (c:=36498309120) (lo:=1568240411) (mid:=1568245404) (hi:=1568250427) (u:=4993) (v:=5023) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498432000=1568255459 :=
  positive_midpoint (a:=36498309120) (b:=36498432000) (c:=36498554880) (lo:=1568250427) (mid:=1568255459) (hi:=1568260543) (u:=5032) (v:=5084) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499415040=1568295847 :=
  positive_midpoint (a:=36498554880) (b:=36499415040) (c:=36500275200) (lo:=1568260543) (mid:=1568295847) (hi:=1568331327) (u:=35304) (v:=35480) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499046400=1568280642 :=
  positive_midpoint (a:=36498554880) (b:=36499046400) (c:=36499415040) (lo:=1568260543) (mid:=1568280642) (hi:=1568295847) (u:=20099) (v:=15205) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498800640=1568270663 :=
  positive_midpoint (a:=36498554880) (b:=36498800640) (c:=36499046400) (lo:=1568260543) (mid:=1568270663) (hi:=1568280642) (u:=10120) (v:=9979) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498677760=1568265668 :=
  positive_midpoint (a:=36498554880) (b:=36498677760) (c:=36498800640) (lo:=1568260543) (mid:=1568265668) (hi:=1568270663) (u:=5125) (v:=4995) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36498923520=1568275607 :=
  positive_midpoint (a:=36498800640) (b:=36498923520) (c:=36499046400) (lo:=1568270663) (mid:=1568275607) (hi:=1568280642) (u:=4944) (v:=5035) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499169280=1568285754 :=
  positive_midpoint (a:=36499046400) (b:=36499169280) (c:=36499415040) (lo:=1568280642) (mid:=1568285754) (hi:=1568295847) (u:=5112) (v:=10093) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499147745=1568284855 :=
  positive_midpoint (a:=36499046400) (b:=36499147745) (c:=36499169280) (lo:=1568280642) (mid:=1568284855) (hi:=1568285754) (u:=4213) (v:=899) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499292160=1568290749 :=
  positive_midpoint (a:=36499169280) (b:=36499292160) (c:=36499415040) (lo:=1568285754) (mid:=1568290749) (hi:=1568295847) (u:=4995) (v:=5098) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499906560=1568316151 :=
  positive_midpoint (a:=36499415040) (b:=36499906560) (c:=36500275200) (lo:=1568295847) (mid:=1568316151) (hi:=1568331327) (u:=20304) (v:=15176) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499660800=1568305938 :=
  positive_midpoint (a:=36499415040) (b:=36499660800) (c:=36499906560) (lo:=1568295847) (mid:=1568305938) (hi:=1568316151) (u:=10091) (v:=10213) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499537920=1568300903 :=
  positive_midpoint (a:=36499415040) (b:=36499537920) (c:=36499660800) (lo:=1568295847) (mid:=1568300903) (hi:=1568305938) (u:=5056) (v:=5035) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36499783680=1568311079 :=
  positive_midpoint (a:=36499660800) (b:=36499783680) (c:=36499906560) (lo:=1568305938) (mid:=1568311079) (hi:=1568316151) (u:=5141) (v:=5072) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36500152320=1568326324 :=
  positive_midpoint (a:=36499906560) (b:=36500152320) (c:=36500275200) (lo:=1568316151) (mid:=1568326324) (hi:=1568331327) (u:=10173) (v:=5003) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36500029440=1568321280 :=
  positive_midpoint (a:=36499906560) (b:=36500029440) (c:=36500152320) (lo:=1568316151) (mid:=1568321280) (hi:=1568326324) (u:=5129) (v:=5044) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36500213527=1568328812 :=
  positive_midpoint (a:=36500152320) (b:=36500213527) (c:=36500275200) (lo:=1568326324) (mid:=1568328812) (hi:=1568331327) (u:=2488) (v:=2515) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank274019FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36493819771:ℕ).primeCounting=1568066404 := c1991 h0 h1
theorem rank274007FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36495418000:ℕ).primeCounting=1568131699 := c2005 h0 h1
theorem rank273997FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36496749964:ℕ).primeCounting=1568186542 := c2017 h0 h1
theorem rank273979FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36499147744:ℕ).primeCounting=1568284855 := c2037 h0 h1
theorem rank273971FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36500213526:ℕ).primeCounting=1568328812 := c2047 h0 h1
end ConfirmedCensus36266434560To36769751040
