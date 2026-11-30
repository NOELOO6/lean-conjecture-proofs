import Conjectures.CypressOperators

namespace Conjectures.KurkovCypress
open Finset Polynomial

/-- Evaluate the coefficient list read from its prescribed highest degree downwards. -/
def backwards : ℕ → Polynomial ℕ → ℚ → ℚ
  | 0, p, _ => p.coeff 0
  | n+1, p, x => (p.coeff (n+1) : ℚ) + x * backwards n p x

lemma backwards_add (n : ℕ) (p q : Polynomial ℕ) (x : ℚ) :
    backwards n (p+q) x = backwards n p x + backwards n q x := by
  induction n with
  | zero => simp [backwards]
  | succ n ih => simp [backwards, ih]; ring

lemma cxp_succ (c : ℕ) (p : Polynomial ℕ) (k : ℕ) :
    (C c * X * p).coeff (k+1) = c * p.coeff k := by
  rw [mul_assoc, coeff_C_mul]
  simp

lemma backwards_cxp (n c : ℕ) (p : Polynomial ℕ) (x : ℚ) :
    backwards (n+1) (C c * X * p) x = c * backwards n p x := by
  induction n with
  | zero => simp [backwards, cxp_succ, mul_assoc, coeff_C_mul]
  | succ n ih =>
    rw [backwards, cxp_succ, Nat.cast_mul, ih, backwards]
    ring

lemma normal_split (v : List Bool) :
    ∃ g u, v = List.replicate g false ++ u ∧ (u = [] ∨ ∃ t, u = true::t) := by
  induction v with
  | nil => exact ⟨0,[],rfl,Or.inl rfl⟩
  | cons b v ih =>
    cases b
    · obtain ⟨g,u,he,hn⟩ := ih
      exact ⟨g+1,u,by rw [he, List.replicate_succ, List.cons_append],hn⟩
    · exact ⟨0,true::v,rfl,Or.inr ⟨v,rfl⟩⟩

lemma prefix_length (g : ℕ) (u : List Bool) (h : u = [] ∨ ∃ t, u = true::t) :
    ((List.replicate g false ++ u).takeWhile (!·)).length = g := by
  induction g with
  | zero => rcases h with rfl|⟨t,rfl⟩ <;> simp
  | succ g ih =>
    rw [List.replicate_succ, List.cons_append]
    change ((List.replicate g false ++ u).takeWhile (!·)).length + 1 = g+1
    rw [ih]

lemma fill_prefix (g : ℕ) (u : List Bool) (h : u = [] ∨ ∃ t, u = true::t) :
    fill (List.replicate g false ++ u) = List.replicate g false ++ fillRun u := by
  induction g with
  | zero => rcases h with rfl|⟨t,rfl⟩ <;> rfl
  | succ g ih => simp [List.replicate_succ, fill, ih]

@[simp] lemma fillRun_length (u : List Bool) : (fillRun u).length = u.length := by
  induction u with
  | nil => rfl
  | cons b u ih => cases b <;> simp [fillRun, ih]

@[simp] lemma fill_length (v : List Bool) : (fill v).length = v.length := by
  induction v with
  | nil => rfl
  | cons b v ih => cases b <;> simp [fill, ih]

lemma fillRun_count (u : List Bool) (h : false ∈ u) :
    (fillRun u).count true = u.count true+1 := by
  induction u with
  | nil => simp at h
  | cons b u ih => cases b <;> simp_all [fillRun, List.count_cons]

lemma fillRun_same (u : List Bool) (h : false ∉ u) : fillRun u = u := by
  induction u with
  | nil => rfl
  | cons b u ih => cases b <;> simp_all [fillRun]

lemma fill_count_le (v : List Bool) : (fill v).count true ≤ v.count true+1 := by
  obtain ⟨g,u,rfl,hn⟩ := normal_split v
  rw [fill_prefix _ _ hn]
  by_cases h : false ∈ u
  · simp [List.count_replicate, fillRun_count u h]
  · simp [List.count_replicate, fillRun_same u h]

lemma row_coeff_high (d : ℕ) (v : List Bool) (hv : v.length ≤ d)
    (k : ℕ) (hk : v.count true+1 < k) : (row d v).coeff k = 0 := by
  induction d generalizing v k with
  | zero =>
    have : v = [] := List.length_eq_zero_iff.mp (by omega)
    subst v
    simp at hk
    simp [row, coeff_one, coeff_X, show k ≠ 0 by omega, show k ≠ 1 by omega, show 1 ≠ k by omega]
  | succ d ih =>
    cases v with
    | nil =>
      simp at hk
      simp [row, coeff_one, coeff_X, show k ≠ 0 by omega, show k ≠ 1 by omega, show 1 ≠ k by omega]
    | cons b v =>
      have hv' : v.length ≤ d := by simpa using hv
      cases b
      · apply ih _ hv' k
        simpa using hk
      · simp only [List.count_cons_self] at hk
        obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k≠0 by omega)
        have h1 := ih v hv' j (by omega)
        have h2 := ih (fill v) (by simpa using hv') (j+1) (by have := fill_count_le v; omega)
        simp only [row, coeff_add, cxp_succ, h1, h2, mul_zero, add_zero]

def wordValue (w : List Bool) (x : ℕ) := process (w++[true]) (fun _=>1) x

lemma value_zeros (g : ℕ) (u : List Bool) (x : ℕ) :
    wordValue (List.replicate g false ++ u) x = wordValue u x := by
  simp only [wordValue, List.append_assoc, process_append (List.replicate g false), process_zeros]

lemma value_step (g : ℕ) (u : List Bool) (x : ℕ) :
    wordValue (true :: (List.replicate g false ++ u)) x =
      process (u++[true]) (fun z : ℕ => (z:ℚ)) x + ((g:ℚ)+1)*wordValue u x := by
  simp only [wordValue, List.cons_append, process, List.append_assoc,
    process_append (List.replicate g false), process_zeros]
  have he : (fun z : ℕ => partialSum (fun _=>1) (z+g)) =
      fun z : ℕ => (z:ℚ) + ((g:ℚ)+1)*1 := by funext z; simp [partialSum]; ring
  rw [he, process_add, process_scale]

lemma value_filled (u : List Bool) (h : false ∈ u) (x : ℕ) :
    process (u++[true]) (fun z : ℕ => (z:ℚ)) x = wordValue (fillRun u) x := by
  rw [wordValue, process_append, process_append, ←J_zero, ←H_zero, fill_process u h 0]

lemma length_ones (u : List Bool) (h : false ∉ u) : u.length = u.count true := by
  induction u with
  | nil => rfl
  | cons b u ih => cases b <;> simp_all [List.count_cons]

lemma value_unfilled (u : List Bool) (h : false ∉ u) (x : ℕ) :
    ((u.count true:ℚ)+2)*process (u++[true]) (fun z : ℕ => (z:ℚ)) x =
      (x:ℚ)*wordValue u x := by
  have hh := ones_process (u++[true]) (by simp [h]) 0
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add,
    length_ones u h] at hh
  have he := J_ratio (u.count true+1) x
  rw [←hh.1, ←hh.2, J_zero, H_zero] at he
  unfold wordValue
  push_cast at he
  linear_combination he

end Conjectures.KurkovCypress
