import BigBuffers
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Frozen10
def basePrimes : List ℕ := eval% fastList 2154
theorem base_ok : basePrimes=fastList 2154 := by decide +kernel
def buf0 : ℕ := eval% primeBits 262144 0 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok0 : primeBits 262144 0 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf0 := by decide +kernel
def buf1 : ℕ := eval% primeBits 262144 262144 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok1 : primeBits 262144 262144 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf1 := by decide +kernel
def buf2 : ℕ := eval% primeBits 262144 524288 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok2 : primeBits 262144 524288 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf2 := by decide +kernel
def buf3 : ℕ := eval% primeBits 262144 786432 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok3 : primeBits 262144 786432 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf3 := by decide +kernel
def buf4 : ℕ := eval% primeBits 262144 1048576 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok4 : primeBits 262144 1048576 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf4 := by decide +kernel
def buf5 : ℕ := eval% primeBits 262144 1310720 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok5 : primeBits 262144 1310720 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf5 := by decide +kernel
def buf6 : ℕ := eval% primeBits 262144 1572864 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok6 : primeBits 262144 1572864 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf6 := by decide +kernel
def buf7 : ℕ := eval% primeBits 262144 1835008 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok7 : primeBits 262144 1835008 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf7 := by decide +kernel
def buf8 : ℕ := eval% primeBits 262144 2097152 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok8 : primeBits 262144 2097152 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf8 := by decide +kernel
def buf9 : ℕ := eval% primeBits 262144 2359296 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok9 : primeBits 262144 2359296 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf9 := by decide +kernel
def buf10 : ℕ := eval% primeBits 262144 2621440 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok10 : primeBits 262144 2621440 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf10 := by decide +kernel
def buf11 : ℕ := eval% primeBits 262144 2883584 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok11 : primeBits 262144 2883584 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf11 := by decide +kernel
def buf12 : ℕ := eval% primeBits 262144 3145728 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok12 : primeBits 262144 3145728 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf12 := by decide +kernel
def buf13 : ℕ := eval% primeBits 262144 3407872 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok13 : primeBits 262144 3407872 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf13 := by decide +kernel
def buf14 : ℕ := eval% primeBits 262144 3670016 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok14 : primeBits 262144 3670016 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf14 := by decide +kernel
def buf15 : ℕ := eval% primeBits 262144 3932160 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok15 : primeBits 262144 3932160 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf15 := by decide +kernel
def buf16 : ℕ := eval% primeBits 262144 4194304 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok16 : primeBits 262144 4194304 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf16 := by decide +kernel
def buf17 : ℕ := eval% primeBits 262144 4456448 (basePrimes.map (rowOf 262144)) (flags basePrimes)
theorem buf_ok17 : primeBits 262144 4456448 (basePrimes.map (rowOf 262144)) (flags basePrimes)=buf17 := by decide +kernel
def buf : ℕ → ℕ
  | 0 => buf0
  | 1 => buf1
  | 2 => buf2
  | 3 => buf3
  | 4 => buf4
  | 5 => buf5
  | 6 => buf6
  | 7 => buf7
  | 8 => buf8
  | 9 => buf9
  | 10 => buf10
  | 11 => buf11
  | 12 => buf12
  | 13 => buf13
  | 14 => buf14
  | 15 => buf15
  | 16 => buf16
  | 17 => buf17
  | _ => 0
theorem buf_spec : bitSource buf 262144 4640372 := by
  intro j i hi hc
  have bound : j<18 := by omega
  interval_cases j
  · exact buffer_bits base_ok buf_ok0 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok1 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok2 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok3 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok4 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok5 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok6 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok7 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok8 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok9 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok10 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok11 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok12 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok13 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok14 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok15 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok16 (by decide) hi (by omega)
  · exact buffer_bits base_ok buf_ok17 (by decide) hi (by omega)
def gen := subBits buf 512 512
def tree : RankTree := eval% build gen 512 14 0
theorem tree_ok : tree=build gen 512 14 0 := by decide +kernel
def pc := lookup 512 14 tree
theorem oracle : ∀ t≤4640371,pc t=t.primeCounting :=
  oracle_of_tree (sub_source (width:=512) (stride:=512) (by decide) buf_spec) (by decide) (by decide) tree_ok
