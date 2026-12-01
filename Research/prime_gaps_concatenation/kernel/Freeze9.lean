import BigBuffers
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Frozen9
def basePrimes : List ℕ := eval% fastList 999
theorem base_ok : basePrimes=fastList 999 := by decide +kernel
def buf0 : ℕ := eval% primeBits 131072 0 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok0 : primeBits 131072 0 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf0 := by decide +kernel
def buf1 : ℕ := eval% primeBits 131072 131072 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok1 : primeBits 131072 131072 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf1 := by decide +kernel
def buf2 : ℕ := eval% primeBits 131072 262144 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok2 : primeBits 131072 262144 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf2 := by decide +kernel
def buf3 : ℕ := eval% primeBits 131072 393216 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok3 : primeBits 131072 393216 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf3 := by decide +kernel
def buf4 : ℕ := eval% primeBits 131072 524288 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok4 : primeBits 131072 524288 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf4 := by decide +kernel
def buf5 : ℕ := eval% primeBits 131072 655360 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok5 : primeBits 131072 655360 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf5 := by decide +kernel
def buf6 : ℕ := eval% primeBits 131072 786432 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok6 : primeBits 131072 786432 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf6 := by decide +kernel
def buf7 : ℕ := eval% primeBits 131072 917504 (basePrimes.map (rowOf 131072)) (flags basePrimes)
theorem buf_ok7 : primeBits 131072 917504 (basePrimes.map (rowOf 131072)) (flags basePrimes)=buf7 := by decide +kernel
def buf : ℕ → ℕ
  | 0 => buf0
  | 1 => buf1
  | 2 => buf2
  | 3 => buf3
  | 4 => buf4
  | 5 => buf5
  | 6 => buf6
  | 7 => buf7
  | _ => 0
theorem buf_spec : bitSource buf 131072 999001 := by
  intro j i hi hc
  have bound : j<8 := by omega
  interval_cases j
  · exact buffer_bits base_ok buf_ok0 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok1 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok2 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok3 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok4 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok5 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok6 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok7 (by decide) hi (by omega)
def gen := subBits buf 256 512
def tree : RankTree := eval% build gen 256 12 0
theorem tree_ok : tree=build gen 256 12 0 := by decide +kernel
def pc := lookup 256 12 tree
theorem oracle : ∀ t≤999000,pc t=t.primeCounting :=
  oracle_of_tree (sub_source (width:=256) (stride:=512) (by decide) buf_spec) (by decide) (by decide) tree_ok
