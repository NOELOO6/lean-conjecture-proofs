module
public import PrimeBatchCensus
import PositiveBatch15124439040To15125412357
import PositiveBatch15125412357To15126036480
import PositiveBatch15126036480To15126464810
import PositiveBatch15126464810To15127142400
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem delta5760 : Nat.count Nat.Prime 15125053440+5218 ≤ Nat.count Nat.Prime 15125176320 := PositiveBatch15124439040To15125412357.bound5
theorem delta5761 : Nat.count Nat.Prime 15125176320+5329 ≤ Nat.count Nat.Prime 15125299200 := PositiveBatch15124439040To15125412357.bound6
theorem delta5762 : Nat.count Nat.Prime 15125299200+4782 ≤ Nat.count Nat.Prime 15125412357 := PositiveBatch15124439040To15125412357.bound7
theorem delta5763 : Nat.count Nat.Prime 15125412357+432 ≤ Nat.count Nat.Prime 15125422080 := PositiveBatch15125412357To15126036480.bound0
theorem delta5764 : Nat.count Nat.Prime 15125422080+5242 ≤ Nat.count Nat.Prime 15125544960 := PositiveBatch15125412357To15126036480.bound1
theorem delta5765 : Nat.count Nat.Prime 15125544960+5300 ≤ Nat.count Nat.Prime 15125667840 := PositiveBatch15125412357To15126036480.bound2
theorem delta5766 : Nat.count Nat.Prime 15125667840+5258 ≤ Nat.count Nat.Prime 15125790720 := PositiveBatch15125412357To15126036480.bound3
theorem delta5767 : Nat.count Nat.Prime 15125790720+1434 ≤ Nat.count Nat.Prime 15125824169 := PositiveBatch15125412357To15126036480.bound4
theorem delta5768 : Nat.count Nat.Prime 15125824169+3863 ≤ Nat.count Nat.Prime 15125913600 := PositiveBatch15125412357To15126036480.bound5
theorem delta5769 : Nat.count Nat.Prime 15125913600+81 ≤ Nat.count Nat.Prime 15125915686 := PositiveBatch15125412357To15126036480.bound6
theorem delta5770 : Nat.count Nat.Prime 15125915686+5188 ≤ Nat.count Nat.Prime 15126036480 := PositiveBatch15125412357To15126036480.bound7
theorem delta5771 : Nat.count Nat.Prime 15126036480+2635 ≤ Nat.count Nat.Prime 15126098722 := PositiveBatch15126036480To15126464810.bound0
theorem delta5772 : Nat.count Nat.Prime 15126098722+2515 ≤ Nat.count Nat.Prime 15126159360 := PositiveBatch15126036480To15126464810.bound1
theorem delta5773 : Nat.count Nat.Prime 15126159360+3299 ≤ Nat.count Nat.Prime 15126236003 := PositiveBatch15126036480To15126464810.bound2
theorem delta5774 : Nat.count Nat.Prime 15126236003+1955 ≤ Nat.count Nat.Prime 15126282240 := PositiveBatch15126036480To15126464810.bound3
theorem delta5775 : Nat.count Nat.Prime 15126282240+1968 ≤ Nat.count Nat.Prime 15126327525 := PositiveBatch15126036480To15126464810.bound4
theorem delta5776 : Nat.count Nat.Prime 15126327525+1995 ≤ Nat.count Nat.Prime 15126373286 := PositiveBatch15126036480To15126464810.bound5
theorem delta5777 : Nat.count Nat.Prime 15126373286+1379 ≤ Nat.count Nat.Prime 15126405120 := PositiveBatch15126036480To15126464810.bound6
theorem delta5778 : Nat.count Nat.Prime 15126405120+2531 ≤ Nat.count Nat.Prime 15126464810 := PositiveBatch15126036480To15126464810.bound7
theorem delta5779 : Nat.count Nat.Prime 15126464810+2000 ≤ Nat.count Nat.Prime 15126510572 := PositiveBatch15126464810To15127142400.bound0
theorem delta5780 : Nat.count Nat.Prime 15126510572+735 ≤ Nat.count Nat.Prime 15126528000 := PositiveBatch15126464810To15127142400.bound1
theorem delta5781 : Nat.count Nat.Prime 15126528000+5272 ≤ Nat.count Nat.Prime 15126650880 := PositiveBatch15126464810To15127142400.bound2
theorem delta5782 : Nat.count Nat.Prime 15126650880+5226 ≤ Nat.count Nat.Prime 15126773760 := PositiveBatch15126464810To15127142400.bound3
theorem delta5783 : Nat.count Nat.Prime 15126773760+5240 ≤ Nat.count Nat.Prime 15126896640 := PositiveBatch15126464810To15127142400.bound4
theorem delta5784 : Nat.count Nat.Prime 15126896640+5220 ≤ Nat.count Nat.Prime 15127019520 := PositiveBatch15126464810To15127142400.bound5
theorem delta5785 : Nat.count Nat.Prime 15127019520+5256 ≤ Nat.count Nat.Prime 15127142400 := PositiveBatch15126464810To15127142400.bound6
theorem b5760_5762 : Nat.count Nat.Prime 15125053440+10547 ≤ Nat.count Nat.Prime 15125299200 :=
  join_positive_delta (a:=15125053440) (b:=15125176320) (c:=15125299200) (u:=5218) (v:=5329) (w:=10547) delta5760 delta5761 (by decide)