def ps : List ℕ := eval% fastLevels 2154
theorem ps_ok : ps=fastLevels 2154 := by decide +kernel
def qs : List ℕ := eval% (fastList 99999).filter (fun p => 2154<p)
theorem qs_ok : qs=(fastList 99999).filter (fun p => 2154<p) := by decide +kernel
def p0 := ps
def k0 := ps.length+4
def q0 := qs
def value (p : ℕ) := pc (9999999999/p)-pc (p-1)
def pval0 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p0 k0
theorem pcheck0 : lossSlice pc 4640371 9999999999 4 p0 k0=pval0 := by decide +kernel
def p1 := p0.drop 4
def k1 := k0-4
def pval1 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p1 k1
theorem pcheck1 : lossSlice pc 4640371 9999999999 4 p1 k1=pval1 := by decide +kernel
def p2 := p1.drop 4
def k2 := k1-4
def pval2 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p2 k2
theorem pcheck2 : lossSlice pc 4640371 9999999999 4 p2 k2=pval2 := by decide +kernel
def p3 := p2.drop 4
def k3 := k2-4
def pval3 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p3 k3
theorem pcheck3 : lossSlice pc 4640371 9999999999 4 p3 k3=pval3 := by decide +kernel
def p4 := p3.drop 4
def k4 := k3-4
def pval4 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p4 k4
theorem pcheck4 : lossSlice pc 4640371 9999999999 4 p4 k4=pval4 := by decide +kernel
def p5 := p4.drop 4
def k5 := k4-4
def pval5 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p5 k5
theorem pcheck5 : lossSlice pc 4640371 9999999999 4 p5 k5=pval5 := by decide +kernel
def p6 := p5.drop 4
def k6 := k5-4
def pval6 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p6 k6
theorem pcheck6 : lossSlice pc 4640371 9999999999 4 p6 k6=pval6 := by decide +kernel
def p7 := p6.drop 4
def k7 := k6-4
def pval7 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p7 k7
theorem pcheck7 : lossSlice pc 4640371 9999999999 4 p7 k7=pval7 := by decide +kernel
def p8 := p7.drop 4
def k8 := k7-4
def pval8 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p8 k8
theorem pcheck8 : lossSlice pc 4640371 9999999999 4 p8 k8=pval8 := by decide +kernel
def p9 := p8.drop 4
def k9 := k8-4
def pval9 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p9 k9
theorem pcheck9 : lossSlice pc 4640371 9999999999 4 p9 k9=pval9 := by decide +kernel
def p10 := p9.drop 4
def k10 := k9-4
def pval10 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p10 k10
theorem pcheck10 : lossSlice pc 4640371 9999999999 4 p10 k10=pval10 := by decide +kernel
def p11 := p10.drop 4
def k11 := k10-4
def pval11 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p11 k11
theorem pcheck11 : lossSlice pc 4640371 9999999999 4 p11 k11=pval11 := by decide +kernel
def p12 := p11.drop 4
def k12 := k11-4
def pval12 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p12 k12
theorem pcheck12 : lossSlice pc 4640371 9999999999 4 p12 k12=pval12 := by decide +kernel
def p13 := p12.drop 4
def k13 := k12-4
def pval13 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p13 k13
theorem pcheck13 : lossSlice pc 4640371 9999999999 4 p13 k13=pval13 := by decide +kernel
def p14 := p13.drop 4
def k14 := k13-4
def pval14 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p14 k14
theorem pcheck14 : lossSlice pc 4640371 9999999999 4 p14 k14=pval14 := by decide +kernel
def p15 := p14.drop 4
def k15 := k14-4
def pval15 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p15 k15
theorem pcheck15 : lossSlice pc 4640371 9999999999 4 p15 k15=pval15 := by decide +kernel
def p16 := p15.drop 4
def k16 := k15-4
def pval16 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p16 k16
theorem pcheck16 : lossSlice pc 4640371 9999999999 4 p16 k16=pval16 := by decide +kernel
def p17 := p16.drop 4
def k17 := k16-4
def pval17 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p17 k17
theorem pcheck17 : lossSlice pc 4640371 9999999999 4 p17 k17=pval17 := by decide +kernel
def p18 := p17.drop 4
def k18 := k17-4
def pval18 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p18 k18
theorem pcheck18 : lossSlice pc 4640371 9999999999 4 p18 k18=pval18 := by decide +kernel
def p19 := p18.drop 4
def k19 := k18-4
def pval19 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p19 k19
theorem pcheck19 : lossSlice pc 4640371 9999999999 4 p19 k19=pval19 := by decide +kernel
def p20 := p19.drop 4
def k20 := k19-4
def pval20 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p20 k20
theorem pcheck20 : lossSlice pc 4640371 9999999999 4 p20 k20=pval20 := by decide +kernel
def p21 := p20.drop 4
def k21 := k20-4
def pval21 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p21 k21
theorem pcheck21 : lossSlice pc 4640371 9999999999 4 p21 k21=pval21 := by decide +kernel
def p22 := p21.drop 4
def k22 := k21-4
def pval22 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p22 k22
theorem pcheck22 : lossSlice pc 4640371 9999999999 4 p22 k22=pval22 := by decide +kernel
def p23 := p22.drop 4
def k23 := k22-4
def pval23 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p23 k23
theorem pcheck23 : lossSlice pc 4640371 9999999999 4 p23 k23=pval23 := by decide +kernel
def p24 := p23.drop 4
def k24 := k23-4
def pval24 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p24 k24
theorem pcheck24 : lossSlice pc 4640371 9999999999 4 p24 k24=pval24 := by decide +kernel
def p25 := p24.drop 4
def k25 := k24-4
def pval25 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p25 k25
theorem pcheck25 : lossSlice pc 4640371 9999999999 4 p25 k25=pval25 := by decide +kernel
def p26 := p25.drop 4
def k26 := k25-4
def pval26 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p26 k26
theorem pcheck26 : lossSlice pc 4640371 9999999999 4 p26 k26=pval26 := by decide +kernel
def p27 := p26.drop 4
def k27 := k26-4
def pval27 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p27 k27
theorem pcheck27 : lossSlice pc 4640371 9999999999 4 p27 k27=pval27 := by decide +kernel
def p28 := p27.drop 4
def k28 := k27-4
def pval28 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p28 k28
theorem pcheck28 : lossSlice pc 4640371 9999999999 4 p28 k28=pval28 := by decide +kernel
def p29 := p28.drop 4
def k29 := k28-4
def pval29 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p29 k29
theorem pcheck29 : lossSlice pc 4640371 9999999999 4 p29 k29=pval29 := by decide +kernel
def p30 := p29.drop 4
def k30 := k29-4
def pval30 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p30 k30
theorem pcheck30 : lossSlice pc 4640371 9999999999 4 p30 k30=pval30 := by decide +kernel
def p31 := p30.drop 4
def k31 := k30-4
def pval31 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p31 k31
theorem pcheck31 : lossSlice pc 4640371 9999999999 4 p31 k31=pval31 := by decide +kernel
def p32 := p31.drop 4
def k32 := k31-4
def pval32 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p32 k32
theorem pcheck32 : lossSlice pc 4640371 9999999999 4 p32 k32=pval32 := by decide +kernel
def p33 := p32.drop 4
def k33 := k32-4
def pval33 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p33 k33
theorem pcheck33 : lossSlice pc 4640371 9999999999 4 p33 k33=pval33 := by decide +kernel
def p34 := p33.drop 4
def k34 := k33-4
def pval34 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p34 k34
theorem pcheck34 : lossSlice pc 4640371 9999999999 4 p34 k34=pval34 := by decide +kernel
def p35 := p34.drop 4
def k35 := k34-4
def pval35 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p35 k35
theorem pcheck35 : lossSlice pc 4640371 9999999999 4 p35 k35=pval35 := by decide +kernel
def p36 := p35.drop 4
def k36 := k35-4
def pval36 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p36 k36
theorem pcheck36 : lossSlice pc 4640371 9999999999 4 p36 k36=pval36 := by decide +kernel
def p37 := p36.drop 4
def k37 := k36-4
def pval37 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p37 k37
theorem pcheck37 : lossSlice pc 4640371 9999999999 4 p37 k37=pval37 := by decide +kernel
def p38 := p37.drop 4
def k38 := k37-4
def pval38 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p38 k38
theorem pcheck38 : lossSlice pc 4640371 9999999999 4 p38 k38=pval38 := by decide +kernel
def p39 := p38.drop 4
def k39 := k38-4
def pval39 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p39 k39
theorem pcheck39 : lossSlice pc 4640371 9999999999 4 p39 k39=pval39 := by decide +kernel
def p40 := p39.drop 4
def k40 := k39-4
def pval40 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p40 k40
theorem pcheck40 : lossSlice pc 4640371 9999999999 4 p40 k40=pval40 := by decide +kernel
def p41 := p40.drop 4
def k41 := k40-4
def pval41 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p41 k41
theorem pcheck41 : lossSlice pc 4640371 9999999999 4 p41 k41=pval41 := by decide +kernel
def p42 := p41.drop 4
def k42 := k41-4
def pval42 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p42 k42
theorem pcheck42 : lossSlice pc 4640371 9999999999 4 p42 k42=pval42 := by decide +kernel
def p43 := p42.drop 4
def k43 := k42-4
def pval43 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p43 k43
theorem pcheck43 : lossSlice pc 4640371 9999999999 4 p43 k43=pval43 := by decide +kernel
def p44 := p43.drop 4
def k44 := k43-4
def pval44 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p44 k44
theorem pcheck44 : lossSlice pc 4640371 9999999999 4 p44 k44=pval44 := by decide +kernel
def p45 := p44.drop 4
def k45 := k44-4
def pval45 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p45 k45
theorem pcheck45 : lossSlice pc 4640371 9999999999 4 p45 k45=pval45 := by decide +kernel
def p46 := p45.drop 4
def k46 := k45-4
def pval46 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p46 k46
theorem pcheck46 : lossSlice pc 4640371 9999999999 4 p46 k46=pval46 := by decide +kernel
def p47 := p46.drop 4
def k47 := k46-4
def pval47 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p47 k47
theorem pcheck47 : lossSlice pc 4640371 9999999999 4 p47 k47=pval47 := by decide +kernel
def p48 := p47.drop 4
def k48 := k47-4
def pval48 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p48 k48
theorem pcheck48 : lossSlice pc 4640371 9999999999 4 p48 k48=pval48 := by decide +kernel
def p49 := p48.drop 4
def k49 := k48-4
def pval49 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p49 k49
theorem pcheck49 : lossSlice pc 4640371 9999999999 4 p49 k49=pval49 := by decide +kernel
def p50 := p49.drop 4
def k50 := k49-4
def pval50 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p50 k50
theorem pcheck50 : lossSlice pc 4640371 9999999999 4 p50 k50=pval50 := by decide +kernel
def p51 := p50.drop 4
def k51 := k50-4
def pval51 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p51 k51
theorem pcheck51 : lossSlice pc 4640371 9999999999 4 p51 k51=pval51 := by decide +kernel
def p52 := p51.drop 4
def k52 := k51-4
def pval52 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p52 k52
theorem pcheck52 : lossSlice pc 4640371 9999999999 4 p52 k52=pval52 := by decide +kernel
def p53 := p52.drop 4
def k53 := k52-4
def pval53 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p53 k53
theorem pcheck53 : lossSlice pc 4640371 9999999999 4 p53 k53=pval53 := by decide +kernel
def p54 := p53.drop 4
def k54 := k53-4
def pval54 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p54 k54
theorem pcheck54 : lossSlice pc 4640371 9999999999 4 p54 k54=pval54 := by decide +kernel
def p55 := p54.drop 4
def k55 := k54-4
def pval55 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p55 k55
theorem pcheck55 : lossSlice pc 4640371 9999999999 4 p55 k55=pval55 := by decide +kernel
def p56 := p55.drop 4
def k56 := k55-4
def pval56 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p56 k56
theorem pcheck56 : lossSlice pc 4640371 9999999999 4 p56 k56=pval56 := by decide +kernel
def p57 := p56.drop 4
def k57 := k56-4
def pval57 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p57 k57
theorem pcheck57 : lossSlice pc 4640371 9999999999 4 p57 k57=pval57 := by decide +kernel
def p58 := p57.drop 4
def k58 := k57-4
def pval58 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p58 k58
theorem pcheck58 : lossSlice pc 4640371 9999999999 4 p58 k58=pval58 := by decide +kernel
def p59 := p58.drop 4
def k59 := k58-4
def pval59 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p59 k59
theorem pcheck59 : lossSlice pc 4640371 9999999999 4 p59 k59=pval59 := by decide +kernel
def p60 := p59.drop 4
def k60 := k59-4
def pval60 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p60 k60
theorem pcheck60 : lossSlice pc 4640371 9999999999 4 p60 k60=pval60 := by decide +kernel
def p61 := p60.drop 4
def k61 := k60-4
def pval61 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p61 k61
theorem pcheck61 : lossSlice pc 4640371 9999999999 4 p61 k61=pval61 := by decide +kernel
def p62 := p61.drop 4
def k62 := k61-4
def pval62 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p62 k62
theorem pcheck62 : lossSlice pc 4640371 9999999999 4 p62 k62=pval62 := by decide +kernel
def p63 := p62.drop 4
def k63 := k62-4
def pval63 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p63 k63
theorem pcheck63 : lossSlice pc 4640371 9999999999 4 p63 k63=pval63 := by decide +kernel
def p64 := p63.drop 4
def k64 := k63-4
def pval64 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p64 k64
theorem pcheck64 : lossSlice pc 4640371 9999999999 4 p64 k64=pval64 := by decide +kernel
def p65 := p64.drop 4
def k65 := k64-4
def pval65 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p65 k65
theorem pcheck65 : lossSlice pc 4640371 9999999999 4 p65 k65=pval65 := by decide +kernel
def p66 := p65.drop 4
def k66 := k65-4
def pval66 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p66 k66
theorem pcheck66 : lossSlice pc 4640371 9999999999 4 p66 k66=pval66 := by decide +kernel
def p67 := p66.drop 4
def k67 := k66-4
def pval67 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p67 k67
theorem pcheck67 : lossSlice pc 4640371 9999999999 4 p67 k67=pval67 := by decide +kernel
def p68 := p67.drop 4
def k68 := k67-4
def pval68 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p68 k68
theorem pcheck68 : lossSlice pc 4640371 9999999999 4 p68 k68=pval68 := by decide +kernel
def p69 := p68.drop 4
def k69 := k68-4
def pval69 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p69 k69
theorem pcheck69 : lossSlice pc 4640371 9999999999 4 p69 k69=pval69 := by decide +kernel
def p70 := p69.drop 4
def k70 := k69-4
def pval70 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p70 k70
theorem pcheck70 : lossSlice pc 4640371 9999999999 4 p70 k70=pval70 := by decide +kernel
def p71 := p70.drop 4
def k71 := k70-4
def pval71 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p71 k71
theorem pcheck71 : lossSlice pc 4640371 9999999999 4 p71 k71=pval71 := by decide +kernel
def p72 := p71.drop 4
def k72 := k71-4
def pval72 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p72 k72
theorem pcheck72 : lossSlice pc 4640371 9999999999 4 p72 k72=pval72 := by decide +kernel
def p73 := p72.drop 4
def k73 := k72-4
def pval73 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p73 k73
theorem pcheck73 : lossSlice pc 4640371 9999999999 4 p73 k73=pval73 := by decide +kernel
def p74 := p73.drop 4
def k74 := k73-4
def pval74 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p74 k74
theorem pcheck74 : lossSlice pc 4640371 9999999999 4 p74 k74=pval74 := by decide +kernel
def p75 := p74.drop 4
def k75 := k74-4
def pval75 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p75 k75
theorem pcheck75 : lossSlice pc 4640371 9999999999 4 p75 k75=pval75 := by decide +kernel
def p76 := p75.drop 4
def k76 := k75-4
def pval76 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p76 k76
theorem pcheck76 : lossSlice pc 4640371 9999999999 4 p76 k76=pval76 := by decide +kernel
def p77 := p76.drop 4
def k77 := k76-4
def pval77 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p77 k77
theorem pcheck77 : lossSlice pc 4640371 9999999999 4 p77 k77=pval77 := by decide +kernel
def p78 := p77.drop 4
def k78 := k77-4
def pval78 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p78 k78
theorem pcheck78 : lossSlice pc 4640371 9999999999 4 p78 k78=pval78 := by decide +kernel
def p79 := p78.drop 4
def k79 := k78-4
def pval79 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p79 k79
theorem pcheck79 : lossSlice pc 4640371 9999999999 4 p79 k79=pval79 := by decide +kernel
def p80 := p79.drop 4
def k80 := k79-4
def pval80 : ℕ := eval% lossSlice pc 4640371 9999999999 4 p80 k80
theorem pcheck80 : lossSlice pc 4640371 9999999999 4 p80 k80=pval80 := by decide +kernel
def p81 := p80.drop 4
def k81 := k80-4
def psum81 : ℕ := 0
theorem ptotal81 : losses pc 4640371 9999999999 p81 k81 = psum81 := by
  rw [show p81=[] by decide +kernel]; rfl
