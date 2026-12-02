module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c992 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257996800=893081623 :=
  positive_midpoint (a:=20254679040) (b:=20257996800) (c:=20261068800) (lo:=892941604) (mid:=893081623) (hi:=893211073) (u:=140019) (v:=129450) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256276480=893008927 :=
  positive_midpoint (a:=20254679040) (b:=20256276480) (c:=20257996800) (lo:=892941604) (mid:=893008927) (hi:=893081623) (u:=67323) (v:=72696) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255416320=892972753 :=
  positive_midpoint (a:=20254679040) (b:=20255416320) (c:=20256276480) (lo:=892941604) (mid:=892972753) (hi:=893008927) (u:=31149) (v:=36174) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20254924800=892952020 :=
  positive_midpoint (a:=20254679040) (b:=20254924800) (c:=20255416320) (lo:=892941604) (mid:=892952020) (hi:=892972753) (u:=10416) (v:=20733) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20254801920=892946872 :=
  positive_midpoint (a:=20254679040) (b:=20254801920) (c:=20254924800) (lo:=892941604) (mid:=892946872) (hi:=892952020) (u:=5268) (v:=5148) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20254764427=892945244 :=
  positive_midpoint (a:=20254679040) (b:=20254764427) (c:=20254801920) (lo:=892941604) (mid:=892945244) (hi:=892946872) (u:=3640) (v:=1628) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20254846479=892948731 :=
  positive_midpoint (a:=20254801920) (b:=20254846479) (c:=20254924800) (lo:=892946872) (mid:=892948731) (hi:=892952020) (u:=1859) (v:=3289) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255170560=892962427 :=
  positive_midpoint (a:=20254924800) (b:=20255170560) (c:=20255416320) (lo:=892952020) (mid:=892962427) (hi:=892972753) (u:=10407) (v:=10326) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255047680=892957236 :=
  positive_midpoint (a:=20254924800) (b:=20255047680) (c:=20255170560) (lo:=892952020) (mid:=892957236) (hi:=892962427) (u:=5216) (v:=5191) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255293440=892967605 :=
  positive_midpoint (a:=20255170560) (b:=20255293440) (c:=20255416320) (lo:=892962427) (mid:=892967605) (hi:=892972753) (u:=5178) (v:=5148) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255784960=892988277 :=
  positive_midpoint (a:=20255416320) (b:=20255784960) (c:=20256276480) (lo:=892972753) (mid:=892988277) (hi:=893008927) (u:=15524) (v:=20650) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255539200=892977909 :=
  positive_midpoint (a:=20255416320) (b:=20255539200) (c:=20255784960) (lo:=892972753) (mid:=892977909) (hi:=892988277) (u:=5156) (v:=10368) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255502914=892976367 :=
  positive_midpoint (a:=20255416320) (b:=20255502914) (c:=20255539200) (lo:=892972753) (mid:=892976367) (hi:=892977909) (u:=3614) (v:=1542) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255662080=892983094 :=
  positive_midpoint (a:=20255539200) (b:=20255662080) (c:=20255784960) (lo:=892977909) (mid:=892983094) (hi:=892988277) (u:=5185) (v:=5183) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256030720=892998620 :=
  positive_midpoint (a:=20255784960) (b:=20256030720) (c:=20256276480) (lo:=892988277) (mid:=892998620) (hi:=893008927) (u:=10343) (v:=10307) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20255907840=892993471 :=
  positive_midpoint (a:=20255784960) (b:=20255907840) (c:=20256030720) (lo:=892988277) (mid:=892993471) (hi:=892998620) (u:=5194) (v:=5149) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256153600=893003744 :=
  positive_midpoint (a:=20256030720) (b:=20256153600) (c:=20256276480) (lo:=892998620) (mid:=893003744) (hi:=893008927) (u:=5124) (v:=5183) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257136640=893045432 :=
  positive_midpoint (a:=20256276480) (b:=20257136640) (c:=20257996800) (lo:=893008927) (mid:=893045432) (hi:=893081623) (u:=36505) (v:=36191) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256768000=893029749 :=
  positive_midpoint (a:=20256276480) (b:=20256768000) (c:=20257136640) (lo:=893008927) (mid:=893029749) (hi:=893045432) (u:=20822) (v:=15683) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256522240=893019411 :=
  positive_midpoint (a:=20256276480) (b:=20256522240) (c:=20256768000) (lo:=893008927) (mid:=893019411) (hi:=893029749) (u:=10484) (v:=10338) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256399360=893014110 :=
  positive_midpoint (a:=20256276480) (b:=20256399360) (c:=20256522240) (lo:=893008927) (mid:=893014110) (hi:=893019411) (u:=5183) (v:=5301) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256645120=893024575 :=
  positive_midpoint (a:=20256522240) (b:=20256645120) (c:=20256768000) (lo:=893019411) (mid:=893024575) (hi:=893029749) (u:=5164) (v:=5174) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256980049=893038889 :=
  positive_midpoint (a:=20256768000) (b:=20256980049) (c:=20257136640) (lo:=893029749) (mid:=893038889) (hi:=893045432) (u:=9140) (v:=6543) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20256890880=893035055 :=
  positive_midpoint (a:=20256768000) (b:=20256890880) (c:=20256980049) (lo:=893029749) (mid:=893035055) (hi:=893038889) (u:=5306) (v:=3834) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257013760=893040332 :=
  positive_midpoint (a:=20256980049) (b:=20257013760) (c:=20257136640) (lo:=893038889) (mid:=893040332) (hi:=893045432) (u:=1443) (v:=5100) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257554549=893063003 :=
  positive_midpoint (a:=20257136640) (b:=20257554549) (c:=20257996800) (lo:=893045432) (mid:=893063003) (hi:=893081623) (u:=17571) (v:=18620) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257382400=893055704 :=
  positive_midpoint (a:=20257136640) (b:=20257382400) (c:=20257554549) (lo:=893045432) (mid:=893055704) (hi:=893063003) (u:=10272) (v:=7299) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257259520=893050534 :=
  positive_midpoint (a:=20257136640) (b:=20257259520) (c:=20257382400) (lo:=893045432) (mid:=893050534) (hi:=893055704) (u:=5102) (v:=5170) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257505280=893060904 :=
  positive_midpoint (a:=20257382400) (b:=20257505280) (c:=20257554549) (lo:=893055704) (mid:=893060904) (hi:=893063003) (u:=5200) (v:=2099) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257751040=893071211 :=
  positive_midpoint (a:=20257554549) (b:=20257751040) (c:=20257996800) (lo:=893063003) (mid:=893071211) (hi:=893081623) (u:=8208) (v:=10412) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257628160=893066057 :=
  positive_midpoint (a:=20257554549) (b:=20257628160) (c:=20257751040) (lo:=893063003) (mid:=893066057) (hi:=893071211) (u:=3054) (v:=5154) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20257873920=893076442 :=
  positive_midpoint (a:=20257751040) (b:=20257873920) (c:=20257996800) (lo:=893071211) (mid:=893076442) (hi:=893081623) (u:=5231) (v:=5181) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259594240=893148742 :=
  positive_midpoint (a:=20257996800) (b:=20259594240) (c:=20261068800) (lo:=893081623) (mid:=893148742) (hi:=893211073) (u:=67119) (v:=62331) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258734080=893112476 :=
  positive_midpoint (a:=20257996800) (b:=20258734080) (c:=20259594240) (lo:=893081623) (mid:=893112476) (hi:=893148742) (u:=30853) (v:=36266) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258365440=893097058 :=
  positive_midpoint (a:=20257996800) (b:=20258365440) (c:=20258734080) (lo:=893081623) (mid:=893097058) (hi:=893112476) (u:=15435) (v:=15418) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258211160=893090555 :=
  positive_midpoint (a:=20257996800) (b:=20258211160) (c:=20258365440) (lo:=893081623) (mid:=893090555) (hi:=893097058) (u:=8932) (v:=6503) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258119680=893086749 :=
  positive_midpoint (a:=20257996800) (b:=20258119680) (c:=20258211160) (lo:=893081623) (mid:=893086749) (hi:=893090555) (u:=5126) (v:=3806) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258242560=893091898 :=
  positive_midpoint (a:=20258211160) (b:=20258242560) (c:=20258365440) (lo:=893090555) (mid:=893091898) (hi:=893097058) (u:=1343) (v:=5160) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258488320=893102147 :=
  positive_midpoint (a:=20258365440) (b:=20258488320) (c:=20258734080) (lo:=893097058) (mid:=893102147) (hi:=893112476) (u:=5089) (v:=10329) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258457400=893100842 :=
  positive_midpoint (a:=20258365440) (b:=20258457400) (c:=20258488320) (lo:=893097058) (mid:=893100842) (hi:=893102147) (u:=3784) (v:=1305) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258611200=893107314 :=
  positive_midpoint (a:=20258488320) (b:=20258611200) (c:=20258734080) (lo:=893102147) (mid:=893107314) (hi:=893112476) (u:=5167) (v:=5162) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259102720=893128023 :=
  positive_midpoint (a:=20258734080) (b:=20259102720) (c:=20259594240) (lo:=893112476) (mid:=893128023) (hi:=893148742) (u:=15547) (v:=20719) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258979840=893122890 :=
  positive_midpoint (a:=20258734080) (b:=20258979840) (c:=20259102720) (lo:=893112476) (mid:=893122890) (hi:=893128023) (u:=10414) (v:=5133) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20258856960=893117630 :=
  positive_midpoint (a:=20258734080) (b:=20258856960) (c:=20258979840) (lo:=893112476) (mid:=893117630) (hi:=893122890) (u:=5154) (v:=5260) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259031983=893125107 :=
  positive_midpoint (a:=20258979840) (b:=20259031983) (c:=20259102720) (lo:=893122890) (mid:=893125107) (hi:=893128023) (u:=2217) (v:=2916) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259348480=893138344 :=
  positive_midpoint (a:=20259102720) (b:=20259348480) (c:=20259594240) (lo:=893128023) (mid:=893138344) (hi:=893148742) (u:=10321) (v:=10398) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259225600=893133221 :=
  positive_midpoint (a:=20259102720) (b:=20259225600) (c:=20259348480) (lo:=893128023) (mid:=893133221) (hi:=893138344) (u:=5198) (v:=5123) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259471360=893143562 :=
  positive_midpoint (a:=20259348480) (b:=20259471360) (c:=20259594240) (lo:=893138344) (mid:=893143562) (hi:=893148742) (u:=5218) (v:=5180) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260331520=893179882 :=
  positive_midpoint (a:=20259594240) (b:=20260331520) (c:=20261068800) (lo:=893148742) (mid:=893179882) (hi:=893211073) (u:=31140) (v:=31191) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260017059=893166618 :=
  positive_midpoint (a:=20259594240) (b:=20260017059) (c:=20260331520) (lo:=893148742) (mid:=893166618) (hi:=893179882) (u:=17876) (v:=13264) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259840000=893159133 :=
  positive_midpoint (a:=20259594240) (b:=20259840000) (c:=20260017059) (lo:=893148742) (mid:=893159133) (hi:=893166618) (u:=10391) (v:=7485) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259717120=893153942 :=
  positive_midpoint (a:=20259594240) (b:=20259717120) (c:=20259840000) (lo:=893148742) (mid:=893153942) (hi:=893159133) (u:=5200) (v:=5191) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20259962880=893164275 :=
  positive_midpoint (a:=20259840000) (b:=20259962880) (c:=20260017059) (lo:=893159133) (mid:=893164275) (hi:=893166618) (u:=5142) (v:=2343) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260181248=893173508 :=
  positive_midpoint (a:=20260017059) (b:=20260181248) (c:=20260331520) (lo:=893166618) (mid:=893173508) (hi:=893179882) (u:=6890) (v:=6374) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260085760=893169544 :=
  positive_midpoint (a:=20260017059) (b:=20260085760) (c:=20260181248) (lo:=893166618) (mid:=893169544) (hi:=893173508) (u:=2926) (v:=3964) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260208640=893174671 :=
  positive_midpoint (a:=20260181248) (b:=20260208640) (c:=20260331520) (lo:=893173508) (mid:=893174671) (hi:=893179882) (u:=1163) (v:=5211) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260673830=893194397 :=
  positive_midpoint (a:=20260331520) (b:=20260673830) (c:=20261068800) (lo:=893179882) (mid:=893194397) (hi:=893211073) (u:=14515) (v:=16676) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260454400=893185106 :=
  positive_midpoint (a:=20260331520) (b:=20260454400) (c:=20260673830) (lo:=893179882) (mid:=893185106) (hi:=893194397) (u:=5224) (v:=9291) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260427536=893183959 :=
  positive_midpoint (a:=20260331520) (b:=20260427536) (c:=20260454400) (lo:=893179882) (mid:=893183959) (hi:=893185106) (u:=4077) (v:=1147) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260577280=893190319 :=
  positive_midpoint (a:=20260454400) (b:=20260577280) (c:=20260673830) (lo:=893185106) (mid:=893190319) (hi:=893194397) (u:=5213) (v:=4078) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260823040=893200719 :=
  positive_midpoint (a:=20260673830) (b:=20260823040) (c:=20261068800) (lo:=893194397) (mid:=893200719) (hi:=893211073) (u:=6322) (v:=10354) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260700160=893195506 :=
  positive_midpoint (a:=20260673830) (b:=20260700160) (c:=20260823040) (lo:=893194397) (mid:=893195506) (hi:=893200719) (u:=1109) (v:=5213) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20260945920=893205901 :=
  positive_midpoint (a:=20260823040) (b:=20260945920) (c:=20261068800) (lo:=893200719) (mid:=893205901) (hi:=893211073) (u:=5182) (v:=5172) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank493711FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20254764426:ℕ).primeCounting=892945244 := c961 h0 h1
theorem rank493709FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20254846478:ℕ).primeCounting=892948731 := c963 h0 h1
theorem rank493693FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20255502913:ℕ).primeCounting=892976367 := c969 h0 h1
theorem rank493657FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20256980048:ℕ).primeCounting=893038889 := c982 h0 h1
theorem rank493643FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20257554548:ℕ).primeCounting=893063003 := c988 h0 h1
theorem rank493627FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20258211159:ℕ).primeCounting=893090555 := c994 h0 h1
theorem rank493621FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20258457399:ℕ).primeCounting=893100842 := c997 h0 h1
theorem rank493607FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20259031982:ℕ).primeCounting=893125107 := c1003 h0 h1
theorem rank493583FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20260017058:ℕ).primeCounting=893166618 := c1012 h0 h1
theorem rank493579FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20260181247:ℕ).primeCounting=893173508 := c1014 h0 h1
theorem rank493573FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20260427535:ℕ).primeCounting=893183959 := c1017 h0 h1
theorem rank493567FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20260673829:ℕ).primeCounting=893194397 := c1020 h0 h1
end ConfirmedCensus20160307200To20663623680
