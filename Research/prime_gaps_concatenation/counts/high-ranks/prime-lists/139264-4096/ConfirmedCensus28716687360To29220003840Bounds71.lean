module
public import PrimeBatchCensus
import PositiveBatch29217054720To29217914880
import PositiveBatch29217914880To29218897920
import PositiveBatch29218897920To29219635200
import PositiveBatch29219635200To29220003840
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem delta4544 : Nat.count Nat.Prime 29217423360+5086 ≤ Nat.count Nat.Prime 29217546240 := PositiveBatch29217054720To29217914880.bound3
theorem delta4545 : Nat.count Nat.Prime 29217546240+5097 ≤ Nat.count Nat.Prime 29217669120 := PositiveBatch29217054720To29217914880.bound4
theorem delta4546 : Nat.count Nat.Prime 29217669120+5208 ≤ Nat.count Nat.Prime 29217792000 := PositiveBatch29217054720To29217914880.bound5
theorem delta4547 : Nat.count Nat.Prime 29217792000+753 ≤ Nat.count Nat.Prime 29217810009 := PositiveBatch29217054720To29217914880.bound6
theorem delta4548 : Nat.count Nat.Prime 29217810009+4390 ≤ Nat.count Nat.Prime 29217914880 := PositiveBatch29217054720To29217914880.bound7
theorem delta4549 : Nat.count Nat.Prime 29217914880+5074 ≤ Nat.count Nat.Prime 29218037760 := PositiveBatch29217914880To29218897920.bound0
theorem delta4550 : Nat.count Nat.Prime 29218037760+5158 ≤ Nat.count Nat.Prime 29218160640 := PositiveBatch29217914880To29218897920.bound1
theorem delta4551 : Nat.count Nat.Prime 29218160640+5105 ≤ Nat.count Nat.Prime 29218283520 := PositiveBatch29217914880To29218897920.bound2
theorem delta4552 : Nat.count Nat.Prime 29218283520+5155 ≤ Nat.count Nat.Prime 29218406400 := PositiveBatch29217914880To29218897920.bound3
theorem delta4553 : Nat.count Nat.Prime 29218406400+5121 ≤ Nat.count Nat.Prime 29218529280 := PositiveBatch29217914880To29218897920.bound4
theorem delta4554 : Nat.count Nat.Prime 29218529280+5084 ≤ Nat.count Nat.Prime 29218652160 := PositiveBatch29217914880To29218897920.bound5
theorem delta4555 : Nat.count Nat.Prime 29218652160+5128 ≤ Nat.count Nat.Prime 29218775040 := PositiveBatch29217914880To29218897920.bound6
theorem delta4556 : Nat.count Nat.Prime 29218775040+5174 ≤ Nat.count Nat.Prime 29218897920 := PositiveBatch29217914880To29218897920.bound7
theorem delta4557 : Nat.count Nat.Prime 29218897920+5083 ≤ Nat.count Nat.Prime 29219020800 := PositiveBatch29218897920To29219635200.bound0
theorem delta4558 : Nat.count Nat.Prime 29219020800+5128 ≤ Nat.count Nat.Prime 29219143680 := PositiveBatch29218897920To29219635200.bound1
theorem delta4559 : Nat.count Nat.Prime 29219143680+1299 ≤ Nat.count Nat.Prime 29219175961 := PositiveBatch29218897920To29219635200.bound2
theorem delta4560 : Nat.count Nat.Prime 29219175961+3735 ≤ Nat.count Nat.Prime 29219266560 := PositiveBatch29218897920To29219635200.bound3
theorem delta4561 : Nat.count Nat.Prime 29219266560+3353 ≤ Nat.count Nat.Prime 29219346714 := PositiveBatch29218897920To29219635200.bound4
theorem delta4562 : Nat.count Nat.Prime 29219346714+1743 ≤ Nat.count Nat.Prime 29219389440 := PositiveBatch29218897920To29219635200.bound5
theorem delta4563 : Nat.count Nat.Prime 29219389440+5051 ≤ Nat.count Nat.Prime 29219512320 := PositiveBatch29218897920To29219635200.bound6
theorem delta4564 : Nat.count Nat.Prime 29219512320+5128 ≤ Nat.count Nat.Prime 29219635200 := PositiveBatch29218897920To29219635200.bound7
theorem delta4565 : Nat.count Nat.Prime 29219635200+5065 ≤ Nat.count Nat.Prime 29219758080 := PositiveBatch29219635200To29220003840.bound0
theorem delta4566 : Nat.count Nat.Prime 29219758080+4213 ≤ Nat.count Nat.Prime 29219858985 := PositiveBatch29219635200To29220003840.bound1
theorem delta4567 : Nat.count Nat.Prime 29219858985+936 ≤ Nat.count Nat.Prime 29219880960 := PositiveBatch29219635200To29220003840.bound2
theorem delta4568 : Nat.count Nat.Prime 29219880960+5025 ≤ Nat.count Nat.Prime 29220003840 := PositiveBatch29219635200To29220003840.bound3
theorem b4544_4546 : Nat.count Nat.Prime 29217423360+10183 ≤ Nat.count Nat.Prime 29217669120 :=
  join_positive_delta (a:=29217423360) (b:=29217546240) (c:=29217669120) (u:=5086) (v:=5097) (w:=10183) delta4544 delta4545 (by decide)
