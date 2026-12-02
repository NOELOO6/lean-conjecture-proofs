module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c288 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181199360=847655673 :=
  positive_midpoint (a:=19178250240) (b:=19181199360) (c:=19184394240) (lo:=847531043) (mid:=847655673) (hi:=847790723) (u:=124630) (v:=135050) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179847680=847598473 :=
  positive_midpoint (a:=19178250240) (b:=19179847680) (c:=19181199360) (lo:=847531043) (mid:=847598473) (hi:=847655673) (u:=67430) (v:=57200) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179110400=847567227 :=
  positive_midpoint (a:=19178250240) (b:=19179110400) (c:=19179847680) (lo:=847531043) (mid:=847567227) (hi:=847598473) (u:=36184) (v:=31246) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178741760=847551670 :=
  positive_midpoint (a:=19178250240) (b:=19178741760) (c:=19179110400) (lo:=847531043) (mid:=847551670) (hi:=847567227) (u:=20627) (v:=15557) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178496000=847541310 :=
  positive_midpoint (a:=19178250240) (b:=19178496000) (c:=19178741760) (lo:=847531043) (mid:=847541310) (hi:=847551670) (u:=10267) (v:=10360) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178373120=847536236 :=
  positive_midpoint (a:=19178250240) (b:=19178373120) (c:=19178496000) (lo:=847531043) (mid:=847536236) (hi:=847541310) (u:=5193) (v:=5074) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178618880=847546437 :=
  positive_midpoint (a:=19178496000) (b:=19178618880) (c:=19178741760) (lo:=847541310) (mid:=847546437) (hi:=847551670) (u:=5127) (v:=5233) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178987520=847562021 :=
  positive_midpoint (a:=19178741760) (b:=19178987520) (c:=19179110400) (lo:=847551670) (mid:=847562021) (hi:=847567227) (u:=10351) (v:=5206) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178864640=847556809 :=
  positive_midpoint (a:=19178741760) (b:=19178864640) (c:=19178987520) (lo:=847551670) (mid:=847556809) (hi:=847562021) (u:=5139) (v:=5212) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179096320=847566615 :=
  positive_midpoint (a:=19178987520) (b:=19179096320) (c:=19179110400) (lo:=847562021) (mid:=847566615) (hi:=847567227) (u:=4594) (v:=612) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179390595=847579168 :=
  positive_midpoint (a:=19179110400) (b:=19179390595) (c:=19179847680) (lo:=847567227) (mid:=847579168) (hi:=847598473) (u:=11941) (v:=19305) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179233280=847572541 :=
  positive_midpoint (a:=19179110400) (b:=19179233280) (c:=19179390595) (lo:=847567227) (mid:=847572541) (hi:=847579168) (u:=5314) (v:=6627) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179169888=847569818 :=
  positive_midpoint (a:=19179110400) (b:=19179169888) (c:=19179233280) (lo:=847567227) (mid:=847569818) (hi:=847572541) (u:=2591) (v:=2723) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179356160=847577741 :=
  positive_midpoint (a:=19179233280) (b:=19179356160) (c:=19179390595) (lo:=847572541) (mid:=847577741) (hi:=847579168) (u:=5200) (v:=1427) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179601920=847588120 :=
  positive_midpoint (a:=19179390595) (b:=19179601920) (c:=19179847680) (lo:=847579168) (mid:=847588120) (hi:=847598473) (u:=8952) (v:=10353) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179479040=847582866 :=
  positive_midpoint (a:=19179390595) (b:=19179479040) (c:=19179601920) (lo:=847579168) (mid:=847582866) (hi:=847588120) (u:=3698) (v:=5254) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179724800=847593302 :=
  positive_midpoint (a:=19179601920) (b:=19179724800) (c:=19179847680) (lo:=847588120) (mid:=847593302) (hi:=847598473) (u:=5182) (v:=5171) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180494205=847625746 :=
  positive_midpoint (a:=19179847680) (b:=19180494205) (c:=19181199360) (lo:=847598473) (mid:=847625746) (hi:=847655673) (u:=27273) (v:=29927) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180216320=847614042 :=
  positive_midpoint (a:=19179847680) (b:=19180216320) (c:=19180494205) (lo:=847598473) (mid:=847614042) (hi:=847625746) (u:=15569) (v:=11704) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179979171=847604020 :=
  positive_midpoint (a:=19179847680) (b:=19179979171) (c:=19180216320) (lo:=847598473) (mid:=847604020) (hi:=847614042) (u:=5547) (v:=10022) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19179970560=847603634 :=
  positive_midpoint (a:=19179847680) (b:=19179970560) (c:=19179979171) (lo:=847598473) (mid:=847603634) (hi:=847604020) (u:=5161) (v:=386) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180093440=847608926 :=
  positive_midpoint (a:=19179979171) (b:=19180093440) (c:=19180216320) (lo:=847604020) (mid:=847608926) (hi:=847614042) (u:=4906) (v:=5116) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180339200=847619275 :=
  positive_midpoint (a:=19180216320) (b:=19180339200) (c:=19180494205) (lo:=847614042) (mid:=847619275) (hi:=847625746) (u:=5233) (v:=6471) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180273473=847616455 :=
  positive_midpoint (a:=19180216320) (b:=19180273473) (c:=19180339200) (lo:=847614042) (mid:=847616455) (hi:=847619275) (u:=2413) (v:=2820) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180462080=847624394 :=
  positive_midpoint (a:=19180339200) (b:=19180462080) (c:=19180494205) (lo:=847619275) (mid:=847624394) (hi:=847625746) (u:=5119) (v:=1352) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180714942=847635080 :=
  positive_midpoint (a:=19180494205) (b:=19180714942) (c:=19181199360) (lo:=847625746) (mid:=847635080) (hi:=847655673) (u:=9334) (v:=20593) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180641363=847631981 :=
  positive_midpoint (a:=19180494205) (b:=19180641363) (c:=19180714942) (lo:=847625746) (mid:=847631981) (hi:=847635080) (u:=6235) (v:=3099) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180584960=847629586 :=
  positive_midpoint (a:=19180494205) (b:=19180584960) (c:=19180641363) (lo:=847625746) (mid:=847629586) (hi:=847631981) (u:=3840) (v:=2395) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180707840=847634806 :=
  positive_midpoint (a:=19180641363) (b:=19180707840) (c:=19180714942) (lo:=847631981) (mid:=847634806) (hi:=847635080) (u:=2825) (v:=274) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180953600=847645225 :=
  positive_midpoint (a:=19180714942) (b:=19180953600) (c:=19181199360) (lo:=847635080) (mid:=847645225) (hi:=847655673) (u:=10145) (v:=10448) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19180830720=847640023 :=
  positive_midpoint (a:=19180714942) (b:=19180830720) (c:=19180953600) (lo:=847635080) (mid:=847640023) (hi:=847645225) (u:=4943) (v:=5202) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181076480=847650484 :=
  positive_midpoint (a:=19180953600) (b:=19181076480) (c:=19181199360) (lo:=847645225) (mid:=847650484) (hi:=847655673) (u:=5259) (v:=5189) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182796800=847723289 :=
  positive_midpoint (a:=19181199360) (b:=19182796800) (c:=19184394240) (lo:=847655673) (mid:=847723289) (hi:=847790723) (u:=67616) (v:=67434) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182059520=847692038 :=
  positive_midpoint (a:=19181199360) (b:=19182059520) (c:=19182796800) (lo:=847655673) (mid:=847692038) (hi:=847723289) (u:=36365) (v:=31251) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181690880=847676408 :=
  positive_midpoint (a:=19181199360) (b:=19181690880) (c:=19182059520) (lo:=847655673) (mid:=847676408) (hi:=847692038) (u:=20735) (v:=15630) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181445120=847666024 :=
  positive_midpoint (a:=19181199360) (b:=19181445120) (c:=19181690880) (lo:=847655673) (mid:=847666024) (hi:=847676408) (u:=10351) (v:=10384) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181322240=847660829 :=
  positive_midpoint (a:=19181199360) (b:=19181322240) (c:=19181445120) (lo:=847655673) (mid:=847660829) (hi:=847666024) (u:=5156) (v:=5195) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181568000=847671253 :=
  positive_midpoint (a:=19181445120) (b:=19181568000) (c:=19181690880) (lo:=847666024) (mid:=847671253) (hi:=847676408) (u:=5229) (v:=5155) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181813760=847681555 :=
  positive_midpoint (a:=19181690880) (b:=19181813760) (c:=19182059520) (lo:=847676408) (mid:=847681555) (hi:=847692038) (u:=5147) (v:=10483) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181745117=847678702 :=
  positive_midpoint (a:=19181690880) (b:=19181745117) (c:=19181813760) (lo:=847676408) (mid:=847678702) (hi:=847681555) (u:=2294) (v:=2853) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19181936640=847686773 :=
  positive_midpoint (a:=19181813760) (b:=19181936640) (c:=19182059520) (lo:=847681555) (mid:=847686773) (hi:=847692038) (u:=5218) (v:=5265) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182428160=847707501 :=
  positive_midpoint (a:=19182059520) (b:=19182428160) (c:=19182796800) (lo:=847692038) (mid:=847707501) (hi:=847723289) (u:=15463) (v:=15788) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182186655=847697378 :=
  positive_midpoint (a:=19182059520) (b:=19182186655) (c:=19182428160) (lo:=847692038) (mid:=847697378) (hi:=847707501) (u:=5340) (v:=10123) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182182400=847697201 :=
  positive_midpoint (a:=19182059520) (b:=19182182400) (c:=19182186655) (lo:=847692038) (mid:=847697201) (hi:=847697378) (u:=5163) (v:=177) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182305280=847702350 :=
  positive_midpoint (a:=19182186655) (b:=19182305280) (c:=19182428160) (lo:=847697378) (mid:=847702350) (hi:=847707501) (u:=4972) (v:=5151) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182551040=847712709 :=
  positive_midpoint (a:=19182428160) (b:=19182551040) (c:=19182796800) (lo:=847707501) (mid:=847712709) (hi:=847723289) (u:=5208) (v:=10580) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182481024=847709736 :=
  positive_midpoint (a:=19182428160) (b:=19182481024) (c:=19182551040) (lo:=847707501) (mid:=847709736) (hi:=847712709) (u:=2235) (v:=2973) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182673920=847718025 :=
  positive_midpoint (a:=19182551040) (b:=19182673920) (c:=19182796800) (lo:=847712709) (mid:=847718025) (hi:=847723289) (u:=5316) (v:=5264) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183534080=847754372 :=
  positive_midpoint (a:=19182796800) (b:=19183534080) (c:=19184394240) (lo:=847723289) (mid:=847754372) (hi:=847790723) (u:=31083) (v:=36351) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183165440=847738736 :=
  positive_midpoint (a:=19182796800) (b:=19183165440) (c:=19183534080) (lo:=847723289) (mid:=847738736) (hi:=847754372) (u:=15447) (v:=15636) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182919680=847728455 :=
  positive_midpoint (a:=19182796800) (b:=19182919680) (c:=19183165440) (lo:=847723289) (mid:=847728455) (hi:=847738736) (u:=5166) (v:=10281) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19182848999=847725494 :=
  positive_midpoint (a:=19182796800) (b:=19182848999) (c:=19182919680) (lo:=847723289) (mid:=847725494) (hi:=847728455) (u:=2205) (v:=2961) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183042560=847733555 :=
  positive_midpoint (a:=19182919680) (b:=19183042560) (c:=19183165440) (lo:=847728455) (mid:=847733555) (hi:=847738736) (u:=5100) (v:=5181) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183411200=847749249 :=
  positive_midpoint (a:=19183165440) (b:=19183411200) (c:=19183534080) (lo:=847738736) (mid:=847749249) (hi:=847754372) (u:=10513) (v:=5123) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183288320=847743947 :=
  positive_midpoint (a:=19183165440) (b:=19183288320) (c:=19183411200) (lo:=847738736) (mid:=847743947) (hi:=847749249) (u:=5211) (v:=5302) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183511389=847753442 :=
  positive_midpoint (a:=19183411200) (b:=19183511389) (c:=19183534080) (lo:=847749249) (mid:=847753442) (hi:=847754372) (u:=4193) (v:=930) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19184025600=847775065 :=
  positive_midpoint (a:=19183534080) (b:=19184025600) (c:=19184394240) (lo:=847754372) (mid:=847775065) (hi:=847790723) (u:=20693) (v:=15658) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183779840=847764712 :=
  positive_midpoint (a:=19183534080) (b:=19183779840) (c:=19184025600) (lo:=847754372) (mid:=847764712) (hi:=847775065) (u:=10340) (v:=10353) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183656960=847759528 :=
  positive_midpoint (a:=19183534080) (b:=19183656960) (c:=19183779840) (lo:=847754372) (mid:=847759528) (hi:=847764712) (u:=5156) (v:=5184) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19183902720=847769850 :=
  positive_midpoint (a:=19183779840) (b:=19183902720) (c:=19184025600) (lo:=847764712) (mid:=847769850) (hi:=847775065) (u:=5138) (v:=5215) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19184148480=847780259 :=
  positive_midpoint (a:=19184025600) (b:=19184148480) (c:=19184394240) (lo:=847775065) (mid:=847780259) (hi:=847790723) (u:=5194) (v:=10464) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19184026613=847775104 :=
  positive_midpoint (a:=19184025600) (b:=19184026613) (c:=19184148480) (lo:=847775065) (mid:=847775104) (hi:=847780259) (u:=39) (v:=5155) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19184271360=847785499 :=
  positive_midpoint (a:=19184148480) (b:=19184271360) (c:=19184394240) (lo:=847780259) (mid:=847785499) (hi:=847790723) (u:=5240) (v:=5224) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank521401FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19179096319:ℕ).primeCounting=847566615 := c263 h0 h1
