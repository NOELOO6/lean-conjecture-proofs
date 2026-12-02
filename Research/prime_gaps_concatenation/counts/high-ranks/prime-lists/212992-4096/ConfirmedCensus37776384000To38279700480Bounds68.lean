module
public import PrimeBatchCensus
import PositiveBatch38277611520To38278594560
import PositiveBatch38278594560To38279454720
import PositiveBatch38279454720To38279700480
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37776384000To38279700480
theorem delta4352 : Nat.count Nat.Prime 38277857280+5002 ≤ Nat.count Nat.Prime 38277980160 := PositiveBatch38277611520To38278594560.bound2
theorem delta4353 : Nat.count Nat.Prime 38277980160+5031 ≤ Nat.count Nat.Prime 38278103040 := PositiveBatch38277611520To38278594560.bound3
theorem delta4354 : Nat.count Nat.Prime 38278103040+4994 ≤ Nat.count Nat.Prime 38278225920 := PositiveBatch38277611520To38278594560.bound4
theorem delta4355 : Nat.count Nat.Prime 38278225920+5098 ≤ Nat.count Nat.Prime 38278348800 := PositiveBatch38277611520To38278594560.bound5
theorem delta4356 : Nat.count Nat.Prime 38278348800+5043 ≤ Nat.count Nat.Prime 38278471680 := PositiveBatch38277611520To38278594560.bound6
theorem delta4357 : Nat.count Nat.Prime 38278471680+4949 ≤ Nat.count Nat.Prime 38278594560 := PositiveBatch38277611520To38278594560.bound7
theorem delta4358 : Nat.count Nat.Prime 38278594560+5003 ≤ Nat.count Nat.Prime 38278717440 := PositiveBatch38278594560To38279454720.bound0
theorem delta4359 : Nat.count Nat.Prime 38278717440+4593 ≤ Nat.count Nat.Prime 38278830659 := PositiveBatch38278594560To38279454720.bound1
theorem delta4360 : Nat.count Nat.Prime 38278830659+398 ≤ Nat.count Nat.Prime 38278840320 := PositiveBatch38278594560To38279454720.bound2
theorem delta4361 : Nat.count Nat.Prime 38278840320+5111 ≤ Nat.count Nat.Prime 38278963200 := PositiveBatch38278594560To38279454720.bound3
theorem delta4362 : Nat.count Nat.Prime 38278963200+5034 ≤ Nat.count Nat.Prime 38279086080 := PositiveBatch38278594560To38279454720.bound4
theorem delta4363 : Nat.count Nat.Prime 38279086080+5098 ≤ Nat.count Nat.Prime 38279208960 := PositiveBatch38278594560To38279454720.bound5
theorem delta4364 : Nat.count Nat.Prime 38279208960+4956 ≤ Nat.count Nat.Prime 38279331840 := PositiveBatch38278594560To38279454720.bound6
theorem delta4365 : Nat.count Nat.Prime 38279331840+4999 ≤ Nat.count Nat.Prime 38279454720 := PositiveBatch38278594560To38279454720.bound7
theorem delta4366 : Nat.count Nat.Prime 38279454720+4960 ≤ Nat.count Nat.Prime 38279577600 := PositiveBatch38279454720To38279700480.bound0
theorem delta4367 : Nat.count Nat.Prime 38279577600+5085 ≤ Nat.count Nat.Prime 38279700480 := PositiveBatch38279454720To38279700480.bound1
theorem b4352_4354 : Nat.count Nat.Prime 38277857280+10033 ≤ Nat.count Nat.Prime 38278103040 :=
  join_positive_delta (a:=38277857280) (b:=38277980160) (c:=38278103040) (u:=5002) (v:=5031) (w:=10033) delta4352 delta4353 (by decide)
theorem b4354_4356 : Nat.count Nat.Prime 38278103040+10092 ≤ Nat.count Nat.Prime 38278348800 :=
  join_positive_delta (a:=38278103040) (b:=38278225920) (c:=38278348800) (u:=4994) (v:=5098) (w:=10092) delta4354 delta4355 (by decide)