def psum80 := pval80+psum81
theorem ptotal80 : losses pc 4640371 9999999999 p80 k80 = psum80 :=
  (slice_split pc 4640371 9999999999 4 p80 k80).trans (congrArg₂ Nat.add pcheck80 ptotal81)
def psum79 := pval79+psum80
theorem ptotal79 : losses pc 4640371 9999999999 p79 k79 = psum79 :=
  (slice_split pc 4640371 9999999999 4 p79 k79).trans (congrArg₂ Nat.add pcheck79 ptotal80)
def psum78 := pval78+psum79
theorem ptotal78 : losses pc 4640371 9999999999 p78 k78 = psum78 :=
  (slice_split pc 4640371 9999999999 4 p78 k78).trans (congrArg₂ Nat.add pcheck78 ptotal79)
def psum77 := pval77+psum78
theorem ptotal77 : losses pc 4640371 9999999999 p77 k77 = psum77 :=
  (slice_split pc 4640371 9999999999 4 p77 k77).trans (congrArg₂ Nat.add pcheck77 ptotal78)
def psum76 := pval76+psum77
theorem ptotal76 : losses pc 4640371 9999999999 p76 k76 = psum76 :=
  (slice_split pc 4640371 9999999999 4 p76 k76).trans (congrArg₂ Nat.add pcheck76 ptotal77)
