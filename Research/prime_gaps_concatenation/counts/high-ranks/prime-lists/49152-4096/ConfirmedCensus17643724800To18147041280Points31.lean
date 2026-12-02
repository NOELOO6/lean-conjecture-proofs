module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c2016 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836032000=790757447 :=
  positive_midpoint (a:=17832960000) (b:=17836032000) (c:=17839226880) (lo:=790627005) (mid:=790757447) (hi:=790892560) (u:=130442) (v:=135113) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834557440=790694823 :=
  positive_midpoint (a:=17832960000) (b:=17834557440) (c:=17836032000) (lo:=790627005) (mid:=790694823) (hi:=790757447) (u:=67818) (v:=62624) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833697280=790658228 :=
  positive_midpoint (a:=17832960000) (b:=17833697280) (c:=17834557440) (lo:=790627005) (mid:=790658228) (hi:=790694823) (u:=31223) (v:=36595) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833328640=790642623 :=
  positive_midpoint (a:=17832960000) (b:=17833328640) (c:=17833697280) (lo:=790627005) (mid:=790642623) (hi:=790658228) (u:=15618) (v:=15605) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833163622=790635537 :=
  positive_midpoint (a:=17832960000) (b:=17833163622) (c:=17833328640) (lo:=790627005) (mid:=790635537) (hi:=790642623) (u:=8532) (v:=7086) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833082880=790632173 :=
  positive_midpoint (a:=17832960000) (b:=17833082880) (c:=17833163622) (lo:=790627005) (mid:=790632173) (hi:=790635537) (u:=5168) (v:=3364) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833205760=790637353 :=
  positive_midpoint (a:=17833163622) (b:=17833205760) (c:=17833328640) (lo:=790635537) (mid:=790637353) (hi:=790642623) (u:=1816) (v:=5270) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833574400=790653046 :=
  positive_midpoint (a:=17833328640) (b:=17833574400) (c:=17833697280) (lo:=790642623) (mid:=790653046) (hi:=790658228) (u:=10423) (v:=5182) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833451520=790647888 :=
  positive_midpoint (a:=17833328640) (b:=17833451520) (c:=17833574400) (lo:=790642623) (mid:=790647888) (hi:=790653046) (u:=5265) (v:=5158) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833672471=790657157 :=
  positive_midpoint (a:=17833574400) (b:=17833672471) (c:=17833697280) (lo:=790653046) (mid:=790657157) (hi:=790658228) (u:=4111) (v:=1071) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834188800=790679054 :=
  positive_midpoint (a:=17833697280) (b:=17834188800) (c:=17834557440) (lo:=790658228) (mid:=790679054) (hi:=790694823) (u:=20826) (v:=15769) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833943040=790668606 :=
  positive_midpoint (a:=17833697280) (b:=17833943040) (c:=17834188800) (lo:=790658228) (mid:=790668606) (hi:=790679054) (u:=10378) (v:=10448) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17833820160=790663337 :=
  positive_midpoint (a:=17833697280) (b:=17833820160) (c:=17833943040) (lo:=790658228) (mid:=790663337) (hi:=790668606) (u:=5109) (v:=5269) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834065920=790673860 :=
  positive_midpoint (a:=17833943040) (b:=17834065920) (c:=17834188800) (lo:=790668606) (mid:=790673860) (hi:=790679054) (u:=5254) (v:=5194) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834311680=790684308 :=
  positive_midpoint (a:=17834188800) (b:=17834311680) (c:=17834557440) (lo:=790679054) (mid:=790684308) (hi:=790694823) (u:=5254) (v:=10515) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834244961=790681466 :=
  positive_midpoint (a:=17834188800) (b:=17834244961) (c:=17834311680) (lo:=790679054) (mid:=790681466) (hi:=790684308) (u:=2412) (v:=2842) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834434560=790689561 :=
  positive_midpoint (a:=17834311680) (b:=17834434560) (c:=17834557440) (lo:=790684308) (mid:=790689561) (hi:=790694823) (u:=5253) (v:=5262) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835294720=790726159 :=
  positive_midpoint (a:=17834557440) (b:=17835294720) (c:=17836032000) (lo:=790694823) (mid:=790726159) (hi:=790757447) (u:=31336) (v:=31288) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834926080=790710450 :=
  positive_midpoint (a:=17834557440) (b:=17834926080) (c:=17835294720) (lo:=790694823) (mid:=790710450) (hi:=790726159) (u:=15627) (v:=15709) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834803200=790705336 :=
  positive_midpoint (a:=17834557440) (b:=17834803200) (c:=17834926080) (lo:=790694823) (mid:=790705336) (hi:=790710450) (u:=10513) (v:=5114) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834680320=790700068 :=
  positive_midpoint (a:=17834557440) (b:=17834680320) (c:=17834803200) (lo:=790694823) (mid:=790700068) (hi:=790705336) (u:=5245) (v:=5268) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17834817488=790705917 :=
  positive_midpoint (a:=17834803200) (b:=17834817488) (c:=17834926080) (lo:=790705336) (mid:=790705917) (hi:=790710450) (u:=581) (v:=4533) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835171840=790720897 :=
  positive_midpoint (a:=17834926080) (b:=17835171840) (c:=17835294720) (lo:=790710450) (mid:=790720897) (hi:=790726159) (u:=10447) (v:=5262) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835048960=790715718 :=
  positive_midpoint (a:=17834926080) (b:=17835048960) (c:=17835171840) (lo:=790710450) (mid:=790715718) (hi:=790720897) (u:=5268) (v:=5179) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835199193=790722089 :=
  positive_midpoint (a:=17835171840) (b:=17835199193) (c:=17835294720) (lo:=790720897) (mid:=790722089) (hi:=790726159) (u:=1192) (v:=4070) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835663360=790741814 :=
  positive_midpoint (a:=17835294720) (b:=17835663360) (c:=17836032000) (lo:=790726159) (mid:=790741814) (hi:=790757447) (u:=15655) (v:=15633) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835417600=790731331 :=
  positive_midpoint (a:=17835294720) (b:=17835417600) (c:=17835663360) (lo:=790726159) (mid:=790731331) (hi:=790741814) (u:=5172) (v:=10483) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835390052=790730129 :=
  positive_midpoint (a:=17835294720) (b:=17835390052) (c:=17835417600) (lo:=790726159) (mid:=790730129) (hi:=790731331) (u:=3970) (v:=1202) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835540480=790736507 :=
  positive_midpoint (a:=17835417600) (b:=17835540480) (c:=17835663360) (lo:=790731331) (mid:=790736507) (hi:=790741814) (u:=5176) (v:=5307) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835835404=790749119 :=
  positive_midpoint (a:=17835663360) (b:=17835835404) (c:=17836032000) (lo:=790741814) (mid:=790749119) (hi:=790757447) (u:=7305) (v:=8328) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835786240=790747009 :=
  positive_midpoint (a:=17835663360) (b:=17835786240) (c:=17835835404) (lo:=790741814) (mid:=790747009) (hi:=790749119) (u:=5195) (v:=2110) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17835909120=790752277 :=
  positive_midpoint (a:=17835835404) (b:=17835909120) (c:=17836032000) (lo:=790749119) (mid:=790752277) (hi:=790757447) (u:=3158) (v:=5170) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837489766=790819044 :=
  positive_midpoint (a:=17836032000) (b:=17837489766) (c:=17839226880) (lo:=790757447) (mid:=790819044) (hi:=790892560) (u:=61597) (v:=73516) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836769280=790788578 :=
  positive_midpoint (a:=17836032000) (b:=17836769280) (c:=17837489766) (lo:=790757447) (mid:=790788578) (hi:=790819044) (u:=31131) (v:=30466) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836400640=790772990 :=
  positive_midpoint (a:=17836032000) (b:=17836400640) (c:=17836769280) (lo:=790757447) (mid:=790772990) (hi:=790788578) (u:=15543) (v:=15588) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836277760=790767858 :=
  positive_midpoint (a:=17836032000) (b:=17836277760) (c:=17836400640) (lo:=790757447) (mid:=790767858) (hi:=790772990) (u:=10411) (v:=5132) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836154880=790762664 :=
  positive_midpoint (a:=17836032000) (b:=17836154880) (c:=17836277760) (lo:=790757447) (mid:=790762664) (hi:=790767858) (u:=5217) (v:=5194) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836344406=790770612 :=
  positive_midpoint (a:=17836277760) (b:=17836344406) (c:=17836400640) (lo:=790767858) (mid:=790770612) (hi:=790772990) (u:=2754) (v:=2378) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836646400=790783452 :=
  positive_midpoint (a:=17836400640) (b:=17836646400) (c:=17836769280) (lo:=790772990) (mid:=790783452) (hi:=790788578) (u:=10462) (v:=5126) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836523520=790778233 :=
  positive_midpoint (a:=17836400640) (b:=17836523520) (c:=17836646400) (lo:=790772990) (mid:=790778233) (hi:=790783452) (u:=5243) (v:=5219) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836726176=790786744 :=
  positive_midpoint (a:=17836646400) (b:=17836726176) (c:=17836769280) (lo:=790783452) (mid:=790786744) (hi:=790788578) (u:=3292) (v:=1834) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837137920=790804268 :=
  positive_midpoint (a:=17836769280) (b:=17837137920) (c:=17837489766) (lo:=790788578) (mid:=790804268) (hi:=790819044) (u:=15690) (v:=14776) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836892160=790793822 :=
  positive_midpoint (a:=17836769280) (b:=17836892160) (c:=17837137920) (lo:=790788578) (mid:=790793822) (hi:=790804268) (u:=5244) (v:=10446) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17836789806=790789444 :=
  positive_midpoint (a:=17836769280) (b:=17836789806) (c:=17836892160) (lo:=790788578) (mid:=790789444) (hi:=790793822) (u:=866) (v:=4378) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837015040=790799079 :=
  positive_midpoint (a:=17836892160) (b:=17837015040) (c:=17837137920) (lo:=790793822) (mid:=790799079) (hi:=790804268) (u:=5257) (v:=5189) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837362497=790813665 :=
  positive_midpoint (a:=17837137920) (b:=17837362497) (c:=17837489766) (lo:=790804268) (mid:=790813665) (hi:=790819044) (u:=9397) (v:=5379) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837260800=790809420 :=
  positive_midpoint (a:=17837137920) (b:=17837260800) (c:=17837362497) (lo:=790804268) (mid:=790809420) (hi:=790813665) (u:=5152) (v:=4245) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837383680=790814542 :=
  positive_midpoint (a:=17837362497) (b:=17837383680) (c:=17837489766) (lo:=790813665) (mid:=790814542) (hi:=790819044) (u:=877) (v:=4502) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838243840=790850957 :=
  positive_midpoint (a:=17837489766) (b:=17838243840) (c:=17839226880) (lo:=790819044) (mid:=790850957) (hi:=790892560) (u:=31913) (v:=41603) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837875200=790835276 :=
  positive_midpoint (a:=17837489766) (b:=17837875200) (c:=17838243840) (lo:=790819044) (mid:=790835276) (hi:=790850957) (u:=16232) (v:=15681) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837629440=790824930 :=
  positive_midpoint (a:=17837489766) (b:=17837629440) (c:=17837875200) (lo:=790819044) (mid:=790824930) (hi:=790835276) (u:=5886) (v:=10346) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837506560=790819745 :=
  positive_midpoint (a:=17837489766) (b:=17837506560) (c:=17837629440) (lo:=790819044) (mid:=790819745) (hi:=790824930) (u:=701) (v:=5185) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837752320=790830144 :=
  positive_midpoint (a:=17837629440) (b:=17837752320) (c:=17837875200) (lo:=790824930) (mid:=790830144) (hi:=790835276) (u:=5214) (v:=5132) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838120960=790845696 :=
  positive_midpoint (a:=17837875200) (b:=17838120960) (c:=17838243840) (lo:=790835276) (mid:=790845696) (hi:=790850957) (u:=10420) (v:=5261) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17837998080=790840510 :=
  positive_midpoint (a:=17837875200) (b:=17837998080) (c:=17838120960) (lo:=790835276) (mid:=790840510) (hi:=790845696) (u:=5234) (v:=5186) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838126141=790845927 :=
  positive_midpoint (a:=17838120960) (b:=17838126141) (c:=17838243840) (lo:=790845696) (mid:=790845927) (hi:=790850957) (u:=231) (v:=5030) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838735360=790871769 :=
  positive_midpoint (a:=17838243840) (b:=17838735360) (c:=17839226880) (lo:=790850957) (mid:=790871769) (hi:=790892560) (u:=20812) (v:=20791) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838489600=790861382 :=
  positive_midpoint (a:=17838243840) (b:=17838489600) (c:=17838735360) (lo:=790850957) (mid:=790861382) (hi:=790871769) (u:=10425) (v:=10387) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838366720=790856153 :=
  positive_midpoint (a:=17838243840) (b:=17838366720) (c:=17838489600) (lo:=790850957) (mid:=790856153) (hi:=790861382) (u:=5196) (v:=5229) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838612480=790866553 :=
  positive_midpoint (a:=17838489600) (b:=17838612480) (c:=17838735360) (lo:=790861382) (mid:=790866553) (hi:=790871769) (u:=5171) (v:=5216) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838981120=790882133 :=
  positive_midpoint (a:=17838735360) (b:=17838981120) (c:=17839226880) (lo:=790871769) (mid:=790882133) (hi:=790892560) (u:=10364) (v:=10427) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17838858240=790876965 :=
  positive_midpoint (a:=17838735360) (b:=17838858240) (c:=17838981120) (lo:=790871769) (mid:=790876965) (hi:=790882133) (u:=5196) (v:=5168) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839104000=790887349 :=
  positive_midpoint (a:=17838981120) (b:=17839104000) (c:=17839226880) (lo:=790882133) (mid:=790887349) (hi:=790892560) (u:=5216) (v:=5211) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank560753FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17833163621:ℕ).primeCounting=790635537 := c1986 h0 h1
theorem rank560737FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17833672470:ℕ).primeCounting=790657157 := c1991 h0 h1
theorem rank560719FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17834244960:ℕ).primeCounting=790681466 := c1997 h0 h1
theorem rank560701FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17834817487:ℕ).primeCounting=790705917 := c2003 h0 h1
theorem rank560689FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17835199192:ℕ).primeCounting=790722089 := c2007 h0 h1
theorem rank560683FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17835390051:ℕ).primeCounting=790730129 := c2009 h0 h1
theorem rank560669FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17835835403:ℕ).primeCounting=790749119 := c2014 h0 h1
theorem rank560653FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17836344405:ℕ).primeCounting=790770612 := c2019 h0 h1
theorem rank560641FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17836726175:ℕ).primeCounting=790786744 := c2023 h0 h1
theorem rank560639FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17836789805:ℕ).primeCounting=790789444 := c2025 h0 h1
theorem rank560621FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17837362496:ℕ).primeCounting=790813665 := c2030 h0 h1
theorem rank560617FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17837489765:ℕ).primeCounting=790819044 := c2032 h0 h1
theorem rank560597FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17838126140:ℕ).primeCounting=790845927 := c2039 h0 h1
end ConfirmedCensus17643724800To18147041280
