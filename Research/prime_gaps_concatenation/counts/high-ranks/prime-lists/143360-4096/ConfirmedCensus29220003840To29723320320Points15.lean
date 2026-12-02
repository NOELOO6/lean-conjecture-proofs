module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c992 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329858560=1272215498 :=
  positive_midpoint (a:=29326172160) (b:=29329858560) (c:=29332996982) (lo:=1272062601) (mid:=1272215498) (hi:=1272345673) (u:=152897) (v:=130175) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328015360=1272139088 :=
  positive_midpoint (a:=29326172160) (b:=29328015360) (c:=29329858560) (lo:=1272062601) (mid:=1272139088) (hi:=1272215498) (u:=76487) (v:=76410) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327155200=1272103426 :=
  positive_midpoint (a:=29326172160) (b:=29327155200) (c:=29328015360) (lo:=1272062601) (mid:=1272103426) (hi:=1272139088) (u:=40825) (v:=35662) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326663680=1272083100 :=
  positive_midpoint (a:=29326172160) (b:=29326663680) (c:=29327155200) (lo:=1272062601) (mid:=1272083100) (hi:=1272103426) (u:=20499) (v:=20326) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326417920=1272072837 :=
  positive_midpoint (a:=29326172160) (b:=29326417920) (c:=29326663680) (lo:=1272062601) (mid:=1272072837) (hi:=1272083100) (u:=10236) (v:=10263) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326295040=1272067714 :=
  positive_midpoint (a:=29326172160) (b:=29326295040) (c:=29326417920) (lo:=1272062601) (mid:=1272067714) (hi:=1272072837) (u:=5113) (v:=5123) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326540800=1272078014 :=
  positive_midpoint (a:=29326417920) (b:=29326540800) (c:=29326663680) (lo:=1272072837) (mid:=1272078014) (hi:=1272083100) (u:=5177) (v:=5086) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326909440=1272093247 :=
  positive_midpoint (a:=29326663680) (b:=29326909440) (c:=29327155200) (lo:=1272083100) (mid:=1272093247) (hi:=1272103426) (u:=10147) (v:=10179) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326786560=1272088113 :=
  positive_midpoint (a:=29326663680) (b:=29326786560) (c:=29326909440) (lo:=1272083100) (mid:=1272088113) (hi:=1272093247) (u:=5013) (v:=5134) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327032320=1272098276 :=
  positive_midpoint (a:=29326909440) (b:=29327032320) (c:=29327155200) (lo:=1272093247) (mid:=1272098276) (hi:=1272103426) (u:=5029) (v:=5150) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327523840=1272118679 :=
  positive_midpoint (a:=29327155200) (b:=29327523840) (c:=29328015360) (lo:=1272103426) (mid:=1272118679) (hi:=1272139088) (u:=15253) (v:=20409) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327319278=1272110174 :=
  positive_midpoint (a:=29327155200) (b:=29327319278) (c:=29327523840) (lo:=1272103426) (mid:=1272110174) (hi:=1272118679) (u:=6748) (v:=8505) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327278080=1272108443 :=
  positive_midpoint (a:=29327155200) (b:=29327278080) (c:=29327319278) (lo:=1272103426) (mid:=1272108443) (hi:=1272110174) (u:=5017) (v:=1731) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327400960=1272113550 :=
  positive_midpoint (a:=29327319278) (b:=29327400960) (c:=29327523840) (lo:=1272110174) (mid:=1272113550) (hi:=1272118679) (u:=3376) (v:=5129) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327769600=1272128856 :=
  positive_midpoint (a:=29327523840) (b:=29327769600) (c:=29328015360) (lo:=1272118679) (mid:=1272128856) (hi:=1272139088) (u:=10177) (v:=10232) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327646720=1272123710 :=
  positive_midpoint (a:=29327523840) (b:=29327646720) (c:=29327769600) (lo:=1272118679) (mid:=1272123710) (hi:=1272128856) (u:=5031) (v:=5146) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29327892480=1272134008 :=
  positive_midpoint (a:=29327769600) (b:=29327892480) (c:=29328015360) (lo:=1272128856) (mid:=1272134008) (hi:=1272139088) (u:=5152) (v:=5080) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328998400=1272180110 :=
  positive_midpoint (a:=29328015360) (b:=29328998400) (c:=29329858560) (lo:=1272139088) (mid:=1272180110) (hi:=1272215498) (u:=41022) (v:=35388) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328506880=1272159511 :=
  positive_midpoint (a:=29328015360) (b:=29328506880) (c:=29328998400) (lo:=1272139088) (mid:=1272159511) (hi:=1272180110) (u:=20423) (v:=20599) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328261120=1272149262 :=
  positive_midpoint (a:=29328015360) (b:=29328261120) (c:=29328506880) (lo:=1272139088) (mid:=1272149262) (hi:=1272159511) (u:=10174) (v:=10249) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328138240=1272144085 :=
  positive_midpoint (a:=29328015360) (b:=29328138240) (c:=29328261120) (lo:=1272139088) (mid:=1272144085) (hi:=1272149262) (u:=4997) (v:=5177) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328384000=1272154372 :=
  positive_midpoint (a:=29328261120) (b:=29328384000) (c:=29328506880) (lo:=1272149262) (mid:=1272154372) (hi:=1272159511) (u:=5110) (v:=5139) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328752640=1272169798 :=
  positive_midpoint (a:=29328506880) (b:=29328752640) (c:=29328998400) (lo:=1272159511) (mid:=1272169798) (hi:=1272180110) (u:=10287) (v:=10312) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328629760=1272164675 :=
  positive_midpoint (a:=29328506880) (b:=29328629760) (c:=29328752640) (lo:=1272159511) (mid:=1272164675) (hi:=1272169798) (u:=5164) (v:=5123) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29328875520=1272174958 :=
  positive_midpoint (a:=29328752640) (b:=29328875520) (c:=29328998400) (lo:=1272169798) (mid:=1272174958) (hi:=1272180110) (u:=5160) (v:=5152) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329367040=1272195239 :=
  positive_midpoint (a:=29328998400) (b:=29329367040) (c:=29329858560) (lo:=1272180110) (mid:=1272195239) (hi:=1272215498) (u:=15129) (v:=20259) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329211602=1272188850 :=
  positive_midpoint (a:=29328998400) (b:=29329211602) (c:=29329367040) (lo:=1272180110) (mid:=1272188850) (hi:=1272195239) (u:=8740) (v:=6389) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329121280=1272185166 :=
  positive_midpoint (a:=29328998400) (b:=29329121280) (c:=29329211602) (lo:=1272180110) (mid:=1272185166) (hi:=1272188850) (u:=5056) (v:=3684) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329244160=1272190214 :=
  positive_midpoint (a:=29329211602) (b:=29329244160) (c:=29329367040) (lo:=1272188850) (mid:=1272190214) (hi:=1272195239) (u:=1364) (v:=5025) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329612800=1272205354 :=
  positive_midpoint (a:=29329367040) (b:=29329612800) (c:=29329858560) (lo:=1272195239) (mid:=1272205354) (hi:=1272215498) (u:=10115) (v:=10144) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329489920=1272200240 :=
  positive_midpoint (a:=29329367040) (b:=29329489920) (c:=29329612800) (lo:=1272195239) (mid:=1272200240) (hi:=1272205354) (u:=5001) (v:=5114) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329735680=1272210468 :=
  positive_midpoint (a:=29329612800) (b:=29329735680) (c:=29329858560) (lo:=1272205354) (mid:=1272210468) (hi:=1272215498) (u:=5114) (v:=5030) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331448299=1272281528 :=
  positive_midpoint (a:=29329858560) (b:=29331448299) (c:=29332996982) (lo:=1272215498) (mid:=1272281528) (hi:=1272345673) (u:=66030) (v:=64145) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330760048=1272252958 :=
  positive_midpoint (a:=29329858560) (b:=29330760048) (c:=29331448299) (lo:=1272215498) (mid:=1272252958) (hi:=1272281528) (u:=37460) (v:=28570) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330350080=1272235925 :=
  positive_midpoint (a:=29329858560) (b:=29330350080) (c:=29330760048) (lo:=1272215498) (mid:=1272235925) (hi:=1272252958) (u:=20427) (v:=17033) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330104320=1272225678 :=
  positive_midpoint (a:=29329858560) (b:=29330104320) (c:=29330350080) (lo:=1272215498) (mid:=1272225678) (hi:=1272235925) (u:=10180) (v:=10247) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29329981440=1272220608 :=
  positive_midpoint (a:=29329858560) (b:=29329981440) (c:=29330104320) (lo:=1272215498) (mid:=1272220608) (hi:=1272225678) (u:=5110) (v:=5070) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330227200=1272230856 :=
  positive_midpoint (a:=29330104320) (b:=29330227200) (c:=29330350080) (lo:=1272225678) (mid:=1272230856) (hi:=1272235925) (u:=5178) (v:=5069) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330595840=1272246115 :=
  positive_midpoint (a:=29330350080) (b:=29330595840) (c:=29330760048) (lo:=1272235925) (mid:=1272246115) (hi:=1272252958) (u:=10190) (v:=6843) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330472960=1272241060 :=
  positive_midpoint (a:=29330350080) (b:=29330472960) (c:=29330595840) (lo:=1272235925) (mid:=1272241060) (hi:=1272246115) (u:=5135) (v:=5055) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330718720=1272251245 :=
  positive_midpoint (a:=29330595840) (b:=29330718720) (c:=29330760048) (lo:=1272246115) (mid:=1272251245) (hi:=1272252958) (u:=5130) (v:=1713) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331087360=1272266516 :=
  positive_midpoint (a:=29330760048) (b:=29331087360) (c:=29331448299) (lo:=1272252958) (mid:=1272266516) (hi:=1272281528) (u:=13558) (v:=15012) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330932108=1272260099 :=
  positive_midpoint (a:=29330760048) (b:=29330932108) (c:=29331087360) (lo:=1272252958) (mid:=1272260099) (hi:=1272266516) (u:=7141) (v:=6417) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330841600=1272256361 :=
  positive_midpoint (a:=29330760048) (b:=29330841600) (c:=29330932108) (lo:=1272252958) (mid:=1272256361) (hi:=1272260099) (u:=3403) (v:=3738) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29330964480=1272261452 :=
  positive_midpoint (a:=29330932108) (b:=29330964480) (c:=29331087360) (lo:=1272260099) (mid:=1272261452) (hi:=1272266516) (u:=1353) (v:=5064) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331276234=1272274407 :=
  positive_midpoint (a:=29331087360) (b:=29331276234) (c:=29331448299) (lo:=1272266516) (mid:=1272274407) (hi:=1272281528) (u:=7891) (v:=7121) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331210240=1272271637 :=
  positive_midpoint (a:=29331087360) (b:=29331210240) (c:=29331276234) (lo:=1272266516) (mid:=1272271637) (hi:=1272274407) (u:=5121) (v:=2770) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331333120=1272276752 :=
  positive_midpoint (a:=29331276234) (b:=29331333120) (c:=29331448299) (lo:=1272274407) (mid:=1272276752) (hi:=1272281528) (u:=2345) (v:=4776) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332193280=1272312367 :=
  positive_midpoint (a:=29331448299) (b:=29332193280) (c:=29332996982) (lo:=1272281528) (mid:=1272312367) (hi:=1272345673) (u:=30839) (v:=33306) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331792437=1272295669 :=
  positive_midpoint (a:=29331448299) (b:=29331792437) (c:=29332193280) (lo:=1272281528) (mid:=1272295669) (hi:=1272312367) (u:=14141) (v:=16698) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331578880=1272286841 :=
  positive_midpoint (a:=29331448299) (b:=29331578880) (c:=29331792437) (lo:=1272281528) (mid:=1272286841) (hi:=1272295669) (u:=5313) (v:=8828) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331456000=1272281823 :=
  positive_midpoint (a:=29331448299) (b:=29331456000) (c:=29331578880) (lo:=1272281528) (mid:=1272281823) (hi:=1272286841) (u:=295) (v:=5018) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331701760=1272291922 :=
  positive_midpoint (a:=29331578880) (b:=29331701760) (c:=29331792437) (lo:=1272286841) (mid:=1272291922) (hi:=1272295669) (u:=5081) (v:=3747) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331947520=1272302048 :=
  positive_midpoint (a:=29331792437) (b:=29331947520) (c:=29332193280) (lo:=1272295669) (mid:=1272302048) (hi:=1272312367) (u:=6379) (v:=10319) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29331824640=1272297013 :=
  positive_midpoint (a:=29331792437) (b:=29331824640) (c:=29331947520) (lo:=1272295669) (mid:=1272297013) (hi:=1272302048) (u:=1344) (v:=5035) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332070400=1272307149 :=
  positive_midpoint (a:=29331947520) (b:=29332070400) (c:=29332193280) (lo:=1272302048) (mid:=1272307149) (hi:=1272312367) (u:=5101) (v:=5218) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332561920=1272327664 :=
  positive_midpoint (a:=29332193280) (b:=29332561920) (c:=29332996982) (lo:=1272312367) (mid:=1272327664) (hi:=1272345673) (u:=15297) (v:=18009) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332439040=1272322517 :=
  positive_midpoint (a:=29332193280) (b:=29332439040) (c:=29332561920) (lo:=1272312367) (mid:=1272322517) (hi:=1272327664) (u:=10150) (v:=5147) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332316160=1272317376 :=
  positive_midpoint (a:=29332193280) (b:=29332316160) (c:=29332439040) (lo:=1272312367) (mid:=1272317376) (hi:=1272322517) (u:=5009) (v:=5141) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332480736=1272324280 :=
  positive_midpoint (a:=29332439040) (b:=29332480736) (c:=29332561920) (lo:=1272322517) (mid:=1272324280) (hi:=1272327664) (u:=1763) (v:=3384) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332807680=1272337949 :=
  positive_midpoint (a:=29332561920) (b:=29332807680) (c:=29332996982) (lo:=1272327664) (mid:=1272337949) (hi:=1272345673) (u:=10285) (v:=7724) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332684800=1272332755 :=
  positive_midpoint (a:=29332561920) (b:=29332684800) (c:=29332807680) (lo:=1272327664) (mid:=1272332755) (hi:=1272337949) (u:=5091) (v:=5194) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332930560=1272342987 :=
  positive_midpoint (a:=29332807680) (b:=29332930560) (c:=29332996982) (lo:=1272337949) (mid:=1272342987) (hi:=1272345673) (u:=5038) (v:=2686) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank340979FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29327319277:ℕ).primeCounting=1272110174 := c970 h0 h1
theorem rank340957FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29329211601:ℕ).primeCounting=1272188850 := c986 h0 h1
theorem rank340939FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29330760047:ℕ).primeCounting=1272252958 := c1000 h0 h1
theorem rank340937FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29330932107:ℕ).primeCounting=1272260099 := c1002 h0 h1
theorem rank340933FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29331276233:ℕ).primeCounting=1272274407 := c1006 h0 h1
theorem rank340931FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29331448298:ℕ).primeCounting=1272281528 := c1008 h0 h1
theorem rank340927FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29331792436:ℕ).primeCounting=1272295669 := c1012 h0 h1
theorem rank340919FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29332480735:ℕ).primeCounting=1272324280 := c1019 h0 h1
end ConfirmedCensus29220003840To29723320320
