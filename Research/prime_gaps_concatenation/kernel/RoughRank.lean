import BigBuffers
namespace FiroozCount.RoughRank
def source (P : ℕ → Prop) (gen : ℕ → ℕ) (w cap : ℕ) :=
  ∀ j i : ℕ, i<w → j*w+i<cap → ((gen j).testBit i = true ↔ P (j*w+i))

theorem leaf_rank {P : ℕ → Prop} [DecidablePred P] {gen : ℕ → ℕ} {w cap : ℕ} (sound : source P gen w cap)
    (bound : w≤524288) (j k : ℕ) (within : k≤w) (safe : j*w+k≤cap) :
    Nat.count P (j*w+k) = Nat.count P (j*w) + rankPrefix (gen j) k := by
  rw [rankPrefix_spec _ _ (within.trans bound)]
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    have prev := ih (by omega) (by omega)
    rw [show j*w+(k+1)=j*w+k+1 by omega,Nat.count_succ]
    have eq := sound j k (by omega) (by omega)
    have one : (if P (j*w+k) then 1 else 0) = ((gen j).testBit k).toNat := by
      by_cases prime : P (j*w+k)
      · simp [prime,eq.mpr prime]
      · have z : (gen j).testBit k = false := by cases e : (gen j).testBit k <;> simp_all
        simp [prime,z]
    simp only [ones,Finset.sum_range_succ] at prev ⊢
    omega

theorem tree_total {P : ℕ → Prop} [DecidablePred P] {gen : ℕ → ℕ} {w cap : ℕ} (sound : source P gen w cap)
    (bound : w≤524288) (d j : ℕ) (safe : (j+1)*(2^d*w)≤cap) :
    Nat.count P ((j+1)*(2^d*w)) =
      Nat.count P (j*(2^d*w)) + (build gen w d j).total w := by
  induction d generalizing j with
  | zero =>
    simp only [pow_zero,one_mul] at safe ⊢
    rw [Nat.add_mul,Nat.one_mul] at safe ⊢
    exact leaf_rank sound bound j w le_rfl safe
  | succ d ih =>
    let h := 2^d*w
    have dbl : 2^(d+1)*w = 2*h := by simp [h,pow_succ]; ring
    rw [dbl] at safe ⊢
    have le : (2*j+1)*h ≤ (j+1)*(2*h) := by nlinarith
    have a := ih (2*j) (le.trans safe)
    have last : (2*j+1+1)*h = (j+1)*(2*h) := by ring
    have b := ih (2*j+1) (last ▸ safe)
    change Nat.count P ((2*j+1)*h) = Nat.count P ((2*j)*h) + _ at a
    change Nat.count P ((2*j+1+1)*h) = Nat.count P ((2*j+1)*h) + _ at b
    rw [last,a,show 2*j*h=j*(2*h) by ring] at b
    simpa only [build,RankTree.total,Nat.add_assoc] using b

theorem tree_prefix {P : ℕ → Prop} [DecidablePred P] {gen : ℕ→ℕ} {w cap : ℕ} (sound : source P gen w cap)
    (bound : w≤524288) (d j k : ℕ) (fit : k≤2^d*w) (safe : j*(2^d*w)+k≤cap) :
    Nat.count P (j*(2^d*w)+k) =
      Nat.count P (j*(2^d*w)) + RankTree.rankAt w d (build gen w d j) k := by
  induction d generalizing j k with
  | zero =>
    simp only [pow_zero,one_mul] at fit safe ⊢
    exact leaf_rank sound bound j k fit safe
  | succ d ih =>
    let h := 2^d*w
    have dbl : 2^(d+1)*w = 2*h := by simp [h,pow_succ]; ring
    have first : (2*j)*h = j*(2*h) := by ring
    have mid : (2*j+1)*h=j*(2*h)+h := by ring
    rw [dbl] at fit safe ⊢
    rw [build,RankTree.rankAt]
    by_cases small : k≤h
    · rw [if_pos small]
      have left := ih (2*j) k small (first ▸ safe)
      simpa only [←first] using left
    · rw [if_neg small]
      have total := tree_total sound bound d (2*j) (by change (2*j+1)*h≤cap;rw [mid];omega)
      have endp : (2*j+1)*h+(k-h)=j*(2*h)+k := by rw [mid];omega
      have right := ih (2*j+1) (k-h) (by omega) (endp ▸ safe)
      change Nat.count P ((2*j+1)*h) = Nat.count P ((2*j)*h) + _ at total
      change Nat.count P ((2*j+1)*h+(k-h)) = Nat.count P ((2*j+1)*h) + _ at right
      rw [endp,total,first,Nat.add_assoc] at right
      exact right

def roughBits (w base : ℕ) (rows : List (ℕ×ℕ)) :=
  (2^w-1) ^^^ (mark (base+1) rows % 2^w)

theorem rough_bits_spec {w y base i : ℕ} (seven : 7≤y) (within : i<w) :
    (roughBits w base (rowsOf w y)).testBit i ↔ (base+i+1).Coprime y.factorial := by
  have mask := mark_spec (base:=base+1) within (listPrimes y)
    (fun p h => ((mem_listPrimes seven).mp h).1.pos)
  change (mark (base+1) (rowsOf w y)).testBit i ↔ _ at mask
  have rel : (¬ ∃ p ∈ listPrimes y, p ∣ base+1+i) ↔ (base+i+1).Coprime y.factorial := by
    have e : base+1+i=base+i+1 := by omega
    rw [e]
    constructor
    · intro h
      apply Nat.coprime_of_dvd
      intro p prime pn pf
      exact h ⟨p,(mem_listPrimes seven).mpr ⟨prime,prime.dvd_factorial.mp pf⟩,pn⟩
    · rintro cop ⟨p,mem,d⟩
      obtain ⟨prime,le⟩ := (mem_listPrimes seven).mp mem
      exact prime.coprime_iff_not_dvd.mp (cop.coprime_dvd_left d) (prime.dvd_factorial.mpr le)
  simpa only [roughBits,Nat.testBit_xor,Nat.testBit_mod_two_pow,Nat.testBit_two_pow_sub_one,
    within,decide_true,Bool.true_and,Bool.true_xor,Bool.not_eq_true',Bool.not_eq_true,← mask] using rel

theorem phi_count (x f : ℕ) :
    phi x f = Nat.count (fun i => (i+1).Coprime f) x := by
  induction x with
  | zero => simp [phi_zero]
  | succ x ih => rw [phi_succ,ih,Nat.count_succ]

theorem rough_oracle {g : ℕ→ℕ} {w d y limit : ℕ} {tree : RankTree}
    (bits : source (fun i => (i+1).Coprime y.factorial) g w limit)
    (bound : w≤524288) (fit : limit≤2^d*w) (eq : tree=build g w d 0)
    (n : ℕ) (hn : n≤limit) :
    tree.rankAt w d n = phi n y.factorial := by
  rw [phi_count]
  have h := tree_prefix bits bound d 0 n (hn.trans fit) (by simpa using hn)
  simpa only [Nat.zero_mul,Nat.zero_add,Nat.count_zero,eq] using h.symm

end FiroozCount.RoughRank
#print axioms FiroozCount.RoughRank.rough_oracle
