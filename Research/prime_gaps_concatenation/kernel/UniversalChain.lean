import WindowChain
import FullRows
import ExtraRows
import Mathlib.Tactic.Eval
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCert.Long
open Firoozbakht BatchTest
def m0 : ℕ := eval% (walkMask emptyState Full.row0).mask
def s0 : ResidueState := ⟨96,1,5,m0⟩
theorem step0 : walkMask emptyState Full.row0=s0 := by decide +kernel
theorem walk0 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 3763)=s0 :=
  chain_step (n:=0) (span:=3763) (by rfl) (old 0 (by decide)) step0
def m1 : ℕ := eval% (walkMask s0 Full.row1).mask
def s1 : ResidueState := ⟨192,5,10,m1⟩
theorem step1 : walkMask s0 Full.row1=s1 := by decide +kernel
theorem walk1 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 7417)=s1 :=
  chain_step (n:=3763) (span:=3654) (walk0 old extra) (old 1 (by decide)) step1
def m2 : ℕ := eval% (walkMask s1 Full.row2).mask
def s2 : ResidueState := ⟨288,2,1,m2⟩
theorem step2 : walkMask s1 Full.row2=s2 := by decide +kernel
theorem walk2 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 10893)=s2 :=
  chain_step (n:=7417) (span:=3476) (walk1 old extra) (old 2 (by decide)) step2
def m3 : ℕ := eval% (walkMask s2 Full.row3).mask
def s3 : ResidueState := ⟨384,10,4,m3⟩
theorem step3 : walkMask s2 Full.row3=s3 := by decide +kernel
theorem walk3 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 14329)=s3 :=
  chain_step (n:=10893) (span:=3436) (walk2 old extra) (old 3 (by decide)) step3
def m4 : ℕ := eval% (walkMask s3 Full.row4).mask
def s4 : ResidueState := ⟨480,6,3,m4⟩
theorem step4 : walkMask s3 Full.row4=s4 := by decide +kernel
theorem walk4 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 17763)=s4 :=
  chain_step (n:=14329) (span:=3434) (walk3 old extra) (old 4 (by decide)) step4
def m5 : ℕ := eval% (walkMask s4 Full.row5).mask
def s5 : ResidueState := ⟨576,1,7,m5⟩
theorem step5 : walkMask s4 Full.row5=s5 := by decide +kernel
theorem walk5 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 21013)=s5 :=
  chain_step (n:=17763) (span:=3250) (walk4 old extra) (old 5 (by decide)) step5
def m6 : ℕ := eval% (walkMask s5 Full.row6).mask
def s6 : ResidueState := ⟨672,5,7,m6⟩
theorem step6 : walkMask s5 Full.row6=s6 := by decide +kernel
theorem walk6 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 24117)=s6 :=
  chain_step (n:=21013) (span:=3104) (walk5 old extra) (old 6 (by decide)) step6
def m7 : ℕ := eval% (walkMask s6 Full.row7).mask
def s7 : ResidueState := ⟨768,7,10,m7⟩
theorem step7 : walkMask s6 Full.row7=s7 := by decide +kernel
theorem walk7 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 27867)=s7 :=
  chain_step (n:=24117) (span:=3750) (walk6 old extra) (old 7 (by decide)) step7
def m8 : ℕ := eval% (walkMask s7 Full.row8).mask
def s8 : ResidueState := ⟨864,0,2,m8⟩
theorem step8 : walkMask s7 Full.row8=s8 := by decide +kernel
theorem walk8 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 31201)=s8 :=
  chain_step (n:=27867) (span:=3334) (walk7 old extra) (old 8 (by decide)) step8
def m9 : ℕ := eval% (walkMask s8 Full.row9).mask
def s9 : ResidueState := ⟨960,3,1,m9⟩
theorem step9 : walkMask s8 Full.row9=s9 := by decide +kernel
theorem walk9 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 35041)=s9 :=
  chain_step (n:=31201) (span:=3840) (walk8 old extra) (old 9 (by decide)) step9
def m10 : ℕ := eval% (walkMask s9 Full.row10).mask
def s10 : ResidueState := ⟨1056,4,7,m10⟩
theorem step10 : walkMask s9 Full.row10=s10 := by decide +kernel
theorem walk10 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 38473)=s10 :=
  chain_step (n:=35041) (span:=3432) (walk9 old extra) (old 10 (by decide)) step10
def m11 : ℕ := eval% (walkMask s10 Full.row11).mask
def s11 : ResidueState := ⟨1152,1,4,m11⟩
theorem step11 : walkMask s10 Full.row11=s11 := by decide +kernel
theorem walk11 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 42837)=s11 :=
  chain_step (n:=38473) (span:=4364) (walk10 old extra) (old 11 (by decide)) step11
def m12 : ℕ := eval% (walkMask s11 Full.row12).mask
def s12 : ResidueState := ⟨1248,2,4,m12⟩
theorem step12 : walkMask s11 Full.row12=s12 := by decide +kernel
theorem walk12 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 46591)=s12 :=
  chain_step (n:=42837) (span:=3754) (walk11 old extra) (old 12 (by decide)) step12
def m13 : ℕ := eval% (walkMask s12 Full.row13).mask
def s13 : ResidueState := ⟨1344,5,3,m13⟩
theorem step13 : walkMask s12 Full.row13=s13 := by decide +kernel
theorem walk13 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 50029)=s13 :=
  chain_step (n:=46591) (span:=3438) (walk12 old extra) (old 13 (by decide)) step13
def m14 : ℕ := eval% (walkMask s13 Full.row14).mask
def s14 : ResidueState := ⟨1440,3,0,m14⟩
theorem step14 : walkMask s13 Full.row14=s14 := by decide +kernel
theorem walk14 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 53641)=s14 :=
  chain_step (n:=50029) (span:=3612) (walk13 old extra) (old 14 (by decide)) step14
def m15 : ℕ := eval% (walkMask s14 Full.row15).mask
def s15 : ResidueState := ⟨1536,4,10,m15⟩
theorem step15 : walkMask s14 Full.row15=s15 := by decide +kernel
theorem walk15 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 57399)=s15 :=
  chain_step (n:=53641) (span:=3758) (walk14 old extra) (old 15 (by decide)) step15
def m16 : ℕ := eval% (walkMask s15 Full.row16).mask
def s16 : ResidueState := ⟨1632,4,9,m16⟩
theorem step16 : walkMask s15 Full.row16=s16 := by decide +kernel
theorem walk16 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 60661)=s16 :=
  chain_step (n:=57399) (span:=3262) (walk15 old extra) (old 16 (by decide)) step16
def m17 : ℕ := eval% (walkMask s16 Full.row17).mask
def s17 : ResidueState := ⟨1728,3,6,m17⟩
theorem step17 : walkMask s16 Full.row17=s17 := by decide +kernel
theorem walk17 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 63847)=s17 :=
  chain_step (n:=60661) (span:=3186) (walk16 old extra) (old 17 (by decide)) step17
def m18 : ℕ := eval% (walkMask s17 Full.row18).mask
def s18 : ResidueState := ⟨1824,8,0,m18⟩
theorem step18 : walkMask s17 Full.row18=s18 := by decide +kernel
theorem walk18 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 67447)=s18 :=
  chain_step (n:=63847) (span:=3600) (walk17 old extra) (old 18 (by decide)) step18
def m19 : ℕ := eval% (walkMask s18 Full.row19).mask
def s19 : ResidueState := ⟨1920,10,5,m19⟩
theorem step19 : walkMask s18 Full.row19=s19 := by decide +kernel
theorem walk19 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 70761)=s19 :=
  chain_step (n:=67447) (span:=3314) (walk18 old extra) (old 19 (by decide)) step19
def m20 : ℕ := eval% (walkMask s19 Full.row20).mask
def s20 : ResidueState := ⟨2016,6,5,m20⟩
theorem step20 : walkMask s19 Full.row20=s20 := by decide +kernel
theorem walk20 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 74449)=s20 :=
  chain_step (n:=70761) (span:=3688) (walk19 old extra) (old 20 (by decide)) step20
def m21 : ℕ := eval% (walkMask s20 Full.row21).mask
def s21 : ResidueState := ⟨2112,1,2,m21⟩
theorem step21 : walkMask s20 Full.row21=s21 := by decide +kernel
theorem walk21 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 77947)=s21 :=
  chain_step (n:=74449) (span:=3498) (walk20 old extra) (old 21 (by decide)) step21
def m22 : ℕ := eval% (walkMask s21 Full.row22).mask
def s22 : ResidueState := ⟨2208,9,0,m22⟩
theorem step22 : walkMask s21 Full.row22=s22 := by decide +kernel
theorem walk22 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 81879)=s22 :=
  chain_step (n:=77947) (span:=3932) (walk21 old extra) (old 22 (by decide)) step22
def m23 : ℕ := eval% (walkMask s22 Full.row23).mask
def s23 : ResidueState := ⟨2304,9,3,m23⟩
theorem step23 : walkMask s22 Full.row23=s23 := by decide +kernel
theorem walk23 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 84933)=s23 :=
  chain_step (n:=81879) (span:=3054) (walk22 old extra) (old 23 (by decide)) step23
def m24 : ℕ := eval% (walkMask s23 Full.row24).mask
def s24 : ResidueState := ⟨2400,1,0,m24⟩
theorem step24 : walkMask s23 Full.row24=s24 := by decide +kernel
theorem walk24 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 89037)=s24 :=
  chain_step (n:=84933) (span:=4104) (walk23 old extra) (old 24 (by decide)) step24
def m25 : ℕ := eval% (walkMask s24 Full.row25).mask
def s25 : ResidueState := ⟨2496,3,10,m25⟩
theorem step25 : walkMask s24 Full.row25=s25 := by decide +kernel
theorem walk25 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 92551)=s25 :=
  chain_step (n:=89037) (span:=3514) (walk24 old extra) (old 25 (by decide)) step25
def m26 : ℕ := eval% (walkMask s25 Full.row26).mask
def s26 : ResidueState := ⟨2592,2,8,m26⟩
theorem step26 : walkMask s25 Full.row26=s26 := by decide +kernel
theorem walk26 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 96207)=s26 :=
  chain_step (n:=92551) (span:=3656) (walk25 old extra) (old 26 (by decide)) step26
def m27 : ℕ := eval% (walkMask s26 Full.row27).mask
def s27 : ResidueState := ⟨2688,2,6,m27⟩
theorem step27 : walkMask s26 Full.row27=s27 := by decide +kernel
theorem walk27 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 99607)=s27 :=
  chain_step (n:=96207) (span:=3400) (walk26 old extra) (old 27 (by decide)) step27
def m28 : ℕ := eval% (walkMask s27 Full.row28).mask
def s28 : ResidueState := ⟨2784,2,7,m28⟩
theorem step28 : walkMask s27 Full.row28=s28 := by decide +kernel
theorem walk28 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 103363)=s28 :=
  chain_step (n:=99607) (span:=3756) (walk27 old extra) (old 28 (by decide)) step28
def m29 : ℕ := eval% (walkMask s28 Full.row29).mask
def s29 : ResidueState := ⟨2880,2,4,m29⟩
theorem step29 : walkMask s28 Full.row29=s29 := by decide +kernel
theorem walk29 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 106531)=s29 :=
  chain_step (n:=103363) (span:=3168) (walk28 old extra) (old 29 (by decide)) step29
def m30 : ℕ := eval% (walkMask s29 Full.row30).mask
def s30 : ResidueState := ⟨2976,0,9,m30⟩
theorem step30 : walkMask s29 Full.row30=s30 := by decide +kernel
theorem walk30 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 109939)=s30 :=
  chain_step (n:=106531) (span:=3408) (walk29 old extra) (old 30 (by decide)) step30
def m31 : ℕ := eval% (walkMask s30 Full.row31).mask
def s31 : ResidueState := ⟨3072,10,4,m31⟩
theorem step31 : walkMask s30 Full.row31=s31 := by decide +kernel
theorem walk31 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 113583)=s31 :=
  chain_step (n:=109939) (span:=3644) (walk30 old extra) (old 31 (by decide)) step31
def m32 : ℕ := eval% (walkMask s31 Full.row32).mask
def s32 : ResidueState := ⟨3168,3,4,m32⟩
theorem step32 : walkMask s31 Full.row32=s32 := by decide +kernel
theorem walk32 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 117679)=s32 :=
  chain_step (n:=113583) (span:=4096) (walk31 old extra) (old 32 (by decide)) step32
def m33 : ℕ := eval% (walkMask s32 Full.row33).mask
def s33 : ResidueState := ⟨3264,9,1,m33⟩
theorem step33 : walkMask s32 Full.row33=s33 := by decide +kernel
theorem walk33 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 121167)=s33 :=
  chain_step (n:=117679) (span:=3488) (walk32 old extra) (old 33 (by decide)) step33
def m34 : ℕ := eval% (walkMask s33 Full.row34).mask
def s34 : ResidueState := ⟨3360,0,2,m34⟩
theorem step34 : walkMask s33 Full.row34=s34 := by decide +kernel
theorem walk34 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 124593)=s34 :=
  chain_step (n:=121167) (span:=3426) (walk33 old extra) (old 34 (by decide)) step34
def m35 : ℕ := eval% (walkMask s34 Full.row35).mask
def s35 : ResidueState := ⟨3456,8,7,m35⟩
theorem step35 : walkMask s34 Full.row35=s35 := by decide +kernel
theorem walk35 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 128419)=s35 :=
  chain_step (n:=124593) (span:=3826) (walk34 old extra) (old 35 (by decide)) step35
def m36 : ℕ := eval% (walkMask s35 Full.row36).mask
def s36 : ResidueState := ⟨3552,3,10,m36⟩
theorem step36 : walkMask s35 Full.row36=s36 := by decide +kernel
theorem walk36 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 132061)=s36 :=
  chain_step (n:=128419) (span:=3642) (walk35 old extra) (old 36 (by decide)) step36
def m37 : ℕ := eval% (walkMask s36 Full.row37).mask
def s37 : ResidueState := ⟨3648,3,0,m37⟩
theorem step37 : walkMask s36 Full.row37=s37 := by decide +kernel
theorem walk37 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 135619)=s37 :=
  chain_step (n:=132061) (span:=3558) (walk36 old extra) (old 37 (by decide)) step37
def m38 : ℕ := eval% (walkMask s37 Full.row38).mask
def s38 : ResidueState := ⟨3744,9,2,m38⟩
theorem step38 : walkMask s37 Full.row38=s38 := by decide +kernel
theorem walk38 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 138933)=s38 :=
  chain_step (n:=135619) (span:=3314) (walk37 old extra) (old 38 (by decide)) step38
def m39 : ℕ := eval% (walkMask s38 Full.row39).mask
def s39 : ResidueState := ⟨3840,7,2,m39⟩
theorem step39 : walkMask s38 Full.row39=s39 := by decide +kernel
theorem walk39 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 142393)=s39 :=
  chain_step (n:=138933) (span:=3460) (walk38 old extra) (old 39 (by decide)) step39
def m40 : ℕ := eval% (walkMask s39 Full.row40).mask
def s40 : ResidueState := ⟨3936,1,5,m40⟩
theorem step40 : walkMask s39 Full.row40=s40 := by decide +kernel
theorem walk40 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 146113)=s40 :=
  chain_step (n:=142393) (span:=3720) (walk39 old extra) (old 40 (by decide)) step40
def m41 : ℕ := eval% (walkMask s40 Full.row41).mask
def s41 : ResidueState := ⟨4032,10,0,m41⟩
theorem step41 : walkMask s40 Full.row41=s41 := by decide +kernel
theorem walk41 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 150057)=s41 :=
  chain_step (n:=146113) (span:=3944) (walk40 old extra) (old 41 (by decide)) step41
def m42 : ℕ := eval% (walkMask s41 Full.row42).mask
def s42 : ResidueState := ⟨4128,5,8,m42⟩
theorem step42 : walkMask s41 Full.row42=s42 := by decide +kernel
theorem walk42 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 153147)=s42 :=
  chain_step (n:=150057) (span:=3090) (walk41 old extra) (old 42 (by decide)) step42
def m43 : ℕ := eval% (walkMask s42 Full.row43).mask
def s43 : ResidueState := ⟨4224,5,5,m43⟩
theorem step43 : walkMask s42 Full.row43=s43 := by decide +kernel
theorem walk43 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 156363)=s43 :=
  chain_step (n:=153147) (span:=3216) (walk42 old extra) (old 43 (by decide)) step43
def m44 : ℕ := eval% (walkMask s43 Full.row44).mask
def s44 : ResidueState := ⟨4320,8,5,m44⟩
theorem step44 : walkMask s43 Full.row44=s44 := by decide +kernel
theorem walk44 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 159529)=s44 :=
  chain_step (n:=156363) (span:=3166) (walk43 old extra) (old 44 (by decide)) step44
def m45 : ℕ := eval% (walkMask s44 Full.row45).mask
def s45 : ResidueState := ⟨4416,10,0,m45⟩
theorem step45 : walkMask s44 Full.row45=s45 := by decide +kernel
theorem walk45 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 163177)=s45 :=
  chain_step (n:=159529) (span:=3648) (walk44 old extra) (old 45 (by decide)) step45
