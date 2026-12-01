import Flat9P0
import Flat9P1
import Flat9P2
import Flat9Q0
import Flat9Q1
import Flat9Q2
import Flat9Q3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def psum21 : ℕ := 0
theorem ptotal21 : cachedLosses Small.cache pc 999000 999999999 p21 k21 = psum21 := by
  rw [show p21=[] by decide +kernel]; rfl
def psum20 := pval20+psum21
theorem ptotal20 : cachedLosses Small.cache pc 999000 999999999 p20 k20 = psum20 :=
  (cached_split Small.cache pc 999000 999999999 8 p20 k20).trans (congrArg₂ Nat.add pcheck20 ptotal21)
def psum19 := pval19+psum20
theorem ptotal19 : cachedLosses Small.cache pc 999000 999999999 p19 k19 = psum19 :=
  (cached_split Small.cache pc 999000 999999999 8 p19 k19).trans (congrArg₂ Nat.add pcheck19 ptotal20)
def psum18 := pval18+psum19
theorem ptotal18 : cachedLosses Small.cache pc 999000 999999999 p18 k18 = psum18 :=
  (cached_split Small.cache pc 999000 999999999 8 p18 k18).trans (congrArg₂ Nat.add pcheck18 ptotal19)
def psum17 := pval17+psum18
theorem ptotal17 : cachedLosses Small.cache pc 999000 999999999 p17 k17 = psum17 :=
  (cached_split Small.cache pc 999000 999999999 8 p17 k17).trans (congrArg₂ Nat.add pcheck17 ptotal18)
def psum16 := pval16+psum17
theorem ptotal16 : cachedLosses Small.cache pc 999000 999999999 p16 k16 = psum16 :=
  (cached_split Small.cache pc 999000 999999999 8 p16 k16).trans (congrArg₂ Nat.add pcheck16 ptotal17)
def psum15 := pval15+psum16
theorem ptotal15 : cachedLosses Small.cache pc 999000 999999999 p15 k15 = psum15 :=
  (cached_split Small.cache pc 999000 999999999 8 p15 k15).trans (congrArg₂ Nat.add pcheck15 ptotal16)
def psum14 := pval14+psum15
theorem ptotal14 : cachedLosses Small.cache pc 999000 999999999 p14 k14 = psum14 :=
  (cached_split Small.cache pc 999000 999999999 8 p14 k14).trans (congrArg₂ Nat.add pcheck14 ptotal15)
def psum13 := pval13+psum14
theorem ptotal13 : cachedLosses Small.cache pc 999000 999999999 p13 k13 = psum13 :=
  (cached_split Small.cache pc 999000 999999999 8 p13 k13).trans (congrArg₂ Nat.add pcheck13 ptotal14)
def psum12 := pval12+psum13
theorem ptotal12 : cachedLosses Small.cache pc 999000 999999999 p12 k12 = psum12 :=
  (cached_split Small.cache pc 999000 999999999 8 p12 k12).trans (congrArg₂ Nat.add pcheck12 ptotal13)
def psum11 := pval11+psum12
theorem ptotal11 : cachedLosses Small.cache pc 999000 999999999 p11 k11 = psum11 :=
  (cached_split Small.cache pc 999000 999999999 8 p11 k11).trans (congrArg₂ Nat.add pcheck11 ptotal12)
def psum10 := pval10+psum11
theorem ptotal10 : cachedLosses Small.cache pc 999000 999999999 p10 k10 = psum10 :=
  (cached_split Small.cache pc 999000 999999999 8 p10 k10).trans (congrArg₂ Nat.add pcheck10 ptotal11)
def psum9 := pval9+psum10
theorem ptotal9 : cachedLosses Small.cache pc 999000 999999999 p9 k9 = psum9 :=
  (cached_split Small.cache pc 999000 999999999 8 p9 k9).trans (congrArg₂ Nat.add pcheck9 ptotal10)
def psum8 := pval8+psum9
theorem ptotal8 : cachedLosses Small.cache pc 999000 999999999 p8 k8 = psum8 :=
  (cached_split Small.cache pc 999000 999999999 8 p8 k8).trans (congrArg₂ Nat.add pcheck8 ptotal9)
def psum7 := pval7+psum8
theorem ptotal7 : cachedLosses Small.cache pc 999000 999999999 p7 k7 = psum7 :=
  (cached_split Small.cache pc 999000 999999999 8 p7 k7).trans (congrArg₂ Nat.add pcheck7 ptotal8)
def psum6 := pval6+psum7
theorem ptotal6 : cachedLosses Small.cache pc 999000 999999999 p6 k6 = psum6 :=
  (cached_split Small.cache pc 999000 999999999 8 p6 k6).trans (congrArg₂ Nat.add pcheck6 ptotal7)
def psum5 := pval5+psum6
theorem ptotal5 : cachedLosses Small.cache pc 999000 999999999 p5 k5 = psum5 :=
  (cached_split Small.cache pc 999000 999999999 8 p5 k5).trans (congrArg₂ Nat.add pcheck5 ptotal6)
def psum4 := pval4+psum5
theorem ptotal4 : cachedLosses Small.cache pc 999000 999999999 p4 k4 = psum4 :=
  (cached_split Small.cache pc 999000 999999999 8 p4 k4).trans (congrArg₂ Nat.add pcheck4 ptotal5)
def psum3 := pval3+psum4
theorem ptotal3 : cachedLosses Small.cache pc 999000 999999999 p3 k3 = psum3 :=
  (cached_split Small.cache pc 999000 999999999 8 p3 k3).trans (congrArg₂ Nat.add pcheck3 ptotal4)
def psum2 := pval2+psum3
theorem ptotal2 : cachedLosses Small.cache pc 999000 999999999 p2 k2 = psum2 :=
  (cached_split Small.cache pc 999000 999999999 8 p2 k2).trans (congrArg₂ Nat.add pcheck2 ptotal3)
def psum1 := pval1+psum2
theorem ptotal1 : cachedLosses Small.cache pc 999000 999999999 p1 k1 = psum1 :=
  (cached_split Small.cache pc 999000 999999999 8 p1 k1).trans (congrArg₂ Nat.add pcheck1 ptotal2)
def psum0 := pval0+psum1
theorem ptotal0 : cachedLosses Small.cache pc 999000 999999999 p0 k0 = psum0 :=
  (cached_split Small.cache pc 999000 999999999 8 p0 k0).trans (congrArg₂ Nat.add pcheck0 ptotal1)
def qsum26 : ℕ := 0
theorem qtotal26 : sumValues value q26 = qsum26 := by
  rw [show q26=[] by decide +kernel]; rfl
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
theorem certified : Firoozbakht.below 9 = Firoozbakht.tabulated 9 := by
  have count : (999999999:ℕ).primeCounting=Firoozbakht.tabulated 9 :=
    cached_from_losses Small.valid (x:=999999999) (y:=1000) oracle (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide)
      ps_ok (by rw [show Nat.sqrt 999999999=31622 by decide +kernel]; exact qs_ok) ptotal0 qtotal0 (by decide +kernel)
  exact ((Nat.primeCounting_sub_one (10^9)).symm).trans count
end FiroozCount.Flat9
#print axioms FiroozCount.Flat9.certified
