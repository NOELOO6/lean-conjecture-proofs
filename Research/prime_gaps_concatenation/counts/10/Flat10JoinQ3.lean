import Flat10JoinQ2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qvSum24 := qval24+qvSum25
theorem qdone24 : sumValues value q24=qvSum24 :=
  join_values value 128 q24 qval24 qvSum25 qcheck24 qdone25
def qvSum23 := qval23+qvSum24
theorem qdone23 : sumValues value q23=qvSum23 :=
  join_values value 128 q23 qval23 qvSum24 qcheck23 qdone24
def qvSum22 := qval22+qvSum23
theorem qdone22 : sumValues value q22=qvSum22 :=
  join_values value 128 q22 qval22 qvSum23 qcheck22 qdone23
def qvSum21 := qval21+qvSum22
theorem qdone21 : sumValues value q21=qvSum21 :=
  join_values value 128 q21 qval21 qvSum22 qcheck21 qdone22
def qvSum20 := qval20+qvSum21
theorem qdone20 : sumValues value q20=qvSum20 :=
  join_values value 128 q20 qval20 qvSum21 qcheck20 qdone21
def qvSum19 := qval19+qvSum20
theorem qdone19 : sumValues value q19=qvSum19 :=
  join_values value 128 q19 qval19 qvSum20 qcheck19 qdone20
def qvSum18 := qval18+qvSum19
theorem qdone18 : sumValues value q18=qvSum18 :=
  join_values value 128 q18 qval18 qvSum19 qcheck18 qdone19
def qvSum17 := qval17+qvSum18
theorem qdone17 : sumValues value q17=qvSum17 :=
  join_values value 128 q17 qval17 qvSum18 qcheck17 qdone18
def qvSum16 := qval16+qvSum17
theorem qdone16 : sumValues value q16=qvSum16 :=
  join_values value 128 q16 qval16 qvSum17 qcheck16 qdone17
def qvSum15 := qval15+qvSum16
theorem qdone15 : sumValues value q15=qvSum15 :=
  join_values value 128 q15 qval15 qvSum16 qcheck15 qdone16
def qvSum14 := qval14+qvSum15
theorem qdone14 : sumValues value q14=qvSum14 :=
  join_values value 128 q14 qval14 qvSum15 qcheck14 qdone15
def qvSum13 := qval13+qvSum14
theorem qdone13 : sumValues value q13=qvSum13 :=
  join_values value 128 q13 qval13 qvSum14 qcheck13 qdone14
def qvSum12 := qval12+qvSum13
theorem qdone12 : sumValues value q12=qvSum12 :=
  join_values value 128 q12 qval12 qvSum13 qcheck12 qdone13
def qvSum11 := qval11+qvSum12
theorem qdone11 : sumValues value q11=qvSum11 :=
  join_values value 128 q11 qval11 qvSum12 qcheck11 qdone12
def qvSum10 := qval10+qvSum11
theorem qdone10 : sumValues value q10=qvSum10 :=
  join_values value 128 q10 qval10 qvSum11 qcheck10 qdone11
def qvSum9 := qval9+qvSum10
theorem qdone9 : sumValues value q9=qvSum9 :=
  join_values value 128 q9 qval9 qvSum10 qcheck9 qdone10
end FiroozCount.Flat10
