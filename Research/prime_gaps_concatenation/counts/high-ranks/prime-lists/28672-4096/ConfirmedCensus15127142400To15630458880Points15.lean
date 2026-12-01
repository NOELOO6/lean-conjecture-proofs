module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c992 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213649920=679297536 :=
  positive_midpoint (a:=15210721734) (b:=15213649920) (c:=15216476160) (lo:=679172665) (mid:=679297536) (hi:=679418179) (u:=124871) (v:=120643) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212298240=679239806 :=
  positive_midpoint (a:=15210721734) (b:=15212298240) (c:=15213649920) (lo:=679172665) (mid:=679239806) (hi:=679297536) (u:=67141) (v:=57730) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211438080=679203227 :=
  positive_midpoint (a:=15210721734) (b:=15211438080) (c:=15212298240) (lo:=679172665) (mid:=679203227) (hi:=679239806) (u:=30562) (v:=36579) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211138204=679190416 :=
  positive_midpoint (a:=15210721734) (b:=15211138204) (c:=15211438080) (lo:=679172665) (mid:=679190416) (hi:=679203227) (u:=17751) (v:=12811) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15210946560=679182309 :=
  positive_midpoint (a:=15210721734) (b:=15210946560) (c:=15211138204) (lo:=679172665) (mid:=679182309) (hi:=679190416) (u:=9644) (v:=8107) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15210823680=679177066 :=
  positive_midpoint (a:=15210721734) (b:=15210823680) (c:=15210946560) (lo:=679172665) (mid:=679177066) (hi:=679182309) (u:=4401) (v:=5243) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211069440=679187542 :=
  positive_midpoint (a:=15210946560) (b:=15211069440) (c:=15211138204) (lo:=679182309) (mid:=679187542) (hi:=679190416) (u:=5233) (v:=2874) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211315200=679197960 :=
  positive_midpoint (a:=15211138204) (b:=15211315200) (c:=15211438080) (lo:=679190416) (mid:=679197960) (hi:=679203227) (u:=7544) (v:=5267) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211192320=679192747 :=
  positive_midpoint (a:=15211138204) (b:=15211192320) (c:=15211315200) (lo:=679190416) (mid:=679192747) (hi:=679197960) (u:=2331) (v:=5213) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211369587=679200228 :=
  positive_midpoint (a:=15211315200) (b:=15211369587) (c:=15211438080) (lo:=679197960) (mid:=679200228) (hi:=679203227) (u:=2268) (v:=2999) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211832372=679219962 :=
  positive_midpoint (a:=15211438080) (b:=15211832372) (c:=15212298240) (lo:=679203227) (mid:=679219962) (hi:=679239806) (u:=16735) (v:=19844) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211683840=679213722 :=
  positive_midpoint (a:=15211438080) (b:=15211683840) (c:=15211832372) (lo:=679203227) (mid:=679213722) (hi:=679219962) (u:=10495) (v:=6240) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211560960=679208430 :=
  positive_midpoint (a:=15211438080) (b:=15211560960) (c:=15211683840) (lo:=679203227) (mid:=679208430) (hi:=679213722) (u:=5203) (v:=5292) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211806720=679218887 :=
  positive_midpoint (a:=15211683840) (b:=15211806720) (c:=15211832372) (lo:=679213722) (mid:=679218887) (hi:=679219962) (u:=5165) (v:=1075) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212052480=679229321 :=
  positive_midpoint (a:=15211832372) (b:=15212052480) (c:=15212298240) (lo:=679219962) (mid:=679229321) (hi:=679239806) (u:=9359) (v:=10485) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15211929600=679224075 :=
  positive_midpoint (a:=15211832372) (b:=15211929600) (c:=15212052480) (lo:=679219962) (mid:=679224075) (hi:=679229321) (u:=4113) (v:=5246) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212175360=679234511 :=
  positive_midpoint (a:=15212052480) (b:=15212175360) (c:=15212298240) (lo:=679229321) (mid:=679234511) (hi:=679239806) (u:=5190) (v:=5295) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213035520=679271277 :=
  positive_midpoint (a:=15212298240) (b:=15213035520) (c:=15213649920) (lo:=679239806) (mid:=679271277) (hi:=679297536) (u:=31471) (v:=26259) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212665457=679255413 :=
  positive_midpoint (a:=15212298240) (b:=15212665457) (c:=15213035520) (lo:=679239806) (mid:=679255413) (hi:=679271277) (u:=15607) (v:=15864) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212421120=679244985 :=
  positive_midpoint (a:=15212298240) (b:=15212421120) (c:=15212665457) (lo:=679239806) (mid:=679244985) (hi:=679255413) (u:=5179) (v:=10428) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212341469=679241600 :=
  positive_midpoint (a:=15212298240) (b:=15212341469) (c:=15212421120) (lo:=679239806) (mid:=679241600) (hi:=679244985) (u:=1794) (v:=3385) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212544000=679250205 :=
  positive_midpoint (a:=15212421120) (b:=15212544000) (c:=15212665457) (lo:=679244985) (mid:=679250205) (hi:=679255413) (u:=5220) (v:=5208) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212789760=679260783 :=
  positive_midpoint (a:=15212665457) (b:=15212789760) (c:=15213035520) (lo:=679255413) (mid:=679260783) (hi:=679271277) (u:=5370) (v:=10494) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212666880=679255480 :=
  positive_midpoint (a:=15212665457) (b:=15212666880) (c:=15212789760) (lo:=679255413) (mid:=679255480) (hi:=679260783) (u:=67) (v:=5303) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15212912640=679266046 :=
  positive_midpoint (a:=15212789760) (b:=15212912640) (c:=15213035520) (lo:=679260783) (mid:=679266046) (hi:=679271277) (u:=5263) (v:=5231) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213404160=679287098 :=
  positive_midpoint (a:=15213035520) (b:=15213404160) (c:=15213649920) (lo:=679271277) (mid:=679287098) (hi:=679297536) (u:=15821) (v:=10438) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213220898=679279216 :=
  positive_midpoint (a:=15213035520) (b:=15213220898) (c:=15213404160) (lo:=679271277) (mid:=679279216) (hi:=679287098) (u:=7939) (v:=7882) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213158400=679276520 :=
  positive_midpoint (a:=15213035520) (b:=15213158400) (c:=15213220898) (lo:=679271277) (mid:=679276520) (hi:=679279216) (u:=5243) (v:=2696) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213281280=679281747 :=
  positive_midpoint (a:=15213220898) (b:=15213281280) (c:=15213404160) (lo:=679279216) (mid:=679281747) (hi:=679287098) (u:=2531) (v:=5351) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213498634=679291137 :=
  positive_midpoint (a:=15213404160) (b:=15213498634) (c:=15213649920) (lo:=679287098) (mid:=679291137) (hi:=679297536) (u:=4039) (v:=6399) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213452344=679289137 :=
  positive_midpoint (a:=15213404160) (b:=15213452344) (c:=15213498634) (lo:=679287098) (mid:=679289137) (hi:=679291137) (u:=2039) (v:=2000) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213527040=679292359 :=
  positive_midpoint (a:=15213498634) (b:=15213527040) (c:=15213649920) (lo:=679291137) (mid:=679292359) (hi:=679297536) (u:=1222) (v:=5177) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215001600=679355299 :=
  positive_midpoint (a:=15213649920) (b:=15215001600) (c:=15216476160) (lo:=679297536) (mid:=679355299) (hi:=679418179) (u:=57763) (v:=62880) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214264320=679323670 :=
  positive_midpoint (a:=15213649920) (b:=15214264320) (c:=15215001600) (lo:=679297536) (mid:=679323670) (hi:=679355299) (u:=26134) (v:=31629) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214007842=679312795 :=
  positive_midpoint (a:=15213649920) (b:=15214007842) (c:=15214264320) (lo:=679297536) (mid:=679312795) (hi:=679323670) (u:=15259) (v:=10875) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213776379=679302947 :=
  positive_midpoint (a:=15213649920) (b:=15213776379) (c:=15214007842) (lo:=679297536) (mid:=679302947) (hi:=679312795) (u:=5411) (v:=9848) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213772800=679302808 :=
  positive_midpoint (a:=15213649920) (b:=15213772800) (c:=15213776379) (lo:=679297536) (mid:=679302808) (hi:=679302947) (u:=5272) (v:=139) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15213895680=679308017 :=
  positive_midpoint (a:=15213776379) (b:=15213895680) (c:=15214007842) (lo:=679302947) (mid:=679308017) (hi:=679312795) (u:=5070) (v:=4778) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214141440=679318413 :=
  positive_midpoint (a:=15214007842) (b:=15214141440) (c:=15214264320) (lo:=679312795) (mid:=679318413) (hi:=679323670) (u:=5618) (v:=5257) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214018560=679313260 :=
  positive_midpoint (a:=15214007842) (b:=15214018560) (c:=15214141440) (lo:=679312795) (mid:=679313260) (hi:=679318413) (u:=465) (v:=5153) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214193017=679320600 :=
  positive_midpoint (a:=15214141440) (b:=15214193017) (c:=15214264320) (lo:=679318413) (mid:=679320600) (hi:=679323670) (u:=2187) (v:=3070) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214632960=679339455 :=
  positive_midpoint (a:=15214264320) (b:=15214632960) (c:=15215001600) (lo:=679323670) (mid:=679339455) (hi:=679355299) (u:=15785) (v:=15844) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214470788=679332493 :=
  positive_midpoint (a:=15214264320) (b:=15214470788) (c:=15214632960) (lo:=679323670) (mid:=679332493) (hi:=679339455) (u:=8823) (v:=6962) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214387200=679328897 :=
  positive_midpoint (a:=15214264320) (b:=15214387200) (c:=15214470788) (lo:=679323670) (mid:=679328897) (hi:=679332493) (u:=5227) (v:=3596) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214510080=679334208 :=
  positive_midpoint (a:=15214470788) (b:=15214510080) (c:=15214632960) (lo:=679332493) (mid:=679334208) (hi:=679339455) (u:=1715) (v:=5247) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214755840=679344724 :=
  positive_midpoint (a:=15214632960) (b:=15214755840) (c:=15215001600) (lo:=679339455) (mid:=679344724) (hi:=679355299) (u:=5269) (v:=10575) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214748569=679344414 :=
  positive_midpoint (a:=15214632960) (b:=15214748569) (c:=15214755840) (lo:=679339455) (mid:=679344414) (hi:=679344724) (u:=4959) (v:=310) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15214878720=679350047 :=
  positive_midpoint (a:=15214755840) (b:=15214878720) (c:=15215001600) (lo:=679344724) (mid:=679350047) (hi:=679355299) (u:=5323) (v:=5252) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215861760=679391960 :=
  positive_midpoint (a:=15215001600) (b:=15215861760) (c:=15216476160) (lo:=679355299) (mid:=679391960) (hi:=679418179) (u:=36661) (v:=26219) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215370240=679370986 :=
  positive_midpoint (a:=15215001600) (b:=15215370240) (c:=15215861760) (lo:=679355299) (mid:=679370986) (hi:=679391960) (u:=15687) (v:=20974) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215247360=679365752 :=
  positive_midpoint (a:=15215001600) (b:=15215247360) (c:=15215370240) (lo:=679355299) (mid:=679365752) (hi:=679370986) (u:=10453) (v:=5234) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215124480=679360534 :=
  positive_midpoint (a:=15215001600) (b:=15215124480) (c:=15215247360) (lo:=679355299) (mid:=679360534) (hi:=679365752) (u:=5235) (v:=5218) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215304162=679368195 :=
  positive_midpoint (a:=15215247360) (b:=15215304162) (c:=15215370240) (lo:=679365752) (mid:=679368195) (hi:=679370986) (u:=2443) (v:=2791) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215616000=679381454 :=
  positive_midpoint (a:=15215370240) (b:=15215616000) (c:=15215861760) (lo:=679370986) (mid:=679381454) (hi:=679391960) (u:=10468) (v:=10506) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215493120=679376230 :=
  positive_midpoint (a:=15215370240) (b:=15215493120) (c:=15215616000) (lo:=679370986) (mid:=679376230) (hi:=679381454) (u:=5244) (v:=5224) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215738880=679386666 :=
  positive_midpoint (a:=15215616000) (b:=15215738880) (c:=15215861760) (lo:=679381454) (mid:=679386666) (hi:=679391960) (u:=5212) (v:=5294) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216230240=679407719 :=
  positive_midpoint (a:=15215861760) (b:=15216230240) (c:=15216476160) (lo:=679391960) (mid:=679407719) (hi:=679418179) (u:=15759) (v:=10460) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216107520=679402494 :=
  positive_midpoint (a:=15215861760) (b:=15216107520) (c:=15216230240) (lo:=679391960) (mid:=679402494) (hi:=679407719) (u:=10534) (v:=5225) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15215984640=679397241 :=
  positive_midpoint (a:=15215861760) (b:=15215984640) (c:=15216107520) (lo:=679391960) (mid:=679397241) (hi:=679402494) (u:=5281) (v:=5253) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216137627=679403788 :=
  positive_midpoint (a:=15216107520) (b:=15216137627) (c:=15216230240) (lo:=679402494) (mid:=679403788) (hi:=679407719) (u:=1294) (v:=3931) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216353280=679412931 :=
  positive_midpoint (a:=15216230240) (b:=15216353280) (c:=15216476160) (lo:=679407719) (mid:=679412931) (hi:=679418179) (u:=5212) (v:=5248) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216230400=679407725 :=
  positive_midpoint (a:=15216230240) (b:=15216230400) (c:=15216353280) (lo:=679407719) (mid:=679407725) (hi:=679412931) (u:=6) (v:=5206) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216369162=679413616 :=
  positive_midpoint (a:=15216353280) (b:=15216369162) (c:=15216476160) (lo:=679412931) (mid:=679413616) (hi:=679418179) (u:=685) (v:=4563) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank657431FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15210721733:ℕ).primeCounting=679172665 := c960 h0 h1
