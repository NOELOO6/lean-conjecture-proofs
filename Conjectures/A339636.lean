/-
An infinite family of nonquotients of Cantor numbers

Can any member of Iuzhakov’s proposed infinite family be expressed as a quotient of two
positive ternary Cantor numbers?

For every k ≥ 0, the integer 23·3^(4k+3)−20 cannot be the quotient of two positive
integers with only 0 and 2 in their ternary expansions. Timofei Iuzhakov proved this
using a finite table of allowed carries. This Lean formalization checks every table
transition for all k and connects the table to the original integers by induction on
their remaining ternary digits.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A339636.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Digits.Lemmas

/-! # Iuzhakov’s exceptional family of ternary Cantor quotients -/

@[expose] public section
namespace Conjectures.CantorQuotients


/-- A Cantor number: a natural number whose base-3 digits are all `0` or `2`. -/
def IsCantor (x : ℕ) : Prop := 1 ∉ Nat.digits 3 x


/- The finite carry certificate is due to Timofei Iuzhakov,
"Ternary Cantor quotients", sections 7–9. We encode a tail directly by its
ternary digits and prove the obstruction by descent on the remaining tails. -/
private inductive Sparse : ℕ → Prop
  | zero : Sparse 0
  | append {n : ℕ} (hn : Sparse n) (b : ℕ) (hb : b ≤ 1) : Sparse (3*n+b)

private theorem sparse_split {n : ℕ} (h : Sparse n) : n%3 ≤ 1 ∧ Sparse (n/3) := by
  cases h with
  | zero => exact ⟨by decide,.zero⟩
  | @append n hn b hb =>
    have hmod : b%3=b := Nat.mod_eq_of_lt (by omega)
    have hdiv : b/3=0 := Nat.div_eq_of_lt (by omega)
    simpa [Nat.add_mod,Nat.mul_add_div,hmod,hdiv] using And.intro hb hn

private theorem sparse_div_pow {n : ℕ} (h : Sparse n) (m : ℕ) : Sparse (n/3^m) := by
  induction m with
  | zero => simpa using h
  | succ m ih => simpa [pow_succ,Nat.div_div_eq_div_mul] using (sparse_split ih).2

