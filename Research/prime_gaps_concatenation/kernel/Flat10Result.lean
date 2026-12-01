import Flat10P0
import Flat10P1
import Flat10P2
import Flat10P3
import Flat10P4
import Flat10P5
import Flat10P6
import Flat10P7
import Flat10P8
import Flat10P9
import Flat10P10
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
def psum81 : ℕ := 0
theorem ptotal81 : cachedLosses Small.cache pc 4640371 9999999999 p81 k81 = psum81 := by
  rw [show p81=[] by decide +kernel]; rfl
def psum80 := pval80+psum81
theorem ptotal80 : cachedLosses Small.cache pc 4640371 9999999999 p80 k80 = psum80 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p80 k80).trans (congrArg₂ Nat.add pcheck80 ptotal81)
def psum79 := pval79+psum80
theorem ptotal79 : cachedLosses Small.cache pc 4640371 9999999999 p79 k79 = psum79 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p79 k79).trans (congrArg₂ Nat.add pcheck79 ptotal80)
def psum78 := pval78+psum79
theorem ptotal78 : cachedLosses Small.cache pc 4640371 9999999999 p78 k78 = psum78 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p78 k78).trans (congrArg₂ Nat.add pcheck78 ptotal79)
def psum77 := pval77+psum78
theorem ptotal77 : cachedLosses Small.cache pc 4640371 9999999999 p77 k77 = psum77 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p77 k77).trans (congrArg₂ Nat.add pcheck77 ptotal78)
def psum76 := pval76+psum77
theorem ptotal76 : cachedLosses Small.cache pc 4640371 9999999999 p76 k76 = psum76 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p76 k76).trans (congrArg₂ Nat.add pcheck76 ptotal77)
def psum75 := pval75+psum76
theorem ptotal75 : cachedLosses Small.cache pc 4640371 9999999999 p75 k75 = psum75 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p75 k75).trans (congrArg₂ Nat.add pcheck75 ptotal76)
def psum74 := pval74+psum75
theorem ptotal74 : cachedLosses Small.cache pc 4640371 9999999999 p74 k74 = psum74 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p74 k74).trans (congrArg₂ Nat.add pcheck74 ptotal75)
def psum73 := pval73+psum74
theorem ptotal73 : cachedLosses Small.cache pc 4640371 9999999999 p73 k73 = psum73 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p73 k73).trans (congrArg₂ Nat.add pcheck73 ptotal74)
def psum72 := pval72+psum73
theorem ptotal72 : cachedLosses Small.cache pc 4640371 9999999999 p72 k72 = psum72 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p72 k72).trans (congrArg₂ Nat.add pcheck72 ptotal73)
def psum71 := pval71+psum72
theorem ptotal71 : cachedLosses Small.cache pc 4640371 9999999999 p71 k71 = psum71 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p71 k71).trans (congrArg₂ Nat.add pcheck71 ptotal72)
def psum70 := pval70+psum71
theorem ptotal70 : cachedLosses Small.cache pc 4640371 9999999999 p70 k70 = psum70 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p70 k70).trans (congrArg₂ Nat.add pcheck70 ptotal71)
def psum69 := pval69+psum70
theorem ptotal69 : cachedLosses Small.cache pc 4640371 9999999999 p69 k69 = psum69 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p69 k69).trans (congrArg₂ Nat.add pcheck69 ptotal70)
def psum68 := pval68+psum69
theorem ptotal68 : cachedLosses Small.cache pc 4640371 9999999999 p68 k68 = psum68 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p68 k68).trans (congrArg₂ Nat.add pcheck68 ptotal69)
def psum67 := pval67+psum68
theorem ptotal67 : cachedLosses Small.cache pc 4640371 9999999999 p67 k67 = psum67 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p67 k67).trans (congrArg₂ Nat.add pcheck67 ptotal68)
def psum66 := pval66+psum67
theorem ptotal66 : cachedLosses Small.cache pc 4640371 9999999999 p66 k66 = psum66 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p66 k66).trans (congrArg₂ Nat.add pcheck66 ptotal67)
def psum65 := pval65+psum66
theorem ptotal65 : cachedLosses Small.cache pc 4640371 9999999999 p65 k65 = psum65 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p65 k65).trans (congrArg₂ Nat.add pcheck65 ptotal66)
def psum64 := pval64+psum65
theorem ptotal64 : cachedLosses Small.cache pc 4640371 9999999999 p64 k64 = psum64 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p64 k64).trans (congrArg₂ Nat.add pcheck64 ptotal65)
def psum63 := pval63+psum64
theorem ptotal63 : cachedLosses Small.cache pc 4640371 9999999999 p63 k63 = psum63 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p63 k63).trans (congrArg₂ Nat.add pcheck63 ptotal64)
def psum62 := pval62+psum63
theorem ptotal62 : cachedLosses Small.cache pc 4640371 9999999999 p62 k62 = psum62 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p62 k62).trans (congrArg₂ Nat.add pcheck62 ptotal63)
def psum61 := pval61+psum62
theorem ptotal61 : cachedLosses Small.cache pc 4640371 9999999999 p61 k61 = psum61 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p61 k61).trans (congrArg₂ Nat.add pcheck61 ptotal62)
def psum60 := pval60+psum61
theorem ptotal60 : cachedLosses Small.cache pc 4640371 9999999999 p60 k60 = psum60 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p60 k60).trans (congrArg₂ Nat.add pcheck60 ptotal61)
def psum59 := pval59+psum60
theorem ptotal59 : cachedLosses Small.cache pc 4640371 9999999999 p59 k59 = psum59 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p59 k59).trans (congrArg₂ Nat.add pcheck59 ptotal60)
def psum58 := pval58+psum59
theorem ptotal58 : cachedLosses Small.cache pc 4640371 9999999999 p58 k58 = psum58 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p58 k58).trans (congrArg₂ Nat.add pcheck58 ptotal59)
def psum57 := pval57+psum58
theorem ptotal57 : cachedLosses Small.cache pc 4640371 9999999999 p57 k57 = psum57 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p57 k57).trans (congrArg₂ Nat.add pcheck57 ptotal58)
def psum56 := pval56+psum57
theorem ptotal56 : cachedLosses Small.cache pc 4640371 9999999999 p56 k56 = psum56 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p56 k56).trans (congrArg₂ Nat.add pcheck56 ptotal57)
def psum55 := pval55+psum56
theorem ptotal55 : cachedLosses Small.cache pc 4640371 9999999999 p55 k55 = psum55 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p55 k55).trans (congrArg₂ Nat.add pcheck55 ptotal56)
def psum54 := pval54+psum55
theorem ptotal54 : cachedLosses Small.cache pc 4640371 9999999999 p54 k54 = psum54 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p54 k54).trans (congrArg₂ Nat.add pcheck54 ptotal55)
def psum53 := pval53+psum54
theorem ptotal53 : cachedLosses Small.cache pc 4640371 9999999999 p53 k53 = psum53 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p53 k53).trans (congrArg₂ Nat.add pcheck53 ptotal54)
def psum52 := pval52+psum53
theorem ptotal52 : cachedLosses Small.cache pc 4640371 9999999999 p52 k52 = psum52 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p52 k52).trans (congrArg₂ Nat.add pcheck52 ptotal53)
def psum51 := pval51+psum52
theorem ptotal51 : cachedLosses Small.cache pc 4640371 9999999999 p51 k51 = psum51 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p51 k51).trans (congrArg₂ Nat.add pcheck51 ptotal52)
def psum50 := pval50+psum51
theorem ptotal50 : cachedLosses Small.cache pc 4640371 9999999999 p50 k50 = psum50 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p50 k50).trans (congrArg₂ Nat.add pcheck50 ptotal51)
def psum49 := pval49+psum50
theorem ptotal49 : cachedLosses Small.cache pc 4640371 9999999999 p49 k49 = psum49 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p49 k49).trans (congrArg₂ Nat.add pcheck49 ptotal50)
def psum48 := pval48+psum49
theorem ptotal48 : cachedLosses Small.cache pc 4640371 9999999999 p48 k48 = psum48 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p48 k48).trans (congrArg₂ Nat.add pcheck48 ptotal49)
def psum47 := pval47+psum48
theorem ptotal47 : cachedLosses Small.cache pc 4640371 9999999999 p47 k47 = psum47 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p47 k47).trans (congrArg₂ Nat.add pcheck47 ptotal48)
def psum46 := pval46+psum47
theorem ptotal46 : cachedLosses Small.cache pc 4640371 9999999999 p46 k46 = psum46 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p46 k46).trans (congrArg₂ Nat.add pcheck46 ptotal47)
def psum45 := pval45+psum46
theorem ptotal45 : cachedLosses Small.cache pc 4640371 9999999999 p45 k45 = psum45 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p45 k45).trans (congrArg₂ Nat.add pcheck45 ptotal46)
def psum44 := pval44+psum45
theorem ptotal44 : cachedLosses Small.cache pc 4640371 9999999999 p44 k44 = psum44 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p44 k44).trans (congrArg₂ Nat.add pcheck44 ptotal45)
def psum43 := pval43+psum44
theorem ptotal43 : cachedLosses Small.cache pc 4640371 9999999999 p43 k43 = psum43 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p43 k43).trans (congrArg₂ Nat.add pcheck43 ptotal44)
def psum42 := pval42+psum43
theorem ptotal42 : cachedLosses Small.cache pc 4640371 9999999999 p42 k42 = psum42 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p42 k42).trans (congrArg₂ Nat.add pcheck42 ptotal43)
def psum41 := pval41+psum42
theorem ptotal41 : cachedLosses Small.cache pc 4640371 9999999999 p41 k41 = psum41 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p41 k41).trans (congrArg₂ Nat.add pcheck41 ptotal42)
def psum40 := pval40+psum41
theorem ptotal40 : cachedLosses Small.cache pc 4640371 9999999999 p40 k40 = psum40 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p40 k40).trans (congrArg₂ Nat.add pcheck40 ptotal41)
def psum39 := pval39+psum40
theorem ptotal39 : cachedLosses Small.cache pc 4640371 9999999999 p39 k39 = psum39 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p39 k39).trans (congrArg₂ Nat.add pcheck39 ptotal40)
def psum38 := pval38+psum39
theorem ptotal38 : cachedLosses Small.cache pc 4640371 9999999999 p38 k38 = psum38 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p38 k38).trans (congrArg₂ Nat.add pcheck38 ptotal39)
def psum37 := pval37+psum38
theorem ptotal37 : cachedLosses Small.cache pc 4640371 9999999999 p37 k37 = psum37 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p37 k37).trans (congrArg₂ Nat.add pcheck37 ptotal38)
def psum36 := pval36+psum37
theorem ptotal36 : cachedLosses Small.cache pc 4640371 9999999999 p36 k36 = psum36 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p36 k36).trans (congrArg₂ Nat.add pcheck36 ptotal37)
def psum35 := pval35+psum36
theorem ptotal35 : cachedLosses Small.cache pc 4640371 9999999999 p35 k35 = psum35 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p35 k35).trans (congrArg₂ Nat.add pcheck35 ptotal36)
def psum34 := pval34+psum35
theorem ptotal34 : cachedLosses Small.cache pc 4640371 9999999999 p34 k34 = psum34 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p34 k34).trans (congrArg₂ Nat.add pcheck34 ptotal35)
def psum33 := pval33+psum34
theorem ptotal33 : cachedLosses Small.cache pc 4640371 9999999999 p33 k33 = psum33 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p33 k33).trans (congrArg₂ Nat.add pcheck33 ptotal34)
def psum32 := pval32+psum33
theorem ptotal32 : cachedLosses Small.cache pc 4640371 9999999999 p32 k32 = psum32 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p32 k32).trans (congrArg₂ Nat.add pcheck32 ptotal33)
def psum31 := pval31+psum32
theorem ptotal31 : cachedLosses Small.cache pc 4640371 9999999999 p31 k31 = psum31 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p31 k31).trans (congrArg₂ Nat.add pcheck31 ptotal32)
def psum30 := pval30+psum31
theorem ptotal30 : cachedLosses Small.cache pc 4640371 9999999999 p30 k30 = psum30 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p30 k30).trans (congrArg₂ Nat.add pcheck30 ptotal31)
def psum29 := pval29+psum30
theorem ptotal29 : cachedLosses Small.cache pc 4640371 9999999999 p29 k29 = psum29 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p29 k29).trans (congrArg₂ Nat.add pcheck29 ptotal30)
def psum28 := pval28+psum29
theorem ptotal28 : cachedLosses Small.cache pc 4640371 9999999999 p28 k28 = psum28 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p28 k28).trans (congrArg₂ Nat.add pcheck28 ptotal29)
def psum27 := pval27+psum28
theorem ptotal27 : cachedLosses Small.cache pc 4640371 9999999999 p27 k27 = psum27 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p27 k27).trans (congrArg₂ Nat.add pcheck27 ptotal28)
def psum26 := pval26+psum27
theorem ptotal26 : cachedLosses Small.cache pc 4640371 9999999999 p26 k26 = psum26 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p26 k26).trans (congrArg₂ Nat.add pcheck26 ptotal27)
def psum25 := pval25+psum26
theorem ptotal25 : cachedLosses Small.cache pc 4640371 9999999999 p25 k25 = psum25 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p25 k25).trans (congrArg₂ Nat.add pcheck25 ptotal26)
def psum24 := pval24+psum25
theorem ptotal24 : cachedLosses Small.cache pc 4640371 9999999999 p24 k24 = psum24 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p24 k24).trans (congrArg₂ Nat.add pcheck24 ptotal25)
def psum23 := pval23+psum24
theorem ptotal23 : cachedLosses Small.cache pc 4640371 9999999999 p23 k23 = psum23 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p23 k23).trans (congrArg₂ Nat.add pcheck23 ptotal24)
def psum22 := pval22+psum23
theorem ptotal22 : cachedLosses Small.cache pc 4640371 9999999999 p22 k22 = psum22 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p22 k22).trans (congrArg₂ Nat.add pcheck22 ptotal23)
def psum21 := pval21+psum22
theorem ptotal21 : cachedLosses Small.cache pc 4640371 9999999999 p21 k21 = psum21 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p21 k21).trans (congrArg₂ Nat.add pcheck21 ptotal22)
def psum20 := pval20+psum21
theorem ptotal20 : cachedLosses Small.cache pc 4640371 9999999999 p20 k20 = psum20 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p20 k20).trans (congrArg₂ Nat.add pcheck20 ptotal21)
def psum19 := pval19+psum20
theorem ptotal19 : cachedLosses Small.cache pc 4640371 9999999999 p19 k19 = psum19 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p19 k19).trans (congrArg₂ Nat.add pcheck19 ptotal20)
def psum18 := pval18+psum19
theorem ptotal18 : cachedLosses Small.cache pc 4640371 9999999999 p18 k18 = psum18 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p18 k18).trans (congrArg₂ Nat.add pcheck18 ptotal19)
def psum17 := pval17+psum18
theorem ptotal17 : cachedLosses Small.cache pc 4640371 9999999999 p17 k17 = psum17 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p17 k17).trans (congrArg₂ Nat.add pcheck17 ptotal18)
def psum16 := pval16+psum17
theorem ptotal16 : cachedLosses Small.cache pc 4640371 9999999999 p16 k16 = psum16 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p16 k16).trans (congrArg₂ Nat.add pcheck16 ptotal17)
def psum15 := pval15+psum16
theorem ptotal15 : cachedLosses Small.cache pc 4640371 9999999999 p15 k15 = psum15 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p15 k15).trans (congrArg₂ Nat.add pcheck15 ptotal16)
def psum14 := pval14+psum15
theorem ptotal14 : cachedLosses Small.cache pc 4640371 9999999999 p14 k14 = psum14 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p14 k14).trans (congrArg₂ Nat.add pcheck14 ptotal15)
def psum13 := pval13+psum14
theorem ptotal13 : cachedLosses Small.cache pc 4640371 9999999999 p13 k13 = psum13 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p13 k13).trans (congrArg₂ Nat.add pcheck13 ptotal14)
def psum12 := pval12+psum13
theorem ptotal12 : cachedLosses Small.cache pc 4640371 9999999999 p12 k12 = psum12 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p12 k12).trans (congrArg₂ Nat.add pcheck12 ptotal13)
def psum11 := pval11+psum12
theorem ptotal11 : cachedLosses Small.cache pc 4640371 9999999999 p11 k11 = psum11 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p11 k11).trans (congrArg₂ Nat.add pcheck11 ptotal12)
def psum10 := pval10+psum11
theorem ptotal10 : cachedLosses Small.cache pc 4640371 9999999999 p10 k10 = psum10 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p10 k10).trans (congrArg₂ Nat.add pcheck10 ptotal11)
def psum9 := pval9+psum10
theorem ptotal9 : cachedLosses Small.cache pc 4640371 9999999999 p9 k9 = psum9 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p9 k9).trans (congrArg₂ Nat.add pcheck9 ptotal10)
def psum8 := pval8+psum9
theorem ptotal8 : cachedLosses Small.cache pc 4640371 9999999999 p8 k8 = psum8 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p8 k8).trans (congrArg₂ Nat.add pcheck8 ptotal9)
def psum7 := pval7+psum8
theorem ptotal7 : cachedLosses Small.cache pc 4640371 9999999999 p7 k7 = psum7 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p7 k7).trans (congrArg₂ Nat.add pcheck7 ptotal8)
def psum6 := pval6+psum7
theorem ptotal6 : cachedLosses Small.cache pc 4640371 9999999999 p6 k6 = psum6 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p6 k6).trans (congrArg₂ Nat.add pcheck6 ptotal7)
def psum5 := pval5+psum6
theorem ptotal5 : cachedLosses Small.cache pc 4640371 9999999999 p5 k5 = psum5 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p5 k5).trans (congrArg₂ Nat.add pcheck5 ptotal6)
def psum4 := pval4+psum5
theorem ptotal4 : cachedLosses Small.cache pc 4640371 9999999999 p4 k4 = psum4 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p4 k4).trans (congrArg₂ Nat.add pcheck4 ptotal5)
def psum3 := pval3+psum4
theorem ptotal3 : cachedLosses Small.cache pc 4640371 9999999999 p3 k3 = psum3 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p3 k3).trans (congrArg₂ Nat.add pcheck3 ptotal4)
def psum2 := pval2+psum3
theorem ptotal2 : cachedLosses Small.cache pc 4640371 9999999999 p2 k2 = psum2 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p2 k2).trans (congrArg₂ Nat.add pcheck2 ptotal3)
def psum1 := pval1+psum2
theorem ptotal1 : cachedLosses Small.cache pc 4640371 9999999999 p1 k1 = psum1 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p1 k1).trans (congrArg₂ Nat.add pcheck1 ptotal2)
def psum0 := pval0+psum1
theorem ptotal0 : cachedLosses Small.cache pc 4640371 9999999999 p0 k0 = psum0 :=
  (cached_split Small.cache pc 4640371 9999999999 4 p0 k0).trans (congrArg₂ Nat.add pcheck0 ptotal1)
