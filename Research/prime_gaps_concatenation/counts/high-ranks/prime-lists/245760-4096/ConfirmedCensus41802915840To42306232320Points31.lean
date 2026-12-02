module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c2016 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037125120=1795315822 :=
  positive_midpoint (a:=42033315840) (b:=42037125120) (c:=42040811520) (lo:=1795160182) (mid:=1795315822) (hi:=1795466632) (u:=155640) (v:=150810) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035159040=1795235375 :=
  positive_midpoint (a:=42033315840) (b:=42035159040) (c:=42037125120) (lo:=1795160182) (mid:=1795235375) (hi:=1795315822) (u:=75193) (v:=80447) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034291576=1795200060 :=
  positive_midpoint (a:=42033315840) (b:=42034291576) (c:=42035159040) (lo:=1795160182) (mid:=1795200060) (hi:=1795235375) (u:=39878) (v:=35315) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033807360=1795180200 :=
  positive_midpoint (a:=42033315840) (b:=42033807360) (c:=42034291576) (lo:=1795160182) (mid:=1795180200) (hi:=1795200060) (u:=20018) (v:=19860) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033561600=1795170191 :=
  positive_midpoint (a:=42033315840) (b:=42033561600) (c:=42033807360) (lo:=1795160182) (mid:=1795170191) (hi:=1795180200) (u:=10009) (v:=10009) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033438720=1795165186 :=
  positive_midpoint (a:=42033315840) (b:=42033438720) (c:=42033561600) (lo:=1795160182) (mid:=1795165186) (hi:=1795170191) (u:=5004) (v:=5005) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033684480=1795175191 :=
  positive_midpoint (a:=42033561600) (b:=42033684480) (c:=42033807360) (lo:=1795170191) (mid:=1795175191) (hi:=1795180200) (u:=5000) (v:=5009) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034053120=1795190330 :=
  positive_midpoint (a:=42033807360) (b:=42034053120) (c:=42034291576) (lo:=1795180200) (mid:=1795190330) (hi:=1795200060) (u:=10130) (v:=9730) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033930240=1795185285 :=
  positive_midpoint (a:=42033807360) (b:=42033930240) (c:=42034053120) (lo:=1795180200) (mid:=1795185285) (hi:=1795190330) (u:=5085) (v:=5045) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034176000=1795195311 :=
  positive_midpoint (a:=42034053120) (b:=42034176000) (c:=42034291576) (lo:=1795190330) (mid:=1795195311) (hi:=1795200060) (u:=4981) (v:=4749) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034667520=1795215410 :=
  positive_midpoint (a:=42034291576) (b:=42034667520) (c:=42035159040) (lo:=1795200060) (mid:=1795215410) (hi:=1795235375) (u:=15350) (v:=19965) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034421760=1795205388 :=
  positive_midpoint (a:=42034291576) (b:=42034421760) (c:=42034667520) (lo:=1795200060) (mid:=1795205388) (hi:=1795215410) (u:=5328) (v:=10022) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034298880=1795200344 :=
  positive_midpoint (a:=42034291576) (b:=42034298880) (c:=42034421760) (lo:=1795200060) (mid:=1795200344) (hi:=1795205388) (u:=284) (v:=5044) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034544640=1795210373 :=
  positive_midpoint (a:=42034421760) (b:=42034544640) (c:=42034667520) (lo:=1795205388) (mid:=1795210373) (hi:=1795215410) (u:=4985) (v:=5037) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034913280=1795225288 :=
  positive_midpoint (a:=42034667520) (b:=42034913280) (c:=42035159040) (lo:=1795215410) (mid:=1795225288) (hi:=1795235375) (u:=9878) (v:=10087) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42034790400=1795220333 :=
  positive_midpoint (a:=42034667520) (b:=42034790400) (c:=42034913280) (lo:=1795215410) (mid:=1795220333) (hi:=1795225288) (u:=4923) (v:=4955) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035036160=1795230340 :=
  positive_midpoint (a:=42034913280) (b:=42035036160) (c:=42035159040) (lo:=1795225288) (mid:=1795230340) (hi:=1795235375) (u:=5052) (v:=5035) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036142080=1795275588 :=
  positive_midpoint (a:=42035159040) (b:=42036142080) (c:=42037125120) (lo:=1795235375) (mid:=1795275588) (hi:=1795315822) (u:=40213) (v:=40234) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035650560=1795255525 :=
  positive_midpoint (a:=42035159040) (b:=42035650560) (c:=42036142080) (lo:=1795235375) (mid:=1795255525) (hi:=1795275588) (u:=20150) (v:=20063) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035404800=1795245457 :=
  positive_midpoint (a:=42035159040) (b:=42035404800) (c:=42035650560) (lo:=1795235375) (mid:=1795245457) (hi:=1795255525) (u:=10082) (v:=10068) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035281920=1795240403 :=
  positive_midpoint (a:=42035159040) (b:=42035281920) (c:=42035404800) (lo:=1795235375) (mid:=1795240403) (hi:=1795245457) (u:=5028) (v:=5054) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035527680=1795250451 :=
  positive_midpoint (a:=42035404800) (b:=42035527680) (c:=42035650560) (lo:=1795245457) (mid:=1795250451) (hi:=1795255525) (u:=4994) (v:=5074) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035896320=1795265507 :=
  positive_midpoint (a:=42035650560) (b:=42035896320) (c:=42036142080) (lo:=1795255525) (mid:=1795265507) (hi:=1795275588) (u:=9982) (v:=10081) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42035773440=1795260500 :=
  positive_midpoint (a:=42035650560) (b:=42035773440) (c:=42035896320) (lo:=1795255525) (mid:=1795260500) (hi:=1795265507) (u:=4975) (v:=5007) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036019200=1795270553 :=
  positive_midpoint (a:=42035896320) (b:=42036019200) (c:=42036142080) (lo:=1795265507) (mid:=1795270553) (hi:=1795275588) (u:=5046) (v:=5035) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036633600=1795295714 :=
  positive_midpoint (a:=42036142080) (b:=42036633600) (c:=42037125120) (lo:=1795275588) (mid:=1795295714) (hi:=1795315822) (u:=20126) (v:=20108) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036387840=1795285600 :=
  positive_midpoint (a:=42036142080) (b:=42036387840) (c:=42036633600) (lo:=1795275588) (mid:=1795285600) (hi:=1795295714) (u:=10012) (v:=10114) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036264960=1795280600 :=
  positive_midpoint (a:=42036142080) (b:=42036264960) (c:=42036387840) (lo:=1795275588) (mid:=1795280600) (hi:=1795285600) (u:=5012) (v:=5000) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036510720=1795290630 :=
  positive_midpoint (a:=42036387840) (b:=42036510720) (c:=42036633600) (lo:=1795285600) (mid:=1795290630) (hi:=1795295714) (u:=5030) (v:=5084) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036879360=1795305757 :=
  positive_midpoint (a:=42036633600) (b:=42036879360) (c:=42037125120) (lo:=1795295714) (mid:=1795305757) (hi:=1795315822) (u:=10043) (v:=10065) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42036756480=1795300737 :=
  positive_midpoint (a:=42036633600) (b:=42036756480) (c:=42036879360) (lo:=1795295714) (mid:=1795300737) (hi:=1795305757) (u:=5023) (v:=5020) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037002240=1795310725 :=
  positive_midpoint (a:=42036879360) (b:=42037002240) (c:=42037125120) (lo:=1795305757) (mid:=1795310725) (hi:=1795315822) (u:=4968) (v:=5097) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038845440=1795386240 :=
  positive_midpoint (a:=42037125120) (b:=42038845440) (c:=42040811520) (lo:=1795315822) (mid:=1795386240) (hi:=1795466632) (u:=70418) (v:=80392) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037985280=1795351070 :=
  positive_midpoint (a:=42037125120) (b:=42037985280) (c:=42038845440) (lo:=1795315822) (mid:=1795351070) (hi:=1795386240) (u:=35248) (v:=35170) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037493760=1795330856 :=
  positive_midpoint (a:=42037125120) (b:=42037493760) (c:=42037985280) (lo:=1795315822) (mid:=1795330856) (hi:=1795351070) (u:=15034) (v:=20214) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037370880=1795325824 :=
  positive_midpoint (a:=42037125120) (b:=42037370880) (c:=42037493760) (lo:=1795315822) (mid:=1795325824) (hi:=1795330856) (u:=10002) (v:=5032) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037248000=1795320841 :=
  positive_midpoint (a:=42037125120) (b:=42037248000) (c:=42037370880) (lo:=1795315822) (mid:=1795320841) (hi:=1795325824) (u:=5019) (v:=4983) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037472203=1795329988 :=
  positive_midpoint (a:=42037370880) (b:=42037472203) (c:=42037493760) (lo:=1795325824) (mid:=1795329988) (hi:=1795330856) (u:=4164) (v:=868) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037739520=1795340863 :=
  positive_midpoint (a:=42037493760) (b:=42037739520) (c:=42037985280) (lo:=1795330856) (mid:=1795340863) (hi:=1795351070) (u:=10007) (v:=10207) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037616640=1795335821 :=
  positive_midpoint (a:=42037493760) (b:=42037616640) (c:=42037739520) (lo:=1795330856) (mid:=1795335821) (hi:=1795340863) (u:=4965) (v:=5042) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42037862400=1795345925 :=
  positive_midpoint (a:=42037739520) (b:=42037862400) (c:=42037985280) (lo:=1795340863) (mid:=1795345925) (hi:=1795351070) (u:=5062) (v:=5145) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038476800=1795371195 :=
  positive_midpoint (a:=42037985280) (b:=42038476800) (c:=42038845440) (lo:=1795351070) (mid:=1795371195) (hi:=1795386240) (u:=20125) (v:=15045) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038231040=1795361137 :=
  positive_midpoint (a:=42037985280) (b:=42038231040) (c:=42038476800) (lo:=1795351070) (mid:=1795361137) (hi:=1795371195) (u:=10067) (v:=10058) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038108160=1795356070 :=
  positive_midpoint (a:=42037985280) (b:=42038108160) (c:=42038231040) (lo:=1795351070) (mid:=1795356070) (hi:=1795361137) (u:=5000) (v:=5067) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038353920=1795366189 :=
  positive_midpoint (a:=42038231040) (b:=42038353920) (c:=42038476800) (lo:=1795361137) (mid:=1795366189) (hi:=1795371195) (u:=5052) (v:=5006) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038599680=1795376233 :=
  positive_midpoint (a:=42038476800) (b:=42038599680) (c:=42038845440) (lo:=1795371195) (mid:=1795376233) (hi:=1795386240) (u:=5038) (v:=10007) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038532519=1795373468 :=
  positive_midpoint (a:=42038476800) (b:=42038532519) (c:=42038599680) (lo:=1795371195) (mid:=1795373468) (hi:=1795376233) (u:=2273) (v:=2765) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038722560=1795381161 :=
  positive_midpoint (a:=42038599680) (b:=42038722560) (c:=42038845440) (lo:=1795376233) (mid:=1795381161) (hi:=1795386240) (u:=4928) (v:=5079) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039828480=1795426534 :=
  positive_midpoint (a:=42038845440) (b:=42039828480) (c:=42040811520) (lo:=1795386240) (mid:=1795426534) (hi:=1795466632) (u:=40294) (v:=40098) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039336960=1795406291 :=
  positive_midpoint (a:=42038845440) (b:=42039336960) (c:=42039828480) (lo:=1795386240) (mid:=1795406291) (hi:=1795426534) (u:=20051) (v:=20243) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039091200=1795396302 :=
  positive_midpoint (a:=42038845440) (b:=42039091200) (c:=42039336960) (lo:=1795386240) (mid:=1795396302) (hi:=1795406291) (u:=10062) (v:=9989) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42038968320=1795391230 :=
  positive_midpoint (a:=42038845440) (b:=42038968320) (c:=42039091200) (lo:=1795386240) (mid:=1795391230) (hi:=1795396302) (u:=4990) (v:=5072) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039214080=1795401363 :=
  positive_midpoint (a:=42039091200) (b:=42039214080) (c:=42039336960) (lo:=1795396302) (mid:=1795401363) (hi:=1795406291) (u:=5061) (v:=4928) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039582720=1795416491 :=
  positive_midpoint (a:=42039336960) (b:=42039582720) (c:=42039828480) (lo:=1795406291) (mid:=1795416491) (hi:=1795426534) (u:=10200) (v:=10043) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039459840=1795411415 :=
  positive_midpoint (a:=42039336960) (b:=42039459840) (c:=42039582720) (lo:=1795406291) (mid:=1795411415) (hi:=1795416491) (u:=5124) (v:=5076) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039705600=1795421530 :=
  positive_midpoint (a:=42039582720) (b:=42039705600) (c:=42039828480) (lo:=1795416491) (mid:=1795421530) (hi:=1795426534) (u:=5039) (v:=5004) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040320000=1795446535 :=
  positive_midpoint (a:=42039828480) (b:=42040320000) (c:=42040811520) (lo:=1795426534) (mid:=1795446535) (hi:=1795466632) (u:=20001) (v:=20097) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040074240=1795436527 :=
  positive_midpoint (a:=42039828480) (b:=42040074240) (c:=42040320000) (lo:=1795426534) (mid:=1795436527) (hi:=1795446535) (u:=9993) (v:=10008) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42039951360=1795431544 :=
  positive_midpoint (a:=42039828480) (b:=42039951360) (c:=42040074240) (lo:=1795426534) (mid:=1795431544) (hi:=1795436527) (u:=5010) (v:=4983) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040197120=1795441553 :=
  positive_midpoint (a:=42040074240) (b:=42040197120) (c:=42040320000) (lo:=1795436527) (mid:=1795441553) (hi:=1795446535) (u:=5026) (v:=4982) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040565760=1795456679 :=
  positive_midpoint (a:=42040320000) (b:=42040565760) (c:=42040811520) (lo:=1795446535) (mid:=1795456679) (hi:=1795466632) (u:=10144) (v:=9953) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040442880=1795451593 :=
  positive_midpoint (a:=42040320000) (b:=42040442880) (c:=42040565760) (lo:=1795446535) (mid:=1795451593) (hi:=1795456679) (u:=5058) (v:=5086) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040688640=1795461643 :=
  positive_midpoint (a:=42040565760) (b:=42040688640) (c:=42040811520) (lo:=1795456679) (mid:=1795461643) (hi:=1795466632) (u:=4964) (v:=4989) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank237901FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (42034291575:ℕ).primeCounting=1795200060 := c1992 h0 h1
theorem rank237883FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (42037472202:ℕ).primeCounting=1795329988 := c2019 h0 h1
theorem rank237877FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (42038532518:ℕ).primeCounting=1795373468 := c2029 h0 h1
end ConfirmedCensus41802915840To42306232320