theorem b4546_4548 : Nat.count Nat.Prime 29217669120+5961 ≤ Nat.count Nat.Prime 29217810009 :=
  join_positive_delta (a:=29217669120) (b:=29217792000) (c:=29217810009) (u:=5208) (v:=753) (w:=5961) delta4546 delta4547 (by decide)
theorem b4544_4548 : Nat.count Nat.Prime 29217423360+16144 ≤ Nat.count Nat.Prime 29217810009 :=
  join_positive_delta (a:=29217423360) (b:=29217669120) (c:=29217810009) (u:=10183) (v:=5961) (w:=16144) b4544_4546 b4546_4548 (by decide)
theorem b4548_4550 : Nat.count Nat.Prime 29217810009+9464 ≤ Nat.count Nat.Prime 29218037760 :=
  join_positive_delta (a:=29217810009) (b:=29217914880) (c:=29218037760) (u:=4390) (v:=5074) (w:=9464) delta4548 delta4549 (by decide)
theorem b4548_4551 : Nat.count Nat.Prime 29217810009+14622 ≤ Nat.count Nat.Prime 29218160640 :=
  join_positive_delta (a:=29217810009) (b:=29218037760) (c:=29218160640) (u:=9464) (v:=5158) (w:=14622) b4548_4550 delta4550 (by decide)
theorem b4544_4551 : Nat.count Nat.Prime 29217423360+30766 ≤ Nat.count Nat.Prime 29218160640 :=
  join_positive_delta (a:=29217423360) (b:=29217810009) (c:=29218160640) (u:=16144) (v:=14622) (w:=30766) b4544_4548 b4548_4551 (by decide)
theorem b4551_4553 : Nat.count Nat.Prime 29218160640+10260 ≤ Nat.count Nat.Prime 29218406400 :=
  join_positive_delta (a:=29218160640) (b:=29218283520) (c:=29218406400) (u:=5105) (v:=5155) (w:=10260) delta4551 delta4552 (by decide)
theorem b4551_4554 : Nat.count Nat.Prime 29218160640+15381 ≤ Nat.count Nat.Prime 29218529280 :=
  join_positive_delta (a:=29218160640) (b:=29218406400) (c:=29218529280) (u:=10260) (v:=5121) (w:=15381) b4551_4553 delta4553 (by decide)
theorem b4554_4556 : Nat.count Nat.Prime 29218529280+10212 ≤ Nat.count Nat.Prime 29218775040 :=
  join_positive_delta (a:=29218529280) (b:=29218652160) (c:=29218775040) (u:=5084) (v:=5128) (w:=10212) delta4554 delta4555 (by decide)
theorem b4554_4557 : Nat.count Nat.Prime 29218529280+15386 ≤ Nat.count Nat.Prime 29218897920 :=
  join_positive_delta (a:=29218529280) (b:=29218775040) (c:=29218897920) (u:=10212) (v:=5174) (w:=15386) b4554_4556 delta4556 (by decide)
