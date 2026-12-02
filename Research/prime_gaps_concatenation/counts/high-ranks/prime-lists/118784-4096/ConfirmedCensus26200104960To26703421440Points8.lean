module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c544 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258472960=1144493940 :=
  positive_midpoint (a:=26255155200) (b:=26258472960) (c:=26262036480) (lo:=1144355502) (mid:=1144493940) (hi:=1144642580) (u:=138438) (v:=148640) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256875520=1144427349 :=
  positive_midpoint (a:=26255155200) (b:=26256875520) (c:=26258472960) (lo:=1144355502) (mid:=1144427349) (hi:=1144493940) (u:=71847) (v:=66591) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255892480=1144386316 :=
  positive_midpoint (a:=26255155200) (b:=26255892480) (c:=26256875520) (lo:=1144355502) (mid:=1144386316) (hi:=1144427349) (u:=30814) (v:=41033) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255646720=1144376073 :=
  positive_midpoint (a:=26255155200) (b:=26255646720) (c:=26255892480) (lo:=1144355502) (mid:=1144376073) (hi:=1144386316) (u:=20571) (v:=10243) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255400960=1144365728 :=
  positive_midpoint (a:=26255155200) (b:=26255400960) (c:=26255646720) (lo:=1144355502) (mid:=1144365728) (hi:=1144376073) (u:=10226) (v:=10345) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255278080=1144360572 :=
  positive_midpoint (a:=26255155200) (b:=26255278080) (c:=26255400960) (lo:=1144355502) (mid:=1144360572) (hi:=1144365728) (u:=5070) (v:=5156) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255523840=1144370907 :=
  positive_midpoint (a:=26255400960) (b:=26255523840) (c:=26255646720) (lo:=1144365728) (mid:=1144370907) (hi:=1144376073) (u:=5179) (v:=5166) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255769600=1144381184 :=
  positive_midpoint (a:=26255646720) (b:=26255769600) (c:=26255892480) (lo:=1144376073) (mid:=1144381184) (hi:=1144386316) (u:=5111) (v:=5132) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255746727=1144380248 :=
  positive_midpoint (a:=26255646720) (b:=26255746727) (c:=26255769600) (lo:=1144376073) (mid:=1144380248) (hi:=1144381184) (u:=4175) (v:=936) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255884601=1144386000 :=
  positive_midpoint (a:=26255769600) (b:=26255884601) (c:=26255892480) (lo:=1144381184) (mid:=1144386000) (hi:=1144386316) (u:=4816) (v:=316) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256384000=1144406902 :=
  positive_midpoint (a:=26255892480) (b:=26256384000) (c:=26256875520) (lo:=1144386316) (mid:=1144406902) (hi:=1144427349) (u:=20586) (v:=20447) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256138240=1144396632 :=
  positive_midpoint (a:=26255892480) (b:=26256138240) (c:=26256384000) (lo:=1144386316) (mid:=1144396632) (hi:=1144406902) (u:=10316) (v:=10270) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256015360=1144391436 :=
  positive_midpoint (a:=26255892480) (b:=26256015360) (c:=26256138240) (lo:=1144386316) (mid:=1144391436) (hi:=1144396632) (u:=5120) (v:=5196) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256261120=1144401821 :=
  positive_midpoint (a:=26256138240) (b:=26256261120) (c:=26256384000) (lo:=1144396632) (mid:=1144401821) (hi:=1144406902) (u:=5189) (v:=5081) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256629760=1144417194 :=
  positive_midpoint (a:=26256384000) (b:=26256629760) (c:=26256875520) (lo:=1144406902) (mid:=1144417194) (hi:=1144427349) (u:=10292) (v:=10155) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256506880=1144412034 :=
  positive_midpoint (a:=26256384000) (b:=26256506880) (c:=26256629760) (lo:=1144406902) (mid:=1144412034) (hi:=1144417194) (u:=5132) (v:=5160) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256752640=1144422335 :=
  positive_midpoint (a:=26256629760) (b:=26256752640) (c:=26256875520) (lo:=1144417194) (mid:=1144422335) (hi:=1144427349) (u:=5141) (v:=5014) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257735680=1144463258 :=
  positive_midpoint (a:=26256875520) (b:=26257735680) (c:=26258472960) (lo:=1144427349) (mid:=1144463258) (hi:=1144493940) (u:=35909) (v:=30682) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257367040=1144447873 :=
  positive_midpoint (a:=26256875520) (b:=26257367040) (c:=26257735680) (lo:=1144427349) (mid:=1144447873) (hi:=1144463258) (u:=20524) (v:=15385) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257121280=1144437627 :=
  positive_midpoint (a:=26256875520) (b:=26257121280) (c:=26257367040) (lo:=1144427349) (mid:=1144437627) (hi:=1144447873) (u:=10278) (v:=10246) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26256998400=1144432457 :=
  positive_midpoint (a:=26256875520) (b:=26256998400) (c:=26257121280) (lo:=1144427349) (mid:=1144432457) (hi:=1144437627) (u:=5108) (v:=5170) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257244160=1144442779 :=
  positive_midpoint (a:=26257121280) (b:=26257244160) (c:=26257367040) (lo:=1144437627) (mid:=1144442779) (hi:=1144447873) (u:=5152) (v:=5094) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257539196=1144455074 :=
  positive_midpoint (a:=26257367040) (b:=26257539196) (c:=26257735680) (lo:=1144447873) (mid:=1144455074) (hi:=1144463258) (u:=7201) (v:=8184) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257489920=1144453039 :=
  positive_midpoint (a:=26257367040) (b:=26257489920) (c:=26257539196) (lo:=1144447873) (mid:=1144453039) (hi:=1144455074) (u:=5166) (v:=2035) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257612800=1144458130 :=
  positive_midpoint (a:=26257539196) (b:=26257612800) (c:=26257735680) (lo:=1144455074) (mid:=1144458130) (hi:=1144463258) (u:=3056) (v:=5128) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257981440=1144473472 :=
  positive_midpoint (a:=26257735680) (b:=26257981440) (c:=26258472960) (lo:=1144463258) (mid:=1144473472) (hi:=1144493940) (u:=10214) (v:=20468) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257858560=1144468392 :=
  positive_midpoint (a:=26257735680) (b:=26257858560) (c:=26257981440) (lo:=1144463258) (mid:=1144468392) (hi:=1144473472) (u:=5134) (v:=5080) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257814983=1144466546 :=
  positive_midpoint (a:=26257735680) (b:=26257814983) (c:=26257858560) (lo:=1144463258) (mid:=1144466546) (hi:=1144468392) (u:=3288) (v:=1846) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26257952878=1144472324 :=
  positive_midpoint (a:=26257858560) (b:=26257952878) (c:=26257981440) (lo:=1144468392) (mid:=1144472324) (hi:=1144473472) (u:=3932) (v:=1148) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258227200=1144483789 :=
  positive_midpoint (a:=26257981440) (b:=26258227200) (c:=26258472960) (lo:=1144473472) (mid:=1144483789) (hi:=1144493940) (u:=10317) (v:=10151) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258104320=1144478638 :=
  positive_midpoint (a:=26257981440) (b:=26258104320) (c:=26258227200) (lo:=1144473472) (mid:=1144478638) (hi:=1144483789) (u:=5166) (v:=5151) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258350080=1144488838 :=
  positive_midpoint (a:=26258227200) (b:=26258350080) (c:=26258472960) (lo:=1144483789) (mid:=1144488838) (hi:=1144493940) (u:=5049) (v:=5102) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260297320=1144569999 :=
  positive_midpoint (a:=26258472960) (b:=26260297320) (c:=26262036480) (lo:=1144493940) (mid:=1144569999) (hi:=1144642580) (u:=76059) (v:=72581) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259333120=1144529772 :=
  positive_midpoint (a:=26258472960) (b:=26259333120) (c:=26260297320) (lo:=1144493940) (mid:=1144529772) (hi:=1144569999) (u:=35832) (v:=40227) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258964480=1144514529 :=
  positive_midpoint (a:=26258472960) (b:=26258964480) (c:=26259333120) (lo:=1144493940) (mid:=1144514529) (hi:=1144529772) (u:=20589) (v:=15243) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258718720=1144504201 :=
  positive_midpoint (a:=26258472960) (b:=26258718720) (c:=26258964480) (lo:=1144493940) (mid:=1144504201) (hi:=1144514529) (u:=10261) (v:=10328) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258595840=1144499036 :=
  positive_midpoint (a:=26258472960) (b:=26258595840) (c:=26258718720) (lo:=1144493940) (mid:=1144499036) (hi:=1144504201) (u:=5096) (v:=5165) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26258841600=1144509384 :=
  positive_midpoint (a:=26258718720) (b:=26258841600) (c:=26258964480) (lo:=1144504201) (mid:=1144509384) (hi:=1144514529) (u:=5183) (v:=5145) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259194001=1144524061 :=
  positive_midpoint (a:=26258964480) (b:=26259194001) (c:=26259333120) (lo:=1144514529) (mid:=1144524061) (hi:=1144529772) (u:=9532) (v:=5711) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259087360=1144519607 :=
  positive_midpoint (a:=26258964480) (b:=26259087360) (c:=26259194001) (lo:=1144514529) (mid:=1144519607) (hi:=1144524061) (u:=5078) (v:=4454) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259210240=1144524740 :=
  positive_midpoint (a:=26259194001) (b:=26259210240) (c:=26259333120) (lo:=1144524061) (mid:=1144524740) (hi:=1144529772) (u:=679) (v:=5032) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259824640=1144550342 :=
  positive_midpoint (a:=26259333120) (b:=26259824640) (c:=26260297320) (lo:=1144529772) (mid:=1144550342) (hi:=1144569999) (u:=20570) (v:=19657) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259578880=1144540039 :=
  positive_midpoint (a:=26259333120) (b:=26259578880) (c:=26259824640) (lo:=1144529772) (mid:=1144540039) (hi:=1144550342) (u:=10267) (v:=10303) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259456000=1144534897 :=
  positive_midpoint (a:=26259333120) (b:=26259456000) (c:=26259578880) (lo:=1144529772) (mid:=1144534897) (hi:=1144540039) (u:=5125) (v:=5142) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259701760=1144545196 :=
  positive_midpoint (a:=26259578880) (b:=26259701760) (c:=26259824640) (lo:=1144540039) (mid:=1144545196) (hi:=1144550342) (u:=5157) (v:=5146) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260070400=1144560562 :=
  positive_midpoint (a:=26259824640) (b:=26260070400) (c:=26260297320) (lo:=1144550342) (mid:=1144560562) (hi:=1144569999) (u:=10220) (v:=9437) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26259947520=1144555421 :=
  positive_midpoint (a:=26259824640) (b:=26259947520) (c:=26260070400) (lo:=1144550342) (mid:=1144555421) (hi:=1144560562) (u:=5079) (v:=5141) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260193280=1144565706 :=
  positive_midpoint (a:=26260070400) (b:=26260193280) (c:=26260297320) (lo:=1144560562) (mid:=1144565706) (hi:=1144569999) (u:=5144) (v:=4293) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261053440=1144601589 :=
  positive_midpoint (a:=26260297320) (b:=26261053440) (c:=26262036480) (lo:=1144569999) (mid:=1144601589) (hi:=1144642580) (u:=31590) (v:=40991) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260684800=1144586190 :=
  positive_midpoint (a:=26260297320) (b:=26260684800) (c:=26261053440) (lo:=1144569999) (mid:=1144586190) (hi:=1144601589) (u:=16191) (v:=15399) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260439040=1144575991 :=
  positive_midpoint (a:=26260297320) (b:=26260439040) (c:=26260684800) (lo:=1144569999) (mid:=1144575991) (hi:=1144586190) (u:=5992) (v:=10199) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260316160=1144570768 :=
  positive_midpoint (a:=26260297320) (b:=26260316160) (c:=26260439040) (lo:=1144569999) (mid:=1144570768) (hi:=1144575991) (u:=769) (v:=5223) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260561920=1144581058 :=
  positive_midpoint (a:=26260439040) (b:=26260561920) (c:=26260684800) (lo:=1144575991) (mid:=1144581058) (hi:=1144586190) (u:=5067) (v:=5132) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260807680=1144591357 :=
  positive_midpoint (a:=26260684800) (b:=26260807680) (c:=26261053440) (lo:=1144586190) (mid:=1144591357) (hi:=1144601589) (u:=5167) (v:=10232) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260711088=1144587298 :=
  positive_midpoint (a:=26260684800) (b:=26260711088) (c:=26260807680) (lo:=1144586190) (mid:=1144587298) (hi:=1144591357) (u:=1108) (v:=4059) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26260930560=1144596450 :=
  positive_midpoint (a:=26260807680) (b:=26260930560) (c:=26261053440) (lo:=1144591357) (mid:=1144596450) (hi:=1144601589) (u:=5093) (v:=5139) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261544960=1144622138 :=
  positive_midpoint (a:=26261053440) (b:=26261544960) (c:=26262036480) (lo:=1144601589) (mid:=1144622138) (hi:=1144642580) (u:=20549) (v:=20442) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261299200=1144611826 :=
  positive_midpoint (a:=26261053440) (b:=26261299200) (c:=26261544960) (lo:=1144601589) (mid:=1144611826) (hi:=1144622138) (u:=10237) (v:=10312) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261176320=1144606708 :=
  positive_midpoint (a:=26261053440) (b:=26261176320) (c:=26261299200) (lo:=1144601589) (mid:=1144606708) (hi:=1144611826) (u:=5119) (v:=5118) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261422080=1144616960 :=
  positive_midpoint (a:=26261299200) (b:=26261422080) (c:=26261544960) (lo:=1144611826) (mid:=1144616960) (hi:=1144622138) (u:=5134) (v:=5178) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261790720=1144632269 :=
  positive_midpoint (a:=26261544960) (b:=26261790720) (c:=26262036480) (lo:=1144622138) (mid:=1144632269) (hi:=1144642580) (u:=10131) (v:=10311) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261667840=1144627190 :=
  positive_midpoint (a:=26261544960) (b:=26261667840) (c:=26261790720) (lo:=1144622138) (mid:=1144627190) (hi:=1144632269) (u:=5052) (v:=5079) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26261913600=1144637438 :=
  positive_midpoint (a:=26261790720) (b:=26261913600) (c:=26262036480) (lo:=1144632269) (mid:=1144637438) (hi:=1144642580) (u:=5169) (v:=5142) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank380869FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26255746726:ℕ).primeCounting=1144380248 := c517 h0 h1
theorem rank380867FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26255884600:ℕ).primeCounting=1144386000 := c519 h0 h1
theorem rank380843FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26257539195:ℕ).primeCounting=1144455074 := c534 h0 h1
theorem rank380839FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26257814982:ℕ).primeCounting=1144466546 := c537 h0 h1
theorem rank380837FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26257952877:ℕ).primeCounting=1144472324 := c539 h0 h1
theorem rank380819FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26259194000:ℕ).primeCounting=1144524061 := c550 h0 h1
theorem rank380803FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26260297319:ℕ).primeCounting=1144569999 := c560 h0 h1
theorem rank380797FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26260711087:ℕ).primeCounting=1144587298 := c565 h0 h1
end ConfirmedCensus26200104960To26703421440
