module
public import PrimeBatchCensus
import PositiveBatch11728265472To11728773120
import PositiveBatch11728773120To11729264640
import PositiveBatch11729264640To11729756160
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11666841600To11729756160
theorem delta832 : Nat.count Nat.Prime 11728527360+2940 ≤ Nat.count Nat.Prime 11728595607 := PositiveBatch11728265472To11728773120.bound4
theorem delta833 : Nat.count Nat.Prime 11728595607+2397 ≤ Nat.count Nat.Prime 11728650240 := PositiveBatch11728265472To11728773120.bound5
theorem delta834 : Nat.count Nat.Prime 11728650240+18 ≤ Nat.count Nat.Prime 11728650631 := PositiveBatch11728265472To11728773120.bound6
theorem delta835 : Nat.count Nat.Prime 11728650631+5324 ≤ Nat.count Nat.Prime 11728773120 := PositiveBatch11728265472To11728773120.bound7
theorem delta836 : Nat.count Nat.Prime 11728773120+5354 ≤ Nat.count Nat.Prime 11728896000 := PositiveBatch11728773120To11729264640.bound0
theorem delta837 : Nat.count Nat.Prime 11728896000+3678 ≤ Nat.count Nat.Prime 11728980787 := PositiveBatch11728773120To11729264640.bound1
theorem delta838 : Nat.count Nat.Prime 11728980787+1622 ≤ Nat.count Nat.Prime 11729018880 := PositiveBatch11728773120To11729264640.bound2
theorem delta839 : Nat.count Nat.Prime 11729018880+1962 ≤ Nat.count Nat.Prime 11729063329 := PositiveBatch11728773120To11729264640.bound3
theorem delta840 : Nat.count Nat.Prime 11729063329+1179 ≤ Nat.count Nat.Prime 11729090843 := PositiveBatch11728773120To11729264640.bound4
theorem delta841 : Nat.count Nat.Prime 11729090843+2169 ≤ Nat.count Nat.Prime 11729141760 := PositiveBatch11728773120To11729264640.bound5
theorem delta842 : Nat.count Nat.Prime 11729141760+4894 ≤ Nat.count Nat.Prime 11729255932 := PositiveBatch11728773120To11729264640.bound6
theorem delta843 : Nat.count Nat.Prime 11729255932+374 ≤ Nat.count Nat.Prime 11729264640 := PositiveBatch11728773120To11729264640.bound7
theorem delta844 : Nat.count Nat.Prime 11729264640+3280 ≤ Nat.count Nat.Prime 11729338478 := PositiveBatch11729264640To11729756160.bound0
theorem delta845 : Nat.count Nat.Prime 11729338478+2148 ≤ Nat.count Nat.Prime 11729387520 := PositiveBatch11729264640To11729756160.bound1
theorem delta846 : Nat.count Nat.Prime 11729387520+255 ≤ Nat.count Nat.Prime 11729393509 := PositiveBatch11729264640To11729756160.bound2
theorem delta847 : Nat.count Nat.Prime 11729393509+1128 ≤ Nat.count Nat.Prime 11729421025 := PositiveBatch11729264640To11729756160.bound3
theorem delta848 : Nat.count Nat.Prime 11729421025+3884 ≤ Nat.count Nat.Prime 11729510400 := PositiveBatch11729264640To11729756160.bound4
theorem delta849 : Nat.count Nat.Prime 11729510400+5266 ≤ Nat.count Nat.Prime 11729633280 := PositiveBatch11729264640To11729756160.bound5
theorem delta850 : Nat.count Nat.Prime 11729633280+5352 ≤ Nat.count Nat.Prime 11729756160 := PositiveBatch11729264640To11729756160.bound6
theorem b832_834 : Nat.count Nat.Prime 11728527360+5337 ≤ Nat.count Nat.Prime 11728650240 :=
  join_positive_delta (a:=11728527360) (b:=11728595607) (c:=11728650240) (u:=2940) (v:=2397) (w:=5337) delta832 delta833 (by decide)
theorem b832_835 : Nat.count Nat.Prime 11728527360+5355 ≤ Nat.count Nat.Prime 11728650631 :=
  join_positive_delta (a:=11728527360) (b:=11728650240) (c:=11728650631) (u:=5337) (v:=18) (w:=5355) b832_834 delta834 (by decide)
theorem b835_837 : Nat.count Nat.Prime 11728650631+10678 ≤ Nat.count Nat.Prime 11728896000 :=
  join_positive_delta (a:=11728650631) (b:=11728773120) (c:=11728896000) (u:=5324) (v:=5354) (w:=10678) delta835 delta836 (by decide)
