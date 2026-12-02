module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c288 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685744640=868954496 :=
  positive_midpoint (a:=19682426880) (b:=19685744640) (c:=19688693760) (lo:=868814342) (mid:=868954496) (hi:=869078562) (u:=140154) (v:=124066) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684147200=868887028 :=
  positive_midpoint (a:=19682426880) (b:=19684147200) (c:=19685744640) (lo:=868814342) (mid:=868887028) (hi:=868954496) (u:=72686) (v:=67468) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683409920=868855947 :=
  positive_midpoint (a:=19682426880) (b:=19683409920) (c:=19684147200) (lo:=868814342) (mid:=868855947) (hi:=868887028) (u:=41605) (v:=31081) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682918400=868835162 :=
  positive_midpoint (a:=19682426880) (b:=19682918400) (c:=19683409920) (lo:=868814342) (mid:=868835162) (hi:=868855947) (u:=20820) (v:=20785) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682672640=868824787 :=
  positive_midpoint (a:=19682426880) (b:=19682672640) (c:=19682918400) (lo:=868814342) (mid:=868824787) (hi:=868835162) (u:=10445) (v:=10375) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682549760=868819578 :=
  positive_midpoint (a:=19682426880) (b:=19682549760) (c:=19682672640) (lo:=868814342) (mid:=868819578) (hi:=868824787) (u:=5236) (v:=5209) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682795520=868829961 :=
  positive_midpoint (a:=19682672640) (b:=19682795520) (c:=19682918400) (lo:=868824787) (mid:=868829961) (hi:=868835162) (u:=5174) (v:=5201) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683164160=868845642 :=
  positive_midpoint (a:=19682918400) (b:=19683164160) (c:=19683409920) (lo:=868835162) (mid:=868845642) (hi:=868855947) (u:=10480) (v:=10305) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683041280=868840405 :=
  positive_midpoint (a:=19682918400) (b:=19683041280) (c:=19683164160) (lo:=868835162) (mid:=868840405) (hi:=868845642) (u:=5243) (v:=5237) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683287040=868850818 :=
  positive_midpoint (a:=19683164160) (b:=19683287040) (c:=19683409920) (lo:=868845642) (mid:=868850818) (hi:=868855947) (u:=5176) (v:=5129) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683760701=868870854 :=
  positive_midpoint (a:=19683409920) (b:=19683760701) (c:=19684147200) (lo:=868855947) (mid:=868870854) (hi:=868887028) (u:=14907) (v:=16174) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683605722=868864259 :=
  positive_midpoint (a:=19683409920) (b:=19683605722) (c:=19683760701) (lo:=868855947) (mid:=868864259) (hi:=868870854) (u:=8312) (v:=6595) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683532800=868861182 :=
  positive_midpoint (a:=19683409920) (b:=19683532800) (c:=19683605722) (lo:=868855947) (mid:=868861182) (hi:=868864259) (u:=5235) (v:=3077) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683655680=868866379 :=
  positive_midpoint (a:=19683605722) (b:=19683655680) (c:=19683760701) (lo:=868864259) (mid:=868866379) (hi:=868870854) (u:=2120) (v:=4475) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683901440=868876743 :=
  positive_midpoint (a:=19683760701) (b:=19683901440) (c:=19684147200) (lo:=868870854) (mid:=868876743) (hi:=868887028) (u:=5889) (v:=10285) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19683778560=868871603 :=
  positive_midpoint (a:=19683760701) (b:=19683778560) (c:=19683901440) (lo:=868870854) (mid:=868871603) (hi:=868876743) (u:=749) (v:=5140) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684024320=868881887 :=
  positive_midpoint (a:=19683901440) (b:=19684024320) (c:=19684147200) (lo:=868876743) (mid:=868881887) (hi:=868887028) (u:=5144) (v:=5141) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684761600=868912981 :=
  positive_midpoint (a:=19684147200) (b:=19684761600) (c:=19685744640) (lo:=868887028) (mid:=868912981) (hi:=868954496) (u:=25953) (v:=41515) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684392960=868897394 :=
  positive_midpoint (a:=19684147200) (b:=19684392960) (c:=19684761600) (lo:=868887028) (mid:=868897394) (hi:=868912981) (u:=10366) (v:=15587) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684270080=868892148 :=
  positive_midpoint (a:=19684147200) (b:=19684270080) (c:=19684392960) (lo:=868887028) (mid:=868892148) (hi:=868897394) (u:=5120) (v:=5246) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684225653=868890264 :=
  positive_midpoint (a:=19684147200) (b:=19684225653) (c:=19684270080) (lo:=868887028) (mid:=868890264) (hi:=868892148) (u:=3236) (v:=1884) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684303147=868893581 :=
  positive_midpoint (a:=19684270080) (b:=19684303147) (c:=19684392960) (lo:=868892148) (mid:=868893581) (hi:=868897394) (u:=1433) (v:=3813) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684638720=868907871 :=
  positive_midpoint (a:=19684392960) (b:=19684638720) (c:=19684761600) (lo:=868897394) (mid:=868907871) (hi:=868912981) (u:=10477) (v:=5110) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684515840=868902645 :=
  positive_midpoint (a:=19684392960) (b:=19684515840) (c:=19684638720) (lo:=868897394) (mid:=868902645) (hi:=868907871) (u:=5251) (v:=5226) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684690626=868910062 :=
  positive_midpoint (a:=19684638720) (b:=19684690626) (c:=19684761600) (lo:=868907871) (mid:=868910062) (hi:=868912981) (u:=2191) (v:=2919) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685253120=868933727 :=
  positive_midpoint (a:=19684761600) (b:=19685253120) (c:=19685744640) (lo:=868912981) (mid:=868933727) (hi:=868954496) (u:=20746) (v:=20769) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685007360=868923341 :=
  positive_midpoint (a:=19684761600) (b:=19685007360) (c:=19685253120) (lo:=868912981) (mid:=868923341) (hi:=868933727) (u:=10360) (v:=10386) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19684884480=868918147 :=
  positive_midpoint (a:=19684761600) (b:=19684884480) (c:=19685007360) (lo:=868912981) (mid:=868918147) (hi:=868923341) (u:=5166) (v:=5194) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685130240=868928575 :=
  positive_midpoint (a:=19685007360) (b:=19685130240) (c:=19685253120) (lo:=868923341) (mid:=868928575) (hi:=868933727) (u:=5234) (v:=5152) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685498880=868944116 :=
  positive_midpoint (a:=19685253120) (b:=19685498880) (c:=19685744640) (lo:=868933727) (mid:=868944116) (hi:=868954496) (u:=10389) (v:=10380) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685376000=868938932 :=
  positive_midpoint (a:=19685253120) (b:=19685376000) (c:=19685498880) (lo:=868933727) (mid:=868938932) (hi:=868944116) (u:=5205) (v:=5184) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685621760=868949253 :=
  positive_midpoint (a:=19685498880) (b:=19685621760) (c:=19685744640) (lo:=868944116) (mid:=868949253) (hi:=868954496) (u:=5137) (v:=5243) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687219200=869016428 :=
  positive_midpoint (a:=19685744640) (b:=19687219200) (c:=19688693760) (lo:=868954496) (mid:=869016428) (hi:=869078562) (u:=61932) (v:=62134) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686481920=868985495 :=
  positive_midpoint (a:=19685744640) (b:=19686481920) (c:=19687219200) (lo:=868954496) (mid:=868985495) (hi:=869016428) (u:=30999) (v:=30933) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686113280=868970026 :=
  positive_midpoint (a:=19685744640) (b:=19686113280) (c:=19686481920) (lo:=868954496) (mid:=868970026) (hi:=868985495) (u:=15530) (v:=15469) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685867520=868959685 :=
  positive_midpoint (a:=19685744640) (b:=19685867520) (c:=19686113280) (lo:=868954496) (mid:=868959685) (hi:=868970026) (u:=5189) (v:=10341) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685853156=868959082 :=
  positive_midpoint (a:=19685744640) (b:=19685853156) (c:=19685867520) (lo:=868954496) (mid:=868959082) (hi:=868959685) (u:=4586) (v:=603) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19685990400=868964832 :=
  positive_midpoint (a:=19685867520) (b:=19685990400) (c:=19686113280) (lo:=868959685) (mid:=868964832) (hi:=868970026) (u:=5147) (v:=5194) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686236160=868975251 :=
  positive_midpoint (a:=19686113280) (b:=19686236160) (c:=19686481920) (lo:=868970026) (mid:=868975251) (hi:=868985495) (u:=5225) (v:=10244) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686163187=868972100 :=
  positive_midpoint (a:=19686113280) (b:=19686163187) (c:=19686236160) (lo:=868970026) (mid:=868972100) (hi:=868975251) (u:=2074) (v:=3151) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686359040=868980395 :=
  positive_midpoint (a:=19686236160) (b:=19686359040) (c:=19686481920) (lo:=868975251) (mid:=868980395) (hi:=868985495) (u:=5144) (v:=5100) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686850560=869000969 :=
  positive_midpoint (a:=19686481920) (b:=19686850560) (c:=19687219200) (lo:=868985495) (mid:=869000969) (hi:=869016428) (u:=15474) (v:=15459) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686604800=868990650 :=
  positive_midpoint (a:=19686481920) (b:=19686604800) (c:=19686850560) (lo:=868985495) (mid:=868990650) (hi:=869000969) (u:=5155) (v:=10319) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686550740=868988370 :=
  positive_midpoint (a:=19686481920) (b:=19686550740) (c:=19686604800) (lo:=868985495) (mid:=868988370) (hi:=868990650) (u:=2875) (v:=2280) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686727680=868995819 :=
  positive_midpoint (a:=19686604800) (b:=19686727680) (c:=19686850560) (lo:=868990650) (mid:=868995819) (hi:=869000969) (u:=5169) (v:=5150) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686973440=869006101 :=
  positive_midpoint (a:=19686850560) (b:=19686973440) (c:=19687219200) (lo:=869000969) (mid:=869006101) (hi:=869016428) (u:=5132) (v:=10327) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19686860793=869001364 :=
  positive_midpoint (a:=19686850560) (b:=19686860793) (c:=19686973440) (lo:=869000969) (mid:=869001364) (hi:=869006101) (u:=395) (v:=4737) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687096320=869011232 :=
  positive_midpoint (a:=19686973440) (b:=19687096320) (c:=19687219200) (lo:=869006101) (mid:=869011232) (hi:=869016428) (u:=5131) (v:=5196) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688079360=869052650 :=
  positive_midpoint (a:=19687219200) (b:=19688079360) (c:=19688693760) (lo:=869016428) (mid:=869052650) (hi:=869078562) (u:=36222) (v:=25912) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687587840=869031955 :=
  positive_midpoint (a:=19687219200) (b:=19687587840) (c:=19688079360) (lo:=869016428) (mid:=869031955) (hi:=869052650) (u:=15527) (v:=20695) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687464960=869026729 :=
  positive_midpoint (a:=19687219200) (b:=19687464960) (c:=19687587840) (lo:=869016428) (mid:=869026729) (hi:=869031955) (u:=10301) (v:=5226) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687342080=869021564 :=
  positive_midpoint (a:=19687219200) (b:=19687342080) (c:=19687464960) (lo:=869016428) (mid:=869021564) (hi:=869026729) (u:=5136) (v:=5165) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687480928=869027409 :=
  positive_midpoint (a:=19687464960) (b:=19687480928) (c:=19687587840) (lo:=869026729) (mid:=869027409) (hi:=869031955) (u:=680) (v:=4546) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687833600=869042334 :=
  positive_midpoint (a:=19687587840) (b:=19687833600) (c:=19688079360) (lo:=869031955) (mid:=869042334) (hi:=869052650) (u:=10379) (v:=10316) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687710720=869037142 :=
  positive_midpoint (a:=19687587840) (b:=19687710720) (c:=19687833600) (lo:=869031955) (mid:=869037142) (hi:=869042334) (u:=5187) (v:=5192) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19687956480=869047546 :=
  positive_midpoint (a:=19687833600) (b:=19687956480) (c:=19688079360) (lo:=869042334) (mid:=869047546) (hi:=869052650) (u:=5212) (v:=5104) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688325120=869063046 :=
  positive_midpoint (a:=19688079360) (b:=19688325120) (c:=19688693760) (lo:=869052650) (mid:=869063046) (hi:=869078562) (u:=10396) (v:=15516) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688202240=869057879 :=
  positive_midpoint (a:=19688079360) (b:=19688202240) (c:=19688325120) (lo:=869052650) (mid:=869057879) (hi:=869063046) (u:=5229) (v:=5167) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688178627=869056863 :=
  positive_midpoint (a:=19688079360) (b:=19688178627) (c:=19688202240) (lo:=869052650) (mid:=869056863) (hi:=869057879) (u:=4213) (v:=1016) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688256153=869060132 :=
  positive_midpoint (a:=19688202240) (b:=19688256153) (c:=19688325120) (lo:=869057879) (mid:=869060132) (hi:=869063046) (u:=2253) (v:=2914) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688570880=869073377 :=
  positive_midpoint (a:=19688325120) (b:=19688570880) (c:=19688693760) (lo:=869063046) (mid:=869073377) (hi:=869078562) (u:=10331) (v:=5185) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688448000=869068231 :=
  positive_midpoint (a:=19688325120) (b:=19688448000) (c:=19688570880) (lo:=869063046) (mid:=869068231) (hi:=869073377) (u:=5185) (v:=5146) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688643788=869076489 :=
  positive_midpoint (a:=19688570880) (b:=19688643788) (c:=19688693760) (lo:=869073377) (mid:=869076489) (hi:=869078562) (u:=3112) (v:=2073) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank508037FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19683605721:ℕ).primeCounting=868864259 := c266 h0 h1
theorem rank508033FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19683760700:ℕ).primeCounting=868870854 := c268 h0 h1
theorem rank508021FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19684225652:ℕ).primeCounting=868890264 := c273 h0 h1
theorem rank508019FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19684303146:ℕ).primeCounting=868893581 := c275 h0 h1
theorem rank508009FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19684690625:ℕ).primeCounting=868910062 := c279 h0 h1
theorem rank507979FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19685853155:ℕ).primeCounting=868959082 := c289 h0 h1
theorem rank507971FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19686163186:ℕ).primeCounting=868972100 := c293 h0 h1
theorem rank507961FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19686550739:ℕ).primeCounting=868988370 := c297 h0 h1
theorem rank507953FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19686860792:ℕ).primeCounting=869001364 := c301 h0 h1
theorem rank507937FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19687480927:ℕ).primeCounting=869027409 := c307 h0 h1
theorem rank507919FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19688178626:ℕ).primeCounting=869056863 := c313 h0 h1
theorem rank507917FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19688256152:ℕ).primeCounting=869060132 := c315 h0 h1
theorem rank507907FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19688643787:ℕ).primeCounting=869076489 := c319 h0 h1
end ConfirmedCensus19656990720To20160307200
