module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c288 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843586560=1828271043 :=
  positive_midpoint (a:=42840023040) (b:=42843586560) (c:=42847395840) (lo:=1828125499) (mid:=1828271043) (hi:=1828426443) (u:=145544) (v:=155400) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841743360=1828195669 :=
  positive_midpoint (a:=42840023040) (b:=42841743360) (c:=42843586560) (lo:=1828125499) (mid:=1828195669) (hi:=1828271043) (u:=70170) (v:=75374) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840883200=1828160683 :=
  positive_midpoint (a:=42840023040) (b:=42840883200) (c:=42841743360) (lo:=1828125499) (mid:=1828160683) (hi:=1828195669) (u:=35184) (v:=34986) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840514560=1828145600 :=
  positive_midpoint (a:=42840023040) (b:=42840514560) (c:=42840883200) (lo:=1828125499) (mid:=1828145600) (hi:=1828160683) (u:=20101) (v:=15083) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840268800=1828135494 :=
  positive_midpoint (a:=42840023040) (b:=42840268800) (c:=42840514560) (lo:=1828125499) (mid:=1828135494) (hi:=1828145600) (u:=9995) (v:=10106) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840145920=1828130492 :=
  positive_midpoint (a:=42840023040) (b:=42840145920) (c:=42840268800) (lo:=1828125499) (mid:=1828130492) (hi:=1828135494) (u:=4993) (v:=5002) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840391680=1828140574 :=
  positive_midpoint (a:=42840268800) (b:=42840391680) (c:=42840514560) (lo:=1828135494) (mid:=1828140574) (hi:=1828145600) (u:=5080) (v:=5026) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840679796=1828152344 :=
  positive_midpoint (a:=42840514560) (b:=42840679796) (c:=42840883200) (lo:=1828145600) (mid:=1828152344) (hi:=1828160683) (u:=6744) (v:=8339) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840637440=1828150643 :=
  positive_midpoint (a:=42840514560) (b:=42840637440) (c:=42840679796) (lo:=1828145600) (mid:=1828150643) (hi:=1828152344) (u:=5043) (v:=1701) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840760320=1828155681 :=
  positive_midpoint (a:=42840679796) (b:=42840760320) (c:=42840883200) (lo:=1828152344) (mid:=1828155681) (hi:=1828160683) (u:=3337) (v:=5002) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841374720=1828180682 :=
  positive_midpoint (a:=42840883200) (b:=42841374720) (c:=42841743360) (lo:=1828160683) (mid:=1828180682) (hi:=1828195669) (u:=19999) (v:=14987) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841128960=1828170825 :=
  positive_midpoint (a:=42840883200) (b:=42841128960) (c:=42841374720) (lo:=1828160683) (mid:=1828170825) (hi:=1828180682) (u:=10142) (v:=9857) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841006080=1828165767 :=
  positive_midpoint (a:=42840883200) (b:=42841006080) (c:=42841128960) (lo:=1828160683) (mid:=1828165767) (hi:=1828170825) (u:=5084) (v:=5058) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841251840=1828175747 :=
  positive_midpoint (a:=42841128960) (b:=42841251840) (c:=42841374720) (lo:=1828170825) (mid:=1828175747) (hi:=1828180682) (u:=4922) (v:=4935) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841497600=1828185728 :=
  positive_midpoint (a:=42841374720) (b:=42841497600) (c:=42841743360) (lo:=1828180682) (mid:=1828185728) (hi:=1828195669) (u:=5046) (v:=9941) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841413939=1828182276 :=
  positive_midpoint (a:=42841374720) (b:=42841413939) (c:=42841497600) (lo:=1828180682) (mid:=1828182276) (hi:=1828185728) (u:=1594) (v:=3452) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841620480=1828190664 :=
  positive_midpoint (a:=42841497600) (b:=42841620480) (c:=42841743360) (lo:=1828185728) (mid:=1828190664) (hi:=1828195669) (u:=4936) (v:=5005) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842603520=1828230806 :=
  positive_midpoint (a:=42841743360) (b:=42842603520) (c:=42843586560) (lo:=1828195669) (mid:=1828230806) (hi:=1828271043) (u:=35137) (v:=40237) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842112000=1828210736 :=
  positive_midpoint (a:=42841743360) (b:=42842112000) (c:=42842603520) (lo:=1828195669) (mid:=1828210736) (hi:=1828230806) (u:=15067) (v:=20070) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841866240=1828200742 :=
  positive_midpoint (a:=42841743360) (b:=42841866240) (c:=42842112000) (lo:=1828195669) (mid:=1828200742) (hi:=1828210736) (u:=5073) (v:=9994) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841781019=1828197220 :=
  positive_midpoint (a:=42841743360) (b:=42841781019) (c:=42841866240) (lo:=1828195669) (mid:=1828197220) (hi:=1828200742) (u:=1551) (v:=3522) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42841989120=1828205800 :=
  positive_midpoint (a:=42841866240) (b:=42841989120) (c:=42842112000) (lo:=1828200742) (mid:=1828205800) (hi:=1828210736) (u:=5058) (v:=4936) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842357760=1828220823 :=
  positive_midpoint (a:=42842112000) (b:=42842357760) (c:=42842603520) (lo:=1828210736) (mid:=1828220823) (hi:=1828230806) (u:=10087) (v:=9983) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842234880=1828215791 :=
  positive_midpoint (a:=42842112000) (b:=42842234880) (c:=42842357760) (lo:=1828210736) (mid:=1828215791) (hi:=1828220823) (u:=5055) (v:=5032) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842480640=1828225848 :=
  positive_midpoint (a:=42842357760) (b:=42842480640) (c:=42842603520) (lo:=1828220823) (mid:=1828225848) (hi:=1828230806) (u:=5025) (v:=4958) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843095040=1828250886 :=
  positive_midpoint (a:=42842603520) (b:=42843095040) (c:=42843586560) (lo:=1828230806) (mid:=1828250886) (hi:=1828271043) (u:=20080) (v:=20157) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842849280=1828240879 :=
  positive_midpoint (a:=42842603520) (b:=42842849280) (c:=42843095040) (lo:=1828230806) (mid:=1828240879) (hi:=1828250886) (u:=10073) (v:=10007) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842726400=1828235871 :=
  positive_midpoint (a:=42842603520) (b:=42842726400) (c:=42842849280) (lo:=1828230806) (mid:=1828235871) (hi:=1828240879) (u:=5065) (v:=5008) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42842972160=1828245885 :=
  positive_midpoint (a:=42842849280) (b:=42842972160) (c:=42843095040) (lo:=1828240879) (mid:=1828245885) (hi:=1828250886) (u:=5006) (v:=5001) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843340800=1828261041 :=
  positive_midpoint (a:=42843095040) (b:=42843340800) (c:=42843586560) (lo:=1828250886) (mid:=1828261041) (hi:=1828271043) (u:=10155) (v:=10002) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843217920=1828255922 :=
  positive_midpoint (a:=42843095040) (b:=42843217920) (c:=42843340800) (lo:=1828250886) (mid:=1828255922) (hi:=1828261041) (u:=5036) (v:=5119) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843463680=1828266008 :=
  positive_midpoint (a:=42843340800) (b:=42843463680) (c:=42843586560) (lo:=1828261041) (mid:=1828266008) (hi:=1828271043) (u:=4967) (v:=5035) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845429760=1828346065 :=
  positive_midpoint (a:=42843586560) (b:=42845429760) (c:=42847395840) (lo:=1828271043) (mid:=1828346065) (hi:=1828426443) (u:=75022) (v:=80378) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844446720=1828306074 :=
  positive_midpoint (a:=42843586560) (b:=42844446720) (c:=42845429760) (lo:=1828271043) (mid:=1828306074) (hi:=1828346065) (u:=35031) (v:=39991) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843955200=1828285992 :=
  positive_midpoint (a:=42843586560) (b:=42843955200) (c:=42844446720) (lo:=1828271043) (mid:=1828285992) (hi:=1828306074) (u:=14949) (v:=20082) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843709440=1828275974 :=
  positive_midpoint (a:=42843586560) (b:=42843709440) (c:=42843955200) (lo:=1828271043) (mid:=1828275974) (hi:=1828285992) (u:=4931) (v:=10018) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843616516=1828272266 :=
  positive_midpoint (a:=42843586560) (b:=42843616516) (c:=42843709440) (lo:=1828271043) (mid:=1828272266) (hi:=1828275974) (u:=1223) (v:=3708) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42843832320=1828281001 :=
  positive_midpoint (a:=42843709440) (b:=42843832320) (c:=42843955200) (lo:=1828275974) (mid:=1828281001) (hi:=1828285992) (u:=5027) (v:=4991) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844200960=1828296025 :=
  positive_midpoint (a:=42843955200) (b:=42844200960) (c:=42844446720) (lo:=1828285992) (mid:=1828296025) (hi:=1828306074) (u:=10033) (v:=10049) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844078080=1828290985 :=
  positive_midpoint (a:=42843955200) (b:=42844078080) (c:=42844200960) (lo:=1828285992) (mid:=1828290985) (hi:=1828296025) (u:=4993) (v:=5040) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844323840=1828301014 :=
  positive_midpoint (a:=42844200960) (b:=42844323840) (c:=42844446720) (lo:=1828296025) (mid:=1828301014) (hi:=1828306074) (u:=4989) (v:=5060) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844938240=1828326135 :=
  positive_midpoint (a:=42844446720) (b:=42844938240) (c:=42845429760) (lo:=1828306074) (mid:=1828326135) (hi:=1828346065) (u:=20061) (v:=19930) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844692480=1828316117 :=
  positive_midpoint (a:=42844446720) (b:=42844692480) (c:=42844938240) (lo:=1828306074) (mid:=1828316117) (hi:=1828326135) (u:=10043) (v:=10018) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844569600=1828311069 :=
  positive_midpoint (a:=42844446720) (b:=42844569600) (c:=42844692480) (lo:=1828306074) (mid:=1828311069) (hi:=1828316117) (u:=4995) (v:=5048) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42844815360=1828321131 :=
  positive_midpoint (a:=42844692480) (b:=42844815360) (c:=42844938240) (lo:=1828316117) (mid:=1828321131) (hi:=1828326135) (u:=5014) (v:=5004) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845184000=1828336058 :=
  positive_midpoint (a:=42844938240) (b:=42845184000) (c:=42845429760) (lo:=1828326135) (mid:=1828336058) (hi:=1828346065) (u:=9923) (v:=10007) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845061120=1828331102 :=
  positive_midpoint (a:=42844938240) (b:=42845061120) (c:=42845184000) (lo:=1828326135) (mid:=1828331102) (hi:=1828336058) (u:=4967) (v:=4956) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845306880=1828341042 :=
  positive_midpoint (a:=42845184000) (b:=42845306880) (c:=42845429760) (lo:=1828336058) (mid:=1828341042) (hi:=1828346065) (u:=4984) (v:=5023) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846412800=1828386284 :=
  positive_midpoint (a:=42845429760) (b:=42846412800) (c:=42847395840) (lo:=1828346065) (mid:=1828386284) (hi:=1828426443) (u:=40219) (v:=40159) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845921280=1828366149 :=
  positive_midpoint (a:=42845429760) (b:=42845921280) (c:=42846412800) (lo:=1828346065) (mid:=1828366149) (hi:=1828386284) (u:=20084) (v:=20135) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845675520=1828356108 :=
  positive_midpoint (a:=42845429760) (b:=42845675520) (c:=42845921280) (lo:=1828346065) (mid:=1828356108) (hi:=1828366149) (u:=10043) (v:=10041) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845552640=1828351055 :=
  positive_midpoint (a:=42845429760) (b:=42845552640) (c:=42845675520) (lo:=1828346065) (mid:=1828351055) (hi:=1828356108) (u:=4990) (v:=5053) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42845798400=1828361077 :=
  positive_midpoint (a:=42845675520) (b:=42845798400) (c:=42845921280) (lo:=1828356108) (mid:=1828361077) (hi:=1828366149) (u:=4969) (v:=5072) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846167040=1828376192 :=
  positive_midpoint (a:=42845921280) (b:=42846167040) (c:=42846412800) (lo:=1828366149) (mid:=1828376192) (hi:=1828386284) (u:=10043) (v:=10092) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846044160=1828371205 :=
  positive_midpoint (a:=42845921280) (b:=42846044160) (c:=42846167040) (lo:=1828366149) (mid:=1828371205) (hi:=1828376192) (u:=5056) (v:=4987) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846289920=1828381273 :=
  positive_midpoint (a:=42846167040) (b:=42846289920) (c:=42846412800) (lo:=1828376192) (mid:=1828381273) (hi:=1828386284) (u:=5081) (v:=5011) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846904320=1828406314 :=
  positive_midpoint (a:=42846412800) (b:=42846904320) (c:=42847395840) (lo:=1828386284) (mid:=1828406314) (hi:=1828426443) (u:=20030) (v:=20129) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846658560=1828396324 :=
  positive_midpoint (a:=42846412800) (b:=42846658560) (c:=42846904320) (lo:=1828386284) (mid:=1828396324) (hi:=1828406314) (u:=10040) (v:=9990) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846535680=1828391257 :=
  positive_midpoint (a:=42846412800) (b:=42846535680) (c:=42846658560) (lo:=1828386284) (mid:=1828391257) (hi:=1828396324) (u:=4973) (v:=5067) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42846781440=1828401353 :=
  positive_midpoint (a:=42846658560) (b:=42846781440) (c:=42846904320) (lo:=1828396324) (mid:=1828401353) (hi:=1828406314) (u:=5029) (v:=4961) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42847150080=1828416382 :=
  positive_midpoint (a:=42846904320) (b:=42847150080) (c:=42847395840) (lo:=1828406314) (mid:=1828416382) (hi:=1828426443) (u:=10068) (v:=10061) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42847027200=1828411373 :=
  positive_midpoint (a:=42846904320) (b:=42847027200) (c:=42847150080) (lo:=1828406314) (mid:=1828411373) (hi:=1828416382) (u:=5059) (v:=5009) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42847272960=1828421406 :=
  positive_midpoint (a:=42847150080) (b:=42847272960) (c:=42847395840) (lo:=1828416382) (mid:=1828421406) (hi:=1828426443) (u:=5024) (v:=5037) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank233423FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42840679795:ℕ).primeCounting=1828152344 := c262 h0 h1
theorem rank233419FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42841413938:ℕ).primeCounting=1828182276 := c269 h0 h1
theorem rank233417FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42841781018:ℕ).primeCounting=1828197220 := c273 h0 h1
theorem rank233407FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42843616515:ℕ).primeCounting=1828272266 := c289 h0 h1
end ConfirmedCensus42809548800To43312865280