theorem b5762_5764 : Nat.count Nat.Prime 15125299200+5214 ≤ Nat.count Nat.Prime 15125422080 :=
  join_positive_delta (a:=15125299200) (b:=15125412357) (c:=15125422080) (u:=4782) (v:=432) (w:=5214) delta5762 delta5763 (by decide)
theorem b5760_5764 : Nat.count Nat.Prime 15125053440+15761 ≤ Nat.count Nat.Prime 15125422080 :=
  join_positive_delta (a:=15125053440) (b:=15125299200) (c:=15125422080) (u:=10547) (v:=5214) (w:=15761) b5760_5762 b5762_5764 (by decide)
theorem b5764_5766 : Nat.count Nat.Prime 15125422080+10542 ≤ Nat.count Nat.Prime 15125667840 :=
  join_positive_delta (a:=15125422080) (b:=15125544960) (c:=15125667840) (u:=5242) (v:=5300) (w:=10542) delta5764 delta5765 (by decide)
theorem b5764_5767 : Nat.count Nat.Prime 15125422080+15800 ≤ Nat.count Nat.Prime 15125790720 :=
  join_positive_delta (a:=15125422080) (b:=15125667840) (c:=15125790720) (u:=10542) (v:=5258) (w:=15800) b5764_5766 delta5766 (by decide)
theorem b5760_5767 : Nat.count Nat.Prime 15125053440+31561 ≤ Nat.count Nat.Prime 15125790720 :=
  join_positive_delta (a:=15125053440) (b:=15125422080) (c:=15125790720) (u:=15761) (v:=15800) (w:=31561) b5760_5764 b5764_5767 (by decide)
theorem b5767_5769 : Nat.count Nat.Prime 15125790720+5297 ≤ Nat.count Nat.Prime 15125913600 :=
  join_positive_delta (a:=15125790720) (b:=15125824169) (c:=15125913600) (u:=1434) (v:=3863) (w:=5297) delta5767 delta5768 (by decide)
theorem b5767_5770 : Nat.count Nat.Prime 15125790720+5378 ≤ Nat.count Nat.Prime 15125915686 :=
  join_positive_delta (a:=15125790720) (b:=15125913600) (c:=15125915686) (u:=5297) (v:=81) (w:=5378) b5767_5769 delta5769 (by decide)
theorem b5770_5772 : Nat.count Nat.Prime 15125915686+7823 ≤ Nat.count Nat.Prime 15126098722 :=
  join_positive_delta (a:=15125915686) (b:=15126036480) (c:=15126098722) (u:=5188) (v:=2635) (w:=7823) delta5770 delta5771 (by decide)
theorem b5770_5773 : Nat.count Nat.Prime 15125915686+10338 ≤ Nat.count Nat.Prime 15126159360 :=
  join_positive_delta (a:=15125915686) (b:=15126098722) (c:=15126159360) (u:=7823) (v:=2515) (w:=10338) b5770_5772 delta5772 (by decide)
theorem b5767_5773 : Nat.count Nat.Prime 15125790720+15716 ≤ Nat.count Nat.Prime 15126159360 :=
  join_positive_delta (a:=15125790720) (b:=15125915686) (c:=15126159360) (u:=5378) (v:=10338) (w:=15716) b5767_5770 b5770_5773 (by decide)
theorem b5760_5773 : Nat.count Nat.Prime 15125053440+47277 ≤ Nat.count Nat.Prime 15126159360 :=
  join_positive_delta (a:=15125053440) (b:=15125790720) (c:=15126159360) (u:=31561) (v:=15716) (w:=47277) b5760_5767 b5767_5773 (by decide)
