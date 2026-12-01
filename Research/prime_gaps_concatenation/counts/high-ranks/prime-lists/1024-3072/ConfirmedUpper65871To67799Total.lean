import ConfirmedUpper65871To67799Part0
import ConfirmedUpper65871To67799Part32
import ConfirmedUpper65871To67799Part64
import ConfirmedUpper65871To67799Part96
import ConfirmedUpper65871To67799Part128
import ConfirmedUpper65871To67799Part160
import ConfirmedUpper65871To67799Part192
import ConfirmedUpper65871To67799Part224
import ConfirmedUpper65871To67799Part256
import ConfirmedUpper65871To67799Part288
import ConfirmedUpper65871To67799Part320
import ConfirmedUpper65871To67799Part352
import ConfirmedUpper65871To67799Part384
import ConfirmedUpper65871To67799Part416
import ConfirmedUpper65871To67799Part448
import ConfirmedUpper65871To67799Part480
import ConfirmedUpper65871To67799Part512
import ConfirmedUpper65871To67799Part544
import ConfirmedUpper65871To67799Part576
import ConfirmedUpper65871To67799Part608
import ConfirmedUpper65871To67799Part640
import ConfirmedUpper65871To67799Part672
import ConfirmedUpper65871To67799Part704
import ConfirmedUpper65871To67799Part736
import ConfirmedUpper65871To67799Part768
import ConfirmedUpper65871To67799Part800
import ConfirmedUpper65871To67799Part832
import ConfirmedUpper65871To67799Part864
import ConfirmedUpper65871To67799Part896
import ConfirmedUpper65871To67799Part928
import ConfirmedUpper65871To67799Part960
import ConfirmedUpper65871To67799Part992
import ConfirmedUpper65871To67799Part1024
import ConfirmedUpper65871To67799Part1056
import ConfirmedUpper65871To67799Part1088
import ConfirmedUpper65871To67799Part1120
import ConfirmedUpper65871To67799Part1152
import ConfirmedUpper65871To67799Part1184
import ConfirmedUpper65871To67799Part1216
import ConfirmedUpper65871To67799Part1248
import ConfirmedUpper65871To67799Part1280
import ConfirmedUpper65871To67799Part1312
import ConfirmedUpper65871To67799Part1344
import ConfirmedUpper65871To67799Part1376
import ConfirmedUpper65871To67799Part1408
import ConfirmedUpper65871To67799Part1440
import ConfirmedUpper65871To67799Part1472
import ConfirmedUpper65871To67799Part1504
import ConfirmedUpper65871To67799Part1536
import ConfirmedUpper65871To67799Part1568
import ConfirmedUpper65871To67799Part1600
import ConfirmedUpper65871To67799Part1632
import ConfirmedUpper65871To67799Part1664
import ConfirmedUpper65871To67799Part1696
import ConfirmedUpper65871To67799Part1728
import ConfirmedUpper65871To67799Part1760
import ConfirmedUpper65871To67799Part1792
import ConfirmedUpper65871To67799Part1824
import ConfirmedUpper65871To67799Part1856
import ConfirmedUpper65871To67799Part1888
import ConfirmedUpper65871To67799Part1920
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper65871To67799
theorem sum65903To65967 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65903 64=34918291681 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65903) (b:=65935) (n:=32) (m:=32) (total:=64) (v:=17463148531) (w:=17455143150) (value:=34918291681) (by decide) (by decide) (by decide) sum65903To65935 sum65935To65967
theorem sum65871To65967 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 96=52389936928 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65871) (b:=65903) (n:=32) (m:=64) (total:=96) (v:=17471645247) (w:=34918291681) (value:=52389936928) (by decide) (by decide) (by decide) sum65871To65903 sum65903To65967
theorem sum65967To66031 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65967 64=34881369690 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65967) (b:=65999) (n:=32) (m:=32) (total:=64) (v:=17445016842) (w:=17436352848) (value:=34881369690) (by decide) (by decide) (by decide) sum65967To65999 sum65999To66031
theorem sum66031To66095 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66031 64=34844820280 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66031) (b:=66063) (n:=32) (m:=32) (total:=64) (v:=17427173323) (w:=17417646957) (value:=34844820280) (by decide) (by decide) (by decide) sum66031To66063 sum66063To66095
theorem sum65967To66095 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65967 128=69726189970 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65967) (b:=66031) (n:=64) (m:=64) (total:=128) (v:=34881369690) (w:=34844820280) (value:=69726189970) (by decide) (by decide) (by decide) sum65967To66031 sum66031To66095
theorem sum65871To66095 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 224=122116126898 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65871) (b:=65967) (n:=96) (m:=128) (total:=224) (v:=52389936928) (w:=69726189970) (value:=122116126898) (by decide) (by decide) (by decide) sum65871To65967 sum65967To66095
theorem sum66095To66159 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66095 64=34807816826 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66095) (b:=66127) (n:=32) (m:=32) (total:=64) (v:=17408790033) (w:=17399026793) (value:=34807816826) (by decide) (by decide) (by decide) sum66095To66127 sum66127To66159
theorem sum66159To66223 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66159 64=34772059119 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66159) (b:=66191) (n:=32) (m:=32) (total:=64) (v:=17389867968) (w:=17382191151) (value:=34772059119) (by decide) (by decide) (by decide) sum66159To66191 sum66191To66223
theorem sum66095To66223 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66095 128=69579875945 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66095) (b:=66159) (n:=64) (m:=64) (total:=128) (v:=34807816826) (w:=34772059119) (value:=69579875945) (by decide) (by decide) (by decide) sum66095To66159 sum66159To66223
theorem sum66223To66287 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66223 64=34737813861 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66223) (b:=66255) (n:=32) (m:=32) (total:=64) (v:=17373527666) (w:=17364286195) (value:=34737813861) (by decide) (by decide) (by decide) sum66223To66255 sum66255To66287
theorem sum66287To66351 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66287 64=34706138533 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66287) (b:=66319) (n:=32) (m:=32) (total:=64) (v:=17357530040) (w:=17348608493) (value:=34706138533) (by decide) (by decide) (by decide) sum66287To66319 sum66319To66351
theorem sum66223To66351 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66223 128=69443952394 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66223) (b:=66287) (n:=64) (m:=64) (total:=128) (v:=34737813861) (w:=34706138533) (value:=69443952394) (by decide) (by decide) (by decide) sum66223To66287 sum66287To66351
theorem sum66095To66351 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66095 256=139023828339 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66095) (b:=66223) (n:=128) (m:=128) (total:=256) (v:=69579875945) (w:=69443952394) (value:=139023828339) (by decide) (by decide) (by decide) sum66095To66223 sum66223To66351
theorem sum65871To66351 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 480=261139955237 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65871) (b:=66095) (n:=224) (m:=256) (total:=480) (v:=122116126898) (w:=139023828339) (value:=261139955237) (by decide) (by decide) (by decide) sum65871To66095 sum66095To66351
theorem sum66383To66447 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66383 64=34657766495 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66383) (b:=66415) (n:=32) (m:=32) (total:=64) (v:=17333543389) (w:=17324223106) (value:=34657766495) (by decide) (by decide) (by decide) sum66383To66415 sum66415To66447
theorem sum66351To66447 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66351 96=51998822496 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66351) (b:=66383) (n:=32) (m:=64) (total:=96) (v:=17341056001) (w:=34657766495) (value:=51998822496) (by decide) (by decide) (by decide) sum66351To66383 sum66383To66447
theorem sum66447To66511 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66447 64=34620284318 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66447) (b:=66479) (n:=32) (m:=32) (total:=64) (v:=17315123726) (w:=17305160592) (value:=34620284318) (by decide) (by decide) (by decide) sum66447To66479 sum66479To66511
theorem sum66511To66575 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66511 64=34582707733 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66511) (b:=66543) (n:=32) (m:=32) (total:=64) (v:=17296224659) (w:=17286483074) (value:=34582707733) (by decide) (by decide) (by decide) sum66511To66543 sum66543To66575
theorem sum66447To66575 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66447 128=69202992051 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66447) (b:=66511) (n:=64) (m:=64) (total:=128) (v:=34620284318) (w:=34582707733) (value:=69202992051) (by decide) (by decide) (by decide) sum66447To66511 sum66511To66575
theorem sum66351To66575 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66351 224=121201814547 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66351) (b:=66447) (n:=96) (m:=128) (total:=224) (v:=51998822496) (w:=69202992051) (value:=121201814547) (by decide) (by decide) (by decide) sum66351To66447 sum66447To66575
theorem sum66575To66639 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66575 64=34547876105 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66575) (b:=66607) (n:=32) (m:=32) (total:=64) (v:=17277998116) (w:=17269877989) (value:=34547876105) (by decide) (by decide) (by decide) sum66575To66607 sum66607To66639
theorem sum66639To66703 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66639 64=34513396926 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66639) (b:=66671) (n:=32) (m:=32) (total:=64) (v:=17261103663) (w:=17252293263) (value:=34513396926) (by decide) (by decide) (by decide) sum66639To66671 sum66671To66703
theorem sum66575To66703 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66575 128=69061273031 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66575) (b:=66639) (n:=64) (m:=64) (total:=128) (v:=34547876105) (w:=34513396926) (value:=69061273031) (by decide) (by decide) (by decide) sum66575To66639 sum66639To66703
theorem sum66703To66767 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66703 64=34475729219 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66703) (b:=66735) (n:=32) (m:=32) (total:=64) (v:=17242648825) (w:=17233080394) (value:=34475729219) (by decide) (by decide) (by decide) sum66703To66735 sum66735To66767
theorem sum66767To66831 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66767 64=34441405409 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66767) (b:=66799) (n:=32) (m:=32) (total:=64) (v:=17224648424) (w:=17216756985) (value:=34441405409) (by decide) (by decide) (by decide) sum66767To66799 sum66799To66831
theorem sum66703To66831 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66703 128=68917134628 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66703) (b:=66767) (n:=64) (m:=64) (total:=128) (v:=34475729219) (w:=34441405409) (value:=68917134628) (by decide) (by decide) (by decide) sum66703To66767 sum66767To66831
theorem sum66575To66831 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66575 256=137978407659 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66575) (b:=66703) (n:=128) (m:=128) (total:=256) (v:=69061273031) (w:=68917134628) (value:=137978407659) (by decide) (by decide) (by decide) sum66575To66703 sum66703To66831
theorem sum66351To66831 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66351 480=259180222206 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66351) (b:=66575) (n:=224) (m:=256) (total:=480) (v:=121201814547) (w:=137978407659) (value:=259180222206) (by decide) (by decide) (by decide) sum66351To66575 sum66575To66831
theorem sum65871To66831 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 960=520320177443 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65871) (b:=66351) (n:=480) (m:=480) (total:=960) (v:=261139955237) (w:=259180222206) (value:=520320177443) (by decide) (by decide) (by decide) sum65871To66351 sum66351To66831
theorem sum66863To66927 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66863 64=34389156123 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66863) (b:=66895) (n:=32) (m:=32) (total:=64) (v:=17198983126) (w:=17190172997) (value:=34389156123) (by decide) (by decide) (by decide) sum66863To66895 sum66895To66927
theorem sum66831To66927 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66831 96=51596336403 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66831) (b:=66863) (n:=32) (m:=64) (total:=96) (v:=17207180280) (w:=34389156123) (value:=51596336403) (by decide) (by decide) (by decide) sum66831To66863 sum66863To66927
theorem sum66927To66991 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66927 64=34354333466 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66927) (b:=66959) (n:=32) (m:=32) (total:=64) (v:=17180887424) (w:=17173446042) (value:=34354333466) (by decide) (by decide) (by decide) sum66927To66959 sum66959To66991
theorem sum66991To67055 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66991 64=34319767818 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66991) (b:=67023) (n:=32) (m:=32) (total:=64) (v:=17164512167) (w:=17155255651) (value:=34319767818) (by decide) (by decide) (by decide) sum66991To67023 sum67023To67055
theorem sum66927To67055 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66927 128=68674101284 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66927) (b:=66991) (n:=64) (m:=64) (total:=128) (v:=34354333466) (w:=34319767818) (value:=68674101284) (by decide) (by decide) (by decide) sum66927To66991 sum66991To67055
theorem sum66831To67055 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66831 224=120270437687 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66831) (b:=66927) (n:=96) (m:=128) (total:=224) (v:=51596336403) (w:=68674101284) (value:=120270437687) (by decide) (by decide) (by decide) sum66831To66927 sum66927To67055
theorem sum67055To67119 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67055 64=34288332317 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67055) (b:=67087) (n:=32) (m:=32) (total:=64) (v:=17148498914) (w:=17139833403) (value:=34288332317) (by decide) (by decide) (by decide) sum67055To67087 sum67087To67119
theorem sum67119To67183 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67119 64=34254189909 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67119) (b:=67151) (n:=32) (m:=32) (total:=64) (v:=17131240468) (w:=17122949441) (value:=34254189909) (by decide) (by decide) (by decide) sum67119To67151 sum67151To67183
theorem sum67055To67183 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67055 128=68542522226 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67055) (b:=67119) (n:=64) (m:=64) (total:=128) (v:=34288332317) (w:=34254189909) (value:=68542522226) (by decide) (by decide) (by decide) sum67055To67119 sum67119To67183
theorem sum67183To67247 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67183 64=34220982140 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67183) (b:=67215) (n:=32) (m:=32) (total:=64) (v:=17114006789) (w:=17106975351) (value:=34220982140) (by decide) (by decide) (by decide) sum67183To67215 sum67215To67247
theorem sum67247To67311 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67247 64=34187192735 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67247) (b:=67279) (n:=32) (m:=32) (total:=64) (v:=17098103116) (w:=17089089619) (value:=34187192735) (by decide) (by decide) (by decide) sum67247To67279 sum67279To67311
theorem sum67183To67311 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67183 128=68408174875 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67183) (b:=67247) (n:=64) (m:=64) (total:=128) (v:=34220982140) (w:=34187192735) (value:=68408174875) (by decide) (by decide) (by decide) sum67183To67247 sum67247To67311
theorem sum67055To67311 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67055 256=136950697101 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67055) (b:=67183) (n:=128) (m:=128) (total:=256) (v:=68542522226) (w:=68408174875) (value:=136950697101) (by decide) (by decide) (by decide) sum67055To67183 sum67183To67311
theorem sum66831To67311 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66831 480=257221134788 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66831) (b:=67055) (n:=224) (m:=256) (total:=480) (v:=120270437687) (w:=136950697101) (value:=257221134788) (by decide) (by decide) (by decide) sum66831To67055 sum67055To67311
theorem sum67311To67375 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67311 64=34149676732 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67311) (b:=67343) (n:=32) (m:=32) (total:=64) (v:=17079302904) (w:=17070373828) (value:=34149676732) (by decide) (by decide) (by decide) sum67311To67343 sum67343To67375
theorem sum67375To67439 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67375 64=34116381350 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67375) (b:=67407) (n:=32) (m:=32) (total:=64) (v:=17061681501) (w:=17054699849) (value:=34116381350) (by decide) (by decide) (by decide) sum67375To67407 sum67407To67439
theorem sum67311To67439 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67311 128=68266058082 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67311) (b:=67375) (n:=64) (m:=64) (total:=128) (v:=34149676732) (w:=34116381350) (value:=68266058082) (by decide) (by decide) (by decide) sum67311To67375 sum67375To67439
theorem sum67439To67503 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67439 64=34083158975 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67439) (b:=67471) (n:=32) (m:=32) (total:=64) (v:=17046205435) (w:=17036953540) (value:=34083158975) (by decide) (by decide) (by decide) sum67439To67471 sum67471To67503
theorem sum67503To67567 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67503 64=34050100204 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67503) (b:=67535) (n:=32) (m:=32) (total:=64) (v:=17028607767) (w:=17021492437) (value:=34050100204) (by decide) (by decide) (by decide) sum67503To67535 sum67535To67567
theorem sum67439To67567 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67439 128=68133259179 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67439) (b:=67503) (n:=64) (m:=64) (total:=128) (v:=34083158975) (w:=34050100204) (value:=68133259179) (by decide) (by decide) (by decide) sum67439To67503 sum67503To67567
theorem sum67311To67567 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67311 256=136399317261 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67311) (b:=67439) (n:=128) (m:=128) (total:=256) (v:=68266058082) (w:=68133259179) (value:=136399317261) (by decide) (by decide) (by decide) sum67311To67439 sum67439To67567
theorem sum67567To67631 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67567 64=34016312350 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67567) (b:=67599) (n:=32) (m:=32) (total:=64) (v:=17012504977) (w:=17003807373) (value:=34016312350) (by decide) (by decide) (by decide) sum67567To67599 sum67599To67631
theorem sum67631To67695 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67631 64=33983511429 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67631) (b:=67663) (n:=32) (m:=32) (total:=64) (v:=16996630442) (w:=16986880987) (value:=33983511429) (by decide) (by decide) (by decide) sum67631To67663 sum67663To67695
theorem sum67567To67695 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67567 128=67999823779 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67567) (b:=67631) (n:=64) (m:=64) (total:=128) (v:=34016312350) (w:=33983511429) (value:=67999823779) (by decide) (by decide) (by decide) sum67567To67631 sum67631To67695
theorem sum67695To67759 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67695 64=33949621016 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67695) (b:=67727) (n:=32) (m:=32) (total:=64) (v:=16978640638) (w:=16970980378) (value:=33949621016) (by decide) (by decide) (by decide) sum67695To67727 sum67727To67759
theorem sum67759To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67759 40=21201438828 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67759) (b:=67791) (n:=32) (m:=8) (total:=40) (v:=16962255449) (w:=4239183379) (value:=21201438828) (by decide) (by decide) (by decide) sum67759To67791 sum67791To67799
theorem sum67695To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67695 104=55151059844 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67695) (b:=67759) (n:=64) (m:=40) (total:=104) (v:=33949621016) (w:=21201438828) (value:=55151059844) (by decide) (by decide) (by decide) sum67695To67759 sum67759To67799
theorem sum67567To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67567 232=123150883623 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67567) (b:=67695) (n:=128) (m:=104) (total:=232) (v:=67999823779) (w:=55151059844) (value:=123150883623) (by decide) (by decide) (by decide) sum67567To67695 sum67695To67799
theorem sum67311To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67311 488=259550200884 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67311) (b:=67567) (n:=256) (m:=232) (total:=488) (v:=136399317261) (w:=123150883623) (value:=259550200884) (by decide) (by decide) (by decide) sum67311To67567 sum67567To67799
theorem sum66831To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 66831 968=516771335672 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=66831) (b:=67311) (n:=480) (m:=488) (total:=968) (v:=257221134788) (w:=259550200884) (value:=516771335672) (by decide) (by decide) (by decide) sum66831To67311 sum67311To67799
theorem sum65871To67799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 1928=1037091513115 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65871) (b:=66831) (n:=960) (m:=968) (total:=1928) (v:=520320177443) (w:=516771335672) (value:=1037091513115) (by decide) (by decide) (by decide) sum65871To66831 sum66831To67799
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65871 1928=1037091513115 := sum65871To67799
end FiroozCount.ConfirmedUpper65871To67799
#print axioms FiroozCount.ConfirmedUpper65871To67799.total