def qsum73 : ℕ := 0
theorem qtotal73 : sumValues value q73 = qsum73 := by
  rw [show q73=[] by decide +kernel]; rfl
def qsum72 := qval72+qsum73
theorem qtotal72 : sumValues value q72 = qsum72 :=
  (sumValues_split value 128 q72).trans (congrArg₂ Nat.add qcheck72 qtotal73)
def qsum71 := qval71+qsum72
theorem qtotal71 : sumValues value q71 = qsum71 :=
  (sumValues_split value 128 q71).trans (congrArg₂ Nat.add qcheck71 qtotal72)
def qsum70 := qval70+qsum71
theorem qtotal70 : sumValues value q70 = qsum70 :=
  (sumValues_split value 128 q70).trans (congrArg₂ Nat.add qcheck70 qtotal71)
def qsum69 := qval69+qsum70
theorem qtotal69 : sumValues value q69 = qsum69 :=
  (sumValues_split value 128 q69).trans (congrArg₂ Nat.add qcheck69 qtotal70)
def qsum68 := qval68+qsum69
theorem qtotal68 : sumValues value q68 = qsum68 :=
  (sumValues_split value 128 q68).trans (congrArg₂ Nat.add qcheck68 qtotal69)
def qsum67 := qval67+qsum68
theorem qtotal67 : sumValues value q67 = qsum67 :=
  (sumValues_split value 128 q67).trans (congrArg₂ Nat.add qcheck67 qtotal68)
