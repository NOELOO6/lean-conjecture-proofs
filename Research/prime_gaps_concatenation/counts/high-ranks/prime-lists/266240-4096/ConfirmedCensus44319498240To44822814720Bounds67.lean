module
public import PrimeBatchCensus
import PositiveBatch44820848640To44821831680
import PositiveBatch44821831680To44822691840
import PositiveBatch44822691840To44822814720
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44319498240To44822814720
theorem delta4288 : Nat.count Nat.Prime 44820971520+5116 ≤ Nat.count Nat.Prime 44821094400 := PositiveBatch44820848640To44821831680.bound1
theorem delta4289 : Nat.count Nat.Prime 44821094400+5000 ≤ Nat.count Nat.Prime 44821217280 := PositiveBatch44820848640To44821831680.bound2
theorem delta4290 : Nat.count Nat.Prime 44821217280+4927 ≤ Nat.count Nat.Prime 44821340160 := PositiveBatch44820848640To44821831680.bound3
theorem delta4291 : Nat.count Nat.Prime 44821340160+5066 ≤ Nat.count Nat.Prime 44821463040 := PositiveBatch44820848640To44821831680.bound4
theorem delta4292 : Nat.count Nat.Prime 44821463040+4987 ≤ Nat.count Nat.Prime 44821585920 := PositiveBatch44820848640To44821831680.bound5
theorem delta4293 : Nat.count Nat.Prime 44821585920+5015 ≤ Nat.count Nat.Prime 44821708800 := PositiveBatch44820848640To44821831680.bound6
theorem delta4294 : Nat.count Nat.Prime 44821708800+5083 ≤ Nat.count Nat.Prime 44821831680 := PositiveBatch44820848640To44821831680.bound7
theorem delta4295 : Nat.count Nat.Prime 44821831680+4913 ≤ Nat.count Nat.Prime 44821954560 := PositiveBatch44821831680To44822691840.bound0
theorem delta4296 : Nat.count Nat.Prime 44821954560+5018 ≤ Nat.count Nat.Prime 44822077440 := PositiveBatch44821831680To44822691840.bound1
theorem delta4297 : Nat.count Nat.Prime 44822077440+5076 ≤ Nat.count Nat.Prime 44822200320 := PositiveBatch44821831680To44822691840.bound2
theorem delta4298 : Nat.count Nat.Prime 44822200320+4997 ≤ Nat.count Nat.Prime 44822323200 := PositiveBatch44821831680To44822691840.bound3
theorem delta4299 : Nat.count Nat.Prime 44822323200+951 ≤ Nat.count Nat.Prime 44822346630 := PositiveBatch44821831680To44822691840.bound4
theorem delta4300 : Nat.count Nat.Prime 44822346630+4095 ≤ Nat.count Nat.Prime 44822446080 := PositiveBatch44821831680To44822691840.bound5
theorem delta4301 : Nat.count Nat.Prime 44822446080+5008 ≤ Nat.count Nat.Prime 44822568960 := PositiveBatch44821831680To44822691840.bound6
theorem delta4302 : Nat.count Nat.Prime 44822568960+4997 ≤ Nat.count Nat.Prime 44822691840 := PositiveBatch44821831680To44822691840.bound7
theorem delta4303 : Nat.count Nat.Prime 44822691840+4987 ≤ Nat.count Nat.Prime 44822814720 := PositiveBatch44822691840To44822814720.bound0
theorem b4288_4290 : Nat.count Nat.Prime 44820971520+10116 ≤ Nat.count Nat.Prime 44821217280 :=
  join_positive_delta (a:=44820971520) (b:=44821094400) (c:=44821217280) (u:=5116) (v:=5000) (w:=10116) delta4288 delta4289 (by decide)
theorem b4290_4292 : Nat.count Nat.Prime 44821217280+9993 ≤ Nat.count Nat.Prime 44821463040 :=
  join_positive_delta (a:=44821217280) (b:=44821340160) (c:=44821463040) (u:=4927) (v:=5066) (w:=9993) delta4290 delta4291 (by decide)