theorem b4551_4557 : Nat.count Nat.Prime 29218160640+30767 ≤ Nat.count Nat.Prime 29218897920 :=
  join_positive_delta (a:=29218160640) (b:=29218529280) (c:=29218897920) (u:=15381) (v:=15386) (w:=30767) b4551_4554 b4554_4557 (by decide)
theorem b4544_4557 : Nat.count Nat.Prime 29217423360+61533 ≤ Nat.count Nat.Prime 29218897920 :=
  join_positive_delta (a:=29217423360) (b:=29218160640) (c:=29218897920) (u:=30766) (v:=30767) (w:=61533) b4544_4551 b4551_4557 (by decide)
theorem b4557_4559 : Nat.count Nat.Prime 29218897920+10211 ≤ Nat.count Nat.Prime 29219143680 :=
  join_positive_delta (a:=29218897920) (b:=29219020800) (c:=29219143680) (u:=5083) (v:=5128) (w:=10211) delta4557 delta4558 (by decide)
theorem b4557_4560 : Nat.count Nat.Prime 29218897920+11510 ≤ Nat.count Nat.Prime 29219175961 :=
  join_positive_delta (a:=29218897920) (b:=29219143680) (c:=29219175961) (u:=10211) (v:=1299) (w:=11510) b4557_4559 delta4559 (by decide)
theorem b4560_4562 : Nat.count Nat.Prime 29219175961+7088 ≤ Nat.count Nat.Prime 29219346714 :=
  join_positive_delta (a:=29219175961) (b:=29219266560) (c:=29219346714) (u:=3735) (v:=3353) (w:=7088) delta4560 delta4561 (by decide)
theorem b4560_4563 : Nat.count Nat.Prime 29219175961+8831 ≤ Nat.count Nat.Prime 29219389440 :=
  join_positive_delta (a:=29219175961) (b:=29219346714) (c:=29219389440) (u:=7088) (v:=1743) (w:=8831) b4560_4562 delta4562 (by decide)
theorem b4557_4563 : Nat.count Nat.Prime 29218897920+20341 ≤ Nat.count Nat.Prime 29219389440 :=
  join_positive_delta (a:=29218897920) (b:=29219175961) (c:=29219389440) (u:=11510) (v:=8831) (w:=20341) b4557_4560 b4560_4563 (by decide)
theorem b4563_4565 : Nat.count Nat.Prime 29219389440+10179 ≤ Nat.count Nat.Prime 29219635200 :=
  join_positive_delta (a:=29219389440) (b:=29219512320) (c:=29219635200) (u:=5051) (v:=5128) (w:=10179) delta4563 delta4564 (by decide)
theorem b4563_4566 : Nat.count Nat.Prime 29219389440+15244 ≤ Nat.count Nat.Prime 29219758080 :=
  join_positive_delta (a:=29219389440) (b:=29219635200) (c:=29219758080) (u:=10179) (v:=5065) (w:=15244) b4563_4565 delta4565 (by decide)
theorem b4566_4568 : Nat.count Nat.Prime 29219758080+5149 ≤ Nat.count Nat.Prime 29219880960 :=
  join_positive_delta (a:=29219758080) (b:=29219858985) (c:=29219880960) (u:=4213) (v:=936) (w:=5149) delta4566 delta4567 (by decide)
theorem b4566_4569 : Nat.count Nat.Prime 29219758080+10174 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29219758080) (b:=29219880960) (c:=29220003840) (u:=5149) (v:=5025) (w:=10174) b4566_4568 delta4568 (by decide)
theorem b4563_4569 : Nat.count Nat.Prime 29219389440+25418 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29219389440) (b:=29219758080) (c:=29220003840) (u:=15244) (v:=10174) (w:=25418) b4563_4566 b4566_4569 (by decide)
theorem b4557_4569 : Nat.count Nat.Prime 29218897920+45759 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29218897920) (b:=29219389440) (c:=29220003840) (u:=20341) (v:=25418) (w:=45759) b4557_4563 b4563_4569 (by decide)
theorem b4544_4569 : Nat.count Nat.Prime 29217423360+107292 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29217423360) (b:=29218897920) (c:=29220003840) (u:=61533) (v:=45759) (w:=107292) b4544_4557 b4557_4569 (by decide)
end ConfirmedCensus28716687360To29220003840