def qsum66 := qval66+qsum67
theorem qtotal66 : sumValues value q66 = qsum66 :=
  (sumValues_split value 128 q66).trans (congrArg₂ Nat.add qcheck66 qtotal67)
def qsum65 := qval65+qsum66
theorem qtotal65 : sumValues value q65 = qsum65 :=
  (sumValues_split value 128 q65).trans (congrArg₂ Nat.add qcheck65 qtotal66)
def qsum64 := qval64+qsum65
theorem qtotal64 : sumValues value q64 = qsum64 :=
  (sumValues_split value 128 q64).trans (congrArg₂ Nat.add qcheck64 qtotal65)
def qsum63 := qval63+qsum64
theorem qtotal63 : sumValues value q63 = qsum63 :=
  (sumValues_split value 128 q63).trans (congrArg₂ Nat.add qcheck63 qtotal64)
def qsum62 := qval62+qsum63
theorem qtotal62 : sumValues value q62 = qsum62 :=
  (sumValues_split value 128 q62).trans (congrArg₂ Nat.add qcheck62 qtotal63)
def qsum61 := qval61+qsum62
theorem qtotal61 : sumValues value q61 = qsum61 :=
  (sumValues_split value 128 q61).trans (congrArg₂ Nat.add qcheck61 qtotal62)
