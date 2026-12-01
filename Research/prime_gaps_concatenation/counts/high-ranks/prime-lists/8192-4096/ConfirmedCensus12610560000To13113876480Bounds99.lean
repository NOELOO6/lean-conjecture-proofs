module
public import PrimeBatchCensus
import PositiveBatch13111296000To13112033280
import PositiveBatch13112033280To13112770560
import PositiveBatch13112770560To13113429857
import PositiveBatch13113429857To13113876480
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem delta6336 : Nat.count Nat.Prime 13112019920+580 ≤ Nat.count Nat.Prime 13112033280 := PositiveBatch13111296000To13112033280.bound7
theorem delta6337 : Nat.count Nat.Prime 13112033280+3838 ≤ Nat.count Nat.Prime 13112123076 := PositiveBatch13112033280To13112770560.bound0
theorem delta6338 : Nat.count Nat.Prime 13112123076+1396 ≤ Nat.count Nat.Prime 13112156160 := PositiveBatch13112033280To13112770560.bound1
theorem delta6339 : Nat.count Nat.Prime 13112156160+3055 ≤ Nat.count Nat.Prime 13112226234 := PositiveBatch13112033280To13112770560.bound2
theorem delta6340 : Nat.count Nat.Prime 13112226234+2316 ≤ Nat.count Nat.Prime 13112279040 := PositiveBatch13112033280To13112770560.bound3
theorem delta6341 : Nat.count Nat.Prime 13112279040+5212 ≤ Nat.count Nat.Prime 13112401920 := PositiveBatch13112033280To13112770560.bound4
theorem delta6342 : Nat.count Nat.Prime 13112401920+5228 ≤ Nat.count Nat.Prime 13112524800 := PositiveBatch13112033280To13112770560.bound5
theorem delta6343 : Nat.count Nat.Prime 13112524800+5342 ≤ Nat.count Nat.Prime 13112647680 := PositiveBatch13112033280To13112770560.bound6
theorem delta6344 : Nat.count Nat.Prime 13112647680+5223 ≤ Nat.count Nat.Prime 13112770560 := PositiveBatch13112033280To13112770560.bound7
theorem delta6345 : Nat.count Nat.Prime 13112770560+5227 ≤ Nat.count Nat.Prime 13112893440 := PositiveBatch13112770560To13113429857.bound0
theorem delta6346 : Nat.count Nat.Prime 13112893440+5303 ≤ Nat.count Nat.Prime 13113016320 := PositiveBatch13112770560To13113429857.bound1
theorem delta6347 : Nat.count Nat.Prime 13113016320+1526 ≤ Nat.count Nat.Prime 13113051552 := PositiveBatch13112770560To13113429857.bound2
theorem delta6348 : Nat.count Nat.Prime 13113051552+3790 ≤ Nat.count Nat.Prime 13113139200 := PositiveBatch13112770560To13113429857.bound3
theorem delta6349 : Nat.count Nat.Prime 13113139200+5294 ≤ Nat.count Nat.Prime 13113262080 := PositiveBatch13112770560To13113429857.bound4
theorem delta6350 : Nat.count Nat.Prime 13113262080+2864 ≤ Nat.count Nat.Prime 13113326681 := PositiveBatch13112770560To13113429857.bound5
theorem delta6351 : Nat.count Nat.Prime 13113326681+2487 ≤ Nat.count Nat.Prime 13113384960 := PositiveBatch13112770560To13113429857.bound6
theorem delta6352 : Nat.count Nat.Prime 13113384960+1975 ≤ Nat.count Nat.Prime 13113429857 := PositiveBatch13112770560To13113429857.bound7
theorem delta6353 : Nat.count Nat.Prime 13113429857+3411 ≤ Nat.count Nat.Prime 13113507840 := PositiveBatch13113429857To13113876480.bound0
theorem delta6354 : Nat.count Nat.Prime 13113507840+1053 ≤ Nat.count Nat.Prime 13113533035 := PositiveBatch13113429857To13113876480.bound1
theorem delta6355 : Nat.count Nat.Prime 13113533035+4128 ≤ Nat.count Nat.Prime 13113630720 := PositiveBatch13113429857To13113876480.bound2
theorem delta6356 : Nat.count Nat.Prime 13113630720+1728 ≤ Nat.count Nat.Prime 13113670609 := PositiveBatch13113429857To13113876480.bound3
theorem delta6357 : Nat.count Nat.Prime 13113670609+3586 ≤ Nat.count Nat.Prime 13113753600 := PositiveBatch13113429857To13113876480.bound4
theorem delta6358 : Nat.count Nat.Prime 13113753600+874 ≤ Nat.count Nat.Prime 13113773791 := PositiveBatch13113429857To13113876480.bound5
theorem delta6359 : Nat.count Nat.Prime 13113773791+4371 ≤ Nat.count Nat.Prime 13113876480 := PositiveBatch13113429857To13113876480.bound6
theorem b6336_6338 : Nat.count Nat.Prime 13112019920+4418 ≤ Nat.count Nat.Prime 13112123076 :=
  join_positive_delta (a:=13112019920) (b:=13112033280) (c:=13112123076) (u:=580) (v:=3838) (w:=4418) delta6336 delta6337 (by decide)
