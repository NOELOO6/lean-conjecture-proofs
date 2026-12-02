module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c2016 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525824000=1733489546 :=
  positive_midpoint (a:=40522137600) (b:=40525824000) (c:=40529633280) (lo:=1733338351) (mid:=1733489546) (hi:=1733645643) (u:=151195) (v:=156097) b1984_2016 b2016_2048 (c1984 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2000 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523857920=1733408838 :=
  positive_midpoint (a:=40522137600) (b:=40523857920) (c:=40525824000) (lo:=1733338351) (mid:=1733408838) (hi:=1733489546) (u:=70487) (v:=80708) b1984_2000 b2000_2016 (c1984 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c1992 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523071811=1733376663 :=
  positive_midpoint (a:=40522137600) (b:=40523071811) (c:=40523857920) (lo:=1733338351) (mid:=1733376663) (hi:=1733408838) (u:=38312) (v:=32175) b1984_1992 b1992_2000 (c1984 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1988 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522629120=1733358400 :=
  positive_midpoint (a:=40522137600) (b:=40522629120) (c:=40523071811) (lo:=1733338351) (mid:=1733358400) (hi:=1733376663) (u:=20049) (v:=18263) b1984_1988 b1988_1992 (c1984 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1986 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522383360=1733348322 :=
  positive_midpoint (a:=40522137600) (b:=40522383360) (c:=40522629120) (lo:=1733338351) (mid:=1733348322) (hi:=1733358400) (u:=9971) (v:=10078) b1984_1986 b1986_1988 (c1984 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1985 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522260480=1733343338 :=
  positive_midpoint (a:=40522137600) (b:=40522260480) (c:=40522383360) (lo:=1733338351) (mid:=1733343338) (hi:=1733348322) (u:=4987) (v:=4984) delta1984 delta1985 (c1984 h0 h1) (c1986 h0 h1) (by decide) (by decide)
theorem c1987 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522506240=1733353385 :=
  positive_midpoint (a:=40522383360) (b:=40522506240) (c:=40522629120) (lo:=1733348322) (mid:=1733353385) (hi:=1733358400) (u:=5063) (v:=5015) delta1986 delta1987 (c1986 h0 h1) (c1988 h0 h1) (by decide) (by decide)
theorem c1990 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522874880=1733368517 :=
  positive_midpoint (a:=40522629120) (b:=40522874880) (c:=40523071811) (lo:=1733358400) (mid:=1733368517) (hi:=1733376663) (u:=10117) (v:=8146) b1988_1990 b1990_1992 (c1988 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1989 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522752000=1733363480 :=
  positive_midpoint (a:=40522629120) (b:=40522752000) (c:=40522874880) (lo:=1733358400) (mid:=1733363480) (hi:=1733368517) (u:=5080) (v:=5037) delta1988 delta1989 (c1988 h0 h1) (c1990 h0 h1) (by decide) (by decide)
theorem c1991 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522997760=1733373618 :=
  positive_midpoint (a:=40522874880) (b:=40522997760) (c:=40523071811) (lo:=1733368517) (mid:=1733373618) (hi:=1733376663) (u:=5101) (v:=3045) delta1990 delta1991 (c1990 h0 h1) (c1992 h0 h1) (by decide) (by decide)
theorem c1996 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523489280=1733393702 :=
  positive_midpoint (a:=40523071811) (b:=40523489280) (c:=40523857920) (lo:=1733376663) (mid:=1733393702) (hi:=1733408838) (u:=17039) (v:=15136) b1992_1996 b1996_2000 (c1992 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1994 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523243520=1733383727 :=
  positive_midpoint (a:=40523071811) (b:=40523243520) (c:=40523489280) (lo:=1733376663) (mid:=1733383727) (hi:=1733393702) (u:=7064) (v:=9975) b1992_1994 b1994_1996 (c1992 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1993 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523120640=1733378677 :=
  positive_midpoint (a:=40523071811) (b:=40523120640) (c:=40523243520) (lo:=1733376663) (mid:=1733378677) (hi:=1733383727) (u:=2014) (v:=5050) delta1992 delta1993 (c1992 h0 h1) (c1994 h0 h1) (by decide) (by decide)
theorem c1995 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523366400=1733388691 :=
  positive_midpoint (a:=40523243520) (b:=40523366400) (c:=40523489280) (lo:=1733383727) (mid:=1733388691) (hi:=1733393702) (u:=4964) (v:=5011) delta1994 delta1995 (c1994 h0 h1) (c1996 h0 h1) (by decide) (by decide)
theorem c1998 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523728670=1733403487 :=
  positive_midpoint (a:=40523489280) (b:=40523728670) (c:=40523857920) (lo:=1733393702) (mid:=1733403487) (hi:=1733408838) (u:=9785) (v:=5351) b1996_1998 b1998_2000 (c1996 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c1997 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523612160=1733398663 :=
  positive_midpoint (a:=40523489280) (b:=40523612160) (c:=40523728670) (lo:=1733393702) (mid:=1733398663) (hi:=1733403487) (u:=4961) (v:=4824) delta1996 delta1997 (c1996 h0 h1) (c1998 h0 h1) (by decide) (by decide)
theorem c1999 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523735040=1733403755 :=
  positive_midpoint (a:=40523728670) (b:=40523735040) (c:=40523857920) (lo:=1733403487) (mid:=1733403755) (hi:=1733408838) (u:=268) (v:=5083) delta1998 delta1999 (c1998 h0 h1) (c2000 h0 h1) (by decide) (by decide)
theorem c2008 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524840960=1733449084 :=
  positive_midpoint (a:=40523857920) (b:=40524840960) (c:=40525824000) (lo:=1733408838) (mid:=1733449084) (hi:=1733489546) (u:=40246) (v:=40462) b2000_2008 b2008_2016 (c2000 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2004 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524349440=1733429022 :=
  positive_midpoint (a:=40523857920) (b:=40524349440) (c:=40524840960) (lo:=1733408838) (mid:=1733429022) (hi:=1733449084) (u:=20184) (v:=20062) b2000_2004 b2004_2008 (c2000 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2002 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524103680=1733418969 :=
  positive_midpoint (a:=40523857920) (b:=40524103680) (c:=40524349440) (lo:=1733408838) (mid:=1733418969) (hi:=1733429022) (u:=10131) (v:=10053) b2000_2002 b2002_2004 (c2000 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2001 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40523980800=1733413815 :=
  positive_midpoint (a:=40523857920) (b:=40523980800) (c:=40524103680) (lo:=1733408838) (mid:=1733413815) (hi:=1733418969) (u:=4977) (v:=5154) delta2000 delta2001 (c2000 h0 h1) (c2002 h0 h1) (by decide) (by decide)
theorem c2003 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524226560=1733423956 :=
  positive_midpoint (a:=40524103680) (b:=40524226560) (c:=40524349440) (lo:=1733418969) (mid:=1733423956) (hi:=1733429022) (u:=4987) (v:=5066) delta2002 delta2003 (c2002 h0 h1) (c2004 h0 h1) (by decide) (by decide)
theorem c2006 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524595200=1733438980 :=
  positive_midpoint (a:=40524349440) (b:=40524595200) (c:=40524840960) (lo:=1733429022) (mid:=1733438980) (hi:=1733449084) (u:=9958) (v:=10104) b2004_2006 b2006_2008 (c2004 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2005 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524472320=1733433985 :=
  positive_midpoint (a:=40524349440) (b:=40524472320) (c:=40524595200) (lo:=1733429022) (mid:=1733433985) (hi:=1733438980) (u:=4963) (v:=4995) delta2004 delta2005 (c2004 h0 h1) (c2006 h0 h1) (by decide) (by decide)
theorem c2007 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524718080=1733444035 :=
  positive_midpoint (a:=40524595200) (b:=40524718080) (c:=40524840960) (lo:=1733438980) (mid:=1733444035) (hi:=1733449084) (u:=5055) (v:=5049) delta2006 delta2007 (c2006 h0 h1) (c2008 h0 h1) (by decide) (by decide)
theorem c2012 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525332480=1733469343 :=
  positive_midpoint (a:=40524840960) (b:=40525332480) (c:=40525824000) (lo:=1733449084) (mid:=1733469343) (hi:=1733489546) (u:=20259) (v:=20203) b2008_2012 b2012_2016 (c2008 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2010 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525086720=1733459167 :=
  positive_midpoint (a:=40524840960) (b:=40525086720) (c:=40525332480) (lo:=1733449084) (mid:=1733459167) (hi:=1733469343) (u:=10083) (v:=10176) b2008_2010 b2010_2012 (c2008 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2009 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40524963840=1733454136 :=
  positive_midpoint (a:=40524840960) (b:=40524963840) (c:=40525086720) (lo:=1733449084) (mid:=1733454136) (hi:=1733459167) (u:=5052) (v:=5031) delta2008 delta2009 (c2008 h0 h1) (c2010 h0 h1) (by decide) (by decide)
theorem c2011 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525209600=1733464208 :=
  positive_midpoint (a:=40525086720) (b:=40525209600) (c:=40525332480) (lo:=1733459167) (mid:=1733464208) (hi:=1733469343) (u:=5041) (v:=5135) delta2010 delta2011 (c2010 h0 h1) (c2012 h0 h1) (by decide) (by decide)
theorem c2014 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525578240=1733479395 :=
  positive_midpoint (a:=40525332480) (b:=40525578240) (c:=40525824000) (lo:=1733469343) (mid:=1733479395) (hi:=1733489546) (u:=10052) (v:=10151) b2012_2014 b2014_2016 (c2012 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2013 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525455360=1733474385 :=
  positive_midpoint (a:=40525332480) (b:=40525455360) (c:=40525578240) (lo:=1733469343) (mid:=1733474385) (hi:=1733479395) (u:=5042) (v:=5010) delta2012 delta2013 (c2012 h0 h1) (c2014 h0 h1) (by decide) (by decide)
theorem c2015 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525701120=1733484524 :=
  positive_midpoint (a:=40525578240) (b:=40525701120) (c:=40525824000) (lo:=1733479395) (mid:=1733484524) (hi:=1733489546) (u:=5129) (v:=5022) delta2014 delta2015 (c2014 h0 h1) (c2016 h0 h1) (by decide) (by decide)
theorem c2032 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527790080=1733569969 :=
  positive_midpoint (a:=40525824000) (b:=40527790080) (c:=40529633280) (lo:=1733489546) (mid:=1733569969) (hi:=1733645643) (u:=80423) (v:=75674) b2016_2032 b2032_2048 (c2016 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2024 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526807040=1733529840 :=
  positive_midpoint (a:=40525824000) (b:=40526807040) (c:=40527790080) (lo:=1733489546) (mid:=1733529840) (hi:=1733569969) (u:=40294) (v:=40129) b2016_2024 b2024_2032 (c2016 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2020 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526315520=1733509742 :=
  positive_midpoint (a:=40525824000) (b:=40526315520) (c:=40526807040) (lo:=1733489546) (mid:=1733509742) (hi:=1733529840) (u:=20196) (v:=20098) b2016_2020 b2020_2024 (c2016 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2018 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526069760=1733499724 :=
  positive_midpoint (a:=40525824000) (b:=40526069760) (c:=40526315520) (lo:=1733489546) (mid:=1733499724) (hi:=1733509742) (u:=10178) (v:=10018) b2016_2018 b2018_2020 (c2016 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2017 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40525946880=1733494682 :=
  positive_midpoint (a:=40525824000) (b:=40525946880) (c:=40526069760) (lo:=1733489546) (mid:=1733494682) (hi:=1733499724) (u:=5136) (v:=5042) delta2016 delta2017 (c2016 h0 h1) (c2018 h0 h1) (by decide) (by decide)
theorem c2019 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526192640=1733504741 :=
  positive_midpoint (a:=40526069760) (b:=40526192640) (c:=40526315520) (lo:=1733499724) (mid:=1733504741) (hi:=1733509742) (u:=5017) (v:=5001) delta2018 delta2019 (c2018 h0 h1) (c2020 h0 h1) (by decide) (by decide)
theorem c2022 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526561280=1733519749 :=
  positive_midpoint (a:=40526315520) (b:=40526561280) (c:=40526807040) (lo:=1733509742) (mid:=1733519749) (hi:=1733529840) (u:=10007) (v:=10091) b2020_2022 b2022_2024 (c2020 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2021 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526438400=1733514820 :=
  positive_midpoint (a:=40526315520) (b:=40526438400) (c:=40526561280) (lo:=1733509742) (mid:=1733514820) (hi:=1733519749) (u:=5078) (v:=4929) delta2020 delta2021 (c2020 h0 h1) (c2022 h0 h1) (by decide) (by decide)
theorem c2023 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526684160=1733524788 :=
  positive_midpoint (a:=40526561280) (b:=40526684160) (c:=40526807040) (lo:=1733519749) (mid:=1733524788) (hi:=1733529840) (u:=5039) (v:=5052) delta2022 delta2023 (c2022 h0 h1) (c2024 h0 h1) (by decide) (by decide)
theorem c2028 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527298560=1733549893 :=
  positive_midpoint (a:=40526807040) (b:=40527298560) (c:=40527790080) (lo:=1733529840) (mid:=1733549893) (hi:=1733569969) (u:=20053) (v:=20076) b2024_2028 b2028_2032 (c2024 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2026 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527052800=1733539867 :=
  positive_midpoint (a:=40526807040) (b:=40527052800) (c:=40527298560) (lo:=1733529840) (mid:=1733539867) (hi:=1733549893) (u:=10027) (v:=10026) b2024_2026 b2026_2028 (c2024 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2025 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40526929920=1733534892 :=
  positive_midpoint (a:=40526807040) (b:=40526929920) (c:=40527052800) (lo:=1733529840) (mid:=1733534892) (hi:=1733539867) (u:=5052) (v:=4975) delta2024 delta2025 (c2024 h0 h1) (c2026 h0 h1) (by decide) (by decide)
theorem c2027 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527175680=1733544885 :=
  positive_midpoint (a:=40527052800) (b:=40527175680) (c:=40527298560) (lo:=1733539867) (mid:=1733544885) (hi:=1733549893) (u:=5018) (v:=5008) delta2026 delta2027 (c2026 h0 h1) (c2028 h0 h1) (by decide) (by decide)
theorem c2030 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527544320=1733559900 :=
  positive_midpoint (a:=40527298560) (b:=40527544320) (c:=40527790080) (lo:=1733549893) (mid:=1733559900) (hi:=1733569969) (u:=10007) (v:=10069) b2028_2030 b2030_2032 (c2028 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2029 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527421440=1733554970 :=
  positive_midpoint (a:=40527298560) (b:=40527421440) (c:=40527544320) (lo:=1733549893) (mid:=1733554970) (hi:=1733559900) (u:=5077) (v:=4930) delta2028 delta2029 (c2028 h0 h1) (c2030 h0 h1) (by decide) (by decide)
theorem c2031 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527667200=1733564939 :=
  positive_midpoint (a:=40527544320) (b:=40527667200) (c:=40527790080) (lo:=1733559900) (mid:=1733564939) (hi:=1733569969) (u:=5039) (v:=5030) delta2030 delta2031 (c2030 h0 h1) (c2032 h0 h1) (by decide) (by decide)
theorem c2040 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528655787=1733605674 :=
  positive_midpoint (a:=40527790080) (b:=40528655787) (c:=40529633280) (lo:=1733569969) (mid:=1733605674) (hi:=1733645643) (u:=35705) (v:=39969) b2032_2040 b2040_2048 (c2032 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2036 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528281600=1733590235 :=
  positive_midpoint (a:=40527790080) (b:=40528281600) (c:=40528655787) (lo:=1733569969) (mid:=1733590235) (hi:=1733605674) (u:=20266) (v:=15439) b2032_2036 b2036_2040 (c2032 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2034 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528035840=1733580112 :=
  positive_midpoint (a:=40527790080) (b:=40528035840) (c:=40528281600) (lo:=1733569969) (mid:=1733580112) (hi:=1733590235) (u:=10143) (v:=10123) b2032_2034 b2034_2036 (c2032 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2033 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40527912960=1733575075 :=
  positive_midpoint (a:=40527790080) (b:=40527912960) (c:=40528035840) (lo:=1733569969) (mid:=1733575075) (hi:=1733580112) (u:=5106) (v:=5037) delta2032 delta2033 (c2032 h0 h1) (c2034 h0 h1) (by decide) (by decide)
theorem c2035 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528158720=1733585151 :=
  positive_midpoint (a:=40528035840) (b:=40528158720) (c:=40528281600) (lo:=1733580112) (mid:=1733585151) (hi:=1733590235) (u:=5039) (v:=5084) delta2034 delta2035 (c2034 h0 h1) (c2036 h0 h1) (by decide) (by decide)
theorem c2038 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528527360=1733600433 :=
  positive_midpoint (a:=40528281600) (b:=40528527360) (c:=40528655787) (lo:=1733590235) (mid:=1733600433) (hi:=1733605674) (u:=10198) (v:=5241) b2036_2038 b2038_2040 (c2036 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2037 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528404480=1733595305 :=
  positive_midpoint (a:=40528281600) (b:=40528404480) (c:=40528527360) (lo:=1733590235) (mid:=1733595305) (hi:=1733600433) (u:=5070) (v:=5128) delta2036 delta2037 (c2036 h0 h1) (c2038 h0 h1) (by decide) (by decide)
theorem c2039 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528650240=1733605454 :=
  positive_midpoint (a:=40528527360) (b:=40528650240) (c:=40528655787) (lo:=1733600433) (mid:=1733605454) (hi:=1733605674) (u:=5021) (v:=220) delta2038 delta2039 (c2038 h0 h1) (c2040 h0 h1) (by decide) (by decide)
theorem c2044 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529141760=1733625452 :=
  positive_midpoint (a:=40528655787) (b:=40529141760) (c:=40529633280) (lo:=1733605674) (mid:=1733625452) (hi:=1733645643) (u:=19778) (v:=20191) b2040_2044 b2044_2048 (c2040 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2042 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528896000=1733615519 :=
  positive_midpoint (a:=40528655787) (b:=40528896000) (c:=40529141760) (lo:=1733605674) (mid:=1733615519) (hi:=1733625452) (u:=9845) (v:=9933) b2040_2042 b2042_2044 (c2040 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2041 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40528773120=1733610474 :=
  positive_midpoint (a:=40528655787) (b:=40528773120) (c:=40528896000) (lo:=1733605674) (mid:=1733610474) (hi:=1733615519) (u:=4800) (v:=5045) delta2040 delta2041 (c2040 h0 h1) (c2042 h0 h1) (by decide) (by decide)
theorem c2043 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529018880=1733620530 :=
  positive_midpoint (a:=40528896000) (b:=40529018880) (c:=40529141760) (lo:=1733615519) (mid:=1733620530) (hi:=1733625452) (u:=5011) (v:=4922) delta2042 delta2043 (c2042 h0 h1) (c2044 h0 h1) (by decide) (by decide)
theorem c2046 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529387520=1733635585 :=
  positive_midpoint (a:=40529141760) (b:=40529387520) (c:=40529633280) (lo:=1733625452) (mid:=1733635585) (hi:=1733645643) (u:=10133) (v:=10058) b2044_2046 b2046_2048 (c2044 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2045 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529264640=1733630504 :=
  positive_midpoint (a:=40529141760) (b:=40529264640) (c:=40529387520) (lo:=1733625452) (mid:=1733630504) (hi:=1733635585) (u:=5052) (v:=5081) delta2044 delta2045 (c2044 h0 h1) (c2046 h0 h1) (by decide) (by decide)
theorem c2047 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529510400=1733640623 :=
  positive_midpoint (a:=40529387520) (b:=40529510400) (c:=40529633280) (lo:=1733635585) (mid:=1733640623) (hi:=1733645643) (u:=5038) (v:=5020) delta2046 delta2047 (c2046 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem rank246773FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40523071810:ℕ).primeCounting=1733376663 := c1992 h0 h1
theorem rank246769FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40523728669:ℕ).primeCounting=1733403487 := c1998 h0 h1
theorem rank246739FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40528655786:ℕ).primeCounting=1733605674 := c2040 h0 h1
end ConfirmedCensus40292966400To40796282880
