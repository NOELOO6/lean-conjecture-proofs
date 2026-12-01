module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c2016 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276569600=596440618 :=
  positive_midpoint (a:=13273620480) (b:=13276569600) (c:=13279272960) (lo:=596314148) (mid:=596440618) (hi:=596556664) (u:=126470) (v:=116046) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274849280=596366826 :=
  positive_midpoint (a:=13273620480) (b:=13274849280) (c:=13276569600) (lo:=596314148) (mid:=596366826) (hi:=596440618) (u:=52678) (v:=73792) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274201192=596339153 :=
  positive_midpoint (a:=13273620480) (b:=13274201192) (c:=13274849280) (lo:=596314148) (mid:=596339153) (hi:=596366826) (u:=25005) (v:=27673) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273866240=596324766 :=
  positive_midpoint (a:=13273620480) (b:=13273866240) (c:=13274201192) (lo:=596314148) (mid:=596324766) (hi:=596339153) (u:=10618) (v:=14387) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273743077=596319402 :=
  positive_midpoint (a:=13273620480) (b:=13273743077) (c:=13273866240) (lo:=596314148) (mid:=596319402) (hi:=596324766) (u:=5254) (v:=5364) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273637362=596314872 :=
  positive_midpoint (a:=13273620480) (b:=13273637362) (c:=13273743077) (lo:=596314148) (mid:=596314872) (hi:=596319402) (u:=724) (v:=4530) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273743360=596319411 :=
  positive_midpoint (a:=13273743077) (b:=13273743360) (c:=13273866240) (lo:=596319402) (mid:=596319411) (hi:=596324766) (u:=9) (v:=5355) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273989750=596330053 :=
  positive_midpoint (a:=13273866240) (b:=13273989750) (c:=13274201192) (lo:=596324766) (mid:=596330053) (hi:=596339153) (u:=5287) (v:=9100) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13273989120=596330018 :=
  positive_midpoint (a:=13273866240) (b:=13273989120) (c:=13273989750) (lo:=596324766) (mid:=596330018) (hi:=596330053) (u:=5252) (v:=35) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274112000=596335262 :=
  positive_midpoint (a:=13273989750) (b:=13274112000) (c:=13274201192) (lo:=596330053) (mid:=596335262) (hi:=596339153) (u:=5209) (v:=3891) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274480640=596351139 :=
  positive_midpoint (a:=13274201192) (b:=13274480640) (c:=13274849280) (lo:=596339153) (mid:=596351139) (hi:=596366826) (u:=11986) (v:=15687) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274357760=596345817 :=
  positive_midpoint (a:=13274201192) (b:=13274357760) (c:=13274480640) (lo:=596339153) (mid:=596345817) (hi:=596351139) (u:=6664) (v:=5322) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274234880=596340587 :=
  positive_midpoint (a:=13274201192) (b:=13274234880) (c:=13274357760) (lo:=596339153) (mid:=596340587) (hi:=596345817) (u:=1434) (v:=5230) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274412641=596348196 :=
  positive_midpoint (a:=13274357760) (b:=13274412641) (c:=13274480640) (lo:=596345817) (mid:=596348196) (hi:=596351139) (u:=2379) (v:=2943) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274726400=596361630 :=
  positive_midpoint (a:=13274480640) (b:=13274726400) (c:=13274849280) (lo:=596351139) (mid:=596361630) (hi:=596366826) (u:=10491) (v:=5196) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274603520=596356375 :=
  positive_midpoint (a:=13274480640) (b:=13274603520) (c:=13274726400) (lo:=596351139) (mid:=596356375) (hi:=596361630) (u:=5236) (v:=5255) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274800314=596364777 :=
  positive_midpoint (a:=13274726400) (b:=13274800314) (c:=13274849280) (lo:=596361630) (mid:=596364777) (hi:=596366826) (u:=3147) (v:=2049) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275709440=596403775 :=
  positive_midpoint (a:=13274849280) (b:=13275709440) (c:=13276569600) (lo:=596366826) (mid:=596403775) (hi:=596440618) (u:=36949) (v:=36843) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275340800=596387853 :=
  positive_midpoint (a:=13274849280) (b:=13275340800) (c:=13275709440) (lo:=596366826) (mid:=596387853) (hi:=596403775) (u:=21027) (v:=15922) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275095040=596377273 :=
  positive_midpoint (a:=13274849280) (b:=13275095040) (c:=13275340800) (lo:=596366826) (mid:=596377273) (hi:=596387853) (u:=10447) (v:=10580) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13274972160=596372087 :=
  positive_midpoint (a:=13274849280) (b:=13274972160) (c:=13275095040) (lo:=596366826) (mid:=596372087) (hi:=596377273) (u:=5261) (v:=5186) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275217920=596382605 :=
  positive_midpoint (a:=13275095040) (b:=13275217920) (c:=13275340800) (lo:=596377273) (mid:=596382605) (hi:=596387853) (u:=5332) (v:=5248) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275586560=596398518 :=
  positive_midpoint (a:=13275340800) (b:=13275586560) (c:=13275709440) (lo:=596387853) (mid:=596398518) (hi:=596403775) (u:=10665) (v:=5257) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275463680=596393166 :=
  positive_midpoint (a:=13275340800) (b:=13275463680) (c:=13275586560) (lo:=596387853) (mid:=596393166) (hi:=596398518) (u:=5313) (v:=5352) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275681474=596402552 :=
  positive_midpoint (a:=13275586560) (b:=13275681474) (c:=13275709440) (lo:=596398518) (mid:=596402552) (hi:=596403775) (u:=4034) (v:=1223) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276174975=596423719 :=
  positive_midpoint (a:=13275709440) (b:=13276174975) (c:=13276569600) (lo:=596403775) (mid:=596423719) (hi:=596440618) (u:=19944) (v:=16899) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275955200=596414298 :=
  positive_midpoint (a:=13275709440) (b:=13275955200) (c:=13276174975) (lo:=596403775) (mid:=596414298) (hi:=596423719) (u:=10523) (v:=9421) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13275832320=596409076 :=
  positive_midpoint (a:=13275709440) (b:=13275832320) (c:=13275955200) (lo:=596403775) (mid:=596409076) (hi:=596414298) (u:=5301) (v:=5222) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276078080=596419558 :=
  positive_midpoint (a:=13275955200) (b:=13276078080) (c:=13276174975) (lo:=596414298) (mid:=596419558) (hi:=596423719) (u:=5260) (v:=4161) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276323840=596430088 :=
  positive_midpoint (a:=13276174975) (b:=13276323840) (c:=13276569600) (lo:=596423719) (mid:=596430088) (hi:=596440618) (u:=6369) (v:=10530) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276200960=596424811 :=
  positive_midpoint (a:=13276174975) (b:=13276200960) (c:=13276323840) (lo:=596423719) (mid:=596424811) (hi:=596430088) (u:=1092) (v:=5277) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276446720=596435349 :=
  positive_midpoint (a:=13276323840) (b:=13276446720) (c:=13276569600) (lo:=596430088) (mid:=596435349) (hi:=596440618) (u:=5261) (v:=5269) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277798400=596493354 :=
  positive_midpoint (a:=13276569600) (b:=13277798400) (c:=13279272960) (lo:=596440618) (mid:=596493354) (hi:=596556664) (u:=52736) (v:=63310) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277184000=596467020 :=
  positive_midpoint (a:=13276569600) (b:=13277184000) (c:=13277798400) (lo:=596440618) (mid:=596467020) (hi:=596493354) (u:=26402) (v:=26334) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276844785=596452389 :=
  positive_midpoint (a:=13276569600) (b:=13276844785) (c:=13277184000) (lo:=596440618) (mid:=596452389) (hi:=596467020) (u:=11771) (v:=14631) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276739021=596447845 :=
  positive_midpoint (a:=13276569600) (b:=13276739021) (c:=13276844785) (lo:=596440618) (mid:=596447845) (hi:=596452389) (u:=7227) (v:=4544) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276692480=596445875 :=
  positive_midpoint (a:=13276569600) (b:=13276692480) (c:=13276739021) (lo:=596440618) (mid:=596445875) (hi:=596447845) (u:=5257) (v:=1970) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276815360=596451176 :=
  positive_midpoint (a:=13276739021) (b:=13276815360) (c:=13276844785) (lo:=596447845) (mid:=596451176) (hi:=596452389) (u:=3331) (v:=1213) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276938240=596456411 :=
  positive_midpoint (a:=13276844785) (b:=13276938240) (c:=13277184000) (lo:=596452389) (mid:=596456411) (hi:=596467020) (u:=4022) (v:=10609) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13276915295=596455429 :=
  positive_midpoint (a:=13276844785) (b:=13276915295) (c:=13276938240) (lo:=596452389) (mid:=596455429) (hi:=596456411) (u:=3040) (v:=982) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277061120=596461741 :=
  positive_midpoint (a:=13276938240) (b:=13277061120) (c:=13277184000) (lo:=596456411) (mid:=596461741) (hi:=596467020) (u:=5330) (v:=5279) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277552640=596482847 :=
  positive_midpoint (a:=13277184000) (b:=13277552640) (c:=13277798400) (lo:=596467020) (mid:=596482847) (hi:=596493354) (u:=15827) (v:=10507) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277373630=596475224 :=
  positive_midpoint (a:=13277184000) (b:=13277373630) (c:=13277552640) (lo:=596467020) (mid:=596475224) (hi:=596482847) (u:=8204) (v:=7623) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277306880=596472330 :=
  positive_midpoint (a:=13277184000) (b:=13277306880) (c:=13277373630) (lo:=596467020) (mid:=596472330) (hi:=596475224) (u:=5310) (v:=2894) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277429760=596477610 :=
  positive_midpoint (a:=13277373630) (b:=13277429760) (c:=13277552640) (lo:=596475224) (mid:=596477610) (hi:=596482847) (u:=2386) (v:=5237) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277690957=596488774 :=
  positive_midpoint (a:=13277552640) (b:=13277690957) (c:=13277798400) (lo:=596482847) (mid:=596488774) (hi:=596493354) (u:=5927) (v:=4580) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277675520=596488099 :=
  positive_midpoint (a:=13277552640) (b:=13277675520) (c:=13277690957) (lo:=596482847) (mid:=596488099) (hi:=596488774) (u:=5252) (v:=675) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277761476=596491785 :=
  positive_midpoint (a:=13277690957) (b:=13277761476) (c:=13277798400) (lo:=596488774) (mid:=596491785) (hi:=596493354) (u:=3011) (v:=1569) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278535680=596525065 :=
  positive_midpoint (a:=13277798400) (b:=13278535680) (c:=13279272960) (lo:=596493354) (mid:=596525065) (hi:=596556664) (u:=31711) (v:=31599) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278044160=596503903 :=
  positive_midpoint (a:=13277798400) (b:=13278044160) (c:=13278535680) (lo:=596493354) (mid:=596503903) (hi:=596525065) (u:=10549) (v:=21162) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277921280=596498632 :=
  positive_midpoint (a:=13277798400) (b:=13277921280) (c:=13278044160) (lo:=596493354) (mid:=596498632) (hi:=596503903) (u:=5278) (v:=5271) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277867256=596496322 :=
  positive_midpoint (a:=13277798400) (b:=13277867256) (c:=13277921280) (lo:=596493354) (mid:=596496322) (hi:=596498632) (u:=2968) (v:=2310) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13277973038=596500824 :=
  positive_midpoint (a:=13277921280) (b:=13277973038) (c:=13278044160) (lo:=596498632) (mid:=596500824) (hi:=596503903) (u:=2192) (v:=3079) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278289920=596514488 :=
  positive_midpoint (a:=13278044160) (b:=13278289920) (c:=13278535680) (lo:=596503903) (mid:=596514488) (hi:=596525065) (u:=10585) (v:=10577) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278167040=596509186 :=
  positive_midpoint (a:=13278044160) (b:=13278167040) (c:=13278289920) (lo:=596503903) (mid:=596509186) (hi:=596514488) (u:=5283) (v:=5302) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278412800=596519792 :=
  positive_midpoint (a:=13278289920) (b:=13278412800) (c:=13278535680) (lo:=596514488) (mid:=596519792) (hi:=596525065) (u:=5304) (v:=5273) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278819354=596537148 :=
  positive_midpoint (a:=13278535680) (b:=13278819354) (c:=13279272960) (lo:=596525065) (mid:=596537148) (hi:=596556664) (u:=12083) (v:=19516) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278658560=596530321 :=
  positive_midpoint (a:=13278535680) (b:=13278658560) (c:=13278819354) (lo:=596525065) (mid:=596530321) (hi:=596537148) (u:=5256) (v:=6827) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278607765=596528154 :=
  positive_midpoint (a:=13278535680) (b:=13278607765) (c:=13278658560) (lo:=596525065) (mid:=596528154) (hi:=596530321) (u:=3089) (v:=2167) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278781440=596535575 :=
  positive_midpoint (a:=13278658560) (b:=13278781440) (c:=13278819354) (lo:=596530321) (mid:=596535575) (hi:=596537148) (u:=5254) (v:=1573) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279027200=596546091 :=
  positive_midpoint (a:=13278819354) (b:=13279027200) (c:=13279272960) (lo:=596537148) (mid:=596546091) (hi:=596556664) (u:=8943) (v:=10573) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13278904320=596540828 :=
  positive_midpoint (a:=13278819354) (b:=13278904320) (c:=13279027200) (lo:=596537148) (mid:=596540828) (hi:=596546091) (u:=3680) (v:=5263) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279150080=596551364 :=
  positive_midpoint (a:=13279027200) (b:=13279150080) (c:=13279272960) (lo:=596546091) (mid:=596551364) (hi:=596556664) (u:=5273) (v:=5300) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank753373FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13273637361:ℕ).primeCounting=596314872 := c1985 h0 h1
