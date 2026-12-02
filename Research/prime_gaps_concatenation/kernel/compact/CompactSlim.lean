import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
set_option maxRecDepth 100000

/-! A finite-set foundation for a prime-count certificate. The recurrence counts
positive integers up to an inclusive endpoint and does not enumerate them when used recursively. -/
namespace FiroozCount
open Finset

def rough (x w : ℕ) := (Icc 1 x).filter (fun n => n.Coprime w)

def phi (x w : ℕ) := (rough x w).card

theorem mem_rough {x w n : ℕ} : n ∈ rough x w ↔ 1 ≤ n ∧ n ≤ x ∧ n.Coprime w := by
  simp only [rough, mem_filter,mem_Icc,and_assoc]

theorem phi_one (x : ℕ) : phi x 1 = x := by simp [phi,rough]

theorem rough_split (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) : (rough x (p*w)) ∪ ((rough (x/p) w).image (p*·)) = rough x w := by
  classical
  ext n
  simp only [mem_union,mem_image,mem_rough,Nat.coprime_mul_iff_right]
  constructor
  · rintro (⟨hl,hu,_,hc⟩ | ⟨k,⟨hl,hu,hc⟩,rfl⟩)
    · exact ⟨hl,hu,hc⟩
    · exact ⟨Nat.mul_pos hp.pos hl, (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hp.pos).1 hu),
        hw.mul_left hc⟩
  · rintro ⟨hl,hu,hc⟩
    by_cases d : p ∣ n
    · obtain ⟨k,rfl⟩ := d
      right
      refine ⟨k,⟨?_,?_,(Nat.coprime_mul_iff_left.mp hc).2⟩,rfl⟩
      · by_contra! h; have : k=0 := by omega
        simp [this] at hl
      · exact (Nat.le_div_iff_mul_le hp.pos).2 (by simpa [Nat.mul_comm] using hu)
    · exact Or.inl ⟨hl,hu,(hp.coprime_iff_not_dvd.mpr d).symm,hc⟩

theorem rough_disjoint (x w p : ℕ) (hp : p.Prime) : Disjoint (rough x (p*w)) ((rough (x/p) w).image (p*·)) := by
  classical
  rw [Finset.disjoint_left]
  intro n hn hbad
  obtain ⟨k,_,rfl⟩ := mem_image.mp hbad
  have hc := (Nat.coprime_mul_iff_right.mp (mem_rough.mp hn).2.2).1
  exact (hp.coprime_iff_not_dvd.mp hc.symm) (dvd_mul_right _ _)

theorem phi_step (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) :
    phi x (p*w) + phi (x/p) w = phi x w := by
  classical
  have split := rough_split x w p hp hw
  have dis := rough_disjoint x w p hp
  have hc := congrArg Finset.card split
  rw [card_union_of_disjoint dis,card_image_of_injective _ (fun a b e => Nat.eq_of_mul_eq_mul_left hp.pos e)] at hc
  exact hc

end FiroozCount

namespace FiroozCount
open Finset

/-- All composite survivors after sieving by primes up to `y`. -/
def compositeSurvivors (x y : ℕ) :=
  (rough x y.factorial).filter (fun n => 1 < n ∧ ¬ n.Prime)

theorem mem_compositeSurvivors {x y n : ℕ} : n ∈ compositeSurvivors x y ↔
    1 < n ∧ n ≤ x ∧ n.Coprime y.factorial ∧ ¬n.Prime := by
  simp only [compositeSurvivors, mem_filter,mem_rough]
  constructor
  · rintro ⟨⟨_,hu,hc⟩,hl,hp⟩; exact ⟨hl,hu,hc,hp⟩
  · rintro ⟨hl,hu,hc,hp⟩; exact ⟨⟨by omega,hu,hc⟩,hl,hp⟩

