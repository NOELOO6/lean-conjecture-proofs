module
public import PrimeBatchCensus
import PositiveBatch45324165120To45325148160
import PositiveBatch45325148160To45326131200
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44822814720To45326131200
theorem delta4288 : Nat.count Nat.Prime 45324779520+5103 ≤ Nat.count Nat.Prime 45324902400 := PositiveBatch45324165120To45325148160.bound5
theorem delta4289 : Nat.count Nat.Prime 45324902400+5000 ≤ Nat.count Nat.Prime 45325025280 := PositiveBatch45324165120To45325148160.bound6
theorem delta4290 : Nat.count Nat.Prime 45325025280+4946 ≤ Nat.count Nat.Prime 45325148160 := PositiveBatch45324165120To45325148160.bound7
theorem delta4291 : Nat.count Nat.Prime 45325148160+5006 ≤ Nat.count Nat.Prime 45325271040 := PositiveBatch45325148160To45326131200.bound0
theorem delta4292 : Nat.count Nat.Prime 45325271040+4984 ≤ Nat.count Nat.Prime 45325393920 := PositiveBatch45325148160To45326131200.bound1
theorem delta4293 : Nat.count Nat.Prime 45325393920+5042 ≤ Nat.count Nat.Prime 45325516800 := PositiveBatch45325148160To45326131200.bound2
theorem delta4294 : Nat.count Nat.Prime 45325516800+5001 ≤ Nat.count Nat.Prime 45325639680 := PositiveBatch45325148160To45326131200.bound3
theorem delta4295 : Nat.count Nat.Prime 45325639680+4938 ≤ Nat.count Nat.Prime 45325762560 := PositiveBatch45325148160To45326131200.bound4
theorem delta4296 : Nat.count Nat.Prime 45325762560+5043 ≤ Nat.count Nat.Prime 45325885440 := PositiveBatch45325148160To45326131200.bound5
theorem delta4297 : Nat.count Nat.Prime 45325885440+4956 ≤ Nat.count Nat.Prime 45326008320 := PositiveBatch45325148160To45326131200.bound6
theorem delta4298 : Nat.count Nat.Prime 45326008320+5022 ≤ Nat.count Nat.Prime 45326131200 := PositiveBatch45325148160To45326131200.bound7
theorem b4288_4290 : Nat.count Nat.Prime 45324779520+10103 ≤ Nat.count Nat.Prime 45325025280 :=
  join_positive_delta (a:=45324779520) (b:=45324902400) (c:=45325025280) (u:=5103) (v:=5000) (w:=10103) delta4288 delta4289 (by decide)
theorem b4288_4291 : Nat.count Nat.Prime 45324779520+15049 ≤ Nat.count Nat.Prime 45325148160 :=
  join_positive_delta (a:=45324779520) (b:=45325025280) (c:=45325148160) (u:=10103) (v:=4946) (w:=15049) b4288_4290 delta4290 (by decide)
theorem b4291_4293 : Nat.count Nat.Prime 45325148160+9990 ≤ Nat.count Nat.Prime 45325393920 :=
  join_positive_delta (a:=45325148160) (b:=45325271040) (c:=45325393920) (u:=5006) (v:=4984) (w:=9990) delta4291 delta4292 (by decide)
theorem b4291_4294 : Nat.count Nat.Prime 45325148160+15032 ≤ Nat.count Nat.Prime 45325516800 :=
  join_positive_delta (a:=45325148160) (b:=45325393920) (c:=45325516800) (u:=9990) (v:=5042) (w:=15032) b4291_4293 delta4293 (by decide)
theorem b4288_4294 : Nat.count Nat.Prime 45324779520+30081 ≤ Nat.count Nat.Prime 45325516800 :=
  join_positive_delta (a:=45324779520) (b:=45325148160) (c:=45325516800) (u:=15049) (v:=15032) (w:=30081) b4288_4291 b4291_4294 (by decide)
theorem b4294_4296 : Nat.count Nat.Prime 45325516800+9939 ≤ Nat.count Nat.Prime 45325762560 :=
  join_positive_delta (a:=45325516800) (b:=45325639680) (c:=45325762560) (u:=5001) (v:=4938) (w:=9939) delta4294 delta4295 (by decide)
theorem b4294_4297 : Nat.count Nat.Prime 45325516800+14982 ≤ Nat.count Nat.Prime 45325885440 :=
  join_positive_delta (a:=45325516800) (b:=45325762560) (c:=45325885440) (u:=9939) (v:=5043) (w:=14982) b4294_4296 delta4296 (by decide)
theorem b4297_4299 : Nat.count Nat.Prime 45325885440+9978 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45325885440) (b:=45326008320) (c:=45326131200) (u:=4956) (v:=5022) (w:=9978) delta4297 delta4298 (by decide)
theorem b4294_4299 : Nat.count Nat.Prime 45325516800+24960 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45325516800) (b:=45325885440) (c:=45326131200) (u:=14982) (v:=9978) (w:=24960) b4294_4297 b4297_4299 (by decide)
theorem b4288_4299 : Nat.count Nat.Prime 45324779520+55041 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45324779520) (b:=45325516800) (c:=45326131200) (u:=30081) (v:=24960) (w:=55041) b4288_4294 b4294_4299 (by decide)
end ConfirmedCensus44822814720To45326131200
