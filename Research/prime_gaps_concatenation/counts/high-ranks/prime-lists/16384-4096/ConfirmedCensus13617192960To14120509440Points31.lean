module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c2016 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784566524=618217292 :=
  positive_midpoint (a:=13781729280) (b:=13784566524) (c:=13786999136) (lo:=618095937) (mid:=618217292) (hi:=618321490) (u:=121355) (v:=104198) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783080960=618153808 :=
  positive_midpoint (a:=13781729280) (b:=13783080960) (c:=13784566524) (lo:=618095937) (mid:=618153808) (hi:=618217292) (u:=57871) (v:=63484) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782343680=618122212 :=
  positive_midpoint (a:=13781729280) (b:=13782343680) (c:=13783080960) (lo:=618095937) (mid:=618122212) (hi:=618153808) (u:=26275) (v:=31596) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13781975040=618106503 :=
  positive_midpoint (a:=13781729280) (b:=13781975040) (c:=13782343680) (lo:=618095937) (mid:=618106503) (hi:=618122212) (u:=10566) (v:=15709) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13781852160=618101184 :=
  positive_midpoint (a:=13781729280) (b:=13781852160) (c:=13781975040) (lo:=618095937) (mid:=618101184) (hi:=618106503) (u:=5247) (v:=5319) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13781754886=618097038 :=
  positive_midpoint (a:=13781729280) (b:=13781754886) (c:=13781852160) (lo:=618095937) (mid:=618097038) (hi:=618101184) (u:=1101) (v:=4146) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13781944826=618105196 :=
  positive_midpoint (a:=13781852160) (b:=13781944826) (c:=13781975040) (lo:=618101184) (mid:=618105196) (hi:=618106503) (u:=4012) (v:=1307) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782097920=618111794 :=
  positive_midpoint (a:=13781975040) (b:=13782097920) (c:=13782343680) (lo:=618106503) (mid:=618111794) (hi:=618122212) (u:=5291) (v:=10418) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782096781=618111742 :=
  positive_midpoint (a:=13781975040) (b:=13782096781) (c:=13782097920) (lo:=618106503) (mid:=618111742) (hi:=618111794) (u:=5239) (v:=52) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782220800=618116980 :=
  positive_midpoint (a:=13782097920) (b:=13782220800) (c:=13782343680) (lo:=618111794) (mid:=618116980) (hi:=618122212) (u:=5186) (v:=5232) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782835200=618143140 :=
  positive_midpoint (a:=13782343680) (b:=13782835200) (c:=13783080960) (lo:=618122212) (mid:=618143140) (hi:=618153808) (u:=20928) (v:=10668) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782589440=618132639 :=
  positive_midpoint (a:=13782343680) (b:=13782589440) (c:=13782835200) (lo:=618122212) (mid:=618132639) (hi:=618143140) (u:=10427) (v:=10501) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782466560=618127414 :=
  positive_midpoint (a:=13782343680) (b:=13782466560) (c:=13782589440) (lo:=618122212) (mid:=618127414) (hi:=618132639) (u:=5202) (v:=5225) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782712320=618137852 :=
  positive_midpoint (a:=13782589440) (b:=13782712320) (c:=13782835200) (lo:=618132639) (mid:=618137852) (hi:=618143140) (u:=5213) (v:=5288) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782958080=618148544 :=
  positive_midpoint (a:=13782835200) (b:=13782958080) (c:=13783080960) (lo:=618143140) (mid:=618148544) (hi:=618153808) (u:=5404) (v:=5264) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13782894601=618145780 :=
  positive_midpoint (a:=13782835200) (b:=13782894601) (c:=13782958080) (lo:=618143140) (mid:=618145780) (hi:=618148544) (u:=2640) (v:=2764) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783008583=618150695 :=
  positive_midpoint (a:=13782958080) (b:=13783008583) (c:=13783080960) (lo:=618148544) (mid:=618150695) (hi:=618153808) (u:=2151) (v:=3113) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783818240=618185494 :=
  positive_midpoint (a:=13783080960) (b:=13783818240) (c:=13784566524) (lo:=618153808) (mid:=618185494) (hi:=618217292) (u:=31686) (v:=31798) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783449600=618169571 :=
  positive_midpoint (a:=13783080960) (b:=13783449600) (c:=13783818240) (lo:=618153808) (mid:=618169571) (hi:=618185494) (u:=15763) (v:=15923) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783236553=618160448 :=
  positive_midpoint (a:=13783080960) (b:=13783236553) (c:=13783449600) (lo:=618153808) (mid:=618160448) (hi:=618169571) (u:=6640) (v:=9123) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783203840=618159084 :=
  positive_midpoint (a:=13783080960) (b:=13783203840) (c:=13783236553) (lo:=618153808) (mid:=618159084) (hi:=618160448) (u:=5276) (v:=1364) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783326720=618164250 :=
  positive_midpoint (a:=13783236553) (b:=13783326720) (c:=13783449600) (lo:=618160448) (mid:=618164250) (hi:=618169571) (u:=3802) (v:=5321) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783572480=618174810 :=
  positive_midpoint (a:=13783449600) (b:=13783572480) (c:=13783818240) (lo:=618169571) (mid:=618174810) (hi:=618185494) (u:=5239) (v:=10684) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783464529=618170197 :=
  positive_midpoint (a:=13783449600) (b:=13783464529) (c:=13783572480) (lo:=618169571) (mid:=618170197) (hi:=618174810) (u:=626) (v:=4613) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783695360=618180096 :=
  positive_midpoint (a:=13783572480) (b:=13783695360) (c:=13783818240) (lo:=618174810) (mid:=618180096) (hi:=618185494) (u:=5286) (v:=5398) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784186880=618200990 :=
  positive_midpoint (a:=13783818240) (b:=13784186880) (c:=13784566524) (lo:=618185494) (mid:=618200990) (hi:=618217292) (u:=15496) (v:=16302) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783996505=618193006 :=
  positive_midpoint (a:=13783818240) (b:=13783996505) (c:=13784186880) (lo:=618185494) (mid:=618193006) (hi:=618200990) (u:=7512) (v:=7984) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13783941120=618190640 :=
  positive_midpoint (a:=13783818240) (b:=13783941120) (c:=13783996505) (lo:=618185494) (mid:=618190640) (hi:=618193006) (u:=5146) (v:=2366) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784064000=618195885 :=
  positive_midpoint (a:=13783996505) (b:=13784064000) (c:=13784186880) (lo:=618193006) (mid:=618195885) (hi:=618200990) (u:=2879) (v:=5105) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784432640=618211560 :=
  positive_midpoint (a:=13784186880) (b:=13784432640) (c:=13784566524) (lo:=618200990) (mid:=618211560) (hi:=618217292) (u:=10570) (v:=5732) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784309760=618206255 :=
  positive_midpoint (a:=13784186880) (b:=13784309760) (c:=13784432640) (lo:=618200990) (mid:=618206255) (hi:=618211560) (u:=5265) (v:=5305) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784555520=618216834 :=
  positive_midpoint (a:=13784432640) (b:=13784555520) (c:=13784566524) (lo:=618211560) (mid:=618216834) (hi:=618217292) (u:=5274) (v:=458) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785858742=618272589 :=
  positive_midpoint (a:=13784566524) (b:=13785858742) (c:=13786999136) (lo:=618217292) (mid:=618272589) (hi:=618321490) (u:=55297) (v:=48901) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785169920=618243173 :=
  positive_midpoint (a:=13784566524) (b:=13785169920) (c:=13785858742) (lo:=618217292) (mid:=618243173) (hi:=618272589) (u:=25881) (v:=29416) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784801280=618227351 :=
  positive_midpoint (a:=13784566524) (b:=13784801280) (c:=13785169920) (lo:=618217292) (mid:=618227351) (hi:=618243173) (u:=10059) (v:=15822) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784678400=618222079 :=
  positive_midpoint (a:=13784566524) (b:=13784678400) (c:=13784801280) (lo:=618217292) (mid:=618222079) (hi:=618227351) (u:=4787) (v:=5272) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784604527=618218895 :=
  positive_midpoint (a:=13784566524) (b:=13784604527) (c:=13784678400) (lo:=618217292) (mid:=618218895) (hi:=618222079) (u:=1603) (v:=3184) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784794545=618227066 :=
  positive_midpoint (a:=13784678400) (b:=13784794545) (c:=13784801280) (lo:=618222079) (mid:=618227066) (hi:=618227351) (u:=4987) (v:=285) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785047040=618237951 :=
  positive_midpoint (a:=13784801280) (b:=13785047040) (c:=13785169920) (lo:=618227351) (mid:=618237951) (hi:=618243173) (u:=10600) (v:=5222) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13784924160=618232626 :=
  positive_midpoint (a:=13784801280) (b:=13784924160) (c:=13785047040) (lo:=618227351) (mid:=618232626) (hi:=618237951) (u:=5275) (v:=5325) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785060579=618238546 :=
  positive_midpoint (a:=13785047040) (b:=13785060579) (c:=13785169920) (lo:=618237951) (mid:=618238546) (hi:=618243173) (u:=595) (v:=4627) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785538560=618258926 :=
  positive_midpoint (a:=13785169920) (b:=13785538560) (c:=13785858742) (lo:=618243173) (mid:=618258926) (hi:=618272589) (u:=15753) (v:=13663) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785415680=618253695 :=
  positive_midpoint (a:=13785169920) (b:=13785415680) (c:=13785538560) (lo:=618243173) (mid:=618253695) (hi:=618258926) (u:=10522) (v:=5231) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785292800=618248427 :=
  positive_midpoint (a:=13785169920) (b:=13785292800) (c:=13785415680) (lo:=618243173) (mid:=618248427) (hi:=618253695) (u:=5254) (v:=5268) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785516661=618257981 :=
  positive_midpoint (a:=13785415680) (b:=13785516661) (c:=13785538560) (lo:=618253695) (mid:=618257981) (hi:=618258926) (u:=4286) (v:=945) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785661440=618264155 :=
  positive_midpoint (a:=13785538560) (b:=13785661440) (c:=13785858742) (lo:=618258926) (mid:=618264155) (hi:=618272589) (u:=5229) (v:=8434) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785630686=618262836 :=
  positive_midpoint (a:=13785538560) (b:=13785630686) (c:=13785661440) (lo:=618258926) (mid:=618262836) (hi:=618264155) (u:=3910) (v:=1319) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785784320=618269452 :=
  positive_midpoint (a:=13785661440) (b:=13785784320) (c:=13785858742) (lo:=618264155) (mid:=618269452) (hi:=618272589) (u:=5297) (v:=3137) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786398720=618295874 :=
  positive_midpoint (a:=13785858742) (b:=13786398720) (c:=13786999136) (lo:=618272589) (mid:=618295874) (hi:=618321490) (u:=23285) (v:=25616) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786152960=618285237 :=
  positive_midpoint (a:=13785858742) (b:=13786152960) (c:=13786398720) (lo:=618272589) (mid:=618285237) (hi:=618295874) (u:=12648) (v:=10637) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786030080=618279992 :=
  positive_midpoint (a:=13785858742) (b:=13786030080) (c:=13786152960) (lo:=618272589) (mid:=618279992) (hi:=618285237) (u:=7403) (v:=5245) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13785907200=618274685 :=
  positive_midpoint (a:=13785858742) (b:=13785907200) (c:=13786030080) (lo:=618272589) (mid:=618274685) (hi:=618279992) (u:=2096) (v:=5307) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786048795=618280783 :=
  positive_midpoint (a:=13786030080) (b:=13786048795) (c:=13786152960) (lo:=618279992) (mid:=618280783) (hi:=618285237) (u:=791) (v:=4454) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786276865=618290620 :=
  positive_midpoint (a:=13786152960) (b:=13786276865) (c:=13786398720) (lo:=618285237) (mid:=618290620) (hi:=618295874) (u:=5383) (v:=5254) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786275840=618290561 :=
  positive_midpoint (a:=13786152960) (b:=13786275840) (c:=13786276865) (lo:=618285237) (mid:=618290561) (hi:=618290620) (u:=5324) (v:=59) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786314877=618292253 :=
  positive_midpoint (a:=13786276865) (b:=13786314877) (c:=13786398720) (lo:=618290620) (mid:=618292253) (hi:=618295874) (u:=1633) (v:=3621) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786767360=618311511 :=
  positive_midpoint (a:=13786398720) (b:=13786767360) (c:=13786999136) (lo:=618295874) (mid:=618311511) (hi:=618321490) (u:=15637) (v:=9979) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786618984=618305242 :=
  positive_midpoint (a:=13786398720) (b:=13786618984) (c:=13786767360) (lo:=618295874) (mid:=618305242) (hi:=618311511) (u:=9368) (v:=6269) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786521600=618301091 :=
  positive_midpoint (a:=13786398720) (b:=13786521600) (c:=13786618984) (lo:=618295874) (mid:=618301091) (hi:=618305242) (u:=5217) (v:=4151) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786644480=618306330 :=
  positive_midpoint (a:=13786618984) (b:=13786644480) (c:=13786767360) (lo:=618305242) (mid:=618306330) (hi:=618311511) (u:=1088) (v:=5181) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786890240=618316884 :=
  positive_midpoint (a:=13786767360) (b:=13786890240) (c:=13786999136) (lo:=618311511) (mid:=618316884) (hi:=618321490) (u:=5373) (v:=4606) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786885088=618316654 :=
  positive_midpoint (a:=13786767360) (b:=13786885088) (c:=13786890240) (lo:=618311511) (mid:=618316654) (hi:=618316884) (u:=5143) (v:=230) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13786961120=618319892 :=
  positive_midpoint (a:=13786890240) (b:=13786961120) (c:=13786999136) (lo:=618316884) (mid:=618319892) (hi:=618321490) (u:=3008) (v:=1598) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank725597FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13781754885:ℕ).primeCounting=618097038 := c1985 h0 h1