def m46 : ℕ := eval% (walkMask s45 Full.row46).mask
def s46 : ResidueState := ⟨4512,2,0,m46⟩
theorem step46 : walkMask s45 Full.row46=s46 := by decide +kernel
theorem walk46 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 166651)=s46 :=
  chain_step (n:=163177) (span:=3474) (walk45 old extra) (old 46 (by decide)) step46
def m47 : ℕ := eval% (walkMask s46 Full.row47).mask
def s47 : ResidueState := ⟨4608,7,3,m47⟩
theorem step47 : walkMask s46 Full.row47=s47 := by decide +kernel
theorem walk47 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 170463)=s47 :=
  chain_step (n:=166651) (span:=3812) (walk46 old extra) (old 47 (by decide)) step47
def m48 : ℕ := eval% (walkMask s47 Full.row48).mask
def s48 : ResidueState := ⟨4704,4,5,m48⟩
theorem step48 : walkMask s47 Full.row48=s48 := by decide +kernel
theorem walk48 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 174081)=s48 :=
  chain_step (n:=170463) (span:=3618) (walk47 old extra) (old 48 (by decide)) step48
def m49 : ℕ := eval% (walkMask s48 Full.row49).mask
def s49 : ResidueState := ⟨4800,1,7,m49⟩
theorem step49 : walkMask s48 Full.row49=s49 := by decide +kernel
theorem walk49 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 177927)=s49 :=
  chain_step (n:=174081) (span:=3846) (walk48 old extra) (old 49 (by decide)) step49
def m50 : ℕ := eval% (walkMask s49 Full.row50).mask
def s50 : ResidueState := ⟨4896,1,7,m50⟩
theorem step50 : walkMask s49 Full.row50=s50 := by decide +kernel
theorem walk50 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 181221)=s50 :=
  chain_step (n:=177927) (span:=3294) (walk49 old extra) (old 50 (by decide)) step50
def m51 : ℕ := eval% (walkMask s50 Full.row51).mask
def s51 : ResidueState := ⟨4992,0,8,m51⟩
theorem step51 : walkMask s50 Full.row51=s51 := by decide +kernel
theorem walk51 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 184477)=s51 :=
  chain_step (n:=181221) (span:=3256) (walk50 old extra) (old 51 (by decide)) step51
def m52 : ℕ := eval% (walkMask s51 Full.row52).mask
def s52 : ResidueState := ⟨5088,6,9,m52⟩
theorem step52 : walkMask s51 Full.row52=s52 := by decide +kernel
theorem walk52 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 188437)=s52 :=
  chain_step (n:=184477) (span:=3960) (walk51 old extra) (old 52 (by decide)) step52
def m53 : ℕ := eval% (walkMask s52 Full.row53).mask
def s53 : ResidueState := ⟨5184,2,6,m53⟩
theorem step53 : walkMask s52 Full.row53=s53 := by decide +kernel
theorem walk53 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 192177)=s53 :=
  chain_step (n:=188437) (span:=3740) (walk52 old extra) (old 53 (by decide)) step53
def m54 : ℕ := eval% (walkMask s53 Full.row54).mask
def s54 : ResidueState := ⟨5280,7,4,m54⟩
theorem step54 : walkMask s53 Full.row54=s54 := by decide +kernel
theorem walk54 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 195547)=s54 :=
  chain_step (n:=192177) (span:=3370) (walk53 old extra) (old 54 (by decide)) step54
def m55 : ℕ := eval% (walkMask s54 Full.row55).mask
def s55 : ResidueState := ⟨5376,1,1,m55⟩
theorem step55 : walkMask s54 Full.row55=s55 := by decide +kernel
theorem walk55 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 198891)=s55 :=
  chain_step (n:=195547) (span:=3344) (walk54 old extra) (old 55 (by decide)) step55
def m56 : ℕ := eval% (walkMask s55 Full.row56).mask
def s56 : ResidueState := ⟨5472,0,0,m56⟩
theorem step56 : walkMask s55 Full.row56=s56 := by decide +kernel
theorem walk56 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 201859)=s56 :=
  chain_step (n:=198891) (span:=2968) (walk55 old extra) (old 56 (by decide)) step56
def m57 : ℕ := eval% (walkMask s56 Full.row57).mask
def s57 : ResidueState := ⟨5568,3,3,m57⟩
theorem step57 : walkMask s56 Full.row57=s57 := by decide +kernel
theorem walk57 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 205617)=s57 :=
  chain_step (n:=201859) (span:=3758) (walk56 old extra) (old 57 (by decide)) step57
def m58 : ℕ := eval% (walkMask s57 Full.row58).mask
def s58 : ResidueState := ⟨5664,0,3,m58⟩
theorem step58 : walkMask s57 Full.row58=s58 := by decide +kernel
theorem walk58 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 208783)=s58 :=
  chain_step (n:=205617) (span:=3166) (walk57 old extra) (old 58 (by decide)) step58
def m59 : ℕ := eval% (walkMask s58 Full.row59).mask
def s59 : ResidueState := ⟨5760,9,2,m59⟩
theorem step59 : walkMask s58 Full.row59=s59 := by decide +kernel
theorem walk59 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 211911)=s59 :=
  chain_step (n:=208783) (span:=3128) (walk58 old extra) (old 59 (by decide)) step59
def m60 : ℕ := eval% (walkMask s59 Full.row60).mask
def s60 : ResidueState := ⟨5856,0,4,m60⟩
theorem step60 : walkMask s59 Full.row60=s60 := by decide +kernel
theorem walk60 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 215733)=s60 :=
  chain_step (n:=211911) (span:=3822) (walk59 old extra) (old 60 (by decide)) step60
def m61 : ℕ := eval% (walkMask s60 Full.row61).mask
def s61 : ResidueState := ⟨5952,6,10,m61⟩
theorem step61 : walkMask s60 Full.row61=s61 := by decide +kernel
theorem walk61 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 219451)=s61 :=
  chain_step (n:=215733) (span:=3718) (walk60 old extra) (old 61 (by decide)) step61
def m62 : ℕ := eval% (walkMask s61 Full.row62).mask
def s62 : ResidueState := ⟨6048,5,6,m62⟩
theorem step62 : walkMask s61 Full.row62=s62 := by decide +kernel
theorem walk62 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 222853)=s62 :=
  chain_step (n:=219451) (span:=3402) (walk61 old extra) (old 62 (by decide)) step62
def m63 : ℕ := eval% (walkMask s62 Full.row63).mask
def s63 : ResidueState := ⟨6144,2,1,m63⟩
theorem step63 : walkMask s62 Full.row63=s63 := by decide +kernel
theorem walk63 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 226681)=s63 :=
  chain_step (n:=222853) (span:=3828) (walk62 old extra) (old 63 (by decide)) step63
def m64 : ℕ := eval% (walkMask s63 Full.row64).mask
def s64 : ResidueState := ⟨6240,10,6,m64⟩
theorem step64 : walkMask s63 Full.row64=s64 := by decide +kernel
theorem walk64 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 230509)=s64 :=
  chain_step (n:=226681) (span:=3828) (walk63 old extra) (old 64 (by decide)) step64
def m65 : ℕ := eval% (walkMask s64 Full.row65).mask
def s65 : ResidueState := ⟨6336,0,9,m65⟩
theorem step65 : walkMask s64 Full.row65=s65 := by decide +kernel
theorem walk65 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 233629)=s65 :=
  chain_step (n:=230509) (span:=3120) (walk64 old extra) (old 65 (by decide)) step65
def m66 : ℕ := eval% (walkMask s65 Full.row66).mask
def s66 : ResidueState := ⟨6432,2,7,m66⟩
theorem step66 : walkMask s65 Full.row66=s66 := by decide +kernel
theorem walk66 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 237589)=s66 :=
  chain_step (n:=233629) (span:=3960) (walk65 old extra) (old 66 (by decide)) step66
def m67 : ℕ := eval% (walkMask s66 Full.row67).mask
def s67 : ResidueState := ⟨6528,2,10,m67⟩
theorem step67 : walkMask s66 Full.row67=s67 := by decide +kernel
theorem walk67 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 240711)=s67 :=
  chain_step (n:=237589) (span:=3122) (walk66 old extra) (old 67 (by decide)) step67
def m68 : ℕ := eval% (walkMask s67 Full.row68).mask
def s68 : ResidueState := ⟨6624,4,9,m68⟩
theorem step68 : walkMask s67 Full.row68=s68 := by decide +kernel
theorem walk68 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 244147)=s68 :=
  chain_step (n:=240711) (span:=3436) (walk67 old extra) (old 68 (by decide)) step68
def m69 : ℕ := eval% (walkMask s68 Full.row69).mask
def s69 : ResidueState := ⟨6720,10,6,m69⟩
theorem step69 : walkMask s68 Full.row69=s69 := by decide +kernel
theorem walk69 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 247749)=s69 :=
  chain_step (n:=244147) (span:=3602) (walk68 old extra) (old 69 (by decide)) step69
def m70 : ℕ := eval% (walkMask s69 Full.row70).mask
def s70 : ResidueState := ⟨6816,9,6,m70⟩
theorem step70 : walkMask s69 Full.row70=s70 := by decide +kernel
theorem walk70 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 251619)=s70 :=
  chain_step (n:=247749) (span:=3870) (walk69 old extra) (old 70 (by decide)) step70
def m71 : ℕ := eval% (walkMask s70 Full.row71).mask
def s71 : ResidueState := ⟨6912,9,9,m71⟩
theorem step71 : walkMask s70 Full.row71=s71 := by decide +kernel
theorem walk71 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 255081)=s71 :=
  chain_step (n:=251619) (span:=3462) (walk70 old extra) (old 71 (by decide)) step71
def m72 : ℕ := eval% (walkMask s71 Full.row72).mask
def s72 : ResidueState := ⟨7008,6,5,m72⟩
theorem step72 : walkMask s71 Full.row72=s72 := by decide +kernel
theorem walk72 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 258393)=s72 :=
  chain_step (n:=255081) (span:=3312) (walk71 old extra) (old 72 (by decide)) step72
def m73 : ℕ := eval% (walkMask s72 Full.row73).mask
def s73 : ResidueState := ⟨7104,8,10,m73⟩
theorem step73 : walkMask s72 Full.row73=s73 := by decide +kernel
theorem walk73 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 261891)=s73 :=
  chain_step (n:=258393) (span:=3498) (walk72 old extra) (old 73 (by decide)) step73
def m74 : ℕ := eval% (walkMask s73 Full.row74).mask
def s74 : ResidueState := ⟨7200,7,3,m74⟩
theorem step74 : walkMask s73 Full.row74=s74 := by decide +kernel
theorem walk74 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 265497)=s74 :=
  chain_step (n:=261891) (span:=3606) (walk73 old extra) (old 74 (by decide)) step74
def m75 : ℕ := eval% (walkMask s74 Full.row75).mask
def s75 : ResidueState := ⟨7296,8,7,m75⟩
theorem step75 : walkMask s74 Full.row75=s75 := by decide +kernel
theorem walk75 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 268897)=s75 :=
  chain_step (n:=265497) (span:=3400) (walk74 old extra) (old 75 (by decide)) step75
def m76 : ℕ := eval% (walkMask s75 Full.row76).mask
def s76 : ResidueState := ⟨7392,3,6,m76⟩
theorem step76 : walkMask s75 Full.row76=s76 := by decide +kernel
theorem walk76 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 272461)=s76 :=
  chain_step (n:=268897) (span:=3564) (walk75 old extra) (old 76 (by decide)) step76
def m77 : ℕ := eval% (walkMask s76 Full.row77).mask
def s77 : ResidueState := ⟨7488,3,7,m77⟩
theorem step77 : walkMask s76 Full.row77=s77 := by decide +kernel
theorem walk77 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 275353)=s77 :=
  chain_step (n:=272461) (span:=2892) (walk76 old extra) (old 77 (by decide)) step77
def m78 : ℕ := eval% (walkMask s77 Full.row78).mask
def s78 : ResidueState := ⟨7584,9,7,m78⟩
theorem step78 : walkMask s77 Full.row78=s78 := by decide +kernel
theorem walk78 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 278811)=s78 :=
  chain_step (n:=275353) (span:=3458) (walk77 old extra) (old 78 (by decide)) step78
def m79 : ℕ := eval% (walkMask s78 Full.row79).mask
def s79 : ResidueState := ⟨7680,7,9,m79⟩
theorem step79 : walkMask s78 Full.row79=s79 := by decide +kernel
theorem walk79 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 282027)=s79 :=
  chain_step (n:=278811) (span:=3216) (walk78 old extra) (old 79 (by decide)) step79
def m80 : ℕ := eval% (walkMask s79 Full.row80).mask
def s80 : ResidueState := ⟨7776,3,5,m80⟩
theorem step80 : walkMask s79 Full.row80=s80 := by decide +kernel
theorem walk80 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 285411)=s80 :=
  chain_step (n:=282027) (span:=3384) (walk79 old extra) (old 80 (by decide)) step80
def m81 : ℕ := eval% (walkMask s80 Full.row81).mask
def s81 : ResidueState := ⟨7872,2,2,m81⟩
theorem step81 : walkMask s80 Full.row81=s81 := by decide +kernel
theorem walk81 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 289447)=s81 :=
  chain_step (n:=285411) (span:=4036) (walk80 old extra) (old 81 (by decide)) step81
def m82 : ℕ := eval% (walkMask s81 Full.row82).mask
def s82 : ResidueState := ⟨7968,5,1,m82⟩
theorem step82 : walkMask s81 Full.row82=s82 := by decide +kernel
theorem walk82 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 292591)=s82 :=
  chain_step (n:=289447) (span:=3144) (walk81 old extra) (old 82 (by decide)) step82
def m83 : ℕ := eval% (walkMask s82 Full.row83).mask
def s83 : ResidueState := ⟨8064,9,10,m83⟩
theorem step83 : walkMask s82 Full.row83=s83 := by decide +kernel
theorem walk83 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 296203)=s83 :=
  chain_step (n:=292591) (span:=3612) (walk82 old extra) (old 83 (by decide)) step83
def m84 : ℕ := eval% (walkMask s83 Full.row84).mask
def s84 : ResidueState := ⟨8160,9,4,m84⟩
theorem step84 : walkMask s83 Full.row84=s84 := by decide +kernel
theorem walk84 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 299461)=s84 :=
  chain_step (n:=296203) (span:=3258) (walk83 old extra) (old 84 (by decide)) step84
def m85 : ℕ := eval% (walkMask s84 Full.row85).mask
def s85 : ResidueState := ⟨8256,1,2,m85⟩
theorem step85 : walkMask s84 Full.row85=s85 := by decide +kernel
theorem walk85 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 302707)=s85 :=
  chain_step (n:=299461) (span:=3246) (walk84 old extra) (old 85 (by decide)) step85
def m86 : ℕ := eval% (walkMask s85 Full.row86).mask
def s86 : ResidueState := ⟨8352,3,6,m86⟩
theorem step86 : walkMask s85 Full.row86=s86 := by decide +kernel
theorem walk86 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 306049)=s86 :=
  chain_step (n:=302707) (span:=3342) (walk85 old extra) (old 86 (by decide)) step86
def m87 : ℕ := eval% (walkMask s86 Full.row87).mask
def s87 : ResidueState := ⟨8448,8,10,m87⟩
theorem step87 : walkMask s86 Full.row87=s87 := by decide +kernel
theorem walk87 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 309591)=s87 :=
  chain_step (n:=306049) (span:=3542) (walk86 old extra) (old 87 (by decide)) step87
def m88 : ℕ := eval% (walkMask s87 Full.row88).mask
def s88 : ResidueState := ⟨8544,2,4,m88⟩
theorem step88 : walkMask s87 Full.row88=s88 := by decide +kernel
theorem walk88 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 313333)=s88 :=
  chain_step (n:=309591) (span:=3742) (walk87 old extra) (old 88 (by decide)) step88
def m89 : ℕ := eval% (walkMask s88 Full.row89).mask
def s89 : ResidueState := ⟨8640,6,5,m89⟩
theorem step89 : walkMask s88 Full.row89=s89 := by decide +kernel
theorem walk89 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 317001)=s89 :=
  chain_step (n:=313333) (span:=3668) (walk88 old extra) (old 89 (by decide)) step89
def m90 : ℕ := eval% (walkMask s89 Full.row90).mask
def s90 : ResidueState := ⟨8736,0,2,m90⟩
theorem step90 : walkMask s89 Full.row90=s90 := by decide +kernel
theorem walk90 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 320641)=s90 :=
  chain_step (n:=317001) (span:=3640) (walk89 old extra) (old 90 (by decide)) step90
def m91 : ℕ := eval% (walkMask s90 Full.row91).mask
def s91 : ResidueState := ⟨8832,0,0,m91⟩
theorem step91 : walkMask s90 Full.row91=s91 := by decide +kernel
theorem walk91 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 324253)=s91 :=
  chain_step (n:=320641) (span:=3612) (walk90 old extra) (old 91 (by decide)) step91
def m92 : ℕ := eval% (walkMask s91 Full.row92).mask
def s92 : ResidueState := ⟨8928,7,7,m92⟩
theorem step92 : walkMask s91 Full.row92=s92 := by decide +kernel
theorem walk92 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 327853)=s92 :=
  chain_step (n:=324253) (span:=3600) (walk91 old extra) (old 92 (by decide)) step92
