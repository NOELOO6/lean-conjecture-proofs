module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c416 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162654720=677122306 :=
  positive_midpoint (a:=15160036930) (b:=15162654720) (c:=15165480960) (lo:=677010911) (mid:=677122306) (hi:=677242810) (u:=111395) (v:=120504) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161303040=677064828 :=
  positive_midpoint (a:=15160036930) (b:=15161303040) (c:=15162654720) (lo:=677010911) (mid:=677064828) (hi:=677122306) (u:=53917) (v:=57478) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160565760=677033398 :=
  positive_midpoint (a:=15160036930) (b:=15160565760) (c:=15161303040) (lo:=677010911) (mid:=677033398) (hi:=677064828) (u:=22487) (v:=31430) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160320000=677022999 :=
  positive_midpoint (a:=15160036930) (b:=15160320000) (c:=15160565760) (lo:=677010911) (mid:=677022999) (hi:=677033398) (u:=12088) (v:=10399) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160197120=677017692 :=
  positive_midpoint (a:=15160036930) (b:=15160197120) (c:=15160320000) (lo:=677010911) (mid:=677017692) (hi:=677022999) (u:=6781) (v:=5307) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160074240=677012504 :=
  positive_midpoint (a:=15160036930) (b:=15160074240) (c:=15160197120) (lo:=677010911) (mid:=677012504) (hi:=677017692) (u:=1593) (v:=5188) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160220794=677018678 :=
  positive_midpoint (a:=15160197120) (b:=15160220794) (c:=15160320000) (lo:=677017692) (mid:=677018678) (hi:=677022999) (u:=986) (v:=4321) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160450630=677028526 :=
  positive_midpoint (a:=15160320000) (b:=15160450630) (c:=15160565760) (lo:=677022999) (mid:=677028526) (hi:=677033398) (u:=5527) (v:=4872) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160442880=677028208 :=
  positive_midpoint (a:=15160320000) (b:=15160442880) (c:=15160450630) (lo:=677022999) (mid:=677028208) (hi:=677028526) (u:=5209) (v:=318) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160496598=677030463 :=
  positive_midpoint (a:=15160450630) (b:=15160496598) (c:=15160565760) (lo:=677028526) (mid:=677030463) (hi:=677033398) (u:=1937) (v:=2935) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160910322=677048078 :=
  positive_midpoint (a:=15160565760) (b:=15160910322) (c:=15161303040) (lo:=677033398) (mid:=677048078) (hi:=677064828) (u:=14680) (v:=16750) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160772412=677042214 :=
  positive_midpoint (a:=15160565760) (b:=15160772412) (c:=15160910322) (lo:=677033398) (mid:=677042214) (hi:=677048078) (u:=8816) (v:=5864) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160688640=677038659 :=
  positive_midpoint (a:=15160565760) (b:=15160688640) (c:=15160772412) (lo:=677033398) (mid:=677038659) (hi:=677042214) (u:=5261) (v:=3555) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160811520=677043883 :=
  positive_midpoint (a:=15160772412) (b:=15160811520) (c:=15160910322) (lo:=677042214) (mid:=677043883) (hi:=677048078) (u:=1669) (v:=4195) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161057280=677054384 :=
  positive_midpoint (a:=15160910322) (b:=15161057280) (c:=15161303040) (lo:=677048078) (mid:=677054384) (hi:=677064828) (u:=6306) (v:=10444) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160934400=677049152 :=
  positive_midpoint (a:=15160910322) (b:=15160934400) (c:=15161057280) (lo:=677048078) (mid:=677049152) (hi:=677054384) (u:=1074) (v:=5232) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161180160=677059601 :=
  positive_midpoint (a:=15161057280) (b:=15161180160) (c:=15161303040) (lo:=677054384) (mid:=677059601) (hi:=677064828) (u:=5217) (v:=5227) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162040320=677096247 :=
  positive_midpoint (a:=15161303040) (b:=15162040320) (c:=15162654720) (lo:=677064828) (mid:=677096247) (hi:=677122306) (u:=31419) (v:=26059) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161553938=677075586 :=
  positive_midpoint (a:=15161303040) (b:=15161553938) (c:=15162040320) (lo:=677064828) (mid:=677075586) (hi:=677096247) (u:=10758) (v:=20661) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161425920=677070113 :=
  positive_midpoint (a:=15161303040) (b:=15161425920) (c:=15161553938) (lo:=677064828) (mid:=677070113) (hi:=677075586) (u:=5285) (v:=5473) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161416016=677069676 :=
  positive_midpoint (a:=15161303040) (b:=15161416016) (c:=15161425920) (lo:=677064828) (mid:=677069676) (hi:=677070113) (u:=4848) (v:=437) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161548800=677075361 :=
  positive_midpoint (a:=15161425920) (b:=15161548800) (c:=15161553938) (lo:=677070113) (mid:=677075361) (hi:=677075586) (u:=5248) (v:=225) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161794560=677085884 :=
  positive_midpoint (a:=15161553938) (b:=15161794560) (c:=15162040320) (lo:=677075586) (mid:=677085884) (hi:=677096247) (u:=10298) (v:=10363) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161671680=677080658 :=
  positive_midpoint (a:=15161553938) (b:=15161671680) (c:=15161794560) (lo:=677075586) (mid:=677080658) (hi:=677085884) (u:=5072) (v:=5226) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15161917440=677091102 :=
  positive_midpoint (a:=15161794560) (b:=15161917440) (c:=15162040320) (lo:=677085884) (mid:=677091102) (hi:=677096247) (u:=5218) (v:=5145) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162289567=677106780 :=
  positive_midpoint (a:=15162040320) (b:=15162289567) (c:=15162654720) (lo:=677096247) (mid:=677106780) (hi:=677122306) (u:=10533) (v:=15526) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162163200=677101461 :=
  positive_midpoint (a:=15162040320) (b:=15162163200) (c:=15162289567) (lo:=677096247) (mid:=677101461) (hi:=677106780) (u:=5214) (v:=5319) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162105653=677099016 :=
  positive_midpoint (a:=15162040320) (b:=15162105653) (c:=15162163200) (lo:=677096247) (mid:=677099016) (hi:=677101461) (u:=2769) (v:=2445) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162286080=677106638 :=
  positive_midpoint (a:=15162163200) (b:=15162286080) (c:=15162289567) (lo:=677101461) (mid:=677106638) (hi:=677106780) (u:=5177) (v:=142) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162519465=677116582 :=
  positive_midpoint (a:=15162289567) (b:=15162519465) (c:=15162654720) (lo:=677106780) (mid:=677116582) (hi:=677122306) (u:=9802) (v:=5724) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162408960=677111851 :=
  positive_midpoint (a:=15162289567) (b:=15162408960) (c:=15162519465) (lo:=677106780) (mid:=677111851) (hi:=677116582) (u:=5071) (v:=4731) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162531840=677117115 :=
  positive_midpoint (a:=15162519465) (b:=15162531840) (c:=15162654720) (lo:=677116582) (mid:=677117115) (hi:=677122306) (u:=533) (v:=5191) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164006400=677179878 :=
  positive_midpoint (a:=15162654720) (b:=15164006400) (c:=15165480960) (lo:=677122306) (mid:=677179878) (hi:=677242810) (u:=57572) (v:=62932) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163269120=677148531 :=
  positive_midpoint (a:=15162654720) (b:=15163269120) (c:=15164006400) (lo:=677122306) (mid:=677148531) (hi:=677179878) (u:=26225) (v:=31347) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162979283=677136125 :=
  positive_midpoint (a:=15162654720) (b:=15162979283) (c:=15163269120) (lo:=677122306) (mid:=677136125) (hi:=677148531) (u:=13819) (v:=12406) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162777600=677127546 :=
  positive_midpoint (a:=15162654720) (b:=15162777600) (c:=15162979283) (lo:=677122306) (mid:=677127546) (hi:=677136125) (u:=5240) (v:=8579) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162703389=677124352 :=
  positive_midpoint (a:=15162654720) (b:=15162703389) (c:=15162777600) (lo:=677122306) (mid:=677124352) (hi:=677127546) (u:=2046) (v:=3194) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15162900480=677132778 :=
  positive_midpoint (a:=15162777600) (b:=15162900480) (c:=15162979283) (lo:=677127546) (mid:=677132778) (hi:=677136125) (u:=5232) (v:=3347) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163071250=677140063 :=
  positive_midpoint (a:=15162979283) (b:=15163071250) (c:=15163269120) (lo:=677136125) (mid:=677140063) (hi:=677148531) (u:=3938) (v:=8468) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163023360=677138057 :=
  positive_midpoint (a:=15162979283) (b:=15163023360) (c:=15163071250) (lo:=677136125) (mid:=677138057) (hi:=677140063) (u:=1932) (v:=2006) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163146240=677143233 :=
  positive_midpoint (a:=15163071250) (b:=15163146240) (c:=15163269120) (lo:=677140063) (mid:=677143233) (hi:=677148531) (u:=3170) (v:=5298) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163637760=677164205 :=
  positive_midpoint (a:=15163269120) (b:=15163637760) (c:=15164006400) (lo:=677148531) (mid:=677164205) (hi:=677179878) (u:=15674) (v:=15673) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163514880=677158960 :=
  positive_midpoint (a:=15163269120) (b:=15163514880) (c:=15163637760) (lo:=677148531) (mid:=677158960) (hi:=677164205) (u:=10429) (v:=5245) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163392000=677153749 :=
  positive_midpoint (a:=15163269120) (b:=15163392000) (c:=15163514880) (lo:=677148531) (mid:=677153749) (hi:=677158960) (u:=5218) (v:=5211) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163623075=677163562 :=
  positive_midpoint (a:=15163514880) (b:=15163623075) (c:=15163637760) (lo:=677158960) (mid:=677163562) (hi:=677164205) (u:=4602) (v:=643) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163761038=677169434 :=
  positive_midpoint (a:=15163637760) (b:=15163761038) (c:=15164006400) (lo:=677164205) (mid:=677169434) (hi:=677179878) (u:=5229) (v:=10444) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163760640=677169417 :=
  positive_midpoint (a:=15163637760) (b:=15163760640) (c:=15163761038) (lo:=677164205) (mid:=677169417) (hi:=677169434) (u:=5212) (v:=17) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15163883520=677174674 :=
  positive_midpoint (a:=15163761038) (b:=15163883520) (c:=15164006400) (lo:=677169434) (mid:=677174674) (hi:=677179878) (u:=5240) (v:=5204) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164743680=677211347 :=
  positive_midpoint (a:=15164006400) (b:=15164743680) (c:=15165480960) (lo:=677179878) (mid:=677211347) (hi:=677242810) (u:=31469) (v:=31463) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164375040=677195598 :=
  positive_midpoint (a:=15164006400) (b:=15164375040) (c:=15164743680) (lo:=677179878) (mid:=677195598) (hi:=677211347) (u:=15720) (v:=15749) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164129280=677185073 :=
  positive_midpoint (a:=15164006400) (b:=15164129280) (c:=15164375040) (lo:=677179878) (mid:=677185073) (hi:=677195598) (u:=5195) (v:=10525) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164082960=677183122 :=
  positive_midpoint (a:=15164006400) (b:=15164082960) (c:=15164129280) (lo:=677179878) (mid:=677183122) (hi:=677185073) (u:=3244) (v:=1951) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164252160=677190380 :=
  positive_midpoint (a:=15164129280) (b:=15164252160) (c:=15164375040) (lo:=677185073) (mid:=677190380) (hi:=677195598) (u:=5307) (v:=5218) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164497920=677200848 :=
  positive_midpoint (a:=15164375040) (b:=15164497920) (c:=15164743680) (lo:=677195598) (mid:=677200848) (hi:=677211347) (u:=5250) (v:=10499) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164450888=677198820 :=
  positive_midpoint (a:=15164375040) (b:=15164450888) (c:=15164497920) (lo:=677195598) (mid:=677198820) (hi:=677200848) (u:=3222) (v:=2028) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164620800=677206134 :=
  positive_midpoint (a:=15164497920) (b:=15164620800) (c:=15164743680) (lo:=677200848) (mid:=677206134) (hi:=677211347) (u:=5286) (v:=5213) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164989440=677221785 :=
  positive_midpoint (a:=15164743680) (b:=15164989440) (c:=15165480960) (lo:=677211347) (mid:=677221785) (hi:=677242810) (u:=10438) (v:=21025) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164864828=677216440 :=
  positive_midpoint (a:=15164743680) (b:=15164864828) (c:=15164989440) (lo:=677211347) (mid:=677216440) (hi:=677221785) (u:=5093) (v:=5345) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164772840=677212559 :=
  positive_midpoint (a:=15164743680) (b:=15164772840) (c:=15164864828) (lo:=677211347) (mid:=677212559) (hi:=677216440) (u:=1212) (v:=3881) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15164866560=677216509 :=
  positive_midpoint (a:=15164864828) (b:=15164866560) (c:=15164989440) (lo:=677216440) (mid:=677216509) (hi:=677221785) (u:=69) (v:=5276) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165235200=677232310 :=
  positive_midpoint (a:=15164989440) (b:=15165235200) (c:=15165480960) (lo:=677221785) (mid:=677232310) (hi:=677242810) (u:=10525) (v:=10500) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165112320=677227096 :=
  positive_midpoint (a:=15164989440) (b:=15165112320) (c:=15165235200) (lo:=677221785) (mid:=677227096) (hi:=677232310) (u:=5311) (v:=5214) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165358080=677237570 :=
  positive_midpoint (a:=15165235200) (b:=15165358080) (c:=15165480960) (lo:=677232310) (mid:=677237570) (hi:=677242810) (u:=5260) (v:=5240) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank659629FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160036929:ℕ).primeCounting=677010911 := c384 h0 h1