theorem phi_split {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) :
    phi x y.factorial + y.primeCounting =
      x.primeCounting + 1 + (compositeSurvivors x y).card := by
  classical
  let primes := x.primesLE \ y.primesLE
  have pm {n : ℕ} : n ∈ primes ↔ n.Prime ∧ y < n ∧ n ≤ x := by
    simp only [primes,mem_sdiff,Nat.mem_primesLE]
    constructor
    · rintro ⟨⟨hu,hp⟩,hn⟩
      exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hu⟩
    · rintro ⟨hp,hl,hu⟩; exact ⟨⟨hu,hp⟩,fun h => hl.not_ge h.1⟩
  have split : rough x y.factorial =
      insert 1 (primes ∪ compositeSurvivors x y) := by
    ext n
    rw [mem_rough,mem_insert,mem_union,pm,mem_compositeSurvivors]
    constructor
    · rintro ⟨hl,hu,hw⟩
      by_cases h : n=1
      · exact Or.inl h
      by_cases hp : n.Prime
      · exact Or.inr (Or.inl ⟨hp,lt_of_not_ge (fun e => hp.coprime_iff_not_dvd.mp hw (hp.dvd_factorial.mpr e)),hu⟩)
      · exact Or.inr (Or.inr ⟨by omega,hu,hw,hp⟩)
    · rintro (rfl | ⟨hp,low,hi⟩ | ⟨low,hi,hw,_⟩)
      · simp [hx]
      · exact ⟨hp.pos,hi,hp.coprime_iff_not_dvd.mpr (fun d => low.not_ge (hp.dvd_factorial.mp d))⟩
      · exact ⟨by omega,hi,hw⟩
  have dis : Disjoint primes (compositeSurvivors x y) := by
    apply Finset.disjoint_left.mpr
    intro n hp hc
    exact (mem_compositeSurvivors.mp hc).2.2.2 (pm.mp hp).1
  have absent : 1 ∉ primes ∪ compositeSurvivors x y := by
    simp [mem_union,pm,mem_compositeSurvivors,Nat.not_prime_one]
  have sub : y.primesLE ⊆ x.primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans hy,(Nat.mem_primesLE.mp h).2⟩
  have pc : primes.card + y.primeCounting = x.primeCounting := by
    dsimp [primes]
    have := Finset.card_sdiff_add_card_eq_card sub
    simpa only [Nat.primesLE_card_eq_primeCounting] using this
  unfold phi
  rw [split,card_insert_of_notMem absent,card_union_of_disjoint dis]
  omega

theorem minFac_gt {n y : ℕ} (hn : 1 < n) (hw : n.Coprime y.factorial) : y < n.minFac := by
  have hp := Nat.minFac_prime (by omega : n≠1)
  have hc := hw.coprime_dvd_left (Nat.minFac_dvd n)
  exact lt_of_not_ge (fun h => hp.coprime_iff_not_dvd.mp hc (hp.dvd_factorial.mpr h))

/-- When the sieve bound reaches the cube root, every composite survivor is
a product of two ordered primes strictly above the bound. -/
theorem semiprime_factors {x y n : ℕ} (cut : x < (y+1)^3)
    (hn : n ∈ compositeSurvivors x y) :
    ∃ p q : ℕ, y < p ∧ p.Prime ∧ p ≤ q ∧ q.Prime ∧ n = p*q := by
  obtain ⟨hn1,hnx,hcop,hcomp⟩ := mem_compositeSurvivors.mp hn
  let p := n.minFac
  let q := n / p
  have pd : p ∣ n := Nat.minFac_dvd n
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have gt : y < p := minFac_gt hn1 hcop
  have prod : p*q = n := Nat.mul_div_cancel' pd
  have pq : p ≤ q := by
    have hh := Nat.minFac_sq_le_self (by omega : 0<n) hcomp
    rw [pow_two] at hh
    exact (Nat.le_div_iff_mul_le hp.pos).2 hh
  have hq : q.Prime := by
    by_contra nq
    have qpos := hp.pos.trans_le pq
    have qtwo := hp.two_le.trans pq
    have qr := Nat.minFac_prime (by omega : q≠1)
    have qd := Nat.minFac_dvd q
    have qn : q ∣ n := prod ▸ dvd_mul_left _ _
    have pr : p ≤ q.minFac := Nat.minFac_le_of_dvd qr.two_le (qd.trans qn)
    have r2 := Nat.minFac_sq_le_self qpos nq
    have bound : p*p ≤ q := (Nat.mul_le_mul pr pr).trans (by simpa only [pow_two] using r2)
    have cube : (y+1)^3 ≤ p^3 := Nat.pow_le_pow_left gt 3
    have cuben : p^3 ≤ n := by
      calc p^3 = p*(p*p) := by ring
           _ ≤ p*q := Nat.mul_le_mul_left _ bound
           _ = n := prod
    omega
  exact ⟨p,q,gt,hp,pq,hq,prod.symm⟩

end FiroozCount
namespace FiroozCount
open Finset

def outer (x y : ℕ) := x.sqrt.primesLE \ y.primesLE
def inner (x p : ℕ) := (x/p).primesLE \ (p-1).primesLE
def pairs (x y : ℕ) := (outer x y).sigma (inner x)

theorem mem_outer {p x y : ℕ} : p ∈ outer x y ↔ p.Prime ∧ y<p ∧ p*p≤x := by
  simp only [outer,mem_sdiff,Nat.mem_primesLE,Nat.le_sqrt]
  constructor
  · rintro ⟨⟨hs,hp⟩,hn⟩
    exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hs⟩
  · rintro ⟨hp,hy,hs⟩; exact ⟨⟨hs,hp⟩,fun h => hy.not_ge h.1⟩