def m93 : ℕ := eval% (walkMask s92 Full.row93).mask
def s93 : ResidueState := ⟨9024,2,4,m93⟩
theorem step93 : walkMask s92 Full.row93=s93 := by decide +kernel
theorem walk93 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 331197)=s93 :=
  chain_step (n:=327853) (span:=3344) (walk92 old extra) (old 93 (by decide)) step93
def m94 : ℕ := eval% (walkMask s93 Full.row94).mask
def s94 : ResidueState := ⟨9120,2,3,m94⟩
theorem step94 : walkMask s93 Full.row94=s94 := by decide +kernel
theorem walk94 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 334683)=s94 :=
  chain_step (n:=331197) (span:=3486) (walk93 old extra) (old 94 (by decide)) step94
def m95 : ℕ := eval% (walkMask s94 Full.row95).mask
def s95 : ResidueState := ⟨9216,8,4,m95⟩
theorem step95 : walkMask s94 Full.row95=s95 := by decide +kernel
theorem walk95 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 338457)=s95 :=
  chain_step (n:=334683) (span:=3774) (walk94 old extra) (old 95 (by decide)) step95
def m96 : ℕ := eval% (walkMask s95 Full.row96).mask
def s96 : ResidueState := ⟨9312,7,5,m96⟩
theorem step96 : walkMask s95 Full.row96=s96 := by decide +kernel
theorem walk96 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 341961)=s96 :=
  chain_step (n:=338457) (span:=3504) (walk95 old extra) (old 96 (by decide)) step96
def m97 : ℕ := eval% (walkMask s96 Full.row97).mask
def s97 : ResidueState := ⟨9408,3,5,m97⟩
theorem step97 : walkMask s96 Full.row97=s97 := by decide +kernel
theorem walk97 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 345231)=s97 :=
  chain_step (n:=341961) (span:=3270) (walk96 old extra) (old 97 (by decide)) step97
def m98 : ℕ := eval% (walkMask s97 Full.row98).mask
def s98 : ResidueState := ⟨9504,8,9,m98⟩
theorem step98 : walkMask s97 Full.row98=s98 := by decide +kernel
theorem walk98 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 348411)=s98 :=
  chain_step (n:=345231) (span:=3180) (walk97 old extra) (old 98 (by decide)) step98
def m99 : ℕ := eval% (walkMask s98 Full.row99).mask
def s99 : ResidueState := ⟨9600,2,1,m99⟩
theorem step99 : walkMask s98 Full.row99=s99 := by decide +kernel
theorem walk99 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 352227)=s99 :=
  chain_step (n:=348411) (span:=3816) (walk98 old extra) (old 99 (by decide)) step99
def m100 : ℕ := eval% (walkMask s99 Full.row100).mask
def s100 : ResidueState := ⟨9696,7,1,m100⟩
theorem step100 : walkMask s99 Full.row100=s100 := by decide +kernel
theorem walk100 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 355489)=s100 :=
  chain_step (n:=352227) (span:=3262) (walk99 old extra) (old 100 (by decide)) step100
def m101 : ℕ := eval% (walkMask s100 Full.row101).mask
def s101 : ResidueState := ⟨9792,9,5,m101⟩
theorem step101 : walkMask s100 Full.row101=s101 := by decide +kernel
theorem walk101 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 359067)=s101 :=
  chain_step (n:=355489) (span:=3578) (walk100 old extra) (old 101 (by decide)) step101
def m102 : ℕ := eval% (walkMask s101 Full.row102).mask
def s102 : ResidueState := ⟨9888,10,7,m102⟩
theorem step102 : walkMask s101 Full.row102=s102 := by decide +kernel
theorem walk102 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 362947)=s102 :=
  chain_step (n:=359067) (span:=3880) (walk101 old extra) (old 102 (by decide)) step102
def m103 : ℕ := eval% (walkMask s102 Full.row103).mask
def s103 : ResidueState := ⟨9984,0,7,m103⟩
theorem step103 : walkMask s102 Full.row103=s103 := by decide +kernel
theorem walk103 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 366507)=s103 :=
  chain_step (n:=362947) (span:=3560) (walk102 old extra) (old 103 (by decide)) step103
def m104 : ℕ := eval% (walkMask s103 Full.row104).mask
def s104 : ResidueState := ⟨10080,2,8,m104⟩
theorem step104 : walkMask s103 Full.row104=s104 := by decide +kernel
theorem walk104 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 370329)=s104 :=
  chain_step (n:=366507) (span:=3822) (walk103 old extra) (old 104 (by decide)) step104
def m105 : ℕ := eval% (walkMask s104 Full.row105).mask
def s105 : ResidueState := ⟨10176,4,0,m105⟩
theorem step105 : walkMask s104 Full.row105=s105 := by decide +kernel
theorem walk105 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 373963)=s105 :=
  chain_step (n:=370329) (span:=3634) (walk104 old extra) (old 105 (by decide)) step105
def m106 : ℕ := eval% (walkMask s105 Full.row106).mask
def s106 : ResidueState := ⟨10272,6,6,m106⟩
theorem step106 : walkMask s105 Full.row106=s106 := by decide +kernel
theorem walk106 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 377533)=s106 :=
  chain_step (n:=373963) (span:=3570) (walk105 old extra) (old 106 (by decide)) step106
def m107 : ℕ := eval% (walkMask s106 Full.row107).mask
def s107 : ResidueState := ⟨10368,3,0,m107⟩
theorem step107 : walkMask s106 Full.row107=s107 := by decide +kernel
theorem walk107 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 380989)=s107 :=
  chain_step (n:=377533) (span:=3456) (walk106 old extra) (old 107 (by decide)) step107
def m108 : ℕ := eval% (walkMask s107 Full.row108).mask
def s108 : ResidueState := ⟨10464,10,2,m108⟩
theorem step108 : walkMask s107 Full.row108=s108 := by decide +kernel
theorem walk108 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 384397)=s108 :=
  chain_step (n:=380989) (span:=3408) (walk107 old extra) (old 108 (by decide)) step108
def m109 : ℕ := eval% (walkMask s108 Full.row109).mask
def s109 : ResidueState := ⟨10560,6,3,m109⟩
theorem step109 : walkMask s108 Full.row109=s109 := by decide +kernel
theorem walk109 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 388479)=s109 :=
  chain_step (n:=384397) (span:=4082) (walk108 old extra) (old 109 (by decide)) step109
def m110 : ℕ := eval% (walkMask s109 Full.row110).mask
def s110 : ResidueState := ⟨10656,5,2,m110⟩
theorem step110 : walkMask s109 Full.row110=s110 := by decide +kernel
theorem walk110 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 391971)=s110 :=
  chain_step (n:=388479) (span:=3492) (walk109 old extra) (old 110 (by decide)) step110
def m111 : ℕ := eval% (walkMask s110 Full.row111).mask
def s111 : ResidueState := ⟨10752,7,9,m111⟩
theorem step111 : walkMask s110 Full.row111=s111 := by decide +kernel
theorem walk111 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 395533)=s111 :=
  chain_step (n:=391971) (span:=3562) (walk110 old extra) (old 111 (by decide)) step111
def m112 : ℕ := eval% (walkMask s111 Full.row112).mask
def s112 : ResidueState := ⟨10848,5,10,m112⟩
theorem step112 : walkMask s111 Full.row112=s112 := by decide +kernel
theorem walk112 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 399001)=s112 :=
  chain_step (n:=395533) (span:=3468) (walk111 old extra) (old 112 (by decide)) step112
def m113 : ℕ := eval% (walkMask s112 Full.row113).mask
def s113 : ResidueState := ⟨10944,4,2,m113⟩
theorem step113 : walkMask s112 Full.row113=s113 := by decide +kernel
theorem walk113 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 402799)=s113 :=
  chain_step (n:=399001) (span:=3798) (walk112 old extra) (old 113 (by decide)) step113
def m114 : ℕ := eval% (walkMask s113 Full.row114).mask
def s114 : ResidueState := ⟨11040,7,3,m114⟩
theorem step114 : walkMask s113 Full.row114=s114 := by decide +kernel
theorem walk114 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 406323)=s114 :=
  chain_step (n:=402799) (span:=3524) (walk113 old extra) (old 114 (by decide)) step114
def m115 : ℕ := eval% (walkMask s114 Full.row115).mask
def s115 : ResidueState := ⟨11136,0,4,m115⟩
theorem step115 : walkMask s114 Full.row115=s115 := by decide +kernel
theorem walk115 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 410011)=s115 :=
  chain_step (n:=406323) (span:=3688) (walk114 old extra) (old 115 (by decide)) step115
def m116 : ℕ := eval% (walkMask s115 Full.row116).mask
def s116 : ResidueState := ⟨11232,9,7,m116⟩
theorem step116 : walkMask s115 Full.row116=s116 := by decide +kernel
theorem walk116 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 413749)=s116 :=
  chain_step (n:=410011) (span:=3738) (walk115 old extra) (old 116 (by decide)) step116
def m117 : ℕ := eval% (walkMask s116 Full.row117).mask
def s117 : ResidueState := ⟨11328,5,1,m117⟩
theorem step117 : walkMask s116 Full.row117=s117 := by decide +kernel
theorem walk117 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 417253)=s117 :=
  chain_step (n:=413749) (span:=3504) (walk116 old extra) (old 117 (by decide)) step117
def m118 : ℕ := eval% (walkMask s117 Full.row118).mask
def s118 : ResidueState := ⟨11424,6,3,m118⟩
theorem step118 : walkMask s117 Full.row118=s118 := by decide +kernel
theorem walk118 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 420747)=s118 :=
  chain_step (n:=417253) (span:=3494) (walk117 old extra) (old 118 (by decide)) step118
def m119 : ℕ := eval% (walkMask s118 Full.row119).mask
def s119 : ResidueState := ⟨11520,9,10,m119⟩
theorem step119 : walkMask s118 Full.row119=s119 := by decide +kernel
theorem walk119 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 424201)=s119 :=
  chain_step (n:=420747) (span:=3454) (walk118 old extra) (old 119 (by decide)) step119
def m120 : ℕ := eval% (walkMask s119 Full.row120).mask
def s120 : ResidueState := ⟨11616,6,1,m120⟩
theorem step120 : walkMask s119 Full.row120=s120 := by decide +kernel
theorem walk120 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 427329)=s120 :=
  chain_step (n:=424201) (span:=3128) (walk119 old extra) (old 120 (by decide)) step120
def m121 : ℕ := eval% (walkMask s120 Full.row121).mask
def s121 : ResidueState := ⟨11712,6,1,m121⟩
theorem step121 : walkMask s120 Full.row121=s121 := by decide +kernel
theorem walk121 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 430723)=s121 :=
  chain_step (n:=427329) (span:=3394) (walk120 old extra) (old 121 (by decide)) step121
def m122 : ℕ := eval% (walkMask s121 Full.row122).mask
def s122 : ResidueState := ⟨11808,9,7,m122⟩
theorem step122 : walkMask s121 Full.row122=s122 := by decide +kernel
theorem walk122 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 434193)=s122 :=
  chain_step (n:=430723) (span:=3470) (walk121 old extra) (old 122 (by decide)) step122
def m123 : ℕ := eval% (walkMask s122 Full.row123).mask
def s123 : ResidueState := ⟨11904,0,2,m123⟩
theorem step123 : walkMask s122 Full.row123=s123 := by decide +kernel
theorem walk123 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 437947)=s123 :=
  chain_step (n:=434193) (span:=3754) (walk122 old extra) (old 123 (by decide)) step123
def m124 : ℕ := eval% (walkMask s123 Full.row124).mask
def s124 : ResidueState := ⟨12000,7,7,m124⟩
theorem step124 : walkMask s123 Full.row124=s124 := by decide +kernel
theorem walk124 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 441051)=s124 :=
  chain_step (n:=437947) (span:=3104) (walk123 old extra) (old 124 (by decide)) step124
def m125 : ℕ := eval% (walkMask s124 Full.row125).mask
def s125 : ResidueState := ⟨12096,3,3,m125⟩
theorem step125 : walkMask s124 Full.row125=s125 := by decide +kernel
theorem walk125 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 444193)=s125 :=
  chain_step (n:=441051) (span:=3142) (walk124 old extra) (old 125 (by decide)) step125
def m126 : ℕ := eval% (walkMask s125 Full.row126).mask
def s126 : ResidueState := ⟨12192,10,9,m126⟩
theorem step126 : walkMask s125 Full.row126=s126 := by decide +kernel
theorem walk126 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 448077)=s126 :=
  chain_step (n:=444193) (span:=3884) (walk125 old extra) (old 126 (by decide)) step126
def m127 : ℕ := eval% (walkMask s126 Full.row127).mask
def s127 : ResidueState := ⟨12288,4,0,m127⟩
theorem step127 : walkMask s126 Full.row127=s127 := by decide +kernel
theorem walk127 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 451507)=s127 :=
  chain_step (n:=448077) (span:=3430) (walk126 old extra) (old 127 (by decide)) step127
def m128 : ℕ := eval% (walkMask s127 Full.row128).mask
def s128 : ResidueState := ⟨12384,2,4,m128⟩
theorem step128 : walkMask s127 Full.row128=s128 := by decide +kernel
theorem walk128 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 454797)=s128 :=
  chain_step (n:=451507) (span:=3290) (walk127 old extra) (old 128 (by decide)) step128
def m129 : ℕ := eval% (walkMask s128 Full.row129).mask
def s129 : ResidueState := ⟨12480,4,10,m129⟩
theorem step129 : walkMask s128 Full.row129=s129 := by decide +kernel
theorem walk129 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 458073)=s129 :=
  chain_step (n:=454797) (span:=3276) (walk128 old extra) (old 129 (by decide)) step129
def m130 : ℕ := eval% (walkMask s129 Full.row130).mask
def s130 : ResidueState := ⟨12576,6,6,m130⟩
theorem step130 : walkMask s129 Full.row130=s130 := by decide +kernel
theorem walk130 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 461253)=s130 :=
  chain_step (n:=458073) (span:=3180) (walk129 old extra) (old 130 (by decide)) step130
def m131 : ℕ := eval% (walkMask s130 Full.row131).mask
def s131 : ResidueState := ⟨12672,9,9,m131⟩
theorem step131 : walkMask s130 Full.row131=s131 := by decide +kernel
theorem walk131 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 464521)=s131 :=
  chain_step (n:=461253) (span:=3268) (walk130 old extra) (old 131 (by decide)) step131
def m132 : ℕ := eval% (walkMask s131 Full.row132).mask
def s132 : ResidueState := ⟨12768,2,6,m132⟩
theorem step132 : walkMask s131 Full.row132=s132 := by decide +kernel
theorem walk132 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 468109)=s132 :=
  chain_step (n:=464521) (span:=3588) (walk131 old extra) (old 132 (by decide)) step132
def m133 : ℕ := eval% (walkMask s132 Full.row133).mask
def s133 : ResidueState := ⟨12864,2,4,m133⟩
theorem step133 : walkMask s132 Full.row133=s133 := by decide +kernel
theorem walk133 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 471781)=s133 :=
  chain_step (n:=468109) (span:=3672) (walk132 old extra) (old 133 (by decide)) step133
def m134 : ℕ := eval% (walkMask s133 Full.row134).mask
def s134 : ResidueState := ⟨12960,7,6,m134⟩
theorem step134 : walkMask s133 Full.row134=s134 := by decide +kernel
theorem walk134 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 475501)=s134 :=
  chain_step (n:=471781) (span:=3720) (walk133 old extra) (old 134 (by decide)) step134
def m135 : ℕ := eval% (walkMask s134 Full.row135).mask
def s135 : ResidueState := ⟨13056,8,9,m135⟩
theorem step135 : walkMask s134 Full.row135=s135 := by decide +kernel
theorem walk135 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 478801)=s135 :=
  chain_step (n:=475501) (span:=3300) (walk134 old extra) (old 135 (by decide)) step135
def m136 : ℕ := eval% (walkMask s135 Full.row136).mask
def s136 : ResidueState := ⟨13152,2,9,m136⟩
theorem step136 : walkMask s135 Full.row136=s136 := by decide +kernel
theorem walk136 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 483643)=s136 :=
  chain_step (n:=478801) (span:=4842) (walk135 old extra) (old 136 (by decide)) step136
def m137 : ℕ := eval% (walkMask s136 Full.row137).mask
def s137 : ResidueState := ⟨13248,3,1,m137⟩
theorem step137 : walkMask s136 Full.row137=s137 := by decide +kernel
theorem walk137 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 487741)=s137 :=
  chain_step (n:=483643) (span:=4098) (walk136 old extra) (old 137 (by decide)) step137
def m138 : ℕ := eval% (walkMask s137 Full.row138).mask
def s138 : ResidueState := ⟨13344,5,1,m138⟩
theorem step138 : walkMask s137 Full.row138=s138 := by decide +kernel
theorem walk138 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 490683)=s138 :=
  chain_step (n:=487741) (span:=2942) (walk137 old extra) (old 138 (by decide)) step138