theorem rank753367FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13273743076:ℕ).primeCounting=596319402 := c1986 h0 h1
theorem rank753353FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13273989749:ℕ).primeCounting=596330053 := c1990 h0 h1
theorem rank753341FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13274201191:ℕ).primeCounting=596339153 := c1992 h0 h1
theorem rank753329FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13274412640:ℕ).primeCounting=596348196 := c1995 h0 h1
theorem rank753307FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13274800313:ℕ).primeCounting=596364777 := c1999 h0 h1
theorem rank753257FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13275681473:ℕ).primeCounting=596402552 := c2007 h0 h1
theorem rank753229FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13276174974:ℕ).primeCounting=596423719 := c2012 h0 h1
theorem rank753197FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13276739020:ℕ).primeCounting=596447845 := c2018 h0 h1
theorem rank753191FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13276844784:ℕ).primeCounting=596452389 := c2020 h0 h1
theorem rank753187FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13276915294:ℕ).primeCounting=596455429 := c2021 h0 h1
theorem rank753161FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13277373629:ℕ).primeCounting=596475224 := c2026 h0 h1
theorem rank753143FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13277690956:ℕ).primeCounting=596488774 := c2030 h0 h1
theorem rank753139FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13277761475:ℕ).primeCounting=596491785 := c2031 h0 h1
theorem rank753133FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13277867255:ℕ).primeCounting=596496322 := c2033 h0 h1
theorem rank753127FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13277973037:ℕ).primeCounting=596500824 := c2035 h0 h1
theorem rank753091FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13278607764:ℕ).primeCounting=596528154 := c2041 h0 h1
theorem rank753079FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13278819353:ℕ).primeCounting=596537148 := c2044 h0 h1
end ConfirmedCensus13113876480To13617192960
