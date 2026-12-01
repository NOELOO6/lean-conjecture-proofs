module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c2016 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797824000=661550420 :=
  positive_midpoint (a:=14795328819) (b:=14797824000) (c:=14801022455) (lo:=661443645) (mid:=661550420) (hi:=661686777) (u:=106775) (v:=136357) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796472320=661492451 :=
  positive_midpoint (a:=14795328819) (b:=14796472320) (c:=14797824000) (lo:=661443645) (mid:=661492451) (hi:=661550420) (u:=48806) (v:=57969) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795897986=661468010 :=
  positive_midpoint (a:=14795328819) (b:=14795897986) (c:=14796472320) (lo:=661443645) (mid:=661468010) (hi:=661492451) (u:=24365) (v:=24441) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795591506=661454863 :=
  positive_midpoint (a:=14795328819) (b:=14795591506) (c:=14795897986) (lo:=661443645) (mid:=661454863) (hi:=661468010) (u:=11218) (v:=13147) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795489280=661450486 :=
  positive_midpoint (a:=14795328819) (b:=14795489280) (c:=14795591506) (lo:=661443645) (mid:=661450486) (hi:=661454863) (u:=6841) (v:=4377) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795366400=661445244 :=
  positive_midpoint (a:=14795328819) (b:=14795366400) (c:=14795489280) (lo:=661443645) (mid:=661445244) (hi:=661450486) (u:=1599) (v:=5242) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795503943=661451089 :=
  positive_midpoint (a:=14795489280) (b:=14795503943) (c:=14795591506) (lo:=661450486) (mid:=661451089) (hi:=661454863) (u:=603) (v:=3774) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795735040=661460999 :=
  positive_midpoint (a:=14795591506) (b:=14795735040) (c:=14795897986) (lo:=661454863) (mid:=661460999) (hi:=661468010) (u:=6136) (v:=7011) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795612160=661455756 :=
  positive_midpoint (a:=14795591506) (b:=14795612160) (c:=14795735040) (lo:=661454863) (mid:=661455756) (hi:=661460999) (u:=893) (v:=5243) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795857920=661466299 :=
  positive_midpoint (a:=14795735040) (b:=14795857920) (c:=14795897986) (lo:=661460999) (mid:=661466299) (hi:=661468010) (u:=5300) (v:=1711) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796226560=661481958 :=
  positive_midpoint (a:=14795897986) (b:=14796226560) (c:=14796472320) (lo:=661468010) (mid:=661481958) (hi:=661492451) (u:=13948) (v:=10493) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795985554=661471738 :=
  positive_midpoint (a:=14795897986) (b:=14795985554) (c:=14796226560) (lo:=661468010) (mid:=661471738) (hi:=661481958) (u:=3728) (v:=10220) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14795980800=661471528 :=
  positive_midpoint (a:=14795897986) (b:=14795980800) (c:=14795985554) (lo:=661468010) (mid:=661471528) (hi:=661471738) (u:=3518) (v:=210) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796103680=661476706 :=
  positive_midpoint (a:=14795985554) (b:=14796103680) (c:=14796226560) (lo:=661471738) (mid:=661476706) (hi:=661481958) (u:=4968) (v:=5252) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796379622=661488515 :=
  positive_midpoint (a:=14796226560) (b:=14796379622) (c:=14796472320) (lo:=661481958) (mid:=661488515) (hi:=661492451) (u:=6557) (v:=3936) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796349440=661487263 :=
  positive_midpoint (a:=14796226560) (b:=14796349440) (c:=14796379622) (lo:=661481958) (mid:=661487263) (hi:=661488515) (u:=5305) (v:=1252) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796423409=661490375 :=
  positive_midpoint (a:=14796379622) (b:=14796423409) (c:=14796472320) (lo:=661488515) (mid:=661490375) (hi:=661492451) (u:=1860) (v:=2076) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797086720=661518822 :=
  positive_midpoint (a:=14796472320) (b:=14797086720) (c:=14797824000) (lo:=661492451) (mid:=661518822) (hi:=661550420) (u:=26371) (v:=31598) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796773712=661505346 :=
  positive_midpoint (a:=14796472320) (b:=14796773712) (c:=14797086720) (lo:=661492451) (mid:=661505346) (hi:=661518822) (u:=12895) (v:=13476) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796686135=661501602 :=
  positive_midpoint (a:=14796472320) (b:=14796686135) (c:=14796773712) (lo:=661492451) (mid:=661501602) (hi:=661505346) (u:=9151) (v:=3744) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796595200=661497701 :=
  positive_midpoint (a:=14796472320) (b:=14796595200) (c:=14796686135) (lo:=661492451) (mid:=661497701) (hi:=661501602) (u:=5250) (v:=3901) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796718080=661502940 :=
  positive_midpoint (a:=14796686135) (b:=14796718080) (c:=14796773712) (lo:=661501602) (mid:=661502940) (hi:=661505346) (u:=1338) (v:=2406) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796905080=661511010 :=
  positive_midpoint (a:=14796773712) (b:=14796905080) (c:=14797086720) (lo:=661505346) (mid:=661511010) (hi:=661518822) (u:=5664) (v:=7812) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796840960=661508307 :=
  positive_midpoint (a:=14796773712) (b:=14796840960) (c:=14796905080) (lo:=661505346) (mid:=661508307) (hi:=661511010) (u:=2961) (v:=2703) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14796963840=661513555 :=
  positive_midpoint (a:=14796905080) (b:=14796963840) (c:=14797086720) (lo:=661511010) (mid:=661513555) (hi:=661518822) (u:=2545) (v:=5267) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797455360=661534648 :=
  positive_midpoint (a:=14797086720) (b:=14797455360) (c:=14797824000) (lo:=661518822) (mid:=661534648) (hi:=661550420) (u:=15826) (v:=15772) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797332480=661529318 :=
  positive_midpoint (a:=14797086720) (b:=14797332480) (c:=14797455360) (lo:=661518822) (mid:=661529318) (hi:=661534648) (u:=10496) (v:=5330) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797209600=661524081 :=
  positive_midpoint (a:=14797086720) (b:=14797209600) (c:=14797332480) (lo:=661518822) (mid:=661524081) (hi:=661529318) (u:=5259) (v:=5237) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797342990=661529770 :=
  positive_midpoint (a:=14797332480) (b:=14797342990) (c:=14797455360) (lo:=661529318) (mid:=661529770) (hi:=661534648) (u:=452) (v:=4878) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797693336=661544926 :=
  positive_midpoint (a:=14797455360) (b:=14797693336) (c:=14797824000) (lo:=661534648) (mid:=661544926) (hi:=661550420) (u:=10278) (v:=5494) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797578240=661539942 :=
  positive_midpoint (a:=14797455360) (b:=14797578240) (c:=14797693336) (lo:=661534648) (mid:=661539942) (hi:=661544926) (u:=5294) (v:=4984) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797701120=661545255 :=
  positive_midpoint (a:=14797693336) (b:=14797701120) (c:=14797824000) (lo:=661544926) (mid:=661545255) (hi:=661550420) (u:=329) (v:=5165) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799298560=661613448 :=
  positive_midpoint (a:=14797824000) (b:=14799298560) (c:=14801022455) (lo:=661550420) (mid:=661613448) (hi:=661686777) (u:=63028) (v:=73329) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798561280=661582164 :=
  positive_midpoint (a:=14797824000) (b:=14798561280) (c:=14799298560) (lo:=661550420) (mid:=661582164) (hi:=661613448) (u:=31744) (v:=31284) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798315520=661571511 :=
  positive_midpoint (a:=14797824000) (b:=14798315520) (c:=14798561280) (lo:=661550420) (mid:=661571511) (hi:=661582164) (u:=21091) (v:=10653) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798069760=661560902 :=
  positive_midpoint (a:=14797824000) (b:=14798069760) (c:=14798315520) (lo:=661550420) (mid:=661560902) (hi:=661571511) (u:=10482) (v:=10609) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14797946880=661555655 :=
  positive_midpoint (a:=14797824000) (b:=14797946880) (c:=14798069760) (lo:=661550420) (mid:=661555655) (hi:=661560902) (u:=5235) (v:=5247) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798192640=661566206 :=
  positive_midpoint (a:=14798069760) (b:=14798192640) (c:=14798315520) (lo:=661560902) (mid:=661566206) (hi:=661571511) (u:=5304) (v:=5305) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798438400=661576825 :=
  positive_midpoint (a:=14798315520) (b:=14798438400) (c:=14798561280) (lo:=661571511) (mid:=661576825) (hi:=661582164) (u:=5314) (v:=5339) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798350280=661573011 :=
  positive_midpoint (a:=14798315520) (b:=14798350280) (c:=14798438400) (lo:=661571511) (mid:=661573011) (hi:=661576825) (u:=1500) (v:=3814) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798525475=661580633 :=
  positive_midpoint (a:=14798438400) (b:=14798525475) (c:=14798561280) (lo:=661576825) (mid:=661580633) (hi:=661582164) (u:=3808) (v:=1531) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798929920=661597913 :=
  positive_midpoint (a:=14798561280) (b:=14798929920) (c:=14799298560) (lo:=661582164) (mid:=661597913) (hi:=661613448) (u:=15749) (v:=15535) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798684160=661587361 :=
  positive_midpoint (a:=14798561280) (b:=14798684160) (c:=14798929920) (lo:=661582164) (mid:=661587361) (hi:=661597913) (u:=5197) (v:=10552) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798613074=661584306 :=
  positive_midpoint (a:=14798561280) (b:=14798613074) (c:=14798684160) (lo:=661582164) (mid:=661584306) (hi:=661587361) (u:=2142) (v:=3055) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14798807040=661592671 :=
  positive_midpoint (a:=14798684160) (b:=14798807040) (c:=14798929920) (lo:=661587361) (mid:=661592671) (hi:=661597913) (u:=5310) (v:=5242) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799175680=661608273 :=
  positive_midpoint (a:=14798929920) (b:=14799175680) (c:=14799298560) (lo:=661597913) (mid:=661608273) (hi:=661613448) (u:=10360) (v:=5175) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799052800=661603145 :=
  positive_midpoint (a:=14798929920) (b:=14799052800) (c:=14799175680) (lo:=661597913) (mid:=661603145) (hi:=661608273) (u:=5232) (v:=5128) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799182494=661608541 :=
  positive_midpoint (a:=14799175680) (b:=14799182494) (c:=14799298560) (lo:=661608273) (mid:=661608541) (hi:=661613448) (u:=268) (v:=4907) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800281600=661655245 :=
  positive_midpoint (a:=14799298560) (b:=14800281600) (c:=14801022455) (lo:=661613448) (mid:=661655245) (hi:=661686777) (u:=41797) (v:=31532) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799790080=661634378 :=
  positive_midpoint (a:=14799298560) (b:=14799790080) (c:=14800281600) (lo:=661613448) (mid:=661634378) (hi:=661655245) (u:=20930) (v:=20867) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799544320=661623890 :=
  positive_midpoint (a:=14799298560) (b:=14799544320) (c:=14799790080) (lo:=661613448) (mid:=661623890) (hi:=661634378) (u:=10442) (v:=10488) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799421440=661618666 :=
  positive_midpoint (a:=14799298560) (b:=14799421440) (c:=14799544320) (lo:=661613448) (mid:=661618666) (hi:=661623890) (u:=5218) (v:=5224) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799667200=661629170 :=
  positive_midpoint (a:=14799544320) (b:=14799667200) (c:=14799790080) (lo:=661623890) (mid:=661629170) (hi:=661634378) (u:=5280) (v:=5208) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800035840=661644881 :=
  positive_midpoint (a:=14799790080) (b:=14800035840) (c:=14800281600) (lo:=661634378) (mid:=661644881) (hi:=661655245) (u:=10503) (v:=10364) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14799912960=661639643 :=
  positive_midpoint (a:=14799790080) (b:=14799912960) (c:=14800035840) (lo:=661634378) (mid:=661639643) (hi:=661644881) (u:=5265) (v:=5238) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800158720=661650095 :=
  positive_midpoint (a:=14800035840) (b:=14800158720) (c:=14800281600) (lo:=661644881) (mid:=661650095) (hi:=661655245) (u:=5214) (v:=5150) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800715763=661673707 :=
  positive_midpoint (a:=14800281600) (b:=14800715763) (c:=14801022455) (lo:=661655245) (mid:=661673707) (hi:=661686777) (u:=18462) (v:=13070) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800527360=661665670 :=
  positive_midpoint (a:=14800281600) (b:=14800527360) (c:=14800715763) (lo:=661655245) (mid:=661665670) (hi:=661673707) (u:=10425) (v:=8037) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800404480=661660395 :=
  positive_midpoint (a:=14800281600) (b:=14800404480) (c:=14800527360) (lo:=661655245) (mid:=661660395) (hi:=661665670) (u:=5150) (v:=5275) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800650240=661670949 :=
  positive_midpoint (a:=14800527360) (b:=14800650240) (c:=14800715763) (lo:=661665670) (mid:=661670949) (hi:=661673707) (u:=5279) (v:=2758) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800896000=661681412 :=
  positive_midpoint (a:=14800715763) (b:=14800896000) (c:=14801022455) (lo:=661673707) (mid:=661681412) (hi:=661686777) (u:=7705) (v:=5365) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14800773120=661676158 :=
  positive_midpoint (a:=14800715763) (b:=14800773120) (c:=14800896000) (lo:=661673707) (mid:=661676158) (hi:=661681412) (u:=2451) (v:=5254) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801018880=661686644 :=
  positive_midpoint (a:=14800896000) (b:=14801018880) (c:=14801022455) (lo:=661681412) (mid:=661686644) (hi:=661686777) (u:=5232) (v:=133) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank675889FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14795328818:ℕ).primeCounting=661443645 := c1984 h0 h1
