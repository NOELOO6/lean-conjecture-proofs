module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c2016 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442662400=1276895653 :=
  positive_midpoint (a:=29439467520) (b:=29442662400) (c:=29446103040) (lo:=1276763079) (mid:=1276895653) (hi:=1277038433) (u:=132574) (v:=142780) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441064960=1276829337 :=
  positive_midpoint (a:=29439467520) (b:=29441064960) (c:=29442662400) (lo:=1276763079) (mid:=1276829337) (hi:=1276895653) (u:=66258) (v:=66316) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440204800=1276793730 :=
  positive_midpoint (a:=29439467520) (b:=29440204800) (c:=29441064960) (lo:=1276763079) (mid:=1276793730) (hi:=1276829337) (u:=30651) (v:=35607) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439836160=1276778395 :=
  positive_midpoint (a:=29439467520) (b:=29439836160) (c:=29440204800) (lo:=1276763079) (mid:=1276778395) (hi:=1276793730) (u:=15316) (v:=15335) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439590400=1276768239 :=
  positive_midpoint (a:=29439467520) (b:=29439590400) (c:=29439836160) (lo:=1276763079) (mid:=1276768239) (hi:=1276778395) (u:=5160) (v:=10156) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439559114=1276766925 :=
  positive_midpoint (a:=29439467520) (b:=29439559114) (c:=29439590400) (lo:=1276763079) (mid:=1276766925) (hi:=1276768239) (u:=3846) (v:=1314) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439713280=1276773314 :=
  positive_midpoint (a:=29439590400) (b:=29439713280) (c:=29439836160) (lo:=1276768239) (mid:=1276773314) (hi:=1276778395) (u:=5075) (v:=5081) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440079135=1276788534 :=
  positive_midpoint (a:=29439836160) (b:=29440079135) (c:=29440204800) (lo:=1276778395) (mid:=1276788534) (hi:=1276793730) (u:=10139) (v:=5196) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439959040=1276783534 :=
  positive_midpoint (a:=29439836160) (b:=29439959040) (c:=29440079135) (lo:=1276778395) (mid:=1276783534) (hi:=1276788534) (u:=5139) (v:=5000) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440081920=1276788654 :=
  positive_midpoint (a:=29440079135) (b:=29440081920) (c:=29440204800) (lo:=1276788534) (mid:=1276788654) (hi:=1276793730) (u:=120) (v:=5076) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440573440=1276809009 :=
  positive_midpoint (a:=29440204800) (b:=29440573440) (c:=29441064960) (lo:=1276793730) (mid:=1276809009) (hi:=1276829337) (u:=15279) (v:=20328) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440327680=1276798887 :=
  positive_midpoint (a:=29440204800) (b:=29440327680) (c:=29440573440) (lo:=1276793730) (mid:=1276798887) (hi:=1276809009) (u:=5157) (v:=10122) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440252480=1276795757 :=
  positive_midpoint (a:=29440204800) (b:=29440252480) (c:=29440327680) (lo:=1276793730) (mid:=1276795757) (hi:=1276798887) (u:=2027) (v:=3130) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440450560=1276803949 :=
  positive_midpoint (a:=29440327680) (b:=29440450560) (c:=29440573440) (lo:=1276798887) (mid:=1276803949) (hi:=1276809009) (u:=5062) (v:=5060) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440819200=1276819280 :=
  positive_midpoint (a:=29440573440) (b:=29440819200) (c:=29441064960) (lo:=1276809009) (mid:=1276819280) (hi:=1276829337) (u:=10271) (v:=10057) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440696320=1276814198 :=
  positive_midpoint (a:=29440573440) (b:=29440696320) (c:=29440819200) (lo:=1276809009) (mid:=1276814198) (hi:=1276819280) (u:=5189) (v:=5082) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29440942080=1276824348 :=
  positive_midpoint (a:=29440819200) (b:=29440942080) (c:=29441064960) (lo:=1276819280) (mid:=1276824348) (hi:=1276829337) (u:=5068) (v:=4989) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441812674=1276860383 :=
  positive_midpoint (a:=29441064960) (b:=29441812674) (c:=29442662400) (lo:=1276829337) (mid:=1276860383) (hi:=1276895653) (u:=31046) (v:=35270) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441433600=1276844612 :=
  positive_midpoint (a:=29441064960) (b:=29441433600) (c:=29441812674) (lo:=1276829337) (mid:=1276844612) (hi:=1276860383) (u:=15275) (v:=15771) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441292591=1276838802 :=
  positive_midpoint (a:=29441064960) (b:=29441292591) (c:=29441433600) (lo:=1276829337) (mid:=1276838802) (hi:=1276844612) (u:=9465) (v:=5810) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441187840=1276834444 :=
  positive_midpoint (a:=29441064960) (b:=29441187840) (c:=29441292591) (lo:=1276829337) (mid:=1276834444) (hi:=1276838802) (u:=5107) (v:=4358) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441310720=1276839548 :=
  positive_midpoint (a:=29441292591) (b:=29441310720) (c:=29441433600) (lo:=1276838802) (mid:=1276839548) (hi:=1276844612) (u:=746) (v:=5064) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441679360=1276854823 :=
  positive_midpoint (a:=29441433600) (b:=29441679360) (c:=29441812674) (lo:=1276844612) (mid:=1276854823) (hi:=1276860383) (u:=10211) (v:=5560) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441556480=1276849637 :=
  positive_midpoint (a:=29441433600) (b:=29441556480) (c:=29441679360) (lo:=1276844612) (mid:=1276849637) (hi:=1276854823) (u:=5025) (v:=5186) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441802240=1276859944 :=
  positive_midpoint (a:=29441679360) (b:=29441802240) (c:=29441812674) (lo:=1276854823) (mid:=1276859944) (hi:=1276860383) (u:=5121) (v:=439) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442170880=1276875157 :=
  positive_midpoint (a:=29441812674) (b:=29442170880) (c:=29442662400) (lo:=1276860383) (mid:=1276875157) (hi:=1276895653) (u:=14774) (v:=20496) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442048000=1276870112 :=
  positive_midpoint (a:=29441812674) (b:=29442048000) (c:=29442170880) (lo:=1276860383) (mid:=1276870112) (hi:=1276875157) (u:=9729) (v:=5045) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29441925120=1276865022 :=
  positive_midpoint (a:=29441812674) (b:=29441925120) (c:=29442048000) (lo:=1276860383) (mid:=1276865022) (hi:=1276870112) (u:=4639) (v:=5090) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442159406=1276874710 :=
  positive_midpoint (a:=29442048000) (b:=29442159406) (c:=29442170880) (lo:=1276870112) (mid:=1276874710) (hi:=1276875157) (u:=4598) (v:=447) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442416640=1276885384 :=
  positive_midpoint (a:=29442170880) (b:=29442416640) (c:=29442662400) (lo:=1276875157) (mid:=1276885384) (hi:=1276895653) (u:=10227) (v:=10269) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442293760=1276880323 :=
  positive_midpoint (a:=29442170880) (b:=29442293760) (c:=29442416640) (lo:=1276875157) (mid:=1276880323) (hi:=1276885384) (u:=5166) (v:=5061) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442539520=1276890516 :=
  positive_midpoint (a:=29442416640) (b:=29442539520) (c:=29442662400) (lo:=1276885384) (mid:=1276890516) (hi:=1276895653) (u:=5132) (v:=5137) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444382720=1276967207 :=
  positive_midpoint (a:=29442662400) (b:=29444382720) (c:=29446103040) (lo:=1276895653) (mid:=1276967207) (hi:=1277038433) (u:=71554) (v:=71226) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443522560=1276931415 :=
  positive_midpoint (a:=29442662400) (b:=29443522560) (c:=29444382720) (lo:=1276895653) (mid:=1276931415) (hi:=1276967207) (u:=35762) (v:=35792) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443153920=1276916002 :=
  positive_midpoint (a:=29442662400) (b:=29443153920) (c:=29443522560) (lo:=1276895653) (mid:=1276916002) (hi:=1276931415) (u:=20349) (v:=15413) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442908160=1276905867 :=
  positive_midpoint (a:=29442662400) (b:=29442908160) (c:=29443153920) (lo:=1276895653) (mid:=1276905867) (hi:=1276916002) (u:=10214) (v:=10135) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29442785280=1276900739 :=
  positive_midpoint (a:=29442662400) (b:=29442785280) (c:=29442908160) (lo:=1276895653) (mid:=1276900739) (hi:=1276905867) (u:=5086) (v:=5128) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443031040=1276910918 :=
  positive_midpoint (a:=29442908160) (b:=29443031040) (c:=29443153920) (lo:=1276905867) (mid:=1276910918) (hi:=1276916002) (u:=5051) (v:=5084) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443276800=1276921063 :=
  positive_midpoint (a:=29443153920) (b:=29443276800) (c:=29443522560) (lo:=1276916002) (mid:=1276921063) (hi:=1276931415) (u:=5061) (v:=10352) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443199652=1276917901 :=
  positive_midpoint (a:=29443153920) (b:=29443199652) (c:=29443276800) (lo:=1276916002) (mid:=1276917901) (hi:=1276921063) (u:=1899) (v:=3162) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443399680=1276926251 :=
  positive_midpoint (a:=29443276800) (b:=29443399680) (c:=29443522560) (lo:=1276921063) (mid:=1276926251) (hi:=1276931415) (u:=5188) (v:=5164) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443891200=1276946787 :=
  positive_midpoint (a:=29443522560) (b:=29443891200) (c:=29444382720) (lo:=1276931415) (mid:=1276946787) (hi:=1276967207) (u:=15372) (v:=20420) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443719802=1276939727 :=
  positive_midpoint (a:=29443522560) (b:=29443719802) (c:=29443891200) (lo:=1276931415) (mid:=1276939727) (hi:=1276946787) (u:=8312) (v:=7060) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443645440=1276936581 :=
  positive_midpoint (a:=29443522560) (b:=29443645440) (c:=29443719802) (lo:=1276931415) (mid:=1276936581) (hi:=1276939727) (u:=5166) (v:=3146) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29443768320=1276941727 :=
  positive_midpoint (a:=29443719802) (b:=29443768320) (c:=29443891200) (lo:=1276939727) (mid:=1276941727) (hi:=1276946787) (u:=2000) (v:=5060) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444136960=1276956947 :=
  positive_midpoint (a:=29443891200) (b:=29444136960) (c:=29444382720) (lo:=1276946787) (mid:=1276956947) (hi:=1276967207) (u:=10160) (v:=10260) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444014080=1276951847 :=
  positive_midpoint (a:=29443891200) (b:=29444014080) (c:=29444136960) (lo:=1276946787) (mid:=1276951847) (hi:=1276956947) (u:=5060) (v:=5100) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444259840=1276961993 :=
  positive_midpoint (a:=29444136960) (b:=29444259840) (c:=29444382720) (lo:=1276956947) (mid:=1276961993) (hi:=1276967207) (u:=5046) (v:=5214) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445242880=1277002803 :=
  positive_midpoint (a:=29444382720) (b:=29445242880) (c:=29446103040) (lo:=1276967207) (mid:=1277002803) (hi:=1277038433) (u:=35596) (v:=35630) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444874240=1276987444 :=
  positive_midpoint (a:=29444382720) (b:=29444874240) (c:=29445242880) (lo:=1276967207) (mid:=1276987444) (hi:=1277002803) (u:=20237) (v:=15359) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444628480=1276977277 :=
  positive_midpoint (a:=29444382720) (b:=29444628480) (c:=29444874240) (lo:=1276967207) (mid:=1276977277) (hi:=1276987444) (u:=10070) (v:=10167) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444505600=1276972234 :=
  positive_midpoint (a:=29444382720) (b:=29444505600) (c:=29444628480) (lo:=1276967207) (mid:=1276972234) (hi:=1276977277) (u:=5027) (v:=5043) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444751360=1276982369 :=
  positive_midpoint (a:=29444628480) (b:=29444751360) (c:=29444874240) (lo:=1276977277) (mid:=1276982369) (hi:=1276987444) (u:=5092) (v:=5075) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444997120=1276992587 :=
  positive_midpoint (a:=29444874240) (b:=29444997120) (c:=29445242880) (lo:=1276987444) (mid:=1276992587) (hi:=1277002803) (u:=5143) (v:=10216) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29444933558=1276989926 :=
  positive_midpoint (a:=29444874240) (b:=29444933558) (c:=29444997120) (lo:=1276987444) (mid:=1276989926) (hi:=1276992587) (u:=2482) (v:=2661) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445120000=1276997678 :=
  positive_midpoint (a:=29444997120) (b:=29445120000) (c:=29445242880) (lo:=1276992587) (mid:=1276997678) (hi:=1277002803) (u:=5091) (v:=5125) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445611520=1277018016 :=
  positive_midpoint (a:=29445242880) (b:=29445611520) (c:=29446103040) (lo:=1277002803) (mid:=1277018016) (hi:=1277038433) (u:=15213) (v:=20417) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445365760=1277007856 :=
  positive_midpoint (a:=29445242880) (b:=29445365760) (c:=29445611520) (lo:=1277002803) (mid:=1277007856) (hi:=1277018016) (u:=5053) (v:=10160) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445280364=1277004343 :=
  positive_midpoint (a:=29445242880) (b:=29445280364) (c:=29445365760) (lo:=1277002803) (mid:=1277004343) (hi:=1277007856) (u:=1540) (v:=3513) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445488640=1277012921 :=
  positive_midpoint (a:=29445365760) (b:=29445488640) (c:=29445611520) (lo:=1277007856) (mid:=1277012921) (hi:=1277018016) (u:=5065) (v:=5095) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445857280=1277028130 :=
  positive_midpoint (a:=29445611520) (b:=29445857280) (c:=29446103040) (lo:=1277018016) (mid:=1277028130) (hi:=1277038433) (u:=10114) (v:=10303) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445734400=1277023106 :=
  positive_midpoint (a:=29445611520) (b:=29445734400) (c:=29445857280) (lo:=1277018016) (mid:=1277023106) (hi:=1277028130) (u:=5090) (v:=5024) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29445980160=1277033264 :=
  positive_midpoint (a:=29445857280) (b:=29445980160) (c:=29446103040) (lo:=1277028130) (mid:=1277033264) (hi:=1277038433) (u:=5134) (v:=5169) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank339679FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29439559113:ℕ).primeCounting=1276766925 := c1985 h0 h1
theorem rank339673FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29440079134:ℕ).primeCounting=1276788534 := c1990 h0 h1
theorem rank339671FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29440252479:ℕ).primeCounting=1276795757 := c1993 h0 h1
theorem rank339659FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29441292590:ℕ).primeCounting=1276838802 := c2002 h0 h1
theorem rank339653FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29441812673:ℕ).primeCounting=1276860383 := c2008 h0 h1
theorem rank339649FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29442159405:ℕ).primeCounting=1276874710 := c2011 h0 h1
theorem rank339637FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29443199651:ℕ).primeCounting=1276917901 := c2021 h0 h1
theorem rank339631FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29443719801:ℕ).primeCounting=1276939727 := c2026 h0 h1
theorem rank339617FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29444933557:ℕ).primeCounting=1276989926 := c2037 h0 h1
theorem rank339613FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29445280363:ℕ).primeCounting=1277004343 := c2041 h0 h1
end ConfirmedCensus29220003840To29723320320