theorem mem_inner {p q x : ℕ} (hp : p.Prime) : q ∈ inner x p ↔ q.Prime ∧ p≤q ∧ p*q≤x := by
  simp only [inner,mem_sdiff,Nat.mem_primesLE,Nat.le_div_iff_mul_le hp.pos]
  constructor
  · rintro ⟨⟨hs,hq⟩,hn⟩
    have low : ¬ q ≤ p-1 := fun e => hn ⟨e,hq⟩
    exact ⟨hq,by omega,by simpa [Nat.mul_comm] using hs⟩
  · rintro ⟨hq,hl,hs⟩
    exact ⟨⟨by simpa [Nat.mul_comm] using hs,hq⟩,fun h => (by have := hp.pos; omega : False)⟩

theorem mem_pairs {p q x y : ℕ} : (⟨p,q⟩ : Sigma (fun _ : ℕ => ℕ)) ∈ pairs x y ↔
    p.Prime ∧ q.Prime ∧ y < p ∧ p ≤ q ∧ p*q ≤ x := by
  rw [pairs,mem_sigma,mem_outer]
  constructor
  · rintro ⟨⟨hp,hy,_⟩,hq⟩
    obtain ⟨prime,lo,hi⟩ := (mem_inner hp).mp hq
    exact ⟨hp,prime,hy,lo,hi⟩
  · rintro ⟨hp,hq,hy,low,hi⟩
    exact ⟨⟨hp,hy,(Nat.mul_le_mul_left _ low).trans hi⟩,(mem_inner hp).mpr ⟨hq,low,hi⟩⟩

theorem minFac_pair {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (pq : p ≤ q) :
    (p*q).minFac = p := by
  apply Nat.le_antisymm (Nat.minFac_le_of_dvd hp.two_le (dvd_mul_right _ _))
  have small := Nat.minFac_prime (by nlinarith [hp.two_le,hq.two_le] : p*q ≠ 1)
  rcases small.dvd_mul.mp (Nat.minFac_dvd (p*q)) with d | d
  · exact ((Nat.prime_dvd_prime_iff_eq small hp).mp d).ge
  · exact pq.trans ((Nat.prime_dvd_prime_iff_eq small hq).mp d).ge

theorem count_pairs {x y : ℕ} (cut : x < (y+1)^3) :
    (pairs x y).card = (compositeSurvivors x y).card := by
  classical
  apply Finset.card_bij (fun (t : Sigma (fun _ : ℕ => ℕ)) _ => t.1*t.2)
  · rintro ⟨p,q⟩ h
    obtain ⟨hp,hq,gt,lo,hi⟩ := mem_pairs.mp h
    apply mem_compositeSurvivors.mpr
    have hpc := hp.coprime_iff_not_dvd.mpr (fun d => gt.not_ge (hp.dvd_factorial.mp d))
    have hqc := hq.coprime_iff_not_dvd.mpr (fun d => (gt.trans_le lo).not_ge (hq.dvd_factorial.mp d))
    exact ⟨by nlinarith [hp.two_le,hq.two_le],hi,hpc.mul_left hqc,
      Nat.not_prime_mul hp.ne_one hq.ne_one⟩
  · rintro ⟨p,q⟩ h ⟨p',q'⟩ h' eq
    obtain ⟨hp,hq,_,lo,_⟩ := mem_pairs.mp h
    obtain ⟨hp',hq',_,lo',_⟩ := mem_pairs.mp h'
    change p*q=p'*q' at eq
    have e : p=p' := (minFac_pair hp hq lo).symm.trans ((congrArg Nat.minFac eq).trans (minFac_pair hp' hq' lo'))
    subst p'
    have eq' := Nat.eq_of_mul_eq_mul_left hp.pos eq
    subst q'; rfl
  · intro n hn
    obtain ⟨p,q,gt,hp,le,hq,eq⟩ := semiprime_factors cut hn
    exact ⟨⟨p,q⟩,mem_pairs.mpr ⟨hp,hq,gt,le,eq ▸ (mem_compositeSurvivors.mp hn).2.1⟩,eq.symm⟩

