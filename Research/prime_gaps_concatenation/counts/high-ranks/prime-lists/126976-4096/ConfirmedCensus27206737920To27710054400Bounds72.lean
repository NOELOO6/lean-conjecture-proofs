module
public import PrimeBatchCensus
import PositiveBatch27707105280To27707969089
import PositiveBatch27707969089To27708825600
import PositiveBatch27708825600To27709808640
import PositiveBatch27709808640To27710054400
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27206737920To27710054400
theorem delta4608 : Nat.count Nat.Prime 27707965440+155 ≤ Nat.count Nat.Prime 27707969089 := PositiveBatch27707105280To27707969089.bound7
theorem delta4609 : Nat.count Nat.Prime 27707969089+4931 ≤ Nat.count Nat.Prime 27708088320 := PositiveBatch27707969089To27708825600.bound0
theorem delta4610 : Nat.count Nat.Prime 27708088320+5094 ≤ Nat.count Nat.Prime 27708211200 := PositiveBatch27707969089To27708825600.bound1
theorem delta4611 : Nat.count Nat.Prime 27708211200+5192 ≤ Nat.count Nat.Prime 27708334080 := PositiveBatch27707969089To27708825600.bound2
theorem delta4612 : Nat.count Nat.Prime 27708334080+3984 ≤ Nat.count Nat.Prime 27708429736 := PositiveBatch27707969089To27708825600.bound3
theorem delta4613 : Nat.count Nat.Prime 27708429736+1124 ≤ Nat.count Nat.Prime 27708456960 := PositiveBatch27707969089To27708825600.bound4
theorem delta4614 : Nat.count Nat.Prime 27708456960+5095 ≤ Nat.count Nat.Prime 27708579840 := PositiveBatch27707969089To27708825600.bound5
theorem delta4615 : Nat.count Nat.Prime 27708579840+5109 ≤ Nat.count Nat.Prime 27708702720 := PositiveBatch27707969089To27708825600.bound6
theorem delta4616 : Nat.count Nat.Prime 27708702720+5154 ≤ Nat.count Nat.Prime 27708825600 := PositiveBatch27707969089To27708825600.bound7
theorem delta4617 : Nat.count Nat.Prime 27708825600+5124 ≤ Nat.count Nat.Prime 27708948480 := PositiveBatch27708825600To27709808640.bound0
theorem delta4618 : Nat.count Nat.Prime 27708948480+5115 ≤ Nat.count Nat.Prime 27709071360 := PositiveBatch27708825600To27709808640.bound1
theorem delta4619 : Nat.count Nat.Prime 27709071360+5086 ≤ Nat.count Nat.Prime 27709194240 := PositiveBatch27708825600To27709808640.bound2
theorem delta4620 : Nat.count Nat.Prime 27709194240+5129 ≤ Nat.count Nat.Prime 27709317120 := PositiveBatch27708825600To27709808640.bound3
theorem delta4621 : Nat.count Nat.Prime 27709317120+5077 ≤ Nat.count Nat.Prime 27709440000 := PositiveBatch27708825600To27709808640.bound4
theorem delta4622 : Nat.count Nat.Prime 27709440000+5119 ≤ Nat.count Nat.Prime 27709562880 := PositiveBatch27708825600To27709808640.bound5
theorem delta4623 : Nat.count Nat.Prime 27709562880+5071 ≤ Nat.count Nat.Prime 27709685760 := PositiveBatch27708825600To27709808640.bound6
theorem delta4624 : Nat.count Nat.Prime 27709685760+5171 ≤ Nat.count Nat.Prime 27709808640 := PositiveBatch27708825600To27709808640.bound7
theorem delta4625 : Nat.count Nat.Prime 27709808640+5088 ≤ Nat.count Nat.Prime 27709931520 := PositiveBatch27709808640To27710054400.bound0
theorem delta4626 : Nat.count Nat.Prime 27709931520+5117 ≤ Nat.count Nat.Prime 27710054400 := PositiveBatch27709808640To27710054400.bound1
theorem b4608_4610 : Nat.count Nat.Prime 27707965440+5086 ≤ Nat.count Nat.Prime 27708088320 :=
  join_positive_delta (a:=27707965440) (b:=27707969089) (c:=27708088320) (u:=155) (v:=4931) (w:=5086) delta4608 delta4609 (by decide)
theorem b4608_4611 : Nat.count Nat.Prime 27707965440+10180 ≤ Nat.count Nat.Prime 27708211200 :=
  join_positive_delta (a:=27707965440) (b:=27708088320) (c:=27708211200) (u:=5086) (v:=5094) (w:=10180) b4608_4610 delta4610 (by decide)