theorem rank659621FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160220793:ℕ).primeCounting=677018678 := c387 h0 h1
theorem rank659611FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160450629:ℕ).primeCounting=677028526 := c390 h0 h1
theorem rank659609FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160496597:ℕ).primeCounting=677030463 := c391 h0 h1
theorem rank659597FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160772411:ℕ).primeCounting=677042214 := c394 h0 h1
theorem rank659591FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15160910321:ℕ).primeCounting=677048078 := c396 h0 h1
theorem rank659569FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15161416015:ℕ).primeCounting=677069676 := c401 h0 h1
theorem rank659563FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15161553937:ℕ).primeCounting=677075586 := c404 h0 h1
theorem rank659539FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15162105652:ℕ).primeCounting=677099016 := c409 h0 h1
theorem rank659531FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15162289566:ℕ).primeCounting=677106780 := c412 h0 h1
theorem rank659521FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15162519464:ℕ).primeCounting=677116582 := c414 h0 h1
theorem rank659513FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15162703388:ℕ).primeCounting=677124352 := c417 h0 h1
theorem rank659501FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15162979282:ℕ).primeCounting=677136125 := c420 h0 h1
theorem rank659497FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15163071249:ℕ).primeCounting=677140063 := c422 h0 h1
theorem rank659473FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15163623074:ℕ).primeCounting=677163562 := c427 h0 h1
theorem rank659467FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15163761037:ℕ).primeCounting=677169434 := c430 h0 h1
theorem rank659453FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15164082959:ℕ).primeCounting=677183122 := c433 h0 h1
theorem rank659437FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15164450887:ℕ).primeCounting=677198820 := c437 h0 h1
theorem rank659423FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15164772839:ℕ).primeCounting=677212559 := c441 h0 h1
theorem rank659419FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15164864827:ℕ).primeCounting=677216440 := c442 h0 h1
end ConfirmedCensus15127142400To15630458880