def psum75 := pval75+psum76
theorem ptotal75 : losses pc 4640371 9999999999 p75 k75 = psum75 :=
  (slice_split pc 4640371 9999999999 4 p75 k75).trans (congrArg₂ Nat.add pcheck75 ptotal76)
def psum74 := pval74+psum75
theorem ptotal74 : losses pc 4640371 9999999999 p74 k74 = psum74 :=
  (slice_split pc 4640371 9999999999 4 p74 k74).trans (congrArg₂ Nat.add pcheck74 ptotal75)
def psum73 := pval73+psum74
theorem ptotal73 : losses pc 4640371 9999999999 p73 k73 = psum73 :=
  (slice_split pc 4640371 9999999999 4 p73 k73).trans (congrArg₂ Nat.add pcheck73 ptotal74)
def psum72 := pval72+psum73
theorem ptotal72 : losses pc 4640371 9999999999 p72 k72 = psum72 :=
  (slice_split pc 4640371 9999999999 4 p72 k72).trans (congrArg₂ Nat.add pcheck72 ptotal73)
def psum71 := pval71+psum72
theorem ptotal71 : losses pc 4640371 9999999999 p71 k71 = psum71 :=
  (slice_split pc 4640371 9999999999 4 p71 k71).trans (congrArg₂ Nat.add pcheck71 ptotal72)
def psum70 := pval70+psum71
theorem ptotal70 : losses pc 4640371 9999999999 p70 k70 = psum70 :=
  (slice_split pc 4640371 9999999999 4 p70 k70).trans (congrArg₂ Nat.add pcheck70 ptotal71)
def psum69 := pval69+psum70
theorem ptotal69 : losses pc 4640371 9999999999 p69 k69 = psum69 :=
  (slice_split pc 4640371 9999999999 4 p69 k69).trans (congrArg₂ Nat.add pcheck69 ptotal70)
def psum68 := pval68+psum69
theorem ptotal68 : losses pc 4640371 9999999999 p68 k68 = psum68 :=
  (slice_split pc 4640371 9999999999 4 p68 k68).trans (congrArg₂ Nat.add pcheck68 ptotal69)
def psum67 := pval67+psum68
theorem ptotal67 : losses pc 4640371 9999999999 p67 k67 = psum67 :=
  (slice_split pc 4640371 9999999999 4 p67 k67).trans (congrArg₂ Nat.add pcheck67 ptotal68)
def psum66 := pval66+psum67
theorem ptotal66 : losses pc 4640371 9999999999 p66 k66 = psum66 :=
  (slice_split pc 4640371 9999999999 4 p66 k66).trans (congrArg₂ Nat.add pcheck66 ptotal67)
def psum65 := pval65+psum66
theorem ptotal65 : losses pc 4640371 9999999999 p65 k65 = psum65 :=
  (slice_split pc 4640371 9999999999 4 p65 k65).trans (congrArg₂ Nat.add pcheck65 ptotal66)
def psum64 := pval64+psum65
theorem ptotal64 : losses pc 4640371 9999999999 p64 k64 = psum64 :=
  (slice_split pc 4640371 9999999999 4 p64 k64).trans (congrArg₂ Nat.add pcheck64 ptotal65)
