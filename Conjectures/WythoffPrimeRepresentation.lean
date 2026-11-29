import Conjectures.WythoffPrimitiveRows
import Mathlib.NumberTheory.Rayleigh

/-! Every positive integer has a unique position in the Wythoff array.
After adding one to every entry, each row starts in the upper Beatty
sequence and advances by the lower Beatty map. Rayleigh's theorem
therefore supplies a unique predecessor until the first column is reached.
-/
namespace Conjectures.Wythoff
open scoped goldenRatio symmDiff
noncomputable section

private def upper (n : ℕ) := n + beat n

private theorem strictBeat : StrictMono beat := by
  apply strictMono_nat_of_lt_succ
  intro n
  have h₁ := beat_lower n
  have h₂ := beat_upper (n+1)
  have hφ := Real.one_lt_goldenRatio
  push_cast at h₂
  by_contra! h
  have h' : (beat (n+1):ℝ) ≤ beat n := by exact_mod_cast h
  linarith

private theorem beat_grows {n : ℕ} (hn : 2 ≤ n) : n < beat n := by
  have grow : ∀ i : ℕ, i+2 < beat (i+2) := by
    intro i
    induction i with
    | zero =>
      have := beat_upper 2
      norm_num at this
      have := golden_bounds.1
      by_contra! h
      have h' : (beat 2:ℝ) ≤ 2 := by exact_mod_cast h
      linarith
    | succ i ih =>
      have h : beat (i+2) < beat (i+1+2) := strictBeat (by omega)
      omega
  simpa [Nat.sub_add_cancel hn] using grow (n-2)