def m139 : ℕ := eval% (walkMask s138 Full.row139).mask
def s139 : ResidueState := ⟨13440,1,2,m139⟩
theorem step139 : walkMask s138 Full.row139=s139 := by decide +kernel
theorem walk139 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 493947)=s139 :=
  chain_step (n:=490683) (span:=3264) (walk138 old extra) (old 139 (by decide)) step139
def m140 : ℕ := eval% (walkMask s139 Full.row140).mask
def s140 : ResidueState := ⟨13536,4,6,m140⟩
theorem step140 : walkMask s139 Full.row140=s140 := by decide +kernel
theorem walk140 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 497019)=s140 :=
  chain_step (n:=493947) (span:=3072) (walk139 old extra) (old 140 (by decide)) step140
def m141 : ℕ := eval% (walkMask s140 Full.row141).mask
def s141 : ResidueState := ⟨13632,5,4,m141⟩
theorem step141 : walkMask s140 Full.row141=s141 := by decide +kernel
theorem walk141 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 500847)=s141 :=
  chain_step (n:=497019) (span:=3828) (walk140 old extra) (old 141 (by decide)) step141
def m142 : ℕ := eval% (walkMask s141 Full.row142).mask
def s142 : ResidueState := ⟨13728,5,5,m142⟩
theorem step142 : walkMask s141 Full.row142=s142 := by decide +kernel
theorem walk142 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 503497)=s142 :=
  chain_step (n:=500847) (span:=2650) (walk141 old extra) (old 142 (by decide)) step142
def m143 : ℕ := eval% (walkMask s142 Full.row143).mask
def s143 : ResidueState := ⟨13824,2,3,m143⟩
theorem step143 : walkMask s142 Full.row143=s143 := by decide +kernel
theorem walk143 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 506937)=s143 :=
  chain_step (n:=503497) (span:=3440) (walk142 old extra) (old 143 (by decide)) step143
def m144 : ℕ := eval% (walkMask s143 Full.row144).mask
def s144 : ResidueState := ⟨13920,7,6,m144⟩
theorem step144 : walkMask s143 Full.row144=s144 := by decide +kernel
theorem walk144 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 510601)=s144 :=
  chain_step (n:=506937) (span:=3664) (walk143 old extra) (old 144 (by decide)) step144
def m145 : ℕ := eval% (walkMask s144 Full.row145).mask
def s145 : ResidueState := ⟨14016,10,5,m145⟩
theorem step145 : walkMask s144 Full.row145=s145 := by decide +kernel
theorem walk145 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 513681)=s145 :=
  chain_step (n:=510601) (span:=3080) (walk144 old extra) (old 145 (by decide)) step145
def m146 : ℕ := eval% (walkMask s145 Full.row146).mask
def s146 : ResidueState := ⟨14112,1,9,m146⟩
theorem step146 : walkMask s145 Full.row146=s146 := by decide +kernel
theorem walk146 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 517179)=s146 :=
  chain_step (n:=513681) (span:=3498) (walk145 old extra) (old 146 (by decide)) step146
def m147 : ℕ := eval% (walkMask s146 Full.row147).mask
def s147 : ResidueState := ⟨14208,1,10,m147⟩
theorem step147 : walkMask s146 Full.row147=s147 := by decide +kernel
theorem walk147 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 520339)=s147 :=
  chain_step (n:=517179) (span:=3160) (walk146 old extra) (old 147 (by decide)) step147
def m148 : ℕ := eval% (walkMask s147 Full.row148).mask
def s148 : ResidueState := ⟨14304,2,5,m148⟩
theorem step148 : walkMask s147 Full.row148=s148 := by decide +kernel
theorem walk148 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 524103)=s148 :=
  chain_step (n:=520339) (span:=3764) (walk147 old extra) (old 148 (by decide)) step148
def m149 : ℕ := eval% (walkMask s148 Full.row149).mask
def s149 : ResidueState := ⟨14400,4,6,m149⟩
theorem step149 : walkMask s148 Full.row149=s149 := by decide +kernel
theorem walk149 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 528073)=s149 :=
  chain_step (n:=524103) (span:=3970) (walk148 old extra) (old 149 (by decide)) step149
def m150 : ℕ := eval% (walkMask s149 Full.row150).mask
def s150 : ResidueState := ⟨14496,9,8,m150⟩
theorem step150 : walkMask s149 Full.row150=s150 := by decide +kernel
theorem walk150 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 531417)=s150 :=
  chain_step (n:=528073) (span:=3344) (walk149 old extra) (old 150 (by decide)) step150
def m151 : ℕ := eval% (walkMask s150 Full.row151).mask
def s151 : ResidueState := ⟨14592,7,10,m151⟩
theorem step151 : walkMask s150 Full.row151=s151 := by decide +kernel
theorem walk151 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 534741)=s151 :=
  chain_step (n:=531417) (span:=3324) (walk150 old extra) (old 151 (by decide)) step151
def m152 : ℕ := eval% (walkMask s151 Full.row152).mask
def s152 : ResidueState := ⟨14688,5,6,m152⟩
theorem step152 : walkMask s151 Full.row152=s152 := by decide +kernel
theorem walk152 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 538629)=s152 :=
  chain_step (n:=534741) (span:=3888) (walk151 old extra) (old 152 (by decide)) step152
def m153 : ℕ := eval% (walkMask s152 Full.row153).mask
def s153 : ResidueState := ⟨14784,5,1,m153⟩
theorem step153 : walkMask s152 Full.row153=s153 := by decide +kernel
theorem walk153 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 542179)=s153 :=
  chain_step (n:=538629) (span:=3550) (walk152 old extra) (old 153 (by decide)) step153
def m154 : ℕ := eval% (walkMask s153 Full.row154).mask
def s154 : ResidueState := ⟨14880,4,3,m154⟩
theorem step154 : walkMask s153 Full.row154=s154 := by decide +kernel
theorem walk154 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 545899)=s154 :=
  chain_step (n:=542179) (span:=3720) (walk153 old extra) (old 154 (by decide)) step154
def m155 : ℕ := eval% (walkMask s154 Full.row155).mask
def s155 : ResidueState := ⟨14976,8,4,m155⟩
theorem step155 : walkMask s154 Full.row155=s155 := by decide +kernel
theorem walk155 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 549607)=s155 :=
  chain_step (n:=545899) (span:=3708) (walk154 old extra) (old 155 (by decide)) step155
def m156 : ℕ := eval% (walkMask s155 Full.row156).mask
def s156 : ResidueState := ⟨15072,1,3,m156⟩
theorem step156 : walkMask s155 Full.row156=s156 := by decide +kernel
theorem walk156 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 552871)=s156 :=
  chain_step (n:=549607) (span:=3264) (walk155 old extra) (old 156 (by decide)) step156
def m157 : ℕ := eval% (walkMask s156 Full.row157).mask
def s157 : ResidueState := ⟨15168,3,2,m157⟩
theorem step157 : walkMask s156 Full.row157=s157 := by decide +kernel
theorem walk157 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 556623)=s157 :=
  chain_step (n:=552871) (span:=3752) (walk156 old extra) (old 157 (by decide)) step157
def m158 : ℕ := eval% (walkMask s157 Full.row158).mask
def s158 : ResidueState := ⟨15264,9,10,m158⟩
theorem step158 : walkMask s157 Full.row158=s158 := by decide +kernel
theorem walk158 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 559971)=s158 :=
  chain_step (n:=556623) (span:=3348) (walk157 old extra) (old 158 (by decide)) step158
def m159 : ℕ := eval% (walkMask s158 Full.row159).mask
def s159 : ResidueState := ⟨15360,6,3,m159⟩
theorem step159 : walkMask s158 Full.row159=s159 := by decide +kernel
theorem walk159 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 563007)=s159 :=
  chain_step (n:=559971) (span:=3036) (walk158 old extra) (old 159 (by decide)) step159
def m160 : ℕ := eval% (walkMask s159 Full.row160).mask
def s160 : ResidueState := ⟨15456,2,6,m160⟩
theorem step160 : walkMask s159 Full.row160=s160 := by decide +kernel
theorem walk160 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 566833)=s160 :=
  chain_step (n:=563007) (span:=3826) (walk159 old extra) (old 160 (by decide)) step160
def m161 : ℕ := eval% (walkMask s160 Full.row161).mask
def s161 : ResidueState := ⟨15552,7,6,m161⟩
theorem step161 : walkMask s160 Full.row161=s161 := by decide +kernel
theorem walk161 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 570469)=s161 :=
  chain_step (n:=566833) (span:=3636) (walk160 old extra) (old 161 (by decide)) step161
def m162 : ℕ := eval% (walkMask s161 Full.row162).mask
def s162 : ResidueState := ⟨15648,1,5,m162⟩
theorem step162 : walkMask s161 Full.row162=s162 := by decide +kernel
theorem walk162 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 574011)=s162 :=
  chain_step (n:=570469) (span:=3542) (walk161 old extra) (old 162 (by decide)) step162
def m163 : ℕ := eval% (walkMask s162 Full.row163).mask
def s163 : ResidueState := ⟨15744,3,2,m163⟩
theorem step163 : walkMask s162 Full.row163=s163 := by decide +kernel
theorem walk163 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 577887)=s163 :=
  chain_step (n:=574011) (span:=3876) (walk162 old extra) (old 163 (by decide)) step163
def m164 : ℕ := eval% (walkMask s163 Full.row164).mask
def s164 : ResidueState := ⟨15840,5,3,m164⟩
theorem step164 : walkMask s163 Full.row164=s164 := by decide +kernel
theorem walk164 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 582003)=s164 :=
  chain_step (n:=577887) (span:=4116) (walk163 old extra) (old 164 (by decide)) step164
def m165 : ℕ := eval% (walkMask s164 Full.row165).mask
def s165 : ResidueState := ⟨15936,2,0,m165⟩
theorem step165 : walkMask s164 Full.row165=s165 := by decide +kernel
theorem walk165 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 585297)=s165 :=
  chain_step (n:=582003) (span:=3294) (walk164 old extra) (old 165 (by decide)) step165
def m166 : ℕ := eval% (walkMask s165 Full.row166).mask
def s166 : ResidueState := ⟨16032,9,8,m166⟩
theorem step166 : walkMask s165 Full.row166=s166 := by decide +kernel
theorem walk166 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 588849)=s166 :=
  chain_step (n:=585297) (span:=3552) (walk165 old extra) (old 166 (by decide)) step166
def m167 : ℕ := eval% (walkMask s166 Full.row167).mask
def s167 : ResidueState := ⟨16128,2,3,m167⟩
theorem step167 : walkMask s166 Full.row167=s167 := by decide +kernel
theorem walk167 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 592507)=s167 :=
  chain_step (n:=588849) (span:=3658) (walk166 old extra) (old 167 (by decide)) step167
def m168 : ℕ := eval% (walkMask s167 Full.row168).mask
def s168 : ResidueState := ⟨16224,2,3,m168⟩
theorem step168 : walkMask s167 Full.row168=s168 := by decide +kernel
theorem walk168 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 596479)=s168 :=
  chain_step (n:=592507) (span:=3972) (walk167 old extra) (old 168 (by decide)) step168
def m169 : ℕ := eval% (walkMask s168 Full.row169).mask
def s169 : ResidueState := ⟨16320,5,10,m169⟩
theorem step169 : walkMask s168 Full.row169=s169 := by decide +kernel
theorem walk169 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 599619)=s169 :=
  chain_step (n:=596479) (span:=3140) (walk168 old extra) (old 169 (by decide)) step169
def m170 : ℕ := eval% (walkMask s169 Full.row170).mask
def s170 : ResidueState := ⟨16416,1,9,m170⟩
theorem step170 : walkMask s169 Full.row170=s170 := by decide +kernel
theorem walk170 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 603559)=s170 :=
  chain_step (n:=599619) (span:=3940) (walk169 old extra) (old 170 (by decide)) step170
def m171 : ℕ := eval% (walkMask s170 Full.row171).mask
def s171 : ResidueState := ⟨16512,7,6,m171⟩
theorem step171 : walkMask s170 Full.row171=s171 := by decide +kernel
theorem walk171 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 607131)=s171 :=
  chain_step (n:=603559) (span:=3572) (walk170 old extra) (old 171 (by decide)) step171
def m172 : ℕ := eval% (walkMask s171 Full.row172).mask
def s172 : ResidueState := ⟨16608,9,1,m172⟩
theorem step172 : walkMask s171 Full.row172=s172 := by decide +kernel
theorem walk172 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 610723)=s172 :=
  chain_step (n:=607131) (span:=3592) (walk171 old extra) (old 172 (by decide)) step172
def m173 : ℕ := eval% (walkMask s172 Full.row173).mask
def s173 : ResidueState := ⟨16704,9,5,m173⟩
theorem step173 : walkMask s172 Full.row173=s173 := by decide +kernel
theorem walk173 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 613731)=s173 :=
  chain_step (n:=610723) (span:=3008) (walk172 old extra) (old 173 (by decide)) step173
def m174 : ℕ := eval% (walkMask s173 Full.row174).mask
def s174 : ResidueState := ⟨16800,0,10,m174⟩
theorem step174 : walkMask s173 Full.row174=s174 := by decide +kernel
theorem walk174 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 617161)=s174 :=
  chain_step (n:=613731) (span:=3430) (walk173 old extra) (old 174 (by decide)) step174
def m175 : ℕ := eval% (walkMask s174 Full.row175).mask
def s175 : ResidueState := ⟨16896,8,3,m175⟩
theorem step175 : walkMask s174 Full.row175=s175 := by decide +kernel
theorem walk175 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 621219)=s175 :=
  chain_step (n:=617161) (span:=4058) (walk174 old extra) (old 175 (by decide)) step175
def m176 : ℕ := eval% (walkMask s175 Full.row176).mask
def s176 : ResidueState := ⟨16992,2,0,m176⟩
theorem step176 : walkMask s175 Full.row176=s176 := by decide +kernel
theorem walk176 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 624519)=s176 :=
  chain_step (n:=621219) (span:=3300) (walk175 old extra) (old 176 (by decide)) step176
def m177 : ℕ := eval% (walkMask s176 Full.row177).mask
def s177 : ResidueState := ⟨17088,9,5,m177⟩
theorem step177 : walkMask s176 Full.row177=s177 := by decide +kernel
theorem walk177 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 628357)=s177 :=
  chain_step (n:=624519) (span:=3838) (walk176 old extra) (old 177 (by decide)) step177
def m178 : ℕ := eval% (walkMask s177 Full.row178).mask
def s178 : ResidueState := ⟨17184,7,8,m178⟩
theorem step178 : walkMask s177 Full.row178=s178 := by decide +kernel
theorem walk178 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 631789)=s178 :=
  chain_step (n:=628357) (span:=3432) (walk177 old extra) (old 178 (by decide)) step178
def m179 : ℕ := eval% (walkMask s178 Full.row179).mask
def s179 : ResidueState := ⟨17280,4,5,m179⟩
theorem step179 : walkMask s178 Full.row179=s179 := by decide +kernel
theorem walk179 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 635473)=s179 :=
  chain_step (n:=631789) (span:=3684) (walk178 old extra) (old 179 (by decide)) step179
def m180 : ℕ := eval% (walkMask s179 Full.row180).mask
def s180 : ResidueState := ⟨17376,6,10,m180⟩
theorem step180 : walkMask s179 Full.row180=s180 := by decide +kernel
theorem walk180 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 638611)=s180 :=
  chain_step (n:=635473) (span:=3138) (walk179 old extra) (old 180 (by decide)) step180
def m181 : ℕ := eval% (walkMask s180 Full.row181).mask
def s181 : ResidueState := ⟨17472,1,7,m181⟩
theorem step181 : walkMask s180 Full.row181=s181 := by decide +kernel
theorem walk181 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 642061)=s181 :=
  chain_step (n:=638611) (span:=3450) (walk180 old extra) (old 181 (by decide)) step181
def m182 : ℕ := eval% (walkMask s181 Full.row182).mask
def s182 : ResidueState := ⟨17568,0,7,m182⟩
theorem step182 : walkMask s181 Full.row182=s182 := by decide +kernel
theorem walk182 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 645481)=s182 :=
  chain_step (n:=642061) (span:=3420) (walk181 old extra) (old 182 (by decide)) step182
def m183 : ℕ := eval% (walkMask s182 Full.row183).mask
def s183 : ResidueState := ⟨17664,9,8,m183⟩
theorem step183 : walkMask s182 Full.row183=s183 := by decide +kernel
theorem walk183 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 648837)=s183 :=
  chain_step (n:=645481) (span:=3356) (walk182 old extra) (old 183 (by decide)) step183
def m184 : ℕ := eval% (walkMask s183 Full.row184).mask
def s184 : ResidueState := ⟨17760,0,9,m184⟩
theorem step184 : walkMask s183 Full.row184=s184 := by decide +kernel
theorem walk184 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 652309)=s184 :=
  chain_step (n:=648837) (span:=3472) (walk183 old extra) (old 184 (by decide)) step184
def m185 : ℕ := eval% (walkMask s184 Full.row185).mask
def s185 : ResidueState := ⟨17856,10,2,m185⟩
theorem step185 : walkMask s184 Full.row185=s185 := by decide +kernel
theorem walk185 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 655683)=s185 :=
  chain_step (n:=652309) (span:=3374) (walk184 old extra) (old 185 (by decide)) step185
