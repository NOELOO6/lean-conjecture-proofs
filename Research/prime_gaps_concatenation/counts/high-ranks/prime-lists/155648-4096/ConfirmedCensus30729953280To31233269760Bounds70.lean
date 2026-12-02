module
public import PrimeBatchCensus
import PositiveBatch31229337600To31230197760
import PositiveBatch31230197760To31231180800
import PositiveBatch31231180800To31232163840
import PositiveBatch31232163840To31233024000
import PositiveBatch31233024000To31233269760
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem delta4480 : Nat.count Nat.Prime 31229829120+4963 ≤ Nat.count Nat.Prime 31229952000 := PositiveBatch31229337600To31230197760.bound5
theorem delta4481 : Nat.count Nat.Prime 31229952000+5125 ≤ Nat.count Nat.Prime 31230074880 := PositiveBatch31229337600To31230197760.bound6
theorem delta4482 : Nat.count Nat.Prime 31230074880+5126 ≤ Nat.count Nat.Prime 31230197760 := PositiveBatch31229337600To31230197760.bound7
theorem delta4483 : Nat.count Nat.Prime 31230197760+5024 ≤ Nat.count Nat.Prime 31230320640 := PositiveBatch31230197760To31231180800.bound0
theorem delta4484 : Nat.count Nat.Prime 31230320640+5081 ≤ Nat.count Nat.Prime 31230443520 := PositiveBatch31230197760To31231180800.bound1
theorem delta4485 : Nat.count Nat.Prime 31230443520+5027 ≤ Nat.count Nat.Prime 31230566400 := PositiveBatch31230197760To31231180800.bound2
theorem delta4486 : Nat.count Nat.Prime 31230566400+5074 ≤ Nat.count Nat.Prime 31230689280 := PositiveBatch31230197760To31231180800.bound3
theorem delta4487 : Nat.count Nat.Prime 31230689280+5112 ≤ Nat.count Nat.Prime 31230812160 := PositiveBatch31230197760To31231180800.bound4
theorem delta4488 : Nat.count Nat.Prime 31230812160+5151 ≤ Nat.count Nat.Prime 31230935040 := PositiveBatch31230197760To31231180800.bound5
theorem delta4489 : Nat.count Nat.Prime 31230935040+5138 ≤ Nat.count Nat.Prime 31231057920 := PositiveBatch31230197760To31231180800.bound6
theorem delta4490 : Nat.count Nat.Prime 31231057920+5113 ≤ Nat.count Nat.Prime 31231180800 := PositiveBatch31230197760To31231180800.bound7
theorem delta4491 : Nat.count Nat.Prime 31231180800+5167 ≤ Nat.count Nat.Prime 31231303680 := PositiveBatch31231180800To31232163840.bound0
theorem delta4492 : Nat.count Nat.Prime 31231303680+5101 ≤ Nat.count Nat.Prime 31231426560 := PositiveBatch31231180800To31232163840.bound1
theorem delta4493 : Nat.count Nat.Prime 31231426560+5090 ≤ Nat.count Nat.Prime 31231549440 := PositiveBatch31231180800To31232163840.bound2
theorem delta4494 : Nat.count Nat.Prime 31231549440+5082 ≤ Nat.count Nat.Prime 31231672320 := PositiveBatch31231180800To31232163840.bound3
theorem delta4495 : Nat.count Nat.Prime 31231672320+5111 ≤ Nat.count Nat.Prime 31231795200 := PositiveBatch31231180800To31232163840.bound4
theorem delta4496 : Nat.count Nat.Prime 31231795200+5124 ≤ Nat.count Nat.Prime 31231918080 := PositiveBatch31231180800To31232163840.bound5
theorem delta4497 : Nat.count Nat.Prime 31231918080+5140 ≤ Nat.count Nat.Prime 31232040960 := PositiveBatch31231180800To31232163840.bound6
theorem delta4498 : Nat.count Nat.Prime 31232040960+5060 ≤ Nat.count Nat.Prime 31232163840 := PositiveBatch31231180800To31232163840.bound7
theorem delta4499 : Nat.count Nat.Prime 31232163840+5094 ≤ Nat.count Nat.Prime 31232286720 := PositiveBatch31232163840To31233024000.bound0
theorem delta4500 : Nat.count Nat.Prime 31232286720+5054 ≤ Nat.count Nat.Prime 31232409600 := PositiveBatch31232163840To31233024000.bound1
theorem delta4501 : Nat.count Nat.Prime 31232409600+4893 ≤ Nat.count Nat.Prime 31232529304 := PositiveBatch31232163840To31233024000.bound2
theorem delta4502 : Nat.count Nat.Prime 31232529304+132 ≤ Nat.count Nat.Prime 31232532480 := PositiveBatch31232163840To31233024000.bound3
theorem delta4503 : Nat.count Nat.Prime 31232532480+5114 ≤ Nat.count Nat.Prime 31232655360 := PositiveBatch31232163840To31233024000.bound4
theorem delta4504 : Nat.count Nat.Prime 31232655360+5074 ≤ Nat.count Nat.Prime 31232778240 := PositiveBatch31232163840To31233024000.bound5
theorem delta4505 : Nat.count Nat.Prime 31232778240+5052 ≤ Nat.count Nat.Prime 31232901120 := PositiveBatch31232163840To31233024000.bound6
theorem delta4506 : Nat.count Nat.Prime 31232901120+5010 ≤ Nat.count Nat.Prime 31233024000 := PositiveBatch31232163840To31233024000.bound7
theorem delta4507 : Nat.count Nat.Prime 31233024000+5058 ≤ Nat.count Nat.Prime 31233146880 := PositiveBatch31233024000To31233269760.bound0
theorem delta4508 : Nat.count Nat.Prime 31233146880+5001 ≤ Nat.count Nat.Prime 31233269760 := PositiveBatch31233024000To31233269760.bound1
theorem b4480_4482 : Nat.count Nat.Prime 31229829120+10088 ≤ Nat.count Nat.Prime 31230074880 :=
  join_positive_delta (a:=31229829120) (b:=31229952000) (c:=31230074880) (u:=4963) (v:=5125) (w:=10088) delta4480 delta4481 (by decide)
