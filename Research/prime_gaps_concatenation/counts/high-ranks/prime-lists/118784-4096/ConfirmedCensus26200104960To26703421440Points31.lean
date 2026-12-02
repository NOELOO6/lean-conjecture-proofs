module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c2016 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417602560=1151127273 :=
  positive_midpoint (a:=26414284800) (b:=26417602560) (c:=26420920320) (lo:=1150988936) (mid:=1151127273) (hi:=1151265305) (u:=138337) (v:=138032) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415882240=1151055484 :=
  positive_midpoint (a:=26414284800) (b:=26415882240) (c:=26417602560) (lo:=1150988936) (mid:=1151055484) (hi:=1151127273) (u:=66548) (v:=71789) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415124244=1151023943 :=
  positive_midpoint (a:=26414284800) (b:=26415124244) (c:=26415882240) (lo:=1150988936) (mid:=1151023943) (hi:=1151055484) (u:=35007) (v:=31541) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414653440=1151004240 :=
  positive_midpoint (a:=26414284800) (b:=26414653440) (c:=26415124244) (lo:=1150988936) (mid:=1151004240) (hi:=1151023943) (u:=15304) (v:=19703) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414407680=1150994072 :=
  positive_midpoint (a:=26414284800) (b:=26414407680) (c:=26414653440) (lo:=1150988936) (mid:=1150994072) (hi:=1151004240) (u:=5136) (v:=10168) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414286960=1150989021 :=
  positive_midpoint (a:=26414284800) (b:=26414286960) (c:=26414407680) (lo:=1150988936) (mid:=1150989021) (hi:=1150994072) (u:=85) (v:=5051) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414530560=1150999192 :=
  positive_midpoint (a:=26414407680) (b:=26414530560) (c:=26414653440) (lo:=1150994072) (mid:=1150999192) (hi:=1151004240) (u:=5120) (v:=5048) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414899200=1151014524 :=
  positive_midpoint (a:=26414653440) (b:=26414899200) (c:=26415124244) (lo:=1151004240) (mid:=1151014524) (hi:=1151023943) (u:=10284) (v:=9419) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414776320=1151009402 :=
  positive_midpoint (a:=26414653440) (b:=26414776320) (c:=26414899200) (lo:=1151004240) (mid:=1151009402) (hi:=1151014524) (u:=5162) (v:=5122) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415022080=1151019701 :=
  positive_midpoint (a:=26414899200) (b:=26415022080) (c:=26415124244) (lo:=1151014524) (mid:=1151019701) (hi:=1151023943) (u:=5177) (v:=4242) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415390720=1151035009 :=
  positive_midpoint (a:=26415124244) (b:=26415390720) (c:=26415882240) (lo:=1151023943) (mid:=1151035009) (hi:=1151055484) (u:=11066) (v:=20475) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415263797=1151029713 :=
  positive_midpoint (a:=26415124244) (b:=26415263797) (c:=26415390720) (lo:=1151023943) (mid:=1151029713) (hi:=1151035009) (u:=5770) (v:=5296) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415144960=1151024805 :=
  positive_midpoint (a:=26415124244) (b:=26415144960) (c:=26415263797) (lo:=1151023943) (mid:=1151024805) (hi:=1151029713) (u:=862) (v:=4908) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415267840=1151029876 :=
  positive_midpoint (a:=26415263797) (b:=26415267840) (c:=26415390720) (lo:=1151029713) (mid:=1151029876) (hi:=1151035009) (u:=163) (v:=5133) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415636480=1151045193 :=
  positive_midpoint (a:=26415390720) (b:=26415636480) (c:=26415882240) (lo:=1151035009) (mid:=1151045193) (hi:=1151055484) (u:=10184) (v:=10291) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415513600=1151040098 :=
  positive_midpoint (a:=26415390720) (b:=26415513600) (c:=26415636480) (lo:=1151035009) (mid:=1151040098) (hi:=1151045193) (u:=5089) (v:=5095) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415759360=1151050334 :=
  positive_midpoint (a:=26415636480) (b:=26415759360) (c:=26415882240) (lo:=1151045193) (mid:=1151050334) (hi:=1151055484) (u:=5141) (v:=5150) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416619520=1151086257 :=
  positive_midpoint (a:=26415882240) (b:=26416619520) (c:=26417602560) (lo:=1151055484) (mid:=1151086257) (hi:=1151127273) (u:=30773) (v:=41016) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416250880=1151070886 :=
  positive_midpoint (a:=26415882240) (b:=26416250880) (c:=26416619520) (lo:=1151055484) (mid:=1151070886) (hi:=1151086257) (u:=15402) (v:=15371) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416005120=1151060645 :=
  positive_midpoint (a:=26415882240) (b:=26416005120) (c:=26416250880) (lo:=1151055484) (mid:=1151060645) (hi:=1151070886) (u:=5161) (v:=10241) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26415961581=1151058800 :=
  positive_midpoint (a:=26415882240) (b:=26415961581) (c:=26416005120) (lo:=1151055484) (mid:=1151058800) (hi:=1151060645) (u:=3316) (v:=1845) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416128000=1151065746 :=
  positive_midpoint (a:=26416005120) (b:=26416128000) (c:=26416250880) (lo:=1151060645) (mid:=1151065746) (hi:=1151070886) (u:=5101) (v:=5140) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416496640=1151081157 :=
  positive_midpoint (a:=26416250880) (b:=26416496640) (c:=26416619520) (lo:=1151070886) (mid:=1151081157) (hi:=1151086257) (u:=10271) (v:=5100) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416373760=1151075966 :=
  positive_midpoint (a:=26416250880) (b:=26416373760) (c:=26416496640) (lo:=1151070886) (mid:=1151075966) (hi:=1151081157) (u:=5080) (v:=5191) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416519835=1151082130 :=
  positive_midpoint (a:=26416496640) (b:=26416519835) (c:=26416619520) (lo:=1151081157) (mid:=1151082130) (hi:=1151086257) (u:=973) (v:=4127) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417111040=1151106667 :=
  positive_midpoint (a:=26416619520) (b:=26417111040) (c:=26417602560) (lo:=1151086257) (mid:=1151106667) (hi:=1151127273) (u:=20410) (v:=20606) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416865280=1151096473 :=
  positive_midpoint (a:=26416619520) (b:=26416865280) (c:=26417111040) (lo:=1151086257) (mid:=1151096473) (hi:=1151106667) (u:=10216) (v:=10194) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416742400=1151091346 :=
  positive_midpoint (a:=26416619520) (b:=26416742400) (c:=26416865280) (lo:=1151086257) (mid:=1151091346) (hi:=1151096473) (u:=5089) (v:=5127) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26416988160=1151101540 :=
  positive_midpoint (a:=26416865280) (b:=26416988160) (c:=26417111040) (lo:=1151096473) (mid:=1151101540) (hi:=1151106667) (u:=5067) (v:=5127) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417356800=1151117075 :=
  positive_midpoint (a:=26417111040) (b:=26417356800) (c:=26417602560) (lo:=1151106667) (mid:=1151117075) (hi:=1151127273) (u:=10408) (v:=10198) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417233920=1151111884 :=
  positive_midpoint (a:=26417111040) (b:=26417233920) (c:=26417356800) (lo:=1151106667) (mid:=1151111884) (hi:=1151117075) (u:=5217) (v:=5191) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417479680=1151122199 :=
  positive_midpoint (a:=26417356800) (b:=26417479680) (c:=26417602560) (lo:=1151117075) (mid:=1151122199) (hi:=1151127273) (u:=5124) (v:=5074) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419322880=1151198652 :=
  positive_midpoint (a:=26417602560) (b:=26419322880) (c:=26420920320) (lo:=1151127273) (mid:=1151198652) (hi:=1151265305) (u:=71379) (v:=66653) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418462720=1151162891 :=
  positive_midpoint (a:=26417602560) (b:=26418462720) (c:=26419322880) (lo:=1151127273) (mid:=1151162891) (hi:=1151198652) (u:=35618) (v:=35761) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417971200=1151142586 :=
  positive_midpoint (a:=26417602560) (b:=26417971200) (c:=26418462720) (lo:=1151127273) (mid:=1151142586) (hi:=1151162891) (u:=15313) (v:=20305) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417775994=1151134450 :=
  positive_midpoint (a:=26417602560) (b:=26417775994) (c:=26417971200) (lo:=1151127273) (mid:=1151134450) (hi:=1151142586) (u:=7177) (v:=8136) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417725440=1151132408 :=
  positive_midpoint (a:=26417602560) (b:=26417725440) (c:=26417775994) (lo:=1151127273) (mid:=1151132408) (hi:=1151134450) (u:=5135) (v:=2042) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26417848320=1151137435 :=
  positive_midpoint (a:=26417775994) (b:=26417848320) (c:=26417971200) (lo:=1151134450) (mid:=1151137435) (hi:=1151142586) (u:=2985) (v:=5151) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418216960=1151152763 :=
  positive_midpoint (a:=26417971200) (b:=26418216960) (c:=26418462720) (lo:=1151142586) (mid:=1151152763) (hi:=1151162891) (u:=10177) (v:=10128) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418094080=1151147608 :=
  positive_midpoint (a:=26417971200) (b:=26418094080) (c:=26418216960) (lo:=1151142586) (mid:=1151147608) (hi:=1151152763) (u:=5022) (v:=5155) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418339840=1151157818 :=
  positive_midpoint (a:=26418216960) (b:=26418339840) (c:=26418462720) (lo:=1151152763) (mid:=1151157818) (hi:=1151162891) (u:=5055) (v:=5073) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418831360=1151178115 :=
  positive_midpoint (a:=26418462720) (b:=26418831360) (c:=26419322880) (lo:=1151162891) (mid:=1151178115) (hi:=1151198652) (u:=15224) (v:=20537) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418585600=1151167959 :=
  positive_midpoint (a:=26418462720) (b:=26418585600) (c:=26418831360) (lo:=1151162891) (mid:=1151167959) (hi:=1151178115) (u:=5068) (v:=10156) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418473911=1151163336 :=
  positive_midpoint (a:=26418462720) (b:=26418473911) (c:=26418585600) (lo:=1151162891) (mid:=1151163336) (hi:=1151167959) (u:=445) (v:=4623) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418708480=1151173007 :=
  positive_midpoint (a:=26418585600) (b:=26418708480) (c:=26418831360) (lo:=1151167959) (mid:=1151173007) (hi:=1151178115) (u:=5048) (v:=5108) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419077120=1151188358 :=
  positive_midpoint (a:=26418831360) (b:=26419077120) (c:=26419322880) (lo:=1151178115) (mid:=1151188358) (hi:=1151198652) (u:=10243) (v:=10294) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26418954240=1151183254 :=
  positive_midpoint (a:=26418831360) (b:=26418954240) (c:=26419077120) (lo:=1151178115) (mid:=1151183254) (hi:=1151188358) (u:=5139) (v:=5104) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419200000=1151193510 :=
  positive_midpoint (a:=26419077120) (b:=26419200000) (c:=26419322880) (lo:=1151188358) (mid:=1151193510) (hi:=1151198652) (u:=5152) (v:=5142) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420060160=1151229277 :=
  positive_midpoint (a:=26419322880) (b:=26420060160) (c:=26420920320) (lo:=1151198652) (mid:=1151229277) (hi:=1151265305) (u:=30625) (v:=36028) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419691520=1151214009 :=
  positive_midpoint (a:=26419322880) (b:=26419691520) (c:=26420060160) (lo:=1151198652) (mid:=1151214009) (hi:=1151229277) (u:=15357) (v:=15268) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419451057=1151203985 :=
  positive_midpoint (a:=26419322880) (b:=26419451057) (c:=26419691520) (lo:=1151198652) (mid:=1151203985) (hi:=1151214009) (u:=5333) (v:=10024) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419445760=1151203756 :=
  positive_midpoint (a:=26419322880) (b:=26419445760) (c:=26419451057) (lo:=1151198652) (mid:=1151203756) (hi:=1151203985) (u:=5104) (v:=229) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419568640=1151208958 :=
  positive_midpoint (a:=26419451057) (b:=26419568640) (c:=26419691520) (lo:=1151203985) (mid:=1151208958) (hi:=1151214009) (u:=4973) (v:=5051) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419869856=1151221367 :=
  positive_midpoint (a:=26419691520) (b:=26419869856) (c:=26420060160) (lo:=1151214009) (mid:=1151221367) (hi:=1151229277) (u:=7358) (v:=7910) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419814400=1151219082 :=
  positive_midpoint (a:=26419691520) (b:=26419814400) (c:=26419869856) (lo:=1151214009) (mid:=1151219082) (hi:=1151221367) (u:=5073) (v:=2285) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26419937280=1151224168 :=
  positive_midpoint (a:=26419869856) (b:=26419937280) (c:=26420060160) (lo:=1151221367) (mid:=1151224168) (hi:=1151229277) (u:=2801) (v:=5109) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420551680=1151249816 :=
  positive_midpoint (a:=26420060160) (b:=26420551680) (c:=26420920320) (lo:=1151229277) (mid:=1151249816) (hi:=1151265305) (u:=20539) (v:=15489) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420305920=1151239608 :=
  positive_midpoint (a:=26420060160) (b:=26420305920) (c:=26420551680) (lo:=1151229277) (mid:=1151239608) (hi:=1151249816) (u:=10331) (v:=10208) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420183040=1151234461 :=
  positive_midpoint (a:=26420060160) (b:=26420183040) (c:=26420305920) (lo:=1151229277) (mid:=1151234461) (hi:=1151239608) (u:=5184) (v:=5147) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420428800=1151244707 :=
  positive_midpoint (a:=26420305920) (b:=26420428800) (c:=26420551680) (lo:=1151239608) (mid:=1151244707) (hi:=1151249816) (u:=5099) (v:=5109) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420674560=1151255027 :=
  positive_midpoint (a:=26420551680) (b:=26420674560) (c:=26420920320) (lo:=1151249816) (mid:=1151255027) (hi:=1151265305) (u:=5211) (v:=10278) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420567884=1151250524 :=
  positive_midpoint (a:=26420551680) (b:=26420567884) (c:=26420674560) (lo:=1151249816) (mid:=1151250524) (hi:=1151255027) (u:=708) (v:=4503) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420797440=1151260208 :=
  positive_midpoint (a:=26420674560) (b:=26420797440) (c:=26420920320) (lo:=1151255027) (mid:=1151260208) (hi:=1151265305) (u:=5181) (v:=5097) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank378583FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26414286959:ℕ).primeCounting=1150989021 := c1985 h0 h1
theorem rank378571FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26415124243:ℕ).primeCounting=1151023943 := c1992 h0 h1
theorem rank378569FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26415263796:ℕ).primeCounting=1151029713 := c1994 h0 h1
theorem rank378559FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26415961580:ℕ).primeCounting=1151058800 := c2001 h0 h1
theorem rank378551FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26416519834:ℕ).primeCounting=1151082130 := c2007 h0 h1
theorem rank378533FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26417775993:ℕ).primeCounting=1151134450 := c2018 h0 h1
theorem rank378523FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26418473910:ℕ).primeCounting=1151163336 := c2025 h0 h1
theorem rank378509FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26419451056:ℕ).primeCounting=1151203985 := c2034 h0 h1
theorem rank378503FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26419869855:ℕ).primeCounting=1151221367 := c2038 h0 h1
theorem rank378493FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26420567883:ℕ).primeCounting=1151250524 := c2045 h0 h1
end ConfirmedCensus26200104960To26703421440
