module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c2016 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289940026=639844685 :=
  positive_midpoint (a:=14286766080) (b:=14289940026) (c:=14292787200) (lo:=639708756) (mid:=639844685) (hi:=639966749) (u:=135929) (v:=122064) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288363520=639777224 :=
  positive_midpoint (a:=14286766080) (b:=14288363520) (c:=14289940026) (lo:=639708756) (mid:=639777224) (hi:=639844685) (u:=68468) (v:=67461) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287380480=639735312 :=
  positive_midpoint (a:=14286766080) (b:=14287380480) (c:=14288363520) (lo:=639708756) (mid:=639735312) (hi:=639777224) (u:=26556) (v:=41912) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287011840=639719309 :=
  positive_midpoint (a:=14286766080) (b:=14287011840) (c:=14287380480) (lo:=639708756) (mid:=639719309) (hi:=639735312) (u:=10553) (v:=16003) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14286877646=639713557 :=
  positive_midpoint (a:=14286766080) (b:=14286877646) (c:=14287011840) (lo:=639708756) (mid:=639713557) (hi:=639719309) (u:=4801) (v:=5752) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14286796001=639710038 :=
  positive_midpoint (a:=14286766080) (b:=14286796001) (c:=14286877646) (lo:=639708756) (mid:=639710038) (hi:=639713557) (u:=1282) (v:=3519) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14286888960=639714054 :=
  positive_midpoint (a:=14286877646) (b:=14286888960) (c:=14287011840) (lo:=639713557) (mid:=639714054) (hi:=639719309) (u:=497) (v:=5255) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287134720=639724616 :=
  positive_midpoint (a:=14287011840) (b:=14287134720) (c:=14287380480) (lo:=639719309) (mid:=639724616) (hi:=639735312) (u:=5307) (v:=10696) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287122588=639724094 :=
  positive_midpoint (a:=14287011840) (b:=14287122588) (c:=14287134720) (lo:=639719309) (mid:=639724094) (hi:=639724616) (u:=4785) (v:=522) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287257600=639729940 :=
  positive_midpoint (a:=14287134720) (b:=14287257600) (c:=14287380480) (lo:=639724616) (mid:=639729940) (hi:=639735312) (u:=5324) (v:=5372) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287872000=639756301 :=
  positive_midpoint (a:=14287380480) (b:=14287872000) (c:=14288363520) (lo:=639735312) (mid:=639756301) (hi:=639777224) (u:=20989) (v:=20923) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287626240=639745792 :=
  positive_midpoint (a:=14287380480) (b:=14287626240) (c:=14287872000) (lo:=639735312) (mid:=639745792) (hi:=639756301) (u:=10480) (v:=10509) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287503360=639740549 :=
  positive_midpoint (a:=14287380480) (b:=14287503360) (c:=14287626240) (lo:=639735312) (mid:=639740549) (hi:=639745792) (u:=5237) (v:=5243) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287749120=639751056 :=
  positive_midpoint (a:=14287626240) (b:=14287749120) (c:=14287872000) (lo:=639745792) (mid:=639751056) (hi:=639756301) (u:=5264) (v:=5245) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288117760=639766668 :=
  positive_midpoint (a:=14287872000) (b:=14288117760) (c:=14288363520) (lo:=639756301) (mid:=639766668) (hi:=639777224) (u:=10367) (v:=10556) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14287994880=639761487 :=
  positive_midpoint (a:=14287872000) (b:=14287994880) (c:=14288117760) (lo:=639756301) (mid:=639761487) (hi:=639766668) (u:=5186) (v:=5181) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288240640=639771947 :=
  positive_midpoint (a:=14288117760) (b:=14288240640) (c:=14288363520) (lo:=639766668) (mid:=639771947) (hi:=639777224) (u:=5279) (v:=5277) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289223680=639814009 :=
  positive_midpoint (a:=14288363520) (b:=14289223680) (c:=14289940026) (lo:=639777224) (mid:=639814009) (hi:=639844685) (u:=36785) (v:=30676) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288732160=639793067 :=
  positive_midpoint (a:=14288363520) (b:=14288732160) (c:=14289223680) (lo:=639777224) (mid:=639793067) (hi:=639814009) (u:=15843) (v:=20942) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288510752=639783550 :=
  positive_midpoint (a:=14288363520) (b:=14288510752) (c:=14288732160) (lo:=639777224) (mid:=639783550) (hi:=639793067) (u:=6326) (v:=9517) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288486400=639782482 :=
  positive_midpoint (a:=14288363520) (b:=14288486400) (c:=14288510752) (lo:=639777224) (mid:=639782482) (hi:=639783550) (u:=5258) (v:=1068) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288609280=639787798 :=
  positive_midpoint (a:=14288510752) (b:=14288609280) (c:=14288732160) (lo:=639783550) (mid:=639787798) (hi:=639793067) (u:=4248) (v:=5269) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288977920=639803572 :=
  positive_midpoint (a:=14288732160) (b:=14288977920) (c:=14289223680) (lo:=639793067) (mid:=639803572) (hi:=639814009) (u:=10505) (v:=10437) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14288855040=639798368 :=
  positive_midpoint (a:=14288732160) (b:=14288855040) (c:=14288977920) (lo:=639793067) (mid:=639798368) (hi:=639803572) (u:=5301) (v:=5204) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289100800=639808769 :=
  positive_midpoint (a:=14288977920) (b:=14289100800) (c:=14289223680) (lo:=639803572) (mid:=639808769) (hi:=639814009) (u:=5197) (v:=5240) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289469440=639824452 :=
  positive_midpoint (a:=14289223680) (b:=14289469440) (c:=14289940026) (lo:=639814009) (mid:=639824452) (hi:=639844685) (u:=10443) (v:=20233) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289346560=639819194 :=
  positive_midpoint (a:=14289223680) (b:=14289346560) (c:=14289469440) (lo:=639814009) (mid:=639819194) (hi:=639824452) (u:=5185) (v:=5258) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289327445=639818409 :=
  positive_midpoint (a:=14289223680) (b:=14289327445) (c:=14289346560) (lo:=639814009) (mid:=639818409) (hi:=639819194) (u:=4400) (v:=785) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289449957=639823633 :=
  positive_midpoint (a:=14289346560) (b:=14289449957) (c:=14289469440) (lo:=639819194) (mid:=639823633) (hi:=639824452) (u:=4439) (v:=819) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289715200=639834943 :=
  positive_midpoint (a:=14289469440) (b:=14289715200) (c:=14289940026) (lo:=639824452) (mid:=639834943) (hi:=639844685) (u:=10491) (v:=9742) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289592320=639829709 :=
  positive_midpoint (a:=14289469440) (b:=14289592320) (c:=14289715200) (lo:=639824452) (mid:=639829709) (hi:=639834943) (u:=5257) (v:=5234) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289838080=639840308 :=
  positive_midpoint (a:=14289715200) (b:=14289838080) (c:=14289940026) (lo:=639834943) (mid:=639840308) (hi:=639844685) (u:=5365) (v:=4377) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291189760=639898128 :=
  positive_midpoint (a:=14289940026) (b:=14291189760) (c:=14292787200) (lo:=639844685) (mid:=639898128) (hi:=639966749) (u:=53443) (v:=68621) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290575360=639871885 :=
  positive_midpoint (a:=14289940026) (b:=14290575360) (c:=14291189760) (lo:=639844685) (mid:=639871885) (hi:=639898128) (u:=27200) (v:=26243) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290206720=639856014 :=
  positive_midpoint (a:=14289940026) (b:=14290206720) (c:=14290575360) (lo:=639844685) (mid:=639856014) (hi:=639871885) (u:=11329) (v:=15871) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289980866=639846486 :=
  positive_midpoint (a:=14289940026) (b:=14289980866) (c:=14290206720) (lo:=639844685) (mid:=639846486) (hi:=639856014) (u:=1801) (v:=9528) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14289960960=639845603 :=
  positive_midpoint (a:=14289940026) (b:=14289960960) (c:=14289980866) (lo:=639844685) (mid:=639845603) (hi:=639846486) (u:=918) (v:=883) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290083840=639850866 :=
  positive_midpoint (a:=14289980866) (b:=14290083840) (c:=14290206720) (lo:=639846486) (mid:=639850866) (hi:=639856014) (u:=4380) (v:=5148) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290452480=639866643 :=
  positive_midpoint (a:=14290206720) (b:=14290452480) (c:=14290575360) (lo:=639856014) (mid:=639866643) (hi:=639871885) (u:=10629) (v:=5242) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290329600=639861307 :=
  positive_midpoint (a:=14290206720) (b:=14290329600) (c:=14290452480) (lo:=639856014) (mid:=639861307) (hi:=639866643) (u:=5293) (v:=5336) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290470972=639867396 :=
  positive_midpoint (a:=14290452480) (b:=14290470972) (c:=14290575360) (lo:=639866643) (mid:=639867396) (hi:=639871885) (u:=753) (v:=4489) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290821120=639882379 :=
  positive_midpoint (a:=14290575360) (b:=14290821120) (c:=14291189760) (lo:=639871885) (mid:=639882379) (hi:=639898128) (u:=10494) (v:=15749) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290675192=639876163 :=
  positive_midpoint (a:=14290575360) (b:=14290675192) (c:=14290821120) (lo:=639871885) (mid:=639876163) (hi:=639882379) (u:=4278) (v:=6216) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290593503=639872637 :=
  positive_midpoint (a:=14290575360) (b:=14290593503) (c:=14290675192) (lo:=639871885) (mid:=639872637) (hi:=639876163) (u:=752) (v:=3526) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290698240=639877151 :=
  positive_midpoint (a:=14290675192) (b:=14290698240) (c:=14290821120) (lo:=639876163) (mid:=639877151) (hi:=639882379) (u:=988) (v:=5228) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291066880=639892917 :=
  positive_midpoint (a:=14290821120) (b:=14291066880) (c:=14291189760) (lo:=639882379) (mid:=639892917) (hi:=639898128) (u:=10538) (v:=5211) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14290944000=639887674 :=
  positive_midpoint (a:=14290821120) (b:=14290944000) (c:=14291066880) (lo:=639882379) (mid:=639887674) (hi:=639892917) (u:=5295) (v:=5243) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291165345=639897059 :=
  positive_midpoint (a:=14291066880) (b:=14291165345) (c:=14291189760) (lo:=639892917) (mid:=639897059) (hi:=639898128) (u:=4142) (v:=1069) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291900637=639928646 :=
  positive_midpoint (a:=14291189760) (b:=14291900637) (c:=14292787200) (lo:=639898128) (mid:=639928646) (hi:=639966749) (u:=30518) (v:=38103) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291558400=639913986 :=
  positive_midpoint (a:=14291189760) (b:=14291558400) (c:=14291900637) (lo:=639898128) (mid:=639913986) (hi:=639928646) (u:=15858) (v:=14660) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291435520=639908676 :=
  positive_midpoint (a:=14291189760) (b:=14291435520) (c:=14291558400) (lo:=639898128) (mid:=639908676) (hi:=639913986) (u:=10548) (v:=5310) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291312640=639903459 :=
  positive_midpoint (a:=14291189760) (b:=14291312640) (c:=14291435520) (lo:=639898128) (mid:=639903459) (hi:=639908676) (u:=5331) (v:=5217) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291451283=639909362 :=
  positive_midpoint (a:=14291435520) (b:=14291451283) (c:=14291558400) (lo:=639908676) (mid:=639909362) (hi:=639913986) (u:=686) (v:=4624) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291681280=639919276 :=
  positive_midpoint (a:=14291558400) (b:=14291681280) (c:=14291900637) (lo:=639913986) (mid:=639919276) (hi:=639928646) (u:=5290) (v:=9370) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291655532=639918127 :=
  positive_midpoint (a:=14291558400) (b:=14291655532) (c:=14291681280) (lo:=639913986) (mid:=639918127) (hi:=639919276) (u:=4141) (v:=1149) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291804160=639924510 :=
  positive_midpoint (a:=14291681280) (b:=14291804160) (c:=14291900637) (lo:=639919276) (mid:=639924510) (hi:=639928646) (u:=5234) (v:=4136) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292295680=639945579 :=
  positive_midpoint (a:=14291900637) (b:=14292295680) (c:=14292787200) (lo:=639928646) (mid:=639945579) (hi:=639966749) (u:=16933) (v:=21170) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292049920=639934988 :=
  positive_midpoint (a:=14291900637) (b:=14292049920) (c:=14292295680) (lo:=639928646) (mid:=639934988) (hi:=639945579) (u:=6342) (v:=10591) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14291927040=639929754 :=
  positive_midpoint (a:=14291900637) (b:=14291927040) (c:=14292049920) (lo:=639928646) (mid:=639929754) (hi:=639934988) (u:=1108) (v:=5234) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292172800=639940298 :=
  positive_midpoint (a:=14292049920) (b:=14292172800) (c:=14292295680) (lo:=639934988) (mid:=639940298) (hi:=639945579) (u:=5310) (v:=5281) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292541440=639956140 :=
  positive_midpoint (a:=14292295680) (b:=14292541440) (c:=14292787200) (lo:=639945579) (mid:=639956140) (hi:=639966749) (u:=10561) (v:=10609) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292418560=639950831 :=
  positive_midpoint (a:=14292295680) (b:=14292418560) (c:=14292541440) (lo:=639945579) (mid:=639950831) (hi:=639956140) (u:=5252) (v:=5309) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292664320=639961468 :=
  positive_midpoint (a:=14292541440) (b:=14292664320) (c:=14292787200) (lo:=639956140) (mid:=639961468) (hi:=639966749) (u:=5328) (v:=5281) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank699947FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14286796000:ℕ).primeCounting=639710038 := c1985 h0 h1
