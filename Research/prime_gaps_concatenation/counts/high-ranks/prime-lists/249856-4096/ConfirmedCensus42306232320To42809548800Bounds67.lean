module
public import PrimeBatchCensus
import PositiveBatch42806569953To42807459840
import PositiveBatch42807459840To42808402434
import PositiveBatch42808402434To42809303040
import PositiveBatch42809303040To42809548800
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42306232320To42809548800
theorem delta4288 : Nat.count Nat.Prime 42806845440+5097 ≤ Nat.count Nat.Prime 42806968320 := PositiveBatch42806569953To42807459840.bound3
theorem delta4289 : Nat.count Nat.Prime 42806968320+5015 ≤ Nat.count Nat.Prime 42807091200 := PositiveBatch42806569953To42807459840.bound4
theorem delta4290 : Nat.count Nat.Prime 42807091200+5043 ≤ Nat.count Nat.Prime 42807214080 := PositiveBatch42806569953To42807459840.bound5
theorem delta4291 : Nat.count Nat.Prime 42807214080+5024 ≤ Nat.count Nat.Prime 42807336960 := PositiveBatch42806569953To42807459840.bound6
theorem delta4292 : Nat.count Nat.Prime 42807336960+5115 ≤ Nat.count Nat.Prime 42807459840 := PositiveBatch42806569953To42807459840.bound7
theorem delta4293 : Nat.count Nat.Prime 42807459840+5033 ≤ Nat.count Nat.Prime 42807582720 := PositiveBatch42807459840To42808402434.bound0
theorem delta4294 : Nat.count Nat.Prime 42807582720+5132 ≤ Nat.count Nat.Prime 42807705600 := PositiveBatch42807459840To42808402434.bound1
theorem delta4295 : Nat.count Nat.Prime 42807705600+5069 ≤ Nat.count Nat.Prime 42807828480 := PositiveBatch42807459840To42808402434.bound2
theorem delta4296 : Nat.count Nat.Prime 42807828480+5092 ≤ Nat.count Nat.Prime 42807951360 := PositiveBatch42807459840To42808402434.bound3
theorem delta4297 : Nat.count Nat.Prime 42807951360+5015 ≤ Nat.count Nat.Prime 42808074240 := PositiveBatch42807459840To42808402434.bound4
theorem delta4298 : Nat.count Nat.Prime 42808074240+5048 ≤ Nat.count Nat.Prime 42808197120 := PositiveBatch42807459840To42808402434.bound5
theorem delta4299 : Nat.count Nat.Prime 42808197120+5069 ≤ Nat.count Nat.Prime 42808320000 := PositiveBatch42807459840To42808402434.bound6
theorem delta4300 : Nat.count Nat.Prime 42808320000+3362 ≤ Nat.count Nat.Prime 42808402434 := PositiveBatch42807459840To42808402434.bound7
theorem delta4301 : Nat.count Nat.Prime 42808402434+1661 ≤ Nat.count Nat.Prime 42808442880 := PositiveBatch42808402434To42809303040.bound0
theorem delta4302 : Nat.count Nat.Prime 42808442880+5034 ≤ Nat.count Nat.Prime 42808565760 := PositiveBatch42808402434To42809303040.bound1
theorem delta4303 : Nat.count Nat.Prime 42808565760+5013 ≤ Nat.count Nat.Prime 42808688640 := PositiveBatch42808402434To42809303040.bound2
theorem delta4304 : Nat.count Nat.Prime 42808688640+5052 ≤ Nat.count Nat.Prime 42808811520 := PositiveBatch42808402434To42809303040.bound3
theorem delta4305 : Nat.count Nat.Prime 42808811520+5083 ≤ Nat.count Nat.Prime 42808934400 := PositiveBatch42808402434To42809303040.bound4
theorem delta4306 : Nat.count Nat.Prime 42808934400+5063 ≤ Nat.count Nat.Prime 42809057280 := PositiveBatch42808402434To42809303040.bound5
theorem delta4307 : Nat.count Nat.Prime 42809057280+5014 ≤ Nat.count Nat.Prime 42809180160 := PositiveBatch42808402434To42809303040.bound6
theorem delta4308 : Nat.count Nat.Prime 42809180160+4992 ≤ Nat.count Nat.Prime 42809303040 := PositiveBatch42808402434To42809303040.bound7
theorem delta4309 : Nat.count Nat.Prime 42809303040+4978 ≤ Nat.count Nat.Prime 42809425920 := PositiveBatch42809303040To42809548800.bound0
theorem delta4310 : Nat.count Nat.Prime 42809425920+5031 ≤ Nat.count Nat.Prime 42809548800 := PositiveBatch42809303040To42809548800.bound1
theorem b4288_4290 : Nat.count Nat.Prime 42806845440+10112 ≤ Nat.count Nat.Prime 42807091200 :=
  join_positive_delta (a:=42806845440) (b:=42806968320) (c:=42807091200) (u:=5097) (v:=5015) (w:=10112) delta4288 delta4289 (by decide)
