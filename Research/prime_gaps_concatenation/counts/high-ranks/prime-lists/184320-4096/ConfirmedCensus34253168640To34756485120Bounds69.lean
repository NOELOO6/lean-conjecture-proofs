module
public import PrimeBatchCensus
import PositiveBatch34754396160To34755256320
import PositiveBatch34755256320To34756239360
import PositiveBatch34756239360To34756485120
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34253168640To34756485120
theorem delta4416 : Nat.count Nat.Prime 34754519040+5054 ≤ Nat.count Nat.Prime 34754641920 := PositiveBatch34754396160To34755256320.bound1
theorem delta4417 : Nat.count Nat.Prime 34754641920+1751 ≤ Nat.count Nat.Prime 34754684063 := PositiveBatch34754396160To34755256320.bound2
theorem delta4418 : Nat.count Nat.Prime 34754684063+3337 ≤ Nat.count Nat.Prime 34754764800 := PositiveBatch34754396160To34755256320.bound3
theorem delta4419 : Nat.count Nat.Prime 34754764800+5074 ≤ Nat.count Nat.Prime 34754887680 := PositiveBatch34754396160To34755256320.bound4
theorem delta4420 : Nat.count Nat.Prime 34754887680+5162 ≤ Nat.count Nat.Prime 34755010560 := PositiveBatch34754396160To34755256320.bound5
theorem delta4421 : Nat.count Nat.Prime 34755010560+5083 ≤ Nat.count Nat.Prime 34755133440 := PositiveBatch34754396160To34755256320.bound6
theorem delta4422 : Nat.count Nat.Prime 34755133440+5097 ≤ Nat.count Nat.Prime 34755256320 := PositiveBatch34754396160To34755256320.bound7
theorem delta4423 : Nat.count Nat.Prime 34755256320+5072 ≤ Nat.count Nat.Prime 34755379200 := PositiveBatch34755256320To34756239360.bound0
theorem delta4424 : Nat.count Nat.Prime 34755379200+5067 ≤ Nat.count Nat.Prime 34755502080 := PositiveBatch34755256320To34756239360.bound1
theorem delta4425 : Nat.count Nat.Prime 34755502080+5077 ≤ Nat.count Nat.Prime 34755624960 := PositiveBatch34755256320To34756239360.bound2
theorem delta4426 : Nat.count Nat.Prime 34755624960+5038 ≤ Nat.count Nat.Prime 34755747840 := PositiveBatch34755256320To34756239360.bound3
theorem delta4427 : Nat.count Nat.Prime 34755747840+5117 ≤ Nat.count Nat.Prime 34755870720 := PositiveBatch34755256320To34756239360.bound4
theorem delta4428 : Nat.count Nat.Prime 34755870720+5050 ≤ Nat.count Nat.Prime 34755993600 := PositiveBatch34755256320To34756239360.bound5
theorem delta4429 : Nat.count Nat.Prime 34755993600+5050 ≤ Nat.count Nat.Prime 34756116480 := PositiveBatch34755256320To34756239360.bound6
theorem delta4430 : Nat.count Nat.Prime 34756116480+4980 ≤ Nat.count Nat.Prime 34756239360 := PositiveBatch34755256320To34756239360.bound7
theorem delta4431 : Nat.count Nat.Prime 34756239360+5072 ≤ Nat.count Nat.Prime 34756362240 := PositiveBatch34756239360To34756485120.bound0
theorem delta4432 : Nat.count Nat.Prime 34756362240+5039 ≤ Nat.count Nat.Prime 34756485120 := PositiveBatch34756239360To34756485120.bound1
theorem b4416_4418 : Nat.count Nat.Prime 34754519040+6805 ≤ Nat.count Nat.Prime 34754684063 :=
  join_positive_delta (a:=34754519040) (b:=34754641920) (c:=34754684063) (u:=5054) (v:=1751) (w:=6805) delta4416 delta4417 (by decide)
theorem b4416_4419 : Nat.count Nat.Prime 34754519040+10142 ≤ Nat.count Nat.Prime 34754764800 :=
  join_positive_delta (a:=34754519040) (b:=34754684063) (c:=34754764800) (u:=6805) (v:=3337) (w:=10142) b4416_4418 delta4418 (by decide)