def psum63 := pval63+psum64
theorem ptotal63 : losses pc 4640371 9999999999 p63 k63 = psum63 :=
  (slice_split pc 4640371 9999999999 4 p63 k63).trans (congrArg₂ Nat.add pcheck63 ptotal64)
def psum62 := pval62+psum63
theorem ptotal62 : losses pc 4640371 9999999999 p62 k62 = psum62 :=
  (slice_split pc 4640371 9999999999 4 p62 k62).trans (congrArg₂ Nat.add pcheck62 ptotal63)
def psum61 := pval61+psum62
theorem ptotal61 : losses pc 4640371 9999999999 p61 k61 = psum61 :=
  (slice_split pc 4640371 9999999999 4 p61 k61).trans (congrArg₂ Nat.add pcheck61 ptotal62)
def psum60 := pval60+psum61
theorem ptotal60 : losses pc 4640371 9999999999 p60 k60 = psum60 :=
  (slice_split pc 4640371 9999999999 4 p60 k60).trans (congrArg₂ Nat.add pcheck60 ptotal61)
def psum59 := pval59+psum60
theorem ptotal59 : losses pc 4640371 9999999999 p59 k59 = psum59 :=
  (slice_split pc 4640371 9999999999 4 p59 k59).trans (congrArg₂ Nat.add pcheck59 ptotal60)
def psum58 := pval58+psum59
theorem ptotal58 : losses pc 4640371 9999999999 p58 k58 = psum58 :=
  (slice_split pc 4640371 9999999999 4 p58 k58).trans (congrArg₂ Nat.add pcheck58 ptotal59)
def psum57 := pval57+psum58
theorem ptotal57 : losses pc 4640371 9999999999 p57 k57 = psum57 :=
  (slice_split pc 4640371 9999999999 4 p57 k57).trans (congrArg₂ Nat.add pcheck57 ptotal58)
def psum56 := pval56+psum57
theorem ptotal56 : losses pc 4640371 9999999999 p56 k56 = psum56 :=
  (slice_split pc 4640371 9999999999 4 p56 k56).trans (congrArg₂ Nat.add pcheck56 ptotal57)
def psum55 := pval55+psum56
theorem ptotal55 : losses pc 4640371 9999999999 p55 k55 = psum55 :=
  (slice_split pc 4640371 9999999999 4 p55 k55).trans (congrArg₂ Nat.add pcheck55 ptotal56)
def psum54 := pval54+psum55
theorem ptotal54 : losses pc 4640371 9999999999 p54 k54 = psum54 :=
  (slice_split pc 4640371 9999999999 4 p54 k54).trans (congrArg₂ Nat.add pcheck54 ptotal55)
def psum53 := pval53+psum54
theorem ptotal53 : losses pc 4640371 9999999999 p53 k53 = psum53 :=
  (slice_split pc 4640371 9999999999 4 p53 k53).trans (congrArg₂ Nat.add pcheck53 ptotal54)
def psum52 := pval52+psum53
theorem ptotal52 : losses pc 4640371 9999999999 p52 k52 = psum52 :=
  (slice_split pc 4640371 9999999999 4 p52 k52).trans (congrArg₂ Nat.add pcheck52 ptotal53)
def psum51 := pval51+psum52
theorem ptotal51 : losses pc 4640371 9999999999 p51 k51 = psum51 :=
  (slice_split pc 4640371 9999999999 4 p51 k51).trans (congrArg₂ Nat.add pcheck51 ptotal52)
def psum50 := pval50+psum51
theorem ptotal50 : losses pc 4640371 9999999999 p50 k50 = psum50 :=
  (slice_split pc 4640371 9999999999 4 p50 k50).trans (congrArg₂ Nat.add pcheck50 ptotal51)
def psum49 := pval49+psum50
theorem ptotal49 : losses pc 4640371 9999999999 p49 k49 = psum49 :=
  (slice_split pc 4640371 9999999999 4 p49 k49).trans (congrArg₂ Nat.add pcheck49 ptotal50)
def psum48 := pval48+psum49
theorem ptotal48 : losses pc 4640371 9999999999 p48 k48 = psum48 :=
  (slice_split pc 4640371 9999999999 4 p48 k48).trans (congrArg₂ Nat.add pcheck48 ptotal49)
def psum47 := pval47+psum48
theorem ptotal47 : losses pc 4640371 9999999999 p47 k47 = psum47 :=
  (slice_split pc 4640371 9999999999 4 p47 k47).trans (congrArg₂ Nat.add pcheck47 ptotal48)
def psum46 := pval46+psum47
theorem ptotal46 : losses pc 4640371 9999999999 p46 k46 = psum46 :=
  (slice_split pc 4640371 9999999999 4 p46 k46).trans (congrArg₂ Nat.add pcheck46 ptotal47)
def psum45 := pval45+psum46
theorem ptotal45 : losses pc 4640371 9999999999 p45 k45 = psum45 :=
  (slice_split pc 4640371 9999999999 4 p45 k45).trans (congrArg₂ Nat.add pcheck45 ptotal46)
def psum44 := pval44+psum45
theorem ptotal44 : losses pc 4640371 9999999999 p44 k44 = psum44 :=
  (slice_split pc 4640371 9999999999 4 p44 k44).trans (congrArg₂ Nat.add pcheck44 ptotal45)
def psum43 := pval43+psum44
theorem ptotal43 : losses pc 4640371 9999999999 p43 k43 = psum43 :=
  (slice_split pc 4640371 9999999999 4 p43 k43).trans (congrArg₂ Nat.add pcheck43 ptotal44)
def psum42 := pval42+psum43
theorem ptotal42 : losses pc 4640371 9999999999 p42 k42 = psum42 :=
  (slice_split pc 4640371 9999999999 4 p42 k42).trans (congrArg₂ Nat.add pcheck42 ptotal43)
def psum41 := pval41+psum42
theorem ptotal41 : losses pc 4640371 9999999999 p41 k41 = psum41 :=
  (slice_split pc 4640371 9999999999 4 p41 k41).trans (congrArg₂ Nat.add pcheck41 ptotal42)
def psum40 := pval40+psum41
theorem ptotal40 : losses pc 4640371 9999999999 p40 k40 = psum40 :=
  (slice_split pc 4640371 9999999999 4 p40 k40).trans (congrArg₂ Nat.add pcheck40 ptotal41)
def psum39 := pval39+psum40
theorem ptotal39 : losses pc 4640371 9999999999 p39 k39 = psum39 :=
  (slice_split pc 4640371 9999999999 4 p39 k39).trans (congrArg₂ Nat.add pcheck39 ptotal40)