theorem rank725587FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13781944825:ℕ).primeCounting=618105196 := c1987 h0 h1
theorem rank725579FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13782096780:ℕ).primeCounting=618111742 := c1989 h0 h1
theorem rank725537FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13782894600:ℕ).primeCounting=618145780 := c1997 h0 h1
theorem rank725531FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13783008582:ℕ).primeCounting=618150695 := c1999 h0 h1
theorem rank725519FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13783236552:ℕ).primeCounting=618160448 := c2002 h0 h1
theorem rank725507FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13783464528:ℕ).primeCounting=618170197 := c2005 h0 h1
theorem rank725479FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13783996504:ℕ).primeCounting=618193006 := c2010 h0 h1
theorem rank725449FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13784566523:ℕ).primeCounting=618217292 := c2016 h0 h1
theorem rank725447FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13784604526:ℕ).primeCounting=618218895 := c2017 h0 h1
theorem rank725437FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13784794544:ℕ).primeCounting=618227066 := c2019 h0 h1
theorem rank725423FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13785060578:ℕ).primeCounting=618238546 := c2023 h0 h1
theorem rank725399FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13785516660:ℕ).primeCounting=618257981 := c2027 h0 h1
theorem rank725393FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13785630685:ℕ).primeCounting=618262836 := c2029 h0 h1
theorem rank725381FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13785858741:ℕ).primeCounting=618272589 := c2032 h0 h1
theorem rank725371FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786048794:ℕ).primeCounting=618280783 := c2035 h0 h1
theorem rank725359FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786276864:ℕ).primeCounting=618290620 := c2038 h0 h1
theorem rank725357FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786314876:ℕ).primeCounting=618292253 := c2039 h0 h1
theorem rank725341FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786618983:ℕ).primeCounting=618305242 := c2042 h0 h1
theorem rank725327FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786885087:ℕ).primeCounting=618316654 := c2045 h0 h1
theorem rank725323FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13786961119:ℕ).primeCounting=618319892 := c2047 h0 h1
end ConfirmedCensus13617192960To14120509440
