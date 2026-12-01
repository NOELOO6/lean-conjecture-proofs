import AssembleCount
import Flat10Q0
import Flat10Q1
import Flat10Q2
import Flat10Q3
import Flat10Q4
import Flat10Q5
import Flat10Q6
import Flat10Q7
import Flat10Q8
import Flat10Q9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qvSum73 : ℕ := 0
theorem qdone73 : sumValues value q73=qvSum73 := end_values value q73 (by decide +kernel)
def qvSum72 := qval72+qvSum73
theorem qdone72 : sumValues value q72=qvSum72 :=
  join_values value 128 q72 qval72 qvSum73 qcheck72 qdone73
def qvSum71 := qval71+qvSum72
theorem qdone71 : sumValues value q71=qvSum71 :=
  join_values value 128 q71 qval71 qvSum72 qcheck71 qdone72
def qvSum70 := qval70+qvSum71
theorem qdone70 : sumValues value q70=qvSum70 :=
  join_values value 128 q70 qval70 qvSum71 qcheck70 qdone71
def qvSum69 := qval69+qvSum70
theorem qdone69 : sumValues value q69=qvSum69 :=
  join_values value 128 q69 qval69 qvSum70 qcheck69 qdone70
def qvSum68 := qval68+qvSum69
theorem qdone68 : sumValues value q68=qvSum68 :=
  join_values value 128 q68 qval68 qvSum69 qcheck68 qdone69
def qvSum67 := qval67+qvSum68
theorem qdone67 : sumValues value q67=qvSum67 :=
  join_values value 128 q67 qval67 qvSum68 qcheck67 qdone68
def qvSum66 := qval66+qvSum67
theorem qdone66 : sumValues value q66=qvSum66 :=
  join_values value 128 q66 qval66 qvSum67 qcheck66 qdone67
def qvSum65 := qval65+qvSum66
theorem qdone65 : sumValues value q65=qvSum65 :=
  join_values value 128 q65 qval65 qvSum66 qcheck65 qdone66
def qvSum64 := qval64+qvSum65
theorem qdone64 : sumValues value q64=qvSum64 :=
  join_values value 128 q64 qval64 qvSum65 qcheck64 qdone65
def qvSum63 := qval63+qvSum64
theorem qdone63 : sumValues value q63=qvSum63 :=
  join_values value 128 q63 qval63 qvSum64 qcheck63 qdone64
def qvSum62 := qval62+qvSum63
theorem qdone62 : sumValues value q62=qvSum62 :=
  join_values value 128 q62 qval62 qvSum63 qcheck62 qdone63
def qvSum61 := qval61+qvSum62
theorem qdone61 : sumValues value q61=qvSum61 :=
  join_values value 128 q61 qval61 qvSum62 qcheck61 qdone62
def qvSum60 := qval60+qvSum61
theorem qdone60 : sumValues value q60=qvSum60 :=
  join_values value 128 q60 qval60 qvSum61 qcheck60 qdone61
def qvSum59 := qval59+qvSum60
theorem qdone59 : sumValues value q59=qvSum59 :=
  join_values value 128 q59 qval59 qvSum60 qcheck59 qdone60
def qvSum58 := qval58+qvSum59
theorem qdone58 : sumValues value q58=qvSum58 :=
  join_values value 128 q58 qval58 qvSum59 qcheck58 qdone59
def qvSum57 := qval57+qvSum58
theorem qdone57 : sumValues value q57=qvSum57 :=
  join_values value 128 q57 qval57 qvSum58 qcheck57 qdone58
end FiroozCount.Flat10