def m186 : ℕ := eval% (walkMask s185 Full.row186).mask
def s186 : ResidueState := ⟨17952,7,1,m186⟩
theorem step186 : walkMask s185 Full.row186=s186 := by decide +kernel
theorem walk186 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 659289)=s186 :=
  chain_step (n:=655683) (span:=3606) (walk185 old extra) (old 186 (by decide)) step186
def m187 : ℕ := eval% (walkMask s186 Full.row187).mask
def s187 : ResidueState := ⟨18048,3,4,m187⟩
theorem step187 : walkMask s186 Full.row187=s187 := by decide +kernel
theorem walk187 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 662667)=s187 :=
  chain_step (n:=659289) (span:=3378) (walk186 old extra) (old 187 (by decide)) step187
def m188 : ℕ := eval% (walkMask s187 Full.row188).mask
def s188 : ResidueState := ⟨18144,4,9,m188⟩
theorem step188 : walkMask s187 Full.row188=s188 := by decide +kernel
theorem walk188 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 666171)=s188 :=
  chain_step (n:=662667) (span:=3504) (walk187 old extra) (old 188 (by decide)) step188
def m189 : ℕ := eval% (walkMask s188 Full.row189).mask
def s189 : ResidueState := ⟨18240,5,5,m189⟩
theorem step189 : walkMask s188 Full.row189=s189 := by decide +kernel
theorem walk189 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 669967)=s189 :=
  chain_step (n:=666171) (span:=3796) (walk188 old extra) (old 189 (by decide)) step189
def m190 : ℕ := eval% (walkMask s189 Full.row190).mask
def s190 : ResidueState := ⟨18336,1,3,m190⟩
theorem step190 : walkMask s189 Full.row190=s190 := by decide +kernel
theorem walk190 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 673003)=s190 :=
  chain_step (n:=669967) (span:=3036) (walk189 old extra) (old 190 (by decide)) step190
def m191 : ℕ := eval% (walkMask s190 Full.row191).mask
def s191 : ResidueState := ⟨18432,2,5,m191⟩
theorem step191 : walkMask s190 Full.row191=s191 := by decide +kernel
theorem walk191 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 676579)=s191 :=
  chain_step (n:=673003) (span:=3576) (walk190 old extra) (old 191 (by decide)) step191
def m192 : ℕ := eval% (walkMask s191 Full.row192).mask
def s192 : ResidueState := ⟨18528,0,1,m192⟩
theorem step192 : walkMask s191 Full.row192=s192 := by decide +kernel
theorem walk192 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 680499)=s192 :=
  chain_step (n:=676579) (span:=3920) (walk191 old extra) (old 192 (by decide)) step192
def m193 : ℕ := eval% (walkMask s192 Full.row193).mask
def s193 : ResidueState := ⟨18624,5,4,m193⟩
theorem step193 : walkMask s192 Full.row193=s193 := by decide +kernel
theorem walk193 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 683983)=s193 :=
  chain_step (n:=680499) (span:=3484) (walk192 old extra) (old 193 (by decide)) step193
def m194 : ℕ := eval% (walkMask s193 Full.row194).mask
def s194 : ResidueState := ⟨18720,3,4,m194⟩
theorem step194 : walkMask s193 Full.row194=s194 := by decide +kernel
theorem walk194 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 687133)=s194 :=
  chain_step (n:=683983) (span:=3150) (walk193 old extra) (old 194 (by decide)) step194
def m195 : ℕ := eval% (walkMask s194 Full.row195).mask
def s195 : ResidueState := ⟨18816,7,9,m195⟩
theorem step195 : walkMask s194 Full.row195=s195 := by decide +kernel
theorem walk195 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 690759)=s195 :=
  chain_step (n:=687133) (span:=3626) (walk194 old extra) (old 195 (by decide)) step195
def m196 : ℕ := eval% (walkMask s195 Full.row196).mask
def s196 : ResidueState := ⟨18856,10,7,m196⟩
theorem step196 : walkMask s195 Full.row196=s196 := by decide +kernel
theorem walk196 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 692419)=s196 :=
  chain_step (n:=690759) (span:=1660) (walk195 old extra) (old 196 (by decide)) step196
def m197 : ℕ := eval% (walkMask s196 Extra.r0).mask
def s197 : ResidueState := ⟨18952,6,10,m197⟩
theorem step197 : walkMask s196 Extra.r0=s197 := by decide +kernel
theorem walk197 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 695779)=s197 :=
  chain_step (n:=692419) (span:=3360) (walk196 old extra) (extra 0 (by decide)) step197
def m198 : ℕ := eval% (walkMask s197 Extra.r1).mask
def s198 : ResidueState := ⟨19048,10,4,m198⟩
theorem step198 : walkMask s197 Extra.r1=s198 := by decide +kernel
theorem walk198 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 700119)=s198 :=
  chain_step (n:=695779) (span:=4340) (walk197 old extra) (extra 1 (by decide)) step198
def m199 : ℕ := eval% (walkMask s198 Extra.r2).mask
def s199 : ResidueState := ⟨19144,3,2,m199⟩
theorem step199 : walkMask s198 Extra.r2=s199 := by decide +kernel
theorem walk199 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 703903)=s199 :=
  chain_step (n:=700119) (span:=3784) (walk198 old extra) (extra 2 (by decide)) step199
def m200 : ℕ := eval% (walkMask s199 Extra.r3).mask
def s200 : ResidueState := ⟨19240,6,4,m200⟩
theorem step200 : walkMask s199 Extra.r3=s200 := by decide +kernel
theorem walk200 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 707599)=s200 :=
  chain_step (n:=703903) (span:=3696) (walk199 old extra) (extra 3 (by decide)) step200
def m201 : ℕ := eval% (walkMask s200 Extra.r4).mask
def s201 : ResidueState := ⟨19336,6,3,m201⟩
theorem step201 : walkMask s200 Extra.r4=s201 := by decide +kernel
theorem walk201 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 710953)=s201 :=
  chain_step (n:=707599) (span:=3354) (walk200 old extra) (extra 4 (by decide)) step201
def m202 : ℕ := eval% (walkMask s201 Extra.r5).mask
def s202 : ResidueState := ⟨19432,5,10,m202⟩
theorem step202 : walkMask s201 Extra.r5=s202 := by decide +kernel
theorem walk202 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 714363)=s202 :=
  chain_step (n:=710953) (span:=3410) (walk201 old extra) (extra 5 (by decide)) step202
def m203 : ℕ := eval% (walkMask s202 Extra.r6).mask
def s203 : ResidueState := ⟨19528,0,3,m203⟩
theorem step203 : walkMask s202 Extra.r6=s203 := by decide +kernel
theorem walk203 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 717889)=s203 :=
  chain_step (n:=714363) (span:=3526) (walk202 old extra) (extra 6 (by decide)) step203
def m204 : ℕ := eval% (walkMask s203 Extra.r7).mask
def s204 : ResidueState := ⟨19624,4,7,m204⟩
theorem step204 : walkMask s203 Extra.r7=s204 := by decide +kernel
theorem walk204 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 721257)=s204 :=
  chain_step (n:=717889) (span:=3368) (walk203 old extra) (extra 7 (by decide)) step204
def m205 : ℕ := eval% (walkMask s204 Extra.r8).mask
def s205 : ResidueState := ⟨19720,3,8,m205⟩
theorem step205 : walkMask s204 Extra.r8=s205 := by decide +kernel
theorem walk205 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 725101)=s205 :=
  chain_step (n:=721257) (span:=3844) (walk204 old extra) (extra 8 (by decide)) step205
def m206 : ℕ := eval% (walkMask s205 Extra.r9).mask
def s206 : ResidueState := ⟨19816,5,2,m206⟩
theorem step206 : walkMask s205 Extra.r9=s206 := by decide +kernel
theorem walk206 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 728559)=s206 :=
  chain_step (n:=725101) (span:=3458) (walk205 old extra) (extra 9 (by decide)) step206
def m207 : ℕ := eval% (walkMask s206 Extra.r10).mask
def s207 : ResidueState := ⟨19912,3,7,m207⟩
theorem step207 : walkMask s206 Extra.r10=s207 := by decide +kernel
theorem walk207 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 732297)=s207 :=
  chain_step (n:=728559) (span:=3738) (walk206 old extra) (extra 10 (by decide)) step207
def m208 : ℕ := eval% (walkMask s207 Extra.r11).mask
def s208 : ResidueState := ⟨20008,3,1,m208⟩
theorem step208 : walkMask s207 Extra.r11=s208 := by decide +kernel
theorem walk208 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 735799)=s208 :=
  chain_step (n:=732297) (span:=3502) (walk207 old extra) (extra 11 (by decide)) step208
def m209 : ℕ := eval% (walkMask s208 Extra.r12).mask
def s209 : ResidueState := ⟨20104,1,3,m209⟩
theorem step209 : walkMask s208 Extra.r12=s209 := by decide +kernel
theorem walk209 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 739113)=s209 :=
  chain_step (n:=735799) (span:=3314) (walk208 old extra) (extra 12 (by decide)) step209
def m210 : ℕ := eval% (walkMask s209 Extra.r13).mask
def s210 : ResidueState := ⟨20200,7,8,m210⟩
theorem step210 : walkMask s209 Extra.r13=s210 := by decide +kernel
theorem walk210 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 742357)=s210 :=
  chain_step (n:=739113) (span:=3244) (walk209 old extra) (extra 13 (by decide)) step210
def m211 : ℕ := eval% (walkMask s210 Extra.r14).mask
def s211 : ResidueState := ⟨20296,9,1,m211⟩
theorem step211 : walkMask s210 Extra.r14=s211 := by decide +kernel
theorem walk211 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 745659)=s211 :=
  chain_step (n:=742357) (span:=3302) (walk210 old extra) (extra 14 (by decide)) step211
def m212 : ℕ := eval% (walkMask s211 Extra.r15).mask
def s212 : ResidueState := ⟨20392,5,4,m212⟩
theorem step212 : walkMask s211 Extra.r15=s212 := by decide +kernel
theorem walk212 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 748803)=s212 :=
  chain_step (n:=745659) (span:=3144) (walk211 old extra) (extra 15 (by decide)) step212
def m213 : ℕ := eval% (walkMask s212 Extra.r16).mask
def s213 : ResidueState := ⟨20488,0,6,m213⟩
theorem step213 : walkMask s212 Extra.r16=s213 := by decide +kernel
theorem walk213 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 752373)=s213 :=
  chain_step (n:=748803) (span:=3570) (walk212 old extra) (extra 16 (by decide)) step213
def m214 : ℕ := eval% (walkMask s213 Extra.r17).mask
def s214 : ResidueState := ⟨20584,9,7,m214⟩
theorem step214 : walkMask s213 Extra.r17=s214 := by decide +kernel
theorem walk214 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 755913)=s214 :=
  chain_step (n:=752373) (span:=3540) (walk213 old extra) (extra 17 (by decide)) step214
def m215 : ℕ := eval% (walkMask s214 Extra.r18).mask
def s215 : ResidueState := ⟨20680,3,0,m215⟩
theorem step215 : walkMask s214 Extra.r18=s215 := by decide +kernel
theorem walk215 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 759343)=s215 :=
  chain_step (n:=755913) (span:=3430) (walk214 old extra) (extra 18 (by decide)) step215
def m216 : ℕ := eval% (walkMask s215 Extra.r19).mask
def s216 : ResidueState := ⟨20776,0,6,m216⟩
theorem step216 : walkMask s215 Extra.r19=s216 := by decide +kernel
theorem walk216 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 763827)=s216 :=
  chain_step (n:=759343) (span:=4484) (walk215 old extra) (extra 19 (by decide)) step216
def m217 : ℕ := eval% (walkMask s216 Extra.r20).mask
def s217 : ResidueState := ⟨20872,7,1,m217⟩
theorem step217 : walkMask s216 Extra.r20=s217 := by decide +kernel
theorem walk217 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 767479)=s217 :=
  chain_step (n:=763827) (span:=3652) (walk216 old extra) (extra 20 (by decide)) step217
def m218 : ℕ := eval% (walkMask s217 Extra.r21).mask
def s218 : ResidueState := ⟨20968,6,6,m218⟩
theorem step218 : walkMask s217 Extra.r21=s218 := by decide +kernel
theorem walk218 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 770469)=s218 :=
  chain_step (n:=767479) (span:=2990) (walk217 old extra) (extra 21 (by decide)) step218
def m219 : ℕ := eval% (walkMask s218 Extra.r22).mask
def s219 : ResidueState := ⟨21064,4,7,m219⟩
theorem step219 : walkMask s218 Extra.r22=s219 := by decide +kernel
theorem walk219 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 773983)=s219 :=
  chain_step (n:=770469) (span:=3514) (walk218 old extra) (extra 22 (by decide)) step219
def m220 : ℕ := eval% (walkMask s219 Extra.r23).mask
def s220 : ResidueState := ⟨21160,7,0,m220⟩
theorem step220 : walkMask s219 Extra.r23=s220 := by decide +kernel
theorem walk220 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 777331)=s220 :=
  chain_step (n:=773983) (span:=3348) (walk219 old extra) (extra 23 (by decide)) step220
def m221 : ℕ := eval% (walkMask s220 Extra.r24).mask
def s221 : ResidueState := ⟨21256,3,7,m221⟩
theorem step221 : walkMask s220 Extra.r24=s221 := by decide +kernel
theorem walk221 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 780793)=s221 :=
  chain_step (n:=777331) (span:=3462) (walk220 old extra) (extra 24 (by decide)) step221
def m222 : ℕ := eval% (walkMask s221 Extra.r25).mask
def s222 : ResidueState := ⟨21352,5,4,m222⟩
theorem step222 : walkMask s221 Extra.r25=s222 := by decide +kernel
theorem walk222 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 784159)=s222 :=
  chain_step (n:=780793) (span:=3366) (walk221 old extra) (extra 25 (by decide)) step222
def m223 : ℕ := eval% (walkMask s222 Extra.r26).mask
def s223 : ResidueState := ⟨21448,0,8,m223⟩
theorem step223 : walkMask s222 Extra.r26=s223 := by decide +kernel
theorem walk223 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 787257)=s223 :=
  chain_step (n:=784159) (span:=3098) (walk222 old extra) (extra 26 (by decide)) step223
def m224 : ℕ := eval% (walkMask s223 Extra.r27).mask
def s224 : ResidueState := ⟨21544,9,10,m224⟩
theorem step224 : walkMask s223 Extra.r27=s224 := by decide +kernel
theorem walk224 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 790539)=s224 :=
  chain_step (n:=787257) (span:=3282) (walk223 old extra) (extra 27 (by decide)) step224
def m225 : ℕ := eval% (walkMask s224 Extra.r28).mask
def s225 : ResidueState := ⟨21640,9,0,m225⟩
theorem step225 : walkMask s224 Extra.r28=s225 := by decide +kernel
theorem walk225 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 793843)=s225 :=
  chain_step (n:=790539) (span:=3304) (walk224 old extra) (extra 28 (by decide)) step225
def m226 : ℕ := eval% (walkMask s225 Extra.r29).mask
def s226 : ResidueState := ⟨21736,10,10,m226⟩
theorem step226 : walkMask s225 Extra.r29=s226 := by decide +kernel
theorem walk226 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 797461)=s226 :=
  chain_step (n:=793843) (span:=3618) (walk225 old extra) (extra 29 (by decide)) step226
def m227 : ℕ := eval% (walkMask s226 Extra.r30).mask
def s227 : ResidueState := ⟨21832,6,10,m227⟩
theorem step227 : walkMask s226 Extra.r30=s227 := by decide +kernel
theorem walk227 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 800811)=s227 :=
  chain_step (n:=797461) (span:=3350) (walk226 old extra) (extra 30 (by decide)) step227
def m228 : ℕ := eval% (walkMask s227 Extra.r31).mask
def s228 : ResidueState := ⟨21928,3,1,m228⟩
theorem step228 : walkMask s227 Extra.r31=s228 := by decide +kernel
theorem walk228 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 804501)=s228 :=
  chain_step (n:=800811) (span:=3690) (walk227 old extra) (extra 31 (by decide)) step228
def m229 : ℕ := eval% (walkMask s228 Extra.r32).mask
def s229 : ResidueState := ⟨22024,4,8,m229⟩
theorem step229 : walkMask s228 Extra.r32=s229 := by decide +kernel
theorem walk229 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 808471)=s229 :=
  chain_step (n:=804501) (span:=3970) (walk228 old extra) (extra 32 (by decide)) step229
def m230 : ℕ := eval% (walkMask s229 Extra.r33).mask
def s230 : ResidueState := ⟨22120,9,0,m230⟩
theorem step230 : walkMask s229 Extra.r33=s230 := by decide +kernel
theorem walk230 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 811963)=s230 :=
  chain_step (n:=808471) (span:=3492) (walk229 old extra) (extra 33 (by decide)) step230
def m231 : ℕ := eval% (walkMask s230 Extra.r34).mask
def s231 : ResidueState := ⟨22216,7,8,m231⟩
theorem step231 : walkMask s230 Extra.r34=s231 := by decide +kernel
theorem walk231 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 816031)=s231 :=
  chain_step (n:=811963) (span:=4068) (walk230 old extra) (extra 34 (by decide)) step231
