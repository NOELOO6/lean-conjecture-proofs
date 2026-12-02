module
public import PrimeBatchCensus
import PositiveBatch33745920000To33746903040
import PositiveBatch33746903040To33747886080
import PositiveBatch33747886080To33748869120
import PositiveBatch33748869120To33749729280
import PositiveBatch33749729280To33749852160
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33246535680To33749852160
theorem delta4416 : Nat.count Nat.Prime 33746534400+5090 ≤ Nat.count Nat.Prime 33746657280 := PositiveBatch33745920000To33746903040.bound5
theorem delta4417 : Nat.count Nat.Prime 33746657280+5028 ≤ Nat.count Nat.Prime 33746780160 := PositiveBatch33745920000To33746903040.bound6
theorem delta4418 : Nat.count Nat.Prime 33746780160+5146 ≤ Nat.count Nat.Prime 33746903040 := PositiveBatch33745920000To33746903040.bound7
theorem delta4419 : Nat.count Nat.Prime 33746903040+5088 ≤ Nat.count Nat.Prime 33747025920 := PositiveBatch33746903040To33747886080.bound0
theorem delta4420 : Nat.count Nat.Prime 33747025920+5045 ≤ Nat.count Nat.Prime 33747148800 := PositiveBatch33746903040To33747886080.bound1
theorem delta4421 : Nat.count Nat.Prime 33747148800+5146 ≤ Nat.count Nat.Prime 33747271680 := PositiveBatch33746903040To33747886080.bound2
theorem delta4422 : Nat.count Nat.Prime 33747271680+5087 ≤ Nat.count Nat.Prime 33747394560 := PositiveBatch33746903040To33747886080.bound3
theorem delta4423 : Nat.count Nat.Prime 33747394560+5044 ≤ Nat.count Nat.Prime 33747517440 := PositiveBatch33746903040To33747886080.bound4
theorem delta4424 : Nat.count Nat.Prime 33747517440+5116 ≤ Nat.count Nat.Prime 33747640320 := PositiveBatch33746903040To33747886080.bound5
theorem delta4425 : Nat.count Nat.Prime 33747640320+5089 ≤ Nat.count Nat.Prime 33747763200 := PositiveBatch33746903040To33747886080.bound6
theorem delta4426 : Nat.count Nat.Prime 33747763200+5095 ≤ Nat.count Nat.Prime 33747886080 := PositiveBatch33746903040To33747886080.bound7
theorem delta4427 : Nat.count Nat.Prime 33747886080+5141 ≤ Nat.count Nat.Prime 33748008960 := PositiveBatch33747886080To33748869120.bound0
theorem delta4428 : Nat.count Nat.Prime 33748008960+5129 ≤ Nat.count Nat.Prime 33748131840 := PositiveBatch33747886080To33748869120.bound1
theorem delta4429 : Nat.count Nat.Prime 33748131840+5080 ≤ Nat.count Nat.Prime 33748254720 := PositiveBatch33747886080To33748869120.bound2
theorem delta4430 : Nat.count Nat.Prime 33748254720+5037 ≤ Nat.count Nat.Prime 33748377600 := PositiveBatch33747886080To33748869120.bound3
theorem delta4431 : Nat.count Nat.Prime 33748377600+4969 ≤ Nat.count Nat.Prime 33748500480 := PositiveBatch33747886080To33748869120.bound4
theorem delta4432 : Nat.count Nat.Prime 33748500480+5097 ≤ Nat.count Nat.Prime 33748623360 := PositiveBatch33747886080To33748869120.bound5
theorem delta4433 : Nat.count Nat.Prime 33748623360+5090 ≤ Nat.count Nat.Prime 33748746240 := PositiveBatch33747886080To33748869120.bound6
theorem delta4434 : Nat.count Nat.Prime 33748746240+5116 ≤ Nat.count Nat.Prime 33748869120 := PositiveBatch33747886080To33748869120.bound7
theorem delta4435 : Nat.count Nat.Prime 33748869120+5034 ≤ Nat.count Nat.Prime 33748992000 := PositiveBatch33748869120To33749729280.bound0
theorem delta4436 : Nat.count Nat.Prime 33748992000+5093 ≤ Nat.count Nat.Prime 33749114880 := PositiveBatch33748869120To33749729280.bound1
theorem delta4437 : Nat.count Nat.Prime 33749114880+5031 ≤ Nat.count Nat.Prime 33749237760 := PositiveBatch33748869120To33749729280.bound2
theorem delta4438 : Nat.count Nat.Prime 33749237760+5141 ≤ Nat.count Nat.Prime 33749360640 := PositiveBatch33748869120To33749729280.bound3
theorem delta4439 : Nat.count Nat.Prime 33749360640+5039 ≤ Nat.count Nat.Prime 33749483520 := PositiveBatch33748869120To33749729280.bound4
theorem delta4440 : Nat.count Nat.Prime 33749483520+5027 ≤ Nat.count Nat.Prime 33749606400 := PositiveBatch33748869120To33749729280.bound5
theorem delta4441 : Nat.count Nat.Prime 33749606400+3449 ≤ Nat.count Nat.Prime 33749692035 := PositiveBatch33748869120To33749729280.bound6
theorem delta4442 : Nat.count Nat.Prime 33749692035+1530 ≤ Nat.count Nat.Prime 33749729280 := PositiveBatch33748869120To33749729280.bound7
theorem delta4443 : Nat.count Nat.Prime 33749729280+4982 ≤ Nat.count Nat.Prime 33749852160 := PositiveBatch33749729280To33749852160.bound0
theorem b4416_4418 : Nat.count Nat.Prime 33746534400+10118 ≤ Nat.count Nat.Prime 33746780160 :=
  join_positive_delta (a:=33746534400) (b:=33746657280) (c:=33746780160) (u:=5090) (v:=5028) (w:=10118) delta4416 delta4417 (by decide)