theorem b4482_4484 : Nat.count Nat.Prime 31230074880+10150 ≤ Nat.count Nat.Prime 31230320640 :=
  join_positive_delta (a:=31230074880) (b:=31230197760) (c:=31230320640) (u:=5126) (v:=5024) (w:=10150) delta4482 delta4483 (by decide)
theorem b4480_4484 : Nat.count Nat.Prime 31229829120+20238 ≤ Nat.count Nat.Prime 31230320640 :=
  join_positive_delta (a:=31229829120) (b:=31230074880) (c:=31230320640) (u:=10088) (v:=10150) (w:=20238) b4480_4482 b4482_4484 (by decide)
theorem b4484_4486 : Nat.count Nat.Prime 31230320640+10108 ≤ Nat.count Nat.Prime 31230566400 :=
  join_positive_delta (a:=31230320640) (b:=31230443520) (c:=31230566400) (u:=5081) (v:=5027) (w:=10108) delta4484 delta4485 (by decide)
theorem b4486_4488 : Nat.count Nat.Prime 31230566400+10186 ≤ Nat.count Nat.Prime 31230812160 :=
  join_positive_delta (a:=31230566400) (b:=31230689280) (c:=31230812160) (u:=5074) (v:=5112) (w:=10186) delta4486 delta4487 (by decide)
theorem b4484_4488 : Nat.count Nat.Prime 31230320640+20294 ≤ Nat.count Nat.Prime 31230812160 :=
  join_positive_delta (a:=31230320640) (b:=31230566400) (c:=31230812160) (u:=10108) (v:=10186) (w:=20294) b4484_4486 b4486_4488 (by decide)
theorem b4480_4488 : Nat.count Nat.Prime 31229829120+40532 ≤ Nat.count Nat.Prime 31230812160 :=
  join_positive_delta (a:=31229829120) (b:=31230320640) (c:=31230812160) (u:=20238) (v:=20294) (w:=40532) b4480_4484 b4484_4488 (by decide)
theorem b4488_4490 : Nat.count Nat.Prime 31230812160+10289 ≤ Nat.count Nat.Prime 31231057920 :=
  join_positive_delta (a:=31230812160) (b:=31230935040) (c:=31231057920) (u:=5151) (v:=5138) (w:=10289) delta4488 delta4489 (by decide)
theorem b4490_4492 : Nat.count Nat.Prime 31231057920+10280 ≤ Nat.count Nat.Prime 31231303680 :=
  join_positive_delta (a:=31231057920) (b:=31231180800) (c:=31231303680) (u:=5113) (v:=5167) (w:=10280) delta4490 delta4491 (by decide)
theorem b4488_4492 : Nat.count Nat.Prime 31230812160+20569 ≤ Nat.count Nat.Prime 31231303680 :=
  join_positive_delta (a:=31230812160) (b:=31231057920) (c:=31231303680) (u:=10289) (v:=10280) (w:=20569) b4488_4490 b4490_4492 (by decide)
theorem b4492_4494 : Nat.count Nat.Prime 31231303680+10191 ≤ Nat.count Nat.Prime 31231549440 :=
  join_positive_delta (a:=31231303680) (b:=31231426560) (c:=31231549440) (u:=5101) (v:=5090) (w:=10191) delta4492 delta4493 (by decide)
theorem b4492_4495 : Nat.count Nat.Prime 31231303680+15273 ≤ Nat.count Nat.Prime 31231672320 :=
  join_positive_delta (a:=31231303680) (b:=31231549440) (c:=31231672320) (u:=10191) (v:=5082) (w:=15273) b4492_4494 delta4494 (by decide)