theorem rank657413FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15211138203:ℕ).primeCounting=679190416 := c964 h0 h1
theorem rank657403FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15211369586:ℕ).primeCounting=679200228 := c967 h0 h1
theorem rank657383FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15211832371:ℕ).primeCounting=679219962 := c972 h0 h1
theorem rank657361FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15212341468:ℕ).primeCounting=679241600 := c977 h0 h1
theorem rank657347FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15212665456:ℕ).primeCounting=679255413 := c980 h0 h1
theorem rank657323FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15213220897:ℕ).primeCounting=679279216 := c986 h0 h1
theorem rank657313FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15213452343:ℕ).primeCounting=679289137 := c989 h0 h1
theorem rank657311FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15213498633:ℕ).primeCounting=679291137 := c990 h0 h1
theorem rank657299FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15213776378:ℕ).primeCounting=679302947 := c994 h0 h1
theorem rank657289FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15214007841:ℕ).primeCounting=679312795 := c996 h0 h1
theorem rank657281FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15214193016:ℕ).primeCounting=679320600 := c999 h0 h1
theorem rank657269FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15214470787:ℕ).primeCounting=679332493 := c1002 h0 h1
theorem rank657257FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15214748568:ℕ).primeCounting=679344414 := c1005 h0 h1
theorem rank657233FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15215304161:ℕ).primeCounting=679368195 := c1011 h0 h1
theorem rank657197FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15216137626:ℕ).primeCounting=679403788 := c1019 h0 h1
theorem rank657193FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15216230239:ℕ).primeCounting=679407719 := c1020 h0 h1
theorem rank657187FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15216369161:ℕ).primeCounting=679413616 := c1023 h0 h1
end ConfirmedCensus15127142400To15630458880
