module
public import PrimeBatchCensus
import PositiveBatch21668143712To21669027840
import PositiveBatch21669027840To21669888000
import PositiveBatch21669888000To21670256640
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem delta4928 : Nat.count Nat.Prime 21668143712+971 ≤ Nat.count Nat.Prime 21668167680 := PositiveBatch21668143712To21669027840.bound0
theorem delta4929 : Nat.count Nat.Prime 21668167680+5186 ≤ Nat.count Nat.Prime 21668290560 := PositiveBatch21668143712To21669027840.bound1
theorem delta4930 : Nat.count Nat.Prime 21668290560+5174 ≤ Nat.count Nat.Prime 21668413440 := PositiveBatch21668143712To21669027840.bound2
theorem delta4931 : Nat.count Nat.Prime 21668413440+5181 ≤ Nat.count Nat.Prime 21668536320 := PositiveBatch21668143712To21669027840.bound3
theorem delta4932 : Nat.count Nat.Prime 21668536320+5152 ≤ Nat.count Nat.Prime 21668659200 := PositiveBatch21668143712To21669027840.bound4
theorem delta4933 : Nat.count Nat.Prime 21668659200+5151 ≤ Nat.count Nat.Prime 21668782080 := PositiveBatch21668143712To21669027840.bound5
theorem delta4934 : Nat.count Nat.Prime 21668782080+5192 ≤ Nat.count Nat.Prime 21668904960 := PositiveBatch21668143712To21669027840.bound6
theorem delta4935 : Nat.count Nat.Prime 21668904960+5221 ≤ Nat.count Nat.Prime 21669027840 := PositiveBatch21668143712To21669027840.bound7
theorem delta4936 : Nat.count Nat.Prime 21669027840+5089 ≤ Nat.count Nat.Prime 21669150720 := PositiveBatch21669027840To21669888000.bound0
theorem delta4937 : Nat.count Nat.Prime 21669150720+5086 ≤ Nat.count Nat.Prime 21669273600 := PositiveBatch21669027840To21669888000.bound1
theorem delta4938 : Nat.count Nat.Prime 21669273600+5188 ≤ Nat.count Nat.Prime 21669396480 := PositiveBatch21669027840To21669888000.bound2
theorem delta4939 : Nat.count Nat.Prime 21669396480+2557 ≤ Nat.count Nat.Prime 21669458416 := PositiveBatch21669027840To21669888000.bound3
theorem delta4940 : Nat.count Nat.Prime 21669458416+2582 ≤ Nat.count Nat.Prime 21669519360 := PositiveBatch21669027840To21669888000.bound4
theorem delta4941 : Nat.count Nat.Prime 21669519360+5217 ≤ Nat.count Nat.Prime 21669642240 := PositiveBatch21669027840To21669888000.bound5
theorem delta4942 : Nat.count Nat.Prime 21669642240+5115 ≤ Nat.count Nat.Prime 21669765120 := PositiveBatch21669027840To21669888000.bound6
theorem delta4943 : Nat.count Nat.Prime 21669765120+5148 ≤ Nat.count Nat.Prime 21669888000 := PositiveBatch21669027840To21669888000.bound7
theorem delta4944 : Nat.count Nat.Prime 21669888000+5246 ≤ Nat.count Nat.Prime 21670010880 := PositiveBatch21669888000To21670256640.bound0
theorem delta4945 : Nat.count Nat.Prime 21670010880+472 ≤ Nat.count Nat.Prime 21670021909 := PositiveBatch21669888000To21670256640.bound1
theorem delta4946 : Nat.count Nat.Prime 21670021909+4758 ≤ Nat.count Nat.Prime 21670133760 := PositiveBatch21669888000To21670256640.bound2
theorem delta4947 : Nat.count Nat.Prime 21670133760+5194 ≤ Nat.count Nat.Prime 21670256640 := PositiveBatch21669888000To21670256640.bound3
theorem b4928_4930 : Nat.count Nat.Prime 21668143712+6157 ≤ Nat.count Nat.Prime 21668290560 :=
  join_positive_delta (a:=21668143712) (b:=21668167680) (c:=21668290560) (u:=971) (v:=5186) (w:=6157) delta4928 delta4929 (by decide)
theorem b4928_4931 : Nat.count Nat.Prime 21668143712+11331 ≤ Nat.count Nat.Prime 21668413440 :=
  join_positive_delta (a:=21668143712) (b:=21668290560) (c:=21668413440) (u:=6157) (v:=5174) (w:=11331) b4928_4930 delta4930 (by decide)
theorem b4931_4933 : Nat.count Nat.Prime 21668413440+10333 ≤ Nat.count Nat.Prime 21668659200 :=
  join_positive_delta (a:=21668413440) (b:=21668536320) (c:=21668659200) (u:=5181) (v:=5152) (w:=10333) delta4931 delta4932 (by decide)