theorem b4288_4291 : Nat.count Nat.Prime 42806845440+15155 ≤ Nat.count Nat.Prime 42807214080 :=
  join_positive_delta (a:=42806845440) (b:=42807091200) (c:=42807214080) (u:=10112) (v:=5043) (w:=15155) b4288_4290 delta4290 (by decide)
theorem b4291_4293 : Nat.count Nat.Prime 42807214080+10139 ≤ Nat.count Nat.Prime 42807459840 :=
  join_positive_delta (a:=42807214080) (b:=42807336960) (c:=42807459840) (u:=5024) (v:=5115) (w:=10139) delta4291 delta4292 (by decide)
theorem b4291_4294 : Nat.count Nat.Prime 42807214080+15172 ≤ Nat.count Nat.Prime 42807582720 :=
  join_positive_delta (a:=42807214080) (b:=42807459840) (c:=42807582720) (u:=10139) (v:=5033) (w:=15172) b4291_4293 delta4293 (by decide)
theorem b4288_4294 : Nat.count Nat.Prime 42806845440+30327 ≤ Nat.count Nat.Prime 42807582720 :=
  join_positive_delta (a:=42806845440) (b:=42807214080) (c:=42807582720) (u:=15155) (v:=15172) (w:=30327) b4288_4291 b4291_4294 (by decide)
theorem b4294_4296 : Nat.count Nat.Prime 42807582720+10201 ≤ Nat.count Nat.Prime 42807828480 :=
  join_positive_delta (a:=42807582720) (b:=42807705600) (c:=42807828480) (u:=5132) (v:=5069) (w:=10201) delta4294 delta4295 (by decide)
theorem b4294_4297 : Nat.count Nat.Prime 42807582720+15293 ≤ Nat.count Nat.Prime 42807951360 :=
  join_positive_delta (a:=42807582720) (b:=42807828480) (c:=42807951360) (u:=10201) (v:=5092) (w:=15293) b4294_4296 delta4296 (by decide)
theorem b4297_4299 : Nat.count Nat.Prime 42807951360+10063 ≤ Nat.count Nat.Prime 42808197120 :=
  join_positive_delta (a:=42807951360) (b:=42808074240) (c:=42808197120) (u:=5015) (v:=5048) (w:=10063) delta4297 delta4298 (by decide)
theorem b4297_4300 : Nat.count Nat.Prime 42807951360+15132 ≤ Nat.count Nat.Prime 42808320000 :=
  join_positive_delta (a:=42807951360) (b:=42808197120) (c:=42808320000) (u:=10063) (v:=5069) (w:=15132) b4297_4299 delta4299 (by decide)