theorem meissel {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) (cut : x < (y+1)^3) :
    phi x y.factorial + y.primeCounting = x.primeCounting + 1 +
      ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting) := by
  rw [phi_split hx hy, ← count_pairs cut]
  congr 1
  unfold pairs
  rw [Finset.card_sigma]
  apply Finset.sum_congr rfl
  intro p h
  have H := mem_outer.mp h
  have pp := (Nat.le_div_iff_mul_le H.1.pos).2 H.2.2
  have sub : (p-1).primesLE ⊆ (x/p).primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans (by omega),(Nat.mem_primesLE.mp h).2⟩
  simp only [inner,Finset.card_sdiff_of_subset sub,Nat.primesLE_card_eq_primeCounting]

end FiroozCount
namespace FiroozCount
open Finset

theorem phi_zero (w : ℕ) : phi 0 w = 0 := by simp [phi,rough]

theorem phi_succ (x w : ℕ) : phi (x+1) w =
    phi x w + if (x+1).Coprime w then 1 else 0 := by
  by_cases h : (x+1).Coprime w
  · have eq : rough (x+1) w = insert (x+1) (rough x w) := by
      ext k
      simp only [mem_rough,mem_insert]
      constructor
      · rintro ⟨hl,hu,hc⟩
        by_cases e : k=x+1
        · exact Or.inl e
        · exact Or.inr ⟨hl,by omega,hc⟩
      · rintro (rfl | ⟨hl,hu,hc⟩)
        · exact ⟨by omega,le_rfl,h⟩
        · exact ⟨hl,by omega,hc⟩
    have absent : x+1 ∉ rough x w := fun bad => (by have := (mem_rough.mp bad).2.1; omega)
    rw [phi,eq,card_insert_of_notMem absent,if_pos h,phi]
  · have eq : rough (x+1) w = rough x w := by
      ext k; rw [mem_rough,mem_rough]
      constructor
      · rintro ⟨hl,hu,hc⟩
        have hn : k≠x+1 := fun e => h (e ▸ hc)
        exact ⟨hl,by omega,hc⟩
      · rintro ⟨hl,hu,hc⟩; exact ⟨hl,by omega,hc⟩
    rw [phi,eq,if_neg h,Nat.add_zero,phi]

theorem phi_period (w x : ℕ) : phi (w+x) w = phi w w + phi x w := by
  induction x with
  | zero => simp [phi_zero]
  | succ x ih =>
    rw [← Nat.add_assoc,phi_succ,ih,phi_succ x w]
    have eq : (w+x+1).Coprime w ↔ (x+1).Coprime w := by
      change Nat.gcd (w+x+1) w=1 ↔ Nat.gcd (x+1) w=1
      rw [Nat.add_assoc,Nat.add_comm w (x+1),Nat.gcd_add_self_left]
    rw [if_congr eq rfl rfl,Nat.add_assoc]

theorem phi_periods (w k t : ℕ) : phi (k*w+t) w = k*phi w w + phi t w := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul,show k*w+w+t=w+(k*w+t) by omega,phi_period,ih,Nat.succ_mul]
    omega

theorem phi_quot (w x : ℕ) : phi x w = (x/w)*phi w w + phi (x%w) w := by
  conv_lhs => rw [← Nat.div_add_mod x w, Nat.mul_comm w (x/w)]
  exact phi_periods _ _ _

/-- Count survivors of the four smallest primes with one division and one
210-entry prefix table. The packed prefix at residue r occupies byte r. -/
def wheelTable : ℕ := 0x302f2f2f2f2f2f2f2f2f2f2e2e2d2d2d2d2c2c2b2b2b2b2a2a2a2a2a2a2929282828282828272727272626252525252424242424242323232323232222212121212121202020201f1f1e1e1e1e1e1e1d1d1d1d1c1c1c1c1c1c1b1b1b1b1b1b1b1b1a1a1a1a1919181818181717161616161515151515151515141414141414131313131212121212121111101010100f0f0f0f0f0f0e0e0d0d0d0d0d0d0c0c0c0c0c0c0b0b0b0b0a0a0909090908080808080807070606060606060505050504040303030302020101010101010101010100

def phi210 (x : ℕ) := (x/210)*48 + (wheelTable >>> (8*(x%210)))%256

theorem wheel_table_valid : ∀ r : Fin 210,
    (wheelTable >>> (8*r.val))%256 = phi r.val 210 := by decide +kernel

theorem phi210_spec (x : ℕ) : phi210 x = phi x 210 := by
  rw [phi_quot 210 x,show phi 210 210 = 48 by decide +kernel,phi210]
  exact congrArg ((x/210*48)+·) (wheel_table_valid ⟨x%210,Nat.mod_lt _ (by decide)⟩)

end FiroozCount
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
set_option maxHeartbeats 0 in
theorem pilot : Nat.primeCounting 999999 = 78498 := by
  rw [← FiroozCount.legendre_spec]
  decide +kernel
#print axioms pilot
