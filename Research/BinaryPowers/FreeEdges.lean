module
public import EdgeGaps
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers

private theorem double_small {k : ℕ} (hk : 5≤k) : 2*(k+1)≤2^k := by
  induction k,hk using Nat.le_induction with
  | base => decide
  | succ j hj ih => rw [pow_succ]; omega

private theorem interval_basic {B C k : ℕ} (hk : 5≤k) (hb : 2^k≤B) (hc : 0<C) :
    (B*C)^k+k*C*(B*C)^(k-1)≤(B*C+C)^k ∧
    (B*C+C)^k<(B*C)^k+(k+1)*C*(B*C)^(k-1) := by
  apply edge_power_bounds hk hb hc le_rfl
  have hpos := (Nat.two_pow_pos k).trans_le hb
  obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le hpos
  simp only [Nat.add_sub_cancel_left]
  nlinarith only [show 0≤C by omega]

/-- If the two highest and the two lowest set bits of an odd root have the same
distance s≥2, the middle bits are entirely unrestricted. -/
theorem free_edges_exclude {x s d u k : ℕ} (hs : 2≤s) (hk : 5≤k) (ho : Odd k)
    (hu : Odd u) (hx : x=2^s*u+1) (hlo : 2^s*2^d+2^d≤x)
    (hhi : x<2^s*2^d+2*2^d) : ¬ Shape k (x^k) := by
  intro sh
  have bot := root_bottom_gap (by omega : 1≤s) (by omega : 1<k) ho hu (hx ▸ sh)
  have hks : k≤s-1 := Nat.le_of_dvd (by omega) bot
  let B := 2^s
  let C := 2^d
  let A := B*C
  let T := C*A^(k-1)
  let N := (s+d)*(k-1)+d
  let top := (s+d)*k
  have hc : 0<C := by dsimp [C]; positivity
  have hb : 2^k≤B := Nat.pow_le_pow_right (by decide) (by omega)
  have hhalf : 2^k≤2^(s-1) := Nat.pow_le_pow_right (by decide) hks
  have eqb : 2^(s-1)*(2*C)=A := by
    dsimp [A,B]; rw [←mul_assoc,←pow_succ,Nat.sub_add_cancel (by omega : 1≤s)]
  have low := (interval_basic hk hb hc).1.trans (Nat.pow_le_pow_left hlo k)
  have high := (interval_basic hk hhalf (by positivity : 0<2*C)).2
  rw [eqb] at high
  have high' := (Nat.pow_le_pow_left hhi.le k).trans_lt high
  change A^k+k*C*A^(k-1)≤x^k at low
  change x^k<A^k+(k+1)*(2*C)*A^(k-1) at high'
  have etop : 2^top=A^k := by dsimp [top,A,B,C]; rw [pow_mul,pow_add]
  have eT : 2^N=T := by dsimp [N,T,A,B,C]; rw [pow_add,pow_mul,pow_add]; ring
  have part : T*B=A^k := by
    have e : A^k=A^(k-1)*A := by rw [←pow_succ,Nat.sub_add_cancel (by omega : 1≤k)]
    rw [e]; change C*A^(k-1)*B=A^(k-1)*(B*C); ring
  have exp : top=N+s := by
    dsimp [top,N]; rw [show (s+d)*k=(s+d)*(k-1)+(s+d) by rw [←Nat.mul_succ,show (k-1).succ=k by omega]]; omega
  have small := double_small hk
  rw [show k*C*A^(k-1)=T*k by dsimp [T]; ring] at low
  rw [show (k+1)*(2*C)*A^(k-1)=T*(2*(k+1)) by dsimp [T]; ring] at high'
  have hk4 := Nat.mul_le_mul_left T (show 4≤k by omega)
  have hkB := Nat.mul_le_mul_left T (small.trans hb)
  rw [part] at hkB
  have hk2 := Nat.mul_le_mul_left T small
  have lo4 : 2^(N+2)≤x^k-2^top := by rw [pow_add,eT,etop]; norm_num; omega
  have hi2 : x^k-2^top<2^(N+k) := by rw [pow_add,eT,etop]; omega
  have topL : 2^top≤x^k := by rw [etop]; omega
  have topU : x^k<2^(top+1) := by rw [pow_succ',etop]; omega
  let v := Nat.log 2 (x^k-2^top)
  have pos : 0<x^k-2^top := (Nat.two_pow_pos _).trans_le lo4
  have lower : N+2≤v := (Nat.le_log_iff_pow_le (by decide) pos.ne').mpr lo4
  have upper : v<N+k := Nat.log_lt_of_lt_pow pos.ne' hi2
  have gap := top_gap_divisible (by omega : 1<k) sh topL topU
    (Nat.pow_log_le_self 2 pos.ne') (Nat.lt_pow_succ_log_self (by decide : 1<2) _)
  change k ∣ top-v at gap
  have dv := Nat.dvd_sub bot gap
  rw [show s-1-(top-v)=v-N-1 by omega] at dv
  have ff := Nat.le_of_dvd (by omega) dv
  omega

/-- The exact registered conjecture holds at every exponent after multiplication by
any power of two, whenever the odd part has matching outer bit gaps of length s≥2. -/
theorem registered_free_edges {x s d u k y : ℕ} (j : ℕ) (hs : 2≤s) (hk : 1<k)
    (hu : Odd u) (hx : x=2^s*u+1) (hlo : 2^s*2^d+2^d≤x)
    (hhi : x<2^s*2^d+2*2^d) : OMA.S_oeis_a163511.a ((2^j*x)^k) ≠ y^k := by
  have hpos : 0<x := by omega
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
      exact free_edges_exclude hs h5 od hu hx hlo hhi sh

end BitPowers
#print axioms BitPowers.registered_free_edges
