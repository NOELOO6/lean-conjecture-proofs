module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20663623680To21166940160Boundaries
import ConfirmedCensus20663623680To21166940160Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20663623680To21166940160
theorem c2016 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866498560=918707144 :=
  positive_midpoint (a:=20863367891) (b:=20866498560) (c:=20869693440) (lo:=918575430) (mid:=918707144) (hi:=918841589) (u:=131714) (v:=134445) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865024000=918645289 :=
  positive_midpoint (a:=20863367891) (b:=20865024000) (c:=20866498560) (lo:=918575430) (mid:=918645289) (hi:=918707144) (u:=69859) (v:=61855) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864163840=918608901 :=
  positive_midpoint (a:=20863367891) (b:=20864163840) (c:=20865024000) (lo:=918575430) (mid:=918608901) (hi:=918645289) (u:=33471) (v:=36388) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863795200=918593341 :=
  positive_midpoint (a:=20863367891) (b:=20863795200) (c:=20864163840) (lo:=918575430) (mid:=918593341) (hi:=918608901) (u:=17911) (v:=15560) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863549440=918583018 :=
  positive_midpoint (a:=20863367891) (b:=20863549440) (c:=20863795200) (lo:=918575430) (mid:=918583018) (hi:=918593341) (u:=7588) (v:=10323) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863426560=918577894 :=
  positive_midpoint (a:=20863367891) (b:=20863426560) (c:=20863549440) (lo:=918575430) (mid:=918577894) (hi:=918583018) (u:=2464) (v:=5124) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863672320=918588197 :=
  positive_midpoint (a:=20863549440) (b:=20863672320) (c:=20863795200) (lo:=918583018) (mid:=918588197) (hi:=918593341) (u:=5179) (v:=5144) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863918080=918598550 :=
  positive_midpoint (a:=20863795200) (b:=20863918080) (c:=20864163840) (lo:=918593341) (mid:=918598550) (hi:=918608901) (u:=5209) (v:=10351) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20863803180=918593656 :=
  positive_midpoint (a:=20863795200) (b:=20863803180) (c:=20863918080) (lo:=918593341) (mid:=918593656) (hi:=918598550) (u:=315) (v:=4894) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864040960=918603721 :=
  positive_midpoint (a:=20863918080) (b:=20864040960) (c:=20864163840) (lo:=918598550) (mid:=918603721) (hi:=918608901) (u:=5171) (v:=5180) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864532480=918624507 :=
  positive_midpoint (a:=20864163840) (b:=20864532480) (c:=20865024000) (lo:=918608901) (mid:=918624507) (hi:=918645289) (u:=15606) (v:=20782) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864325551=918615773 :=
  positive_midpoint (a:=20864163840) (b:=20864325551) (c:=20864532480) (lo:=918608901) (mid:=918615773) (hi:=918624507) (u:=6872) (v:=8734) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864286720=918614106 :=
  positive_midpoint (a:=20864163840) (b:=20864286720) (c:=20864325551) (lo:=918608901) (mid:=918614106) (hi:=918615773) (u:=5205) (v:=1667) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864409600=918619369 :=
  positive_midpoint (a:=20864325551) (b:=20864409600) (c:=20864532480) (lo:=918615773) (mid:=918619369) (hi:=918624507) (u:=3596) (v:=5138) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864778240=918634918 :=
  positive_midpoint (a:=20864532480) (b:=20864778240) (c:=20865024000) (lo:=918624507) (mid:=918634918) (hi:=918645289) (u:=10411) (v:=10371) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864655360=918629698 :=
  positive_midpoint (a:=20864532480) (b:=20864655360) (c:=20864778240) (lo:=918624507) (mid:=918629698) (hi:=918634918) (u:=5191) (v:=5220) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20864901120=918640064 :=
  positive_midpoint (a:=20864778240) (b:=20864901120) (c:=20865024000) (lo:=918634918) (mid:=918640064) (hi:=918645289) (u:=5146) (v:=5225) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865761280=918676378 :=
  positive_midpoint (a:=20865024000) (b:=20865761280) (c:=20866498560) (lo:=918645289) (mid:=918676378) (hi:=918707144) (u:=31089) (v:=30766) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865370371=918659948 :=
  positive_midpoint (a:=20865024000) (b:=20865370371) (c:=20865761280) (lo:=918645289) (mid:=918659948) (hi:=918676378) (u:=14659) (v:=16430) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865196227=918652489 :=
  positive_midpoint (a:=20865024000) (b:=20865196227) (c:=20865370371) (lo:=918645289) (mid:=918652489) (hi:=918659948) (u:=7200) (v:=7459) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865146880=918650458 :=
  positive_midpoint (a:=20865024000) (b:=20865146880) (c:=20865196227) (lo:=918645289) (mid:=918650458) (hi:=918652489) (u:=5169) (v:=2031) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865269760=918655607 :=
  positive_midpoint (a:=20865196227) (b:=20865269760) (c:=20865370371) (lo:=918652489) (mid:=918655607) (hi:=918659948) (u:=3118) (v:=4341) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865515520=918666070 :=
  positive_midpoint (a:=20865370371) (b:=20865515520) (c:=20865761280) (lo:=918659948) (mid:=918666070) (hi:=918676378) (u:=6122) (v:=10308) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865392640=918660898 :=
  positive_midpoint (a:=20865370371) (b:=20865392640) (c:=20865515520) (lo:=918659948) (mid:=918660898) (hi:=918666070) (u:=950) (v:=5172) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865638400=918671207 :=
  positive_midpoint (a:=20865515520) (b:=20865638400) (c:=20865761280) (lo:=918666070) (mid:=918671207) (hi:=918676378) (u:=5137) (v:=5171) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866241135=918696375 :=
  positive_midpoint (a:=20865761280) (b:=20866241135) (c:=20866498560) (lo:=918676378) (mid:=918696375) (hi:=918707144) (u:=19997) (v:=10769) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866007040=918686594 :=
  positive_midpoint (a:=20865761280) (b:=20866007040) (c:=20866241135) (lo:=918676378) (mid:=918686594) (hi:=918696375) (u:=10216) (v:=9781) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20865884160=918681511 :=
  positive_midpoint (a:=20865761280) (b:=20865884160) (c:=20866007040) (lo:=918676378) (mid:=918681511) (hi:=918686594) (u:=5133) (v:=5083) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866129920=918691671 :=
  positive_midpoint (a:=20866007040) (b:=20866129920) (c:=20866241135) (lo:=918686594) (mid:=918691671) (hi:=918696375) (u:=5077) (v:=4704) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866375680=918702025 :=
  positive_midpoint (a:=20866241135) (b:=20866375680) (c:=20866498560) (lo:=918696375) (mid:=918702025) (hi:=918707144) (u:=5650) (v:=5119) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866252800=918696886 :=
  positive_midpoint (a:=20866241135) (b:=20866252800) (c:=20866375680) (lo:=918696375) (mid:=918696886) (hi:=918702025) (u:=511) (v:=5139) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866415296=918703688 :=
  positive_midpoint (a:=20866375680) (b:=20866415296) (c:=20866498560) (lo:=918702025) (mid:=918703688) (hi:=918707144) (u:=1663) (v:=3456) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868069975=918773166 :=
  positive_midpoint (a:=20866498560) (b:=20868069975) (c:=20869693440) (lo:=918707144) (mid:=918773166) (hi:=918841589) (u:=66022) (v:=68423) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867235840=918737996 :=
  positive_midpoint (a:=20866498560) (b:=20867235840) (c:=20868069975) (lo:=918707144) (mid:=918737996) (hi:=918773166) (u:=30852) (v:=35170) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866867200=918722631 :=
  positive_midpoint (a:=20866498560) (b:=20866867200) (c:=20867235840) (lo:=918707144) (mid:=918722631) (hi:=918737996) (u:=15487) (v:=15365) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866744320=918717440 :=
  positive_midpoint (a:=20866498560) (b:=20866744320) (c:=20866867200) (lo:=918707144) (mid:=918717440) (hi:=918722631) (u:=10296) (v:=5191) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866621440=918712257 :=
  positive_midpoint (a:=20866498560) (b:=20866621440) (c:=20866744320) (lo:=918707144) (mid:=918712257) (hi:=918717440) (u:=5113) (v:=5183) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866763628=918718254 :=
  positive_midpoint (a:=20866744320) (b:=20866763628) (c:=20866867200) (lo:=918717440) (mid:=918718254) (hi:=918722631) (u:=814) (v:=4377) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867112960=918732866 :=
  positive_midpoint (a:=20866867200) (b:=20867112960) (c:=20867235840) (lo:=918722631) (mid:=918732866) (hi:=918737996) (u:=10235) (v:=5130) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20866990080=918727764 :=
  positive_midpoint (a:=20866867200) (b:=20866990080) (c:=20867112960) (lo:=918722631) (mid:=918727764) (hi:=918732866) (u:=5133) (v:=5102) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867199059=918736443 :=
  positive_midpoint (a:=20867112960) (b:=20867199059) (c:=20867235840) (lo:=918732866) (mid:=918736443) (hi:=918737996) (u:=3577) (v:=1553) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867721600=918758437 :=
  positive_midpoint (a:=20867235840) (b:=20867721600) (c:=20868069975) (lo:=918737996) (mid:=918758437) (hi:=918773166) (u:=20441) (v:=14729) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867481600=918748384 :=
  positive_midpoint (a:=20867235840) (b:=20867481600) (c:=20867721600) (lo:=918737996) (mid:=918748384) (hi:=918758437) (u:=10388) (v:=10053) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867358720=918743234 :=
  positive_midpoint (a:=20867235840) (b:=20867358720) (c:=20867481600) (lo:=918737996) (mid:=918743234) (hi:=918748384) (u:=5238) (v:=5150) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867604480=918753518 :=
  positive_midpoint (a:=20867481600) (b:=20867604480) (c:=20867721600) (lo:=918748384) (mid:=918753518) (hi:=918758437) (u:=5134) (v:=4919) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867850240=918763854 :=
  positive_midpoint (a:=20867721600) (b:=20867850240) (c:=20868069975) (lo:=918758437) (mid:=918763854) (hi:=918773166) (u:=5417) (v:=9312) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867727360=918758671 :=
  positive_midpoint (a:=20867721600) (b:=20867727360) (c:=20867850240) (lo:=918758437) (mid:=918758671) (hi:=918763854) (u:=234) (v:=5183) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20867973120=918769059 :=
  positive_midpoint (a:=20867850240) (b:=20867973120) (c:=20868069975) (lo:=918763854) (mid:=918769059) (hi:=918773166) (u:=5205) (v:=4107) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868710400=918800268 :=
  positive_midpoint (a:=20868069975) (b:=20868710400) (c:=20869693440) (lo:=918773166) (mid:=918800268) (hi:=918841589) (u:=27102) (v:=41321) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868464640=918789828 :=
  positive_midpoint (a:=20868069975) (b:=20868464640) (c:=20868710400) (lo:=918773166) (mid:=918789828) (hi:=918800268) (u:=16662) (v:=10440) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868218880=918779523 :=
  positive_midpoint (a:=20868069975) (b:=20868218880) (c:=20868464640) (lo:=918773166) (mid:=918779523) (hi:=918789828) (u:=6357) (v:=10305) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868096000=918774272 :=
  positive_midpoint (a:=20868069975) (b:=20868096000) (c:=20868218880) (lo:=918773166) (mid:=918774272) (hi:=918779523) (u:=1106) (v:=5251) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868341760=918784718 :=
  positive_midpoint (a:=20868218880) (b:=20868341760) (c:=20868464640) (lo:=918779523) (mid:=918784718) (hi:=918789828) (u:=5195) (v:=5110) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868587520=918795084 :=
  positive_midpoint (a:=20868464640) (b:=20868587520) (c:=20868710400) (lo:=918789828) (mid:=918795084) (hi:=918800268) (u:=5256) (v:=5184) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868505461=918791516 :=
  positive_midpoint (a:=20868464640) (b:=20868505461) (c:=20868587520) (lo:=918789828) (mid:=918791516) (hi:=918795084) (u:=1688) (v:=3568) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868592560=918795265 :=
  positive_midpoint (a:=20868587520) (b:=20868592560) (c:=20868710400) (lo:=918795084) (mid:=918795265) (hi:=918800268) (u:=181) (v:=5003) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20869201920=918820888 :=
  positive_midpoint (a:=20868710400) (b:=20869201920) (c:=20869693440) (lo:=918800268) (mid:=918820888) (hi:=918841589) (u:=20620) (v:=20701) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868956160=918810556 :=
  positive_midpoint (a:=20868710400) (b:=20868956160) (c:=20869201920) (lo:=918800268) (mid:=918810556) (hi:=918820888) (u:=10288) (v:=10332) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20868833280=918805501 :=
  positive_midpoint (a:=20868710400) (b:=20868833280) (c:=20868956160) (lo:=918800268) (mid:=918805501) (hi:=918810556) (u:=5233) (v:=5055) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20869079040=918815683 :=
  positive_midpoint (a:=20868956160) (b:=20869079040) (c:=20869201920) (lo:=918810556) (mid:=918815683) (hi:=918820888) (u:=5127) (v:=5205) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20869447680=918831177 :=
  positive_midpoint (a:=20869201920) (b:=20869447680) (c:=20869693440) (lo:=918820888) (mid:=918831177) (hi:=918841589) (u:=10289) (v:=10412) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20869324800=918825998 :=
  positive_midpoint (a:=20869201920) (b:=20869324800) (c:=20869447680) (lo:=918820888) (mid:=918825998) (hi:=918831177) (u:=5110) (v:=5179) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20869570560=918836425 :=
  positive_midpoint (a:=20869447680) (b:=20869570560) (c:=20869693440) (lo:=918831177) (mid:=918836425) (hi:=918841589) (u:=5248) (v:=5164) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank479309FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20863367890:ℕ).primeCounting=918575430 := c1984 h0 h1
theorem rank479299FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20863803179:ℕ).primeCounting=918593656 := c1989 h0 h1
theorem rank479287FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20864325550:ℕ).primeCounting=918615773 := c1994 h0 h1
theorem rank479267FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20865196226:ℕ).primeCounting=918652489 := c2002 h0 h1
theorem rank479263FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20865370370:ℕ).primeCounting=918659948 := c2004 h0 h1
theorem rank479243FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20866241134:ℕ).primeCounting=918696375 := c2012 h0 h1
theorem rank479239FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20866415295:ℕ).primeCounting=918703688 := c2015 h0 h1
theorem rank479231FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20866763627:ℕ).primeCounting=918718254 := c2019 h0 h1
theorem rank479221FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20867199058:ℕ).primeCounting=918736443 := c2023 h0 h1
theorem rank479209FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20867721599:ℕ).primeCounting=918758437 := c2028 h0 h1
theorem rank479201FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20868069974:ℕ).primeCounting=918773166 := c2032 h0 h1
theorem rank479191FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20868505460:ℕ).primeCounting=918791516 := c2037 h0 h1
theorem rank479189FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20868592559:ℕ).primeCounting=918795265 := c2039 h0 h1
end ConfirmedCensus20663623680To21166940160