def qsum60 := qval60+qsum61
theorem qtotal60 : sumValues value q60 = qsum60 :=
  (sumValues_split value 128 q60).trans (congrArg₂ Nat.add qcheck60 qtotal61)
def qsum59 := qval59+qsum60
theorem qtotal59 : sumValues value q59 = qsum59 :=
  (sumValues_split value 128 q59).trans (congrArg₂ Nat.add qcheck59 qtotal60)
def qsum58 := qval58+qsum59
theorem qtotal58 : sumValues value q58 = qsum58 :=
  (sumValues_split value 128 q58).trans (congrArg₂ Nat.add qcheck58 qtotal59)
def qsum57 := qval57+qsum58
theorem qtotal57 : sumValues value q57 = qsum57 :=
  (sumValues_split value 128 q57).trans (congrArg₂ Nat.add qcheck57 qtotal58)
def qsum56 := qval56+qsum57
theorem qtotal56 : sumValues value q56 = qsum56 :=
  (sumValues_split value 128 q56).trans (congrArg₂ Nat.add qcheck56 qtotal57)
def qsum55 := qval55+qsum56
theorem qtotal55 : sumValues value q55 = qsum55 :=
  (sumValues_split value 128 q55).trans (congrArg₂ Nat.add qcheck55 qtotal56)