theorem b5773_5775 : Nat.count Nat.Prime 15126159360+5254 ≤ Nat.count Nat.Prime 15126282240 :=
  join_positive_delta (a:=15126159360) (b:=15126236003) (c:=15126282240) (u:=3299) (v:=1955) (w:=5254) delta5773 delta5774 (by decide)
theorem b5775_5777 : Nat.count Nat.Prime 15126282240+3963 ≤ Nat.count Nat.Prime 15126373286 :=
  join_positive_delta (a:=15126282240) (b:=15126327525) (c:=15126373286) (u:=1968) (v:=1995) (w:=3963) delta5775 delta5776 (by decide)
theorem b5773_5777 : Nat.count Nat.Prime 15126159360+9217 ≤ Nat.count Nat.Prime 15126373286 :=
  join_positive_delta (a:=15126159360) (b:=15126282240) (c:=15126373286) (u:=5254) (v:=3963) (w:=9217) b5773_5775 b5775_5777 (by decide)
theorem b5777_5779 : Nat.count Nat.Prime 15126373286+3910 ≤ Nat.count Nat.Prime 15126464810 :=
  join_positive_delta (a:=15126373286) (b:=15126405120) (c:=15126464810) (u:=1379) (v:=2531) (w:=3910) delta5777 delta5778 (by decide)
theorem b5777_5780 : Nat.count Nat.Prime 15126373286+5910 ≤ Nat.count Nat.Prime 15126510572 :=
  join_positive_delta (a:=15126373286) (b:=15126464810) (c:=15126510572) (u:=3910) (v:=2000) (w:=5910) b5777_5779 delta5779 (by decide)
theorem b5773_5780 : Nat.count Nat.Prime 15126159360+15127 ≤ Nat.count Nat.Prime 15126510572 :=
  join_positive_delta (a:=15126159360) (b:=15126373286) (c:=15126510572) (u:=9217) (v:=5910) (w:=15127) b5773_5777 b5777_5780 (by decide)
theorem b5780_5782 : Nat.count Nat.Prime 15126510572+6007 ≤ Nat.count Nat.Prime 15126650880 :=
  join_positive_delta (a:=15126510572) (b:=15126528000) (c:=15126650880) (u:=735) (v:=5272) (w:=6007) delta5780 delta5781 (by decide)
theorem b5780_5783 : Nat.count Nat.Prime 15126510572+11233 ≤ Nat.count Nat.Prime 15126773760 :=
  join_positive_delta (a:=15126510572) (b:=15126650880) (c:=15126773760) (u:=6007) (v:=5226) (w:=11233) b5780_5782 delta5782 (by decide)
theorem b5783_5785 : Nat.count Nat.Prime 15126773760+10460 ≤ Nat.count Nat.Prime 15127019520 :=
  join_positive_delta (a:=15126773760) (b:=15126896640) (c:=15127019520) (u:=5240) (v:=5220) (w:=10460) delta5783 delta5784 (by decide)
theorem b5783_5786 : Nat.count Nat.Prime 15126773760+15716 ≤ Nat.count Nat.Prime 15127142400 :=
  join_positive_delta (a:=15126773760) (b:=15127019520) (c:=15127142400) (u:=10460) (v:=5256) (w:=15716) b5783_5785 delta5785 (by decide)
theorem b5780_5786 : Nat.count Nat.Prime 15126510572+26949 ≤ Nat.count Nat.Prime 15127142400 :=
  join_positive_delta (a:=15126510572) (b:=15126773760) (c:=15127142400) (u:=11233) (v:=15716) (w:=26949) b5780_5783 b5783_5786 (by decide)
theorem b5773_5786 : Nat.count Nat.Prime 15126159360+42076 ≤ Nat.count Nat.Prime 15127142400 :=
  join_positive_delta (a:=15126159360) (b:=15126510572) (c:=15127142400) (u:=15127) (v:=26949) (w:=42076) b5773_5780 b5780_5786 (by decide)
theorem b5760_5786 : Nat.count Nat.Prime 15125053440+89353 ≤ Nat.count Nat.Prime 15127142400 :=
  join_positive_delta (a:=15125053440) (b:=15126159360) (c:=15127142400) (u:=47277) (v:=42076) (w:=89353) b5760_5773 b5773_5786 (by decide)
end ConfirmedCensus14623825920To15127142400
