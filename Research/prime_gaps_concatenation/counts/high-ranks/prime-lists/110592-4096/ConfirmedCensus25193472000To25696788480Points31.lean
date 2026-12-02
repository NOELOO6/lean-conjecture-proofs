module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c2016 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409863680=1109099032 :=
  positive_midpoint (a:=25406914560) (b:=25409863680) (c:=25413304320) (lo:=1108975755) (mid:=1109099032) (hi:=1109242332) (u:=123277) (v:=143300) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408266240=1109032398 :=
  positive_midpoint (a:=25406914560) (b:=25408266240) (c:=25409863680) (lo:=1108975755) (mid:=1109032398) (hi:=1109099032) (u:=56643) (v:=66634) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407601447=1109004504 :=
  positive_midpoint (a:=25406914560) (b:=25407601447) (c:=25408266240) (lo:=1108975755) (mid:=1109004504) (hi:=1109032398) (u:=28749) (v:=27894) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407283200=1108991301 :=
  positive_midpoint (a:=25406914560) (b:=25407283200) (c:=25407601447) (lo:=1108975755) (mid:=1108991301) (hi:=1109004504) (u:=15546) (v:=13203) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407037440=1108980906 :=
  positive_midpoint (a:=25406914560) (b:=25407037440) (c:=25407283200) (lo:=1108975755) (mid:=1108980906) (hi:=1108991301) (u:=5151) (v:=10395) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25406955917=1108977494 :=
  positive_midpoint (a:=25406914560) (b:=25406955917) (c:=25407037440) (lo:=1108975755) (mid:=1108977494) (hi:=1108980906) (u:=1739) (v:=3412) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407160320=1108986128 :=
  positive_midpoint (a:=25407037440) (b:=25407160320) (c:=25407283200) (lo:=1108980906) (mid:=1108986128) (hi:=1108991301) (u:=5222) (v:=5173) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407406080=1108996425 :=
  positive_midpoint (a:=25407283200) (b:=25407406080) (c:=25407601447) (lo:=1108991301) (mid:=1108996425) (hi:=1109004504) (u:=5124) (v:=8079) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407343231=1108993848 :=
  positive_midpoint (a:=25407283200) (b:=25407343231) (c:=25407406080) (lo:=1108991301) (mid:=1108993848) (hi:=1108996425) (u:=2547) (v:=2577) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407528960=1109001515 :=
  positive_midpoint (a:=25407406080) (b:=25407528960) (c:=25407601447) (lo:=1108996425) (mid:=1109001515) (hi:=1109004504) (u:=5090) (v:=2989) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407897600=1109016886 :=
  positive_midpoint (a:=25407601447) (b:=25407897600) (c:=25408266240) (lo:=1109004504) (mid:=1109016886) (hi:=1109032398) (u:=12382) (v:=15512) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407730557=1109009969 :=
  positive_midpoint (a:=25407601447) (b:=25407730557) (c:=25407897600) (lo:=1109004504) (mid:=1109009969) (hi:=1109016886) (u:=5465) (v:=6917) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407651840=1109006664 :=
  positive_midpoint (a:=25407601447) (b:=25407651840) (c:=25407730557) (lo:=1109004504) (mid:=1109006664) (hi:=1109009969) (u:=2160) (v:=3305) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407774720=1109011788 :=
  positive_midpoint (a:=25407730557) (b:=25407774720) (c:=25407897600) (lo:=1109009969) (mid:=1109011788) (hi:=1109016886) (u:=1819) (v:=5098) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408020480=1109022013 :=
  positive_midpoint (a:=25407897600) (b:=25408020480) (c:=25408266240) (lo:=1109016886) (mid:=1109022013) (hi:=1109032398) (u:=5127) (v:=10385) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25407988780=1109020662 :=
  positive_midpoint (a:=25407897600) (b:=25407988780) (c:=25408020480) (lo:=1109016886) (mid:=1109020662) (hi:=1109022013) (u:=3776) (v:=1351) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408143360=1109027187 :=
  positive_midpoint (a:=25408020480) (b:=25408143360) (c:=25408266240) (lo:=1109022013) (mid:=1109027187) (hi:=1109032398) (u:=5174) (v:=5211) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409126400=1109068407 :=
  positive_midpoint (a:=25408266240) (b:=25409126400) (c:=25409863680) (lo:=1109032398) (mid:=1109068407) (hi:=1109099032) (u:=36009) (v:=30625) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408634880=1109047801 :=
  positive_midpoint (a:=25408266240) (b:=25408634880) (c:=25409126400) (lo:=1109032398) (mid:=1109047801) (hi:=1109068407) (u:=15403) (v:=20606) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408389120=1109037575 :=
  positive_midpoint (a:=25408266240) (b:=25408389120) (c:=25408634880) (lo:=1109032398) (mid:=1109037575) (hi:=1109047801) (u:=5177) (v:=10226) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408376126=1109037009 :=
  positive_midpoint (a:=25408266240) (b:=25408376126) (c:=25408389120) (lo:=1109032398) (mid:=1109037009) (hi:=1109037575) (u:=4611) (v:=566) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408512000=1109042711 :=
  positive_midpoint (a:=25408389120) (b:=25408512000) (c:=25408634880) (lo:=1109037575) (mid:=1109042711) (hi:=1109047801) (u:=5136) (v:=5090) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408880640=1109058075 :=
  positive_midpoint (a:=25408634880) (b:=25408880640) (c:=25409126400) (lo:=1109047801) (mid:=1109058075) (hi:=1109068407) (u:=10274) (v:=10332) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25408757760=1109052971 :=
  positive_midpoint (a:=25408634880) (b:=25408757760) (c:=25408880640) (lo:=1109047801) (mid:=1109052971) (hi:=1109058075) (u:=5170) (v:=5104) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409003520=1109063221 :=
  positive_midpoint (a:=25408880640) (b:=25409003520) (c:=25409126400) (lo:=1109058075) (mid:=1109063221) (hi:=1109068407) (u:=5146) (v:=5186) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409495040=1109083638 :=
  positive_midpoint (a:=25409126400) (b:=25409495040) (c:=25409863680) (lo:=1109068407) (mid:=1109083638) (hi:=1109099032) (u:=15231) (v:=15394) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409279978=1109074733 :=
  positive_midpoint (a:=25409126400) (b:=25409279978) (c:=25409495040) (lo:=1109068407) (mid:=1109074733) (hi:=1109083638) (u:=6326) (v:=8905) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409249280=1109073476 :=
  positive_midpoint (a:=25409126400) (b:=25409249280) (c:=25409279978) (lo:=1109068407) (mid:=1109073476) (hi:=1109074733) (u:=5069) (v:=1257) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409372160=1109078544 :=
  positive_midpoint (a:=25409279978) (b:=25409372160) (c:=25409495040) (lo:=1109074733) (mid:=1109078544) (hi:=1109083638) (u:=3811) (v:=5094) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409667363=1109090790 :=
  positive_midpoint (a:=25409495040) (b:=25409667363) (c:=25409863680) (lo:=1109083638) (mid:=1109090790) (hi:=1109099032) (u:=7152) (v:=8242) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409617920=1109088697 :=
  positive_midpoint (a:=25409495040) (b:=25409617920) (c:=25409667363) (lo:=1109083638) (mid:=1109088697) (hi:=1109090790) (u:=5059) (v:=2093) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409740800=1109093899 :=
  positive_midpoint (a:=25409667363) (b:=25409740800) (c:=25409863680) (lo:=1109090790) (mid:=1109093899) (hi:=1109099032) (u:=3109) (v:=5133) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411584000=1109170998 :=
  positive_midpoint (a:=25409863680) (b:=25411584000) (c:=25413304320) (lo:=1109099032) (mid:=1109170998) (hi:=1109242332) (u:=71966) (v:=71334) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410600960=1109129848 :=
  positive_midpoint (a:=25409863680) (b:=25410600960) (c:=25411584000) (lo:=1109099032) (mid:=1109129848) (hi:=1109170998) (u:=30816) (v:=41150) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410313030=1109117821 :=
  positive_midpoint (a:=25409863680) (b:=25410313030) (c:=25410600960) (lo:=1109099032) (mid:=1109117821) (hi:=1109129848) (u:=18789) (v:=12027) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410109440=1109109281 :=
  positive_midpoint (a:=25409863680) (b:=25410109440) (c:=25410313030) (lo:=1109099032) (mid:=1109109281) (hi:=1109117821) (u:=10249) (v:=8540) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25409986560=1109104089 :=
  positive_midpoint (a:=25409863680) (b:=25409986560) (c:=25410109440) (lo:=1109099032) (mid:=1109104089) (hi:=1109109281) (u:=5057) (v:=5192) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410232320=1109114411 :=
  positive_midpoint (a:=25410109440) (b:=25410232320) (c:=25410313030) (lo:=1109109281) (mid:=1109114411) (hi:=1109117821) (u:=5130) (v:=3410) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410442168=1109123270 :=
  positive_midpoint (a:=25410313030) (b:=25410442168) (c:=25410600960) (lo:=1109117821) (mid:=1109123270) (hi:=1109129848) (u:=5449) (v:=6578) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410355200=1109119650 :=
  positive_midpoint (a:=25410313030) (b:=25410355200) (c:=25410442168) (lo:=1109117821) (mid:=1109119650) (hi:=1109123270) (u:=1829) (v:=3620) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410478080=1109124731 :=
  positive_midpoint (a:=25410442168) (b:=25410478080) (c:=25410600960) (lo:=1109123270) (mid:=1109124731) (hi:=1109129848) (u:=1461) (v:=5117) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411092480=1109150364 :=
  positive_midpoint (a:=25410600960) (b:=25411092480) (c:=25411584000) (lo:=1109129848) (mid:=1109150364) (hi:=1109170998) (u:=20516) (v:=20634) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410846720=1109140217 :=
  positive_midpoint (a:=25410600960) (b:=25410846720) (c:=25411092480) (lo:=1109129848) (mid:=1109140217) (hi:=1109150364) (u:=10369) (v:=10147) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410723840=1109134991 :=
  positive_midpoint (a:=25410600960) (b:=25410723840) (c:=25410846720) (lo:=1109129848) (mid:=1109134991) (hi:=1109140217) (u:=5143) (v:=5226) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25410969600=1109145311 :=
  positive_midpoint (a:=25410846720) (b:=25410969600) (c:=25411092480) (lo:=1109140217) (mid:=1109145311) (hi:=1109150364) (u:=5094) (v:=5053) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411338240=1109160677 :=
  positive_midpoint (a:=25411092480) (b:=25411338240) (c:=25411584000) (lo:=1109150364) (mid:=1109160677) (hi:=1109170998) (u:=10313) (v:=10321) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411215360=1109155487 :=
  positive_midpoint (a:=25411092480) (b:=25411215360) (c:=25411338240) (lo:=1109150364) (mid:=1109155487) (hi:=1109160677) (u:=5123) (v:=5190) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411461120=1109165829 :=
  positive_midpoint (a:=25411338240) (b:=25411461120) (c:=25411584000) (lo:=1109160677) (mid:=1109165829) (hi:=1109170998) (u:=5152) (v:=5169) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412321280=1109201627 :=
  positive_midpoint (a:=25411584000) (b:=25412321280) (c:=25413304320) (lo:=1109170998) (mid:=1109201627) (hi:=1109242332) (u:=30629) (v:=40705) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411862766=1109182646 :=
  positive_midpoint (a:=25411584000) (b:=25411862766) (c:=25412321280) (lo:=1109170998) (mid:=1109182646) (hi:=1109201627) (u:=11648) (v:=18981) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411706880=1109176111 :=
  positive_midpoint (a:=25411584000) (b:=25411706880) (c:=25411862766) (lo:=1109170998) (mid:=1109176111) (hi:=1109182646) (u:=5113) (v:=6535) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411604464=1109171846 :=
  positive_midpoint (a:=25411584000) (b:=25411604464) (c:=25411706880) (lo:=1109170998) (mid:=1109171846) (hi:=1109176111) (u:=848) (v:=4265) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411829760=1109181279 :=
  positive_midpoint (a:=25411706880) (b:=25411829760) (c:=25411862766) (lo:=1109176111) (mid:=1109181279) (hi:=1109182646) (u:=5168) (v:=1367) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412075520=1109191418 :=
  positive_midpoint (a:=25411862766) (b:=25412075520) (c:=25412321280) (lo:=1109182646) (mid:=1109191418) (hi:=1109201627) (u:=8772) (v:=10209) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25411952640=1109186371 :=
  positive_midpoint (a:=25411862766) (b:=25411952640) (c:=25412075520) (lo:=1109182646) (mid:=1109186371) (hi:=1109191418) (u:=3725) (v:=5047) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412198400=1109196505 :=
  positive_midpoint (a:=25412075520) (b:=25412198400) (c:=25412321280) (lo:=1109191418) (mid:=1109196505) (hi:=1109201627) (u:=5087) (v:=5122) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412812800=1109222032 :=
  positive_midpoint (a:=25412321280) (b:=25412812800) (c:=25413304320) (lo:=1109201627) (mid:=1109222032) (hi:=1109242332) (u:=20405) (v:=20300) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412567040=1109211913 :=
  positive_midpoint (a:=25412321280) (b:=25412567040) (c:=25412812800) (lo:=1109201627) (mid:=1109211913) (hi:=1109222032) (u:=10286) (v:=10119) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412444160=1109206756 :=
  positive_midpoint (a:=25412321280) (b:=25412444160) (c:=25412567040) (lo:=1109201627) (mid:=1109206756) (hi:=1109211913) (u:=5129) (v:=5157) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412689920=1109216966 :=
  positive_midpoint (a:=25412567040) (b:=25412689920) (c:=25412812800) (lo:=1109211913) (mid:=1109216966) (hi:=1109222032) (u:=5053) (v:=5066) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25413058560=1109232183 :=
  positive_midpoint (a:=25412812800) (b:=25413058560) (c:=25413304320) (lo:=1109222032) (mid:=1109232183) (hi:=1109242332) (u:=10151) (v:=10149) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25412935680=1109227117 :=
  positive_midpoint (a:=25412812800) (b:=25412935680) (c:=25413058560) (lo:=1109222032) (mid:=1109227117) (hi:=1109232183) (u:=5085) (v:=5066) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25413181440=1109237324 :=
  positive_midpoint (a:=25413058560) (b:=25413181440) (c:=25413304320) (lo:=1109232183) (mid:=1109237324) (hi:=1109242332) (u:=5141) (v:=5008) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank393593FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25406955916:ℕ).primeCounting=1108977494 := c1985 h0 h1
theorem rank393587FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25407343230:ℕ).primeCounting=1108993848 := c1989 h0 h1
theorem rank393583FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25407601446:ℕ).primeCounting=1109004504 := c1992 h0 h1
theorem rank393581FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25407730556:ℕ).primeCounting=1109009969 := c1994 h0 h1
theorem rank393577FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25407988779:ℕ).primeCounting=1109020662 := c1997 h0 h1
theorem rank393571FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25408376125:ℕ).primeCounting=1109037009 := c2001 h0 h1
theorem rank393557FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25409279977:ℕ).primeCounting=1109074733 := c2010 h0 h1
theorem rank393551FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25409667362:ℕ).primeCounting=1109090790 := c2014 h0 h1
theorem rank393541FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25410313029:ℕ).primeCounting=1109117821 := c2020 h0 h1
theorem rank393539FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25410442167:ℕ).primeCounting=1109123270 := c2022 h0 h1
theorem rank393521FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25411604463:ℕ).primeCounting=1109171846 := c2033 h0 h1
theorem rank393517FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25411862765:ℕ).primeCounting=1109182646 := c2036 h0 h1
end ConfirmedCensus25193472000To25696788480