theorem rank675881FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14795503942:ℕ).primeCounting=661451089 := c1987 h0 h1
theorem rank675877FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14795591505:ℕ).primeCounting=661454863 := c1988 h0 h1
theorem rank675863FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14795897985:ℕ).primeCounting=661468010 := c1992 h0 h1
theorem rank675859FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14795985553:ℕ).primeCounting=661471738 := c1994 h0 h1
theorem rank675841FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14796379621:ℕ).primeCounting=661488515 := c1998 h0 h1
theorem rank675839FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14796423408:ℕ).primeCounting=661490375 := c1999 h0 h1
theorem rank675827FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14796686134:ℕ).primeCounting=661501602 := c2002 h0 h1
theorem rank675823FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14796773711:ℕ).primeCounting=661505346 := c2004 h0 h1
theorem rank675817FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14796905079:ℕ).primeCounting=661511010 := c2006 h0 h1
theorem rank675797FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14797342989:ℕ).primeCounting=661529770 := c2011 h0 h1
theorem rank675781FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14797693335:ℕ).primeCounting=661544926 := c2014 h0 h1
theorem rank675751FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14798350279:ℕ).primeCounting=661573011 := c2021 h0 h1
theorem rank675743FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14798525474:ℕ).primeCounting=661580633 := c2023 h0 h1
theorem rank675739FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14798613073:ℕ).primeCounting=661584306 := c2025 h0 h1
theorem rank675713FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14799182493:ℕ).primeCounting=661608541 := c2031 h0 h1
theorem rank675643FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14800715762:ℕ).primeCounting=661673707 := c2044 h0 h1
end ConfirmedCensus14623825920To15127142400