theorem b4294_4300 : Nat.count Nat.Prime 42807582720+30425 ≤ Nat.count Nat.Prime 42808320000 :=
  join_positive_delta (a:=42807582720) (b:=42807951360) (c:=42808320000) (u:=15293) (v:=15132) (w:=30425) b4294_4297 b4297_4300 (by decide)
theorem b4288_4300 : Nat.count Nat.Prime 42806845440+60752 ≤ Nat.count Nat.Prime 42808320000 :=
  join_positive_delta (a:=42806845440) (b:=42807582720) (c:=42808320000) (u:=30327) (v:=30425) (w:=60752) b4288_4294 b4294_4300 (by decide)
theorem b4300_4302 : Nat.count Nat.Prime 42808320000+5023 ≤ Nat.count Nat.Prime 42808442880 :=
  join_positive_delta (a:=42808320000) (b:=42808402434) (c:=42808442880) (u:=3362) (v:=1661) (w:=5023) delta4300 delta4301 (by decide)
theorem b4300_4303 : Nat.count Nat.Prime 42808320000+10057 ≤ Nat.count Nat.Prime 42808565760 :=
  join_positive_delta (a:=42808320000) (b:=42808442880) (c:=42808565760) (u:=5023) (v:=5034) (w:=10057) b4300_4302 delta4302 (by decide)
theorem b4303_4305 : Nat.count Nat.Prime 42808565760+10065 ≤ Nat.count Nat.Prime 42808811520 :=
  join_positive_delta (a:=42808565760) (b:=42808688640) (c:=42808811520) (u:=5013) (v:=5052) (w:=10065) delta4303 delta4304 (by decide)
theorem b4303_4306 : Nat.count Nat.Prime 42808565760+15148 ≤ Nat.count Nat.Prime 42808934400 :=
  join_positive_delta (a:=42808565760) (b:=42808811520) (c:=42808934400) (u:=10065) (v:=5083) (w:=15148) b4303_4305 delta4305 (by decide)
theorem b4300_4306 : Nat.count Nat.Prime 42808320000+25205 ≤ Nat.count Nat.Prime 42808934400 :=
  join_positive_delta (a:=42808320000) (b:=42808565760) (c:=42808934400) (u:=10057) (v:=15148) (w:=25205) b4300_4303 b4303_4306 (by decide)
theorem b4306_4308 : Nat.count Nat.Prime 42808934400+10077 ≤ Nat.count Nat.Prime 42809180160 :=
  join_positive_delta (a:=42808934400) (b:=42809057280) (c:=42809180160) (u:=5063) (v:=5014) (w:=10077) delta4306 delta4307 (by decide)
theorem b4306_4309 : Nat.count Nat.Prime 42808934400+15069 ≤ Nat.count Nat.Prime 42809303040 :=
  join_positive_delta (a:=42808934400) (b:=42809180160) (c:=42809303040) (u:=10077) (v:=4992) (w:=15069) b4306_4308 delta4308 (by decide)
theorem b4309_4311 : Nat.count Nat.Prime 42809303040+10009 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42809303040) (b:=42809425920) (c:=42809548800) (u:=4978) (v:=5031) (w:=10009) delta4309 delta4310 (by decide)
theorem b4306_4311 : Nat.count Nat.Prime 42808934400+25078 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42808934400) (b:=42809303040) (c:=42809548800) (u:=15069) (v:=10009) (w:=25078) b4306_4309 b4309_4311 (by decide)
theorem b4300_4311 : Nat.count Nat.Prime 42808320000+50283 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42808320000) (b:=42808934400) (c:=42809548800) (u:=25205) (v:=25078) (w:=50283) b4300_4306 b4306_4311 (by decide)
theorem b4288_4311 : Nat.count Nat.Prime 42806845440+111035 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42806845440) (b:=42808320000) (c:=42809548800) (u:=60752) (v:=50283) (w:=111035) b4288_4300 b4300_4311 (by decide)
end ConfirmedCensus42306232320To42809548800