def qsum54 := qval54+qsum55
theorem qtotal54 : sumValues value q54 = qsum54 :=
  (sumValues_split value 128 q54).trans (congrArg₂ Nat.add qcheck54 qtotal55)
def qsum53 := qval53+qsum54
theorem qtotal53 : sumValues value q53 = qsum53 :=
  (sumValues_split value 128 q53).trans (congrArg₂ Nat.add qcheck53 qtotal54)
def qsum52 := qval52+qsum53
theorem qtotal52 : sumValues value q52 = qsum52 :=
  (sumValues_split value 128 q52).trans (congrArg₂ Nat.add qcheck52 qtotal53)
def qsum51 := qval51+qsum52
theorem qtotal51 : sumValues value q51 = qsum51 :=
  (sumValues_split value 128 q51).trans (congrArg₂ Nat.add qcheck51 qtotal52)
def qsum50 := qval50+qsum51
theorem qtotal50 : sumValues value q50 = qsum50 :=
  (sumValues_split value 128 q50).trans (congrArg₂ Nat.add qcheck50 qtotal51)
def qsum49 := qval49+qsum50
theorem qtotal49 : sumValues value q49 = qsum49 :=
  (sumValues_split value 128 q49).trans (congrArg₂ Nat.add qcheck49 qtotal50)