theorem b6336_6339 : Nat.count Nat.Prime 13112019920+5814 ≤ Nat.count Nat.Prime 13112156160 :=
  join_positive_delta (a:=13112019920) (b:=13112123076) (c:=13112156160) (u:=4418) (v:=1396) (w:=5814) b6336_6338 delta6338 (by decide)
theorem b6339_6341 : Nat.count Nat.Prime 13112156160+5371 ≤ Nat.count Nat.Prime 13112279040 :=
  join_positive_delta (a:=13112156160) (b:=13112226234) (c:=13112279040) (u:=3055) (v:=2316) (w:=5371) delta6339 delta6340 (by decide)
theorem b6339_6342 : Nat.count Nat.Prime 13112156160+10583 ≤ Nat.count Nat.Prime 13112401920 :=
  join_positive_delta (a:=13112156160) (b:=13112279040) (c:=13112401920) (u:=5371) (v:=5212) (w:=10583) b6339_6341 delta6341 (by decide)
theorem b6336_6342 : Nat.count Nat.Prime 13112019920+16397 ≤ Nat.count Nat.Prime 13112401920 :=
  join_positive_delta (a:=13112019920) (b:=13112156160) (c:=13112401920) (u:=5814) (v:=10583) (w:=16397) b6336_6339 b6339_6342 (by decide)
theorem b6342_6344 : Nat.count Nat.Prime 13112401920+10570 ≤ Nat.count Nat.Prime 13112647680 :=
  join_positive_delta (a:=13112401920) (b:=13112524800) (c:=13112647680) (u:=5228) (v:=5342) (w:=10570) delta6342 delta6343 (by decide)
theorem b6342_6345 : Nat.count Nat.Prime 13112401920+15793 ≤ Nat.count Nat.Prime 13112770560 :=
  join_positive_delta (a:=13112401920) (b:=13112647680) (c:=13112770560) (u:=10570) (v:=5223) (w:=15793) b6342_6344 delta6344 (by decide)
theorem b6345_6347 : Nat.count Nat.Prime 13112770560+10530 ≤ Nat.count Nat.Prime 13113016320 :=
  join_positive_delta (a:=13112770560) (b:=13112893440) (c:=13113016320) (u:=5227) (v:=5303) (w:=10530) delta6345 delta6346 (by decide)
theorem b6345_6348 : Nat.count Nat.Prime 13112770560+12056 ≤ Nat.count Nat.Prime 13113051552 :=
  join_positive_delta (a:=13112770560) (b:=13113016320) (c:=13113051552) (u:=10530) (v:=1526) (w:=12056) b6345_6347 delta6347 (by decide)
theorem b6342_6348 : Nat.count Nat.Prime 13112401920+27849 ≤ Nat.count Nat.Prime 13113051552 :=
  join_positive_delta (a:=13112401920) (b:=13112770560) (c:=13113051552) (u:=15793) (v:=12056) (w:=27849) b6342_6345 b6345_6348 (by decide)