theorem b4488_4495 : Nat.count Nat.Prime 31230812160+35842 ≤ Nat.count Nat.Prime 31231672320 :=
  join_positive_delta (a:=31230812160) (b:=31231303680) (c:=31231672320) (u:=20569) (v:=15273) (w:=35842) b4488_4492 b4492_4495 (by decide)
theorem b4480_4495 : Nat.count Nat.Prime 31229829120+76374 ≤ Nat.count Nat.Prime 31231672320 :=
  join_positive_delta (a:=31229829120) (b:=31230812160) (c:=31231672320) (u:=40532) (v:=35842) (w:=76374) b4480_4488 b4488_4495 (by decide)
theorem b4495_4497 : Nat.count Nat.Prime 31231672320+10235 ≤ Nat.count Nat.Prime 31231918080 :=
  join_positive_delta (a:=31231672320) (b:=31231795200) (c:=31231918080) (u:=5111) (v:=5124) (w:=10235) delta4495 delta4496 (by decide)
theorem b4497_4499 : Nat.count Nat.Prime 31231918080+10200 ≤ Nat.count Nat.Prime 31232163840 :=
  join_positive_delta (a:=31231918080) (b:=31232040960) (c:=31232163840) (u:=5140) (v:=5060) (w:=10200) delta4497 delta4498 (by decide)
theorem b4495_4499 : Nat.count Nat.Prime 31231672320+20435 ≤ Nat.count Nat.Prime 31232163840 :=
  join_positive_delta (a:=31231672320) (b:=31231918080) (c:=31232163840) (u:=10235) (v:=10200) (w:=20435) b4495_4497 b4497_4499 (by decide)
theorem b4499_4501 : Nat.count Nat.Prime 31232163840+10148 ≤ Nat.count Nat.Prime 31232409600 :=
  join_positive_delta (a:=31232163840) (b:=31232286720) (c:=31232409600) (u:=5094) (v:=5054) (w:=10148) delta4499 delta4500 (by decide)
theorem b4499_4502 : Nat.count Nat.Prime 31232163840+15041 ≤ Nat.count Nat.Prime 31232529304 :=
  join_positive_delta (a:=31232163840) (b:=31232409600) (c:=31232529304) (u:=10148) (v:=4893) (w:=15041) b4499_4501 delta4501 (by decide)
theorem b4495_4502 : Nat.count Nat.Prime 31231672320+35476 ≤ Nat.count Nat.Prime 31232529304 :=
  join_positive_delta (a:=31231672320) (b:=31232163840) (c:=31232529304) (u:=20435) (v:=15041) (w:=35476) b4495_4499 b4499_4502 (by decide)
theorem b4502_4504 : Nat.count Nat.Prime 31232529304+5246 ≤ Nat.count Nat.Prime 31232655360 :=
  join_positive_delta (a:=31232529304) (b:=31232532480) (c:=31232655360) (u:=132) (v:=5114) (w:=5246) delta4502 delta4503 (by decide)
theorem b4504_4506 : Nat.count Nat.Prime 31232655360+10126 ≤ Nat.count Nat.Prime 31232901120 :=
  join_positive_delta (a:=31232655360) (b:=31232778240) (c:=31232901120) (u:=5074) (v:=5052) (w:=10126) delta4504 delta4505 (by decide)
theorem b4502_4506 : Nat.count Nat.Prime 31232529304+15372 ≤ Nat.count Nat.Prime 31232901120 :=
  join_positive_delta (a:=31232529304) (b:=31232655360) (c:=31232901120) (u:=5246) (v:=10126) (w:=15372) b4502_4504 b4504_4506 (by decide)
theorem b4506_4508 : Nat.count Nat.Prime 31232901120+10068 ≤ Nat.count Nat.Prime 31233146880 :=
  join_positive_delta (a:=31232901120) (b:=31233024000) (c:=31233146880) (u:=5010) (v:=5058) (w:=10068) delta4506 delta4507 (by decide)
theorem b4506_4509 : Nat.count Nat.Prime 31232901120+15069 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31232901120) (b:=31233146880) (c:=31233269760) (u:=10068) (v:=5001) (w:=15069) b4506_4508 delta4508 (by decide)
theorem b4502_4509 : Nat.count Nat.Prime 31232529304+30441 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31232529304) (b:=31232901120) (c:=31233269760) (u:=15372) (v:=15069) (w:=30441) b4502_4506 b4506_4509 (by decide)
theorem b4495_4509 : Nat.count Nat.Prime 31231672320+65917 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31231672320) (b:=31232529304) (c:=31233269760) (u:=35476) (v:=30441) (w:=65917) b4495_4502 b4502_4509 (by decide)
theorem b4480_4509 : Nat.count Nat.Prime 31229829120+142291 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31229829120) (b:=31231672320) (c:=31233269760) (u:=76374) (v:=65917) (w:=142291) b4480_4495 b4495_4509 (by decide)
end ConfirmedCensus30729953280To31233269760