theorem b4352_4356 : Nat.count Nat.Prime 38277857280+20125 ≤ Nat.count Nat.Prime 38278348800 :=
  join_positive_delta (a:=38277857280) (b:=38278103040) (c:=38278348800) (u:=10033) (v:=10092) (w:=20125) b4352_4354 b4354_4356 (by decide)
theorem b4356_4358 : Nat.count Nat.Prime 38278348800+9992 ≤ Nat.count Nat.Prime 38278594560 :=
  join_positive_delta (a:=38278348800) (b:=38278471680) (c:=38278594560) (u:=5043) (v:=4949) (w:=9992) delta4356 delta4357 (by decide)
theorem b4358_4360 : Nat.count Nat.Prime 38278594560+9596 ≤ Nat.count Nat.Prime 38278830659 :=
  join_positive_delta (a:=38278594560) (b:=38278717440) (c:=38278830659) (u:=5003) (v:=4593) (w:=9596) delta4358 delta4359 (by decide)
theorem b4356_4360 : Nat.count Nat.Prime 38278348800+19588 ≤ Nat.count Nat.Prime 38278830659 :=
  join_positive_delta (a:=38278348800) (b:=38278594560) (c:=38278830659) (u:=9992) (v:=9596) (w:=19588) b4356_4358 b4358_4360 (by decide)
theorem b4352_4360 : Nat.count Nat.Prime 38277857280+39713 ≤ Nat.count Nat.Prime 38278830659 :=
  join_positive_delta (a:=38277857280) (b:=38278348800) (c:=38278830659) (u:=20125) (v:=19588) (w:=39713) b4352_4356 b4356_4360 (by decide)
theorem b4360_4362 : Nat.count Nat.Prime 38278830659+5509 ≤ Nat.count Nat.Prime 38278963200 :=
  join_positive_delta (a:=38278830659) (b:=38278840320) (c:=38278963200) (u:=398) (v:=5111) (w:=5509) delta4360 delta4361 (by decide)
theorem b4362_4364 : Nat.count Nat.Prime 38278963200+10132 ≤ Nat.count Nat.Prime 38279208960 :=
  join_positive_delta (a:=38278963200) (b:=38279086080) (c:=38279208960) (u:=5034) (v:=5098) (w:=10132) delta4362 delta4363 (by decide)
theorem b4360_4364 : Nat.count Nat.Prime 38278830659+15641 ≤ Nat.count Nat.Prime 38279208960 :=
  join_positive_delta (a:=38278830659) (b:=38278963200) (c:=38279208960) (u:=5509) (v:=10132) (w:=15641) b4360_4362 b4362_4364 (by decide)
theorem b4364_4366 : Nat.count Nat.Prime 38279208960+9955 ≤ Nat.count Nat.Prime 38279454720 :=
  join_positive_delta (a:=38279208960) (b:=38279331840) (c:=38279454720) (u:=4956) (v:=4999) (w:=9955) delta4364 delta4365 (by decide)
theorem b4366_4368 : Nat.count Nat.Prime 38279454720+10045 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38279454720) (b:=38279577600) (c:=38279700480) (u:=4960) (v:=5085) (w:=10045) delta4366 delta4367 (by decide)
theorem b4364_4368 : Nat.count Nat.Prime 38279208960+20000 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38279208960) (b:=38279454720) (c:=38279700480) (u:=9955) (v:=10045) (w:=20000) b4364_4366 b4366_4368 (by decide)
theorem b4360_4368 : Nat.count Nat.Prime 38278830659+35641 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38278830659) (b:=38279208960) (c:=38279700480) (u:=15641) (v:=20000) (w:=35641) b4360_4364 b4364_4368 (by decide)
theorem b4352_4368 : Nat.count Nat.Prime 38277857280+75354 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38277857280) (b:=38278830659) (c:=38279700480) (u:=39713) (v:=35641) (w:=75354) b4352_4360 b4360_4368 (by decide)
end ConfirmedCensus37776384000To38279700480
