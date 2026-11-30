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

/-- Check trial divisors in blocks to keep kernel reduction shallow for eight-digit primes. -/
def trialPrime (p : ℕ) : Bool :=
  decide (2 ≤ p) && (List.range (p.sqrt / 64 + 1)).all fun block =>
    (List.range 64).all fun i =>
      let d := 64 * block + i
      decide (d < 2 ∨ p.sqrt < d ∨ p % d ≠ 0)

theorem trialPrime_sound {p : ℕ} (h : trialPrime p = true) : p.Prime := by
  simp only [trialPrime, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨hp,checks⟩ := h
  refine Nat.prime_def_le_sqrt.mpr ⟨hp,?_⟩
  intro d hd hu hm
  have base := List.all_eq_true.mp checks (d/64) (List.mem_range.mpr (by omega))
  have part := of_decide_eq_true (List.all_eq_true.mp base (d%64) (List.mem_range.mpr (by omega)))
  have heq : 64 * (d/64) + d%64 = d := by omega
  change 64*(d/64)+d%64 < 2 ∨ p.sqrt < 64*(d/64)+d%64 ∨ p%(64*(d/64)+d%64) ≠ 0 at part
  rw [heq] at part
  have hdvd := Nat.mod_eq_zero_of_dvd hm
  omega

def factorsOK : List (ℕ × ℕ) → Bool
  | [] => true
  | (p,_)::ps => (trialPrime p && decide (p.Coprime (factored ps).1)) && factorsOK ps

theorem factored_correct {ps} (ok : factorsOK ps = true) :
    0 < (factored ps).1 ∧ tau (factored ps).1 = (factored ps).2 := by
  induction ps with
  | nil => decide
  | cons head ps ih =>
    obtain ⟨p,e⟩ := head
    simp only [factorsOK, Bool.and_eq_true, decide_eq_true_eq] at ok
    have hp := trialPrime_sound ok.1.1
    have hc := ok.1.2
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

/-- Either the row is exact, or its smaller integer has a strictly larger divisor count. -/
def Represents (a : ℕ × ℕ) (n d : ℕ) : Prop :=
  a = (n,d) ∨ a.1 < n ∧ d < a.2

theorem Table.representative {t : Table} {n d : ℕ} (ok : t.test n d = true) :
    ∃ a ∈ t.rows, Represents a n d := by
  rcases t.test_sound ok with h|⟨a,hm,hs⟩
  · exact ⟨(n,d),h,Or.inl rfl⟩
  · exact ⟨a,hm,Or.inr hs⟩

theorem Represents.trans {a b : ℕ × ℕ} {n d : ℕ} (h : Represents a b.1 b.2)
    (g : Represents b n d) : Represents a n d := by
  rcases g with he|⟨hlt,hgt⟩
  · subst b; exact h
  · rcases h with he|⟨hle,hge⟩
    · rw [he]; exact Or.inr ⟨hlt,hgt⟩
    · exact Or.inr ⟨hle.trans hlt,hgt.trans hge⟩

def Covers (L : ℕ) (ps : List (ℕ × ℕ)) (t : Table) : Prop :=
  ∀ {n d}, Values ps n d → n ≤ L → ∃ a ∈ t.rows, Represents a n d

def oneRow : Table := .node (1,1) .empty .empty

theorem covers_nil (L : ℕ) : Covers L [] oneRow := by
  intro n d h _
  cases h
  exact ⟨(1,1),by decide,Or.inl rfl⟩

/-- Test each surviving row from the previous primes with each admissible new exponent. -/
def stageOK (L p cap : ℕ) (old next : Table) : Bool :=
  old.rows.all fun a => (List.range (cap+1)).all fun e =>
    let n := p^e*a.1
    decide (L<n) || next.test n ((e+1)*a.2)

theorem covers_cons {L p cap : ℕ} {ps old next} (hp : 0<p) (prev : Covers L ps old)
    (ok : stageOK L p cap old next = true) : Covers L ((p,cap)::ps) next := by
  intro n d rep bound
  cases rep with
  | @cons _ _ e u w _ he hrest =>
    have hpos : 0<p^e := pow_pos hp e
    have hule : u≤p^e*u := Nat.le_mul_of_pos_left _ hpos
    obtain ⟨a,ha,har⟩ := prev hrest (hule.trans bound)
    have scaled : Represents (p^e*a.1,(e+1)*a.2) (p^e*u) ((e+1)*w) := by
      rcases har with rfl|⟨hlt,hgt⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Nat.mul_lt_mul_of_pos_left hlt hpos,Nat.mul_lt_mul_of_pos_left hgt (by omega)⟩
    have low : p^e*a.1≤L := by
      rcases scaled with heq|hs
      · exact (congrArg Prod.fst heq).le.trans bound
      · exact hs.1.le.trans bound
    have hv := List.all_eq_true.mp (List.all_eq_true.mp ok a ha) e (List.mem_range.mpr (by omega))
    have ht : next.test (p^e*a.1) ((e+1)*a.2) = true := by
      simpa [Nat.not_lt_of_ge low] using hv
    obtain ⟨b,hb,hr⟩ := Table.representative ht
    exact ⟨b,hb,Represents.trans (b := (p^e*a.1,(e+1)*a.2)) hr scaled⟩

theorem covered_record {L ps n t} (h : Record n) (v : Values ps n (tau n)) (hl : n≤L)
    (c : Covers L ps t) (correct : ∀ a ∈ t.rows, 0<a.1 ∧ tau a.1=a.2) :
    (n,tau n) ∈ t.rows := by
  obtain ⟨a,ha,he|hs⟩ := c v hl
  · rwa [he] at ha
  · obtain ⟨hp,he⟩ := correct a ha
    have bad := h.2 _ hp hs.1
    rw [he] at bad
    exact ((Nat.not_lt_of_ge bad) hs.2).elim

end Conjectures.LargeRecords