def ps : List ℕ := eval% fastLevels 1000
theorem ps_ok : ps=fastLevels 1000 := by decide +kernel
def qs : List ℕ := eval% (fastList 31622).filter (fun p => 1000<p)
theorem qs_ok : qs=(fastList 31622).filter (fun p => 1000<p) := by decide +kernel
def p0 := ps
def k0 := ps.length+4
def q0 := qs
def value (p : ℕ) := pc (999999999/p)-pc (p-1)
def pval0 : ℕ := eval% lossSlice pc 999000 999999999 8 p0 k0
theorem pcheck0 : lossSlice pc 999000 999999999 8 p0 k0=pval0 := by decide +kernel
def p1 := p0.drop 8
def k1 := k0-8
def pval1 : ℕ := eval% lossSlice pc 999000 999999999 8 p1 k1
theorem pcheck1 : lossSlice pc 999000 999999999 8 p1 k1=pval1 := by decide +kernel
def p2 := p1.drop 8
def k2 := k1-8
def pval2 : ℕ := eval% lossSlice pc 999000 999999999 8 p2 k2
theorem pcheck2 : lossSlice pc 999000 999999999 8 p2 k2=pval2 := by decide +kernel
def p3 := p2.drop 8
def k3 := k2-8
def pval3 : ℕ := eval% lossSlice pc 999000 999999999 8 p3 k3
theorem pcheck3 : lossSlice pc 999000 999999999 8 p3 k3=pval3 := by decide +kernel
def p4 := p3.drop 8
def k4 := k3-8
def pval4 : ℕ := eval% lossSlice pc 999000 999999999 8 p4 k4
theorem pcheck4 : lossSlice pc 999000 999999999 8 p4 k4=pval4 := by decide +kernel
def p5 := p4.drop 8
def k5 := k4-8
def pval5 : ℕ := eval% lossSlice pc 999000 999999999 8 p5 k5
theorem pcheck5 : lossSlice pc 999000 999999999 8 p5 k5=pval5 := by decide +kernel
def p6 := p5.drop 8
def k6 := k5-8
def pval6 : ℕ := eval% lossSlice pc 999000 999999999 8 p6 k6
theorem pcheck6 : lossSlice pc 999000 999999999 8 p6 k6=pval6 := by decide +kernel
def p7 := p6.drop 8
def k7 := k6-8
def pval7 : ℕ := eval% lossSlice pc 999000 999999999 8 p7 k7
theorem pcheck7 : lossSlice pc 999000 999999999 8 p7 k7=pval7 := by decide +kernel
def p8 := p7.drop 8
def k8 := k7-8
def pval8 : ℕ := eval% lossSlice pc 999000 999999999 8 p8 k8
theorem pcheck8 : lossSlice pc 999000 999999999 8 p8 k8=pval8 := by decide +kernel
def p9 := p8.drop 8
def k9 := k8-8
def pval9 : ℕ := eval% lossSlice pc 999000 999999999 8 p9 k9
theorem pcheck9 : lossSlice pc 999000 999999999 8 p9 k9=pval9 := by decide +kernel
def p10 := p9.drop 8
def k10 := k9-8
def pval10 : ℕ := eval% lossSlice pc 999000 999999999 8 p10 k10
theorem pcheck10 : lossSlice pc 999000 999999999 8 p10 k10=pval10 := by decide +kernel
def p11 := p10.drop 8
def k11 := k10-8
def pval11 : ℕ := eval% lossSlice pc 999000 999999999 8 p11 k11
theorem pcheck11 : lossSlice pc 999000 999999999 8 p11 k11=pval11 := by decide +kernel
def p12 := p11.drop 8
def k12 := k11-8
def pval12 : ℕ := eval% lossSlice pc 999000 999999999 8 p12 k12
theorem pcheck12 : lossSlice pc 999000 999999999 8 p12 k12=pval12 := by decide +kernel
def p13 := p12.drop 8
def k13 := k12-8
def pval13 : ℕ := eval% lossSlice pc 999000 999999999 8 p13 k13
theorem pcheck13 : lossSlice pc 999000 999999999 8 p13 k13=pval13 := by decide +kernel
def p14 := p13.drop 8
def k14 := k13-8
def pval14 : ℕ := eval% lossSlice pc 999000 999999999 8 p14 k14
theorem pcheck14 : lossSlice pc 999000 999999999 8 p14 k14=pval14 := by decide +kernel
def p15 := p14.drop 8
def k15 := k14-8
def pval15 : ℕ := eval% lossSlice pc 999000 999999999 8 p15 k15
theorem pcheck15 : lossSlice pc 999000 999999999 8 p15 k15=pval15 := by decide +kernel
def p16 := p15.drop 8
def k16 := k15-8
def pval16 : ℕ := eval% lossSlice pc 999000 999999999 8 p16 k16
theorem pcheck16 : lossSlice pc 999000 999999999 8 p16 k16=pval16 := by decide +kernel
def p17 := p16.drop 8
def k17 := k16-8
def pval17 : ℕ := eval% lossSlice pc 999000 999999999 8 p17 k17
theorem pcheck17 : lossSlice pc 999000 999999999 8 p17 k17=pval17 := by decide +kernel
def p18 := p17.drop 8
def k18 := k17-8
def pval18 : ℕ := eval% lossSlice pc 999000 999999999 8 p18 k18
theorem pcheck18 : lossSlice pc 999000 999999999 8 p18 k18=pval18 := by decide +kernel
def p19 := p18.drop 8
def k19 := k18-8
def pval19 : ℕ := eval% lossSlice pc 999000 999999999 8 p19 k19
theorem pcheck19 : lossSlice pc 999000 999999999 8 p19 k19=pval19 := by decide +kernel
def p20 := p19.drop 8
def k20 := k19-8
def pval20 : ℕ := eval% lossSlice pc 999000 999999999 8 p20 k20
theorem pcheck20 : lossSlice pc 999000 999999999 8 p20 k20=pval20 := by decide +kernel
def p21 := p20.drop 8
def k21 := k20-8
def psum21 : ℕ := 0
theorem ptotal21 : losses pc 999000 999999999 p21 k21 = psum21 := by
  rw [show p21=[] by decide +kernel]; rfl
