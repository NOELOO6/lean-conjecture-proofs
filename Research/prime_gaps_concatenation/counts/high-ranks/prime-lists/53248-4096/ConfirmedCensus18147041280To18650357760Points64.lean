module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c4128 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545340576=820780949 :=
  positive_midpoint (a:=18542346240) (b:=18545340576) (c:=18548436460) (lo:=820654443) (mid:=820780949) (hi:=820911895) (u:=126506) (v:=130946) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543820800=820716639 :=
  positive_midpoint (a:=18542346240) (b:=18543820800) (c:=18545340576) (lo:=820654443) (mid:=820716639) (hi:=820780949) (u:=62196) (v:=64310) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543083520=820685557 :=
  positive_midpoint (a:=18542346240) (b:=18543083520) (c:=18543820800) (lo:=820654443) (mid:=820685557) (hi:=820716639) (u:=31114) (v:=31082) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542714880=820669962 :=
  positive_midpoint (a:=18542346240) (b:=18542714880) (c:=18543083520) (lo:=820654443) (mid:=820669962) (hi:=820685557) (u:=15519) (v:=15595) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542469120=820659592 :=
  positive_midpoint (a:=18542346240) (b:=18542469120) (c:=18542714880) (lo:=820654443) (mid:=820659592) (hi:=820669962) (u:=5149) (v:=10370) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542452017=820658884 :=
  positive_midpoint (a:=18542346240) (b:=18542452017) (c:=18542469120) (lo:=820654443) (mid:=820658884) (hi:=820659592) (u:=4441) (v:=708) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542592000=820664811 :=
  positive_midpoint (a:=18542469120) (b:=18542592000) (c:=18542714880) (lo:=820659592) (mid:=820664811) (hi:=820669962) (u:=5219) (v:=5151) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542837760=820675145 :=
  positive_midpoint (a:=18542714880) (b:=18542837760) (c:=18543083520) (lo:=820669962) (mid:=820675145) (hi:=820685557) (u:=5183) (v:=10412) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542795846=820673365 :=
  positive_midpoint (a:=18542714880) (b:=18542795846) (c:=18542837760) (lo:=820669962) (mid:=820673365) (hi:=820675145) (u:=3403) (v:=1780) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18542960640=820680395 :=
  positive_midpoint (a:=18542837760) (b:=18542960640) (c:=18543083520) (lo:=820675145) (mid:=820680395) (hi:=820685557) (u:=5250) (v:=5162) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543575040=820706231 :=
  positive_midpoint (a:=18543083520) (b:=18543575040) (c:=18543820800) (lo:=820685557) (mid:=820706231) (hi:=820716639) (u:=20674) (v:=10408) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543329280=820695873 :=
  positive_midpoint (a:=18543083520) (b:=18543329280) (c:=18543575040) (lo:=820685557) (mid:=820695873) (hi:=820706231) (u:=10316) (v:=10358) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543206400=820690730 :=
  positive_midpoint (a:=18543083520) (b:=18543206400) (c:=18543329280) (lo:=820685557) (mid:=820690730) (hi:=820695873) (u:=5173) (v:=5143) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543452160=820701073 :=
  positive_midpoint (a:=18543329280) (b:=18543452160) (c:=18543575040) (lo:=820695873) (mid:=820701073) (hi:=820706231) (u:=5200) (v:=5158) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543689861=820711108 :=
  positive_midpoint (a:=18543575040) (b:=18543689861) (c:=18543820800) (lo:=820706231) (mid:=820711108) (hi:=820716639) (u:=4877) (v:=5531) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543621088=820708178 :=
  positive_midpoint (a:=18543575040) (b:=18543621088) (c:=18543689861) (lo:=820706231) (mid:=820708178) (hi:=820711108) (u:=1947) (v:=2930) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543697920=820711454 :=
  positive_midpoint (a:=18543689861) (b:=18543697920) (c:=18543820800) (lo:=820711108) (mid:=820711454) (hi:=820716639) (u:=346) (v:=5185) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544680960=820753198 :=
  positive_midpoint (a:=18543820800) (b:=18544680960) (c:=18545340576) (lo:=820716639) (mid:=820753198) (hi:=820780949) (u:=36559) (v:=27751) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544189440=820732366 :=
  positive_midpoint (a:=18543820800) (b:=18544189440) (c:=18544680960) (lo:=820716639) (mid:=820732366) (hi:=820753198) (u:=15727) (v:=20832) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543943680=820721847 :=
  positive_midpoint (a:=18543820800) (b:=18543943680) (c:=18544189440) (lo:=820716639) (mid:=820721847) (hi:=820732366) (u:=5208) (v:=10519) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18543896184=820719866 :=
  positive_midpoint (a:=18543820800) (b:=18543896184) (c:=18543943680) (lo:=820716639) (mid:=820719866) (hi:=820721847) (u:=3227) (v:=1981) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544066560=820727118 :=
  positive_midpoint (a:=18543943680) (b:=18544066560) (c:=18544189440) (lo:=820721847) (mid:=820727118) (hi:=820732366) (u:=5271) (v:=5248) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544435200=820742796 :=
  positive_midpoint (a:=18544189440) (b:=18544435200) (c:=18544680960) (lo:=820732366) (mid:=820742796) (hi:=820753198) (u:=10430) (v:=10402) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544312320=820737554 :=
  positive_midpoint (a:=18544189440) (b:=18544312320) (c:=18544435200) (lo:=820732366) (mid:=820737554) (hi:=820742796) (u:=5188) (v:=5242) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544558080=820748010 :=
  positive_midpoint (a:=18544435200) (b:=18544558080) (c:=18544680960) (lo:=820742796) (mid:=820748010) (hi:=820753198) (u:=5214) (v:=5188) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544926720=820763547 :=
  positive_midpoint (a:=18544680960) (b:=18544926720) (c:=18545340576) (lo:=820753198) (mid:=820763547) (hi:=820780949) (u:=10349) (v:=17402) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544803840=820758374 :=
  positive_midpoint (a:=18544680960) (b:=18544803840) (c:=18544926720) (lo:=820753198) (mid:=820758374) (hi:=820763547) (u:=5176) (v:=5173) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544721524=820754918 :=
  positive_midpoint (a:=18544680960) (b:=18544721524) (c:=18544803840) (lo:=820753198) (mid:=820754918) (hi:=820758374) (u:=1720) (v:=3456) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18544859087=820760677 :=
  positive_midpoint (a:=18544803840) (b:=18544859087) (c:=18544926720) (lo:=820758374) (mid:=820760677) (hi:=820763547) (u:=2303) (v:=2870) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545172480=820773904 :=
  positive_midpoint (a:=18544926720) (b:=18545172480) (c:=18545340576) (lo:=820763547) (mid:=820773904) (hi:=820780949) (u:=10357) (v:=7045) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545049600=820768717 :=
  positive_midpoint (a:=18544926720) (b:=18545049600) (c:=18545172480) (lo:=820763547) (mid:=820768717) (hi:=820773904) (u:=5170) (v:=5187) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545295360=820779070 :=
  positive_midpoint (a:=18545172480) (b:=18545295360) (c:=18545340576) (lo:=820773904) (mid:=820779070) (hi:=820780949) (u:=5166) (v:=1879) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547015680=820851779 :=
  positive_midpoint (a:=18545340576) (b:=18547015680) (c:=18548436460) (lo:=820780949) (mid:=820851779) (hi:=820911895) (u:=70830) (v:=60116) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546155520=820815478 :=
  positive_midpoint (a:=18545340576) (b:=18546155520) (c:=18547015680) (lo:=820780949) (mid:=820815478) (hi:=820851779) (u:=34529) (v:=36301) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545753301=820798370 :=
  positive_midpoint (a:=18545340576) (b:=18545753301) (c:=18546155520) (lo:=820780949) (mid:=820798370) (hi:=820815478) (u:=17421) (v:=17108) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545541120=820789530 :=
  positive_midpoint (a:=18545340576) (b:=18545541120) (c:=18545753301) (lo:=820780949) (mid:=820789530) (hi:=820798370) (u:=8581) (v:=8840) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545418240=820784196 :=
  positive_midpoint (a:=18545340576) (b:=18545418240) (c:=18545541120) (lo:=820780949) (mid:=820784196) (hi:=820789530) (u:=3247) (v:=5334) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545664000=820794624 :=
  positive_midpoint (a:=18545541120) (b:=18545664000) (c:=18545753301) (lo:=820789530) (mid:=820794624) (hi:=820798370) (u:=5094) (v:=3746) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545909760=820805056 :=
  positive_midpoint (a:=18545753301) (b:=18545909760) (c:=18546155520) (lo:=820798370) (mid:=820805056) (hi:=820815478) (u:=6686) (v:=10422) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18545786880=820799799 :=
  positive_midpoint (a:=18545753301) (b:=18545786880) (c:=18545909760) (lo:=820798370) (mid:=820799799) (hi:=820805056) (u:=1429) (v:=5257) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546032640=820810359 :=
  positive_midpoint (a:=18545909760) (b:=18546032640) (c:=18546155520) (lo:=820805056) (mid:=820810359) (hi:=820815478) (u:=5303) (v:=5119) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546647040=820836161 :=
  positive_midpoint (a:=18546155520) (b:=18546647040) (c:=18547015680) (lo:=820815478) (mid:=820836161) (hi:=820851779) (u:=20683) (v:=15618) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546401280=820825862 :=
  positive_midpoint (a:=18546155520) (b:=18546401280) (c:=18546647040) (lo:=820815478) (mid:=820825862) (hi:=820836161) (u:=10384) (v:=10299) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546278400=820820685 :=
  positive_midpoint (a:=18546155520) (b:=18546278400) (c:=18546401280) (lo:=820815478) (mid:=820820685) (hi:=820825862) (u:=5207) (v:=5177) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546524160=820831013 :=
  positive_midpoint (a:=18546401280) (b:=18546524160) (c:=18546647040) (lo:=820825862) (mid:=820831013) (hi:=820836161) (u:=5151) (v:=5148) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546892800=820846557 :=
  positive_midpoint (a:=18546647040) (b:=18546892800) (c:=18547015680) (lo:=820836161) (mid:=820846557) (hi:=820851779) (u:=10396) (v:=5222) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546769920=820841344 :=
  positive_midpoint (a:=18546647040) (b:=18546769920) (c:=18546892800) (lo:=820836161) (mid:=820841344) (hi:=820846557) (u:=5183) (v:=5213) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18546991586=820850771 :=
  positive_midpoint (a:=18546892800) (b:=18546991586) (c:=18547015680) (lo:=820846557) (mid:=820850771) (hi:=820851779) (u:=4214) (v:=1008) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547630080=820877662 :=
  positive_midpoint (a:=18547015680) (b:=18547630080) (c:=18548436460) (lo:=820851779) (mid:=820877662) (hi:=820911895) (u:=25883) (v:=34233) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547384320=820867359 :=
  positive_midpoint (a:=18547015680) (b:=18547384320) (c:=18547630080) (lo:=820851779) (mid:=820867359) (hi:=820877662) (u:=15580) (v:=10303) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547138560=820856971 :=
  positive_midpoint (a:=18547015680) (b:=18547138560) (c:=18547384320) (lo:=820851779) (mid:=820856971) (hi:=820867359) (u:=5192) (v:=10388) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547129183=820856580 :=
  positive_midpoint (a:=18547015680) (b:=18547129183) (c:=18547138560) (lo:=820851779) (mid:=820856580) (hi:=820856971) (u:=4801) (v:=391) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547261440=820862186 :=
  positive_midpoint (a:=18547138560) (b:=18547261440) (c:=18547384320) (lo:=820856971) (mid:=820862186) (hi:=820867359) (u:=5215) (v:=5173) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547507200=820872518 :=
  positive_midpoint (a:=18547384320) (b:=18547507200) (c:=18547630080) (lo:=820867359) (mid:=820872518) (hi:=820877662) (u:=5159) (v:=5144) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547404384=820868202 :=
  positive_midpoint (a:=18547384320) (b:=18547404384) (c:=18547507200) (lo:=820867359) (mid:=820868202) (hi:=820872518) (u:=843) (v:=4316) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547610790=820876845 :=
  positive_midpoint (a:=18547507200) (b:=18547610790) (c:=18547630080) (lo:=820872518) (mid:=820876845) (hi:=820877662) (u:=4327) (v:=817) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18548023616=820894477 :=
  positive_midpoint (a:=18547630080) (b:=18548023616) (c:=18548436460) (lo:=820877662) (mid:=820894477) (hi:=820911895) (u:=16815) (v:=17418) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547875840=820888197 :=
  positive_midpoint (a:=18547630080) (b:=18547875840) (c:=18548023616) (lo:=820877662) (mid:=820888197) (hi:=820894477) (u:=10535) (v:=6280) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547752960=820882953 :=
  positive_midpoint (a:=18547630080) (b:=18547752960) (c:=18547875840) (lo:=820877662) (mid:=820882953) (hi:=820888197) (u:=5291) (v:=5244) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18547998720=820893391 :=
  positive_midpoint (a:=18547875840) (b:=18547998720) (c:=18548023616) (lo:=820888197) (mid:=820893391) (hi:=820894477) (u:=5194) (v:=1086) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18548244480=820903766 :=
  positive_midpoint (a:=18548023616) (b:=18548244480) (c:=18548436460) (lo:=820894477) (mid:=820903766) (hi:=820911895) (u:=9289) (v:=8129) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18548121600=820898605 :=
  positive_midpoint (a:=18548023616) (b:=18548121600) (c:=18548244480) (lo:=820894477) (mid:=820898605) (hi:=820903766) (u:=4128) (v:=5161) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18548367360=820908947 :=
  positive_midpoint (a:=18548244480) (b:=18548367360) (c:=18548436460) (lo:=820903766) (mid:=820908947) (hi:=820911895) (u:=5181) (v:=2948) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank539303FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18542452016:ℕ).primeCounting=820658884 := c4097 h0 h1
