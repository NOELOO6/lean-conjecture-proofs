module

public import Conjectures.OuterTotalistic

/-! # Verified finite initial data for rule 262

Each natural number records one row in binary, with bit zero on the
vertical axis. The kernel checks the initial state and each local
transition. Reflection and finite speed extend the finite comparisons
to every cell in the plane.
-/

@[expose] public section
namespace Conjectures.Rule262
open OuterTotalistic

def rows : ℕ → List ℕ
  | 0 => [1]
  | 1 => [3,1]
  | 2 => [4,0,1]
  | 3 => [14,5,3,1]
  | 4 => [17,2,0,0,1]
  | 5 => [57,22,2,1,3,1]
  | 6 => [65,0,16,0,4,0,1]
  | 7 => [227,81,56,20,14,5,3,1]
  | 8 => [260,32,1,8,0,2,0,0,1]
  | 9 => [910,373,43,29,10,6,2,1,3,1]
  | 10 => [1025,10,276,2,4,0,0,0,4,0,1]
  | 11 => [3585,1290,948,274,12,4,0,4,14,5,3,1]
  | 12 => [4097,554,4,2,256,2,0,0,16,2,0,0,1]
  | 13 => [14337,5994,548,258,896,262,2,16,58,22,2,1,3,1]
  | 14 => [16385,10,4116,34,1092,8,272,0,64,0,16,0,4,0,1]
  | 15 => [57345,20490,14356,5154,3780,1352,944,336,224,80,56,20,14,5,3,1]
  | 16 => [65537,8202,20,2210,4,648,64,168,0,32,0,8,0,2,0,0,1]
  | 17 => [229377,94218,10388,7586,2596,1688,576,428,136,112,40,28,10,6,2,1,3,1]
  | 18 => [262145,138,69716,2,1092,128,84,34,0,0,16,0,4,0,0,0,4,0,1]
  | 19 => [917505,332170,243796,70674,3692,1424,84,34,34,16,56,20,14,4,0,4,14,5,3,1]
  | 20 => [1048577,131594,324,2050,65552,0,1348,0,68,2,64,8,0,0,0,0,16,2,0,0,1]
  | 21 => [3670017,1508954,133476,73042,231482,66900,3438,1280,236,2,234,92,8,0,0,16,58,22,2,1,3,1]
  | 22 => [4194305,32898,1048580,8224,278528,40,69632,2,1024,0,256,0,64,8,16,2,64,0,16,0,4,0,1]
  | 23 => [14680065,5358018,3711148,1323124,966664,348268,243754,70662,3586,1280,896,320,232,76,50,86,226,80,56,20,14,5,3,1]
  | 24 => [16777217,2228746,64,526346,0,163968,4,2080,65536,514,0,136,0,0,0,32,256,34,0,8,0,2,0,0,1]
  | 25 => [58720257,24577882,2755296,1842266,690314,442820,166062,72820,231970,67334,650,476,136,0,32,368,898,374,42,28,10,6,2,1,3,1]
  | 26 => [67108865,32770,18088960,40960,262144,8704,64,8192,279552,32,65796,0,0,168,256,10,1024,0,276,0,4,0,0,0,4,0,1]
  | 27 => [234881025,85312518,62270978,17937408,950784,292672,736,275520,970272,345460,230318,65796,168,172,802,1306,3594,1300,950,272,14,4,0,4,14,5,3,1]
  | 28 => [268435457,33554440,256,2,16777280,0,16400,32768,1048580,172544,0,0,65536,512,64,640,4096,512,0,0,256,0,0,0,16,2,0,0,1]
  | 29 => [939524099,385876253,33555338,16777542,58720482,16793680,24632,1146900,3809806,1488644,172544,65536,229888,67392,96,5760,14464,5888,512,256,896,256,0,16,58,22,2,1,3,1]
  | 30 => [1073741824,8388642,268436484,128,71319552,32802,17895424,520,4210688,128,1048580,8192,278592,2048,69904,32,16448,0,4096,0,1088,0,272,2,64,0,16,0,4,0,1]
  | 31 => [3758096384,1371538546,947916460,339756484,249585826,89165942,62601770,22107932,14738056,5259716,3678350,1323076,968928,347472,242584,86304,57536,20544,14336,5184,3808,1360,954,342,226,80,56,20,14,5,3,1]
  | 32 => [4294967296,572522498,20544,134250496,1088,44204544,4194324,10493952,256,2097184,16,557056,4,163968,16388,43048,0,8224,0,2048,0,674,64,160,0,34,0,8,0,2,0,0,1]
  | 33 => [15032385536,6298816582,706762978,469865472,178392288,112640852,37921334,28340500,8397728,7340384,2654232,1949716,655502,426432,149670,109672,34824,28784,10272,7168,2722,1718,578,432,130,118,42,28,10,6,2,1,3,1]
  | 34 => [17179869184,557064,4630577424,8399362,67125252,2080,4211712,657408,1028,40968,1048896,8360,278528,35336,20560,8706,4,128,4096,130,1024,0,64,8,0,0,20,0,4,0,0,0,4,0,1]
  | 35 => [60129542144,21812265228,15947475378,4592839186,243319340,71309428,15394336,5986308,697862,1160536,3703616,1323180,936608,363340,20690,10066,8844,4548,14338,5574,3714,1088,232,92,8,20,54,16,14,4,0,4,14,5,3,1]
  | 36 => [68719476736,8600422944,1024,2621568,4294972688,655490,83886336,41000,4259920,514,4210708,557058,16400,128,349184,2176,16640,32,16384,2088,0,10,1280,2,64,0,64,0,0,0,0,0,16,2,0,0,1]
  | 37 => [240518168576,98812566384,8598848672,4302049488,15034627386,4380628182,227189546,88125740,14885586,83778,15229492,6127618,549050,333264,873984,329920,60192,368,59400,23660,2082,1306,3464,1350,226,0,224,64,0,0,0,16,58,22,2,1,3,1]
  | 38 => [274877906944,2181046280,68719477824,2082,18337513728,40,4563402756,8914944,68419856,526336,16781316,648,4195328,32770,1064976,8192,262144,0,65792,640,16640,0,4096,128,1040,2,272,0,64,0,16,2,64,0,16,0,4,0,1]
  | _ => []