def psum38 := pval38+psum39
theorem ptotal38 : losses pc 4640371 9999999999 p38 k38 = psum38 :=
  (slice_split pc 4640371 9999999999 4 p38 k38).trans (congrArg₂ Nat.add pcheck38 ptotal39)
def psum37 := pval37+psum38
theorem ptotal37 : losses pc 4640371 9999999999 p37 k37 = psum37 :=
  (slice_split pc 4640371 9999999999 4 p37 k37).trans (congrArg₂ Nat.add pcheck37 ptotal38)
def psum36 := pval36+psum37
theorem ptotal36 : losses pc 4640371 9999999999 p36 k36 = psum36 :=
  (slice_split pc 4640371 9999999999 4 p36 k36).trans (congrArg₂ Nat.add pcheck36 ptotal37)
def psum35 := pval35+psum36
theorem ptotal35 : losses pc 4640371 9999999999 p35 k35 = psum35 :=
  (slice_split pc 4640371 9999999999 4 p35 k35).trans (congrArg₂ Nat.add pcheck35 ptotal36)
def psum34 := pval34+psum35
theorem ptotal34 : losses pc 4640371 9999999999 p34 k34 = psum34 :=
  (slice_split pc 4640371 9999999999 4 p34 k34).trans (congrArg₂ Nat.add pcheck34 ptotal35)
def psum33 := pval33+psum34
theorem ptotal33 : losses pc 4640371 9999999999 p33 k33 = psum33 :=
  (slice_split pc 4640371 9999999999 4 p33 k33).trans (congrArg₂ Nat.add pcheck33 ptotal34)
def psum32 := pval32+psum33
theorem ptotal32 : losses pc 4640371 9999999999 p32 k32 = psum32 :=
  (slice_split pc 4640371 9999999999 4 p32 k32).trans (congrArg₂ Nat.add pcheck32 ptotal33)
def psum31 := pval31+psum32
theorem ptotal31 : losses pc 4640371 9999999999 p31 k31 = psum31 :=
  (slice_split pc 4640371 9999999999 4 p31 k31).trans (congrArg₂ Nat.add pcheck31 ptotal32)
def psum30 := pval30+psum31
theorem ptotal30 : losses pc 4640371 9999999999 p30 k30 = psum30 :=
  (slice_split pc 4640371 9999999999 4 p30 k30).trans (congrArg₂ Nat.add pcheck30 ptotal31)
def psum29 := pval29+psum30
theorem ptotal29 : losses pc 4640371 9999999999 p29 k29 = psum29 :=
  (slice_split pc 4640371 9999999999 4 p29 k29).trans (congrArg₂ Nat.add pcheck29 ptotal30)
def psum28 := pval28+psum29
theorem ptotal28 : losses pc 4640371 9999999999 p28 k28 = psum28 :=
  (slice_split pc 4640371 9999999999 4 p28 k28).trans (congrArg₂ Nat.add pcheck28 ptotal29)
def psum27 := pval27+psum28
theorem ptotal27 : losses pc 4640371 9999999999 p27 k27 = psum27 :=
  (slice_split pc 4640371 9999999999 4 p27 k27).trans (congrArg₂ Nat.add pcheck27 ptotal28)
def psum26 := pval26+psum27
theorem ptotal26 : losses pc 4640371 9999999999 p26 k26 = psum26 :=
  (slice_split pc 4640371 9999999999 4 p26 k26).trans (congrArg₂ Nat.add pcheck26 ptotal27)
def psum25 := pval25+psum26
theorem ptotal25 : losses pc 4640371 9999999999 p25 k25 = psum25 :=
  (slice_split pc 4640371 9999999999 4 p25 k25).trans (congrArg₂ Nat.add pcheck25 ptotal26)
def psum24 := pval24+psum25
theorem ptotal24 : losses pc 4640371 9999999999 p24 k24 = psum24 :=
  (slice_split pc 4640371 9999999999 4 p24 k24).trans (congrArg₂ Nat.add pcheck24 ptotal25)
def psum23 := pval23+psum24
theorem ptotal23 : losses pc 4640371 9999999999 p23 k23 = psum23 :=
  (slice_split pc 4640371 9999999999 4 p23 k23).trans (congrArg₂ Nat.add pcheck23 ptotal24)
def psum22 := pval22+psum23
theorem ptotal22 : losses pc 4640371 9999999999 p22 k22 = psum22 :=
  (slice_split pc 4640371 9999999999 4 p22 k22).trans (congrArg₂ Nat.add pcheck22 ptotal23)
def psum21 := pval21+psum22
theorem ptotal21 : losses pc 4640371 9999999999 p21 k21 = psum21 :=
  (slice_split pc 4640371 9999999999 4 p21 k21).trans (congrArg₂ Nat.add pcheck21 ptotal22)
def psum20 := pval20+psum21
theorem ptotal20 : losses pc 4640371 9999999999 p20 k20 = psum20 :=
  (slice_split pc 4640371 9999999999 4 p20 k20).trans (congrArg₂ Nat.add pcheck20 ptotal21)
def psum19 := pval19+psum20
theorem ptotal19 : losses pc 4640371 9999999999 p19 k19 = psum19 :=
  (slice_split pc 4640371 9999999999 4 p19 k19).trans (congrArg₂ Nat.add pcheck19 ptotal20)
def psum18 := pval18+psum19
theorem ptotal18 : losses pc 4640371 9999999999 p18 k18 = psum18 :=
  (slice_split pc 4640371 9999999999 4 p18 k18).trans (congrArg₂ Nat.add pcheck18 ptotal19)
def psum17 := pval17+psum18
theorem ptotal17 : losses pc 4640371 9999999999 p17 k17 = psum17 :=
  (slice_split pc 4640371 9999999999 4 p17 k17).trans (congrArg₂ Nat.add pcheck17 ptotal18)
def psum16 := pval16+psum17
theorem ptotal16 : losses pc 4640371 9999999999 p16 k16 = psum16 :=
  (slice_split pc 4640371 9999999999 4 p16 k16).trans (congrArg₂ Nat.add pcheck16 ptotal17)
def psum15 := pval15+psum16
theorem ptotal15 : losses pc 4640371 9999999999 p15 k15 = psum15 :=
  (slice_split pc 4640371 9999999999 4 p15 k15).trans (congrArg₂ Nat.add pcheck15 ptotal16)
def psum14 := pval14+psum15
theorem ptotal14 : losses pc 4640371 9999999999 p14 k14 = psum14 :=
  (slice_split pc 4640371 9999999999 4 p14 k14).trans (congrArg₂ Nat.add pcheck14 ptotal15)
