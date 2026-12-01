import Flat10JoinQ3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qvSum8 := qval8+qvSum9
theorem qdone8 : sumValues value q8=qvSum8 :=
  join_values value 128 q8 qval8 qvSum9 qcheck8 qdone9
def qvSum7 := qval7+qvSum8
theorem qdone7 : sumValues value q7=qvSum7 :=
  join_values value 128 q7 qval7 qvSum8 qcheck7 qdone8
def qvSum6 := qval6+qvSum7
theorem qdone6 : sumValues value q6=qvSum6 :=
  join_values value 128 q6 qval6 qvSum7 qcheck6 qdone7
def qvSum5 := qval5+qvSum6
theorem qdone5 : sumValues value q5=qvSum5 :=
  join_values value 128 q5 qval5 qvSum6 qcheck5 qdone6
def qvSum4 := qval4+qvSum5
theorem qdone4 : sumValues value q4=qvSum4 :=
  join_values value 128 q4 qval4 qvSum5 qcheck4 qdone5
def qvSum3 := qval3+qvSum4
theorem qdone3 : sumValues value q3=qvSum3 :=
  join_values value 128 q3 qval3 qvSum4 qcheck3 qdone4
def qvSum2 := qval2+qvSum3
theorem qdone2 : sumValues value q2=qvSum2 :=
  join_values value 128 q2 qval2 qvSum3 qcheck2 qdone3
def qvSum1 := qval1+qvSum2
theorem qdone1 : sumValues value q1=qvSum1 :=
  join_values value 128 q1 qval1 qvSum2 qcheck1 qdone2
def qvSum0 := qval0+qvSum1
theorem qdone0 : sumValues value q0=qvSum0 :=
  join_values value 128 q0 qval0 qvSum1 qcheck0 qdone1
end FiroozCount.Flat10
