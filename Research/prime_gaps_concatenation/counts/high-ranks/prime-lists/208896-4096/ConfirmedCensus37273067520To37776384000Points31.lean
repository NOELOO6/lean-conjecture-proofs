module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37273067520To37776384000Boundaries
import ConfirmedCensus37273067520To37776384000Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37273067520To37776384000
theorem c2016 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502607360=1609521475 :=
  positive_midpoint (a:=37498920960) (b:=37502607360) (c:=37506170880) (lo:=1609370306) (mid:=1609521475) (hi:=1609668040) (u:=151169) (v:=146565) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500641280=1609440908 :=
  positive_midpoint (a:=37498920960) (b:=37500641280) (c:=37502607360) (lo:=1609370306) (mid:=1609440908) (hi:=1609521475) (u:=70602) (v:=80567) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499781120=1609405542 :=
  positive_midpoint (a:=37498920960) (b:=37499781120) (c:=37500641280) (lo:=1609370306) (mid:=1609405542) (hi:=1609440908) (u:=35236) (v:=35366) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499390635=1609389605 :=
  positive_midpoint (a:=37498920960) (b:=37499390635) (c:=37499781120) (lo:=1609370306) (mid:=1609389605) (hi:=1609405542) (u:=19299) (v:=15937) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499166720=1609380430 :=
  positive_midpoint (a:=37498920960) (b:=37499166720) (c:=37499390635) (lo:=1609370306) (mid:=1609380430) (hi:=1609389605) (u:=10124) (v:=9175) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499043840=1609375424 :=
  positive_midpoint (a:=37498920960) (b:=37499043840) (c:=37499166720) (lo:=1609370306) (mid:=1609375424) (hi:=1609380430) (u:=5118) (v:=5006) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499289600=1609385415 :=
  positive_midpoint (a:=37499166720) (b:=37499289600) (c:=37499390635) (lo:=1609380430) (mid:=1609385415) (hi:=1609389605) (u:=4985) (v:=4190) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499535360=1609395511 :=
  positive_midpoint (a:=37499390635) (b:=37499535360) (c:=37499781120) (lo:=1609389605) (mid:=1609395511) (hi:=1609405542) (u:=5906) (v:=10031) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499412480=1609390491 :=
  positive_midpoint (a:=37499390635) (b:=37499412480) (c:=37499535360) (lo:=1609389605) (mid:=1609390491) (hi:=1609395511) (u:=886) (v:=5020) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499658240=1609400463 :=
  positive_midpoint (a:=37499535360) (b:=37499658240) (c:=37499781120) (lo:=1609395511) (mid:=1609400463) (hi:=1609405542) (u:=4952) (v:=5079) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500272640=1609425705 :=
  positive_midpoint (a:=37499781120) (b:=37500272640) (c:=37500641280) (lo:=1609405542) (mid:=1609425705) (hi:=1609440908) (u:=20163) (v:=15203) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500026880=1609415605 :=
  positive_midpoint (a:=37499781120) (b:=37500026880) (c:=37500272640) (lo:=1609405542) (mid:=1609415605) (hi:=1609425705) (u:=10063) (v:=10100) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37499904000=1609410572 :=
  positive_midpoint (a:=37499781120) (b:=37499904000) (c:=37500026880) (lo:=1609405542) (mid:=1609410572) (hi:=1609415605) (u:=5030) (v:=5033) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500149760=1609420607 :=
  positive_midpoint (a:=37500026880) (b:=37500149760) (c:=37500272640) (lo:=1609415605) (mid:=1609420607) (hi:=1609425705) (u:=5002) (v:=5098) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500515633=1609435746 :=
  positive_midpoint (a:=37500272640) (b:=37500515633) (c:=37500641280) (lo:=1609425705) (mid:=1609435746) (hi:=1609440908) (u:=10041) (v:=5162) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500395520=1609430822 :=
  positive_midpoint (a:=37500272640) (b:=37500395520) (c:=37500515633) (lo:=1609425705) (mid:=1609430822) (hi:=1609435746) (u:=5117) (v:=4924) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500518400=1609435869 :=
  positive_midpoint (a:=37500515633) (b:=37500518400) (c:=37500641280) (lo:=1609435746) (mid:=1609435869) (hi:=1609440908) (u:=123) (v:=5039) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501624320=1609481361 :=
  positive_midpoint (a:=37500641280) (b:=37501624320) (c:=37502607360) (lo:=1609440908) (mid:=1609481361) (hi:=1609521475) (u:=40453) (v:=40114) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501132800=1609461242 :=
  positive_midpoint (a:=37500641280) (b:=37501132800) (c:=37501624320) (lo:=1609440908) (mid:=1609461242) (hi:=1609481361) (u:=20334) (v:=20119) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500887040=1609450949 :=
  positive_midpoint (a:=37500641280) (b:=37500887040) (c:=37501132800) (lo:=1609440908) (mid:=1609450949) (hi:=1609461242) (u:=10041) (v:=10293) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37500764160=1609445861 :=
  positive_midpoint (a:=37500641280) (b:=37500764160) (c:=37500887040) (lo:=1609440908) (mid:=1609445861) (hi:=1609450949) (u:=4953) (v:=5088) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501009920=1609456083 :=
  positive_midpoint (a:=37500887040) (b:=37501009920) (c:=37501132800) (lo:=1609450949) (mid:=1609456083) (hi:=1609461242) (u:=5134) (v:=5159) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501378560=1609471324 :=
  positive_midpoint (a:=37501132800) (b:=37501378560) (c:=37501624320) (lo:=1609461242) (mid:=1609471324) (hi:=1609481361) (u:=10082) (v:=10037) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501255680=1609466282 :=
  positive_midpoint (a:=37501132800) (b:=37501255680) (c:=37501378560) (lo:=1609461242) (mid:=1609466282) (hi:=1609471324) (u:=5040) (v:=5042) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501501440=1609476419 :=
  positive_midpoint (a:=37501378560) (b:=37501501440) (c:=37501624320) (lo:=1609471324) (mid:=1609476419) (hi:=1609481361) (u:=5095) (v:=4942) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502115840=1609501421 :=
  positive_midpoint (a:=37501624320) (b:=37502115840) (c:=37502607360) (lo:=1609481361) (mid:=1609501421) (hi:=1609521475) (u:=20060) (v:=20054) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501870080=1609491443 :=
  positive_midpoint (a:=37501624320) (b:=37501870080) (c:=37502115840) (lo:=1609481361) (mid:=1609491443) (hi:=1609501421) (u:=10082) (v:=9978) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501747200=1609486363 :=
  positive_midpoint (a:=37501624320) (b:=37501747200) (c:=37501870080) (lo:=1609481361) (mid:=1609486363) (hi:=1609491443) (u:=5002) (v:=5080) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37501992960=1609496389 :=
  positive_midpoint (a:=37501870080) (b:=37501992960) (c:=37502115840) (lo:=1609491443) (mid:=1609496389) (hi:=1609501421) (u:=4946) (v:=5032) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502361600=1609511474 :=
  positive_midpoint (a:=37502115840) (b:=37502361600) (c:=37502607360) (lo:=1609501421) (mid:=1609511474) (hi:=1609521475) (u:=10053) (v:=10001) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502238720=1609506393 :=
  positive_midpoint (a:=37502115840) (b:=37502238720) (c:=37502361600) (lo:=1609501421) (mid:=1609506393) (hi:=1609511474) (u:=4972) (v:=5081) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502484480=1609516502 :=
  positive_midpoint (a:=37502361600) (b:=37502484480) (c:=37502607360) (lo:=1609511474) (mid:=1609516502) (hi:=1609521475) (u:=5028) (v:=4973) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504327680=1609592250 :=
  positive_midpoint (a:=37502607360) (b:=37504327680) (c:=37506170880) (lo:=1609521475) (mid:=1609592250) (hi:=1609668040) (u:=70775) (v:=75790) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503467520=1609557065 :=
  positive_midpoint (a:=37502607360) (b:=37503467520) (c:=37504327680) (lo:=1609521475) (mid:=1609557065) (hi:=1609592250) (u:=35590) (v:=35185) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502976000=1609536726 :=
  positive_midpoint (a:=37502607360) (b:=37502976000) (c:=37503467520) (lo:=1609521475) (mid:=1609536726) (hi:=1609557065) (u:=15251) (v:=20339) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502765829=1609527986 :=
  positive_midpoint (a:=37502607360) (b:=37502765829) (c:=37502976000) (lo:=1609521475) (mid:=1609527986) (hi:=1609536726) (u:=6511) (v:=8740) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502730240=1609526523 :=
  positive_midpoint (a:=37502607360) (b:=37502730240) (c:=37502765829) (lo:=1609521475) (mid:=1609526523) (hi:=1609527986) (u:=5048) (v:=1463) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37502853120=1609531563 :=
  positive_midpoint (a:=37502765829) (b:=37502853120) (c:=37502976000) (lo:=1609527986) (mid:=1609531563) (hi:=1609536726) (u:=3577) (v:=5163) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503221760=1609546836 :=
  positive_midpoint (a:=37502976000) (b:=37503221760) (c:=37503467520) (lo:=1609536726) (mid:=1609546836) (hi:=1609557065) (u:=10110) (v:=10229) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503098880=1609541814 :=
  positive_midpoint (a:=37502976000) (b:=37503098880) (c:=37503221760) (lo:=1609536726) (mid:=1609541814) (hi:=1609546836) (u:=5088) (v:=5022) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503344640=1609551881 :=
  positive_midpoint (a:=37503221760) (b:=37503344640) (c:=37503467520) (lo:=1609546836) (mid:=1609551881) (hi:=1609557065) (u:=5045) (v:=5184) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503836160=1609572128 :=
  positive_midpoint (a:=37503467520) (b:=37503836160) (c:=37504327680) (lo:=1609557065) (mid:=1609572128) (hi:=1609592250) (u:=15063) (v:=20122) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503609723=1609562842 :=
  positive_midpoint (a:=37503467520) (b:=37503609723) (c:=37503836160) (lo:=1609557065) (mid:=1609562842) (hi:=1609572128) (u:=5777) (v:=9286) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503590400=1609562058 :=
  positive_midpoint (a:=37503467520) (b:=37503590400) (c:=37503609723) (lo:=1609557065) (mid:=1609562058) (hi:=1609562842) (u:=4993) (v:=784) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503713280=1609567063 :=
  positive_midpoint (a:=37503609723) (b:=37503713280) (c:=37503836160) (lo:=1609562842) (mid:=1609567063) (hi:=1609572128) (u:=4221) (v:=5065) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504081920=1609582200 :=
  positive_midpoint (a:=37503836160) (b:=37504081920) (c:=37504327680) (lo:=1609572128) (mid:=1609582200) (hi:=1609592250) (u:=10072) (v:=10050) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37503959040=1609577188 :=
  positive_midpoint (a:=37503836160) (b:=37503959040) (c:=37504081920) (lo:=1609572128) (mid:=1609577188) (hi:=1609582200) (u:=5060) (v:=5012) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504204800=1609587243 :=
  positive_midpoint (a:=37504081920) (b:=37504204800) (c:=37504327680) (lo:=1609582200) (mid:=1609587243) (hi:=1609592250) (u:=5043) (v:=5007) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505187840=1609627584 :=
  positive_midpoint (a:=37504327680) (b:=37505187840) (c:=37506170880) (lo:=1609592250) (mid:=1609627584) (hi:=1609668040) (u:=35334) (v:=40456) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504734973=1609608942 :=
  positive_midpoint (a:=37504327680) (b:=37504734973) (c:=37505187840) (lo:=1609592250) (mid:=1609608942) (hi:=1609627584) (u:=16692) (v:=18642) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504573440=1609602338 :=
  positive_midpoint (a:=37504327680) (b:=37504573440) (c:=37504734973) (lo:=1609592250) (mid:=1609602338) (hi:=1609608942) (u:=10088) (v:=6604) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504450560=1609597294 :=
  positive_midpoint (a:=37504327680) (b:=37504450560) (c:=37504573440) (lo:=1609592250) (mid:=1609597294) (hi:=1609602338) (u:=5044) (v:=5044) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504696320=1609607412 :=
  positive_midpoint (a:=37504573440) (b:=37504696320) (c:=37504734973) (lo:=1609602338) (mid:=1609607412) (hi:=1609608942) (u:=5074) (v:=1530) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504942080=1609617496 :=
  positive_midpoint (a:=37504734973) (b:=37504942080) (c:=37505187840) (lo:=1609608942) (mid:=1609617496) (hi:=1609627584) (u:=8554) (v:=10088) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37504819200=1609612402 :=
  positive_midpoint (a:=37504734973) (b:=37504819200) (c:=37504942080) (lo:=1609608942) (mid:=1609612402) (hi:=1609617496) (u:=3460) (v:=5094) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505064960=1609622482 :=
  positive_midpoint (a:=37504942080) (b:=37505064960) (c:=37505187840) (lo:=1609617496) (mid:=1609622482) (hi:=1609627584) (u:=4986) (v:=5102) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505679360=1609647872 :=
  positive_midpoint (a:=37505187840) (b:=37505679360) (c:=37506170880) (lo:=1609627584) (mid:=1609647872) (hi:=1609668040) (u:=20288) (v:=20168) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505433600=1609637758 :=
  positive_midpoint (a:=37505187840) (b:=37505433600) (c:=37505679360) (lo:=1609627584) (mid:=1609637758) (hi:=1609647872) (u:=10174) (v:=10114) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505310720=1609632666 :=
  positive_midpoint (a:=37505187840) (b:=37505310720) (c:=37505433600) (lo:=1609627584) (mid:=1609632666) (hi:=1609637758) (u:=5082) (v:=5092) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505556480=1609642797 :=
  positive_midpoint (a:=37505433600) (b:=37505556480) (c:=37505679360) (lo:=1609637758) (mid:=1609642797) (hi:=1609647872) (u:=5039) (v:=5075) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505925120=1609657957 :=
  positive_midpoint (a:=37505679360) (b:=37505925120) (c:=37506170880) (lo:=1609647872) (mid:=1609657957) (hi:=1609668040) (u:=10085) (v:=10083) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37505802240=1609652844 :=
  positive_midpoint (a:=37505679360) (b:=37505802240) (c:=37505925120) (lo:=1609647872) (mid:=1609652844) (hi:=1609657957) (u:=4972) (v:=5113) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37506048000=1609663081 :=
  positive_midpoint (a:=37505925120) (b:=37506048000) (c:=37506170880) (lo:=1609657957) (mid:=1609663081) (hi:=1609668040) (u:=5124) (v:=4959) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank266671FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37499390634:ℕ).primeCounting=1609389605 := c1988 h0 h1
theorem rank266663FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37500515632:ℕ).primeCounting=1609435746 := c1998 h0 h1
theorem rank266647FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37502765828:ℕ).primeCounting=1609527986 := c2018 h0 h1
theorem rank266641FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37503609722:ℕ).primeCounting=1609562842 := c2026 h0 h1
theorem rank266633FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37504734972:ℕ).primeCounting=1609608942 := c2036 h0 h1
end ConfirmedCensus37273067520To37776384000