theorem b832_837 : Nat.count Nat.Prime 11728527360+16033 ≤ Nat.count Nat.Prime 11728896000 :=
  join_positive_delta (a:=11728527360) (b:=11728650631) (c:=11728896000) (u:=5355) (v:=10678) (w:=16033) b832_835 b835_837 (by decide)
theorem b837_839 : Nat.count Nat.Prime 11728896000+5300 ≤ Nat.count Nat.Prime 11729018880 :=
  join_positive_delta (a:=11728896000) (b:=11728980787) (c:=11729018880) (u:=3678) (v:=1622) (w:=5300) delta837 delta838 (by decide)
theorem b837_840 : Nat.count Nat.Prime 11728896000+7262 ≤ Nat.count Nat.Prime 11729063329 :=
  join_positive_delta (a:=11728896000) (b:=11729018880) (c:=11729063329) (u:=5300) (v:=1962) (w:=7262) b837_839 delta839 (by decide)
theorem b840_842 : Nat.count Nat.Prime 11729063329+3348 ≤ Nat.count Nat.Prime 11729141760 :=
  join_positive_delta (a:=11729063329) (b:=11729090843) (c:=11729141760) (u:=1179) (v:=2169) (w:=3348) delta840 delta841 (by decide)
theorem b837_842 : Nat.count Nat.Prime 11728896000+10610 ≤ Nat.count Nat.Prime 11729141760 :=
  join_positive_delta (a:=11728896000) (b:=11729063329) (c:=11729141760) (u:=7262) (v:=3348) (w:=10610) b837_840 b840_842 (by decide)
theorem b832_842 : Nat.count Nat.Prime 11728527360+26643 ≤ Nat.count Nat.Prime 11729141760 :=
  join_positive_delta (a:=11728527360) (b:=11728896000) (c:=11729141760) (u:=16033) (v:=10610) (w:=26643) b832_837 b837_842 (by decide)
theorem b842_844 : Nat.count Nat.Prime 11729141760+5268 ≤ Nat.count Nat.Prime 11729264640 :=
  join_positive_delta (a:=11729141760) (b:=11729255932) (c:=11729264640) (u:=4894) (v:=374) (w:=5268) delta842 delta843 (by decide)
theorem b842_845 : Nat.count Nat.Prime 11729141760+8548 ≤ Nat.count Nat.Prime 11729338478 :=
  join_positive_delta (a:=11729141760) (b:=11729264640) (c:=11729338478) (u:=5268) (v:=3280) (w:=8548) b842_844 delta844 (by decide)
theorem b845_847 : Nat.count Nat.Prime 11729338478+2403 ≤ Nat.count Nat.Prime 11729393509 :=
  join_positive_delta (a:=11729338478) (b:=11729387520) (c:=11729393509) (u:=2148) (v:=255) (w:=2403) delta845 delta846 (by decide)
theorem b842_847 : Nat.count Nat.Prime 11729141760+10951 ≤ Nat.count Nat.Prime 11729393509 :=
  join_positive_delta (a:=11729141760) (b:=11729338478) (c:=11729393509) (u:=8548) (v:=2403) (w:=10951) b842_845 b845_847 (by decide)
theorem b847_849 : Nat.count Nat.Prime 11729393509+5012 ≤ Nat.count Nat.Prime 11729510400 :=
  join_positive_delta (a:=11729393509) (b:=11729421025) (c:=11729510400) (u:=1128) (v:=3884) (w:=5012) delta847 delta848 (by decide)
theorem b849_851 : Nat.count Nat.Prime 11729510400+10618 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11729510400) (b:=11729633280) (c:=11729756160) (u:=5266) (v:=5352) (w:=10618) delta849 delta850 (by decide)
theorem b847_851 : Nat.count Nat.Prime 11729393509+15630 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11729393509) (b:=11729510400) (c:=11729756160) (u:=5012) (v:=10618) (w:=15630) b847_849 b849_851 (by decide)
theorem b842_851 : Nat.count Nat.Prime 11729141760+26581 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11729141760) (b:=11729393509) (c:=11729756160) (u:=10951) (v:=15630) (w:=26581) b842_847 b847_851 (by decide)
theorem b832_851 : Nat.count Nat.Prime 11728527360+53224 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11728527360) (b:=11729141760) (c:=11729756160) (u:=26643) (v:=26581) (w:=53224) b832_842 b842_851 (by decide)
end ConfirmedCensus11666841600To11729756160