theorem b4419_4421 : Nat.count Nat.Prime 34754764800+10236 ≤ Nat.count Nat.Prime 34755010560 :=
  join_positive_delta (a:=34754764800) (b:=34754887680) (c:=34755010560) (u:=5074) (v:=5162) (w:=10236) delta4419 delta4420 (by decide)
theorem b4416_4421 : Nat.count Nat.Prime 34754519040+20378 ≤ Nat.count Nat.Prime 34755010560 :=
  join_positive_delta (a:=34754519040) (b:=34754764800) (c:=34755010560) (u:=10142) (v:=10236) (w:=20378) b4416_4419 b4419_4421 (by decide)
theorem b4421_4423 : Nat.count Nat.Prime 34755010560+10180 ≤ Nat.count Nat.Prime 34755256320 :=
  join_positive_delta (a:=34755010560) (b:=34755133440) (c:=34755256320) (u:=5083) (v:=5097) (w:=10180) delta4421 delta4422 (by decide)
theorem b4423_4425 : Nat.count Nat.Prime 34755256320+10139 ≤ Nat.count Nat.Prime 34755502080 :=
  join_positive_delta (a:=34755256320) (b:=34755379200) (c:=34755502080) (u:=5072) (v:=5067) (w:=10139) delta4423 delta4424 (by decide)
theorem b4421_4425 : Nat.count Nat.Prime 34755010560+20319 ≤ Nat.count Nat.Prime 34755502080 :=
  join_positive_delta (a:=34755010560) (b:=34755256320) (c:=34755502080) (u:=10180) (v:=10139) (w:=20319) b4421_4423 b4423_4425 (by decide)
theorem b4416_4425 : Nat.count Nat.Prime 34754519040+40697 ≤ Nat.count Nat.Prime 34755502080 :=
  join_positive_delta (a:=34754519040) (b:=34755010560) (c:=34755502080) (u:=20378) (v:=20319) (w:=40697) b4416_4421 b4421_4425 (by decide)
theorem b4425_4427 : Nat.count Nat.Prime 34755502080+10115 ≤ Nat.count Nat.Prime 34755747840 :=
  join_positive_delta (a:=34755502080) (b:=34755624960) (c:=34755747840) (u:=5077) (v:=5038) (w:=10115) delta4425 delta4426 (by decide)
theorem b4427_4429 : Nat.count Nat.Prime 34755747840+10167 ≤ Nat.count Nat.Prime 34755993600 :=
  join_positive_delta (a:=34755747840) (b:=34755870720) (c:=34755993600) (u:=5117) (v:=5050) (w:=10167) delta4427 delta4428 (by decide)
theorem b4425_4429 : Nat.count Nat.Prime 34755502080+20282 ≤ Nat.count Nat.Prime 34755993600 :=
  join_positive_delta (a:=34755502080) (b:=34755747840) (c:=34755993600) (u:=10115) (v:=10167) (w:=20282) b4425_4427 b4427_4429 (by decide)
theorem b4429_4431 : Nat.count Nat.Prime 34755993600+10030 ≤ Nat.count Nat.Prime 34756239360 :=
  join_positive_delta (a:=34755993600) (b:=34756116480) (c:=34756239360) (u:=5050) (v:=4980) (w:=10030) delta4429 delta4430 (by decide)
theorem b4431_4433 : Nat.count Nat.Prime 34756239360+10111 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34756239360) (b:=34756362240) (c:=34756485120) (u:=5072) (v:=5039) (w:=10111) delta4431 delta4432 (by decide)
theorem b4429_4433 : Nat.count Nat.Prime 34755993600+20141 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34755993600) (b:=34756239360) (c:=34756485120) (u:=10030) (v:=10111) (w:=20141) b4429_4431 b4431_4433 (by decide)
theorem b4425_4433 : Nat.count Nat.Prime 34755502080+40423 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34755502080) (b:=34755993600) (c:=34756485120) (u:=20282) (v:=20141) (w:=40423) b4425_4429 b4429_4433 (by decide)
theorem b4416_4433 : Nat.count Nat.Prime 34754519040+81120 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34754519040) (b:=34755502080) (c:=34756485120) (u:=40697) (v:=40423) (w:=81120) b4416_4425 b4425_4433 (by decide)
end ConfirmedCensus34253168640To34756485120
