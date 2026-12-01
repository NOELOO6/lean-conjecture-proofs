import Flat9Oracle
import SmallCache
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def ps : List ℕ := eval% fastLevels 1000
theorem ps_ok : ps=fastLevels 1000 := by decide +kernel
def qs : List ℕ := eval% (fastList 31622).filter (fun p => 1000<p)
theorem qs_ok : qs=(fastList 31622).filter (fun p => 1000<p) := by decide +kernel
def p0 := ps
def k0 := ps.length+4
def q0 := qs
def value (p : ℕ) := pc (999999999/p)-pc (p-1)
def p1 := p0.drop 8
def k1 := k0-8
def p2 := p1.drop 8
def k2 := k1-8
def p3 := p2.drop 8
def k3 := k2-8
def p4 := p3.drop 8
def k4 := k3-8
def p5 := p4.drop 8
def k5 := k4-8
def p6 := p5.drop 8
def k6 := k5-8
def p7 := p6.drop 8
def k7 := k6-8
def p8 := p7.drop 8
def k8 := k7-8
def p9 := p8.drop 8
def k9 := k8-8
def p10 := p9.drop 8
def k10 := k9-8
def p11 := p10.drop 8
def k11 := k10-8
def p12 := p11.drop 8
def k12 := k11-8
def p13 := p12.drop 8
def k13 := k12-8
def p14 := p13.drop 8
def k14 := k13-8
def p15 := p14.drop 8
def k15 := k14-8
def p16 := p15.drop 8
def k16 := k15-8
def p17 := p16.drop 8
def k17 := k16-8
def p18 := p17.drop 8
def k18 := k17-8
def p19 := p18.drop 8
def k19 := k18-8
def p20 := p19.drop 8
def k20 := k19-8
def p21 := p20.drop 8
def k21 := k20-8
def q1 := q0.drop 128
def q2 := q1.drop 128
def q3 := q2.drop 128
def q4 := q3.drop 128
def q5 := q4.drop 128
def q6 := q5.drop 128
def q7 := q6.drop 128
def q8 := q7.drop 128
def q9 := q8.drop 128
def q10 := q9.drop 128
def q11 := q10.drop 128
def q12 := q11.drop 128
def q13 := q12.drop 128
def q14 := q13.drop 128
def q15 := q14.drop 128
def q16 := q15.drop 128
def q17 := q16.drop 128
def q18 := q17.drop 128
def q19 := q18.drop 128
def q20 := q19.drop 128
def q21 := q20.drop 128
def q22 := q21.drop 128
def q23 := q22.drop 128
def q24 := q23.drop 128
def q25 := q24.drop 128
def q26 := q25.drop 128
end FiroozCount.Flat9