def read (t x y : ℕ) : Bool :=
  if x≤t ∧ y≤t then ((rows t).getD y 0).testBit x else false

def prev (x : ℕ) := if x=0 then 1 else x-1

def valid (t : ℕ) := ∀ x y : Fin (t+2),
  read (t+1) x y=step 262 (read t x y) (read t (x+1:ℕ) y)
    (read t (prev x) y) (read t x (y+1:ℕ)) (read t x (prev y))

def validB (t : ℕ) : Bool := (List.range (t+2)).all fun x =>
  (List.range (t+2)).all fun y =>
    read (t+1) x y == step 262 (read t x y) (read t (x+1) y)
      (read t (prev x) y) (read t x (y+1)) (read t x (prev y))

theorem of_validB {t : ℕ} (h : validB t=true) : valid t := by
  intro x y
  obtain hx := List.all_eq_true.mp h x.val (List.mem_range.mpr x.isLt)
  exact beq_iff_eq.mp (List.all_eq_true.mp hx y.val (List.mem_range.mpr y.isLt))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step0 : valid 0 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step1 : valid 1 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step2 : valid 2 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step3 : valid 3 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step4 : valid 4 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step5 : valid 5 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step6 : valid 6 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step7 : valid 7 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step8 : valid 8 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step9 : valid 9 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step10 : valid 10 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step11 : valid 11 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step12 : valid 12 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step13 : valid 13 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step14 : valid 14 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step15 : valid 15 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step16 : valid 16 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step17 : valid 17 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step18 : valid 18 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step19 : valid 19 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step20 : valid 20 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step21 : valid 21 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step22 : valid 22 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step23 : valid 23 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step24 : valid 24 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step25 : valid 25 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step26 : valid 26 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step27 : valid 27 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step28 : valid 28 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step29 : valid 29 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step30 : valid 30 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step31 : valid 31 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step32 : valid 32 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step33 : valid 33 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step34 : valid 34 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step35 : valid 35 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step36 : valid 36 := of_validB (by decide +kernel)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1600000 in
private theorem step37 : valid 37 := of_validB (by decide +kernel)

theorem table_step {t : ℕ} (ht : t<38) : valid t := by
  interval_cases t
  · exact step0
  · exact step1
  · exact step2
  · exact step3
  · exact step4
  · exact step5
  · exact step6
  · exact step7
  · exact step8
  · exact step9
  · exact step10
  · exact step11
  · exact step12
  · exact step13
  · exact step14
  · exact step15
  · exact step16
  · exact step17
  · exact step18
  · exact step19
  · exact step20
  · exact step21
  · exact step22
  · exact step23
  · exact step24
  · exact step25
  · exact step26
  · exact step27
  · exact step28
  · exact step29
  · exact step30
  · exact step31
  · exact step32
  · exact step33
  · exact step34
  · exact step35
  · exact step36
  · exact step37

theorem natAbs_prev (x : ℕ) : ((x:ℤ)-1).natAbs=prev x := by
  cases x <;> simp [prev]

theorem finite_correct {t : ℕ} (ht : t≤38) (x y : ℤ) :
    cell 262 t x y=read t x.natAbs y.natAbs := by
  induction t generalizing x y with
  | zero =>
    simp only [cell,read,rows]
    by_cases hx : x=0 <;> by_cases hy : y=0 <;> simp_all
  | succ t ih =>
    rw [quadrant 262 (t+1) x y]
    generalize x.natAbs=i
    generalize y.natAbs=j
    by_cases h : i≤t+1 ∧ j≤t+1
    · rw [cell,ih (by omega),ih (by omega),ih (by omega),ih (by omega),ih (by omega)]
      simpa only [Int.natAbs_natCast,← Int.natCast_succ,natAbs_prev] using
        (table_step (by omega : t<38) ⟨i,by omega⟩ ⟨j,by omega⟩).symm
    · rw [outside (code:=262) (by decide) _ _ _ (by omega)]
      simp [read,h]

end Conjectures.Rule262