private theorem sparse_shift {n : ℕ} (h : Sparse n) (m : ℕ) : Sparse (3^m*n) := by
  induction m with
  | zero => simpa using h
  | succ m ih => simpa [pow_succ',Nat.mul_assoc] using Sparse.append ih 0 (by decide)

private theorem cantor_half (n : ℕ) (h : IsCantor n) : ∃ u, n=2*u ∧ Sparse u := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n=0
    · exact ⟨0,by omega,.zero⟩
    have hd := Nat.digits_def' (b:=3) (by decide) (n:=n) (Nat.pos_of_ne_zero hn)
    unfold IsCantor at h
    rw [hd] at h
    have ht : IsCantor (n/3) := fun ht => h (List.mem_cons_of_mem _ ht)
    have hb : n%3 ≠ 1 := fun he => h (by simp [he])
    obtain ⟨v,hv,hsp⟩ := ih (n/3) (Nat.div_lt_self (by omega) (by decide)) ht
    refine ⟨3*v+(n%3)/2,by omega,Sparse.append hsp _ (by omega)⟩

/-- Treat the first m ternary digits as binary bits for the carry table. -/
private def reg : ℕ → ℕ → ℕ
  | 0,_ => 0
  | m+1,z => z%3+2*reg m (z/3)

private theorem reg_lt (m : ℕ) {z : ℕ} (h : Sparse z) : reg m z < 2^m := by
  induction m generalizing z with
  | zero => simp [reg]
  | succ m ih =>
    obtain ⟨hb,hz⟩ := sparse_split h
    have := ih hz
    rw [reg,pow_succ]; omega

private theorem reg_extend (m z : ℕ) :
    reg (m+1) z=reg m z+2^m*((z/3^m)%3) := by
  induction m generalizing z with
  | zero => simp [reg]
  | succ m ih =>
    change z%3+2*reg (m+1) (z/3)=z%3+2*reg m (z/3)+2^(m+1)*((z/3^(m+1))%3)
    rw [ih,pow_succ 2,Nat.div_div_eq_div_mul,pow_succ' 3]
    ring

private theorem reg_shift (m z : ℕ) : reg m (3^m*z)=0 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [reg,pow_succ',Nat.mul_assoc,ih]

private def carry (m z x : ℕ) : ℤ := 23*(z:ℤ)-20*((z/3^m:ℕ):ℤ)-(x:ℤ)

private theorem carry_step (m z x : ℕ) :
    3*carry m (z/3) (x/3)=carry m z x+20*(((z/3^m)%3:ℕ):ℤ)+((x%3:ℕ):ℤ)-23*((z%3:ℕ):ℤ) := by
  have he : (z/3)/3^m=(z/3^m)/3 := by simp only [Nat.div_div_eq_div_mul,mul_comm 3]
  unfold carry
  rw [he]
  omega

/-- The table describes the inverse of a forward digit step. -/
private def Closed (H : ℕ) (S : ℕ → ℤ → Prop) : Prop :=
  ∀ (A R a b e : ℕ) (d f : ℤ), a ≤ 1 → b ≤ 1 → e ≤ 1 → R < 2*H → A < 2*H →
    R+2*H*a=2*A+e → (a=0 ↔ A < H) →
    -11 ≤ d → d ≤ 10 → 3*f=d+20*(a:ℤ)+(b:ℤ)-23*(e:ℤ) → S A f → S R d

private theorem obstruction {m : ℕ} (hm : m ≠ 0) {S : ℕ → ℤ → Prop}
    (ht : Closed (2^(m-1)) S) (hend : S 0 (-1)) (hstart : ¬ S 0 0)
    {x y : ℕ} (hx : Sparse x) (hy : Sparse y) (hpos : y ≠ 0)
    (he : x=(23*3^m-20)*y) : False := by
  have hL : m=m-1+1 := by omega
  let H := 2^(m-1)
  have hH : 0 < H := by dsimp [H]; positivity
  have hh : 2^m=2*H := by conv_lhs => rw [hL,pow_succ']; rfl
  have claim (z x : ℕ) (hz : Sparse z) (hx : Sparse x) (hn : z+x ≠ 0)
      (hlo : -11 ≤ carry m z x) (hhi : carry m z x ≤ 10) :
      S (reg m z) (carry m z x) := by
    induction hnum : z+x using Nat.strong_induction_on generalizing z x with
    | h u ih =>
      let a := (z/3^m)%3
      let b := x%3
      let e := z%3
      have ha : a ≤ 1 := (sparse_split (sparse_div_pow hz m)).1
      have hb : b ≤ 1 := (sparse_split hx).1
      have he' : e ≤ 1 := (sparse_split hz).1
      have hstep := carry_step m z x
      change 3*carry m (z/3) (x/3)=carry m z x+20*(a:ℤ)+(b:ℤ)-23*(e:ℤ) at hstep
      have hac : (a:ℤ) ≤ 1 := by exact_mod_cast ha
      have hbc : (b:ℤ) ≤ 1 := by exact_mod_cast hb
      have hec : (e:ℤ) ≤ 1 := by exact_mod_cast he'
      by_cases hnext : z/3+x/3=0
      · have hzd : z ≤ 1 := by dsimp [e] at he'; omega
        have hxd : x ≤ 1 := by dsimp [b] at hb; omega
        have h3 : 3 ≤ 3^m := by simpa using Nat.pow_le_pow_right (by decide : 0 < 3) (show 1 ≤ m by omega)
        have hzero : z/3^m=0 := Nat.div_eq_of_lt (by omega)
        unfold carry at hlo hhi ⊢
        rw [hzero] at hlo hhi ⊢
        have hz0 : z=0 := by omega
        have hx1 : x=1 := by omega
        subst z; subst x
        have hreg0 : reg m 0=0 := by simpa using reg_shift m 0
        simpa [hreg0] using hend
      · have hlt : z/3+x/3 < u := by omega
        have hs := ih _ hlt _ _ (sparse_split hz).2 (sparse_split hx).2 hnext (by omega) (by omega) rfl
        let tail := reg (m-1) (z/3)
        have hold : reg m z=e+2*tail := by conv_lhs => rw [hL,reg]
        have hdiv : (z/3)/3^(m-1)=z/3^m := by rw [Nat.div_div_eq_div_mul,← pow_succ' 3,← hL]
        have hnew : reg m (z/3)=tail+H*a := by
          calc
            _ = reg ((m-1)+1) (z/3) := congrArg (fun s => reg s (z/3)) hL
            _ = _ := by rw [reg_extend,hdiv]
        have htail : tail < H := reg_lt _ (sparse_split hz).2
        have hmsb : a=0 ↔ reg m (z/3) < H := by
          rw [hnew]
          interval_cases a <;> simp; omega
        apply ht _ _ a b e _ _ ha hb he' ((reg_lt _ hz).trans_eq hh)
          ((reg_lt _ (sparse_split hz).2).trans_eq hh) _ hmsb hlo hhi hstep hs
        rw [hold,hnew]; ring
  have hp : 20 ≤ 23*3^m := by have := pow_pos (by decide : 0 < (3:ℕ)) m; omega
  have he' : 23*(3^m*y)=20*y+x := by
    rw [he]
    have := congrArg (fun v => v*y) (Nat.sub_add_cancel hp)
    nlinarith only [this]
  have hz : 3^m*y+x ≠ 0 := by positivity
  have hd : carry m (3^m*y) x=0 := by
    unfold carry
    rw [Nat.mul_div_cancel_left _ (by positivity : 0 < 3^m)]
    have heint := congrArg (fun a : ℕ => (a:ℤ)) he'
    push_cast at heint ⊢
    linarith only [heint]
  exact hstart (by simpa [reg_shift,hd] using claim _ _ (sparse_shift hy m) hx hz (by omega) (by omega))

/-- Compressed register values, with 5*T j+1=16^j. -/
private def T : ℕ → ℕ
  | 0 => 0
  | j+1 => 16*T j+3

private theorem T_id (j : ℕ) : 5*T j+1=16^j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [T,pow_succ,← ih]; ring

private theorem T_mono : StrictMono T :=
  strictMono_nat_of_lt_succ fun j => by change T j < 16*T j+3; omega

private def valZ (d : ℤ) : Prop := d = (-10) ∨ d = (-9) ∨ d = (-4) ∨ d = (-3) ∨ d = (-1)
private def valO (d : ℤ) : Prop := d = (-8) ∨ d = (-7) ∨ d = (-5) ∨ d = (-4) ∨ d = (10)
private def valP (d : ℤ) : Prop := d = (-2) ∨ d = (-1) ∨ d = (1) ∨ d = (2) ∨ d = (7) ∨ d = (8) ∨ d = (10)
private def valQ (d : ℤ) : Prop := d = (-7) ∨ d = (-6) ∨ d = (-4) ∨ d = (-3) ∨ d = (2) ∨ d = (3) ∨ d = (5) ∨ d = (6)
private def valR (d : ℤ) : Prop := d = (-10) ∨ d = (-9) ∨ d = (5) ∨ d = (6) ∨ d = (8) ∨ d = (9)
private def valS (d : ℤ) : Prop := d = (1) ∨ d = (2) ∨ d = (4) ∨ d = (5) ∨ d = (10)
private def valU (d : ℤ) : Prop := d = (-8) ∨ d = (-7) ∨ d = (-5) ∨ d = (-4)
private def valW (d : ℤ) : Prop := d = (2) ∨ d = (3) ∨ d = (5) ∨ d = (6)
private def valH (d : ℤ) : Prop := d = (5) ∨ d = (6) ∨ d = (8) ∨ d = (9)
private def valI (d : ℤ) : Prop := d = (-10) ∨ d = (-9)
private def valJ (d : ℤ) : Prop := d = (-11) ∨ d = (-6) ∨ d = (-5) ∨ d = (-3) ∨ d = (-2)
private def valK (d : ℤ) : Prop := d = (-10) ∨ d = (-9) ∨ d = (-7) ∨ d = (-6) ∨ d = (8) ∨ d = (9)
private def valPT (d : ℤ) : Prop := d = (-2) ∨ d = (-1) ∨ d = (1) ∨ d = (2) ∨ d = (7) ∨ d = (8) ∨ d = (10) ∨ d = (4) ∨ d = (5)
private def valUT (d : ℤ) : Prop := d = (-8) ∨ d = (-7) ∨ d = (-5) ∨ d = (-4) ∨ d = (-6) ∨ d = (-3)
private def valWT (d : ℤ) : Prop := d = (2) ∨ d = (3) ∨ d = (5) ∨ d = (6) ∨ d = (4) ∨ d = (7)

/-- Iuzhakov’s symbolic predecessor table. -/
private inductive Mark (k : ℕ) : ℕ → ℤ → Prop
  | zero {d : ℤ} (hd : valZ d) : Mark k (0) d
  | one {d : ℤ} (hd : valO d) : Mark k (1) d
  | p {j : ℕ} (hj : 1 ≤ j) (hk : j ≤ k) {d : ℤ} (hd : valP d) : Mark k (T j) d
  | pt {d : ℤ} (hd : valPT d) : Mark k (16*T k+3) d
  | q {j : ℕ} (hj : 1 ≤ j) (hk : j ≤ k) {d : ℤ} (hd : valQ d) : Mark k (2*T j) d
  | qt {d : ℤ} (hd : valQ d) : Mark k (32*T k+6) d
  | r {j : ℕ} (hj : 1 ≤ j) (hk : j ≤ k) {d : ℤ} (hd : valR d) : Mark k (4*T j) d
  | s {j : ℕ} (hj : 1 ≤ j) (hk : j ≤ k) {d : ℤ} (hd : valS d) : Mark k (4*T j+1) d
  | u {j : ℕ} (hj : 1 ≤ j) (hk : j < k) {d : ℤ} (hd : valU d) : Mark k (8*T j+1) d
  | ut {d : ℤ} (hd : valUT d) : Mark k (8*T k+1) d
  | w {j : ℕ} (hj : 1 ≤ j) (hk : j < k) {d : ℤ} (hd : valW d) : Mark k (8*T j+2) d
  | wt {d : ℤ} (hd : valWT d) : Mark k (8*T k+2) d
  | h {j : ℕ} (hj : 1 ≤ j) (hk : j ≤ k) {d : ℤ} (hd : valH d) : Mark k (16*T j+4) d
  | iz {d : ℤ} (hd : valI d) : Mark k (16*T k+2) d
  | ione {d : ℤ} (hd : valI d) : Mark k (24*T k+3) d
  | jum {d : ℤ} (hd : valJ d) : Mark k (24*T k+4) d
  | kap {d : ℤ} (hd : valK d) : Mark k (24*T k+5) d
  | last {d : ℤ} (hd : valU d) : Mark k (32*T k+5) d

set_option maxHeartbeats 1600000 in
private theorem table_closed (k : ℕ) (hk0 : 1 ≤ k) : Closed (20*T k+4) (Mark k) := by
  intro A R a b e d f ha hb he hr hA hreg hmsb hlo hhi hstep hs
  have hTk : 3 ≤ T k := T_mono.monotone hk0
  cases hs with
  | zero hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=0 := by omega
      rw [hh]
      exact Mark.zero (by unfold valZ at hf; unfold valZ; omega)
    · have hh : R=1 := by omega
      rw [hh]
      exact Mark.one (by unfold valZ at hf; unfold valO; omega)
  | one hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valO at hf; omega
    · have hh : R=T 1 := by simp only [T] at *; omega
      rw [hh]
      exact Mark.p (j:=1) (by decide) hk0 (by unfold valO at hf; unfold valP; omega)
  | @p j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=2*T j := by omega
      rw [hh]
      exact Mark.q hj (by omega) (by unfold valP at hf; unfold valQ; omega)
    · unfold valP at hf; omega
  | pt hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=32*T k+6 := by omega
      rw [hh]
      exact Mark.qt (by unfold valPT at hf; unfold valQ; omega)
    · unfold valPT at hf; omega
  | @q j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=4*T j := by omega
      rw [hh]
      exact Mark.r hj (by omega) (by unfold valQ at hf; unfold valR; omega)
    · have hh : R=4*T j+1 := by omega
      rw [hh]
      exact Mark.s hj (by omega) (by unfold valQ at hf; unfold valS; omega)
  | qt hf =>
    have hal : a=1 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=24*T k+4 := by omega
      rw [hh]
      exact Mark.jum (by unfold valQ at hf; unfold valJ; omega)
    · have hh : R=24*T k+5 := by omega
      rw [hh]
      exact Mark.kap (by unfold valQ at hf; unfold valK; omega)
  | @r j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valR at hf; omega
    · by_cases htop : j=k
      · subst j
        have hh : R=8*T k+1 := by omega
        rw [hh]
        exact Mark.ut (by unfold valR at hf; unfold valUT; omega)
      · have hh : R=8*T j+1 := by omega
        rw [hh]
        exact Mark.u hj (by omega) (by unfold valR at hf; unfold valU; omega)
  | @s j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · by_cases htop : j=k
      · subst j
        have hh : R=8*T k+2 := by omega
        rw [hh]
        exact Mark.wt (by unfold valS at hf; unfold valWT; omega)
      · have hh : R=8*T j+2 := by omega
        rw [hh]
        exact Mark.w hj (by omega) (by unfold valS at hf; unfold valW; omega)
    · unfold valS at hf; omega
  | @u j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valU at hf; omega
    · have hh : R=T (j+1) := by change R=16*T j+3; omega
      rw [hh]
      exact Mark.p (j:=j+1) (by omega) (by omega) (by unfold valU at hf; unfold valP; omega)
  | ut hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=16*T k+2 := by omega
      rw [hh]
      exact Mark.iz (by unfold valUT at hf; unfold valI; omega)
    · have hh : R=16*T k+3 := by omega
      rw [hh]
      exact Mark.pt (by unfold valUT at hf; unfold valPT; omega)
  | @w j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=16*T j+4 := by omega
      rw [hh]
      exact Mark.h hj (by omega) (by unfold valW at hf; unfold valH; omega)
    · unfold valW at hf; omega
  | wt hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=16*T k+4 := by omega
      rw [hh]
      exact Mark.h (j:=k) hk0 le_rfl (by unfold valWT at hf; unfold valH; omega)
    · unfold valWT at hf; omega
  | @h j hj hjk f hf =>
    have hTk' : T j ≤ T k := T_mono.monotone (by omega)
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valH at hf; omega
    · unfold valH at hf; omega
  | iz hf =>
    have hal : a=0 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valI at hf; omega
    · have hh : R=32*T k+5 := by omega
      rw [hh]
      exact Mark.last (by unfold valI at hf; unfold valU; omega)
  | ione hf =>
    have hal : a=1 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valI at hf; omega
    · unfold valI at hf; omega
  | jum hf =>
    have hal : a=1 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valJ at hf; omega
    · have hh : R=8*T k+1 := by omega
      rw [hh]
      exact Mark.ut (by unfold valJ at hf; unfold valUT; omega)
  | kap hf =>
    have hal : a=1 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · have hh : R=8*T k+2 := by omega
      rw [hh]
      exact Mark.wt (by unfold valK at hf; unfold valWT; omega)
    · unfold valK at hf; omega
  | last hf =>
    have hal : a=1 := by omega
    subst a
    have he01 : e=0 ∨ e=1 := by omega
    rcases he01 with rfl | rfl
    · unfold valU at hf; omega
    · have hh : R=24*T k+3 := by omega
      rw [hh]
      exact Mark.ione (by unfold valU at hf; unfold valI; omega)

private theorem table_omits (k : ℕ) (_hk0 : 1 ≤ k) : ¬ Mark k 0 0 := by
  intro hs
  generalize ha : (0:ℕ)=A at hs
  generalize hd : (0:ℤ)=d at hs
  cases hs with
  | zero hf => unfold valZ at hf; omega
  | one hf => omega
  | @p j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | pt hf => omega
  | @q j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | qt hf => omega
  | @r j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | @s j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | @u j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | ut hf => omega
  | @w j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | wt hf => omega
  | @h j hj hjk f hf => have hpos : 3 ≤ T j := T_mono.monotone hj; omega
  | iz hf => omega
  | ione hf => omega
  | jum hf => omega
  | kap hf => omega
  | last hf => omega

private def baseMark (A : ℕ) (d : ℤ) : Prop :=
  match A with
  | 0 => d = (-10) ∨ d = (-9) ∨ d = (-4) ∨ d = (-3) ∨ d = (-1) ∨ d = (3) ∨ d = (4) ∨ d = (6) ∨ d = (7) ∨ d = (8) ∨ d = (9)
  | 1 => d = (-8) ∨ d = (-7) ∨ d = (-6) ∨ d = (-5) ∨ d = (-4) ∨ d = (-3) ∨ d = (10)
  | 2 => d = (-10) ∨ d = (-9) ∨ d = (3) ∨ d = (4) ∨ d = (6) ∨ d = (7)
  | 3 => d = (-10) ∨ d = (-9) ∨ d = (-2) ∨ d = (-1) ∨ d = (1) ∨ d = (2) ∨ d = (4) ∨ d = (5) ∨ d = (7) ∨ d = (8) ∨ d = (10)
  | 4 => d = (-11) ∨ d = (-6) ∨ d = (-5) ∨ d = (-3) ∨ d = (-2) ∨ d = (8) ∨ d = (9)
  | 5 => d = (-10) ∨ d = (-9) ∨ d = (-8) ∨ d = (-7) ∨ d = (-6) ∨ d = (-5) ∨ d = (-4) ∨ d = (8) ∨ d = (9)
  | 6 => d = (-7) ∨ d = (-6) ∨ d = (-4) ∨ d = (-3) ∨ d = (2) ∨ d = (3) ∨ d = (5) ∨ d = (6)
  | 7 => d = (-10) ∨ d = (-9) ∨ d = (-8) ∨ d = (-7) ∨ d = (-5) ∨ d = (-4)
  | _ => False

set_option maxHeartbeats 1400000 in
private theorem base_closed : Closed 4 baseMark := by
  intro A R a b e d f ha hb he hr hA hreg hmsb hlo hhi hstep hs
  have he01 : e=0 ∨ e=1 := by omega
  have hA7 : A ≤ 7 := by omega
  interval_cases A
  · have hal : a=0 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=0 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=1 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=0 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=2 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=3 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=0 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=4 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=5 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=0 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=6 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=7 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=1 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=0 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=1 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=1 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=2 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=3 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=1 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=4 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=5 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
  · have hal : a=1 := by omega
    subst a
    rcases he01 with rfl | rfl
    · have hh : R=6 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega
    · have hh : R=7 := by omega
      subst R
      simp only [baseMark] at hs ⊢
      omega

theorem sporadic_family (k : ℕ) : ¬ ∃ x y : ℕ, y ≠ 0 ∧ IsCantor x ∧ IsCantor y ∧
    x = (23*3^(4*k+3)-20)*y := by
  rintro ⟨x,y,hy,hcx,hcy,he⟩
  obtain ⟨u,hu,hsu⟩ := cantor_half x hcx
  obtain ⟨v,hv,hsv⟩ := cantor_half y hcy
  have hv0 : v ≠ 0 := by omega
  have heq : u=(23*3^(4*k+3)-20)*v := by
    rw [hu,hv,mul_left_comm] at he
    omega
  by_cases hk : k=0
  · subst k
    exact obstruction (m:=3) (by decide) base_closed (by norm_num [baseMark]) (by norm_num [baseMark]) hsu hsv hv0 heq
  · have hk1 : 1 ≤ k := by omega
    have hb : 2^(4*k+3-1)=20*T k+4 := by
      rw [show 4*k+3-1=4*k+2 by omega,pow_add,pow_mul]
      change 16^k*4=_
      rw [← T_id]
      ring
    apply obstruction (m:=4*k+3) (by omega) (S:=Mark k) _ (Mark.zero (by unfold valZ; omega))
      (table_omits k hk1) hsu hsv hv0 heq
    rw [hb]
    exact table_closed k hk1

end Conjectures.CantorQuotients