theorem b4418_4420 : Nat.count Nat.Prime 33746780160+10234 ≤ Nat.count Nat.Prime 33747025920 :=
  join_positive_delta (a:=33746780160) (b:=33746903040) (c:=33747025920) (u:=5146) (v:=5088) (w:=10234) delta4418 delta4419 (by decide)
theorem b4416_4420 : Nat.count Nat.Prime 33746534400+20352 ≤ Nat.count Nat.Prime 33747025920 :=
  join_positive_delta (a:=33746534400) (b:=33746780160) (c:=33747025920) (u:=10118) (v:=10234) (w:=20352) b4416_4418 b4418_4420 (by decide)
theorem b4420_4422 : Nat.count Nat.Prime 33747025920+10191 ≤ Nat.count Nat.Prime 33747271680 :=
  join_positive_delta (a:=33747025920) (b:=33747148800) (c:=33747271680) (u:=5045) (v:=5146) (w:=10191) delta4420 delta4421 (by decide)
theorem b4420_4423 : Nat.count Nat.Prime 33747025920+15278 ≤ Nat.count Nat.Prime 33747394560 :=
  join_positive_delta (a:=33747025920) (b:=33747271680) (c:=33747394560) (u:=10191) (v:=5087) (w:=15278) b4420_4422 delta4422 (by decide)
theorem b4416_4423 : Nat.count Nat.Prime 33746534400+35630 ≤ Nat.count Nat.Prime 33747394560 :=
  join_positive_delta (a:=33746534400) (b:=33747025920) (c:=33747394560) (u:=20352) (v:=15278) (w:=35630) b4416_4420 b4420_4423 (by decide)
theorem b4423_4425 : Nat.count Nat.Prime 33747394560+10160 ≤ Nat.count Nat.Prime 33747640320 :=
  join_positive_delta (a:=33747394560) (b:=33747517440) (c:=33747640320) (u:=5044) (v:=5116) (w:=10160) delta4423 delta4424 (by decide)
theorem b4425_4427 : Nat.count Nat.Prime 33747640320+10184 ≤ Nat.count Nat.Prime 33747886080 :=
  join_positive_delta (a:=33747640320) (b:=33747763200) (c:=33747886080) (u:=5089) (v:=5095) (w:=10184) delta4425 delta4426 (by decide)
theorem b4423_4427 : Nat.count Nat.Prime 33747394560+20344 ≤ Nat.count Nat.Prime 33747886080 :=
  join_positive_delta (a:=33747394560) (b:=33747640320) (c:=33747886080) (u:=10160) (v:=10184) (w:=20344) b4423_4425 b4425_4427 (by decide)
theorem b4427_4429 : Nat.count Nat.Prime 33747886080+10270 ≤ Nat.count Nat.Prime 33748131840 :=
  join_positive_delta (a:=33747886080) (b:=33748008960) (c:=33748131840) (u:=5141) (v:=5129) (w:=10270) delta4427 delta4428 (by decide)
theorem b4427_4430 : Nat.count Nat.Prime 33747886080+15350 ≤ Nat.count Nat.Prime 33748254720 :=
  join_positive_delta (a:=33747886080) (b:=33748131840) (c:=33748254720) (u:=10270) (v:=5080) (w:=15350) b4427_4429 delta4429 (by decide)
theorem b4423_4430 : Nat.count Nat.Prime 33747394560+35694 ≤ Nat.count Nat.Prime 33748254720 :=
  join_positive_delta (a:=33747394560) (b:=33747886080) (c:=33748254720) (u:=20344) (v:=15350) (w:=35694) b4423_4427 b4427_4430 (by decide)