def psum13 := pval13+psum14
theorem ptotal13 : losses pc 4640371 9999999999 p13 k13 = psum13 :=
  (slice_split pc 4640371 9999999999 4 p13 k13).trans (congrArg₂ Nat.add pcheck13 ptotal14)
def psum12 := pval12+psum13
theorem ptotal12 : losses pc 4640371 9999999999 p12 k12 = psum12 :=
  (slice_split pc 4640371 9999999999 4 p12 k12).trans (congrArg₂ Nat.add pcheck12 ptotal13)
def psum11 := pval11+psum12
theorem ptotal11 : losses pc 4640371 9999999999 p11 k11 = psum11 :=
  (slice_split pc 4640371 9999999999 4 p11 k11).trans (congrArg₂ Nat.add pcheck11 ptotal12)
def psum10 := pval10+psum11
theorem ptotal10 : losses pc 4640371 9999999999 p10 k10 = psum10 :=
  (slice_split pc 4640371 9999999999 4 p10 k10).trans (congrArg₂ Nat.add pcheck10 ptotal11)
def psum9 := pval9+psum10
theorem ptotal9 : losses pc 4640371 9999999999 p9 k9 = psum9 :=
  (slice_split pc 4640371 9999999999 4 p9 k9).trans (congrArg₂ Nat.add pcheck9 ptotal10)
def psum8 := pval8+psum9
theorem ptotal8 : losses pc 4640371 9999999999 p8 k8 = psum8 :=
  (slice_split pc 4640371 9999999999 4 p8 k8).trans (congrArg₂ Nat.add pcheck8 ptotal9)
def psum7 := pval7+psum8
theorem ptotal7 : losses pc 4640371 9999999999 p7 k7 = psum7 :=
  (slice_split pc 4640371 9999999999 4 p7 k7).trans (congrArg₂ Nat.add pcheck7 ptotal8)
def psum6 := pval6+psum7
theorem ptotal6 : losses pc 4640371 9999999999 p6 k6 = psum6 :=
  (slice_split pc 4640371 9999999999 4 p6 k6).trans (congrArg₂ Nat.add pcheck6 ptotal7)
def psum5 := pval5+psum6
theorem ptotal5 : losses pc 4640371 9999999999 p5 k5 = psum5 :=
  (slice_split pc 4640371 9999999999 4 p5 k5).trans (congrArg₂ Nat.add pcheck5 ptotal6)
def psum4 := pval4+psum5
theorem ptotal4 : losses pc 4640371 9999999999 p4 k4 = psum4 :=
  (slice_split pc 4640371 9999999999 4 p4 k4).trans (congrArg₂ Nat.add pcheck4 ptotal5)
def psum3 := pval3+psum4
theorem ptotal3 : losses pc 4640371 9999999999 p3 k3 = psum3 :=
  (slice_split pc 4640371 9999999999 4 p3 k3).trans (congrArg₂ Nat.add pcheck3 ptotal4)
def psum2 := pval2+psum3
theorem ptotal2 : losses pc 4640371 9999999999 p2 k2 = psum2 :=
  (slice_split pc 4640371 9999999999 4 p2 k2).trans (congrArg₂ Nat.add pcheck2 ptotal3)
def psum1 := pval1+psum2
theorem ptotal1 : losses pc 4640371 9999999999 p1 k1 = psum1 :=
  (slice_split pc 4640371 9999999999 4 p1 k1).trans (congrArg₂ Nat.add pcheck1 ptotal2)