private theorem beat_identities (n : ℕ) (hn : 0<n) :
    beat (upper n) = n+2*beat n ∧ beat (beat n)+1=n+beat n := by
  let e : ℝ := n*φ-beat n
  have he₀ : 0 < e := by
    have hi := (Real.goldenRatio_irrational.natCast_mul hn.ne').ne_nat (beat n)
    exact sub_pos.mpr (lt_of_le_of_ne (beat_lower n) (Ne.symm hi))
  have he₁ : e < 1 := by dsimp [e]; linarith [beat_upper n]
  have hφ := golden_bounds
  have es : (n:ℝ)*φ=beat n+e := by dsimp [e];ring
  have id : (beat n:ℝ)*φ = n + beat n - (φ-1)*e := by
    dsimp [e]; nlinarith only [show (n:ℝ)*φ^2 = n*(φ+1) by rw [Real.goldenRatio_sq]]
  have hprod : 0<(φ-1)*e := mul_pos (by linarith) he₀
  have hup : (φ-1)*e<1 := by nlinarith [mul_pos (show 0<φ-1 by linarith) (sub_pos.mpr he₁)]
  have hpos : 0<(2-φ)*e := mul_pos (by linarith) he₀
  have hupp : (2-φ)*e<1 := by nlinarith [mul_pos (show 0<2-φ by linarith) (sub_pos.mpr he₁)]
  constructor
  · unfold beat upper
    apply (Nat.floor_eq_iff (by positivity)).mpr
    change ((n+2*beat n:ℕ):ℝ) ≤ ((n+beat n:ℕ):ℝ)*φ ∧ ((n+beat n:ℕ):ℝ)*φ < ((n+2*beat n:ℕ):ℝ)+1
    push_cast
    constructor <;> nlinarith only [id,es,hpos,hupp]
  · have b : beat (beat n) = n+beat n-1 := by
      unfold beat at ⊢
      apply (Nat.floor_eq_iff (by positivity)).mpr
      change ((n+beat n-1:ℕ):ℝ) ≤ (beat n:ℝ)*φ ∧ (beat n:ℝ)*φ < ((n+beat n-1:ℕ):ℝ)+1
      rw [Nat.cast_sub (by omega)]
      push_cast
      constructor <;> linarith
    omega

private def label (r c : ℕ) := row (r+1) (c+1)+1

private theorem first_label (r : ℕ) : label r 0 = upper (r+1) := by
  simp [label,row,upper,Nat.fib_add_two];omega

private theorem label_step (r c : ℕ) : label r (c+1)=beat (label r c) := by
  induction c with
  | zero =>
    rw [first_label,(beat_identities _ (Nat.succ_pos _)).1]
    simp [label,row,Nat.fib_add_two];omega
  | succ c ih =>
    have id := (beat_identities (label r c) (by simp [label])).2
    rw [← ih] at id
    have h : label r (c+1+1)+1 = label r c + label r (c+1) := by
      change row (r+1) ((c+1)+2)+1+1 = _; rw [row_next]; unfold label; omega
    omega

private theorem dichotomy (v : ℕ) (hv : 0<v) :
    ( (∃ n : ℕ, 0<n ∧ beat n=v) ∧ ¬∃ n : ℕ, 0<n ∧ upper n=v ) ∨
    ( (∃ n : ℕ, 0<n ∧ upper n=v) ∧ ¬∃ n : ℕ, 0<n ∧ beat n=v ) := by
  have conj (x : ℝ) (h : 1 < x) (hs : x^2=x+1) : Real.HolderConjugate x (x+1) := by
    apply Real.holderConjugate_iff.mpr
    refine ⟨h,?_⟩
    field_simp [show x≠0 by linarith,show x+1≠0 by linarith]
    nlinarith
  have hc := conj φ Real.one_lt_goldenRatio Real.goldenRatio_sq
  have sam (a : ℝ) (ha : 0≤a) (f : ℕ → ℕ)
      (hf : ∀ n, f n=⌊(n:ℝ)*a⌋₊) :
      ((v:ℤ)∈{beattySeq a k | k>0}) ↔ ∃ n : ℕ, 0<n ∧ f n=v := by
    constructor
    · rintro ⟨k,hk,he⟩
      lift k to ℕ using hk.le
      refine ⟨k,by omega,?_⟩
      rw [hf]
      apply Int.ofNat_inj.mp
      rw [Int.natCast_floor_eq_floor (by positivity)]
      simpa [beattySeq] using he
    · rintro ⟨n,hn,he⟩
      refine ⟨(n:ℤ),by omega,?_⟩
      change ⌊((n:ℤ):ℝ)*a⌋ = (v:ℤ)
      rw [Int.cast_natCast,← Int.natCast_floor_eq_floor (by positivity),← hf,he]
  have part := Irrational.beattySeq_symmDiff_beattySeq_pos hc Real.goldenRatio_irrational
  have mem : (v:ℤ) ∈ {beattySeq φ k | k>0} ∆ {beattySeq (φ+1) k | k>0} := by rw [part];change (0:ℤ)<v;exact_mod_cast hv
  rw [Set.mem_symmDiff,sam φ Real.goldenRatio_pos.le beat (fun _ => rfl),
    sam (φ+1) (by positivity) upper (fun n => by
      unfold upper beat
      rw [mul_add,mul_one,Nat.floor_add_natCast (by positivity)];omega)] at mem
  exact mem

private theorem label_ge (r c : ℕ) : 2≤label r c := by
  induction c with
  | zero =>
    rw [first_label];unfold upper
    have h : beat 0 < beat (r+1) := strictBeat (by omega)
    have hz : beat 0 = 0 := by simp [beat]
    omega
  | succ c ih => rw [label_step];exact (beat_grows ih).le.trans' ih

private theorem label_inj {r c s d : ℕ} (h : label r c = label s d) : r=s ∧ c=d := by
  induction c generalizing d with
  | zero =>
    cases d with
    | zero =>
      rw [first_label,first_label] at h
      have hh : StrictMono upper := by intro a b hab;unfold upper;have := strictBeat hab;omega
      have := hh.injective h;omega
    | succ d =>
      rw [first_label,label_step] at h
      have ha : ∃ n : ℕ, 0<n ∧ upper n=upper (r+1) := ⟨r+1,by omega,rfl⟩
      have hb : ∃ n : ℕ, 0<n ∧ beat n=upper (r+1) := ⟨label s d,by have := label_ge s d;omega,h.symm⟩
      rcases dichotomy (upper (r+1)) (by unfold upper;omega) with z|z
      · exact (z.2 ha).elim
      · exact (z.2 hb).elim
  | succ c ih =>
    cases d with
    | zero =>
      rw [label_step,first_label] at h
      have ha : ∃ n : ℕ, 0<n ∧ upper n=upper (s+1) := ⟨s+1,by omega,rfl⟩
      have hb : ∃ n : ℕ, 0<n ∧ beat n=upper (s+1) := ⟨label r c,by have := label_ge r c;omega,h⟩
      rcases dichotomy (upper (s+1)) (by unfold upper;omega) with z|z
      · exact (z.2 ha).elim
      · exact (z.2 hb).elim
    | succ d =>
      rw [label_step,label_step] at h
      obtain ⟨hr,hd⟩ := ih (strictBeat.injective h)
      exact ⟨hr,by omega⟩

private theorem label_surj (v : ℕ) (hv : 2≤v) : ∃ r c, label r c=v := by
  induction v using Nat.strong_induction_on with
  | h v ih =>
    rcases dichotomy v (by omega) with h|h
    · obtain ⟨n,hn,he⟩ := h.1
      have hn₂ : 2≤n := by
        by_contra! bad
        have : n=1 := by omega
        subst n
        have hh := beat_lower 1
        norm_num at hh
        have hφ := golden_bounds.2
        have hz : (2:ℝ) ≤ beat 1 := by exact_mod_cast (show 2≤beat 1 by omega)
        linarith
      obtain ⟨r,c,hc⟩ := ih n (he ▸ beat_grows hn₂) hn₂
      exact ⟨r,c+1,by rw [label_step,hc,he]⟩
    · obtain ⟨n,hn,he⟩ := h.1
      exact ⟨n-1,0,by rw [first_label,show n-1+1=n by omega,he]⟩

/-- Every positive integer occurs exactly once in the positive Wythoff array. -/
theorem unique_wythoff_position (v : ℕ) (hv : 0<v) :
    ∃! index : ℕ × ℕ, 0 < index.1 ∧ 0 < index.2 ∧ row index.1 index.2 = v := by
  obtain ⟨r,c,h⟩ := label_surj (v+1) (by omega)
  refine ⟨(r+1,c+1),⟨by simp,by simp,by simpa [label] using h⟩,?_⟩
  rintro ⟨n,k⟩ ⟨hn,hk,he⟩
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by exact hn.ne')
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by exact hk.ne')
  obtain ⟨h₁,h₂⟩ := @label_inj n k r c (by rw [h];simpa [label] using he)
  simpa [h₁,h₂]

end
end Conjectures.Wythoff