def m232 : ℕ := eval% (walkMask s231 Extra.r35).mask
def s232 : ResidueState := ⟨22312,0,3,m232⟩
theorem step232 : walkMask s231 Extra.r35=s232 := by decide +kernel
theorem walk232 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 819597)=s232 :=
  chain_step (n:=816031) (span:=3566) (walk231 old extra) (extra 35 (by decide)) step232
def m233 : ℕ := eval% (walkMask s232 Extra.r36).mask
def s233 : ResidueState := ⟨22408,7,8,m233⟩
theorem step233 : walkMask s232 Extra.r36=s233 := by decide +kernel
theorem walk233 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 823059)=s233 :=
  chain_step (n:=819597) (span:=3462) (walk232 old extra) (extra 36 (by decide)) step233
def m234 : ℕ := eval% (walkMask s233 Extra.r37).mask
def s234 : ResidueState := ⟨22504,5,10,m234⟩
theorem step234 : walkMask s233 Extra.r37=s234 := by decide +kernel
theorem walk234 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 826951)=s234 :=
  chain_step (n:=823059) (span:=3892) (walk233 old extra) (extra 37 (by decide)) step234
def m235 : ℕ := eval% (walkMask s234 Extra.r38).mask
def s235 : ResidueState := ⟨22600,0,3,m235⟩
theorem step235 : walkMask s234 Extra.r38=s235 := by decide +kernel
theorem walk235 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 830271)=s235 :=
  chain_step (n:=826951) (span:=3320) (walk234 old extra) (extra 38 (by decide)) step235
def m236 : ℕ := eval% (walkMask s235 Extra.r39).mask
def s236 : ResidueState := ⟨22696,5,7,m236⟩
theorem step236 : walkMask s235 Extra.r39=s236 := by decide +kernel
theorem walk236 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 833551)=s236 :=
  chain_step (n:=830271) (span:=3280) (walk235 old extra) (extra 39 (by decide)) step236
def m237 : ℕ := eval% (walkMask s236 Extra.r40).mask
def s237 : ResidueState := ⟨22792,9,2,m237⟩
theorem step237 : walkMask s236 Extra.r40=s237 := by decide +kernel
theorem walk237 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 837031)=s237 :=
  chain_step (n:=833551) (span:=3480) (walk236 old extra) (extra 40 (by decide)) step237
def m238 : ℕ := eval% (walkMask s237 Extra.r41).mask
def s238 : ResidueState := ⟨22888,10,3,m238⟩
theorem step238 : walkMask s237 Extra.r41=s238 := by decide +kernel
theorem walk238 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 840691)=s238 :=
  chain_step (n:=837031) (span:=3660) (walk237 old extra) (extra 41 (by decide)) step238
def m239 : ℕ := eval% (walkMask s238 Extra.r42).mask
def s239 : ResidueState := ⟨22984,2,3,m239⟩
theorem step239 : walkMask s238 Extra.r42=s239 := by decide +kernel
theorem walk239 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 844417)=s239 :=
  chain_step (n:=840691) (span:=3726) (walk238 old extra) (extra 42 (by decide)) step239
def m240 : ℕ := eval% (walkMask s239 Extra.r43).mask
def s240 : ResidueState := ⟨23080,10,0,m240⟩
theorem step240 : walkMask s239 Extra.r43=s240 := by decide +kernel
theorem walk240 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 848241)=s240 :=
  chain_step (n:=844417) (span:=3824) (walk239 old extra) (extra 43 (by decide)) step240
def m241 : ℕ := eval% (walkMask s240 Extra.r44).mask
def s241 : ResidueState := ⟨23176,8,4,m241⟩
theorem step241 : walkMask s240 Extra.r44=s241 := by decide +kernel
theorem walk241 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 851961)=s241 :=
  chain_step (n:=848241) (span:=3720) (walk240 old extra) (extra 44 (by decide)) step241
def m242 : ℕ := eval% (walkMask s241 Extra.r45).mask
def s242 : ResidueState := ⟨23272,8,3,m242⟩
theorem step242 : walkMask s241 Extra.r45=s242 := by decide +kernel
theorem walk242 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 855093)=s242 :=
  chain_step (n:=851961) (span:=3132) (walk241 old extra) (extra 45 (by decide)) step242
def m243 : ℕ := eval% (walkMask s242 Extra.r46).mask
def s243 : ResidueState := ⟨23368,10,0,m243⟩
theorem step243 : walkMask s242 Extra.r46=s243 := by decide +kernel
theorem walk243 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 859041)=s243 :=
  chain_step (n:=855093) (span:=3948) (walk242 old extra) (extra 46 (by decide)) step243
def m244 : ℕ := eval% (walkMask s243 Extra.r47).mask
def s244 : ResidueState := ⟨23464,7,10,m244⟩
theorem step244 : walkMask s243 Extra.r47=s244 := by decide +kernel
theorem walk244 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 862329)=s244 :=
  chain_step (n:=859041) (span:=3288) (walk243 old extra) (extra 47 (by decide)) step244
def m245 : ℕ := eval% (walkMask s244 Extra.r48).mask
def s245 : ResidueState := ⟨23560,3,10,m245⟩
theorem step245 : walkMask s244 Extra.r48=s245 := by decide +kernel
theorem walk245 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 866173)=s245 :=
  chain_step (n:=862329) (span:=3844) (walk244 old extra) (extra 48 (by decide)) step245
def m246 : ℕ := eval% (walkMask s245 Extra.r49).mask
def s246 : ResidueState := ⟨23656,3,1,m246⟩
theorem step246 : walkMask s245 Extra.r49=s246 := by decide +kernel
theorem walk246 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 869521)=s246 :=
  chain_step (n:=866173) (span:=3348) (walk245 old extra) (extra 49 (by decide)) step246
def m247 : ℕ := eval% (walkMask s246 Extra.r50).mask
def s247 : ResidueState := ⟨23752,0,4,m247⟩
theorem step247 : walkMask s246 Extra.r50=s247 := by decide +kernel
theorem walk247 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 873381)=s247 :=
  chain_step (n:=869521) (span:=3860) (walk246 old extra) (extra 50 (by decide)) step247
def m248 : ℕ := eval% (walkMask s247 Extra.r51).mask
def s248 : ResidueState := ⟨23848,7,9,m248⟩
theorem step248 : walkMask s247 Extra.r51=s248 := by decide +kernel
theorem walk248 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 876777)=s248 :=
  chain_step (n:=873381) (span:=3396) (walk247 old extra) (extra 51 (by decide)) step248
def m249 : ℕ := eval% (walkMask s248 Extra.r52).mask
def s249 : ResidueState := ⟨23944,5,1,m249⟩
theorem step249 : walkMask s248 Extra.r52=s249 := by decide +kernel
theorem walk249 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 880563)=s249 :=
  chain_step (n:=876777) (span:=3786) (walk248 old extra) (extra 52 (by decide)) step249
def m250 : ℕ := eval% (walkMask s249 Extra.r53).mask
def s250 : ResidueState := ⟨24040,3,5,m250⟩
theorem step250 : walkMask s249 Extra.r53=s250 := by decide +kernel
theorem walk250 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 883597)=s250 :=
  chain_step (n:=880563) (span:=3034) (walk249 old extra) (extra 53 (by decide)) step250
def m251 : ℕ := eval% (walkMask s250 Extra.r54).mask
def s251 : ResidueState := ⟨24136,7,6,m251⟩
theorem step251 : walkMask s250 Extra.r54=s251 := by decide +kernel
theorem walk251 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 887137)=s251 :=
  chain_step (n:=883597) (span:=3540) (walk250 old extra) (extra 54 (by decide)) step251
def m252 : ℕ := eval% (walkMask s251 Extra.r55).mask
def s252 : ResidueState := ⟨24232,2,1,m252⟩
theorem step252 : walkMask s251 Extra.r55=s252 := by decide +kernel
theorem walk252 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 890917)=s252 :=
  chain_step (n:=887137) (span:=3780) (walk251 old extra) (extra 55 (by decide)) step252
def m253 : ℕ := eval% (walkMask s252 Extra.r56).mask
def s253 : ResidueState := ⟨24328,0,0,m253⟩
theorem step253 : walkMask s252 Extra.r56=s253 := by decide +kernel
theorem walk253 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 894507)=s253 :=
  chain_step (n:=890917) (span:=3590) (walk252 old extra) (extra 56 (by decide)) step253
def m254 : ℕ := eval% (walkMask s253 Extra.r57).mask
def s254 : ResidueState := ⟨24424,3,4,m254⟩
theorem step254 : walkMask s253 Extra.r57=s254 := by decide +kernel
theorem walk254 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 897909)=s254 :=
  chain_step (n:=894507) (span:=3402) (walk253 old extra) (extra 57 (by decide)) step254
def m255 : ℕ := eval% (walkMask s254 Extra.r58).mask
def s255 : ResidueState := ⟨24520,10,0,m255⟩
theorem step255 : walkMask s254 Extra.r58=s255 := by decide +kernel
theorem walk255 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 901653)=s255 :=
  chain_step (n:=897909) (span:=3744) (walk254 old extra) (extra 58 (by decide)) step255
def m256 : ℕ := eval% (walkMask s255 Extra.r59).mask
def s256 : ResidueState := ⟨24616,4,6,m256⟩
theorem step256 : walkMask s255 Extra.r59=s256 := by decide +kernel
theorem walk256 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 905217)=s256 :=
  chain_step (n:=901653) (span:=3564) (walk255 old extra) (extra 59 (by decide)) step256
def m257 : ℕ := eval% (walkMask s256 Extra.r60).mask
def s257 : ResidueState := ⟨24712,10,10,m257⟩
theorem step257 : walkMask s256 Extra.r60=s257 := by decide +kernel
theorem walk257 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 908517)=s257 :=
  chain_step (n:=905217) (span:=3300) (walk256 old extra) (extra 60 (by decide)) step257
def m258 : ℕ := eval% (walkMask s257 Extra.r61).mask
def s258 : ResidueState := ⟨24808,3,3,m258⟩
theorem step258 : walkMask s257 Extra.r61=s258 := by decide +kernel
theorem walk258 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 912169)=s258 :=
  chain_step (n:=908517) (span:=3652) (walk257 old extra) (extra 61 (by decide)) step258
def m259 : ℕ := eval% (walkMask s258 Extra.r62).mask
def s259 : ResidueState := ⟨24904,7,4,m259⟩
theorem step259 : walkMask s258 Extra.r62=s259 := by decide +kernel
theorem walk259 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 915411)=s259 :=
  chain_step (n:=912169) (span:=3242) (walk258 old extra) (extra 62 (by decide)) step259
def m260 : ℕ := eval% (walkMask s259 Extra.r63).mask
def s260 : ResidueState := ⟨25000,4,5,m260⟩
theorem step260 : walkMask s259 Extra.r63=s260 := by decide +kernel
theorem walk260 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 918561)=s260 :=
  chain_step (n:=915411) (span:=3150) (walk259 old extra) (extra 63 (by decide)) step260
def m261 : ℕ := eval% (walkMask s260 Extra.r64).mask
def s261 : ResidueState := ⟨25096,8,1,m261⟩
theorem step261 : walkMask s260 Extra.r64=s261 := by decide +kernel
theorem walk261 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 921901)=s261 :=
  chain_step (n:=918561) (span:=3340) (walk260 old extra) (extra 64 (by decide)) step261
def m262 : ℕ := eval% (walkMask s261 Extra.r65).mask
def s262 : ResidueState := ⟨25192,2,8,m262⟩
theorem step262 : walkMask s261 Extra.r65=s262 := by decide +kernel
theorem walk262 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 925761)=s262 :=
  chain_step (n:=921901) (span:=3860) (walk261 old extra) (extra 65 (by decide)) step262
def m263 : ℕ := eval% (walkMask s262 Extra.r66).mask
def s263 : ResidueState := ⟨25288,8,3,m263⟩
theorem step263 : walkMask s262 Extra.r66=s263 := by decide +kernel
theorem walk263 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 929293)=s263 :=
  chain_step (n:=925761) (span:=3532) (walk262 old extra) (extra 66 (by decide)) step263
def m264 : ℕ := eval% (walkMask s263 Extra.r67).mask
def s264 : ResidueState := ⟨25384,4,5,m264⟩
theorem step264 : walkMask s263 Extra.r67=s264 := by decide +kernel
theorem walk264 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 933427)=s264 :=
  chain_step (n:=929293) (span:=4134) (walk263 old extra) (extra 67 (by decide)) step264
def m265 : ℕ := eval% (walkMask s264 Extra.r68).mask
def s265 : ResidueState := ⟨25480,10,4,m265⟩
theorem step265 : walkMask s264 Extra.r68=s265 := by decide +kernel
theorem walk265 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 936811)=s265 :=
  chain_step (n:=933427) (span:=3384) (walk264 old extra) (extra 68 (by decide)) step265
def m266 : ℕ := eval% (walkMask s265 Extra.r69).mask
def s266 : ResidueState := ⟨25576,5,1,m266⟩
theorem step266 : walkMask s265 Extra.r69=s266 := by decide +kernel
theorem walk266 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 940119)=s266 :=
  chain_step (n:=936811) (span:=3308) (walk265 old extra) (extra 69 (by decide)) step266
def m267 : ℕ := eval% (walkMask s266 Extra.r70).mask
def s267 : ResidueState := ⟨25672,5,4,m267⟩
theorem step267 : walkMask s266 Extra.r70=s267 := by decide +kernel
theorem walk267 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 943681)=s267 :=
  chain_step (n:=940119) (span:=3562) (walk266 old extra) (extra 70 (by decide)) step267
def m268 : ℕ := eval% (walkMask s267 Extra.r71).mask
def s268 : ResidueState := ⟨25768,8,5,m268⟩
theorem step268 : walkMask s267 Extra.r71=s268 := by decide +kernel
theorem walk268 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 947493)=s268 :=
  chain_step (n:=943681) (span:=3812) (walk267 old extra) (extra 71 (by decide)) step268
def m269 : ℕ := eval% (walkMask s268 Extra.r72).mask
def s269 : ResidueState := ⟨25864,0,6,m269⟩
theorem step269 : walkMask s268 Extra.r72=s269 := by decide +kernel
theorem walk269 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 950887)=s269 :=
  chain_step (n:=947493) (span:=3394) (walk268 old extra) (extra 72 (by decide)) step269
def m270 : ℕ := eval% (walkMask s269 Extra.r73).mask
def s270 : ResidueState := ⟨25960,1,1,m270⟩
theorem step270 : walkMask s269 Extra.r73=s270 := by decide +kernel
theorem walk270 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 955087)=s270 :=
  chain_step (n:=950887) (span:=4200) (walk269 old extra) (extra 73 (by decide)) step270
def m271 : ℕ := eval% (walkMask s270 Extra.r74).mask
def s271 : ResidueState := ⟨26056,3,7,m271⟩
theorem step271 : walkMask s270 Extra.r74=s271 := by decide +kernel
theorem walk271 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 958321)=s271 :=
  chain_step (n:=955087) (span:=3234) (walk270 old extra) (extra 74 (by decide)) step271
def m272 : ℕ := eval% (walkMask s271 Extra.r75).mask
def s272 : ResidueState := ⟨26152,7,5,m272⟩
theorem step272 : walkMask s271 Extra.r75=s272 := by decide +kernel
theorem walk272 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 961743)=s272 :=
  chain_step (n:=958321) (span:=3422) (walk271 old extra) (extra 75 (by decide)) step272
def m273 : ℕ := eval% (walkMask s272 Extra.r76).mask
def s273 : ResidueState := ⟨26248,9,2,m273⟩
theorem step273 : walkMask s272 Extra.r76=s273 := by decide +kernel
theorem walk273 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 965269)=s273 :=
  chain_step (n:=961743) (span:=3526) (walk272 old extra) (extra 76 (by decide)) step273
def m274 : ℕ := eval% (walkMask s273 Extra.r77).mask
def s274 : ResidueState := ⟨26344,2,5,m274⟩
theorem step274 : walkMask s273 Extra.r77=s274 := by decide +kernel
theorem walk274 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 969493)=s274 :=
  chain_step (n:=965269) (span:=4224) (walk273 old extra) (extra 77 (by decide)) step274
def m275 : ℕ := eval% (walkMask s274 Extra.r78).mask
def s275 : ResidueState := ⟨26440,5,8,m275⟩
theorem step275 : walkMask s274 Extra.r78=s275 := by decide +kernel
theorem walk275 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 973023)=s275 :=
  chain_step (n:=969493) (span:=3530) (walk274 old extra) (extra 78 (by decide)) step275
def m276 : ℕ := eval% (walkMask s275 Extra.r79).mask
def s276 : ResidueState := ⟨26536,7,8,m276⟩
theorem step276 : walkMask s275 Extra.r79=s276 := by decide +kernel
theorem walk276 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 976357)=s276 :=
  chain_step (n:=973023) (span:=3334) (walk275 old extra) (extra 79 (by decide)) step276
def m277 : ℕ := eval% (walkMask s276 Extra.r80).mask
def s277 : ResidueState := ⟨26632,6,0,m277⟩
theorem step277 : walkMask s276 Extra.r80=s277 := by decide +kernel
theorem walk277 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 979741)=s277 :=
  chain_step (n:=976357) (span:=3384) (walk276 old extra) (extra 80 (by decide)) step277