theorem b4416_4430 : Nat.count Nat.Prime 33746534400+71324 ≤ Nat.count Nat.Prime 33748254720 :=
  join_positive_delta (a:=33746534400) (b:=33747394560) (c:=33748254720) (u:=35630) (v:=35694) (w:=71324) b4416_4423 b4423_4430 (by decide)
theorem b4430_4432 : Nat.count Nat.Prime 33748254720+10006 ≤ Nat.count Nat.Prime 33748500480 :=
  join_positive_delta (a:=33748254720) (b:=33748377600) (c:=33748500480) (u:=5037) (v:=4969) (w:=10006) delta4430 delta4431 (by decide)
theorem b4432_4434 : Nat.count Nat.Prime 33748500480+10187 ≤ Nat.count Nat.Prime 33748746240 :=
  join_positive_delta (a:=33748500480) (b:=33748623360) (c:=33748746240) (u:=5097) (v:=5090) (w:=10187) delta4432 delta4433 (by decide)
theorem b4430_4434 : Nat.count Nat.Prime 33748254720+20193 ≤ Nat.count Nat.Prime 33748746240 :=
  join_positive_delta (a:=33748254720) (b:=33748500480) (c:=33748746240) (u:=10006) (v:=10187) (w:=20193) b4430_4432 b4432_4434 (by decide)
theorem b4434_4436 : Nat.count Nat.Prime 33748746240+10150 ≤ Nat.count Nat.Prime 33748992000 :=
  join_positive_delta (a:=33748746240) (b:=33748869120) (c:=33748992000) (u:=5116) (v:=5034) (w:=10150) delta4434 delta4435 (by decide)
theorem b4434_4437 : Nat.count Nat.Prime 33748746240+15243 ≤ Nat.count Nat.Prime 33749114880 :=
  join_positive_delta (a:=33748746240) (b:=33748992000) (c:=33749114880) (u:=10150) (v:=5093) (w:=15243) b4434_4436 delta4436 (by decide)
theorem b4430_4437 : Nat.count Nat.Prime 33748254720+35436 ≤ Nat.count Nat.Prime 33749114880 :=
  join_positive_delta (a:=33748254720) (b:=33748746240) (c:=33749114880) (u:=20193) (v:=15243) (w:=35436) b4430_4434 b4434_4437 (by decide)
theorem b4437_4439 : Nat.count Nat.Prime 33749114880+10172 ≤ Nat.count Nat.Prime 33749360640 :=
  join_positive_delta (a:=33749114880) (b:=33749237760) (c:=33749360640) (u:=5031) (v:=5141) (w:=10172) delta4437 delta4438 (by decide)
theorem b4439_4441 : Nat.count Nat.Prime 33749360640+10066 ≤ Nat.count Nat.Prime 33749606400 :=
  join_positive_delta (a:=33749360640) (b:=33749483520) (c:=33749606400) (u:=5039) (v:=5027) (w:=10066) delta4439 delta4440 (by decide)
theorem b4437_4441 : Nat.count Nat.Prime 33749114880+20238 ≤ Nat.count Nat.Prime 33749606400 :=
  join_positive_delta (a:=33749114880) (b:=33749360640) (c:=33749606400) (u:=10172) (v:=10066) (w:=20238) b4437_4439 b4439_4441 (by decide)
theorem b4441_4443 : Nat.count Nat.Prime 33749606400+4979 ≤ Nat.count Nat.Prime 33749729280 :=
  join_positive_delta (a:=33749606400) (b:=33749692035) (c:=33749729280) (u:=3449) (v:=1530) (w:=4979) delta4441 delta4442 (by decide)
theorem b4441_4444 : Nat.count Nat.Prime 33749606400+9961 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33749606400) (b:=33749729280) (c:=33749852160) (u:=4979) (v:=4982) (w:=9961) b4441_4443 delta4443 (by decide)
theorem b4437_4444 : Nat.count Nat.Prime 33749114880+30199 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33749114880) (b:=33749606400) (c:=33749852160) (u:=20238) (v:=9961) (w:=30199) b4437_4441 b4441_4444 (by decide)
theorem b4430_4444 : Nat.count Nat.Prime 33748254720+65635 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33748254720) (b:=33749114880) (c:=33749852160) (u:=35436) (v:=30199) (w:=65635) b4430_4437 b4437_4444 (by decide)
theorem b4416_4444 : Nat.count Nat.Prime 33746534400+136959 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33746534400) (b:=33748254720) (c:=33749852160) (u:=71324) (v:=65635) (w:=136959) b4416_4430 b4430_4444 (by decide)
end ConfirmedCensus33246535680To33749852160