def qsum48 := qval48+qsum49
theorem qtotal48 : sumValues value q48 = qsum48 :=
  (sumValues_split value 128 q48).trans (congrArg₂ Nat.add qcheck48 qtotal49)
def qsum47 := qval47+qsum48
theorem qtotal47 : sumValues value q47 = qsum47 :=
  (sumValues_split value 128 q47).trans (congrArg₂ Nat.add qcheck47 qtotal48)
def qsum46 := qval46+qsum47
theorem qtotal46 : sumValues value q46 = qsum46 :=
  (sumValues_split value 128 q46).trans (congrArg₂ Nat.add qcheck46 qtotal47)
def qsum45 := qval45+qsum46
theorem qtotal45 : sumValues value q45 = qsum45 :=
  (sumValues_split value 128 q45).trans (congrArg₂ Nat.add qcheck45 qtotal46)
def qsum44 := qval44+qsum45
theorem qtotal44 : sumValues value q44 = qsum44 :=
  (sumValues_split value 128 q44).trans (congrArg₂ Nat.add qcheck44 qtotal45)
def qsum43 := qval43+qsum44
theorem qtotal43 : sumValues value q43 = qsum43 :=
  (sumValues_split value 128 q43).trans (congrArg₂ Nat.add qcheck43 qtotal44)
def qsum42 := qval42+qsum43
theorem qtotal42 : sumValues value q42 = qsum42 :=
  (sumValues_split value 128 q42).trans (congrArg₂ Nat.add qcheck42 qtotal43)
def qsum41 := qval41+qsum42
theorem qtotal41 : sumValues value q41 = qsum41 :=
  (sumValues_split value 128 q41).trans (congrArg₂ Nat.add qcheck41 qtotal42)
def qsum40 := qval40+qsum41
theorem qtotal40 : sumValues value q40 = qsum40 :=
  (sumValues_split value 128 q40).trans (congrArg₂ Nat.add qcheck40 qtotal41)
def qsum39 := qval39+qsum40
theorem qtotal39 : sumValues value q39 = qsum39 :=
  (sumValues_split value 128 q39).trans (congrArg₂ Nat.add qcheck39 qtotal40)
