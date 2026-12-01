import Kernel3

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def classSet (X a : ℕ) := (Ioc 0 X).filter (fun d => d.Prime ∧ X/2<d ∧ d%3=a)
def otherSet (X a : ℕ) := (Ioc 0 X).filter (fun d => d.Prime ∧ X/2<d ∧ d%3≠a)

theorem index_eq {d a : ℕ} (hd : d.Coprime 3) (ha : a<3) : unitIndex d a = 1 ↔ d%3=a := by
  have h := unit_shift (d:=d) (m:=1) (s:=a) hd
  simpa only [Nat.ModEq,Nat.mul_one,Nat.mod_eq_of_lt ha, Nat.mod_mod, Nat.mod_eq_of_lt (by decide : 1<3),unitIndex,eq_comm (a:=1)] using h.symm

theorem div_one_window {X d : ℕ} (hd : 0<d) (hle : d≤X) : X/d=1 ↔ X/2<d := by
  rw [Nat.div_eq_iff hd]; omega

theorem wanted_upper {X a : ℕ} (hX : 65536≤X) (ha : a<3) :
  (∑ d ∈ unitsTo X, vonMangoldt d * (wantedZ (X/d) (unitIndex d a) : ℝ)) ≤
    ((1000000:ℝ)*(classSet X a).card-500000*(otherSet X a).card)*Real.log X +
      1000000*∑ d ∈ (Ioc 0 X).filter (fun d => ¬d.Prime), vonMangoldt d := by
  classical
  let pos d := d.Prime ∧ X/2<d ∧ d%3=a
  let neg d := d.Prime ∧ X/2<d ∧ d%3≠a
  let pcont (d : ℕ) : ℝ := if pos d then 1000000*Real.log X else 0
  let ncont (d : ℕ) : ℝ := if neg d then 500000*Real.log X else 0
  let extra (d : ℕ) : ℝ := if ¬d.Prime then 1000000*vonMangoldt d else 0
  have row (d : ℕ) (hm : d∈Ioc 0 X) :
    (if d.Coprime 3 then vonMangoldt d*(wantedZ (X/d) (unitIndex d a):ℝ) else 0) ≤
      (pcont d - ncont d) + extra d := by
    obtain ⟨hd,hb⟩ := mem_Ioc.mp hm
    have hl := div_one_window hd hb
    by_cases hp : d.Prime
    · by_cases hw : X/2<d
      · have hd3 : 3<d := by omega
        have hu : d.Coprime 3 := hp.coprime_iff_not_dvd.mpr (fun h => (Nat.le_of_dvd (by decide : 0<3) h).not_gt hd3)
        have hindex := index_eq hu ha
        have hpos : (0:ℝ)<d := by exact_mod_cast hd
        have hdX : (d:ℝ)≤X := by exact_mod_cast hb
        have hlX := Real.log_le_log hpos hdX
        rw [if_pos hu,vonMangoldt_apply_prime hp]
        by_cases hc : d%3=a
        · simp [pcont,ncont,extra,pos,neg,hp,hw,hc,wantedZ,hl.mpr hw,hindex.mpr hc]
          linarith only [hlX]
        · have hs : (X:ℝ)≤2*d := by exact_mod_cast (show X≤2*d by omega)
          have hlog := Real.log_le_log (show (0:ℝ)<X by exact_mod_cast (show 0<X by omega)) hs
          rw [Real.log_mul (by norm_num) hpos.ne'] at hlog
          have hpow : (2:ℝ)^16 ≤ X := by norm_num; exact_mod_cast hX
          have hlarge := Real.log_le_log (by positivity : 0<(2:ℝ)^16) hpow
          rw [Real.log_pow] at hlarge
          norm_num at hlarge
          simp [pcont,ncont,extra,pos,neg,hp,hw,hc,wantedZ,hl.mpr hw,show unitIndex d a≠1 from fun he => hc (hindex.mp he)]
          linarith only [hlog,hlarge,Real.log_nonneg (show (1:ℝ)≤d by exact_mod_cast hd)]
      · simp [pcont,ncont,extra,pos,neg,hp,hw,wantedZ,show X/d≠1 from fun e => hw (hl.mp e)]
    · have hbound : (wantedZ (X/d) (unitIndex d a):ℝ) ≤ 1000000 := by unfold wantedZ; split_ifs <;> norm_num
      simp only [pcont,ncont,extra,pos,neg,hp,false_and,not_false_eq_true,if_false,if_true,sub_zero,zero_add]
      split_ifs
      · linarith only [mul_le_mul_of_nonneg_left hbound (vonMangoldt_nonneg (n:=d))]
      · positivity
  rw [unitsTo,sum_filter]
  apply (sum_le_sum row).trans
  have pp : (∑ d ∈ Ioc 0 X, pcont d) = (classSet X a).card*(1000000*Real.log X) := by
    dsimp [pcont]; rw [← sum_filter,sum_const,nsmul_eq_mul]; rfl
  have nn : (∑ d ∈ Ioc 0 X, ncont d) = (otherSet X a).card*(500000*Real.log X) := by
    dsimp [ncont]; rw [← sum_filter,sum_const,nsmul_eq_mul]; rfl
  have ee : (∑ d ∈ Ioc 0 X, extra d) = 1000000*∑ d ∈ (Ioc 0 X).filter (fun d => ¬d.Prime), vonMangoldt d := by
    dsimp [extra]; rw [← sum_filter,mul_sum]
  rw [sum_add_distrib,sum_sub_distrib,pp,nn,ee]; linarith

theorem gate_upper {X : ℕ} :
  (∑ d ∈ unitsTo X, vonMangoldt d*(budgetZ (X/d):ℝ)) ≤
    ∑ j : Fin 16, (gweight j:ℝ)*∑ d ∈ Ioc 0 (X/gate j), vonMangoldt d := by
  classical
  have expb (d : ℕ) : vonMangoldt d*(budgetZ (X/d):ℝ) =
      ∑ j : Fin 16, (gweight j:ℝ)*(if gate j ≤ X/d then vonMangoldt d else 0) := by
    unfold budgetZ
    rw [Int.cast_sum,mul_sum]; apply sum_congr rfl; intro j _
    split_ifs <;> simp [mul_comm]
  simp_rw [expb]; rw [sum_comm]; apply sum_le_sum; intro j _
  rw [← mul_sum,← sum_filter]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  apply sum_le_sum_of_subset_of_nonneg _ (fun _ _ _ => vonMangoldt_nonneg)
  intro d hd
  obtain ⟨hd,hh⟩ := mem_filter.mp hd
  obtain ⟨hdI,_⟩ := mem_filter.mp hd
  obtain ⟨hd0,_⟩ := mem_Ioc.mp hdI
  exact mem_Ioc.mpr ⟨hd0,(Nat.le_div_iff_mul_le (gate_spec j).1).2
    (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hd0).1 hh)⟩

