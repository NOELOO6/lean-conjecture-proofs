module
public import PrimeBatchCensus
import PositiveBatch13615841280To13616353786
import PositiveBatch13616353786To13616947200
import PositiveBatch13616947200To13617192960
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem delta6144 : Nat.count Nat.Prime 13615841280+5307 ≤ Nat.count Nat.Prime 13615964160 := PositiveBatch13615841280To13616353786.bound0
theorem delta6145 : Nat.count Nat.Prime 13615964160+795 ≤ Nat.count Nat.Prime 13615982986 := PositiveBatch13615841280To13616353786.bound1
theorem delta6146 : Nat.count Nat.Prime 13615982986+1611 ≤ Nat.count Nat.Prime 13616020065 := PositiveBatch13615841280To13616353786.bound2
theorem delta6147 : Nat.count Nat.Prime 13616020065+2847 ≤ Nat.count Nat.Prime 13616087040 := PositiveBatch13615841280To13616353786.bound3
theorem delta6148 : Nat.count Nat.Prime 13616087040+1905 ≤ Nat.count Nat.Prime 13616131304 := PositiveBatch13615841280To13616353786.bound4
theorem delta6149 : Nat.count Nat.Prime 13616131304+3329 ≤ Nat.count Nat.Prime 13616209920 := PositiveBatch13615841280To13616353786.bound5
theorem delta6150 : Nat.count Nat.Prime 13616209920+5264 ≤ Nat.count Nat.Prime 13616332800 := PositiveBatch13615841280To13616353786.bound6
theorem delta6151 : Nat.count Nat.Prime 13616332800+882 ≤ Nat.count Nat.Prime 13616353786 := PositiveBatch13615841280To13616353786.bound7
theorem delta6152 : Nat.count Nat.Prime 13616353786+4328 ≤ Nat.count Nat.Prime 13616455680 := PositiveBatch13616353786To13616947200.bound0
theorem delta6153 : Nat.count Nat.Prime 13616455680+3568 ≤ Nat.count Nat.Prime 13616539194 := PositiveBatch13616353786To13616947200.bound1
theorem delta6154 : Nat.count Nat.Prime 13616539194+1661 ≤ Nat.count Nat.Prime 13616578560 := PositiveBatch13616353786To13616947200.bound2
theorem delta6155 : Nat.count Nat.Prime 13616578560+5326 ≤ Nat.count Nat.Prime 13616701440 := PositiveBatch13616353786To13616947200.bound3
theorem delta6156 : Nat.count Nat.Prime 13616701440+2632 ≤ Nat.count Nat.Prime 13616761689 := PositiveBatch13616353786To13616947200.bound4
theorem delta6157 : Nat.count Nat.Prime 13616761689+2730 ≤ Nat.count Nat.Prime 13616824320 := PositiveBatch13616353786To13616947200.bound5
theorem delta6158 : Nat.count Nat.Prime 13616824320+3691 ≤ Nat.count Nat.Prime 13616910024 := PositiveBatch13616353786To13616947200.bound6
theorem delta6159 : Nat.count Nat.Prime 13616910024+1532 ≤ Nat.count Nat.Prime 13616947200 := PositiveBatch13616353786To13616947200.bound7
theorem delta6160 : Nat.count Nat.Prime 13616947200+5267 ≤ Nat.count Nat.Prime 13617070080 := PositiveBatch13616947200To13617192960.bound0
theorem delta6161 : Nat.count Nat.Prime 13617070080+5238 ≤ Nat.count Nat.Prime 13617192960 := PositiveBatch13616947200To13617192960.bound1
theorem b6144_6146 : Nat.count Nat.Prime 13615841280+6102 ≤ Nat.count Nat.Prime 13615982986 :=
  join_positive_delta (a:=13615841280) (b:=13615964160) (c:=13615982986) (u:=5307) (v:=795) (w:=6102) delta6144 delta6145 (by decide)
theorem b6144_6147 : Nat.count Nat.Prime 13615841280+7713 ≤ Nat.count Nat.Prime 13616020065 :=
  join_positive_delta (a:=13615841280) (b:=13615982986) (c:=13616020065) (u:=6102) (v:=1611) (w:=7713) b6144_6146 delta6146 (by decide)
theorem b6147_6149 : Nat.count Nat.Prime 13616020065+4752 ≤ Nat.count Nat.Prime 13616131304 :=
  join_positive_delta (a:=13616020065) (b:=13616087040) (c:=13616131304) (u:=2847) (v:=1905) (w:=4752) delta6147 delta6148 (by decide)
