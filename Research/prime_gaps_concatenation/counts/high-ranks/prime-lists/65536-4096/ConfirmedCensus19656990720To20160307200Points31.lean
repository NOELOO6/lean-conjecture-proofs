module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c2016 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856595667=876160114 :=
  positive_midpoint (a:=19853352960) (b:=19856595667) (c:=19859619840) (lo:=876023130) (mid:=876160114) (hi:=876287643) (u:=136984) (v:=127529) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855073280=876096017 :=
  positive_midpoint (a:=19853352960) (b:=19855073280) (c:=19856595667) (lo:=876023130) (mid:=876096017) (hi:=876160114) (u:=72887) (v:=64097) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854336000=876064907 :=
  positive_midpoint (a:=19853352960) (b:=19854336000) (c:=19855073280) (lo:=876023130) (mid:=876064907) (hi:=876096017) (u:=41777) (v:=31110) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853844480=876044016 :=
  positive_midpoint (a:=19853352960) (b:=19853844480) (c:=19854336000) (lo:=876023130) (mid:=876044016) (hi:=876064907) (u:=20886) (v:=20891) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853598720=876033673 :=
  positive_midpoint (a:=19853352960) (b:=19853598720) (c:=19853844480) (lo:=876023130) (mid:=876033673) (hi:=876044016) (u:=10543) (v:=10343) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853475840=876028389 :=
  positive_midpoint (a:=19853352960) (b:=19853475840) (c:=19853598720) (lo:=876023130) (mid:=876028389) (hi:=876033673) (u:=5259) (v:=5284) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853721600=876038773 :=
  positive_midpoint (a:=19853598720) (b:=19853721600) (c:=19853844480) (lo:=876033673) (mid:=876038773) (hi:=876044016) (u:=5100) (v:=5243) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854090240=876054448 :=
  positive_midpoint (a:=19853844480) (b:=19854090240) (c:=19854336000) (lo:=876044016) (mid:=876054448) (hi:=876064907) (u:=10432) (v:=10459) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853967360=876049268 :=
  positive_midpoint (a:=19853844480) (b:=19853967360) (c:=19854090240) (lo:=876044016) (mid:=876049268) (hi:=876054448) (u:=5252) (v:=5180) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854213120=876059662 :=
  positive_midpoint (a:=19854090240) (b:=19854213120) (c:=19854336000) (lo:=876054448) (mid:=876059662) (hi:=876064907) (u:=5214) (v:=5245) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854704640=876080448 :=
  positive_midpoint (a:=19854336000) (b:=19854704640) (c:=19855073280) (lo:=876064907) (mid:=876080448) (hi:=876096017) (u:=15541) (v:=15569) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854545599=876073700 :=
  positive_midpoint (a:=19854336000) (b:=19854545599) (c:=19854704640) (lo:=876064907) (mid:=876073700) (hi:=876080448) (u:=8793) (v:=6748) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854458880=876070064 :=
  positive_midpoint (a:=19854336000) (b:=19854458880) (c:=19854545599) (lo:=876064907) (mid:=876070064) (hi:=876073700) (u:=5157) (v:=3636) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854581760=876075239 :=
  positive_midpoint (a:=19854545599) (b:=19854581760) (c:=19854704640) (lo:=876073700) (mid:=876075239) (hi:=876080448) (u:=1539) (v:=5209) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854939810=876090410 :=
  positive_midpoint (a:=19854704640) (b:=19854939810) (c:=19855073280) (lo:=876080448) (mid:=876090410) (hi:=876096017) (u:=9962) (v:=5607) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854827520=876085712 :=
  positive_midpoint (a:=19854704640) (b:=19854827520) (c:=19854939810) (lo:=876080448) (mid:=876085712) (hi:=876090410) (u:=5264) (v:=4698) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19854950400=876090853 :=
  positive_midpoint (a:=19854939810) (b:=19854950400) (c:=19855073280) (lo:=876090410) (mid:=876090853) (hi:=876096017) (u:=443) (v:=5164) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855933440=876132198 :=
  positive_midpoint (a:=19855073280) (b:=19855933440) (c:=19856595667) (lo:=876096017) (mid:=876132198) (hi:=876160114) (u:=36181) (v:=27916) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855441920=876111629 :=
  positive_midpoint (a:=19855073280) (b:=19855441920) (c:=19855933440) (lo:=876096017) (mid:=876111629) (hi:=876132198) (u:=15612) (v:=20569) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855196160=876101185 :=
  positive_midpoint (a:=19855073280) (b:=19855196160) (c:=19855441920) (lo:=876096017) (mid:=876101185) (hi:=876111629) (u:=5168) (v:=10444) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855176344=876100365 :=
  positive_midpoint (a:=19855073280) (b:=19855176344) (c:=19855196160) (lo:=876096017) (mid:=876100365) (hi:=876101185) (u:=4348) (v:=820) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855319040=876106472 :=
  positive_midpoint (a:=19855196160) (b:=19855319040) (c:=19855441920) (lo:=876101185) (mid:=876106472) (hi:=876111629) (u:=5287) (v:=5157) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855687680=876121940 :=
  positive_midpoint (a:=19855441920) (b:=19855687680) (c:=19855933440) (lo:=876111629) (mid:=876121940) (hi:=876132198) (u:=10311) (v:=10258) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855564800=876116789 :=
  positive_midpoint (a:=19855441920) (b:=19855564800) (c:=19855687680) (lo:=876111629) (mid:=876116789) (hi:=876121940) (u:=5160) (v:=5151) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19855810560=876127051 :=
  positive_midpoint (a:=19855687680) (b:=19855810560) (c:=19855933440) (lo:=876121940) (mid:=876127051) (hi:=876132198) (u:=5111) (v:=5147) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856201390=876143494 :=
  positive_midpoint (a:=19855933440) (b:=19856201390) (c:=19856595667) (lo:=876132198) (mid:=876143494) (hi:=876160114) (u:=11296) (v:=16620) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856122537=876140204 :=
  positive_midpoint (a:=19855933440) (b:=19856122537) (c:=19856201390) (lo:=876132198) (mid:=876140204) (hi:=876143494) (u:=8006) (v:=3290) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856056320=876137439 :=
  positive_midpoint (a:=19855933440) (b:=19856056320) (c:=19856122537) (lo:=876132198) (mid:=876137439) (hi:=876140204) (u:=5241) (v:=2765) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856179200=876142586 :=
  positive_midpoint (a:=19856122537) (b:=19856179200) (c:=19856201390) (lo:=876140204) (mid:=876142586) (hi:=876143494) (u:=2382) (v:=908) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856424960=876152942 :=
  positive_midpoint (a:=19856201390) (b:=19856424960) (c:=19856595667) (lo:=876143494) (mid:=876152942) (hi:=876160114) (u:=9448) (v:=7172) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856302080=876147744 :=
  positive_midpoint (a:=19856201390) (b:=19856302080) (c:=19856424960) (lo:=876143494) (mid:=876147744) (hi:=876152942) (u:=4250) (v:=5198) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856547840=876158077 :=
  positive_midpoint (a:=19856424960) (b:=19856547840) (c:=19856595667) (lo:=876152942) (mid:=876158077) (hi:=876160114) (u:=5135) (v:=2037) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858145280=876225448 :=
  positive_midpoint (a:=19856595667) (b:=19858145280) (c:=19859619840) (lo:=876160114) (mid:=876225448) (hi:=876287643) (u:=65334) (v:=62195) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857285120=876189046 :=
  positive_midpoint (a:=19856595667) (b:=19857285120) (c:=19858145280) (lo:=876160114) (mid:=876189046) (hi:=876225448) (u:=28932) (v:=36402) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856916480=876173493 :=
  positive_midpoint (a:=19856595667) (b:=19856916480) (c:=19857285120) (lo:=876160114) (mid:=876173493) (hi:=876189046) (u:=13379) (v:=15553) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856674524=876163400 :=
  positive_midpoint (a:=19856595667) (b:=19856674524) (c:=19856916480) (lo:=876160114) (mid:=876163400) (hi:=876173493) (u:=3286) (v:=10093) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856670720=876163250 :=
  positive_midpoint (a:=19856595667) (b:=19856670720) (c:=19856674524) (lo:=876160114) (mid:=876163250) (hi:=876163400) (u:=3136) (v:=150) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19856793600=876168394 :=
  positive_midpoint (a:=19856674524) (b:=19856793600) (c:=19856916480) (lo:=876163400) (mid:=876168394) (hi:=876173493) (u:=4994) (v:=5099) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857068819=876179971 :=
  positive_midpoint (a:=19856916480) (b:=19857068819) (c:=19857285120) (lo:=876173493) (mid:=876179971) (hi:=876189046) (u:=6478) (v:=9075) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857039360=876178700 :=
  positive_midpoint (a:=19856916480) (b:=19857039360) (c:=19857068819) (lo:=876173493) (mid:=876178700) (hi:=876179971) (u:=5207) (v:=1271) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857162240=876183930 :=
  positive_midpoint (a:=19857068819) (b:=19857162240) (c:=19857285120) (lo:=876179971) (mid:=876183930) (hi:=876189046) (u:=3959) (v:=5116) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857653760=876204642 :=
  positive_midpoint (a:=19857285120) (b:=19857653760) (c:=19858145280) (lo:=876189046) (mid:=876204642) (hi:=876225448) (u:=15596) (v:=20806) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857408000=876194205 :=
  positive_midpoint (a:=19857285120) (b:=19857408000) (c:=19857653760) (lo:=876189046) (mid:=876194205) (hi:=876204642) (u:=5159) (v:=10437) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857305404=876189904 :=
  positive_midpoint (a:=19857285120) (b:=19857305404) (c:=19857408000) (lo:=876189046) (mid:=876189904) (hi:=876194205) (u:=858) (v:=4301) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857530880=876199442 :=
  positive_midpoint (a:=19857408000) (b:=19857530880) (c:=19857653760) (lo:=876194205) (mid:=876199442) (hi:=876204642) (u:=5237) (v:=5200) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857899520=876214957 :=
  positive_midpoint (a:=19857653760) (b:=19857899520) (c:=19858145280) (lo:=876204642) (mid:=876214957) (hi:=876225448) (u:=10315) (v:=10491) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19857776640=876209899 :=
  positive_midpoint (a:=19857653760) (b:=19857776640) (c:=19857899520) (lo:=876204642) (mid:=876209899) (hi:=876214957) (u:=5257) (v:=5058) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858022400=876220165 :=
  positive_midpoint (a:=19857899520) (b:=19858022400) (c:=19858145280) (lo:=876214957) (mid:=876220165) (hi:=876225448) (u:=5208) (v:=5283) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858961655=876259916 :=
  positive_midpoint (a:=19858145280) (b:=19858961655) (c:=19859619840) (lo:=876225448) (mid:=876259916) (hi:=876287643) (u:=34468) (v:=27727) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858513920=876241104 :=
  positive_midpoint (a:=19858145280) (b:=19858513920) (c:=19858961655) (lo:=876225448) (mid:=876241104) (hi:=876259916) (u:=15656) (v:=18812) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858391040=876235839 :=
  positive_midpoint (a:=19858145280) (b:=19858391040) (c:=19858513920) (lo:=876225448) (mid:=876235839) (hi:=876241104) (u:=10391) (v:=5265) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858268160=876230631 :=
  positive_midpoint (a:=19858145280) (b:=19858268160) (c:=19858391040) (lo:=876225448) (mid:=876230631) (hi:=876235839) (u:=5183) (v:=5208) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858488412=876240021 :=
  positive_midpoint (a:=19858391040) (b:=19858488412) (c:=19858513920) (lo:=876235839) (mid:=876240021) (hi:=876241104) (u:=4182) (v:=1083) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858759680=876251421 :=
  positive_midpoint (a:=19858513920) (b:=19858759680) (c:=19858961655) (lo:=876241104) (mid:=876251421) (hi:=876259916) (u:=10317) (v:=8495) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858636800=876246282 :=
  positive_midpoint (a:=19858513920) (b:=19858636800) (c:=19858759680) (lo:=876241104) (mid:=876246282) (hi:=876251421) (u:=5178) (v:=5139) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19858882560=876256617 :=
  positive_midpoint (a:=19858759680) (b:=19858882560) (c:=19858961655) (lo:=876251421) (mid:=876256617) (hi:=876259916) (u:=5196) (v:=3299) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859251200=876272118 :=
  positive_midpoint (a:=19858961655) (b:=19859251200) (c:=19859619840) (lo:=876259916) (mid:=876272118) (hi:=876287643) (u:=12202) (v:=15525) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859040531=876263289 :=
  positive_midpoint (a:=19858961655) (b:=19859040531) (c:=19859251200) (lo:=876259916) (mid:=876263289) (hi:=876272118) (u:=3373) (v:=8829) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859005440=876261804 :=
  positive_midpoint (a:=19858961655) (b:=19859005440) (c:=19859040531) (lo:=876259916) (mid:=876261804) (hi:=876263289) (u:=1888) (v:=1485) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859128320=876266986 :=
  positive_midpoint (a:=19859040531) (b:=19859128320) (c:=19859251200) (lo:=876263289) (mid:=876266986) (hi:=876272118) (u:=3697) (v:=5132) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859374080=876277282 :=
  positive_midpoint (a:=19859251200) (b:=19859374080) (c:=19859619840) (lo:=876272118) (mid:=876277282) (hi:=876287643) (u:=5164) (v:=10361) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859277163=876273215 :=
  positive_midpoint (a:=19859251200) (b:=19859277163) (c:=19859374080) (lo:=876272118) (mid:=876273215) (hi:=876277282) (u:=1097) (v:=4067) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859496960=876282488 :=
  positive_midpoint (a:=19859374080) (b:=19859496960) (c:=19859619840) (lo:=876277282) (mid:=876282488) (hi:=876287643) (u:=5206) (v:=5155) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank503663FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19854545598:ℕ).primeCounting=876073700 := c1994 h0 h1
theorem rank503653FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19854939809:ℕ).primeCounting=876090410 := c1998 h0 h1
theorem rank503647FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19855176343:ℕ).primeCounting=876100365 := c2001 h0 h1
theorem rank503623FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19856122536:ℕ).primeCounting=876140204 := c2010 h0 h1
theorem rank503621FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19856201389:ℕ).primeCounting=876143494 := c2012 h0 h1
theorem rank503611FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19856595666:ℕ).primeCounting=876160114 := c2016 h0 h1
theorem rank503609FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19856674523:ℕ).primeCounting=876163400 := c2018 h0 h1
theorem rank503599FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19857068818:ℕ).primeCounting=876179971 := c2022 h0 h1
theorem rank503593FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19857305403:ℕ).primeCounting=876189904 := c2025 h0 h1
theorem rank503563FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19858488411:ℕ).primeCounting=876240021 := c2035 h0 h1
theorem rank503551FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19858961654:ℕ).primeCounting=876259916 := c2040 h0 h1
theorem rank503549FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19859040530:ℕ).primeCounting=876263289 := c2042 h0 h1
theorem rank503543FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19859277162:ℕ).primeCounting=876273215 := c2045 h0 h1
end ConfirmedCensus19656990720To20160307200