theorem upper_sum (cert : HasKernel) {X a : ℕ} (hX : 65536≤X) (ha : a.Coprime 3) (hu : a<3) :
  form X a ≤ ((1000000:ℝ)*(classSet X a).card-500000*(otherSet X a).card)*Real.log X +
    1000000*(∑ d ∈ (Ioc 0 X).filter (fun d => ¬d.Prime), vonMangoldt d) +
    ∑ j : Fin 16, (gweight j:ℝ)*∑ d ∈ Ioc 0 (X/gate j), vonMangoldt d := by
  rw [expansion ha]
  have rows : (∑ d ∈ unitsTo X, vonMangoldt d*(kernelZ (X/d) (unitIndex d a):ℝ)) ≤
      ∑ d ∈ unitsTo X, vonMangoldt d*((wantedZ (X/d) (unitIndex d a):ℝ)+(budgetZ (X/d):ℝ)) := by
    apply sum_le_sum; intro d hd
    exact mul_le_mul_of_nonneg_left (kernel_upper cert (unitIndex_unit (mem_filter.mp hd).2 ha) (Nat.mod_lt _ (by decide))) vonMangoldt_nonneg
  simp only [mul_add,sum_add_distrib] at rows
  exact rows.trans (add_le_add (wanted_upper hX hu) gate_upper)
end
end ProgressionEstimate