theorem b4288_4292 : Nat.count Nat.Prime 44820971520+20109 ≤ Nat.count Nat.Prime 44821463040 :=
  join_positive_delta (a:=44820971520) (b:=44821217280) (c:=44821463040) (u:=10116) (v:=9993) (w:=20109) b4288_4290 b4290_4292 (by decide)
theorem b4292_4294 : Nat.count Nat.Prime 44821463040+10002 ≤ Nat.count Nat.Prime 44821708800 :=
  join_positive_delta (a:=44821463040) (b:=44821585920) (c:=44821708800) (u:=4987) (v:=5015) (w:=10002) delta4292 delta4293 (by decide)
theorem b4294_4296 : Nat.count Nat.Prime 44821708800+9996 ≤ Nat.count Nat.Prime 44821954560 :=
  join_positive_delta (a:=44821708800) (b:=44821831680) (c:=44821954560) (u:=5083) (v:=4913) (w:=9996) delta4294 delta4295 (by decide)
theorem b4292_4296 : Nat.count Nat.Prime 44821463040+19998 ≤ Nat.count Nat.Prime 44821954560 :=
  join_positive_delta (a:=44821463040) (b:=44821708800) (c:=44821954560) (u:=10002) (v:=9996) (w:=19998) b4292_4294 b4294_4296 (by decide)
theorem b4288_4296 : Nat.count Nat.Prime 44820971520+40107 ≤ Nat.count Nat.Prime 44821954560 :=
  join_positive_delta (a:=44820971520) (b:=44821463040) (c:=44821954560) (u:=20109) (v:=19998) (w:=40107) b4288_4292 b4292_4296 (by decide)
theorem b4296_4298 : Nat.count Nat.Prime 44821954560+10094 ≤ Nat.count Nat.Prime 44822200320 :=
  join_positive_delta (a:=44821954560) (b:=44822077440) (c:=44822200320) (u:=5018) (v:=5076) (w:=10094) delta4296 delta4297 (by decide)
theorem b4298_4300 : Nat.count Nat.Prime 44822200320+5948 ≤ Nat.count Nat.Prime 44822346630 :=
  join_positive_delta (a:=44822200320) (b:=44822323200) (c:=44822346630) (u:=4997) (v:=951) (w:=5948) delta4298 delta4299 (by decide)
theorem b4296_4300 : Nat.count Nat.Prime 44821954560+16042 ≤ Nat.count Nat.Prime 44822346630 :=
  join_positive_delta (a:=44821954560) (b:=44822200320) (c:=44822346630) (u:=10094) (v:=5948) (w:=16042) b4296_4298 b4298_4300 (by decide)
theorem b4300_4302 : Nat.count Nat.Prime 44822346630+9103 ≤ Nat.count Nat.Prime 44822568960 :=
  join_positive_delta (a:=44822346630) (b:=44822446080) (c:=44822568960) (u:=4095) (v:=5008) (w:=9103) delta4300 delta4301 (by decide)
theorem b4302_4304 : Nat.count Nat.Prime 44822568960+9984 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44822568960) (b:=44822691840) (c:=44822814720) (u:=4997) (v:=4987) (w:=9984) delta4302 delta4303 (by decide)
theorem b4300_4304 : Nat.count Nat.Prime 44822346630+19087 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44822346630) (b:=44822568960) (c:=44822814720) (u:=9103) (v:=9984) (w:=19087) b4300_4302 b4302_4304 (by decide)
theorem b4296_4304 : Nat.count Nat.Prime 44821954560+35129 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44821954560) (b:=44822346630) (c:=44822814720) (u:=16042) (v:=19087) (w:=35129) b4296_4300 b4300_4304 (by decide)
theorem b4288_4304 : Nat.count Nat.Prime 44820971520+75236 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44820971520) (b:=44821954560) (c:=44822814720) (u:=40107) (v:=35129) (w:=75236) b4288_4296 b4296_4304 (by decide)
end ConfirmedCensus44319498240To44822814720
