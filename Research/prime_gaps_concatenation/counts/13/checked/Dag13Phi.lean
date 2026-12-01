import Dag13Join0At0
import Dag13Join0At64
import Dag13Join0At128
import Dag13Join0At192
import Dag13Join0At256
import Dag13Join0At320
import Dag13Join0At384
import Dag13Join0At448
import Dag13Join0At512
import Dag13Join0At576
import Dag13Join0At640
import Dag13Join0At704
import Dag13Join0At768
import Dag13Join0At832
import Dag13Join0At896
import Dag13Join0At960
import Dag13Join0At1024
import Dag13Join0At1088
import Dag13Join0At1152
import Dag13Join0At1216
import Dag13Join0At1280
import Dag13Join0At1344
import Dag13Join0At1408
import Dag13Join0At1472
import Dag13Join0At1536
import Dag13Join0At1600
import Dag13Join0At1664
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D13
theorem b131072_393216 : (i : ℕ) → (131072 ≤ i) → (i < 393216) → test i=true := check_join b131072_262144 b262144_393216
theorem b0_393216 : (i : ℕ) → (0 ≤ i) → (i < 393216) → test i=true := check_join b0_131072 b131072_393216
theorem b524288_786432 : (i : ℕ) → (524288 ≤ i) → (i < 786432) → test i=true := check_join b524288_655360 b655360_786432
theorem b393216_786432 : (i : ℕ) → (393216 ≤ i) → (i < 786432) → test i=true := check_join b393216_524288 b524288_786432
theorem b0_786432 : (i : ℕ) → (0 ≤ i) → (i < 786432) → test i=true := check_join b0_393216 b393216_786432
theorem b917504_1179648 : (i : ℕ) → (917504 ≤ i) → (i < 1179648) → test i=true := check_join b917504_1048576 b1048576_1179648
theorem b786432_1179648 : (i : ℕ) → (786432 ≤ i) → (i < 1179648) → test i=true := check_join b786432_917504 b917504_1179648
theorem b1179648_1441792 : (i : ℕ) → (1179648 ≤ i) → (i < 1441792) → test i=true := check_join b1179648_1310720 b1310720_1441792
theorem b1441792_1703936 : (i : ℕ) → (1441792 ≤ i) → (i < 1703936) → test i=true := check_join b1441792_1572864 b1572864_1703936
theorem b1179648_1703936 : (i : ℕ) → (1179648 ≤ i) → (i < 1703936) → test i=true := check_join b1179648_1441792 b1441792_1703936
theorem b786432_1703936 : (i : ℕ) → (786432 ≤ i) → (i < 1703936) → test i=true := check_join b786432_1179648 b1179648_1703936
theorem b0_1703936 : (i : ℕ) → (0 ≤ i) → (i < 1703936) → test i=true := check_join b0_786432 b786432_1703936
theorem b1835008_2097152 : (i : ℕ) → (1835008 ≤ i) → (i < 2097152) → test i=true := check_join b1835008_1966080 b1966080_2097152
theorem b1703936_2097152 : (i : ℕ) → (1703936 ≤ i) → (i < 2097152) → test i=true := check_join b1703936_1835008 b1835008_2097152
theorem b2097152_2359296 : (i : ℕ) → (2097152 ≤ i) → (i < 2359296) → test i=true := check_join b2097152_2228224 b2228224_2359296
theorem b2359296_2621440 : (i : ℕ) → (2359296 ≤ i) → (i < 2621440) → test i=true := check_join b2359296_2490368 b2490368_2621440
theorem b2097152_2621440 : (i : ℕ) → (2097152 ≤ i) → (i < 2621440) → test i=true := check_join b2097152_2359296 b2359296_2621440
theorem b1703936_2621440 : (i : ℕ) → (1703936 ≤ i) → (i < 2621440) → test i=true := check_join b1703936_2097152 b2097152_2621440
theorem b2752512_3014656 : (i : ℕ) → (2752512 ≤ i) → (i < 3014656) → test i=true := check_join b2752512_2883584 b2883584_3014656
theorem b2621440_3014656 : (i : ℕ) → (2621440 ≤ i) → (i < 3014656) → test i=true := check_join b2621440_2752512 b2752512_3014656
theorem b3014656_3276800 : (i : ℕ) → (3014656 ≤ i) → (i < 3276800) → test i=true := check_join b3014656_3145728 b3145728_3276800
theorem b3276800_3485369 : (i : ℕ) → (3276800 ≤ i) → (i < 3485369) → test i=true := check_join b3276800_3407872 b3407872_3485369
theorem b3014656_3485369 : (i : ℕ) → (3014656 ≤ i) → (i < 3485369) → test i=true := check_join b3014656_3276800 b3276800_3485369
theorem b2621440_3485369 : (i : ℕ) → (2621440 ≤ i) → (i < 3485369) → test i=true := check_join b2621440_3014656 b3014656_3485369
theorem b1703936_3485369 : (i : ℕ) → (1703936 ≤ i) → (i < 3485369) → test i=true := check_join b1703936_2621440 b2621440_3485369
theorem b0_3485369 : (i : ℕ) → (0 ≤ i) → (i < 3485369) → test i=true := check_join b0_1703936 b1703936_3485369
theorem phi_result : phi 9999999999999 (43088:ℕ).factorial=530319039065 :=
  phi_dag_root (index:=3485368) (cap:=3485369) (p:=43067) leaves admissible ranks
    (fun i h=>b0_3485369 i (Nat.zero_le _) h) (by decide) (by decide +kernel)
    (by decide) (by decide) (by decide +kernel)
end FiroozCount.D13
#print axioms FiroozCount.D13.phi_result