def m278 : ℕ := eval% (walkMask s277 Extra.r81).mask
def s278 : ResidueState := ⟨26728,0,1,m278⟩
theorem step278 : walkMask s277 Extra.r81=s278 := by decide +kernel
theorem walk278 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 983301)=s278 :=
  chain_step (n:=979741) (span:=3560) (walk277 old extra) (extra 81 (by decide)) step278
def m279 : ℕ := eval% (walkMask s278 Extra.r82).mask
def s279 : ResidueState := ⟨26824,10,1,m279⟩
theorem step279 : walkMask s278 Extra.r82=s279 := by decide +kernel
theorem walk279 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 986797)=s279 :=
  chain_step (n:=983301) (span:=3496) (walk278 old extra) (extra 82 (by decide)) step279
def m280 : ℕ := eval% (walkMask s279 Extra.r83).mask
def s280 : ResidueState := ⟨26920,9,4,m280⟩
theorem step280 : walkMask s279 Extra.r83=s280 := by decide +kernel
theorem walk280 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 990679)=s280 :=
  chain_step (n:=986797) (span:=3882) (walk279 old extra) (extra 83 (by decide)) step280
def m281 : ℕ := eval% (walkMask s280 Extra.r84).mask
def s281 : ResidueState := ⟨27016,7,0,m281⟩
theorem step281 : walkMask s280 Extra.r84=s281 := by decide +kernel
theorem walk281 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 994099)=s281 :=
  chain_step (n:=990679) (span:=3420) (walk280 old extra) (extra 84 (by decide)) step281
def m282 : ℕ := eval% (walkMask s281 Extra.r85).mask
def s282 : ResidueState := ⟨27112,7,7,m282⟩
theorem step282 : walkMask s281 Extra.r85=s282 := by decide +kernel
theorem walk282 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 997543)=s282 :=
  chain_step (n:=994099) (span:=3444) (walk281 old extra) (extra 85 (by decide)) step282
def m283 : ℕ := eval% (walkMask s282 Extra.r86).mask
def s283 : ResidueState := ⟨27208,0,9,m283⟩
theorem step283 : walkMask s282 Extra.r86=s283 := by decide +kernel
theorem walk283 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1001287)=s283 :=
  chain_step (n:=997543) (span:=3744) (walk282 old extra) (extra 86 (by decide)) step283
def m284 : ℕ := eval% (walkMask s283 Extra.r87).mask
def s284 : ResidueState := ⟨27304,0,5,m284⟩
theorem step284 : walkMask s283 Extra.r87=s284 := by decide +kernel
theorem walk284 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1004823)=s284 :=
  chain_step (n:=1001287) (span:=3536) (walk283 old extra) (extra 87 (by decide)) step284
def m285 : ℕ := eval% (walkMask s284 Extra.r88).mask
def s285 : ResidueState := ⟨27400,9,0,m285⟩
theorem step285 : walkMask s284 Extra.r88=s285 := by decide +kernel
theorem walk285 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1008273)=s285 :=
  chain_step (n:=1004823) (span:=3450) (walk284 old extra) (extra 88 (by decide)) step285
def m286 : ℕ := eval% (walkMask s285 Extra.r89).mask
def s286 : ResidueState := ⟨27496,7,8,m286⟩
theorem step286 : walkMask s285 Extra.r89=s286 := by decide +kernel
theorem walk286 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1012003)=s286 :=
  chain_step (n:=1008273) (span:=3730) (walk285 old extra) (extra 89 (by decide)) step286
def m287 : ℕ := eval% (walkMask s286 Extra.r90).mask
def s287 : ResidueState := ⟨27592,10,6,m287⟩
theorem step287 : walkMask s286 Extra.r90=s287 := by decide +kernel
theorem walk287 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1015743)=s287 :=
  chain_step (n:=1012003) (span:=3740) (walk286 old extra) (extra 90 (by decide)) step287
def m288 : ℕ := eval% (walkMask s287 Extra.r91).mask
def s288 : ResidueState := ⟨27688,0,3,m288⟩
theorem step288 : walkMask s287 Extra.r91=s288 := by decide +kernel
theorem walk288 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1019101)=s288 :=
  chain_step (n:=1015743) (span:=3358) (walk287 old extra) (extra 91 (by decide)) step288
def m289 : ℕ := eval% (walkMask s288 Extra.r92).mask
def s289 : ResidueState := ⟨27784,3,10,m289⟩
theorem step289 : walkMask s288 Extra.r92=s289 := by decide +kernel
theorem walk289 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1022373)=s289 :=
  chain_step (n:=1019101) (span:=3272) (walk288 old extra) (extra 92 (by decide)) step289
def m290 : ℕ := eval% (walkMask s289 Extra.r93).mask
def s290 : ResidueState := ⟨27880,7,7,m290⟩
theorem step290 : walkMask s289 Extra.r93=s290 := by decide +kernel
theorem walk290 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1025613)=s290 :=
  chain_step (n:=1022373) (span:=3240) (walk289 old extra) (extra 93 (by decide)) step290
def m291 : ℕ := eval% (walkMask s290 Extra.r94).mask
def s291 : ResidueState := ⟨27976,7,4,m291⟩
theorem step291 : walkMask s290 Extra.r94=s291 := by decide +kernel
theorem walk291 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1029151)=s291 :=
  chain_step (n:=1025613) (span:=3538) (walk290 old extra) (extra 94 (by decide)) step291
def m292 : ℕ := eval% (walkMask s291 Extra.r95).mask
def s292 : ResidueState := ⟨28072,2,7,m292⟩
theorem step292 : walkMask s291 Extra.r95=s292 := by decide +kernel
theorem walk292 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1033137)=s292 :=
  chain_step (n:=1029151) (span:=3986) (walk291 old extra) (extra 95 (by decide)) step292
def m293 : ℕ := eval% (walkMask s292 Extra.r96).mask
def s293 : ResidueState := ⟨28168,3,4,m293⟩
theorem step293 : walkMask s292 Extra.r96=s293 := by decide +kernel
theorem walk293 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1037077)=s293 :=
  chain_step (n:=1033137) (span:=3940) (walk292 old extra) (extra 96 (by decide)) step293
def m294 : ℕ := eval% (walkMask s293 Extra.r97).mask
def s294 : ResidueState := ⟨28264,7,3,m294⟩
theorem step294 : walkMask s293 Extra.r97=s294 := by decide +kernel
theorem walk294 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1040353)=s294 :=
  chain_step (n:=1037077) (span:=3276) (walk293 old extra) (extra 97 (by decide)) step294
def m295 : ℕ := eval% (walkMask s294 Extra.r98).mask
def s295 : ResidueState := ⟨28360,9,6,m295⟩
theorem step295 : walkMask s294 Extra.r98=s295 := by decide +kernel
theorem walk295 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1043953)=s295 :=
  chain_step (n:=1040353) (span:=3600) (walk294 old extra) (extra 98 (by decide)) step295
def m296 : ℕ := eval% (walkMask s295 Extra.r99).mask
def s296 : ResidueState := ⟨28456,10,7,m296⟩
theorem step296 : walkMask s295 Extra.r99=s296 := by decide +kernel
theorem walk296 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1047237)=s296 :=
  chain_step (n:=1043953) (span:=3284) (walk295 old extra) (extra 99 (by decide)) step296
def m297 : ℕ := eval% (walkMask s296 Extra.r100).mask
def s297 : ResidueState := ⟨28552,4,6,m297⟩
theorem step297 : walkMask s296 Extra.r100=s297 := by decide +kernel
theorem walk297 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1050883)=s297 :=
  chain_step (n:=1047237) (span:=3646) (walk296 old extra) (extra 100 (by decide)) step297
def m298 : ℕ := eval% (walkMask s297 Extra.r101).mask
def s298 : ResidueState := ⟨28648,9,4,m298⟩
theorem step298 : walkMask s297 Extra.r101=s298 := by decide +kernel
theorem walk298 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1054573)=s298 :=
  chain_step (n:=1050883) (span:=3690) (walk297 old extra) (extra 101 (by decide)) step298
def m299 : ℕ := eval% (walkMask s298 Extra.r102).mask
def s299 : ResidueState := ⟨28744,10,2,m299⟩
theorem step299 : walkMask s298 Extra.r102=s299 := by decide +kernel
theorem walk299 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1058329)=s299 :=
  chain_step (n:=1054573) (span:=3756) (walk298 old extra) (extra 102 (by decide)) step299
def m300 : ℕ := eval% (walkMask s299 Extra.r103).mask
def s300 : ResidueState := ⟨28840,0,10,m300⟩
theorem step300 : walkMask s299 Extra.r103=s300 := by decide +kernel
theorem walk300 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1061379)=s300 :=
  chain_step (n:=1058329) (span:=3050) (walk299 old extra) (extra 103 (by decide)) step300
def m301 : ℕ := eval% (walkMask s300 Extra.r104).mask
def s301 : ResidueState := ⟨28936,10,5,m301⟩
theorem step301 : walkMask s300 Extra.r104=s301 := by decide +kernel
theorem walk301 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1064421)=s301 :=
  chain_step (n:=1061379) (span:=3042) (walk300 old extra) (extra 104 (by decide)) step301
def m302 : ℕ := eval% (walkMask s301 Extra.r105).mask
def s302 : ResidueState := ⟨29032,0,9,m302⟩
theorem step302 : walkMask s301 Extra.r105=s302 := by decide +kernel
theorem walk302 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1068151)=s302 :=
  chain_step (n:=1064421) (span:=3730) (walk301 old extra) (extra 105 (by decide)) step302
def m303 : ℕ := eval% (walkMask s302 Extra.r106).mask
def s303 : ResidueState := ⟨29128,7,4,m303⟩
theorem step303 : walkMask s302 Extra.r106=s303 := by decide +kernel
theorem walk303 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1071739)=s303 :=
  chain_step (n:=1068151) (span:=3588) (walk302 old extra) (extra 106 (by decide)) step303
def m304 : ℕ := eval% (walkMask s303 Extra.r107).mask
def s304 : ResidueState := ⟨29224,0,1,m304⟩
theorem step304 : walkMask s303 Extra.r107=s304 := by decide +kernel
theorem walk304 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1075237)=s304 :=
  chain_step (n:=1071739) (span:=3498) (walk303 old extra) (extra 107 (by decide)) step304
def m305 : ℕ := eval% (walkMask s304 Extra.r108).mask
def s305 : ResidueState := ⟨29320,5,2,m305⟩
theorem step305 : walkMask s304 Extra.r108=s305 := by decide +kernel
theorem walk305 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1078729)=s305 :=
  chain_step (n:=1075237) (span:=3492) (walk304 old extra) (extra 108 (by decide)) step305
def m306 : ℕ := eval% (walkMask s305 Extra.r109).mask
def s306 : ResidueState := ⟨29416,0,9,m306⟩
theorem step306 : walkMask s305 Extra.r109=s306 := by decide +kernel
theorem walk306 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1082383)=s306 :=
  chain_step (n:=1078729) (span:=3654) (walk305 old extra) (extra 109 (by decide)) step306
def m307 : ℕ := eval% (walkMask s306 Extra.r110).mask
def s307 : ResidueState := ⟨29512,3,6,m307⟩
theorem step307 : walkMask s306 Extra.r110=s307 := by decide +kernel
theorem walk307 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1086331)=s307 :=
  chain_step (n:=1082383) (span:=3948) (walk306 old extra) (extra 110 (by decide)) step307
def m308 : ℕ := eval% (walkMask s307 Extra.r111).mask
def s308 : ResidueState := ⟨29608,0,0,m308⟩
theorem step308 : walkMask s307 Extra.r111=s308 := by decide +kernel
theorem walk308 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1089453)=s308 :=
  chain_step (n:=1086331) (span:=3122) (walk307 old extra) (extra 111 (by decide)) step308
def m309 : ℕ := eval% (walkMask s308 Extra.r112).mask
def s309 : ResidueState := ⟨29704,6,9,m309⟩
theorem step309 : walkMask s308 Extra.r112=s309 := by decide +kernel
theorem walk309 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1092483)=s309 :=
  chain_step (n:=1089453) (span:=3030) (walk308 old extra) (extra 112 (by decide)) step309
def m310 : ℕ := eval% (walkMask s309 Extra.r113).mask
def s310 : ResidueState := ⟨29800,9,4,m310⟩
theorem step310 : walkMask s309 Extra.r113=s310 := by decide +kernel
theorem walk310 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1095823)=s310 :=
  chain_step (n:=1092483) (span:=3340) (walk309 old extra) (extra 113 (by decide)) step310
def m311 : ℕ := eval% (walkMask s310 Extra.r114).mask
def s311 : ResidueState := ⟨29896,10,4,m311⟩
theorem step311 : walkMask s310 Extra.r114=s311 := by decide +kernel
theorem walk311 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1099351)=s311 :=
  chain_step (n:=1095823) (span:=3528) (walk310 old extra) (extra 114 (by decide)) step311
def m312 : ℕ := eval% (walkMask s311 Extra.r115).mask
def s312 : ResidueState := ⟨29992,7,4,m312⟩
theorem step312 : walkMask s311 Extra.r115=s312 := by decide +kernel
theorem walk312 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1102933)=s312 :=
  chain_step (n:=1099351) (span:=3582) (walk311 old extra) (extra 115 (by decide)) step312
def m313 : ℕ := eval% (walkMask s312 Extra.r116).mask
def s313 : ResidueState := ⟨30088,9,5,m313⟩
theorem step313 : walkMask s312 Extra.r116=s313 := by decide +kernel
theorem walk313 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1106877)=s313 :=
  chain_step (n:=1102933) (span:=3944) (walk312 old extra) (extra 116 (by decide)) step313
def m314 : ℕ := eval% (walkMask s313 Extra.r117).mask
def s314 : ResidueState := ⟨30184,7,1,m314⟩
theorem step314 : walkMask s313 Extra.r117=s314 := by decide +kernel
theorem walk314 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1110159)=s314 :=
  chain_step (n:=1106877) (span:=3282) (walk313 old extra) (extra 117 (by decide)) step314
def m315 : ℕ := eval% (walkMask s314 Extra.r118).mask
def s315 : ResidueState := ⟨30280,2,8,m315⟩
theorem step315 : walkMask s314 Extra.r118=s315 := by decide +kernel
theorem walk315 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1113609)=s315 :=
  chain_step (n:=1110159) (span:=3450) (walk314 old extra) (extra 118 (by decide)) step315
def m316 : ℕ := eval% (walkMask s315 Extra.r119).mask
def s316 : ResidueState := ⟨30376,8,1,m316⟩
theorem step316 : walkMask s315 Extra.r119=s316 := by decide +kernel
theorem walk316 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1116859)=s316 :=
  chain_step (n:=1113609) (span:=3250) (walk315 old extra) (extra 119 (by decide)) step316
def m317 : ℕ := eval% (walkMask s316 Extra.r120).mask
def s317 : ResidueState := ⟨30472,9,7,m317⟩
theorem step317 : walkMask s316 Extra.r120=s317 := by decide +kernel
theorem walk317 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1120189)=s317 :=
  chain_step (n:=1116859) (span:=3330) (walk316 old extra) (extra 120 (by decide)) step317
def m318 : ℕ := eval% (walkMask s317 Extra.r121).mask
def s318 : ResidueState := ⟨30568,10,7,m318⟩
theorem step318 : walkMask s317 Extra.r121=s318 := by decide +kernel
theorem walk318 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1123549)=s318 :=
  chain_step (n:=1120189) (span:=3360) (walk317 old extra) (extra 121 (by decide)) step318
def m319 : ℕ := eval% (walkMask s318 Extra.r122).mask
def s319 : ResidueState := ⟨30664,8,5,m319⟩
theorem step319 : walkMask s318 Extra.r122=s319 := by decide +kernel
theorem walk319 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1127151)=s319 :=
  chain_step (n:=1123549) (span:=3602) (walk318 old extra) (extra 122 (by decide)) step319
def m320 : ℕ := eval% (walkMask s319 Extra.r123).mask
def s320 : ResidueState := ⟨30760,1,4,m320⟩
theorem step320 : walkMask s319 Extra.r123=s320 := by decide +kernel
theorem walk320 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1130077)=s320 :=
  chain_step (n:=1127151) (span:=2926) (walk319 old extra) (extra 123 (by decide)) step320
def m321 : ℕ := eval% (walkMask s320 Extra.r124).mask
def s321 : ResidueState := ⟨30856,6,3,m321⟩
theorem step321 : walkMask s320 Extra.r124=s321 := by decide +kernel
theorem walk321 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1133613)=s321 :=
  chain_step (n:=1130077) (span:=3536) (walk320 old extra) (extra 124 (by decide)) step321
def m322 : ℕ := eval% (walkMask s321 Extra.r125).mask
def s322 : ResidueState := ⟨30952,9,5,m322⟩
theorem step322 : walkMask s321 Extra.r125=s322 := by decide +kernel
theorem walk322 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1137429)=s322 :=
  chain_step (n:=1133613) (span:=3816) (walk321 old extra) (extra 125 (by decide)) step322
