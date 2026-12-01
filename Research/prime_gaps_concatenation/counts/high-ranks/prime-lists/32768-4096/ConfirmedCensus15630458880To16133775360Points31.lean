module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c2016 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812321280=704810735 :=
  positive_midpoint (a:=15809372160) (b:=15812321280) (c:=15814778880) (lo:=704685102) (mid:=704810735) (hi:=704915336) (u:=125633) (v:=104601) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810723840=704742920 :=
  positive_midpoint (a:=15809372160) (b:=15810723840) (c:=15812321280) (lo:=704685102) (mid:=704742920) (hi:=704810735) (u:=57818) (v:=67815) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810201691=704720722 :=
  positive_midpoint (a:=15809372160) (b:=15810201691) (c:=15810723840) (lo:=704685102) (mid:=704720722) (hi:=704742920) (u:=35620) (v:=22198) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809751772=704701413 :=
  positive_midpoint (a:=15809372160) (b:=15809751772) (c:=15810201691) (lo:=704685102) (mid:=704701413) (hi:=704720722) (u:=16311) (v:=19309) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809617920=704695723 :=
  positive_midpoint (a:=15809372160) (b:=15809617920) (c:=15809751772) (lo:=704685102) (mid:=704695723) (hi:=704701413) (u:=10621) (v:=5690) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809495040=704690438 :=
  positive_midpoint (a:=15809372160) (b:=15809495040) (c:=15809617920) (lo:=704685102) (mid:=704690438) (hi:=704695723) (u:=5336) (v:=5285) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809740800=704700960 :=
  positive_midpoint (a:=15809617920) (b:=15809740800) (c:=15809751772) (lo:=704695723) (mid:=704700960) (hi:=704701413) (u:=5237) (v:=453) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809986560=704711532 :=
  positive_midpoint (a:=15809751772) (b:=15809986560) (c:=15810201691) (lo:=704701413) (mid:=704711532) (hi:=704720722) (u:=10119) (v:=9190) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809863680=704706237 :=
  positive_midpoint (a:=15809751772) (b:=15809863680) (c:=15809986560) (lo:=704701413) (mid:=704706237) (hi:=704711532) (u:=4824) (v:=5295) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810109440=704716813 :=
  positive_midpoint (a:=15809986560) (b:=15810109440) (c:=15810201691) (lo:=704711532) (mid:=704716813) (hi:=704720722) (u:=5281) (v:=3909) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810355200=704727275 :=
  positive_midpoint (a:=15810201691) (b:=15810355200) (c:=15810723840) (lo:=704720722) (mid:=704727275) (hi:=704742920) (u:=6553) (v:=15645) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810251684=704722856 :=
  positive_midpoint (a:=15810201691) (b:=15810251684) (c:=15810355200) (lo:=704720722) (mid:=704722856) (hi:=704727275) (u:=2134) (v:=4419) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810232320=704722030 :=
  positive_midpoint (a:=15810201691) (b:=15810232320) (c:=15810251684) (lo:=704720722) (mid:=704722030) (hi:=704722856) (u:=1308) (v:=826) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810351670=704727114 :=
  positive_midpoint (a:=15810251684) (b:=15810351670) (c:=15810355200) (lo:=704722856) (mid:=704727114) (hi:=704727275) (u:=4258) (v:=161) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810600960=704737733 :=
  positive_midpoint (a:=15810355200) (b:=15810600960) (c:=15810723840) (lo:=704727275) (mid:=704737733) (hi:=704742920) (u:=10458) (v:=5187) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810478080=704732540 :=
  positive_midpoint (a:=15810355200) (b:=15810478080) (c:=15810600960) (lo:=704727275) (mid:=704732540) (hi:=704737733) (u:=5265) (v:=5193) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810701632=704741976 :=
  positive_midpoint (a:=15810600960) (b:=15810701632) (c:=15810723840) (lo:=704737733) (mid:=704741976) (hi:=704742920) (u:=4243) (v:=944) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811461120=704774193 :=
  positive_midpoint (a:=15810723840) (b:=15811461120) (c:=15812321280) (lo:=704742920) (mid:=704774193) (hi:=704810735) (u:=31273) (v:=36542) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811092480=704758543 :=
  positive_midpoint (a:=15810723840) (b:=15811092480) (c:=15811461120) (lo:=704742920) (mid:=704758543) (hi:=704774193) (u:=15623) (v:=15650) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810951614=704752552 :=
  positive_midpoint (a:=15810723840) (b:=15810951614) (c:=15811092480) (lo:=704742920) (mid:=704752552) (hi:=704758543) (u:=9632) (v:=5991) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810846720=704748198 :=
  positive_midpoint (a:=15810723840) (b:=15810846720) (c:=15810951614) (lo:=704742920) (mid:=704748198) (hi:=704752552) (u:=5278) (v:=4354) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15810969600=704753340 :=
  positive_midpoint (a:=15810951614) (b:=15810969600) (c:=15811092480) (lo:=704752552) (mid:=704753340) (hi:=704758543) (u:=788) (v:=5203) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811301603=704767397 :=
  positive_midpoint (a:=15811092480) (b:=15811301603) (c:=15811461120) (lo:=704758543) (mid:=704767397) (hi:=704774193) (u:=8854) (v:=6796) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811215360=704763714 :=
  positive_midpoint (a:=15811092480) (b:=15811215360) (c:=15811301603) (lo:=704758543) (mid:=704763714) (hi:=704767397) (u:=5171) (v:=3683) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811338240=704768977 :=
  positive_midpoint (a:=15811301603) (b:=15811338240) (c:=15811461120) (lo:=704767397) (mid:=704768977) (hi:=704774193) (u:=1580) (v:=5216) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811829760=704789814 :=
  positive_midpoint (a:=15811461120) (b:=15811829760) (c:=15812321280) (lo:=704774193) (mid:=704789814) (hi:=704810735) (u:=15621) (v:=20921) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811601605=704780153 :=
  positive_midpoint (a:=15811461120) (b:=15811601605) (c:=15811829760) (lo:=704774193) (mid:=704780153) (hi:=704789814) (u:=5960) (v:=9661) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811584000=704779422 :=
  positive_midpoint (a:=15811461120) (b:=15811584000) (c:=15811601605) (lo:=704774193) (mid:=704779422) (hi:=704780153) (u:=5229) (v:=731) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811706880=704784592 :=
  positive_midpoint (a:=15811601605) (b:=15811706880) (c:=15811829760) (lo:=704780153) (mid:=704784592) (hi:=704789814) (u:=4439) (v:=5222) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812075520=704800316 :=
  positive_midpoint (a:=15811829760) (b:=15812075520) (c:=15812321280) (lo:=704789814) (mid:=704800316) (hi:=704810735) (u:=10502) (v:=10419) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15811952640=704795012 :=
  positive_midpoint (a:=15811829760) (b:=15811952640) (c:=15812075520) (lo:=704789814) (mid:=704795012) (hi:=704800316) (u:=5198) (v:=5304) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812198400=704805508 :=
  positive_midpoint (a:=15812075520) (b:=15812198400) (c:=15812321280) (lo:=704800316) (mid:=704805508) (hi:=704810735) (u:=5192) (v:=5227) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813701941=704869437 :=
  positive_midpoint (a:=15812321280) (b:=15813701941) (c:=15814778880) (lo:=704810735) (mid:=704869437) (hi:=704915336) (u:=58702) (v:=45899) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813058560=704842039 :=
  positive_midpoint (a:=15812321280) (b:=15813058560) (c:=15813701941) (lo:=704810735) (mid:=704842039) (hi:=704869437) (u:=31304) (v:=27398) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812812800=704831560 :=
  positive_midpoint (a:=15812321280) (b:=15812812800) (c:=15813058560) (lo:=704810735) (mid:=704831560) (hi:=704842039) (u:=20825) (v:=10479) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812567040=704821131 :=
  positive_midpoint (a:=15812321280) (b:=15812567040) (c:=15812812800) (lo:=704810735) (mid:=704821131) (hi:=704831560) (u:=10396) (v:=10429) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812444160=704815874 :=
  positive_midpoint (a:=15812321280) (b:=15812444160) (c:=15812567040) (lo:=704810735) (mid:=704815874) (hi:=704821131) (u:=5139) (v:=5257) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812689920=704826332 :=
  positive_midpoint (a:=15812567040) (b:=15812689920) (c:=15812812800) (lo:=704821131) (mid:=704826332) (hi:=704831560) (u:=5201) (v:=5228) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812951757=704837497 :=
  positive_midpoint (a:=15812812800) (b:=15812951757) (c:=15813058560) (lo:=704831560) (mid:=704837497) (hi:=704842039) (u:=5937) (v:=4542) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15812935680=704836797 :=
  positive_midpoint (a:=15812812800) (b:=15812935680) (c:=15812951757) (lo:=704831560) (mid:=704836797) (hi:=704837497) (u:=5237) (v:=700) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813051777=704841741 :=
  positive_midpoint (a:=15812951757) (b:=15813051777) (c:=15813058560) (lo:=704837497) (mid:=704841741) (hi:=704842039) (u:=4244) (v:=298) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813427200=704857779 :=
  positive_midpoint (a:=15813058560) (b:=15813427200) (c:=15813701941) (lo:=704842039) (mid:=704857779) (hi:=704869437) (u:=15740) (v:=11658) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813251822=704850332 :=
  positive_midpoint (a:=15813058560) (b:=15813251822) (c:=15813427200) (lo:=704842039) (mid:=704850332) (hi:=704857779) (u:=8293) (v:=7447) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813181440=704847343 :=
  positive_midpoint (a:=15813058560) (b:=15813181440) (c:=15813251822) (lo:=704842039) (mid:=704847343) (hi:=704850332) (u:=5304) (v:=2989) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813304320=704852533 :=
  positive_midpoint (a:=15813251822) (b:=15813304320) (c:=15813427200) (lo:=704850332) (mid:=704852533) (hi:=704857779) (u:=2201) (v:=5246) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813550080=704862999 :=
  positive_midpoint (a:=15813427200) (b:=15813550080) (c:=15813701941) (lo:=704857779) (mid:=704862999) (hi:=704869437) (u:=5220) (v:=6438) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813501885=704860945 :=
  positive_midpoint (a:=15813427200) (b:=15813501885) (c:=15813550080) (lo:=704857779) (mid:=704860945) (hi:=704862999) (u:=3166) (v:=2054) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813672960=704868217 :=
  positive_midpoint (a:=15813550080) (b:=15813672960) (c:=15813701941) (lo:=704862999) (mid:=704868217) (hi:=704869437) (u:=5218) (v:=1220) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814287360=704894418 :=
  positive_midpoint (a:=15813701941) (b:=15814287360) (c:=15814778880) (lo:=704869437) (mid:=704894418) (hi:=704915336) (u:=24981) (v:=20918) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814002034=704882334 :=
  positive_midpoint (a:=15813701941) (b:=15814002034) (c:=15814287360) (lo:=704869437) (mid:=704882334) (hi:=704894418) (u:=12897) (v:=12084) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813918720=704878773 :=
  positive_midpoint (a:=15813701941) (b:=15813918720) (c:=15814002034) (lo:=704869437) (mid:=704878773) (hi:=704882334) (u:=9336) (v:=3561) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813795840=704873483 :=
  positive_midpoint (a:=15813701941) (b:=15813795840) (c:=15813918720) (lo:=704869437) (mid:=704873483) (hi:=704878773) (u:=4046) (v:=5290) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15813952018=704880183 :=
  positive_midpoint (a:=15813918720) (b:=15813952018) (c:=15814002034) (lo:=704878773) (mid:=704880183) (hi:=704882334) (u:=1410) (v:=2151) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814102068=704886584 :=
  positive_midpoint (a:=15814002034) (b:=15814102068) (c:=15814287360) (lo:=704882334) (mid:=704886584) (hi:=704894418) (u:=4250) (v:=7834) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814041600=704884001 :=
  positive_midpoint (a:=15814002034) (b:=15814041600) (c:=15814102068) (lo:=704882334) (mid:=704884001) (hi:=704886584) (u:=1667) (v:=2583) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814164480=704889258 :=
  positive_midpoint (a:=15814102068) (b:=15814164480) (c:=15814287360) (lo:=704886584) (mid:=704889258) (hi:=704894418) (u:=2674) (v:=5160) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814602255=704907900 :=
  positive_midpoint (a:=15814287360) (b:=15814602255) (c:=15814778880) (lo:=704894418) (mid:=704907900) (hi:=704915336) (u:=13482) (v:=7436) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814533120=704904945 :=
  positive_midpoint (a:=15814287360) (b:=15814533120) (c:=15814602255) (lo:=704894418) (mid:=704904945) (hi:=704907900) (u:=10527) (v:=2955) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814410240=704899691 :=
  positive_midpoint (a:=15814287360) (b:=15814410240) (c:=15814533120) (lo:=704894418) (mid:=704899691) (hi:=704904945) (u:=5273) (v:=5254) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814552235=704905765 :=
  positive_midpoint (a:=15814533120) (b:=15814552235) (c:=15814602255) (lo:=704904945) (mid:=704905765) (hi:=704907900) (u:=820) (v:=2135) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814702297=704912130 :=
  positive_midpoint (a:=15814602255) (b:=15814702297) (c:=15814778880) (lo:=704907900) (mid:=704912130) (hi:=704915336) (u:=4230) (v:=3206) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814656000=704910208 :=
  positive_midpoint (a:=15814602255) (b:=15814656000) (c:=15814702297) (lo:=704907900) (mid:=704910208) (hi:=704912130) (u:=2308) (v:=1922) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814752318=704914210 :=
  positive_midpoint (a:=15814702297) (b:=15814752318) (c:=15814778880) (lo:=704912130) (mid:=704914210) (hi:=704915336) (u:=2080) (v:=1126) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank632521FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15809751771:ℕ).primeCounting=704701413 := c1988 h0 h1