theorem b4928_4933 : Nat.count Nat.Prime 21668143712+21664 ≤ Nat.count Nat.Prime 21668659200 :=
  join_positive_delta (a:=21668143712) (b:=21668413440) (c:=21668659200) (u:=11331) (v:=10333) (w:=21664) b4928_4931 b4931_4933 (by decide)
theorem b4933_4935 : Nat.count Nat.Prime 21668659200+10343 ≤ Nat.count Nat.Prime 21668904960 :=
  join_positive_delta (a:=21668659200) (b:=21668782080) (c:=21668904960) (u:=5151) (v:=5192) (w:=10343) delta4933 delta4934 (by decide)
theorem b4933_4936 : Nat.count Nat.Prime 21668659200+15564 ≤ Nat.count Nat.Prime 21669027840 :=
  join_positive_delta (a:=21668659200) (b:=21668904960) (c:=21669027840) (u:=10343) (v:=5221) (w:=15564) b4933_4935 delta4935 (by decide)
theorem b4936_4938 : Nat.count Nat.Prime 21669027840+10175 ≤ Nat.count Nat.Prime 21669273600 :=
  join_positive_delta (a:=21669027840) (b:=21669150720) (c:=21669273600) (u:=5089) (v:=5086) (w:=10175) delta4936 delta4937 (by decide)
theorem b4933_4938 : Nat.count Nat.Prime 21668659200+25739 ≤ Nat.count Nat.Prime 21669273600 :=
  join_positive_delta (a:=21668659200) (b:=21669027840) (c:=21669273600) (u:=15564) (v:=10175) (w:=25739) b4933_4936 b4936_4938 (by decide)
theorem b4928_4938 : Nat.count Nat.Prime 21668143712+47403 ≤ Nat.count Nat.Prime 21669273600 :=
  join_positive_delta (a:=21668143712) (b:=21668659200) (c:=21669273600) (u:=21664) (v:=25739) (w:=47403) b4928_4933 b4933_4938 (by decide)
theorem b4938_4940 : Nat.count Nat.Prime 21669273600+7745 ≤ Nat.count Nat.Prime 21669458416 :=
  join_positive_delta (a:=21669273600) (b:=21669396480) (c:=21669458416) (u:=5188) (v:=2557) (w:=7745) delta4938 delta4939 (by decide)
theorem b4938_4941 : Nat.count Nat.Prime 21669273600+10327 ≤ Nat.count Nat.Prime 21669519360 :=
  join_positive_delta (a:=21669273600) (b:=21669458416) (c:=21669519360) (u:=7745) (v:=2582) (w:=10327) b4938_4940 delta4940 (by decide)
theorem b4941_4943 : Nat.count Nat.Prime 21669519360+10332 ≤ Nat.count Nat.Prime 21669765120 :=
  join_positive_delta (a:=21669519360) (b:=21669642240) (c:=21669765120) (u:=5217) (v:=5115) (w:=10332) delta4941 delta4942 (by decide)
theorem b4938_4943 : Nat.count Nat.Prime 21669273600+20659 ≤ Nat.count Nat.Prime 21669765120 :=
  join_positive_delta (a:=21669273600) (b:=21669519360) (c:=21669765120) (u:=10327) (v:=10332) (w:=20659) b4938_4941 b4941_4943 (by decide)
theorem b4943_4945 : Nat.count Nat.Prime 21669765120+10394 ≤ Nat.count Nat.Prime 21670010880 :=
  join_positive_delta (a:=21669765120) (b:=21669888000) (c:=21670010880) (u:=5148) (v:=5246) (w:=10394) delta4943 delta4944 (by decide)
theorem b4943_4946 : Nat.count Nat.Prime 21669765120+10866 ≤ Nat.count Nat.Prime 21670021909 :=
  join_positive_delta (a:=21669765120) (b:=21670010880) (c:=21670021909) (u:=10394) (v:=472) (w:=10866) b4943_4945 delta4945 (by decide)
theorem b4946_4948 : Nat.count Nat.Prime 21670021909+9952 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21670021909) (b:=21670133760) (c:=21670256640) (u:=4758) (v:=5194) (w:=9952) delta4946 delta4947 (by decide)
theorem b4943_4948 : Nat.count Nat.Prime 21669765120+20818 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21669765120) (b:=21670021909) (c:=21670256640) (u:=10866) (v:=9952) (w:=20818) b4943_4946 b4946_4948 (by decide)
theorem b4938_4948 : Nat.count Nat.Prime 21669273600+41477 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21669273600) (b:=21669765120) (c:=21670256640) (u:=20659) (v:=20818) (w:=41477) b4938_4943 b4943_4948 (by decide)
theorem b4928_4948 : Nat.count Nat.Prime 21668143712+88880 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21668143712) (b:=21669273600) (c:=21670256640) (u:=47403) (v:=41477) (w:=88880) b4928_4938 b4938_4948 (by decide)
end ConfirmedCensus21166940160To21670256640
