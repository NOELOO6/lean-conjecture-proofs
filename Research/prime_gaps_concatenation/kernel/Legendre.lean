import PhiWheel
namespace FiroozCount
open Finset

theorem phi_congr {w v : ℕ} (h : ∀ n : ℕ, n.Coprime w ↔ n.Coprime v) (x : ℕ) :
    phi x w = phi x v := by
  unfold phi
  congr 1
  ext n; simp only [mem_rough,h]

theorem phi_small {x y : ℕ} (pos : 0 < x) (le : x ≤ y) : phi x y.factorial = 1 := by
  have eq : rough x y.factorial = {1} := by
    ext n
    rw [mem_rough,mem_singleton]
    constructor
    · rintro ⟨hl,hu,hc⟩
      by_contra hn
      have gt := minFac_gt (by omega : 1<n) hc
      have lb := Nat.minFac_le (by omega : 0<n)
      omega
    · rintro rfl; exact ⟨le_rfl,pos,by simp⟩
  simp [phi,eq]

theorem phi_composite {p : ℕ} (hp : ¬ p.Prime) (x : ℕ) (hpos : 0 < p) :
    phi x p.factorial = phi x (p-1).factorial := by
  apply phi_congr
  intro n
  constructor
  · intro hn; exact hn.coprime_dvd_right (Nat.factorial_dvd_factorial (Nat.sub_le _ _))
  · intro hn
    apply Nat.coprime_of_dvd
    intro q prime qn dq
    have le := prime.dvd_factorial.mp dq
    have ne : q≠p := fun e => hp (e ▸ prime)
    have hc := hn.coprime_dvd_left qn
    exact prime.coprime_iff_not_dvd.mp hc (prime.dvd_factorial.mpr (by omega))

theorem phi_seven (x : ℕ) : phi x (7:ℕ).factorial = phi x 210 := by
  apply phi_congr
  intro n
  exact ⟨fun h => h.coprime_dvd_right (by decide : 210 ∣ (7:ℕ).factorial),
    fun h => (h.pow_right 4).coprime_dvd_right (by decide : (7:ℕ).factorial ∣ 210^4)⟩

/-- Descending primes greater than 7. The recursive evaluator shares this list. -/
def levels : ℕ → List ℕ
  | 0 => []
  | a+1 => if 7 < a+1 ∧ (a+1).Prime then (a+1) :: levels a else levels a

def evalPhi : List ℕ → ℕ → ℕ
  | [],x => phi210 x
  | p::ps,x => if x=0 then 0 else if x≤p then 1 else evalPhi ps x - evalPhi ps (x/p)

theorem evalPhi_spec {a : ℕ} (ha : 7 ≤ a) (x : ℕ) : evalPhi (levels a) x = phi x a.factorial := by
  induction a generalizing x with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel,evalPhi,phi210_spec,phi_seven]
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,evalPhi]
      by_cases zero : x=0
      · simp [zero,phi_zero]
      rw [if_neg zero]
      by_cases short : x≤a+1
      · rw [if_pos short,phi_small (by omega) short]
      rw [if_neg short,ih (by omega),ih (by omega),Nat.factorial_succ]
      have h := phi_step x a.factorial (a+1) hp
        (hp.coprime_iff_not_dvd.mpr (fun d => by have := hp.dvd_factorial.mp d; omega))
      omega
    · rw [if_neg (fun h => hp h.2),ih (by omega)]
      exact (phi_composite hp x (by omega)).symm

theorem levels_length {a : ℕ} (ha : 7 ≤ a) : (levels a).length + 4 = a.primeCounting := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start]; decide +kernel
    have gt : 7<a+1 := by omega
    have prev := ih (by omega)
    have step : (a+1).primeCounting = a.primeCounting + if (a+1).Prime then 1 else 0 :=
      Nat.count_succ Nat.Prime (a+1)
    by_cases hp : (a+1).Prime <;> simp [levels,hp,gt,step] <;> omega

theorem full_sieve {x a : ℕ} (hx : 1≤x) (ha : a≤x) (sq : x<(a+1)^2) :
    phi x a.factorial + a.primeCounting = x.primeCounting + 1 := by
  have emp : compositeSurvivors x a = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro n h
    obtain ⟨hl,hu,hc,hp⟩ := mem_compositeSurvivors.mp h
    have gt := minFac_gt hl hc
    have lb := Nat.minFac_sq_le_self (by omega : 0<n) hp
    exact sq.not_ge (((Nat.pow_le_pow_left gt 2).trans lb).trans hu)
  simpa only [emp,card_empty,Nat.add_zero] using phi_split hx ha

def legendre (x : ℕ) : ℕ :=
  let a := x.sqrt
  if a < 7 then x.primeCounting else let ps := levels a; evalPhi ps x + ps.length + 4 - 1

theorem legendre_spec (x : ℕ) : legendre x = x.primeCounting := by
  unfold legendre; dsimp only
  split
  · rfl
  · rename_i h
    have ha : 7≤x.sqrt := by omega
    have ale := Nat.sqrt_le_self x
    have count := full_sieve (by omega : 1≤x) ale (by simpa [pow_two] using Nat.lt_succ_sqrt x)
    rw [evalPhi_spec ha]
    have len := levels_length ha
    omega

end FiroozCount
#print axioms FiroozCount.legendre_spec