theorem rank539293FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18542795845:ℕ).primeCounting=820673365 := c4101 h0 h1
theorem rank539269FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18543621087:ℕ).primeCounting=820708178 := c4109 h0 h1
theorem rank539267FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18543689860:ℕ).primeCounting=820711108 := c4110 h0 h1
theorem rank539261FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18543896183:ℕ).primeCounting=820719866 := c4113 h0 h1
theorem rank539237FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18544721523:ℕ).primeCounting=820754918 := c4121 h0 h1
theorem rank539233FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18544859086:ℕ).primeCounting=820760677 := c4123 h0 h1
theorem rank539219FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18545340575:ℕ).primeCounting=820780949 := c4128 h0 h1
theorem rank539207FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18545753300:ℕ).primeCounting=820798370 := c4132 h0 h1
theorem rank539171FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18546991585:ℕ).primeCounting=820850771 := c4143 h0 h1
theorem rank539167FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18547129182:ℕ).primeCounting=820856580 := c4145 h0 h1
theorem rank539159FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18547404383:ℕ).primeCounting=820868202 := c4149 h0 h1
theorem rank539153FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18547610789:ℕ).primeCounting=820876845 := c4151 h0 h1
theorem rank539141FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18548023615:ℕ).primeCounting=820894477 := c4156 h0 h1
end ConfirmedCensus18147041280To18650357760