theorem b4611_4613 : Nat.count Nat.Prime 27708211200+9176 ≤ Nat.count Nat.Prime 27708429736 :=
  join_positive_delta (a:=27708211200) (b:=27708334080) (c:=27708429736) (u:=5192) (v:=3984) (w:=9176) delta4611 delta4612 (by decide)
theorem b4608_4613 : Nat.count Nat.Prime 27707965440+19356 ≤ Nat.count Nat.Prime 27708429736 :=
  join_positive_delta (a:=27707965440) (b:=27708211200) (c:=27708429736) (u:=10180) (v:=9176) (w:=19356) b4608_4611 b4611_4613 (by decide)
theorem b4613_4615 : Nat.count Nat.Prime 27708429736+6219 ≤ Nat.count Nat.Prime 27708579840 :=
  join_positive_delta (a:=27708429736) (b:=27708456960) (c:=27708579840) (u:=1124) (v:=5095) (w:=6219) delta4613 delta4614 (by decide)
theorem b4613_4616 : Nat.count Nat.Prime 27708429736+11328 ≤ Nat.count Nat.Prime 27708702720 :=
  join_positive_delta (a:=27708429736) (b:=27708579840) (c:=27708702720) (u:=6219) (v:=5109) (w:=11328) b4613_4615 delta4615 (by decide)
theorem b4616_4618 : Nat.count Nat.Prime 27708702720+10278 ≤ Nat.count Nat.Prime 27708948480 :=
  join_positive_delta (a:=27708702720) (b:=27708825600) (c:=27708948480) (u:=5154) (v:=5124) (w:=10278) delta4616 delta4617 (by decide)
theorem b4613_4618 : Nat.count Nat.Prime 27708429736+21606 ≤ Nat.count Nat.Prime 27708948480 :=
  join_positive_delta (a:=27708429736) (b:=27708702720) (c:=27708948480) (u:=11328) (v:=10278) (w:=21606) b4613_4616 b4616_4618 (by decide)
theorem b4608_4618 : Nat.count Nat.Prime 27707965440+40962 ≤ Nat.count Nat.Prime 27708948480 :=
  join_positive_delta (a:=27707965440) (b:=27708429736) (c:=27708948480) (u:=19356) (v:=21606) (w:=40962) b4608_4613 b4613_4618 (by decide)
theorem b4618_4620 : Nat.count Nat.Prime 27708948480+10201 ≤ Nat.count Nat.Prime 27709194240 :=
  join_positive_delta (a:=27708948480) (b:=27709071360) (c:=27709194240) (u:=5115) (v:=5086) (w:=10201) delta4618 delta4619 (by decide)
theorem b4618_4621 : Nat.count Nat.Prime 27708948480+15330 ≤ Nat.count Nat.Prime 27709317120 :=
  join_positive_delta (a:=27708948480) (b:=27709194240) (c:=27709317120) (u:=10201) (v:=5129) (w:=15330) b4618_4620 delta4620 (by decide)
theorem b4621_4623 : Nat.count Nat.Prime 27709317120+10196 ≤ Nat.count Nat.Prime 27709562880 :=
  join_positive_delta (a:=27709317120) (b:=27709440000) (c:=27709562880) (u:=5077) (v:=5119) (w:=10196) delta4621 delta4622 (by decide)
theorem b4618_4623 : Nat.count Nat.Prime 27708948480+25526 ≤ Nat.count Nat.Prime 27709562880 :=
  join_positive_delta (a:=27708948480) (b:=27709317120) (c:=27709562880) (u:=15330) (v:=10196) (w:=25526) b4618_4621 b4621_4623 (by decide)
theorem b4623_4625 : Nat.count Nat.Prime 27709562880+10242 ≤ Nat.count Nat.Prime 27709808640 :=
  join_positive_delta (a:=27709562880) (b:=27709685760) (c:=27709808640) (u:=5071) (v:=5171) (w:=10242) delta4623 delta4624 (by decide)
theorem b4625_4627 : Nat.count Nat.Prime 27709808640+10205 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27709808640) (b:=27709931520) (c:=27710054400) (u:=5088) (v:=5117) (w:=10205) delta4625 delta4626 (by decide)
theorem b4623_4627 : Nat.count Nat.Prime 27709562880+20447 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27709562880) (b:=27709808640) (c:=27710054400) (u:=10242) (v:=10205) (w:=20447) b4623_4625 b4625_4627 (by decide)
theorem b4618_4627 : Nat.count Nat.Prime 27708948480+45973 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27708948480) (b:=27709562880) (c:=27710054400) (u:=25526) (v:=20447) (w:=45973) b4618_4623 b4623_4627 (by decide)
theorem b4608_4627 : Nat.count Nat.Prime 27707965440+86935 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27707965440) (b:=27708948480) (c:=27710054400) (u:=40962) (v:=45973) (w:=86935) b4608_4618 b4618_4627 (by decide)
end ConfirmedCensus27206737920To27710054400
