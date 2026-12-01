module
public import PrimeBatchCensus
import PositiveBatch14119034880To14119772160
import PositiveBatch14119772160To14120386560
import PositiveBatch14120386560To14120509440
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem delta6016 : Nat.count Nat.Prime 14119288219+4831 ≤ Nat.count Nat.Prime 14119403520 := PositiveBatch14119034880To14119772160.bound3
theorem delta6017 : Nat.count Nat.Prime 14119403520+5283 ≤ Nat.count Nat.Prime 14119526400 := PositiveBatch14119034880To14119772160.bound4
theorem delta6018 : Nat.count Nat.Prime 14119526400+5227 ≤ Nat.count Nat.Prime 14119649280 := PositiveBatch14119034880To14119772160.bound5
theorem delta6019 : Nat.count Nat.Prime 14119649280+3406 ≤ Nat.count Nat.Prime 14119726812 := PositiveBatch14119034880To14119772160.bound6
theorem delta6020 : Nat.count Nat.Prime 14119726812+1955 ≤ Nat.count Nat.Prime 14119772160 := PositiveBatch14119034880To14119772160.bound7
theorem delta6021 : Nat.count Nat.Prime 14119772160+3198 ≤ Nat.count Nat.Prime 14119846433 := PositiveBatch14119772160To14120386560.bound0
theorem delta6022 : Nat.count Nat.Prime 14119846433+1748 ≤ Nat.count Nat.Prime 14119886307 := PositiveBatch14119772160To14120386560.bound1
theorem delta6023 : Nat.count Nat.Prime 14119886307+365 ≤ Nat.count Nat.Prime 14119895040 := PositiveBatch14119772160To14120386560.bound2
theorem delta6024 : Nat.count Nat.Prime 14119895040+5255 ≤ Nat.count Nat.Prime 14120017920 := PositiveBatch14119772160To14120386560.bound3
theorem delta6025 : Nat.count Nat.Prime 14120017920+5277 ≤ Nat.count Nat.Prime 14120140800 := PositiveBatch14119772160To14120386560.bound4
theorem delta6026 : Nat.count Nat.Prime 14120140800+5234 ≤ Nat.count Nat.Prime 14120263680 := PositiveBatch14119772160To14120386560.bound5
theorem delta6027 : Nat.count Nat.Prime 14120263680+2523 ≤ Nat.count Nat.Prime 14120324937 := PositiveBatch14119772160To14120386560.bound6
theorem delta6028 : Nat.count Nat.Prime 14120324937+2612 ≤ Nat.count Nat.Prime 14120386560 := PositiveBatch14119772160To14120386560.bound7
theorem delta6029 : Nat.count Nat.Prime 14120386560+5352 ≤ Nat.count Nat.Prime 14120509440 := PositiveBatch14120386560To14120509440.bound0
theorem b6016_6018 : Nat.count Nat.Prime 14119288219+10114 ≤ Nat.count Nat.Prime 14119526400 :=
  join_positive_delta (a:=14119288219) (b:=14119403520) (c:=14119526400) (u:=4831) (v:=5283) (w:=10114) delta6016 delta6017 (by decide)
theorem b6018_6020 : Nat.count Nat.Prime 14119526400+8633 ≤ Nat.count Nat.Prime 14119726812 :=
  join_positive_delta (a:=14119526400) (b:=14119649280) (c:=14119726812) (u:=5227) (v:=3406) (w:=8633) delta6018 delta6019 (by decide)
theorem b6016_6020 : Nat.count Nat.Prime 14119288219+18747 ≤ Nat.count Nat.Prime 14119726812 :=
  join_positive_delta (a:=14119288219) (b:=14119526400) (c:=14119726812) (u:=10114) (v:=8633) (w:=18747) b6016_6018 b6018_6020 (by decide)
theorem b6020_6022 : Nat.count Nat.Prime 14119726812+5153 ≤ Nat.count Nat.Prime 14119846433 :=
  join_positive_delta (a:=14119726812) (b:=14119772160) (c:=14119846433) (u:=1955) (v:=3198) (w:=5153) delta6020 delta6021 (by decide)
theorem b6020_6023 : Nat.count Nat.Prime 14119726812+6901 ≤ Nat.count Nat.Prime 14119886307 :=
  join_positive_delta (a:=14119726812) (b:=14119846433) (c:=14119886307) (u:=5153) (v:=1748) (w:=6901) b6020_6022 delta6022 (by decide)
theorem b6016_6023 : Nat.count Nat.Prime 14119288219+25648 ≤ Nat.count Nat.Prime 14119886307 :=
  join_positive_delta (a:=14119288219) (b:=14119726812) (c:=14119886307) (u:=18747) (v:=6901) (w:=25648) b6016_6020 b6020_6023 (by decide)
theorem b6023_6025 : Nat.count Nat.Prime 14119886307+5620 ≤ Nat.count Nat.Prime 14120017920 :=
  join_positive_delta (a:=14119886307) (b:=14119895040) (c:=14120017920) (u:=365) (v:=5255) (w:=5620) delta6023 delta6024 (by decide)
theorem b6025_6027 : Nat.count Nat.Prime 14120017920+10511 ≤ Nat.count Nat.Prime 14120263680 :=
  join_positive_delta (a:=14120017920) (b:=14120140800) (c:=14120263680) (u:=5277) (v:=5234) (w:=10511) delta6025 delta6026 (by decide)
theorem b6023_6027 : Nat.count Nat.Prime 14119886307+16131 ≤ Nat.count Nat.Prime 14120263680 :=
  join_positive_delta (a:=14119886307) (b:=14120017920) (c:=14120263680) (u:=5620) (v:=10511) (w:=16131) b6023_6025 b6025_6027 (by decide)
theorem b6027_6029 : Nat.count Nat.Prime 14120263680+5135 ≤ Nat.count Nat.Prime 14120386560 :=
  join_positive_delta (a:=14120263680) (b:=14120324937) (c:=14120386560) (u:=2523) (v:=2612) (w:=5135) delta6027 delta6028 (by decide)
theorem b6027_6030 : Nat.count Nat.Prime 14120263680+10487 ≤ Nat.count Nat.Prime 14120509440 :=
  join_positive_delta (a:=14120263680) (b:=14120386560) (c:=14120509440) (u:=5135) (v:=5352) (w:=10487) b6027_6029 delta6029 (by decide)
theorem b6023_6030 : Nat.count Nat.Prime 14119886307+26618 ≤ Nat.count Nat.Prime 14120509440 :=
  join_positive_delta (a:=14119886307) (b:=14120263680) (c:=14120509440) (u:=16131) (v:=10487) (w:=26618) b6023_6027 b6027_6030 (by decide)
theorem b6016_6030 : Nat.count Nat.Prime 14119288219+52266 ≤ Nat.count Nat.Prime 14120509440 :=
  join_positive_delta (a:=14119288219) (b:=14119886307) (c:=14120509440) (u:=25648) (v:=26618) (w:=52266) b6016_6023 b6023_6030 (by decide)
end ConfirmedCensus13617192960To14120509440
