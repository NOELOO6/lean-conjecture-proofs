module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c2016 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316743680=726275022 :=
  positive_midpoint (a:=16313825805) (b:=16316743680) (c:=16319523209) (lo:=726150911) (mid:=726275022) (hi:=726393376) (u:=124111) (v:=118354) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315263092=726212058 :=
  positive_midpoint (a:=16313825805) (b:=16315263092) (c:=16316743680) (lo:=726150911) (mid:=726212058) (hi:=726275022) (u:=61147) (v:=62964) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314531840=726181042 :=
  positive_midpoint (a:=16313825805) (b:=16314531840) (c:=16315263092) (lo:=726150911) (mid:=726181042) (hi:=726212058) (u:=30131) (v:=31016) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314091950=726162360 :=
  positive_midpoint (a:=16313825805) (b:=16314091950) (c:=16314531840) (lo:=726150911) (mid:=726162360) (hi:=726181042) (u:=11449) (v:=18682) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16313985491=726157725 :=
  positive_midpoint (a:=16313825805) (b:=16313985491) (c:=16314091950) (lo:=726150911) (mid:=726157725) (hi:=726162360) (u:=6814) (v:=4635) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16313917440=726154848 :=
  positive_midpoint (a:=16313825805) (b:=16313917440) (c:=16313985491) (lo:=726150911) (mid:=726154848) (hi:=726157725) (u:=3937) (v:=2877) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314040320=726160090 :=
  positive_midpoint (a:=16313985491) (b:=16314040320) (c:=16314091950) (lo:=726157725) (mid:=726160090) (hi:=726162360) (u:=2365) (v:=2270) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314286080=726170680 :=
  positive_midpoint (a:=16314091950) (b:=16314286080) (c:=16314531840) (lo:=726162360) (mid:=726170680) (hi:=726181042) (u:=8320) (v:=10362) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314163200=726165365 :=
  positive_midpoint (a:=16314091950) (b:=16314163200) (c:=16314286080) (lo:=726162360) (mid:=726165365) (hi:=726170680) (u:=3005) (v:=5315) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314408960=726175889 :=
  positive_midpoint (a:=16314286080) (b:=16314408960) (c:=16314531840) (lo:=726170680) (mid:=726175889) (hi:=726181042) (u:=5209) (v:=5153) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314900480=726196692 :=
  positive_midpoint (a:=16314531840) (b:=16314900480) (c:=16315263092) (lo:=726181042) (mid:=726196692) (hi:=726212058) (u:=15650) (v:=15366) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314654720=726186245 :=
  positive_midpoint (a:=16314531840) (b:=16314654720) (c:=16314900480) (lo:=726181042) (mid:=726186245) (hi:=726196692) (u:=5203) (v:=10447) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314624267=726184909 :=
  positive_midpoint (a:=16314531840) (b:=16314624267) (c:=16314654720) (lo:=726181042) (mid:=726184909) (hi:=726186245) (u:=3867) (v:=1336) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16314777600=726191455 :=
  positive_midpoint (a:=16314654720) (b:=16314777600) (c:=16314900480) (lo:=726186245) (mid:=726191455) (hi:=726196692) (u:=5210) (v:=5237) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315103381=726205285 :=
  positive_midpoint (a:=16314900480) (b:=16315103381) (c:=16315263092) (lo:=726196692) (mid:=726205285) (hi:=726212058) (u:=8593) (v:=6773) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315023360=726201886 :=
  positive_midpoint (a:=16314900480) (b:=16315023360) (c:=16315103381) (lo:=726196692) (mid:=726201886) (hi:=726205285) (u:=5194) (v:=3399) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315146240=726207095 :=
  positive_midpoint (a:=16315103381) (b:=16315146240) (c:=16315263092) (lo:=726205285) (mid:=726207095) (hi:=726212058) (u:=1810) (v:=4963) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316129280=726248833 :=
  positive_midpoint (a:=16315263092) (b:=16316129280) (c:=16316743680) (lo:=726212058) (mid:=726248833) (hi:=726275022) (u:=36775) (v:=26189) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315637760=726228002 :=
  positive_midpoint (a:=16315263092) (b:=16315637760) (c:=16316129280) (lo:=726212058) (mid:=726228002) (hi:=726248833) (u:=15944) (v:=20831) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315392000=726217580 :=
  positive_midpoint (a:=16315263092) (b:=16315392000) (c:=16315637760) (lo:=726212058) (mid:=726217580) (hi:=726228002) (u:=5522) (v:=10422) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315269120=726212332 :=
  positive_midpoint (a:=16315263092) (b:=16315269120) (c:=16315392000) (lo:=726212058) (mid:=726212332) (hi:=726217580) (u:=274) (v:=5248) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315514880=726222778 :=
  positive_midpoint (a:=16315392000) (b:=16315514880) (c:=16315637760) (lo:=726217580) (mid:=726222778) (hi:=726228002) (u:=5198) (v:=5224) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315883520=726238357 :=
  positive_midpoint (a:=16315637760) (b:=16315883520) (c:=16316129280) (lo:=726228002) (mid:=726238357) (hi:=726248833) (u:=10355) (v:=10476) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16315760640=726233222 :=
  positive_midpoint (a:=16315637760) (b:=16315760640) (c:=16315883520) (lo:=726228002) (mid:=726233222) (hi:=726238357) (u:=5220) (v:=5135) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316006400=726243603 :=
  positive_midpoint (a:=16315883520) (b:=16316006400) (c:=16316129280) (lo:=726238357) (mid:=726243603) (hi:=726248833) (u:=5246) (v:=5230) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316487648=726264062 :=
  positive_midpoint (a:=16316129280) (b:=16316487648) (c:=16316743680) (lo:=726248833) (mid:=726264062) (hi:=726275022) (u:=15229) (v:=10960) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316252160=726254108 :=
  positive_midpoint (a:=16316129280) (b:=16316252160) (c:=16316487648) (lo:=726248833) (mid:=726254108) (hi:=726264062) (u:=5275) (v:=9954) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316168181=726250531 :=
  positive_midpoint (a:=16316129280) (b:=16316168181) (c:=16316252160) (lo:=726248833) (mid:=726250531) (hi:=726254108) (u:=1698) (v:=3577) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316375040=726259304 :=
  positive_midpoint (a:=16316252160) (b:=16316375040) (c:=16316487648) (lo:=726254108) (mid:=726259304) (hi:=726264062) (u:=5196) (v:=4758) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316620800=726269754 :=
  positive_midpoint (a:=16316487648) (b:=16316620800) (c:=16316743680) (lo:=726264062) (mid:=726269754) (hi:=726275022) (u:=5692) (v:=5268) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316497920=726264504 :=
  positive_midpoint (a:=16316487648) (b:=16316497920) (c:=16316620800) (lo:=726264062) (mid:=726264504) (hi:=726269754) (u:=442) (v:=5250) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316700633=726273186 :=
  positive_midpoint (a:=16316620800) (b:=16316700633) (c:=16316743680) (lo:=726269754) (mid:=726273186) (hi:=726275022) (u:=3432) (v:=1836) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318095360=726332606 :=
  positive_midpoint (a:=16316743680) (b:=16318095360) (c:=16319523209) (lo:=726275022) (mid:=726332606) (hi:=726393376) (u:=57584) (v:=60770) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317446124=726304928 :=
  positive_midpoint (a:=16316743680) (b:=16317446124) (c:=16318095360) (lo:=726275022) (mid:=726304928) (hi:=726332606) (u:=29906) (v:=27678) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317126620=726291314 :=
  positive_midpoint (a:=16316743680) (b:=16317126620) (c:=16317446124) (lo:=726275022) (mid:=726291314) (hi:=726304928) (u:=16292) (v:=13614) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316989440=726285442 :=
  positive_midpoint (a:=16316743680) (b:=16316989440) (c:=16317126620) (lo:=726275022) (mid:=726285442) (hi:=726291314) (u:=10420) (v:=5872) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16316866560=726280190 :=
  positive_midpoint (a:=16316743680) (b:=16316866560) (c:=16316989440) (lo:=726275022) (mid:=726280190) (hi:=726285442) (u:=5168) (v:=5252) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317112320=726290716 :=
  positive_midpoint (a:=16316989440) (b:=16317112320) (c:=16317126620) (lo:=726285442) (mid:=726290716) (hi:=726291314) (u:=5274) (v:=598) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317286371=726298142 :=
  positive_midpoint (a:=16317126620) (b:=16317286371) (c:=16317446124) (lo:=726291314) (mid:=726298142) (hi:=726304928) (u:=6828) (v:=6786) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317235200=726295943 :=
  positive_midpoint (a:=16317126620) (b:=16317235200) (c:=16317286371) (lo:=726291314) (mid:=726295943) (hi:=726298142) (u:=4629) (v:=2199) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317358080=726301239 :=
  positive_midpoint (a:=16317286371) (b:=16317358080) (c:=16317446124) (lo:=726298142) (mid:=726301239) (hi:=726304928) (u:=3097) (v:=3689) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317849600=726322154 :=
  positive_midpoint (a:=16317446124) (b:=16317849600) (c:=16318095360) (lo:=726304928) (mid:=726322154) (hi:=726332606) (u:=17226) (v:=10452) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317603840=726311632 :=
  positive_midpoint (a:=16317446124) (b:=16317603840) (c:=16317849600) (lo:=726304928) (mid:=726311632) (hi:=726322154) (u:=6704) (v:=10522) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317480960=726306404 :=
  positive_midpoint (a:=16317446124) (b:=16317480960) (c:=16317603840) (lo:=726304928) (mid:=726306404) (hi:=726311632) (u:=1476) (v:=5228) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317726720=726316849 :=
  positive_midpoint (a:=16317603840) (b:=16317726720) (c:=16317849600) (lo:=726311632) (mid:=726316849) (hi:=726322154) (u:=5217) (v:=5305) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317972480=726327497 :=
  positive_midpoint (a:=16317849600) (b:=16317972480) (c:=16318095360) (lo:=726322154) (mid:=726327497) (hi:=726332606) (u:=5343) (v:=5109) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16317925405=726325420 :=
  positive_midpoint (a:=16317849600) (b:=16317925405) (c:=16317972480) (lo:=726322154) (mid:=726325420) (hi:=726327497) (u:=3266) (v:=2077) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318085171=726332210 :=
  positive_midpoint (a:=16317972480) (b:=16318085171) (c:=16318095360) (lo:=726327497) (mid:=726332210) (hi:=726332606) (u:=4713) (v:=396) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318709760=726358663 :=
  positive_midpoint (a:=16318095360) (b:=16318709760) (c:=16319523209) (lo:=726332606) (mid:=726358663) (hi:=726393376) (u:=26057) (v:=34713) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318341120=726343030 :=
  positive_midpoint (a:=16318095360) (b:=16318341120) (c:=16318709760) (lo:=726332606) (mid:=726343030) (hi:=726358663) (u:=10424) (v:=15633) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318244941=726338971 :=
  positive_midpoint (a:=16318095360) (b:=16318244941) (c:=16318341120) (lo:=726332606) (mid:=726338971) (hi:=726343030) (u:=6365) (v:=4059) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318218240=726337869 :=
  positive_midpoint (a:=16318095360) (b:=16318218240) (c:=16318244941) (lo:=726332606) (mid:=726337869) (hi:=726338971) (u:=5263) (v:=1102) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318298198=726341202 :=
  positive_midpoint (a:=16318244941) (b:=16318298198) (c:=16318341120) (lo:=726338971) (mid:=726341202) (hi:=726343030) (u:=2231) (v:=1828) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318586880=726353437 :=
  positive_midpoint (a:=16318341120) (b:=16318586880) (c:=16318709760) (lo:=726343030) (mid:=726353437) (hi:=726358663) (u:=10407) (v:=5226) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318464000=726348221 :=
  positive_midpoint (a:=16318341120) (b:=16318464000) (c:=16318586880) (lo:=726343030) (mid:=726348221) (hi:=726353437) (u:=5191) (v:=5216) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318617748=726354769 :=
  positive_midpoint (a:=16318586880) (b:=16318617748) (c:=16318709760) (lo:=726353437) (mid:=726354769) (hi:=726358663) (u:=1332) (v:=3894) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319078400=726374288 :=
  positive_midpoint (a:=16318709760) (b:=16319078400) (c:=16319523209) (lo:=726358663) (mid:=726374288) (hi:=726393376) (u:=15625) (v:=19088) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318832640=726363850 :=
  positive_midpoint (a:=16318709760) (b:=16318832640) (c:=16319078400) (lo:=726358663) (mid:=726363850) (hi:=726374288) (u:=5187) (v:=10438) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318777528=726361507 :=
  positive_midpoint (a:=16318709760) (b:=16318777528) (c:=16318832640) (lo:=726358663) (mid:=726361507) (hi:=726363850) (u:=2844) (v:=2343) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16318955520=726369091 :=
  positive_midpoint (a:=16318832640) (b:=16318955520) (c:=16319078400) (lo:=726363850) (mid:=726369091) (hi:=726374288) (u:=5241) (v:=5197) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319324160=726384868 :=
  positive_midpoint (a:=16319078400) (b:=16319324160) (c:=16319523209) (lo:=726374288) (mid:=726384868) (hi:=726393376) (u:=10580) (v:=8508) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319201280=726379566 :=
  positive_midpoint (a:=16319078400) (b:=16319201280) (c:=16319324160) (lo:=726374288) (mid:=726379566) (hi:=726384868) (u:=5278) (v:=5302) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319447040=726390102 :=
  positive_midpoint (a:=16319324160) (b:=16319447040) (c:=16319523209) (lo:=726384868) (mid:=726390102) (hi:=726393376) (u:=5234) (v:=3274) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank612977FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16313825804:ℕ).primeCounting=726150911 := c1984 h0 h1
