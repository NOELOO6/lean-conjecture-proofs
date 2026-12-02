import ConfirmedUpper23801To24100Part0
import ConfirmedUpper23801To24100Part32
import ConfirmedUpper23801To24100Part64
import ConfirmedUpper23801To24100Part96
import ConfirmedUpper23801To24100Part128
import ConfirmedUpper23801To24100Part160
import ConfirmedUpper23801To24100Part192
import ConfirmedUpper23801To24100Part224
import ConfirmedUpper23801To24100Part256
import ConfirmedUpper23801To24100Part288
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper23801To24100
theorem sum23801To23865 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23801 64=100950114444 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23801) (b:=23833) (n:=32) (m:=32) (total:=64) (v:=50505293753) (w:=50444820691) (value:=100950114444) (by decide) (by decide) (by decide) sum23801To23833 sum23833To23865
theorem sum23897To23961 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23897 64=100506060575 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23897) (b:=23929) (n:=32) (m:=32) (total:=64) (v:=50296523333) (w:=50209537242) (value:=100506060575) (by decide) (by decide) (by decide) sum23897To23929 sum23929To23961
theorem sum23865To23961 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23865 96=150874236173 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23865) (b:=23897) (n:=32) (m:=64) (total:=96) (v:=50368175598) (w:=100506060575) (value:=150874236173) (by decide) (by decide) (by decide) sum23865To23897 sum23897To23961
theorem sum23801To23961 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23801 160=251824350617 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23801) (b:=23865) (n:=64) (m:=96) (total:=160) (v:=100950114444) (w:=150874236173) (value:=251824350617) (by decide) (by decide) (by decide) sum23801To23865 sum23865To23961
theorem sum23961To24025 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23961 64=100204630962 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23961) (b:=23993) (n:=32) (m:=32) (total:=64) (v:=50141677760) (w:=50062953202) (value:=100204630962) (by decide) (by decide) (by decide) sum23961To23993 sum23993To24025
theorem sum24057To24100 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24057 43=67080027579 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24057) (b:=24089) (n:=32) (m:=11) (total:=43) (v:=49930434225) (w:=17149593354) (value:=67080027579) (by decide) (by decide) (by decide) sum24057To24089 sum24089To24100
theorem sum24025To24100 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24025 75=117079460354 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24025) (b:=24057) (n:=32) (m:=43) (total:=75) (v:=49999432775) (w:=67080027579) (value:=117079460354) (by decide) (by decide) (by decide) sum24025To24057 sum24057To24100
theorem sum23961To24100 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23961 139=217284091316 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23961) (b:=24025) (n:=64) (m:=75) (total:=139) (v:=100204630962) (w:=117079460354) (value:=217284091316) (by decide) (by decide) (by decide) sum23961To24025 sum24025To24100
theorem sum23801To24100 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23801 299=469108441933 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23801) (b:=23961) (n:=160) (m:=139) (total:=299) (v:=251824350617) (w:=217284091316) (value:=469108441933) (by decide) (by decide) (by decide) sum23801To23961 sum23961To24100
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23801 299=469108441933 := sum23801To24100
end FiroozCount.ConfirmedUpper23801To24100
#print axioms FiroozCount.ConfirmedUpper23801To24100.total