theorem rank632503FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15810201690:ℕ).primeCounting=704720722 := c1992 h0 h1
theorem rank632501FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15810251683:ℕ).primeCounting=704722856 := c1994 h0 h1
theorem rank632497FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15810351669:ℕ).primeCounting=704727114 := c1995 h0 h1
theorem rank632483FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15810701631:ℕ).primeCounting=704741976 := c1999 h0 h1
theorem rank632473FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15810951613:ℕ).primeCounting=704752552 := c2002 h0 h1
theorem rank632459FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15811301602:ℕ).primeCounting=704767397 := c2006 h0 h1
theorem rank632447FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15811601604:ℕ).primeCounting=704780153 := c2010 h0 h1
theorem rank632393FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15812951756:ℕ).primeCounting=704837497 := c2022 h0 h1
theorem rank632389FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15813051776:ℕ).primeCounting=704841741 := c2023 h0 h1
theorem rank632381FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15813251821:ℕ).primeCounting=704850332 := c2026 h0 h1
theorem rank632371FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15813501884:ℕ).primeCounting=704860945 := c2029 h0 h1
theorem rank632363FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15813701940:ℕ).primeCounting=704869437 := c2032 h0 h1
theorem rank632353FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15813952017:ℕ).primeCounting=704880183 := c2035 h0 h1
theorem rank632351FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814002033:ℕ).primeCounting=704882334 := c2036 h0 h1
theorem rank632347FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814102067:ℕ).primeCounting=704886584 := c2038 h0 h1
theorem rank632329FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814552234:ℕ).primeCounting=704905765 := c2043 h0 h1
theorem rank632327FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814602254:ℕ).primeCounting=704907900 := c2044 h0 h1
theorem rank632323FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814702296:ℕ).primeCounting=704912130 := c2046 h0 h1
theorem rank632321FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15814752317:ℕ).primeCounting=704914210 := c2047 h0 h1
end ConfirmedCensus15630458880To16133775360