def psum20 := pval20+psum21
theorem ptotal20 : losses pc 999000 999999999 p20 k20 = psum20 :=
  (slice_split pc 999000 999999999 8 p20 k20).trans (congrArg₂ Nat.add pcheck20 ptotal21)
def psum19 := pval19+psum20
theorem ptotal19 : losses pc 999000 999999999 p19 k19 = psum19 :=
  (slice_split pc 999000 999999999 8 p19 k19).trans (congrArg₂ Nat.add pcheck19 ptotal20)
def psum18 := pval18+psum19
theorem ptotal18 : losses pc 999000 999999999 p18 k18 = psum18 :=
  (slice_split pc 999000 999999999 8 p18 k18).trans (congrArg₂ Nat.add pcheck18 ptotal19)
def psum17 := pval17+psum18
theorem ptotal17 : losses pc 999000 999999999 p17 k17 = psum17 :=
  (slice_split pc 999000 999999999 8 p17 k17).trans (congrArg₂ Nat.add pcheck17 ptotal18)
def psum16 := pval16+psum17
theorem ptotal16 : losses pc 999000 999999999 p16 k16 = psum16 :=
  (slice_split pc 999000 999999999 8 p16 k16).trans (congrArg₂ Nat.add pcheck16 ptotal17)
def psum15 := pval15+psum16
theorem ptotal15 : losses pc 999000 999999999 p15 k15 = psum15 :=
  (slice_split pc 999000 999999999 8 p15 k15).trans (congrArg₂ Nat.add pcheck15 ptotal16)
def psum14 := pval14+psum15
theorem ptotal14 : losses pc 999000 999999999 p14 k14 = psum14 :=
  (slice_split pc 999000 999999999 8 p14 k14).trans (congrArg₂ Nat.add pcheck14 ptotal15)
def psum13 := pval13+psum14
theorem ptotal13 : losses pc 999000 999999999 p13 k13 = psum13 :=
  (slice_split pc 999000 999999999 8 p13 k13).trans (congrArg₂ Nat.add pcheck13 ptotal14)
def psum12 := pval12+psum13
theorem ptotal12 : losses pc 999000 999999999 p12 k12 = psum12 :=
  (slice_split pc 999000 999999999 8 p12 k12).trans (congrArg₂ Nat.add pcheck12 ptotal13)
def psum11 := pval11+psum12
theorem ptotal11 : losses pc 999000 999999999 p11 k11 = psum11 :=
  (slice_split pc 999000 999999999 8 p11 k11).trans (congrArg₂ Nat.add pcheck11 ptotal12)
def psum10 := pval10+psum11
theorem ptotal10 : losses pc 999000 999999999 p10 k10 = psum10 :=
  (slice_split pc 999000 999999999 8 p10 k10).trans (congrArg₂ Nat.add pcheck10 ptotal11)
def psum9 := pval9+psum10
theorem ptotal9 : losses pc 999000 999999999 p9 k9 = psum9 :=
  (slice_split pc 999000 999999999 8 p9 k9).trans (congrArg₂ Nat.add pcheck9 ptotal10)
