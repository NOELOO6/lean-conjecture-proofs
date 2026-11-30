import Conjectures.LargeRecordArithmetic

namespace Conjectures.LargeRecords

/-- The exponent choices prove the integer and divisor count simultaneously. -/
inductive Values : List (ℕ × ℕ) → ℕ → ℕ → Prop
  | nil : Values [] 1 1
  | cons {p maxE e n d : ℕ} {ps} (he : e ≤ maxE) (h : Values ps n d) :
      Values ((p,maxE)::ps) (p^e*n) ((e+1)*d)

theorem values_of_factors (ps : List (ℕ × ℕ)) (n : ℕ) (hn : 0 < n)
    (primes : ∀ s ∈ ps, Nat.Prime s.1)
    (cover : ∀ q ∈ n.primeFactors, q ∈ ps.map Prod.fst)
    (bounds : ∀ s ∈ ps, n.factorization s.1 ≤ s.2) : Values ps n (tau n) := by
  induction ps generalizing n with
  | nil =>
    have hf : n.primeFactors = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun q hq => by
      simpa using cover q hq
    have he := Nat.primeFactors_eq_empty.mp hf
    have : n = 1 := by omega
    subst n
    simpa [tau] using Values.nil
  | cons s ss ih =>
    obtain ⟨p,cap⟩ := s
    have hp : p.Prime := primes (p,cap) (by simp)
    let e := n.factorization p
    let v := n / p^e
    have eqn : p^e*v=n := Nat.ordProj_mul_ordCompl_eq_self n p
    have hv : 0<v := Nat.ordCompl_pos p hn.ne'
    have hd : v∣n := Nat.ordCompl_dvd n p
    have hc : p.Coprime v := Nat.coprime_ordCompl hp hn.ne'
    have cover' (q : ℕ) (hq : q ∈ v.primeFactors) : q ∈ ss.map Prod.fst := by
      have orig := cover q (Nat.primeFactors_mono hd hn.ne' hq)
      have ne : q ≠ p := by
        intro eq
        subst q
        exact (hp.coprime_iff_not_dvd.mp hc) (Nat.dvd_of_mem_primeFactors hq)
      simpa [ne] using orig
    have facle : v.factorization ≤ n.factorization :=
      (Nat.factorization_le_iff_dvd hv.ne' hn.ne').2 hd
    have rest := ih v hv (fun t ht => primes t (List.mem_cons_of_mem _ ht)) cover'
      (fun t ht => (facle t.1).trans (bounds t (List.mem_cons_of_mem _ ht)))
    have repr := Values.cons (p := p) (bounds (p,cap) (by simp)) rest
    rw [← eqn]
    rw [tau_prime_pow_mul hp hc e]
    exact repr

/-- Visit exponent vectors. A zero cutoff allows all products. -/
def sweep (limit : ℕ) (test : ℕ → ℕ → Bool) : List (ℕ × ℕ) → ℕ → ℕ → Bool
  | [], u, d => test u d
  | (p,maxE)::ps, u, d => (List.range (maxE+1)).all fun e =>
      let v := u*p^e
      if limit=0 ∨ v≤limit then sweep limit test ps v (d*(e+1)) else true

theorem sweep_sound {limit : ℕ} {test : ℕ → ℕ → Bool} {ps n d}
    (rep : Values ps n d) (u w : ℕ) (hu : 0<u) (positive : 0<n)
    (hlim : limit=0 ∨ u*n≤limit) (checked : sweep limit test ps u w=true) :
    test (u*n) (w*d) = true := by
  induction rep generalizing u w with
  | nil => simpa [sweep] using checked
  | @cons p cap e n d ps he rest ih =>
    have hn : 0<n := by
      by_cases hn0 : n=0
      · rw [hn0, Nat.mul_zero] at positive
        exact ((Nat.lt_irrefl 0) positive).elim
      · exact Nat.pos_of_ne_zero hn0
    have hq : 0<p^e := by
      by_cases hzero : p^e=0
      · rw [hzero, Nat.zero_mul] at positive
        exact ((Nat.lt_irrefl 0) positive).elim
      · exact Nat.pos_of_ne_zero hzero
    have hl : limit=0 ∨ u*p^e≤limit := by
      rcases hlim with h|h
      · exact Or.inl h
      · apply Or.inr
        exact (Nat.le_mul_of_pos_right _ hn).trans (by simpa [Nat.mul_assoc] using h)
    have hh := List.all_eq_true.mp checked e (List.mem_range.mpr (by omega))
    simp only [if_pos hl] at hh
    have rr := ih (u*p^e) (w*(e+1)) (Nat.mul_pos hu hq) hn
      (by simpa [Nat.mul_assoc] using hlim) hh
    simpa [Nat.mul_assoc] using rr

theorem verify_values {limit : ℕ} {test : ℕ → ℕ → Bool} {ps n d}
    (rep : Values ps n d) (hn : 0<n) (hl : limit=0 ∨ n≤limit)
    (checked : sweep limit test ps 1 1 = true) : test n d = true := by
  simpa using sweep_sound rep 1 1 (by decide) hn (by simpa using hl) checked

/-- A compact certificate for the divisor count of an explicitly factored integer. -/
def factored : List (ℕ × ℕ) → ℕ × ℕ
  | [] => (1,1)
  | (p,e)::ps => let v := factored ps; (p^e*v.1,(e+1)*v.2)

def factorsOK : List (ℕ × ℕ) → Bool
  | [] => true
  | (p,_)::ps => decide (Nat.Prime p ∧ p.Coprime (factored ps).1) && factorsOK ps

theorem factored_correct {ps} (ok : factorsOK ps = true) :
    0 < (factored ps).1 ∧ tau (factored ps).1 = (factored ps).2 := by
  induction ps with
  | nil => decide
  | cons head ps ih =>
    obtain ⟨p,e⟩ := head
    simp only [factorsOK, Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨hp,hc⟩ := ok.1
    obtain ⟨hpos,heq⟩ := ih ok.2
    simp only [factored]
    exact ⟨Nat.mul_pos (pow_pos hp.pos _) hpos,
      (tau_prime_pow_mul hp hc e).trans (congrArg ((e+1)*·) heq)⟩

/-- Comparison tree. Each node stores an explicit positive integer and its divisor count. -/
inductive Table where
  | empty
  | node (row : ℕ × ℕ) (left right : Table)
deriving Inhabited

def Table.rows : Table → List (ℕ × ℕ)
  | .empty => []
  | .node a l r => a :: (l.rows ++ r.rows)

/-- Accept an exact row or exhibit a smaller integer with a strictly greater divisor count. -/
def Table.test : Table → ℕ → ℕ → Bool
  | .empty, _, _ => false
  | .node (x,v) l r, n, d =>
    if n=x then decide (d=v) else if n<x then l.test n d else if d<v then true else r.test n d

theorem Table.test_sound {t : Table} {n d : ℕ} (h : t.test n d=true) :
    (n,d) ∈ t.rows ∨ ∃ a ∈ t.rows, a.1<n ∧ d<a.2 := by
  induction t with
  | empty => simp [Table.test] at h
  | node row l r lh rh =>
    obtain ⟨x,v⟩ := row
    simp only [Table.test] at h
    split_ifs at h with eq lt small
    · have ed := of_decide_eq_true h
      subst n; subst d
      simp [Table.rows]
    · rcases lh h with hit|⟨a,ha,ha1,ha2⟩
      · exact Or.inl (by simp [Table.rows,hit])
      · exact Or.inr ⟨a,by simp [Table.rows,ha],ha1,ha2⟩
    · exact Or.inr ⟨(x,v),by simp [Table.rows],by omega,small⟩
    · rcases rh h with hit|⟨a,ha,ha1,ha2⟩
      · exact Or.inl (by simp [Table.rows,hit])
      · exact Or.inr ⟨a,by simp [Table.rows,ha],ha1,ha2⟩

/-- A weak record accepted by a tree of genuine comparison rows must itself occur in the tree. -/
theorem Table.record_mem {t : Table} {n : ℕ} (hn : Record n)
    (correct : ∀ a ∈ t.rows, 0<a.1 ∧ tau a.1=a.2) (h : t.test n (tau n) = true) :
    (n,tau n) ∈ t.rows := by
  rcases t.test_sound h with hit|⟨a,ha,hlt,hd⟩
  · exact hit
  · obtain ⟨hp,he⟩ := correct a ha
    have hh := hn.2 a.1 hp hlt
    omega

/-- A row carries a prime factorization for independent arithmetic verification. -/
inductive CertifiedTable where
  | empty
  | node (n d : ℕ) (factors : List (ℕ × ℕ)) (left right : CertifiedTable)

def CertifiedTable.table : CertifiedTable → Table
  | .empty => .empty
  | .node n d _ l r => .node (n,d) l.table r.table

def CertifiedTable.valid : CertifiedTable → Bool
  | .empty => true
  | .node n d f l r => factorsOK f && decide (factored f = (n,d)) && l.valid && r.valid

theorem CertifiedTable.correct {s : CertifiedTable} (ok : s.valid=true) :
    ∀ a ∈ s.table.rows, 0<a.1 ∧ tau a.1=a.2 := by
  induction s with
  | empty => simp [table,Table.rows]
  | node n d f l r ihl ihr =>
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at ok
    intro a ha
    simp only [table, Table.rows, List.mem_cons, List.mem_append] at ha
    rcases ha with he|hl|hr
    · subst a
      have h := factored_correct ok.1.1.1
      rwa [ok.1.1.2] at h
    · exact ihl ok.1.2 a hl
    · exact ihr ok.2 a hr

end Conjectures.LargeRecords