theorem b6336_6348 : Nat.count Nat.Prime 13112019920+44246 ≤ Nat.count Nat.Prime 13113051552 :=
  join_positive_delta (a:=13112019920) (b:=13112401920) (c:=13113051552) (u:=16397) (v:=27849) (w:=44246) b6336_6342 b6342_6348 (by decide)
theorem b6348_6350 : Nat.count Nat.Prime 13113051552+9084 ≤ Nat.count Nat.Prime 13113262080 :=
  join_positive_delta (a:=13113051552) (b:=13113139200) (c:=13113262080) (u:=3790) (v:=5294) (w:=9084) delta6348 delta6349 (by decide)
theorem b6348_6351 : Nat.count Nat.Prime 13113051552+11948 ≤ Nat.count Nat.Prime 13113326681 :=
  join_positive_delta (a:=13113051552) (b:=13113262080) (c:=13113326681) (u:=9084) (v:=2864) (w:=11948) b6348_6350 delta6350 (by decide)
theorem b6351_6353 : Nat.count Nat.Prime 13113326681+4462 ≤ Nat.count Nat.Prime 13113429857 :=
  join_positive_delta (a:=13113326681) (b:=13113384960) (c:=13113429857) (u:=2487) (v:=1975) (w:=4462) delta6351 delta6352 (by decide)
theorem b6351_6354 : Nat.count Nat.Prime 13113326681+7873 ≤ Nat.count Nat.Prime 13113507840 :=
  join_positive_delta (a:=13113326681) (b:=13113429857) (c:=13113507840) (u:=4462) (v:=3411) (w:=7873) b6351_6353 delta6353 (by decide)
theorem b6348_6354 : Nat.count Nat.Prime 13113051552+19821 ≤ Nat.count Nat.Prime 13113507840 :=
  join_positive_delta (a:=13113051552) (b:=13113326681) (c:=13113507840) (u:=11948) (v:=7873) (w:=19821) b6348_6351 b6351_6354 (by decide)
theorem b6354_6356 : Nat.count Nat.Prime 13113507840+5181 ≤ Nat.count Nat.Prime 13113630720 :=
  join_positive_delta (a:=13113507840) (b:=13113533035) (c:=13113630720) (u:=1053) (v:=4128) (w:=5181) delta6354 delta6355 (by decide)
theorem b6354_6357 : Nat.count Nat.Prime 13113507840+6909 ≤ Nat.count Nat.Prime 13113670609 :=
  join_positive_delta (a:=13113507840) (b:=13113630720) (c:=13113670609) (u:=5181) (v:=1728) (w:=6909) b6354_6356 delta6356 (by decide)
theorem b6357_6359 : Nat.count Nat.Prime 13113670609+4460 ≤ Nat.count Nat.Prime 13113773791 :=
  join_positive_delta (a:=13113670609) (b:=13113753600) (c:=13113773791) (u:=3586) (v:=874) (w:=4460) delta6357 delta6358 (by decide)
theorem b6357_6360 : Nat.count Nat.Prime 13113670609+8831 ≤ Nat.count Nat.Prime 13113876480 :=
  join_positive_delta (a:=13113670609) (b:=13113773791) (c:=13113876480) (u:=4460) (v:=4371) (w:=8831) b6357_6359 delta6359 (by decide)
theorem b6354_6360 : Nat.count Nat.Prime 13113507840+15740 ≤ Nat.count Nat.Prime 13113876480 :=
  join_positive_delta (a:=13113507840) (b:=13113670609) (c:=13113876480) (u:=6909) (v:=8831) (w:=15740) b6354_6357 b6357_6360 (by decide)
theorem b6348_6360 : Nat.count Nat.Prime 13113051552+35561 ≤ Nat.count Nat.Prime 13113876480 :=
  join_positive_delta (a:=13113051552) (b:=13113507840) (c:=13113876480) (u:=19821) (v:=15740) (w:=35561) b6348_6354 b6354_6360 (by decide)
theorem b6336_6360 : Nat.count Nat.Prime 13112019920+79807 ≤ Nat.count Nat.Prime 13113876480 :=
  join_positive_delta (a:=13112019920) (b:=13113051552) (c:=13113876480) (u:=44246) (v:=35561) (w:=79807) b6336_6348 b6348_6360 (by decide)
end ConfirmedCensus12610560000To13113876480
