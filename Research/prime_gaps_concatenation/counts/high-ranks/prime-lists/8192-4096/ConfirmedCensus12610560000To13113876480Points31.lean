module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c2016 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768277470=574615916 :=
  positive_midpoint (a:=12765880320) (b:=12768277470) (c:=12770918400) (lo:=574512974) (mid:=574615916) (hi:=574729456) (u:=102942) (v:=113540) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767109120=574565932 :=
  positive_midpoint (a:=12765880320) (b:=12767109120) (c:=12768277470) (lo:=574512974) (mid:=574565932) (hi:=574615916) (u:=52958) (v:=49984) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766371840=574534159 :=
  positive_midpoint (a:=12765880320) (b:=12766371840) (c:=12767109120) (lo:=574512974) (mid:=574534159) (hi:=574565932) (u:=21185) (v:=31773) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766125852=574523560 :=
  positive_midpoint (a:=12765880320) (b:=12766125852) (c:=12766371840) (lo:=574512974) (mid:=574523560) (hi:=574534159) (u:=10586) (v:=10599) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766003200=574518274 :=
  positive_midpoint (a:=12765880320) (b:=12766003200) (c:=12766125852) (lo:=574512974) (mid:=574518274) (hi:=574523560) (u:=5300) (v:=5286) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12765897692=574513705 :=
  positive_midpoint (a:=12765880320) (b:=12765897692) (c:=12766003200) (lo:=574512974) (mid:=574513705) (hi:=574518274) (u:=731) (v:=4569) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766028068=574519323 :=
  positive_midpoint (a:=12766003200) (b:=12766028068) (c:=12766125852) (lo:=574518274) (mid:=574519323) (hi:=574523560) (u:=1049) (v:=4237) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766223637=574527757 :=
  positive_midpoint (a:=12766125852) (b:=12766223637) (c:=12766371840) (lo:=574523560) (mid:=574527757) (hi:=574534159) (u:=4197) (v:=6402) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766126080=574523566 :=
  positive_midpoint (a:=12766125852) (b:=12766126080) (c:=12766223637) (lo:=574523560) (mid:=574523566) (hi:=574527757) (u:=6) (v:=4191) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766248960=574528847 :=
  positive_midpoint (a:=12766223637) (b:=12766248960) (c:=12766371840) (lo:=574527757) (mid:=574528847) (hi:=574534159) (u:=1090) (v:=5312) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766777781=574551656 :=
  positive_midpoint (a:=12766371840) (b:=12766777781) (c:=12767109120) (lo:=574534159) (mid:=574551656) (hi:=574565932) (u:=17497) (v:=14276) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766617600=574544751 :=
  positive_midpoint (a:=12766371840) (b:=12766617600) (c:=12766777781) (lo:=574534159) (mid:=574544751) (hi:=574551656) (u:=10592) (v:=6905) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766494720=574539483 :=
  positive_midpoint (a:=12766371840) (b:=12766494720) (c:=12766617600) (lo:=574534159) (mid:=574539483) (hi:=574544751) (u:=5324) (v:=5268) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766740480=574550053 :=
  positive_midpoint (a:=12766617600) (b:=12766740480) (c:=12766777781) (lo:=574544751) (mid:=574550053) (hi:=574551656) (u:=5302) (v:=1603) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766986240=574560661 :=
  positive_midpoint (a:=12766777781) (b:=12766986240) (c:=12767109120) (lo:=574551656) (mid:=574560661) (hi:=574565932) (u:=9005) (v:=5271) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12766863360=574555356 :=
  positive_midpoint (a:=12766777781) (b:=12766863360) (c:=12766986240) (lo:=574551656) (mid:=574555356) (hi:=574560661) (u:=3700) (v:=5305) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767005972=574561516 :=
  positive_midpoint (a:=12766986240) (b:=12767005972) (c:=12767109120) (lo:=574560661) (mid:=574561516) (hi:=574565932) (u:=855) (v:=4416) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767690593=574590754 :=
  positive_midpoint (a:=12767109120) (b:=12767690593) (c:=12768277470) (lo:=574565932) (mid:=574590754) (hi:=574615916) (u:=24822) (v:=25162) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767354880=574576436 :=
  positive_midpoint (a:=12767109120) (b:=12767354880) (c:=12767690593) (lo:=574565932) (mid:=574576436) (hi:=574590754) (u:=10504) (v:=14318) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767201570=574569884 :=
  positive_midpoint (a:=12767109120) (b:=12767201570) (c:=12767354880) (lo:=574565932) (mid:=574569884) (hi:=574576436) (u:=3952) (v:=6552) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767168970=574568477 :=
  positive_midpoint (a:=12767109120) (b:=12767168970) (c:=12767201570) (lo:=574565932) (mid:=574568477) (hi:=574569884) (u:=2545) (v:=1407) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767232000=574571202 :=
  positive_midpoint (a:=12767201570) (b:=12767232000) (c:=12767354880) (lo:=574569884) (mid:=574571202) (hi:=574576436) (u:=1318) (v:=5234) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767477760=574581638 :=
  positive_midpoint (a:=12767354880) (b:=12767477760) (c:=12767690593) (lo:=574576436) (mid:=574581638) (hi:=574590754) (u:=5202) (v:=9116) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767364574=574576840 :=
  positive_midpoint (a:=12767354880) (b:=12767364574) (c:=12767477760) (lo:=574576436) (mid:=574576840) (hi:=574581638) (u:=404) (v:=4798) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767600640=574586938 :=
  positive_midpoint (a:=12767477760) (b:=12767600640) (c:=12767690593) (lo:=574581638) (mid:=574586938) (hi:=574590754) (u:=5300) (v:=3816) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768092160=574607937 :=
  positive_midpoint (a:=12767690593) (b:=12768092160) (c:=12768277470) (lo:=574590754) (mid:=574607937) (hi:=574615916) (u:=17183) (v:=7979) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767846400=574597426 :=
  positive_midpoint (a:=12767690593) (b:=12767846400) (c:=12768092160) (lo:=574590754) (mid:=574597426) (hi:=574607937) (u:=6672) (v:=10511) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767723520=574592164 :=
  positive_midpoint (a:=12767690593) (b:=12767723520) (c:=12767846400) (lo:=574590754) (mid:=574592164) (hi:=574597426) (u:=1410) (v:=5262) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12767969280=574602696 :=
  positive_midpoint (a:=12767846400) (b:=12767969280) (c:=12768092160) (lo:=574597426) (mid:=574602696) (hi:=574607937) (u:=5270) (v:=5241) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768215040=574613233 :=
  positive_midpoint (a:=12768092160) (b:=12768215040) (c:=12768277470) (lo:=574607937) (mid:=574613233) (hi:=574615916) (u:=5296) (v:=2683) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768179654=574611698 :=
  positive_midpoint (a:=12768092160) (b:=12768179654) (c:=12768215040) (lo:=574607937) (mid:=574611698) (hi:=574613233) (u:=3761) (v:=1535) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768244865=574614512 :=
  positive_midpoint (a:=12768215040) (b:=12768244865) (c:=12768277470) (lo:=574613233) (mid:=574614512) (hi:=574615916) (u:=1279) (v:=1404) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769443840=574666003 :=
  positive_midpoint (a:=12768277470) (b:=12769443840) (c:=12770918400) (lo:=574615916) (mid:=574666003) (hi:=574729456) (u:=50087) (v:=63453) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768962229=574645267 :=
  positive_midpoint (a:=12768277470) (b:=12768962229) (c:=12769443840) (lo:=574615916) (mid:=574645267) (hi:=574666003) (u:=29351) (v:=20736) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768706560=574634318 :=
  positive_midpoint (a:=12768277470) (b:=12768706560) (c:=12768962229) (lo:=574615916) (mid:=574634318) (hi:=574645267) (u:=18402) (v:=10949) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768460800=574623770 :=
  positive_midpoint (a:=12768277470) (b:=12768460800) (c:=12768706560) (lo:=574615916) (mid:=574623770) (hi:=574634318) (u:=7854) (v:=10548) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768337920=574618540 :=
  positive_midpoint (a:=12768277470) (b:=12768337920) (c:=12768460800) (lo:=574615916) (mid:=574618540) (hi:=574623770) (u:=2624) (v:=5230) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768583680=574629113 :=
  positive_midpoint (a:=12768460800) (b:=12768583680) (c:=12768706560) (lo:=574623770) (mid:=574629113) (hi:=574634318) (u:=5343) (v:=5205) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768929619=574643914 :=
  positive_midpoint (a:=12768706560) (b:=12768929619) (c:=12768962229) (lo:=574634318) (mid:=574643914) (hi:=574645267) (u:=9596) (v:=1353) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768829440=574639560 :=
  positive_midpoint (a:=12768706560) (b:=12768829440) (c:=12768929619) (lo:=574634318) (mid:=574639560) (hi:=574643914) (u:=5242) (v:=4354) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12768952320=574644854 :=
  positive_midpoint (a:=12768929619) (b:=12768952320) (c:=12768962229) (lo:=574643914) (mid:=574644854) (hi:=574645267) (u:=940) (v:=413) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769198080=574655408 :=
  positive_midpoint (a:=12768962229) (b:=12769198080) (c:=12769443840) (lo:=574645267) (mid:=574655408) (hi:=574666003) (u:=10141) (v:=10595) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769075200=574650093 :=
  positive_midpoint (a:=12768962229) (b:=12769075200) (c:=12769198080) (lo:=574645267) (mid:=574650093) (hi:=574655408) (u:=4826) (v:=5315) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769060057=574649455 :=
  positive_midpoint (a:=12768962229) (b:=12769060057) (c:=12769075200) (lo:=574645267) (mid:=574649455) (hi:=574650093) (u:=4188) (v:=638) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769157887=574653664 :=
  positive_midpoint (a:=12769075200) (b:=12769157887) (c:=12769198080) (lo:=574650093) (mid:=574653664) (hi:=574655408) (u:=3571) (v:=1744) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769320960=574660698 :=
  positive_midpoint (a:=12769198080) (b:=12769320960) (c:=12769443840) (lo:=574655408) (mid:=574660698) (hi:=574666003) (u:=5290) (v:=5305) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769255719=574657869 :=
  positive_midpoint (a:=12769198080) (b:=12769255719) (c:=12769320960) (lo:=574655408) (mid:=574657869) (hi:=574660698) (u:=2461) (v:=2829) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769418775=574664943 :=
  positive_midpoint (a:=12769320960) (b:=12769418775) (c:=12769443840) (lo:=574660698) (mid:=574664943) (hi:=574666003) (u:=4245) (v:=1060) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770136271=574695884 :=
  positive_midpoint (a:=12769443840) (b:=12770136271) (c:=12770918400) (lo:=574666003) (mid:=574695884) (hi:=574729456) (u:=29881) (v:=33572) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769812480=574681894 :=
  positive_midpoint (a:=12769443840) (b:=12769812480) (c:=12770136271) (lo:=574666003) (mid:=574681894) (hi:=574695884) (u:=15891) (v:=13990) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769566720=574671346 :=
  positive_midpoint (a:=12769443840) (b:=12769566720) (c:=12769812480) (lo:=574666003) (mid:=574671346) (hi:=574681894) (u:=5343) (v:=10548) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769451387=574666337 :=
  positive_midpoint (a:=12769443840) (b:=12769451387) (c:=12769566720) (lo:=574666003) (mid:=574666337) (hi:=574671346) (u:=334) (v:=5009) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769689600=574676682 :=
  positive_midpoint (a:=12769566720) (b:=12769689600) (c:=12769812480) (lo:=574671346) (mid:=574676682) (hi:=574681894) (u:=5336) (v:=5212) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769940582=574687437 :=
  positive_midpoint (a:=12769812480) (b:=12769940582) (c:=12770136271) (lo:=574681894) (mid:=574687437) (hi:=574695884) (u:=5543) (v:=8447) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12769935360=574687199 :=
  positive_midpoint (a:=12769812480) (b:=12769935360) (c:=12769940582) (lo:=574681894) (mid:=574687199) (hi:=574687437) (u:=5305) (v:=238) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770058240=574692501 :=
  positive_midpoint (a:=12769940582) (b:=12770058240) (c:=12770136271) (lo:=574687437) (mid:=574692501) (hi:=574695884) (u:=5064) (v:=3383) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770549760=574713544 :=
  positive_midpoint (a:=12770136271) (b:=12770549760) (c:=12770918400) (lo:=574695884) (mid:=574713544) (hi:=574729456) (u:=17660) (v:=15912) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770304000=574703004 :=
  positive_midpoint (a:=12770136271) (b:=12770304000) (c:=12770549760) (lo:=574695884) (mid:=574703004) (hi:=574713544) (u:=7120) (v:=10540) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770181120=574697804 :=
  positive_midpoint (a:=12770136271) (b:=12770181120) (c:=12770304000) (lo:=574695884) (mid:=574697804) (hi:=574703004) (u:=1920) (v:=5200) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770426880=574708206 :=
  positive_midpoint (a:=12770304000) (b:=12770426880) (c:=12770549760) (lo:=574703004) (mid:=574708206) (hi:=574713544) (u:=5202) (v:=5338) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770690754=574719626 :=
  positive_midpoint (a:=12770549760) (b:=12770690754) (c:=12770918400) (lo:=574713544) (mid:=574719626) (hi:=574729456) (u:=6082) (v:=9830) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770672640=574718863 :=
  positive_midpoint (a:=12770549760) (b:=12770672640) (c:=12770690754) (lo:=574713544) (mid:=574718863) (hi:=574719626) (u:=5319) (v:=763) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12770795520=574724142 :=
  positive_midpoint (a:=12770690754) (b:=12770795520) (c:=12770918400) (lo:=574719626) (mid:=574724142) (hi:=574729456) (u:=4516) (v:=5314) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank783337FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12765897691:ℕ).primeCounting=574513705 := c1985 h0 h1