def qsum38 := qval38+qsum39
theorem qtotal38 : sumValues value q38 = qsum38 :=
  (sumValues_split value 128 q38).trans (congrArg₂ Nat.add qcheck38 qtotal39)
def qsum37 := qval37+qsum38
theorem qtotal37 : sumValues value q37 = qsum37 :=
  (sumValues_split value 128 q37).trans (congrArg₂ Nat.add qcheck37 qtotal38)
def qsum36 := qval36+qsum37
theorem qtotal36 : sumValues value q36 = qsum36 :=
  (sumValues_split value 128 q36).trans (congrArg₂ Nat.add qcheck36 qtotal37)
def qsum35 := qval35+qsum36
theorem qtotal35 : sumValues value q35 = qsum35 :=
  (sumValues_split value 128 q35).trans (congrArg₂ Nat.add qcheck35 qtotal36)
def qsum34 := qval34+qsum35
theorem qtotal34 : sumValues value q34 = qsum34 :=
  (sumValues_split value 128 q34).trans (congrArg₂ Nat.add qcheck34 qtotal35)
def qsum33 := qval33+qsum34
theorem qtotal33 : sumValues value q33 = qsum33 :=
  (sumValues_split value 128 q33).trans (congrArg₂ Nat.add qcheck33 qtotal34)
def qsum32 := qval32+qsum33
theorem qtotal32 : sumValues value q32 = qsum32 :=
  (sumValues_split value 128 q32).trans (congrArg₂ Nat.add qcheck32 qtotal33)
def qsum31 := qval31+qsum32
theorem qtotal31 : sumValues value q31 = qsum31 :=
  (sumValues_split value 128 q31).trans (congrArg₂ Nat.add qcheck31 qtotal32)
def qsum30 := qval30+qsum31
theorem qtotal30 : sumValues value q30 = qsum30 :=
  (sumValues_split value 128 q30).trans (congrArg₂ Nat.add qcheck30 qtotal31)
def qsum29 := qval29+qsum30
theorem qtotal29 : sumValues value q29 = qsum29 :=
  (sumValues_split value 128 q29).trans (congrArg₂ Nat.add qcheck29 qtotal30)
def qsum28 := qval28+qsum29
theorem qtotal28 : sumValues value q28 = qsum28 :=
  (sumValues_split value 128 q28).trans (congrArg₂ Nat.add qcheck28 qtotal29)
def qsum27 := qval27+qsum28
theorem qtotal27 : sumValues value q27 = qsum27 :=
  (sumValues_split value 128 q27).trans (congrArg₂ Nat.add qcheck27 qtotal28)
def qsum26 := qval26+qsum27
theorem qtotal26 : sumValues value q26 = qsum26 :=
  (sumValues_split value 128 q26).trans (congrArg₂ Nat.add qcheck26 qtotal27)
def qsum25 := qval25+qsum26
theorem qtotal25 : sumValues value q25 = qsum25 :=
  (sumValues_split value 128 q25).trans (congrArg₂ Nat.add qcheck25 qtotal26)
def qsum24 := qval24+qsum25
theorem qtotal24 : sumValues value q24 = qsum24 :=
  (sumValues_split value 128 q24).trans (congrArg₂ Nat.add qcheck24 qtotal25)
def qsum23 := qval23+qsum24
theorem qtotal23 : sumValues value q23 = qsum23 :=
  (sumValues_split value 128 q23).trans (congrArg₂ Nat.add qcheck23 qtotal24)
def qsum22 := qval22+qsum23
theorem qtotal22 : sumValues value q22 = qsum22 :=
  (sumValues_split value 128 q22).trans (congrArg₂ Nat.add qcheck22 qtotal23)
def qsum21 := qval21+qsum22
theorem qtotal21 : sumValues value q21 = qsum21 :=
  (sumValues_split value 128 q21).trans (congrArg₂ Nat.add qcheck21 qtotal22)
def qsum20 := qval20+qsum21
theorem qtotal20 : sumValues value q20 = qsum20 :=
  (sumValues_split value 128 q20).trans (congrArg₂ Nat.add qcheck20 qtotal21)
def qsum19 := qval19+qsum20
theorem qtotal19 : sumValues value q19 = qsum19 :=
  (sumValues_split value 128 q19).trans (congrArg₂ Nat.add qcheck19 qtotal20)
def qsum18 := qval18+qsum19
theorem qtotal18 : sumValues value q18 = qsum18 :=
  (sumValues_split value 128 q18).trans (congrArg₂ Nat.add qcheck18 qtotal19)