def m323 : ℕ := eval% (walkMask s322 Extra.r126).mask
def s323 : ResidueState := ⟨31048,7,2,m323⟩
theorem step323 : walkMask s322 Extra.r126=s323 := by decide +kernel
theorem walk323 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1141401)=s323 :=
  chain_step (n:=1137429) (span:=3972) (walk322 old extra) (extra 126 (by decide)) step323
def m324 : ℕ := eval% (walkMask s323 Extra.r127).mask
def s324 : ResidueState := ⟨31144,3,2,m324⟩
theorem step324 : walkMask s323 Extra.r127=s324 := by decide +kernel
theorem walk324 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1144869)=s324 :=
  chain_step (n:=1141401) (span:=3468) (walk323 old extra) (extra 127 (by decide)) step324
def m325 : ℕ := eval% (walkMask s324 Extra.r128).mask
def s325 : ResidueState := ⟨31240,3,0,m325⟩
theorem step325 : walkMask s324 Extra.r128=s325 := by decide +kernel
theorem walk325 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1147963)=s325 :=
  chain_step (n:=1144869) (span:=3094) (walk324 old extra) (extra 128 (by decide)) step325
def m326 : ℕ := eval% (walkMask s325 Extra.r129).mask
def s326 : ResidueState := ⟨31336,2,3,m326⟩
theorem step326 : walkMask s325 Extra.r129=s326 := by decide +kernel
theorem walk326 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1151653)=s326 :=
  chain_step (n:=1147963) (span:=3690) (walk325 old extra) (extra 129 (by decide)) step326
def m327 : ℕ := eval% (walkMask s326 Extra.r130).mask
def s327 : ResidueState := ⟨31432,4,9,m327⟩
theorem step327 : walkMask s326 Extra.r130=s327 := by decide +kernel
theorem walk327 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1154899)=s327 :=
  chain_step (n:=1151653) (span:=3246) (walk326 old extra) (extra 130 (by decide)) step327
def m328 : ℕ := eval% (walkMask s327 Extra.r131).mask
def s328 : ResidueState := ⟨31528,0,2,m328⟩
theorem step328 : walkMask s327 Extra.r131=s328 := by decide +kernel
theorem walk328 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1158051)=s328 :=
  chain_step (n:=1154899) (span:=3152) (walk327 old extra) (extra 131 (by decide)) step328
def m329 : ℕ := eval% (walkMask s328 Extra.r132).mask
def s329 : ResidueState := ⟨31624,4,4,m329⟩
theorem step329 : walkMask s328 Extra.r132=s329 := by decide +kernel
theorem walk329 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1161601)=s329 :=
  chain_step (n:=1158051) (span:=3550) (walk328 old extra) (extra 132 (by decide)) step329
def m330 : ℕ := eval% (walkMask s329 Extra.r133).mask
def s330 : ResidueState := ⟨31720,2,5,m330⟩
theorem step330 : walkMask s329 Extra.r133=s330 := by decide +kernel
theorem walk330 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1164891)=s330 :=
  chain_step (n:=1161601) (span:=3290) (walk329 old extra) (extra 133 (by decide)) step330
def m331 : ℕ := eval% (walkMask s330 Extra.r134).mask
def s331 : ResidueState := ⟨31816,5,10,m331⟩
theorem step331 : walkMask s330 Extra.r134=s331 := by decide +kernel
theorem walk331 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1168543)=s331 :=
  chain_step (n:=1164891) (span:=3652) (walk330 old extra) (extra 134 (by decide)) step331
def m332 : ℕ := eval% (walkMask s331 Extra.r135).mask
def s332 : ResidueState := ⟨31912,10,1,m332⟩
theorem step332 : walkMask s331 Extra.r135=s332 := by decide +kernel
theorem walk332 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1172787)=s332 :=
  chain_step (n:=1168543) (span:=4244) (walk331 old extra) (extra 135 (by decide)) step332
def m333 : ℕ := eval% (walkMask s332 Extra.r136).mask
def s333 : ResidueState := ⟨32008,3,5,m333⟩
theorem step333 : walkMask s332 Extra.r136=s333 := by decide +kernel
theorem walk333 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1176853)=s333 :=
  chain_step (n:=1172787) (span:=4066) (walk332 old extra) (extra 136 (by decide)) step333
def m334 : ℕ := eval% (walkMask s333 Extra.r137).mask
def s334 : ResidueState := ⟨32104,3,6,m334⟩
theorem step334 : walkMask s333 Extra.r137=s334 := by decide +kernel
theorem walk334 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1180647)=s334 :=
  chain_step (n:=1176853) (span:=3794) (walk333 old extra) (extra 137 (by decide)) step334
def m335 : ℕ := eval% (walkMask s334 Extra.r138).mask
def s335 : ResidueState := ⟨32200,9,10,m335⟩
theorem step335 : walkMask s334 Extra.r138=s335 := by decide +kernel
theorem walk335 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1183977)=s335 :=
  chain_step (n:=1180647) (span:=3330) (walk334 old extra) (extra 138 (by decide)) step335
def m336 : ℕ := eval% (walkMask s335 Extra.r139).mask
def s336 : ResidueState := ⟨32296,3,10,m336⟩
theorem step336 : walkMask s335 Extra.r139=s336 := by decide +kernel
theorem walk336 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1187583)=s336 :=
  chain_step (n:=1183977) (span:=3606) (walk335 old extra) (extra 139 (by decide)) step336
def m337 : ℕ := eval% (walkMask s336 Extra.r140).mask
def s337 : ResidueState := ⟨32392,0,2,m337⟩
theorem step337 : walkMask s336 Extra.r140=s337 := by decide +kernel
theorem walk337 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1191493)=s337 :=
  chain_step (n:=1187583) (span:=3910) (walk336 old extra) (extra 140 (by decide)) step337
def m338 : ℕ := eval% (walkMask s337 Extra.r141).mask
def s338 : ResidueState := ⟨32488,2,4,m338⟩
theorem step338 : walkMask s337 Extra.r141=s338 := by decide +kernel
theorem walk338 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1195231)=s338 :=
  chain_step (n:=1191493) (span:=3738) (walk337 old extra) (extra 141 (by decide)) step338
def m339 : ℕ := eval% (walkMask s338 Extra.r142).mask
def s339 : ResidueState := ⟨32584,9,1,m339⟩
theorem step339 : walkMask s338 Extra.r142=s339 := by decide +kernel
theorem walk339 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1198681)=s339 :=
  chain_step (n:=1195231) (span:=3450) (walk338 old extra) (extra 142 (by decide)) step339
def m340 : ℕ := eval% (walkMask s339 Extra.r143).mask
def s340 : ResidueState := ⟨32680,9,6,m340⟩
theorem step340 : walkMask s339 Extra.r143=s340 := by decide +kernel
theorem walk340 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1201963)=s340 :=
  chain_step (n:=1198681) (span:=3282) (walk339 old extra) (extra 143 (by decide)) step340
def m341 : ℕ := eval% (walkMask s340 Extra.r144).mask
def s341 : ResidueState := ⟨32776,3,1,m341⟩
theorem step341 : walkMask s340 Extra.r144=s341 := by decide +kernel
theorem walk341 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1204887)=s341 :=
  chain_step (n:=1201963) (span:=2924) (walk340 old extra) (extra 144 (by decide)) step341
def m342 : ℕ := eval% (walkMask s341 Extra.r145).mask
def s342 : ResidueState := ⟨32872,6,8,m342⟩
theorem step342 : walkMask s341 Extra.r145=s342 := by decide +kernel
theorem walk342 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1208571)=s342 :=
  chain_step (n:=1204887) (span:=3684) (walk341 old extra) (extra 145 (by decide)) step342
def m343 : ℕ := eval% (walkMask s342 Extra.r146).mask
def s343 : ResidueState := ⟨32968,5,1,m343⟩
theorem step343 : walkMask s342 Extra.r146=s343 := by decide +kernel
theorem walk343 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1211959)=s343 :=
  chain_step (n:=1208571) (span:=3388) (walk342 old extra) (extra 146 (by decide)) step343
def m344 : ℕ := eval% (walkMask s343 Extra.r147).mask
def s344 : ResidueState := ⟨33064,10,9,m344⟩
theorem step344 : walkMask s343 Extra.r147=s344 := by decide +kernel
theorem walk344 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1215423)=s344 :=
  chain_step (n:=1211959) (span:=3464) (walk343 old extra) (extra 147 (by decide)) step344
def m345 : ℕ := eval% (walkMask s344 Extra.r148).mask
def s345 : ResidueState := ⟨33160,1,4,m345⟩
theorem step345 : walkMask s344 Extra.r148=s345 := by decide +kernel
theorem walk345 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1219357)=s345 :=
  chain_step (n:=1215423) (span:=3934) (walk344 old extra) (extra 148 (by decide)) step345
def m346 : ℕ := eval% (walkMask s345 Extra.r149).mask
def s346 : ResidueState := ⟨33256,6,3,m346⟩
theorem step346 : walkMask s345 Extra.r149=s346 := by decide +kernel
theorem walk346 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1222417)=s346 :=
  chain_step (n:=1219357) (span:=3060) (walk345 old extra) (extra 149 (by decide)) step346
def m347 : ℕ := eval% (walkMask s346 Extra.r150).mask
def s347 : ResidueState := ⟨33352,8,5,m347⟩
theorem step347 : walkMask s346 Extra.r150=s347 := by decide +kernel
theorem walk347 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1226043)=s347 :=
  chain_step (n:=1222417) (span:=3626) (walk346 old extra) (extra 150 (by decide)) step347
def m348 : ℕ := eval% (walkMask s347 Extra.r151).mask
def s348 : ResidueState := ⟨33448,10,8,m348⟩
theorem step348 : walkMask s347 Extra.r151=s348 := by decide +kernel
theorem walk348 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1229229)=s348 :=
  chain_step (n:=1226043) (span:=3186) (walk347 old extra) (extra 151 (by decide)) step348
def m349 : ℕ := eval% (walkMask s348 Extra.r152).mask
def s349 : ResidueState := ⟨33544,5,4,m349⟩
theorem step349 : walkMask s348 Extra.r152=s349 := by decide +kernel
theorem walk349 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1232827)=s349 :=
  chain_step (n:=1229229) (span:=3598) (walk348 old extra) (extra 152 (by decide)) step349
def m350 : ℕ := eval% (walkMask s349 Extra.r153).mask
def s350 : ResidueState := ⟨33640,2,8,m350⟩
theorem step350 : walkMask s349 Extra.r153=s350 := by decide +kernel
theorem walk350 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1236093)=s350 :=
  chain_step (n:=1232827) (span:=3266) (walk349 old extra) (extra 153 (by decide)) step350
def m351 : ℕ := eval% (walkMask s350 Extra.r154).mask
def s351 : ResidueState := ⟨33736,6,3,m351⟩
theorem step351 : walkMask s350 Extra.r154=s351 := by decide +kernel
theorem walk351 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1238913)=s351 :=
  chain_step (n:=1236093) (span:=2820) (walk350 old extra) (extra 154 (by decide)) step351
def m352 : ℕ := eval% (walkMask s351 Extra.r155).mask
def s352 : ResidueState := ⟨33832,1,1,m352⟩
theorem step352 : walkMask s351 Extra.r155=s352 := by decide +kernel
theorem walk352 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1242673)=s352 :=
  chain_step (n:=1238913) (span:=3760) (walk351 old extra) (extra 155 (by decide)) step352
def m353 : ℕ := eval% (walkMask s352 Extra.r156).mask
def s353 : ResidueState := ⟨33928,3,0,m353⟩
theorem step353 : walkMask s352 Extra.r156=s353 := by decide +kernel
theorem walk353 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1245951)=s353 :=
  chain_step (n:=1242673) (span:=3278) (walk352 old extra) (extra 156 (by decide)) step353
def m354 : ℕ := eval% (walkMask s353 Extra.r157).mask
def s354 : ResidueState := ⟨34024,6,3,m354⟩
theorem step354 : walkMask s353 Extra.r157=s354 := by decide +kernel
theorem walk354 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1249651)=s354 :=
  chain_step (n:=1245951) (span:=3700) (walk353 old extra) (extra 157 (by decide)) step354
def m355 : ℕ := eval% (walkMask s354 Extra.r158).mask
def s355 : ResidueState := ⟨34120,4,4,m355⟩
theorem step355 : walkMask s354 Extra.r158=s355 := by decide +kernel
theorem walk355 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1253527)=s355 :=
  chain_step (n:=1249651) (span:=3876) (walk354 old extra) (extra 158 (by decide)) step355
def m356 : ℕ := eval% (walkMask s355 Extra.r159).mask
def s356 : ResidueState := ⟨34216,10,5,m356⟩
theorem step356 : walkMask s355 Extra.r159=s356 := by decide +kernel
theorem walk356 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1256949)=s356 :=
  chain_step (n:=1253527) (span:=3422) (walk355 old extra) (extra 159 (by decide)) step356
def m357 : ℕ := eval% (walkMask s356 Extra.r160).mask
def s357 : ResidueState := ⟨34312,5,0,m357⟩
theorem step357 : walkMask s356 Extra.r160=s357 := by decide +kernel
theorem walk357 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1260439)=s357 :=
  chain_step (n:=1256949) (span:=3490) (walk356 old extra) (extra 160 (by decide)) step357
def m358 : ℕ := eval% (walkMask s357 Extra.r161).mask
def s358 : ResidueState := ⟨34408,8,6,m358⟩
theorem step358 : walkMask s357 Extra.r161=s358 := by decide +kernel
theorem walk358 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1263243)=s358 :=
  chain_step (n:=1260439) (span:=2804) (walk357 old extra) (extra 161 (by decide)) step358
def m359 : ℕ := eval% (walkMask s358 Extra.r162).mask
def s359 : ResidueState := ⟨34504,0,9,m359⟩
theorem step359 : walkMask s358 Extra.r162=s359 := by decide +kernel
theorem walk359 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1266423)=s359 :=
  chain_step (n:=1263243) (span:=3180) (walk358 old extra) (extra 162 (by decide)) step359
def m360 : ℕ := eval% (walkMask s359 Extra.r163).mask
def s360 : ResidueState := ⟨34600,9,7,m360⟩
theorem step360 : walkMask s359 Extra.r163=s360 := by decide +kernel
theorem walk360 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1269913)=s360 :=
  chain_step (n:=1266423) (span:=3490) (walk359 old extra) (extra 163 (by decide)) step360
def m361 : ℕ := eval% (walkMask s360 Extra.r164).mask
def s361 : ResidueState := ⟨34696,1,7,m361⟩
theorem step361 : walkMask s360 Extra.r164=s361 := by decide +kernel
theorem walk361 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1273011)=s361 :=
  chain_step (n:=1269913) (span:=3098) (walk360 old extra) (extra 164 (by decide)) step361
def m362 : ℕ := eval% (walkMask s361 Extra.r165).mask
def s362 : ResidueState := ⟨34792,9,1,m362⟩
theorem step362 : walkMask s361 Extra.r165=s362 := by decide +kernel
theorem walk362 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1276647)=s362 :=
  chain_step (n:=1273011) (span:=3636) (walk361 old extra) (extra 165 (by decide)) step362
def m363 : ℕ := eval% (walkMask s362 Extra.r166).mask
def s363 : ResidueState := ⟨34888,1,5,m363⟩
theorem step363 : walkMask s362 Extra.r166=s363 := by decide +kernel
theorem walk363 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1279971)=s363 :=
  chain_step (n:=1276647) (span:=3324) (walk362 old extra) (extra 166 (by decide)) step363
def m364 : ℕ := eval% (walkMask s363 Extra.r167).mask
def s364 : ResidueState := ⟨34984,7,9,m364⟩
theorem step364 : walkMask s363 Extra.r167=s364 := by decide +kernel
theorem walk364 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1283521)=s364 :=
  chain_step (n:=1279971) (span:=3550) (walk363 old extra) (extra 167 (by decide)) step364
def m365 : ℕ := eval% (walkMask s364 Extra.r168).mask
def s365 : ResidueState := ⟨35080,0,7,m365⟩
theorem step365 : walkMask s364 Extra.r168=s365 := by decide +kernel
theorem walk365 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1287487)=s365 :=
  chain_step (n:=1283521) (span:=3966) (walk364 old extra) (extra 168 (by decide)) step365
def m366 : ℕ := eval% (walkMask s365 Extra.r169).mask
def s366 : ResidueState := ⟨35176,7,5,m366⟩
theorem step366 : walkMask s365 Extra.r169=s366 := by decide +kernel
theorem walk366 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1291221)=s366 :=
  chain_step (n:=1287487) (span:=3734) (walk365 old extra) (extra 169 (by decide)) step366
def m367 : ℕ := eval% (walkMask s366 Extra.r170).mask
def s367 : ResidueState := ⟨35272,2,2,m367⟩
theorem step367 : walkMask s366 Extra.r170=s367 := by decide +kernel
theorem walk367 (old : Full.Evidence) (extra : Extra.Evidence) :
    walkMask emptyState (psFrom 10000000000000001 1295209)=s367 :=
  chain_step (n:=1291221) (span:=3988) (walk366 old extra) (extra 170 (by decide)) step367
theorem all_classes : majorityMask s367.mask=2^2662-1 := by decide +kernel
end FiroozCert.Long
