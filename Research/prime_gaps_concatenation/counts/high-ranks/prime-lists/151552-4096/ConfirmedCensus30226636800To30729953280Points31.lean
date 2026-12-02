module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c2016 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450948091=1318693921 :=
  positive_midpoint (a:=30447452160) (b:=30450948091) (c:=30454456320) (lo:=1318548930) (mid:=1318693921) (hi:=1318838950) (u:=144991) (v:=145029) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449172480=1318620165 :=
  positive_midpoint (a:=30447452160) (b:=30449172480) (c:=30450948091) (lo:=1318548930) (mid:=1318620165) (hi:=1318693921) (u:=71235) (v:=73756) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448312320=1318584488 :=
  positive_midpoint (a:=30447452160) (b:=30448312320) (c:=30449172480) (lo:=1318548930) (mid:=1318584488) (hi:=1318620165) (u:=35558) (v:=35677) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447943680=1318569382 :=
  positive_midpoint (a:=30447452160) (b:=30447943680) (c:=30448312320) (lo:=1318548930) (mid:=1318569382) (hi:=1318584488) (u:=20452) (v:=15106) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447697920=1318559130 :=
  positive_midpoint (a:=30447452160) (b:=30447697920) (c:=30447943680) (lo:=1318548930) (mid:=1318559130) (hi:=1318569382) (u:=10200) (v:=10252) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447575040=1318554059 :=
  positive_midpoint (a:=30447452160) (b:=30447575040) (c:=30447697920) (lo:=1318548930) (mid:=1318554059) (hi:=1318559130) (u:=5129) (v:=5071) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447820800=1318564273 :=
  positive_midpoint (a:=30447697920) (b:=30447820800) (c:=30447943680) (lo:=1318559130) (mid:=1318564273) (hi:=1318569382) (u:=5143) (v:=5109) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448066560=1318574415 :=
  positive_midpoint (a:=30447943680) (b:=30448066560) (c:=30448312320) (lo:=1318569382) (mid:=1318574415) (hi:=1318584488) (u:=5033) (v:=10073) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447981147=1318570904 :=
  positive_midpoint (a:=30447943680) (b:=30447981147) (c:=30448066560) (lo:=1318569382) (mid:=1318570904) (hi:=1318574415) (u:=1522) (v:=3511) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448189440=1318579482 :=
  positive_midpoint (a:=30448066560) (b:=30448189440) (c:=30448312320) (lo:=1318574415) (mid:=1318579482) (hi:=1318584488) (u:=5067) (v:=5006) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448722829=1318601500 :=
  positive_midpoint (a:=30448312320) (b:=30448722829) (c:=30449172480) (lo:=1318584488) (mid:=1318601500) (hi:=1318620165) (u:=17012) (v:=18665) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448558080=1318594688 :=
  positive_midpoint (a:=30448312320) (b:=30448558080) (c:=30448722829) (lo:=1318584488) (mid:=1318594688) (hi:=1318601500) (u:=10200) (v:=6812) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448435200=1318589587 :=
  positive_midpoint (a:=30448312320) (b:=30448435200) (c:=30448558080) (lo:=1318584488) (mid:=1318589587) (hi:=1318594688) (u:=5099) (v:=5101) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448680960=1318599810 :=
  positive_midpoint (a:=30448558080) (b:=30448680960) (c:=30448722829) (lo:=1318594688) (mid:=1318599810) (hi:=1318601500) (u:=5122) (v:=1690) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448926720=1318609947 :=
  positive_midpoint (a:=30448722829) (b:=30448926720) (c:=30449172480) (lo:=1318601500) (mid:=1318609947) (hi:=1318620165) (u:=8447) (v:=10218) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30448803840=1318604857 :=
  positive_midpoint (a:=30448722829) (b:=30448803840) (c:=30448926720) (lo:=1318601500) (mid:=1318604857) (hi:=1318609947) (u:=3357) (v:=5090) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449049600=1318615000 :=
  positive_midpoint (a:=30448926720) (b:=30449049600) (c:=30449172480) (lo:=1318609947) (mid:=1318615000) (hi:=1318620165) (u:=5053) (v:=5165) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450032640=1318655873 :=
  positive_midpoint (a:=30449172480) (b:=30450032640) (c:=30450948091) (lo:=1318620165) (mid:=1318655873) (hi:=1318693921) (u:=35708) (v:=38048) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449649982=1318640093 :=
  positive_midpoint (a:=30449172480) (b:=30449649982) (c:=30450032640) (lo:=1318620165) (mid:=1318640093) (hi:=1318655873) (u:=19928) (v:=15780) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449418240=1318630457 :=
  positive_midpoint (a:=30449172480) (b:=30449418240) (c:=30449649982) (lo:=1318620165) (mid:=1318630457) (hi:=1318640093) (u:=10292) (v:=9636) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449295360=1318625319 :=
  positive_midpoint (a:=30449172480) (b:=30449295360) (c:=30449418240) (lo:=1318620165) (mid:=1318625319) (hi:=1318630457) (u:=5154) (v:=5138) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449541120=1318635586 :=
  positive_midpoint (a:=30449418240) (b:=30449541120) (c:=30449649982) (lo:=1318630457) (mid:=1318635586) (hi:=1318640093) (u:=5129) (v:=4507) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449786880=1318645732 :=
  positive_midpoint (a:=30449649982) (b:=30449786880) (c:=30450032640) (lo:=1318640093) (mid:=1318645732) (hi:=1318655873) (u:=5639) (v:=10141) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449664000=1318640678 :=
  positive_midpoint (a:=30449649982) (b:=30449664000) (c:=30449786880) (lo:=1318640093) (mid:=1318640678) (hi:=1318645732) (u:=585) (v:=5054) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30449909760=1318650869 :=
  positive_midpoint (a:=30449786880) (b:=30449909760) (c:=30450032640) (lo:=1318645732) (mid:=1318650869) (hi:=1318655873) (u:=5137) (v:=5004) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450524160=1318676316 :=
  positive_midpoint (a:=30450032640) (b:=30450524160) (c:=30450948091) (lo:=1318655873) (mid:=1318676316) (hi:=1318693921) (u:=20443) (v:=17605) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450278400=1318666034 :=
  positive_midpoint (a:=30450032640) (b:=30450278400) (c:=30450524160) (lo:=1318655873) (mid:=1318666034) (hi:=1318676316) (u:=10161) (v:=10282) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450155520=1318660932 :=
  positive_midpoint (a:=30450032640) (b:=30450155520) (c:=30450278400) (lo:=1318655873) (mid:=1318660932) (hi:=1318666034) (u:=5059) (v:=5102) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450401280=1318671179 :=
  positive_midpoint (a:=30450278400) (b:=30450401280) (c:=30450524160) (lo:=1318666034) (mid:=1318671179) (hi:=1318676316) (u:=5145) (v:=5137) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450769920=1318686505 :=
  positive_midpoint (a:=30450524160) (b:=30450769920) (c:=30450948091) (lo:=1318676316) (mid:=1318686505) (hi:=1318693921) (u:=10189) (v:=7416) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450647040=1318681415 :=
  positive_midpoint (a:=30450524160) (b:=30450647040) (c:=30450769920) (lo:=1318676316) (mid:=1318681415) (hi:=1318686505) (u:=5099) (v:=5090) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30450892800=1318691617 :=
  positive_midpoint (a:=30450769920) (b:=30450892800) (c:=30450948091) (lo:=1318686505) (mid:=1318691617) (hi:=1318693921) (u:=5112) (v:=2304) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452617251=1318762825 :=
  positive_midpoint (a:=30450948091) (b:=30452617251) (c:=30454456320) (lo:=1318693921) (mid:=1318762825) (hi:=1318838950) (u:=68904) (v:=76125) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451875840=1318732091 :=
  positive_midpoint (a:=30450948091) (b:=30451875840) (c:=30452617251) (lo:=1318693921) (mid:=1318732091) (hi:=1318762825) (u:=38170) (v:=30734) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451384320=1318711787 :=
  positive_midpoint (a:=30450948091) (b:=30451384320) (c:=30451875840) (lo:=1318693921) (mid:=1318711787) (hi:=1318732091) (u:=17866) (v:=20304) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451138560=1318701765 :=
  positive_midpoint (a:=30450948091) (b:=30451138560) (c:=30451384320) (lo:=1318693921) (mid:=1318701765) (hi:=1318711787) (u:=7844) (v:=10022) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451015680=1318696656 :=
  positive_midpoint (a:=30450948091) (b:=30451015680) (c:=30451138560) (lo:=1318693921) (mid:=1318696656) (hi:=1318701765) (u:=2735) (v:=5109) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451261440=1318706745 :=
  positive_midpoint (a:=30451138560) (b:=30451261440) (c:=30451384320) (lo:=1318701765) (mid:=1318706745) (hi:=1318711787) (u:=4980) (v:=5042) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451630080=1318721957 :=
  positive_midpoint (a:=30451384320) (b:=30451630080) (c:=30451875840) (lo:=1318711787) (mid:=1318721957) (hi:=1318732091) (u:=10170) (v:=10134) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451507200=1318716821 :=
  positive_midpoint (a:=30451384320) (b:=30451507200) (c:=30451630080) (lo:=1318711787) (mid:=1318716821) (hi:=1318721957) (u:=5034) (v:=5136) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451752960=1318726941 :=
  positive_midpoint (a:=30451630080) (b:=30451752960) (c:=30451875840) (lo:=1318721957) (mid:=1318726941) (hi:=1318732091) (u:=4984) (v:=5150) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452367360=1318752523 :=
  positive_midpoint (a:=30451875840) (b:=30452367360) (c:=30452617251) (lo:=1318732091) (mid:=1318752523) (hi:=1318762825) (u:=20432) (v:=10302) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452121600=1318742293 :=
  positive_midpoint (a:=30451875840) (b:=30452121600) (c:=30452367360) (lo:=1318732091) (mid:=1318742293) (hi:=1318752523) (u:=10202) (v:=10230) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30451998720=1318737123 :=
  positive_midpoint (a:=30451875840) (b:=30451998720) (c:=30452121600) (lo:=1318732091) (mid:=1318737123) (hi:=1318742293) (u:=5032) (v:=5170) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452244480=1318747416 :=
  positive_midpoint (a:=30452121600) (b:=30452244480) (c:=30452367360) (lo:=1318742293) (mid:=1318747416) (hi:=1318752523) (u:=5123) (v:=5107) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452490240=1318757557 :=
  positive_midpoint (a:=30452367360) (b:=30452490240) (c:=30452617251) (lo:=1318752523) (mid:=1318757557) (hi:=1318762825) (u:=5034) (v:=5268) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452431779=1318755168 :=
  positive_midpoint (a:=30452367360) (b:=30452431779) (c:=30452490240) (lo:=1318752523) (mid:=1318755168) (hi:=1318757557) (u:=2645) (v:=2389) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452613120=1318762655 :=
  positive_midpoint (a:=30452490240) (b:=30452613120) (c:=30452617251) (lo:=1318757557) (mid:=1318762655) (hi:=1318762825) (u:=5098) (v:=170) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453473280=1318798139 :=
  positive_midpoint (a:=30452617251) (b:=30453473280) (c:=30454456320) (lo:=1318762825) (mid:=1318798139) (hi:=1318838950) (u:=35314) (v:=40811) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453104640=1318782800 :=
  positive_midpoint (a:=30452617251) (b:=30453104640) (c:=30453473280) (lo:=1318762825) (mid:=1318782800) (hi:=1318798139) (u:=19975) (v:=15339) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452858880=1318772733 :=
  positive_midpoint (a:=30452617251) (b:=30452858880) (c:=30453104640) (lo:=1318762825) (mid:=1318772733) (hi:=1318782800) (u:=9908) (v:=10067) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452736000=1318767699 :=
  positive_midpoint (a:=30452617251) (b:=30452736000) (c:=30452858880) (lo:=1318762825) (mid:=1318767699) (hi:=1318772733) (u:=4874) (v:=5034) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30452981760=1318777776 :=
  positive_midpoint (a:=30452858880) (b:=30452981760) (c:=30453104640) (lo:=1318772733) (mid:=1318777776) (hi:=1318782800) (u:=5043) (v:=5024) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453227520=1318787927 :=
  positive_midpoint (a:=30453104640) (b:=30453227520) (c:=30453473280) (lo:=1318782800) (mid:=1318787927) (hi:=1318798139) (u:=5127) (v:=10212) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453173678=1318785704 :=
  positive_midpoint (a:=30453104640) (b:=30453173678) (c:=30453227520) (lo:=1318782800) (mid:=1318785704) (hi:=1318787927) (u:=2904) (v:=2223) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453350400=1318793044 :=
  positive_midpoint (a:=30453227520) (b:=30453350400) (c:=30453473280) (lo:=1318787927) (mid:=1318793044) (hi:=1318798139) (u:=5117) (v:=5095) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453964800=1318818508 :=
  positive_midpoint (a:=30453473280) (b:=30453964800) (c:=30454456320) (lo:=1318798139) (mid:=1318818508) (hi:=1318838950) (u:=20369) (v:=20442) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453719040=1318808355 :=
  positive_midpoint (a:=30453473280) (b:=30453719040) (c:=30453964800) (lo:=1318798139) (mid:=1318808355) (hi:=1318818508) (u:=10216) (v:=10153) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453596160=1318803215 :=
  positive_midpoint (a:=30453473280) (b:=30453596160) (c:=30453719040) (lo:=1318798139) (mid:=1318803215) (hi:=1318808355) (u:=5076) (v:=5140) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30453841920=1318813399 :=
  positive_midpoint (a:=30453719040) (b:=30453841920) (c:=30453964800) (lo:=1318808355) (mid:=1318813399) (hi:=1318818508) (u:=5044) (v:=5109) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30454210560=1318828716 :=
  positive_midpoint (a:=30453964800) (b:=30454210560) (c:=30454456320) (lo:=1318818508) (mid:=1318828716) (hi:=1318838950) (u:=10208) (v:=10234) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30454087680=1318823593 :=
  positive_midpoint (a:=30453964800) (b:=30454087680) (c:=30454210560) (lo:=1318818508) (mid:=1318823593) (hi:=1318828716) (u:=5085) (v:=5123) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30454333440=1318833854 :=
  positive_midpoint (a:=30454210560) (b:=30454333440) (c:=30454456320) (lo:=1318828716) (mid:=1318833854) (hi:=1318838950) (u:=5138) (v:=5096) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank328429FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30447981146:ℕ).primeCounting=1318570904 := c1989 h0 h1
theorem rank328421FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30448722828:ℕ).primeCounting=1318601500 := c1996 h0 h1
theorem rank328411FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30449649981:ℕ).primeCounting=1318640093 := c2004 h0 h1
theorem rank328397FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30450948090:ℕ).primeCounting=1318693921 := c2016 h0 h1
theorem rank328381FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30452431778:ℕ).primeCounting=1318755168 := c2029 h0 h1
theorem rank328379FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30452617250:ℕ).primeCounting=1318762825 := c2032 h0 h1
theorem rank328373FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30453173677:ℕ).primeCounting=1318785704 := c2037 h0 h1
end ConfirmedCensus30226636800To30729953280