def psum8 := pval8+psum9
theorem ptotal8 : losses pc 999000 999999999 p8 k8 = psum8 :=
  (slice_split pc 999000 999999999 8 p8 k8).trans (congrArg₂ Nat.add pcheck8 ptotal9)
def psum7 := pval7+psum8
theorem ptotal7 : losses pc 999000 999999999 p7 k7 = psum7 :=
  (slice_split pc 999000 999999999 8 p7 k7).trans (congrArg₂ Nat.add pcheck7 ptotal8)
def psum6 := pval6+psum7
theorem ptotal6 : losses pc 999000 999999999 p6 k6 = psum6 :=
  (slice_split pc 999000 999999999 8 p6 k6).trans (congrArg₂ Nat.add pcheck6 ptotal7)
def psum5 := pval5+psum6
theorem ptotal5 : losses pc 999000 999999999 p5 k5 = psum5 :=
  (slice_split pc 999000 999999999 8 p5 k5).trans (congrArg₂ Nat.add pcheck5 ptotal6)
def psum4 := pval4+psum5
theorem ptotal4 : losses pc 999000 999999999 p4 k4 = psum4 :=
  (slice_split pc 999000 999999999 8 p4 k4).trans (congrArg₂ Nat.add pcheck4 ptotal5)
def psum3 := pval3+psum4
theorem ptotal3 : losses pc 999000 999999999 p3 k3 = psum3 :=
  (slice_split pc 999000 999999999 8 p3 k3).trans (congrArg₂ Nat.add pcheck3 ptotal4)
def psum2 := pval2+psum3
theorem ptotal2 : losses pc 999000 999999999 p2 k2 = psum2 :=
  (slice_split pc 999000 999999999 8 p2 k2).trans (congrArg₂ Nat.add pcheck2 ptotal3)
def psum1 := pval1+psum2
theorem ptotal1 : losses pc 999000 999999999 p1 k1 = psum1 :=
  (slice_split pc 999000 999999999 8 p1 k1).trans (congrArg₂ Nat.add pcheck1 ptotal2)
def psum0 := pval0+psum1
theorem ptotal0 : losses pc 999000 999999999 p0 k0 = psum0 :=
  (slice_split pc 999000 999999999 8 p0 k0).trans (congrArg₂ Nat.add pcheck0 ptotal1)
