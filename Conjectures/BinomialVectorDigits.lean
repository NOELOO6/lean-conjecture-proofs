import Conjectures.BinomialVectorModel

namespace Conjectures.BinomialVector

/-- Reinsert a recorded binary one, undoing a pass of the valuation loop. -/
def grow (N e : ℕ) := 2*N+2^e

lemma odd_node (n : ℕ) (hn : n ≠ 0) : ∃ e b : ℕ, n=2^e*(2*b+1) := by
  obtain ⟨e,m,⟨b,hb⟩,h⟩ := Nat.exists_eq_two_pow_mul_odd hn
  exact ⟨e,b,by simpa [hb,two_mul] using h⟩

lemma node_val (e b : ℕ) : padicValNat 2 (2^e*(2*b+1)) = e := by
  rw [padicValNat.mul (by positivity) (by positivity),padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2 ∣ 2*b+1),Nat.add_zero]

lemma node_next (e b : ℕ) : 2^e*(2*b+1)/2^(e+1)*2^e = 2^e*b := by
  rw [pow_succ,Nat.mul_div_mul_left _ _ (Nat.two_pow_pos _)]
  rw [show (2*b+1)/2=b by omega,Nat.mul_comm]

lemma vals_zero (f : ℕ) : vals f 0 = [] := by cases f <;> simp [vals]

theorem vals_spec (f n : ℕ) (hn : n ≤ f) :
    (vals f n).reverse.foldl grow 0 = n ∧
    (vals f n).Pairwise (· ≤ ·) ∧
    (∀ e ∈ vals f n, padicValNat 2 n ≤ e) := by
  induction f generalizing n with
  | zero =>
    have : n=0 := by omega
    subst n
    simp [vals]
  | succ f ih =>
    by_cases hz : n=0
    · subst n;simp [vals_zero]
    obtain ⟨e,b,rfl⟩ := odd_node n hz
    have hlt : 2^e*b < 2^e*(2*b+1) := Nat.mul_lt_mul_of_pos_left (by omega) (Nat.two_pow_pos _)
    obtain ⟨heval,hsort,hmin⟩ := ih (2^e*b) (by omega)
    have hbound : ∀ k ∈ vals f (2^e*b), e ≤ k := by
      intro k hk
      by_cases hb : b=0
      · simp [hb,vals_zero] at hk
      · have hh := hmin k hk
        rw [padicValNat.mul (by positivity) hb,padicValNat.prime_pow] at hh
        omega
    rw [vals,if_neg hz,node_val,node_next]
    refine ⟨?_,List.pairwise_cons.mpr ⟨hbound,hsort⟩,?_⟩
    · simp [List.reverse_cons,heval,grow];ring
    · intro k hk
      rcases List.mem_cons.mp hk with rfl|ht
      · rfl
      · exact hbound k ht

lemma drop_odd (a : ℕ → ℕ) (ho : ∀ n, a (2*n+1)=a n) (e b : ℕ) :
    a (2^e*(2*b+1)-1) = a (2*b) := by
  induction e with
  | zero => simp
  | succ e ih =>
    have hn : 0<2^e*(2*b+1) := by positivity
    have hh : 2^(e+1)*(2*b+1)-1=2*(2^e*(2*b+1)-1)+1 := by
      rw [show 2^(e+1)*(2*b+1)=2*(2^e*(2*b+1)) by ring];omega
    rw [hh,ho,ih]

end Conjectures.BinomialVector