theorem rank783329FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12766028067:ℕ).primeCounting=574519323 := c1987 h0 h1
theorem rank783323FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12766125851:ℕ).primeCounting=574523560 := c1988 h0 h1
theorem rank783317FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12766223636:ℕ).primeCounting=574527757 := c1990 h0 h1
theorem rank783283FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12766777780:ℕ).primeCounting=574551656 := c1996 h0 h1
theorem rank783269FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12767005971:ℕ).primeCounting=574561516 := c1999 h0 h1
theorem rank783259FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12767168969:ℕ).primeCounting=574568477 := c2001 h0 h1
theorem rank783257FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12767201569:ℕ).primeCounting=574569884 := c2002 h0 h1
theorem rank783247FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12767364573:ℕ).primeCounting=574576840 := c2005 h0 h1
theorem rank783227FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12767690592:ℕ).primeCounting=574590754 := c2008 h0 h1
theorem rank783197FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12768179653:ℕ).primeCounting=574611698 := c2013 h0 h1
theorem rank783193FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12768244864:ℕ).primeCounting=574614512 := c2015 h0 h1
theorem rank783191FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12768277469:ℕ).primeCounting=574615916 := c2016 h0 h1
theorem rank783151FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12768929618:ℕ).primeCounting=574643914 := c2022 h0 h1
theorem rank783149FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12768962228:ℕ).primeCounting=574645267 := c2024 h0 h1
theorem rank783143FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769060056:ℕ).primeCounting=574649455 := c2025 h0 h1
theorem rank783137FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769157886:ℕ).primeCounting=574653664 := c2027 h0 h1
theorem rank783131FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769255718:ℕ).primeCounting=574657869 := c2029 h0 h1
theorem rank783121FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769418774:ℕ).primeCounting=574664943 := c2031 h0 h1
theorem rank783119FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769451386:ℕ).primeCounting=574666337 := c2033 h0 h1
theorem rank783089FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12769940581:ℕ).primeCounting=574687437 := c2038 h0 h1
theorem rank783077FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12770136270:ℕ).primeCounting=574695884 := c2040 h0 h1
theorem rank783043FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12770690753:ℕ).primeCounting=574719626 := c2046 h0 h1
end ConfirmedCensus12610560000To13113876480