def qval0 : ℕ := eval% sumValues value (q0.take 128)
theorem qcheck0 : sumValues value (q0.take 128)=qval0 := by decide +kernel
def q1 := q0.drop 128
def qval1 : ℕ := eval% sumValues value (q1.take 128)
theorem qcheck1 : sumValues value (q1.take 128)=qval1 := by decide +kernel
def q2 := q1.drop 128
def qval2 : ℕ := eval% sumValues value (q2.take 128)
theorem qcheck2 : sumValues value (q2.take 128)=qval2 := by decide +kernel
def q3 := q2.drop 128
def qval3 : ℕ := eval% sumValues value (q3.take 128)
theorem qcheck3 : sumValues value (q3.take 128)=qval3 := by decide +kernel
def q4 := q3.drop 128
def qval4 : ℕ := eval% sumValues value (q4.take 128)
theorem qcheck4 : sumValues value (q4.take 128)=qval4 := by decide +kernel
def q5 := q4.drop 128
def qval5 : ℕ := eval% sumValues value (q5.take 128)
theorem qcheck5 : sumValues value (q5.take 128)=qval5 := by decide +kernel
def q6 := q5.drop 128
def qval6 : ℕ := eval% sumValues value (q6.take 128)
theorem qcheck6 : sumValues value (q6.take 128)=qval6 := by decide +kernel
def q7 := q6.drop 128
def qval7 : ℕ := eval% sumValues value (q7.take 128)
theorem qcheck7 : sumValues value (q7.take 128)=qval7 := by decide +kernel
def q8 := q7.drop 128
def qval8 : ℕ := eval% sumValues value (q8.take 128)
theorem qcheck8 : sumValues value (q8.take 128)=qval8 := by decide +kernel
def q9 := q8.drop 128
def qval9 : ℕ := eval% sumValues value (q9.take 128)
theorem qcheck9 : sumValues value (q9.take 128)=qval9 := by decide +kernel
def q10 := q9.drop 128
def qval10 : ℕ := eval% sumValues value (q10.take 128)
theorem qcheck10 : sumValues value (q10.take 128)=qval10 := by decide +kernel
def q11 := q10.drop 128
def qval11 : ℕ := eval% sumValues value (q11.take 128)
theorem qcheck11 : sumValues value (q11.take 128)=qval11 := by decide +kernel
def q12 := q11.drop 128
def qval12 : ℕ := eval% sumValues value (q12.take 128)
theorem qcheck12 : sumValues value (q12.take 128)=qval12 := by decide +kernel
def q13 := q12.drop 128
def qval13 : ℕ := eval% sumValues value (q13.take 128)
theorem qcheck13 : sumValues value (q13.take 128)=qval13 := by decide +kernel
def q14 := q13.drop 128
def qval14 : ℕ := eval% sumValues value (q14.take 128)
theorem qcheck14 : sumValues value (q14.take 128)=qval14 := by decide +kernel
def q15 := q14.drop 128
def qval15 : ℕ := eval% sumValues value (q15.take 128)
theorem qcheck15 : sumValues value (q15.take 128)=qval15 := by decide +kernel
def q16 := q15.drop 128
def qval16 : ℕ := eval% sumValues value (q16.take 128)
theorem qcheck16 : sumValues value (q16.take 128)=qval16 := by decide +kernel
def q17 := q16.drop 128
def qval17 : ℕ := eval% sumValues value (q17.take 128)
theorem qcheck17 : sumValues value (q17.take 128)=qval17 := by decide +kernel
def q18 := q17.drop 128
def qval18 : ℕ := eval% sumValues value (q18.take 128)
theorem qcheck18 : sumValues value (q18.take 128)=qval18 := by decide +kernel
def q19 := q18.drop 128
def qval19 : ℕ := eval% sumValues value (q19.take 128)
theorem qcheck19 : sumValues value (q19.take 128)=qval19 := by decide +kernel
def q20 := q19.drop 128
def qval20 : ℕ := eval% sumValues value (q20.take 128)
theorem qcheck20 : sumValues value (q20.take 128)=qval20 := by decide +kernel
def q21 := q20.drop 128
def qval21 : ℕ := eval% sumValues value (q21.take 128)
theorem qcheck21 : sumValues value (q21.take 128)=qval21 := by decide +kernel
def q22 := q21.drop 128
def qval22 : ℕ := eval% sumValues value (q22.take 128)
theorem qcheck22 : sumValues value (q22.take 128)=qval22 := by decide +kernel
def q23 := q22.drop 128
def qval23 : ℕ := eval% sumValues value (q23.take 128)
theorem qcheck23 : sumValues value (q23.take 128)=qval23 := by decide +kernel
def q24 := q23.drop 128
def qval24 : ℕ := eval% sumValues value (q24.take 128)
theorem qcheck24 : sumValues value (q24.take 128)=qval24 := by decide +kernel
def q25 := q24.drop 128
def qval25 : ℕ := eval% sumValues value (q25.take 128)
theorem qcheck25 : sumValues value (q25.take 128)=qval25 := by decide +kernel
def q26 := q25.drop 128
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
    from_losses (x:=999999999) (y:=1000) oracle (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide)
      ps_ok (by rw [show Nat.sqrt 999999999=31622 by decide +kernel]; exact qs_ok) ptotal0 qtotal0 (by decide +kernel)
  exact ((Nat.primeCounting_sub_one (10^9)).symm).trans count
end FiroozCount.Frozen9
#print axioms FiroozCount.Frozen9.certified
