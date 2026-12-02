module
public import PrimeBatchCensus
import PositiveBatch38780583338To38781419520
import PositiveBatch38781419520To38782402560
import PositiveBatch38782402560To38783016960
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem delta4352 : Nat.count Nat.Prime 38781296640+4980 ≤ Nat.count Nat.Prime 38781419520 := PositiveBatch38780583338To38781419520.bound7
theorem delta4353 : Nat.count Nat.Prime 38781419520+5027 ≤ Nat.count Nat.Prime 38781542400 := PositiveBatch38781419520To38782402560.bound0
theorem delta4354 : Nat.count Nat.Prime 38781542400+5108 ≤ Nat.count Nat.Prime 38781665280 := PositiveBatch38781419520To38782402560.bound1
theorem delta4355 : Nat.count Nat.Prime 38781665280+5071 ≤ Nat.count Nat.Prime 38781788160 := PositiveBatch38781419520To38782402560.bound2
theorem delta4356 : Nat.count Nat.Prime 38781788160+5065 ≤ Nat.count Nat.Prime 38781911040 := PositiveBatch38781419520To38782402560.bound3
theorem delta4357 : Nat.count Nat.Prime 38781911040+4993 ≤ Nat.count Nat.Prime 38782033920 := PositiveBatch38781419520To38782402560.bound4
theorem delta4358 : Nat.count Nat.Prime 38782033920+5002 ≤ Nat.count Nat.Prime 38782156800 := PositiveBatch38781419520To38782402560.bound5
theorem delta4359 : Nat.count Nat.Prime 38782156800+4996 ≤ Nat.count Nat.Prime 38782279680 := PositiveBatch38781419520To38782402560.bound6
theorem delta4360 : Nat.count Nat.Prime 38782279680+5049 ≤ Nat.count Nat.Prime 38782402560 := PositiveBatch38781419520To38782402560.bound7
theorem delta4361 : Nat.count Nat.Prime 38782402560+5077 ≤ Nat.count Nat.Prime 38782525440 := PositiveBatch38782402560To38783016960.bound0
theorem delta4362 : Nat.count Nat.Prime 38782525440+5120 ≤ Nat.count Nat.Prime 38782648320 := PositiveBatch38782402560To38783016960.bound1
theorem delta4363 : Nat.count Nat.Prime 38782648320+5006 ≤ Nat.count Nat.Prime 38782771200 := PositiveBatch38782402560To38783016960.bound2
theorem delta4364 : Nat.count Nat.Prime 38782771200+5095 ≤ Nat.count Nat.Prime 38782894080 := PositiveBatch38782402560To38783016960.bound3
theorem delta4365 : Nat.count Nat.Prime 38782894080+5097 ≤ Nat.count Nat.Prime 38783016960 := PositiveBatch38782402560To38783016960.bound4
theorem b4352_4354 : Nat.count Nat.Prime 38781296640+10007 ≤ Nat.count Nat.Prime 38781542400 :=
  join_positive_delta (a:=38781296640) (b:=38781419520) (c:=38781542400) (u:=4980) (v:=5027) (w:=10007) delta4352 delta4353 (by decide)
theorem b4354_4356 : Nat.count Nat.Prime 38781542400+10179 ≤ Nat.count Nat.Prime 38781788160 :=
  join_positive_delta (a:=38781542400) (b:=38781665280) (c:=38781788160) (u:=5108) (v:=5071) (w:=10179) delta4354 delta4355 (by decide)
theorem b4352_4356 : Nat.count Nat.Prime 38781296640+20186 ≤ Nat.count Nat.Prime 38781788160 :=
  join_positive_delta (a:=38781296640) (b:=38781542400) (c:=38781788160) (u:=10007) (v:=10179) (w:=20186) b4352_4354 b4354_4356 (by decide)
theorem b4356_4358 : Nat.count Nat.Prime 38781788160+10058 ≤ Nat.count Nat.Prime 38782033920 :=
  join_positive_delta (a:=38781788160) (b:=38781911040) (c:=38782033920) (u:=5065) (v:=4993) (w:=10058) delta4356 delta4357 (by decide)
theorem b4356_4359 : Nat.count Nat.Prime 38781788160+15060 ≤ Nat.count Nat.Prime 38782156800 :=
  join_positive_delta (a:=38781788160) (b:=38782033920) (c:=38782156800) (u:=10058) (v:=5002) (w:=15060) b4356_4358 delta4358 (by decide)
theorem b4352_4359 : Nat.count Nat.Prime 38781296640+35246 ≤ Nat.count Nat.Prime 38782156800 :=
  join_positive_delta (a:=38781296640) (b:=38781788160) (c:=38782156800) (u:=20186) (v:=15060) (w:=35246) b4352_4356 b4356_4359 (by decide)
theorem b4359_4361 : Nat.count Nat.Prime 38782156800+10045 ≤ Nat.count Nat.Prime 38782402560 :=
  join_positive_delta (a:=38782156800) (b:=38782279680) (c:=38782402560) (u:=4996) (v:=5049) (w:=10045) delta4359 delta4360 (by decide)
theorem b4361_4363 : Nat.count Nat.Prime 38782402560+10197 ≤ Nat.count Nat.Prime 38782648320 :=
  join_positive_delta (a:=38782402560) (b:=38782525440) (c:=38782648320) (u:=5077) (v:=5120) (w:=10197) delta4361 delta4362 (by decide)
theorem b4359_4363 : Nat.count Nat.Prime 38782156800+20242 ≤ Nat.count Nat.Prime 38782648320 :=
  join_positive_delta (a:=38782156800) (b:=38782402560) (c:=38782648320) (u:=10045) (v:=10197) (w:=20242) b4359_4361 b4361_4363 (by decide)
theorem b4363_4365 : Nat.count Nat.Prime 38782648320+10101 ≤ Nat.count Nat.Prime 38782894080 :=
  join_positive_delta (a:=38782648320) (b:=38782771200) (c:=38782894080) (u:=5006) (v:=5095) (w:=10101) delta4363 delta4364 (by decide)
theorem b4363_4366 : Nat.count Nat.Prime 38782648320+15198 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38782648320) (b:=38782894080) (c:=38783016960) (u:=10101) (v:=5097) (w:=15198) b4363_4365 delta4365 (by decide)
theorem b4359_4366 : Nat.count Nat.Prime 38782156800+35440 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38782156800) (b:=38782648320) (c:=38783016960) (u:=20242) (v:=15198) (w:=35440) b4359_4363 b4363_4366 (by decide)
theorem b4352_4366 : Nat.count Nat.Prime 38781296640+70686 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38781296640) (b:=38782156800) (c:=38783016960) (u:=35246) (v:=35440) (w:=70686) b4352_4359 b4359_4366 (by decide)
end ConfirmedCensus38279700480To38783016960