def psum0 := pval0+psum1
theorem ptotal0 : losses pc 4640371 9999999999 p0 k0 = psum0 :=
  (slice_split pc 4640371 9999999999 4 p0 k0).trans (congrArg₂ Nat.add pcheck0 ptotal1)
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
def qval26 : ℕ := eval% sumValues value (q26.take 128)
theorem qcheck26 : sumValues value (q26.take 128)=qval26 := by decide +kernel
def q27 := q26.drop 128
def qval27 : ℕ := eval% sumValues value (q27.take 128)
theorem qcheck27 : sumValues value (q27.take 128)=qval27 := by decide +kernel
def q28 := q27.drop 128
def qval28 : ℕ := eval% sumValues value (q28.take 128)
theorem qcheck28 : sumValues value (q28.take 128)=qval28 := by decide +kernel
def q29 := q28.drop 128
def qval29 : ℕ := eval% sumValues value (q29.take 128)
theorem qcheck29 : sumValues value (q29.take 128)=qval29 := by decide +kernel
def q30 := q29.drop 128
def qval30 : ℕ := eval% sumValues value (q30.take 128)
theorem qcheck30 : sumValues value (q30.take 128)=qval30 := by decide +kernel
def q31 := q30.drop 128
def qval31 : ℕ := eval% sumValues value (q31.take 128)
theorem qcheck31 : sumValues value (q31.take 128)=qval31 := by decide +kernel
def q32 := q31.drop 128
def qval32 : ℕ := eval% sumValues value (q32.take 128)
theorem qcheck32 : sumValues value (q32.take 128)=qval32 := by decide +kernel
def q33 := q32.drop 128
def qval33 : ℕ := eval% sumValues value (q33.take 128)
theorem qcheck33 : sumValues value (q33.take 128)=qval33 := by decide +kernel
def q34 := q33.drop 128
def qval34 : ℕ := eval% sumValues value (q34.take 128)
theorem qcheck34 : sumValues value (q34.take 128)=qval34 := by decide +kernel
def q35 := q34.drop 128
def qval35 : ℕ := eval% sumValues value (q35.take 128)
theorem qcheck35 : sumValues value (q35.take 128)=qval35 := by decide +kernel
def q36 := q35.drop 128
def qval36 : ℕ := eval% sumValues value (q36.take 128)
theorem qcheck36 : sumValues value (q36.take 128)=qval36 := by decide +kernel
def q37 := q36.drop 128
def qval37 : ℕ := eval% sumValues value (q37.take 128)
theorem qcheck37 : sumValues value (q37.take 128)=qval37 := by decide +kernel
def q38 := q37.drop 128
def qval38 : ℕ := eval% sumValues value (q38.take 128)
theorem qcheck38 : sumValues value (q38.take 128)=qval38 := by decide +kernel
def q39 := q38.drop 128
def qval39 : ℕ := eval% sumValues value (q39.take 128)
theorem qcheck39 : sumValues value (q39.take 128)=qval39 := by decide +kernel
def q40 := q39.drop 128
def qval40 : ℕ := eval% sumValues value (q40.take 128)
theorem qcheck40 : sumValues value (q40.take 128)=qval40 := by decide +kernel
def q41 := q40.drop 128
def qval41 : ℕ := eval% sumValues value (q41.take 128)
theorem qcheck41 : sumValues value (q41.take 128)=qval41 := by decide +kernel
def q42 := q41.drop 128
def qval42 : ℕ := eval% sumValues value (q42.take 128)
theorem qcheck42 : sumValues value (q42.take 128)=qval42 := by decide +kernel
def q43 := q42.drop 128
def qval43 : ℕ := eval% sumValues value (q43.take 128)
theorem qcheck43 : sumValues value (q43.take 128)=qval43 := by decide +kernel
def q44 := q43.drop 128
def qval44 : ℕ := eval% sumValues value (q44.take 128)
theorem qcheck44 : sumValues value (q44.take 128)=qval44 := by decide +kernel
def q45 := q44.drop 128
def qval45 : ℕ := eval% sumValues value (q45.take 128)
theorem qcheck45 : sumValues value (q45.take 128)=qval45 := by decide +kernel
def q46 := q45.drop 128
def qval46 : ℕ := eval% sumValues value (q46.take 128)
theorem qcheck46 : sumValues value (q46.take 128)=qval46 := by decide +kernel
def q47 := q46.drop 128
def qval47 : ℕ := eval% sumValues value (q47.take 128)
theorem qcheck47 : sumValues value (q47.take 128)=qval47 := by decide +kernel
def q48 := q47.drop 128
def qval48 : ℕ := eval% sumValues value (q48.take 128)
theorem qcheck48 : sumValues value (q48.take 128)=qval48 := by decide +kernel
def q49 := q48.drop 128
def qval49 : ℕ := eval% sumValues value (q49.take 128)
theorem qcheck49 : sumValues value (q49.take 128)=qval49 := by decide +kernel
def q50 := q49.drop 128
def qval50 : ℕ := eval% sumValues value (q50.take 128)
theorem qcheck50 : sumValues value (q50.take 128)=qval50 := by decide +kernel
def q51 := q50.drop 128
def qval51 : ℕ := eval% sumValues value (q51.take 128)
theorem qcheck51 : sumValues value (q51.take 128)=qval51 := by decide +kernel
def q52 := q51.drop 128
def qval52 : ℕ := eval% sumValues value (q52.take 128)
theorem qcheck52 : sumValues value (q52.take 128)=qval52 := by decide +kernel
def q53 := q52.drop 128
def qval53 : ℕ := eval% sumValues value (q53.take 128)
theorem qcheck53 : sumValues value (q53.take 128)=qval53 := by decide +kernel
def q54 := q53.drop 128
def qval54 : ℕ := eval% sumValues value (q54.take 128)
theorem qcheck54 : sumValues value (q54.take 128)=qval54 := by decide +kernel
def q55 := q54.drop 128
def qval55 : ℕ := eval% sumValues value (q55.take 128)
theorem qcheck55 : sumValues value (q55.take 128)=qval55 := by decide +kernel
def q56 := q55.drop 128
def qval56 : ℕ := eval% sumValues value (q56.take 128)
theorem qcheck56 : sumValues value (q56.take 128)=qval56 := by decide +kernel
def q57 := q56.drop 128
def qval57 : ℕ := eval% sumValues value (q57.take 128)
theorem qcheck57 : sumValues value (q57.take 128)=qval57 := by decide +kernel
def q58 := q57.drop 128
def qval58 : ℕ := eval% sumValues value (q58.take 128)
theorem qcheck58 : sumValues value (q58.take 128)=qval58 := by decide +kernel
def q59 := q58.drop 128
def qval59 : ℕ := eval% sumValues value (q59.take 128)
theorem qcheck59 : sumValues value (q59.take 128)=qval59 := by decide +kernel
def q60 := q59.drop 128
def qval60 : ℕ := eval% sumValues value (q60.take 128)
theorem qcheck60 : sumValues value (q60.take 128)=qval60 := by decide +kernel
def q61 := q60.drop 128
def qval61 : ℕ := eval% sumValues value (q61.take 128)
theorem qcheck61 : sumValues value (q61.take 128)=qval61 := by decide +kernel
def q62 := q61.drop 128
def qval62 : ℕ := eval% sumValues value (q62.take 128)
theorem qcheck62 : sumValues value (q62.take 128)=qval62 := by decide +kernel
def q63 := q62.drop 128
def qval63 : ℕ := eval% sumValues value (q63.take 128)
theorem qcheck63 : sumValues value (q63.take 128)=qval63 := by decide +kernel
def q64 := q63.drop 128
def qval64 : ℕ := eval% sumValues value (q64.take 128)
theorem qcheck64 : sumValues value (q64.take 128)=qval64 := by decide +kernel
def q65 := q64.drop 128
def qval65 : ℕ := eval% sumValues value (q65.take 128)
theorem qcheck65 : sumValues value (q65.take 128)=qval65 := by decide +kernel
def q66 := q65.drop 128
def qval66 : ℕ := eval% sumValues value (q66.take 128)
theorem qcheck66 : sumValues value (q66.take 128)=qval66 := by decide +kernel
def q67 := q66.drop 128
def qval67 : ℕ := eval% sumValues value (q67.take 128)
theorem qcheck67 : sumValues value (q67.take 128)=qval67 := by decide +kernel
def q68 := q67.drop 128
def qval68 : ℕ := eval% sumValues value (q68.take 128)
theorem qcheck68 : sumValues value (q68.take 128)=qval68 := by decide +kernel
def q69 := q68.drop 128
def qval69 : ℕ := eval% sumValues value (q69.take 128)
theorem qcheck69 : sumValues value (q69.take 128)=qval69 := by decide +kernel
def q70 := q69.drop 128
def qval70 : ℕ := eval% sumValues value (q70.take 128)
theorem qcheck70 : sumValues value (q70.take 128)=qval70 := by decide +kernel
def q71 := q70.drop 128
def qval71 : ℕ := eval% sumValues value (q71.take 128)
theorem qcheck71 : sumValues value (q71.take 128)=qval71 := by decide +kernel
def q72 := q71.drop 128
def qval72 : ℕ := eval% sumValues value (q72.take 128)
theorem qcheck72 : sumValues value (q72.take 128)=qval72 := by decide +kernel
def q73 := q72.drop 128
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
    from_losses (x:=9999999999) (y:=2154) oracle (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide)
      ps_ok (by rw [show Nat.sqrt 9999999999=99999 by decide +kernel]; exact qs_ok) ptotal0 qtotal0 (by decide +kernel)
  exact ((Nat.primeCounting_sub_one (10^10)).symm).trans count
end FiroozCount.Frozen10
#print axioms FiroozCount.Frozen10.certified