def qsum17 := qval17+qsum18
theorem qtotal17 : sumValues value q17 = qsum17 :=
  (sumValues_split value 128 q17).trans (congrArg₂ Nat.add qcheck17 qtotal18)
def qsum16 := qval16+qsum17
theorem qtotal16 : sumValues value q16 = qsum16 :=
  (sumValues_split value 128 q16).trans (congrArg₂ Nat.add qcheck16 qtotal17)
def qsum15 := qval15+qsum16
theorem qtotal15 : sumValues value q15 = qsum15 :=
  (sumValues_split value 128 q15).trans (congrArg₂ Nat.add qcheck15 qtotal16)
def qsum14 := qval14+qsum15
theorem qtotal14 : sumValues value q14 = qsum14 :=
  (sumValues_split value 128 q14).trans (congrArg₂ Nat.add qcheck14 qtotal15)
def qsum13 := qval13+qsum14
theorem qtotal13 : sumValues value q13 = qsum13 :=
  (sumValues_split value 128 q13).trans (congrArg₂ Nat.add qcheck13 qtotal14)
def qsum12 := qval12+qsum13
theorem qtotal12 : sumValues value q12 = qsum12 :=
  (sumValues_split value 128 q12).trans (congrArg₂ Nat.add qcheck12 qtotal13)
def qsum11 := qval11+qsum12
theorem qtotal11 : sumValues value q11 = qsum11 :=
  (sumValues_split value 128 q11).trans (congrArg₂ Nat.add qcheck11 qtotal12)
def qsum10 := qval10+qsum11
theorem qtotal10 : sumValues value q10 = qsum10 :=
  (sumValues_split value 128 q10).trans (congrArg₂ Nat.add qcheck10 qtotal11)
def qsum9 := qval9+qsum10
theorem qtotal9 : sumValues value q9 = qsum9 :=
  (sumValues_split value 128 q9).trans (congrArg₂ Nat.add qcheck9 qtotal10)
def qsum8 := qval8+qsum9
theorem qtotal8 : sumValues value q8 = qsum8 :=
  (sumValues_split value 128 q8).trans (congrArg₂ Nat.add qcheck8 qtotal9)
def qsum7 := qval7+qsum8
theorem qtotal7 : sumValues value q7 = qsum7 :=
  (sumValues_split value 128 q7).trans (congrArg₂ Nat.add qcheck7 qtotal8)
def qsum6 := qval6+qsum7
theorem qtotal6 : sumValues value q6 = qsum6 :=
  (sumValues_split value 128 q6).trans (congrArg₂ Nat.add qcheck6 qtotal7)
def qsum5 := qval5+qsum6
theorem qtotal5 : sumValues value q5 = qsum5 :=
  (sumValues_split value 128 q5).trans (congrArg₂ Nat.add qcheck5 qtotal6)
def qsum4 := qval4+qsum5
theorem qtotal4 : sumValues value q4 = qsum4 :=
  (sumValues_split value 128 q4).trans (congrArg₂ Nat.add qcheck4 qtotal5)
def qsum3 := qval3+qsum4
theorem qtotal3 : sumValues value q3 = qsum3 :=
  (sumValues_split value 128 q3).trans (congrArg₂ Nat.add qcheck3 qtotal4)
def qsum2 := qval2+qsum3
theorem qtotal2 : sumValues value q2 = qsum2 :=
  (sumValues_split value 128 q2).trans (congrArg₂ Nat.add qcheck2 qtotal3)
def qsum1 := qval1+qsum2
theorem qtotal1 : sumValues value q1 = qsum1 :=
  (sumValues_split value 128 q1).trans (congrArg₂ Nat.add qcheck1 qtotal2)
def qsum0 := qval0+qsum1
theorem qtotal0 : sumValues value q0 = qsum0 :=
  (sumValues_split value 128 q0).trans (congrArg₂ Nat.add qcheck0 qtotal1)
theorem certified : Firoozbakht.below 10 = Firoozbakht.tabulated 10 := by
  have count : (9999999999:ℕ).primeCounting=Firoozbakht.tabulated 10 :=
    cached_from_losses Small.valid (x:=9999999999) (y:=2154) oracle (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide)
      ps_ok (by rw [show Nat.sqrt 9999999999=99999 by decide +kernel]; exact qs_ok) ptotal0 qtotal0 (by decide +kernel)
  exact ((Nat.primeCounting_sub_one (10^10)).symm).trans count
end FiroozCount.Flat10
#print axioms FiroozCount.Flat10.certified