theorem rank699943FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14286877645:ℕ).primeCounting=639713557 := c1986 h0 h1
theorem rank699931FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14287122587:ℕ).primeCounting=639724094 := c1989 h0 h1
theorem rank699863FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14288510751:ℕ).primeCounting=639783550 := c2002 h0 h1
theorem rank699823FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14289327444:ℕ).primeCounting=639818409 := c2009 h0 h1
theorem rank699817FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14289449956:ℕ).primeCounting=639823633 := c2011 h0 h1
theorem rank699793FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14289940025:ℕ).primeCounting=639844685 := c2016 h0 h1
theorem rank699791FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14289980865:ℕ).primeCounting=639846486 := c2018 h0 h1
theorem rank699767FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14290470971:ℕ).primeCounting=639867396 := c2023 h0 h1
theorem rank699761FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14290593502:ℕ).primeCounting=639872637 := c2025 h0 h1
theorem rank699757FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14290675191:ℕ).primeCounting=639876163 := c2026 h0 h1
theorem rank699733FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14291165344:ℕ).primeCounting=639897059 := c2031 h0 h1
theorem rank699719FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14291451282:ℕ).primeCounting=639909362 := c2035 h0 h1
theorem rank699709FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14291655531:ℕ).primeCounting=639918127 := c2037 h0 h1
theorem rank699697FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14291900636:ℕ).primeCounting=639928646 := c2040 h0 h1
end ConfirmedCensus14120509440To14623825920
