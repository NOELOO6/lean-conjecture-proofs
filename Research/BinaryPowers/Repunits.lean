module
public import EdgeGaps
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers

/-- The integer with m consecutive digits equal to one in base B. -/
def repunit (B : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => B*repunit B n+1

private theorem repunit_geom {B : ℕ} (hB : 1≤B) (n : ℕ) :
    (B-1)*repunit B n+1=B^n := by
  induction n with
  | zero => simp [repunit]
  | succ n ih =>
    rw [repunit,pow_succ']
    obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le hB
    subst B
    simp only [Nat.add_sub_cancel_left] at ih ⊢
    nlinarith only [congrArg (fun z : ℕ => (1+b)*z) ih]

private theorem repunit_lower (B n : ℕ) :
    B*B^n+B^n≤repunit B (n+2) := by
  induction n with
  | zero => simp [repunit]
  | succ n ih =>
    rw [show n+1+2=(n+2)+1 by omega,repunit,pow_succ']
    have m := Nat.mul_le_mul_left B ih
    nlinarith only [m]

private theorem repunit_odd {s : ℕ} (hs : 1≤s) (n : ℕ) :
    Odd (repunit (2^s) (n+1)) := by
  have hd : 2 ∣ 2^s*repunit (2^s) n := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  obtain ⟨v,hv⟩ := hd
  exact ⟨v,by rw [repunit,hv]⟩

/-- Every binary repunit with equally spaced ones and a gap of at least one zero
is excluded for every odd exponent k≥5. -/
theorem repunit_excludes_odd {s k : ℕ} (m : ℕ) (hs : 2≤s) (hk : 5≤k)
    (ho : Odd k) : ¬ Shape k ((repunit (2^s) (m+2))^k) := by
  let B := 2^s
  have bpos : 0<B := by dsimp [B]; positivity
  have ep : 2^(s*m)=B^m := pow_mul .. 
  apply edge_gaps_exclude (s := s) (d := s*m) (u := repunit B (m+1)) hs hk ho
    (repunit_odd (by omega) m) rfl
  · rw [ep]; exact repunit_lower B m
  · rw [ep]
    have h := repunit_geom bpos (m+2)
    rw [pow_succ',pow_succ' B m] at h
    exact (Nat.le_succ _).trans_eq h

/-- Every exponent of every dyadic multiple of a binary repunit with evenly spaced
set bits satisfies the registered A163511 conjecture. Length one is a power of two. -/
theorem registered_repunit {s k y : ℕ} (j m : ℕ) (hs : 1≤s) (hk : 1<k) :
    OMA.S_oeis_a163511.a ((2^j*repunit (2^s) (m+2))^k) ≠ y^k := by
  by_cases h1 : s=1
  · subst s
    have h := repunit_geom (B := 2) (by decide) (m+2)
    simp only [Nat.reduceSub,one_mul] at h
    exact registered_mersenne (s := m+2) hk (by omega) (by simpa using h)
  have hpos : 0<repunit (2^s) (m+2) := by rw [repunit]; omega
  intro he
  rcases Nat.even_or_odd k with ev|od
  · obtain ⟨v,hv⟩ := ev
    have eq (t : ℕ) : t^k=(t^v)^2 := by rw [←pow_mul]; congr 1; omega
    rw [eq,eq y] at he
    exact noPower2 _ (shape_of_power (by positivity) (by decide) he)
  · have sh := shape_unshift_root_many hk (shape_of_power (by positivity) hk he)
    by_cases e3 : k=3
    · subst k; exact noPower3 _ sh
    · have h5 : 5≤k := by obtain ⟨t,ht⟩ := od; omega
      exact repunit_excludes_odd m (by omega) h5 od sh

end BitPowers
#print axioms BitPowers.registered_repunit
