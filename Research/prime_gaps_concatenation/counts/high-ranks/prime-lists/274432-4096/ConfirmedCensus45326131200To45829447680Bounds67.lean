module
public import PrimeBatchCensus
import PositiveBatch45827358720To45828341760
import PositiveBatch45828341760To45829324800
import PositiveBatch45829324800To45829447680
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45326131200To45829447680
theorem delta4288 : Nat.count Nat.Prime 45827973120+5011 ≤ Nat.count Nat.Prime 45828096000 := PositiveBatch45827358720To45828341760.bound5
theorem delta4289 : Nat.count Nat.Prime 45828096000+4975 ≤ Nat.count Nat.Prime 45828218880 := PositiveBatch45827358720To45828341760.bound6
theorem delta4290 : Nat.count Nat.Prime 45828218880+5075 ≤ Nat.count Nat.Prime 45828341760 := PositiveBatch45827358720To45828341760.bound7
theorem delta4291 : Nat.count Nat.Prime 45828341760+5034 ≤ Nat.count Nat.Prime 45828464640 := PositiveBatch45828341760To45829324800.bound0
theorem delta4292 : Nat.count Nat.Prime 45828464640+5105 ≤ Nat.count Nat.Prime 45828587520 := PositiveBatch45828341760To45829324800.bound1
theorem delta4293 : Nat.count Nat.Prime 45828587520+4967 ≤ Nat.count Nat.Prime 45828710400 := PositiveBatch45828341760To45829324800.bound2
theorem delta4294 : Nat.count Nat.Prime 45828710400+4990 ≤ Nat.count Nat.Prime 45828833280 := PositiveBatch45828341760To45829324800.bound3
theorem delta4295 : Nat.count Nat.Prime 45828833280+4956 ≤ Nat.count Nat.Prime 45828956160 := PositiveBatch45828341760To45829324800.bound4
theorem delta4296 : Nat.count Nat.Prime 45828956160+5073 ≤ Nat.count Nat.Prime 45829079040 := PositiveBatch45828341760To45829324800.bound5
theorem delta4297 : Nat.count Nat.Prime 45829079040+5021 ≤ Nat.count Nat.Prime 45829201920 := PositiveBatch45828341760To45829324800.bound6
theorem delta4298 : Nat.count Nat.Prime 45829201920+4982 ≤ Nat.count Nat.Prime 45829324800 := PositiveBatch45828341760To45829324800.bound7
theorem delta4299 : Nat.count Nat.Prime 45829324800+4996 ≤ Nat.count Nat.Prime 45829447680 := PositiveBatch45829324800To45829447680.bound0
theorem b4288_4290 : Nat.count Nat.Prime 45827973120+9986 ≤ Nat.count Nat.Prime 45828218880 :=
  join_positive_delta (a:=45827973120) (b:=45828096000) (c:=45828218880) (u:=5011) (v:=4975) (w:=9986) delta4288 delta4289 (by decide)
theorem b4288_4291 : Nat.count Nat.Prime 45827973120+15061 ≤ Nat.count Nat.Prime 45828341760 :=
  join_positive_delta (a:=45827973120) (b:=45828218880) (c:=45828341760) (u:=9986) (v:=5075) (w:=15061) b4288_4290 delta4290 (by decide)
theorem b4291_4293 : Nat.count Nat.Prime 45828341760+10139 ≤ Nat.count Nat.Prime 45828587520 :=
  join_positive_delta (a:=45828341760) (b:=45828464640) (c:=45828587520) (u:=5034) (v:=5105) (w:=10139) delta4291 delta4292 (by decide)
theorem b4291_4294 : Nat.count Nat.Prime 45828341760+15106 ≤ Nat.count Nat.Prime 45828710400 :=
  join_positive_delta (a:=45828341760) (b:=45828587520) (c:=45828710400) (u:=10139) (v:=4967) (w:=15106) b4291_4293 delta4293 (by decide)
theorem b4288_4294 : Nat.count Nat.Prime 45827973120+30167 ≤ Nat.count Nat.Prime 45828710400 :=
  join_positive_delta (a:=45827973120) (b:=45828341760) (c:=45828710400) (u:=15061) (v:=15106) (w:=30167) b4288_4291 b4291_4294 (by decide)
theorem b4294_4296 : Nat.count Nat.Prime 45828710400+9946 ≤ Nat.count Nat.Prime 45828956160 :=
  join_positive_delta (a:=45828710400) (b:=45828833280) (c:=45828956160) (u:=4990) (v:=4956) (w:=9946) delta4294 delta4295 (by decide)
theorem b4294_4297 : Nat.count Nat.Prime 45828710400+15019 ≤ Nat.count Nat.Prime 45829079040 :=
  join_positive_delta (a:=45828710400) (b:=45828956160) (c:=45829079040) (u:=9946) (v:=5073) (w:=15019) b4294_4296 delta4296 (by decide)
theorem b4297_4299 : Nat.count Nat.Prime 45829079040+10003 ≤ Nat.count Nat.Prime 45829324800 :=
  join_positive_delta (a:=45829079040) (b:=45829201920) (c:=45829324800) (u:=5021) (v:=4982) (w:=10003) delta4297 delta4298 (by decide)
theorem b4297_4300 : Nat.count Nat.Prime 45829079040+14999 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45829079040) (b:=45829324800) (c:=45829447680) (u:=10003) (v:=4996) (w:=14999) b4297_4299 delta4299 (by decide)
theorem b4294_4300 : Nat.count Nat.Prime 45828710400+30018 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45828710400) (b:=45829079040) (c:=45829447680) (u:=15019) (v:=14999) (w:=30018) b4294_4297 b4297_4300 (by decide)
theorem b4288_4300 : Nat.count Nat.Prime 45827973120+60185 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45827973120) (b:=45828710400) (c:=45829447680) (u:=30167) (v:=30018) (w:=60185) b4288_4294 b4294_4300 (by decide)
end ConfirmedCensus45326131200To45829447680