theorem rank612971FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16313985490:ℕ).primeCounting=726157725 := c1986 h0 h1
theorem rank612967FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16314091949:ℕ).primeCounting=726162360 := c1988 h0 h1
theorem rank612947FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16314624266:ℕ).primeCounting=726184909 := c1993 h0 h1
theorem rank612929FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16315103380:ℕ).primeCounting=726205285 := c1998 h0 h1
theorem rank612923FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16315263091:ℕ).primeCounting=726212058 := c2000 h0 h1
theorem rank612889FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16316168180:ℕ).primeCounting=726250531 := c2009 h0 h1
theorem rank612877FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16316487647:ℕ).primeCounting=726264062 := c2012 h0 h1
theorem rank612869FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16316700632:ℕ).primeCounting=726273186 := c2015 h0 h1
theorem rank612853FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16317126619:ℕ).primeCounting=726291314 := c2020 h0 h1
theorem rank612847FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16317286370:ℕ).primeCounting=726298142 := c2022 h0 h1
theorem rank612841FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16317446123:ℕ).primeCounting=726304928 := c2024 h0 h1
theorem rank612823FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16317925404:ℕ).primeCounting=726325420 := c2029 h0 h1
theorem rank612817FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16318085170:ℕ).primeCounting=726332210 := c2031 h0 h1
theorem rank612811FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16318244940:ℕ).primeCounting=726338971 := c2034 h0 h1
theorem rank612809FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16318298197:ℕ).primeCounting=726341202 := c2035 h0 h1
theorem rank612797FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16318617747:ℕ).primeCounting=726354769 := c2039 h0 h1
theorem rank612791FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16318777527:ℕ).primeCounting=726361507 := c2041 h0 h1
end ConfirmedCensus16133775360To16637091840