theorem b6144_6149 : Nat.count Nat.Prime 13615841280+12465 ≤ Nat.count Nat.Prime 13616131304 :=
  join_positive_delta (a:=13615841280) (b:=13616020065) (c:=13616131304) (u:=7713) (v:=4752) (w:=12465) b6144_6147 b6147_6149 (by decide)
theorem b6149_6151 : Nat.count Nat.Prime 13616131304+8593 ≤ Nat.count Nat.Prime 13616332800 :=
  join_positive_delta (a:=13616131304) (b:=13616209920) (c:=13616332800) (u:=3329) (v:=5264) (w:=8593) delta6149 delta6150 (by decide)
theorem b6151_6153 : Nat.count Nat.Prime 13616332800+5210 ≤ Nat.count Nat.Prime 13616455680 :=
  join_positive_delta (a:=13616332800) (b:=13616353786) (c:=13616455680) (u:=882) (v:=4328) (w:=5210) delta6151 delta6152 (by decide)
theorem b6149_6153 : Nat.count Nat.Prime 13616131304+13803 ≤ Nat.count Nat.Prime 13616455680 :=
  join_positive_delta (a:=13616131304) (b:=13616332800) (c:=13616455680) (u:=8593) (v:=5210) (w:=13803) b6149_6151 b6151_6153 (by decide)
theorem b6144_6153 : Nat.count Nat.Prime 13615841280+26268 ≤ Nat.count Nat.Prime 13616455680 :=
  join_positive_delta (a:=13615841280) (b:=13616131304) (c:=13616455680) (u:=12465) (v:=13803) (w:=26268) b6144_6149 b6149_6153 (by decide)
theorem b6153_6155 : Nat.count Nat.Prime 13616455680+5229 ≤ Nat.count Nat.Prime 13616578560 :=
  join_positive_delta (a:=13616455680) (b:=13616539194) (c:=13616578560) (u:=3568) (v:=1661) (w:=5229) delta6153 delta6154 (by decide)
theorem b6153_6156 : Nat.count Nat.Prime 13616455680+10555 ≤ Nat.count Nat.Prime 13616701440 :=
  join_positive_delta (a:=13616455680) (b:=13616578560) (c:=13616701440) (u:=5229) (v:=5326) (w:=10555) b6153_6155 delta6155 (by decide)
theorem b6156_6158 : Nat.count Nat.Prime 13616701440+5362 ≤ Nat.count Nat.Prime 13616824320 :=
  join_positive_delta (a:=13616701440) (b:=13616761689) (c:=13616824320) (u:=2632) (v:=2730) (w:=5362) delta6156 delta6157 (by decide)
theorem b6153_6158 : Nat.count Nat.Prime 13616455680+15917 ≤ Nat.count Nat.Prime 13616824320 :=
  join_positive_delta (a:=13616455680) (b:=13616701440) (c:=13616824320) (u:=10555) (v:=5362) (w:=15917) b6153_6156 b6156_6158 (by decide)
theorem b6158_6160 : Nat.count Nat.Prime 13616824320+5223 ≤ Nat.count Nat.Prime 13616947200 :=
  join_positive_delta (a:=13616824320) (b:=13616910024) (c:=13616947200) (u:=3691) (v:=1532) (w:=5223) delta6158 delta6159 (by decide)
theorem b6160_6162 : Nat.count Nat.Prime 13616947200+10505 ≤ Nat.count Nat.Prime 13617192960 :=
  join_positive_delta (a:=13616947200) (b:=13617070080) (c:=13617192960) (u:=5267) (v:=5238) (w:=10505) delta6160 delta6161 (by decide)
theorem b6158_6162 : Nat.count Nat.Prime 13616824320+15728 ≤ Nat.count Nat.Prime 13617192960 :=
  join_positive_delta (a:=13616824320) (b:=13616947200) (c:=13617192960) (u:=5223) (v:=10505) (w:=15728) b6158_6160 b6160_6162 (by decide)
theorem b6153_6162 : Nat.count Nat.Prime 13616455680+31645 ≤ Nat.count Nat.Prime 13617192960 :=
  join_positive_delta (a:=13616455680) (b:=13616824320) (c:=13617192960) (u:=15917) (v:=15728) (w:=31645) b6153_6158 b6158_6162 (by decide)
theorem b6144_6162 : Nat.count Nat.Prime 13615841280+57913 ≤ Nat.count Nat.Prime 13617192960 :=
  join_positive_delta (a:=13615841280) (b:=13616455680) (c:=13617192960) (u:=26268) (v:=31645) (w:=57913) b6144_6153 b6153_6162 (by decide)
end ConfirmedCensus13113876480To13617192960