theorem rank521399FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19179169887:ℕ).primeCounting=847569818 := c265 h0 h1
theorem rank521393FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19179390594:ℕ).primeCounting=847579168 := c268 h0 h1
theorem rank521377FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19179979170:ℕ).primeCounting=847604020 := c274 h0 h1
theorem rank521369FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19180273472:ℕ).primeCounting=847616455 := c277 h0 h1
theorem rank521363FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19180494204:ℕ).primeCounting=847625746 := c280 h0 h1
theorem rank521359FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19180641362:ℕ).primeCounting=847631981 := c282 h0 h1
theorem rank521357FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19180714941:ℕ).primeCounting=847635080 := c284 h0 h1
theorem rank521329FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19181745116:ℕ).primeCounting=847678702 := c293 h0 h1
theorem rank521317FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19182186654:ℕ).primeCounting=847697378 := c298 h0 h1
theorem rank521309FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19182481023:ℕ).primeCounting=847709736 := c301 h0 h1
theorem rank521299FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19182848998:ℕ).primeCounting=847725494 := c305 h0 h1
theorem rank521281FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19183511388:ℕ).primeCounting=847753442 := c311 h0 h1
theorem rank521267FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19184026612:ℕ).primeCounting=847775104 := c317 h0 h1
end ConfirmedCensus19153674240To19656990720
