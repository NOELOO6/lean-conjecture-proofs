module
public import PrimeBatchCensus
import PositiveBatch43310776320To43311759360
import PositiveBatch43311759360To43312742400
import PositiveBatch43312742400To43312865280
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem delta4288 : Nat.count Nat.Prime 43311390720+4975 ≤ Nat.count Nat.Prime 43311513600 := PositiveBatch43310776320To43311759360.bound5
theorem delta4289 : Nat.count Nat.Prime 43311513600+5045 ≤ Nat.count Nat.Prime 43311636480 := PositiveBatch43310776320To43311759360.bound6
theorem delta4290 : Nat.count Nat.Prime 43311636480+5053 ≤ Nat.count Nat.Prime 43311759360 := PositiveBatch43310776320To43311759360.bound7
theorem delta4291 : Nat.count Nat.Prime 43311759360+5043 ≤ Nat.count Nat.Prime 43311882240 := PositiveBatch43311759360To43312742400.bound0
theorem delta4292 : Nat.count Nat.Prime 43311882240+5025 ≤ Nat.count Nat.Prime 43312005120 := PositiveBatch43311759360To43312742400.bound1
theorem delta4293 : Nat.count Nat.Prime 43312005120+5029 ≤ Nat.count Nat.Prime 43312128000 := PositiveBatch43311759360To43312742400.bound2
theorem delta4294 : Nat.count Nat.Prime 43312128000+4994 ≤ Nat.count Nat.Prime 43312250880 := PositiveBatch43311759360To43312742400.bound3
theorem delta4295 : Nat.count Nat.Prime 43312250880+4980 ≤ Nat.count Nat.Prime 43312373760 := PositiveBatch43311759360To43312742400.bound4
theorem delta4296 : Nat.count Nat.Prime 43312373760+5116 ≤ Nat.count Nat.Prime 43312496640 := PositiveBatch43311759360To43312742400.bound5
theorem delta4297 : Nat.count Nat.Prime 43312496640+4923 ≤ Nat.count Nat.Prime 43312619520 := PositiveBatch43311759360To43312742400.bound6
theorem delta4298 : Nat.count Nat.Prime 43312619520+4978 ≤ Nat.count Nat.Prime 43312742400 := PositiveBatch43311759360To43312742400.bound7
theorem delta4299 : Nat.count Nat.Prime 43312742400+4976 ≤ Nat.count Nat.Prime 43312865280 := PositiveBatch43312742400To43312865280.bound0
theorem b4288_4290 : Nat.count Nat.Prime 43311390720+10020 ≤ Nat.count Nat.Prime 43311636480 :=
  join_positive_delta (a:=43311390720) (b:=43311513600) (c:=43311636480) (u:=4975) (v:=5045) (w:=10020) delta4288 delta4289 (by decide)
theorem b4288_4291 : Nat.count Nat.Prime 43311390720+15073 ≤ Nat.count Nat.Prime 43311759360 :=
  join_positive_delta (a:=43311390720) (b:=43311636480) (c:=43311759360) (u:=10020) (v:=5053) (w:=15073) b4288_4290 delta4290 (by decide)
theorem b4291_4293 : Nat.count Nat.Prime 43311759360+10068 ≤ Nat.count Nat.Prime 43312005120 :=
  join_positive_delta (a:=43311759360) (b:=43311882240) (c:=43312005120) (u:=5043) (v:=5025) (w:=10068) delta4291 delta4292 (by decide)
theorem b4291_4294 : Nat.count Nat.Prime 43311759360+15097 ≤ Nat.count Nat.Prime 43312128000 :=
  join_positive_delta (a:=43311759360) (b:=43312005120) (c:=43312128000) (u:=10068) (v:=5029) (w:=15097) b4291_4293 delta4293 (by decide)
theorem b4288_4294 : Nat.count Nat.Prime 43311390720+30170 ≤ Nat.count Nat.Prime 43312128000 :=
  join_positive_delta (a:=43311390720) (b:=43311759360) (c:=43312128000) (u:=15073) (v:=15097) (w:=30170) b4288_4291 b4291_4294 (by decide)
theorem b4294_4296 : Nat.count Nat.Prime 43312128000+9974 ≤ Nat.count Nat.Prime 43312373760 :=
  join_positive_delta (a:=43312128000) (b:=43312250880) (c:=43312373760) (u:=4994) (v:=4980) (w:=9974) delta4294 delta4295 (by decide)
theorem b4294_4297 : Nat.count Nat.Prime 43312128000+15090 ≤ Nat.count Nat.Prime 43312496640 :=
  join_positive_delta (a:=43312128000) (b:=43312373760) (c:=43312496640) (u:=9974) (v:=5116) (w:=15090) b4294_4296 delta4296 (by decide)
theorem b4297_4299 : Nat.count Nat.Prime 43312496640+9901 ≤ Nat.count Nat.Prime 43312742400 :=
  join_positive_delta (a:=43312496640) (b:=43312619520) (c:=43312742400) (u:=4923) (v:=4978) (w:=9901) delta4297 delta4298 (by decide)
theorem b4297_4300 : Nat.count Nat.Prime 43312496640+14877 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43312496640) (b:=43312742400) (c:=43312865280) (u:=9901) (v:=4976) (w:=14877) b4297_4299 delta4299 (by decide)
theorem b4294_4300 : Nat.count Nat.Prime 43312128000+29967 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43312128000) (b:=43312496640) (c:=43312865280) (u:=15090) (v:=14877) (w:=29967) b4294_4297 b4297_4300 (by decide)
theorem b4288_4300 : Nat.count Nat.Prime 43311390720+60137 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43311390720) (b:=43312128000) (c:=43312865280) (u:=30170) (v:=29967) (w:=60137) b4288_4294 b4294_4300 (by decide)
end ConfirmedCensus42809548800To43312865280
