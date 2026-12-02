module
public import PrimeBatchCensus
import PositiveBatch11665222124To11665858560
import PositiveBatch11665858560To11666472960
import PositiveBatch11666472960To11666841600
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11603927040To11666841600
theorem delta832 : Nat.count Nat.Prime 11665612800+5279 ≤ Nat.count Nat.Prime 11665735680 := PositiveBatch11665222124To11665858560.bound5
theorem delta833 : Nat.count Nat.Prime 11665735680+4835 ≤ Nat.count Nat.Prime 11665848113 := PositiveBatch11665222124To11665858560.bound6
theorem delta834 : Nat.count Nat.Prime 11665848113+439 ≤ Nat.count Nat.Prime 11665858560 := PositiveBatch11665222124To11665858560.bound7
theorem delta835 : Nat.count Nat.Prime 11665858560+701 ≤ Nat.count Nat.Prime 11665875332 := PositiveBatch11665858560To11666472960.bound0
theorem delta836 : Nat.count Nat.Prime 11665875332+4593 ≤ Nat.count Nat.Prime 11665981440 := PositiveBatch11665858560To11666472960.bound1
theorem delta837 : Nat.count Nat.Prime 11665981440+5287 ≤ Nat.count Nat.Prime 11666104320 := PositiveBatch11665858560To11666472960.bound2
theorem delta838 : Nat.count Nat.Prime 11666104320+5268 ≤ Nat.count Nat.Prime 11666227200 := PositiveBatch11665858560To11666472960.bound3
theorem delta839 : Nat.count Nat.Prime 11666227200+4799 ≤ Nat.count Nat.Prime 11666338065 := PositiveBatch11665858560To11666472960.bound4
theorem delta840 : Nat.count Nat.Prime 11666338065+529 ≤ Nat.count Nat.Prime 11666350080 := PositiveBatch11665858560To11666472960.bound5
theorem delta841 : Nat.count Nat.Prime 11666350080+3075 ≤ Nat.count Nat.Prime 11666419728 := PositiveBatch11665858560To11666472960.bound6
theorem delta842 : Nat.count Nat.Prime 11666419728+2302 ≤ Nat.count Nat.Prime 11666472960 := PositiveBatch11665858560To11666472960.bound7
theorem delta843 : Nat.count Nat.Prime 11666472960+5393 ≤ Nat.count Nat.Prime 11666595840 := PositiveBatch11666472960To11666841600.bound0
theorem delta844 : Nat.count Nat.Prime 11666595840+5314 ≤ Nat.count Nat.Prime 11666718720 := PositiveBatch11666472960To11666841600.bound1
theorem delta845 : Nat.count Nat.Prime 11666718720+1195 ≤ Nat.count Nat.Prime 11666746390 := PositiveBatch11666472960To11666841600.bound2
theorem delta846 : Nat.count Nat.Prime 11666746390+4078 ≤ Nat.count Nat.Prime 11666841600 := PositiveBatch11666472960To11666841600.bound3
theorem b832_834 : Nat.count Nat.Prime 11665612800+10114 ≤ Nat.count Nat.Prime 11665848113 :=
  join_positive_delta (a:=11665612800) (b:=11665735680) (c:=11665848113) (u:=5279) (v:=4835) (w:=10114) delta832 delta833 (by decide)
theorem b834_836 : Nat.count Nat.Prime 11665848113+1140 ≤ Nat.count Nat.Prime 11665875332 :=
  join_positive_delta (a:=11665848113) (b:=11665858560) (c:=11665875332) (u:=439) (v:=701) (w:=1140) delta834 delta835 (by decide)
theorem b832_836 : Nat.count Nat.Prime 11665612800+11254 ≤ Nat.count Nat.Prime 11665875332 :=
  join_positive_delta (a:=11665612800) (b:=11665848113) (c:=11665875332) (u:=10114) (v:=1140) (w:=11254) b832_834 b834_836 (by decide)
theorem b836_838 : Nat.count Nat.Prime 11665875332+9880 ≤ Nat.count Nat.Prime 11666104320 :=
  join_positive_delta (a:=11665875332) (b:=11665981440) (c:=11666104320) (u:=4593) (v:=5287) (w:=9880) delta836 delta837 (by decide)
theorem b838_840 : Nat.count Nat.Prime 11666104320+10067 ≤ Nat.count Nat.Prime 11666338065 :=
  join_positive_delta (a:=11666104320) (b:=11666227200) (c:=11666338065) (u:=5268) (v:=4799) (w:=10067) delta838 delta839 (by decide)
theorem b836_840 : Nat.count Nat.Prime 11665875332+19947 ≤ Nat.count Nat.Prime 11666338065 :=
  join_positive_delta (a:=11665875332) (b:=11666104320) (c:=11666338065) (u:=9880) (v:=10067) (w:=19947) b836_838 b838_840 (by decide)
theorem b832_840 : Nat.count Nat.Prime 11665612800+31201 ≤ Nat.count Nat.Prime 11666338065 :=
  join_positive_delta (a:=11665612800) (b:=11665875332) (c:=11666338065) (u:=11254) (v:=19947) (w:=31201) b832_836 b836_840 (by decide)
theorem b840_842 : Nat.count Nat.Prime 11666338065+3604 ≤ Nat.count Nat.Prime 11666419728 :=
  join_positive_delta (a:=11666338065) (b:=11666350080) (c:=11666419728) (u:=529) (v:=3075) (w:=3604) delta840 delta841 (by decide)
theorem b842_844 : Nat.count Nat.Prime 11666419728+7695 ≤ Nat.count Nat.Prime 11666595840 :=
  join_positive_delta (a:=11666419728) (b:=11666472960) (c:=11666595840) (u:=2302) (v:=5393) (w:=7695) delta842 delta843 (by decide)
theorem b840_844 : Nat.count Nat.Prime 11666338065+11299 ≤ Nat.count Nat.Prime 11666595840 :=
  join_positive_delta (a:=11666338065) (b:=11666419728) (c:=11666595840) (u:=3604) (v:=7695) (w:=11299) b840_842 b842_844 (by decide)
theorem b844_846 : Nat.count Nat.Prime 11666595840+6509 ≤ Nat.count Nat.Prime 11666746390 :=
  join_positive_delta (a:=11666595840) (b:=11666718720) (c:=11666746390) (u:=5314) (v:=1195) (w:=6509) delta844 delta845 (by decide)
theorem b844_847 : Nat.count Nat.Prime 11666595840+10587 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11666595840) (b:=11666746390) (c:=11666841600) (u:=6509) (v:=4078) (w:=10587) b844_846 delta846 (by decide)
theorem b840_847 : Nat.count Nat.Prime 11666338065+21886 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11666338065) (b:=11666595840) (c:=11666841600) (u:=11299) (v:=10587) (w:=21886) b840_844 b844_847 (by decide)
theorem b832_847 : Nat.count Nat.Prime 11665612800+53087 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11665612800) (b:=11666338065) (c:=11666841600) (u:=31201) (v:=21886) (w:=53087) b832_840 b840_847 (by decide)
end ConfirmedCensus11603927040To11666841600
