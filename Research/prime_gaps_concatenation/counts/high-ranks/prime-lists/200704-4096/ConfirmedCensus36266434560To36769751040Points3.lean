module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c224 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291870720=1559763610 :=
  positive_midpoint (a:=36288061440) (b:=36291870720) (c:=36295434240) (lo:=1559607158) (mid:=1559763610) (hi:=1559909915) (u:=156452) (v:=146305) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290027520=1559687966 :=
  positive_midpoint (a:=36288061440) (b:=36290027520) (c:=36291870720) (lo:=1559607158) (mid:=1559687966) (hi:=1559763610) (u:=80808) (v:=75644) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289044480=1559647468 :=
  positive_midpoint (a:=36288061440) (b:=36289044480) (c:=36290027520) (lo:=1559607158) (mid:=1559647468) (hi:=1559687966) (u:=40310) (v:=40498) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288552960=1559627194 :=
  positive_midpoint (a:=36288061440) (b:=36288552960) (c:=36289044480) (lo:=1559607158) (mid:=1559627194) (hi:=1559647468) (u:=20036) (v:=20274) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288307200=1559617045 :=
  positive_midpoint (a:=36288061440) (b:=36288307200) (c:=36288552960) (lo:=1559607158) (mid:=1559617045) (hi:=1559627194) (u:=9887) (v:=10149) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288184320=1559612111 :=
  positive_midpoint (a:=36288061440) (b:=36288184320) (c:=36288307200) (lo:=1559607158) (mid:=1559612111) (hi:=1559617045) (u:=4953) (v:=4934) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288430080=1559622157 :=
  positive_midpoint (a:=36288307200) (b:=36288430080) (c:=36288552960) (lo:=1559617045) (mid:=1559622157) (hi:=1559627194) (u:=5112) (v:=5037) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288798720=1559637346 :=
  positive_midpoint (a:=36288552960) (b:=36288798720) (c:=36289044480) (lo:=1559627194) (mid:=1559637346) (hi:=1559647468) (u:=10152) (v:=10122) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288675840=1559632237 :=
  positive_midpoint (a:=36288552960) (b:=36288675840) (c:=36288798720) (lo:=1559627194) (mid:=1559632237) (hi:=1559637346) (u:=5043) (v:=5109) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288921600=1559642401 :=
  positive_midpoint (a:=36288798720) (b:=36288921600) (c:=36289044480) (lo:=1559637346) (mid:=1559642401) (hi:=1559647468) (u:=5055) (v:=5067) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289536000=1559667688 :=
  positive_midpoint (a:=36289044480) (b:=36289536000) (c:=36290027520) (lo:=1559647468) (mid:=1559667688) (hi:=1559687966) (u:=20220) (v:=20278) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289290240=1559657639 :=
  positive_midpoint (a:=36289044480) (b:=36289290240) (c:=36289536000) (lo:=1559647468) (mid:=1559657639) (hi:=1559667688) (u:=10171) (v:=10049) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289167360=1559652561 :=
  positive_midpoint (a:=36289044480) (b:=36289167360) (c:=36289290240) (lo:=1559647468) (mid:=1559652561) (hi:=1559657639) (u:=5093) (v:=5078) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289413120=1559662686 :=
  positive_midpoint (a:=36289290240) (b:=36289413120) (c:=36289536000) (lo:=1559657639) (mid:=1559662686) (hi:=1559667688) (u:=5047) (v:=5002) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289781760=1559677843 :=
  positive_midpoint (a:=36289536000) (b:=36289781760) (c:=36290027520) (lo:=1559667688) (mid:=1559677843) (hi:=1559687966) (u:=10155) (v:=10123) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289658880=1559672764 :=
  positive_midpoint (a:=36289536000) (b:=36289658880) (c:=36289781760) (lo:=1559667688) (mid:=1559672764) (hi:=1559677843) (u:=5076) (v:=5079) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36289904640=1559682950 :=
  positive_midpoint (a:=36289781760) (b:=36289904640) (c:=36290027520) (lo:=1559677843) (mid:=1559682950) (hi:=1559687966) (u:=5107) (v:=5016) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291010560=1559728401 :=
  positive_midpoint (a:=36290027520) (b:=36291010560) (c:=36291870720) (lo:=1559687966) (mid:=1559728401) (hi:=1559763610) (u:=40435) (v:=35209) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290519040=1559708167 :=
  positive_midpoint (a:=36290027520) (b:=36290519040) (c:=36291010560) (lo:=1559687966) (mid:=1559708167) (hi:=1559728401) (u:=20201) (v:=20234) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290273280=1559698064 :=
  positive_midpoint (a:=36290027520) (b:=36290273280) (c:=36290519040) (lo:=1559687966) (mid:=1559698064) (hi:=1559708167) (u:=10098) (v:=10103) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290150400=1559693022 :=
  positive_midpoint (a:=36290027520) (b:=36290150400) (c:=36290273280) (lo:=1559687966) (mid:=1559693022) (hi:=1559698064) (u:=5056) (v:=5042) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290396160=1559703091 :=
  positive_midpoint (a:=36290273280) (b:=36290396160) (c:=36290519040) (lo:=1559698064) (mid:=1559703091) (hi:=1559708167) (u:=5027) (v:=5076) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290764800=1559718290 :=
  positive_midpoint (a:=36290519040) (b:=36290764800) (c:=36291010560) (lo:=1559708167) (mid:=1559718290) (hi:=1559728401) (u:=10123) (v:=10111) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290641920=1559713264 :=
  positive_midpoint (a:=36290519040) (b:=36290641920) (c:=36290764800) (lo:=1559708167) (mid:=1559713264) (hi:=1559718290) (u:=5097) (v:=5026) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36290887680=1559723367 :=
  positive_midpoint (a:=36290764800) (b:=36290887680) (c:=36291010560) (lo:=1559718290) (mid:=1559723367) (hi:=1559728401) (u:=5077) (v:=5034) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291379200=1559743478 :=
  positive_midpoint (a:=36291010560) (b:=36291379200) (c:=36291870720) (lo:=1559728401) (mid:=1559743478) (hi:=1559763610) (u:=15077) (v:=20132) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291185960=1559735545 :=
  positive_midpoint (a:=36291010560) (b:=36291185960) (c:=36291379200) (lo:=1559728401) (mid:=1559735545) (hi:=1559743478) (u:=7144) (v:=7933) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291133440=1559733387 :=
  positive_midpoint (a:=36291010560) (b:=36291133440) (c:=36291185960) (lo:=1559728401) (mid:=1559733387) (hi:=1559735545) (u:=4986) (v:=2158) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291256320=1559738387 :=
  positive_midpoint (a:=36291185960) (b:=36291256320) (c:=36291379200) (lo:=1559735545) (mid:=1559738387) (hi:=1559743478) (u:=2842) (v:=5091) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291624960=1559753604 :=
  positive_midpoint (a:=36291379200) (b:=36291624960) (c:=36291870720) (lo:=1559743478) (mid:=1559753604) (hi:=1559763610) (u:=10126) (v:=10006) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291502080=1559748587 :=
  positive_midpoint (a:=36291379200) (b:=36291502080) (c:=36291624960) (lo:=1559743478) (mid:=1559748587) (hi:=1559753604) (u:=5109) (v:=5017) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291747840=1559758627 :=
  positive_midpoint (a:=36291624960) (b:=36291747840) (c:=36291870720) (lo:=1559753604) (mid:=1559758627) (hi:=1559763610) (u:=5023) (v:=4983) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293591040=1559834199 :=
  positive_midpoint (a:=36291870720) (b:=36293591040) (c:=36295434240) (lo:=1559763610) (mid:=1559834199) (hi:=1559909915) (u:=70589) (v:=75716) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292730880=1559798784 :=
  positive_midpoint (a:=36291870720) (b:=36292730880) (c:=36293591040) (lo:=1559763610) (mid:=1559798784) (hi:=1559834199) (u:=35174) (v:=35415) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292239360=1559778736 :=
  positive_midpoint (a:=36291870720) (b:=36292239360) (c:=36292730880) (lo:=1559763610) (mid:=1559778736) (hi:=1559798784) (u:=15126) (v:=20048) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291993600=1559768657 :=
  positive_midpoint (a:=36291870720) (b:=36291993600) (c:=36292239360) (lo:=1559763610) (mid:=1559768657) (hi:=1559778736) (u:=5047) (v:=10079) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36291976207=1559768000 :=
  positive_midpoint (a:=36291870720) (b:=36291976207) (c:=36291993600) (lo:=1559763610) (mid:=1559768000) (hi:=1559768657) (u:=4390) (v:=657) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292116480=1559773748 :=
  positive_midpoint (a:=36291993600) (b:=36292116480) (c:=36292239360) (lo:=1559768657) (mid:=1559773748) (hi:=1559778736) (u:=5091) (v:=4988) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292485120=1559788717 :=
  positive_midpoint (a:=36292239360) (b:=36292485120) (c:=36292730880) (lo:=1559778736) (mid:=1559788717) (hi:=1559798784) (u:=9981) (v:=10067) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292362240=1559783674 :=
  positive_midpoint (a:=36292239360) (b:=36292362240) (c:=36292485120) (lo:=1559778736) (mid:=1559783674) (hi:=1559788717) (u:=4938) (v:=5043) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292608000=1559793714 :=
  positive_midpoint (a:=36292485120) (b:=36292608000) (c:=36292730880) (lo:=1559788717) (mid:=1559793714) (hi:=1559798784) (u:=4997) (v:=5070) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293222400=1559818984 :=
  positive_midpoint (a:=36292730880) (b:=36293222400) (c:=36293591040) (lo:=1559798784) (mid:=1559818984) (hi:=1559834199) (u:=20200) (v:=15215) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292976640=1559808895 :=
  positive_midpoint (a:=36292730880) (b:=36292976640) (c:=36293222400) (lo:=1559798784) (mid:=1559808895) (hi:=1559818984) (u:=10111) (v:=10089) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36292853760=1559803829 :=
  positive_midpoint (a:=36292730880) (b:=36292853760) (c:=36292976640) (lo:=1559798784) (mid:=1559803829) (hi:=1559808895) (u:=5045) (v:=5066) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293099520=1559813898 :=
  positive_midpoint (a:=36292976640) (b:=36293099520) (c:=36293222400) (lo:=1559808895) (mid:=1559813898) (hi:=1559818984) (u:=5003) (v:=5086) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293468160=1559829105 :=
  positive_midpoint (a:=36293222400) (b:=36293468160) (c:=36293591040) (lo:=1559818984) (mid:=1559829105) (hi:=1559834199) (u:=10121) (v:=5094) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293345280=1559824161 :=
  positive_midpoint (a:=36293222400) (b:=36293345280) (c:=36293468160) (lo:=1559818984) (mid:=1559824161) (hi:=1559829105) (u:=5177) (v:=4944) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293556805=1559832779 :=
  positive_midpoint (a:=36293468160) (b:=36293556805) (c:=36293591040) (lo:=1559829105) (mid:=1559832779) (hi:=1559834199) (u:=3674) (v:=1420) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294574080=1559874610 :=
  positive_midpoint (a:=36293591040) (b:=36294574080) (c:=36295434240) (lo:=1559834199) (mid:=1559874610) (hi:=1559909915) (u:=40411) (v:=35305) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294082560=1559854467 :=
  positive_midpoint (a:=36293591040) (b:=36294082560) (c:=36294574080) (lo:=1559834199) (mid:=1559854467) (hi:=1559874610) (u:=20268) (v:=20143) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293836800=1559844354 :=
  positive_midpoint (a:=36293591040) (b:=36293836800) (c:=36294082560) (lo:=1559834199) (mid:=1559844354) (hi:=1559854467) (u:=10155) (v:=10113) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293713920=1559839326 :=
  positive_midpoint (a:=36293591040) (b:=36293713920) (c:=36293836800) (lo:=1559834199) (mid:=1559839326) (hi:=1559844354) (u:=5127) (v:=5028) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36293959680=1559849387 :=
  positive_midpoint (a:=36293836800) (b:=36293959680) (c:=36294082560) (lo:=1559844354) (mid:=1559849387) (hi:=1559854467) (u:=5033) (v:=5080) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294328320=1559864554 :=
  positive_midpoint (a:=36294082560) (b:=36294328320) (c:=36294574080) (lo:=1559854467) (mid:=1559864554) (hi:=1559874610) (u:=10087) (v:=10056) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294205440=1559859472 :=
  positive_midpoint (a:=36294082560) (b:=36294205440) (c:=36294328320) (lo:=1559854467) (mid:=1559859472) (hi:=1559864554) (u:=5005) (v:=5082) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294451200=1559869570 :=
  positive_midpoint (a:=36294328320) (b:=36294451200) (c:=36294574080) (lo:=1559864554) (mid:=1559869570) (hi:=1559874610) (u:=5016) (v:=5040) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294942720=1559889829 :=
  positive_midpoint (a:=36294574080) (b:=36294942720) (c:=36295434240) (lo:=1559874610) (mid:=1559889829) (hi:=1559909915) (u:=15219) (v:=20086) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294819840=1559884781 :=
  positive_midpoint (a:=36294574080) (b:=36294819840) (c:=36294942720) (lo:=1559874610) (mid:=1559884781) (hi:=1559889829) (u:=10171) (v:=5048) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294696960=1559879653 :=
  positive_midpoint (a:=36294574080) (b:=36294696960) (c:=36294819840) (lo:=1559874610) (mid:=1559879653) (hi:=1559884781) (u:=5043) (v:=5128) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36294874075=1559886993 :=
  positive_midpoint (a:=36294819840) (b:=36294874075) (c:=36294942720) (lo:=1559884781) (mid:=1559886993) (hi:=1559889829) (u:=2212) (v:=2836) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36295188480=1559899798 :=
  positive_midpoint (a:=36294942720) (b:=36295188480) (c:=36295434240) (lo:=1559889829) (mid:=1559899798) (hi:=1559909915) (u:=9969) (v:=10117) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36295065600=1559894826 :=
  positive_midpoint (a:=36294942720) (b:=36295065600) (c:=36295188480) (lo:=1559889829) (mid:=1559894826) (hi:=1559899798) (u:=4997) (v:=4972) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36295311360=1559904824 :=
  positive_midpoint (a:=36295188480) (b:=36295311360) (c:=36295434240) (lo:=1559899798) (mid:=1559904824) (hi:=1559909915) (u:=5026) (v:=5091) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank275549FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36291185959:ℕ).primeCounting=1559735545 := c218 h0 h1
theorem rank275543FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36291976206:ℕ).primeCounting=1559768000 := c225 h0 h1
theorem rank275531FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36293556804:ℕ).primeCounting=1559832779 := c239 h0 h1
theorem rank275521FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36294874074:ℕ).primeCounting=1559886993 := c251 h0 h1
end ConfirmedCensus36266434560To36769751040
