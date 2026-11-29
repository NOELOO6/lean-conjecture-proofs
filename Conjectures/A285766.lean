/-
Maximum spillway height around a minimum-area, once-bent lake

A lake spanning the interior of a number square in at most two straight runs
is an L in one of four orientations, or one wet cell on a three-by-three board.
Every connected spanning lake needs a cell for each horizontal cut and a
distinct rightmost cell in each row. The L attains that lower area bound.
Counting its distinct bank cells bounds the spill height. Numbering every bank
cell last attains the bound, with the lowest bank cell on the outer boundary.

Solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A285766.md
-/

module
public import Conjectures.NumberSquareIslands
@[expose] public section
namespace Conjectures.NumberSquareIslands
open Finset
open scoped Pointwise

/-- A spanning straight or once-bent lake runs along a row and a column of the
interior square. The signs of the two runs give four possible orientations. -/
noncomputable def elbow (n : ℕ) : Finset Cell :=
  Icc (1:ℤ) (n-1) ×ˢ {1} ∪ {1} ×ˢ Icc (1:ℤ) (n-1)

def flip (n : ℕ) (a b : Bool) (p : Cell) : Cell :=
  (if a then (n:ℤ)-p.1 else p.1, if b then (n:ℤ)-p.2 else p.2)

/-- The endpoints of each arm must span the entire interior coordinate interval. -/
def OneBend (n : ℕ) (W : Finset Cell) : Prop :=
  ∃ x x' y y' : ℤ, min x x' = 1 ∧ max x x' = (n:ℤ)-1 ∧
    min y y' = 1 ∧ max y y' = (n:ℤ)-1 ∧
    W = Icc (min x x') (max x x') ×ˢ {y} ∪ {x} ×ˢ Icc (min y y') (max y y')

noncomputable def banks (n : ℕ) (W : Finset Cell) : Finset Cell := by
  classical
  exact ((board n) \ W).filter (fun p => ∃ w ∈ W, Rook w p)

/-- All bank cells must be at least as high as the waterline. At the spillway
there is an edge path to the boundary no higher than the waterline. -/
def LakeAt (n H : ℕ) (h : Cell → ℕ) (W : Finset Cell) : Prop :=
  W.Nonempty ∧ W ⊆ inside n ∧ Linked Rook W ∧
  (∀ w ∈ W, h w < H) ∧ (∀ p ∈ banks n W, H ≤ h p) ∧
  ∃ s ∈ banks n W, h s = H ∧ ∃ q ∈ board n \ inside n,
    Relation.ReflTransGen (fun a b => Rook a b ∧ b ∈ board n ∧ h b ≤ H) s q

def spillLevels (n : ℕ) : Set ℕ := {v | v = 0 ∨
  ∃ h W, Terrain n h ∧ OneBend n W ∧ LakeAt n v h W}
noncomputable def highestSpill (n : ℕ) := sSup (spillLevels n)

private lemma elbow_mem {n : ℕ} {p : Cell} : p ∈ elbow n ↔
    ((1 ≤ p.1 ∧ p.1 ≤ (n:ℤ)-1) ∧ p.2 = 1) ∨
    (p.1 = 1 ∧ 1 ≤ p.2 ∧ p.2 ≤ (n:ℤ)-1) := by simp only [elbow, mem_union, mem_product, mem_Icc, mem_singleton]

private lemma flip_twice (n : ℕ) (a b : Bool) (p : Cell) :
    flip n a b (flip n a b p) = p := by
  cases p;cases a <;> cases b <;> simp [flip]

private lemma flip_inj (n : ℕ) (a b : Bool) : Function.Injective (flip n a b) :=
  (show Function.LeftInverse (flip n a b) (flip n a b) from flip_twice n a b).injective

private lemma flip_mem {n : ℕ} {a b : Bool} {S : Finset Cell} {p : Cell} :
    p ∈ S.image (flip n a b) ↔ flip n a b p ∈ S := by
  constructor
  · rintro hp;obtain ⟨q, hq, rfl⟩ := mem_image.mp hp;rwa [flip_twice]
  · intro hp;exact mem_image.mpr ⟨_, hp, flip_twice ..⟩

private lemma flip_board (n : ℕ) (a b : Bool) (p : Cell) :
    flip n a b p ∈ board n ↔ p ∈ board n := by
  cases a <;> cases b <;> simp [mem_square, flip] <;> omega

private lemma flip_rook (n : ℕ) (a b : Bool) (p q : Cell) :
    Rook (flip n a b p) (flip n a b q) ↔ Rook p q := by
  cases a <;> cases b <;> simp [Rook, flip] <;> omega

private lemma oriented_elbow {n W} (h : OneBend n W) :
    2 ≤ n ∧ ∃ a b, W = (elbow n).image (flip n a b) := by
  obtain ⟨x, x', y, y', mX, MX, mY, MY, rfl⟩ := h
  have hx : x = 1 ∨ x = (n:ℤ)-1 := by omega
  have hy : y = 1 ∨ y = (n:ℤ)-1 := by omega
  refine ⟨by omega, ?_⟩
  rw [mX, MX, mY, MY]
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · refine ⟨false, false, ?_⟩;ext p;simp only [mem_union, mem_product, mem_Icc, mem_singleton, flip_mem, elbow_mem, flip, hx, hy, Bool.false_eq_true, if_true, if_false]
  · refine ⟨false, true, ?_⟩;ext p;simp only [mem_union, mem_product, mem_Icc, mem_singleton, flip_mem, elbow_mem, flip, hx, hy, Bool.false_eq_true, if_true, if_false];omega
  · refine ⟨true, false, ?_⟩;ext p;simp only [mem_union, mem_product, mem_Icc, mem_singleton, flip_mem, elbow_mem, flip, hx, hy, Bool.false_eq_true, if_true, if_false];omega
  · refine ⟨true, true, ?_⟩;ext p;simp only [mem_union, mem_product, mem_Icc, mem_singleton, flip_mem, elbow_mem, flip, hx, hy, Bool.false_eq_true, if_true, if_false];omega

private lemma elbow_spans (n : ℕ) (hn : 2 ≤ n) : OneBend n (elbow n) := by
  refine ⟨1, (n:ℤ)-1, 1, (n:ℤ)-1, by omega, by omega, by omega, by omega, ?_⟩
  simp [elbow, min_eq_left (by omega : (1:ℤ) ≤ (n:ℤ)-1), max_eq_right (by omega : (1:ℤ) ≤ (n:ℤ)-1)]

private lemma banks_mem {n W p} : p ∈ banks n W ↔
    (p ∈ board n ∧ p ∉ W) ∧ ∃ w ∈ W, Rook w p := by
  classical
  simp only [banks, mem_filter, mem_sdiff]

private lemma flip_banks (n : ℕ) (a b : Bool) (W : Finset Cell) :
    banks n (W.image (flip n a b)) = (banks n W).image (flip n a b) := by
  ext p
  rw [flip_mem (S:=banks n W), banks_mem, banks_mem, flip_board, flip_mem]
  apply and_congr_right;intro _
  constructor
  · rintro ⟨w, hw, h⟩
    refine ⟨_, flip_mem.mp hw, ?_⟩
    exact (flip_rook n a b w p).mpr h
  · rintro ⟨w, hw, h⟩
    refine ⟨_, mem_image_of_mem _ hw, ?_⟩
    simpa only [flip_twice] using (flip_rook n a b w (flip n a b p)).mpr h

private lemma elbow_connected (n : ℕ) (hn : 2 ≤ n) : Linked Rook (elbow n) := by
  intro f adj p hp q hq
  have anchor : ∀ r ∈ elbow n, f (1, 1) = f r := by
    rintro ⟨x, y⟩ hr
    rcases elbow_mem.mp hr with ⟨hx, rfl⟩|⟨rfl, hy⟩
    · apply line_const 1 x (fun t => f (t, 1)) hx.1
      intro t ha hb
      exact adj _ (elbow_mem.mpr (Or.inl ⟨⟨ha, by dsimp at *;omega⟩, rfl⟩)) _
        (elbow_mem.mpr (Or.inl ⟨⟨by dsimp;omega, by dsimp at *;omega⟩, rfl⟩)) (Or.inr ⟨rfl, Or.inl rfl⟩)
    · apply line_const 1 y (fun t => f (1, t)) hy.1
      intro t ha hb
      exact adj _ (elbow_mem.mpr (Or.inr ⟨rfl, ha, by dsimp at *;omega⟩)) _
        (elbow_mem.mpr (Or.inr ⟨rfl, by dsimp;omega, by dsimp at *;omega⟩)) (Or.inl ⟨rfl, Or.inl rfl⟩)
  exact (anchor p hp).symm.trans (anchor q hq)

private noncomputable def shore (n : ℕ) : Finset Cell :=
  Icc (1:ℤ) (n-1) ×ˢ {0} ∪ {0} ×ˢ Icc (1:ℤ) (n-1) ∪
  Icc (2:ℤ) (n-1) ×ˢ {2} ∪ {2} ×ˢ Icc (3:ℤ) (n-1) ∪
  {((n:ℤ), 1)} ∪ {(1, (n:ℤ))}

private lemma shore_mem {n : ℕ} {x y : ℤ} : (x, y) ∈ shore n ↔
    ((1 ≤ x ∧ x ≤ (n:ℤ)-1) ∧ y = 0) ∨
    (x = 0 ∧ 1 ≤ y ∧ y ≤ (n:ℤ)-1) ∨
    ((2 ≤ x ∧ x ≤ (n:ℤ)-1) ∧ y = 2) ∨
    (x = 2 ∧ 3 ≤ y ∧ y ≤ (n:ℤ)-1) ∨
    (x = (n:ℤ) ∧ y = 1) ∨ (x = 1 ∧ y = (n:ℤ)) := by
  simp only [shore, mem_union, mem_product, mem_Icc, mem_singleton, Prod.mk.injEq];tauto

private lemma shore_exact (n : ℕ) (hn : 2 ≤ n) : banks n (elbow n) = shore n := by
  ext p;rcases p with ⟨x, y⟩
  rw [banks_mem, shore_mem]
  constructor
  · rintro ⟨⟨hb, hnot⟩, ⟨⟨u, v⟩, hu, huv⟩⟩
    rw [mem_square] at hb;rw [elbow_mem] at hnot hu
    unfold Rook at huv;dsimp at *;omega
  · intro h
    have b : (x, y) ∈ board n := by apply mem_square.mpr;dsimp;omega
    have hnot : (x, y) ∉ elbow n := by rw [elbow_mem];dsimp;omega
    refine ⟨⟨b, hnot⟩, ?_⟩
    rcases h with h|h|h|h|h|h
    · refine ⟨(x, 1), elbow_mem.mpr (Or.inl ⟨h.1, rfl⟩), ?_⟩
      unfold Rook;dsimp;omega
    · refine ⟨(1, y), elbow_mem.mpr (Or.inr ⟨rfl, h.2⟩), ?_⟩
      unfold Rook;dsimp;omega
    · refine ⟨(x, 1), elbow_mem.mpr (Or.inl ⟨by dsimp;omega, rfl⟩), ?_⟩
      unfold Rook;dsimp;omega
    · refine ⟨(1, y), elbow_mem.mpr (Or.inr ⟨rfl, by dsimp;omega⟩), ?_⟩
      unfold Rook;dsimp;omega
    · refine ⟨((n:ℤ)-1, 1), elbow_mem.mpr (Or.inl ⟨by dsimp;omega, rfl⟩), ?_⟩
      unfold Rook;dsimp;omega
    · refine ⟨(1, (n:ℤ)-1), elbow_mem.mpr (Or.inr ⟨rfl, by dsimp;omega⟩), ?_⟩
      unfold Rook;dsimp;omega

private lemma shore_card (n : ℕ) (hn : 2 ≤ n) :
    (shore n).card = if n = 2 then 4 else 4*(n-1)-1 := by
  unfold shore
  repeat rw [card_union_of_disjoint (by
    rw [disjoint_left]
    rintro ⟨x, y⟩ hx hy
    simp only [mem_union, mem_product, mem_Icc, mem_singleton, Prod.mk.injEq] at hx hy
    omega)]
  simp only [card_product, card_singleton, Int.card_Icc, mul_one, one_mul]
  split_ifs <;> omega

theorem count_banks {n W} (shape : OneBend n W) :
    (banks n W).card = if n = 2 then 4 else 4*(n-1)-1 := by
  obtain ⟨hn, a, b, rfl⟩ := oriented_elbow shape
  rw [flip_banks, card_image_of_injective _ (flip_inj ..), shore_exact n hn, shore_card n hn]

private lemma spill_bound {n H h W} (t : Terrain n h) (shape : OneBend n W)
    (lake : LakeAt n H h W) : H+(banks n W).card ≤ (n+1)^2+1 := by
  obtain ⟨_, _, _, _, bank, s, hs, hsH, _⟩ := lake
  have sub : banks n W ⊆ board n := fun p hp => (banks_mem.mp hp).1.1
  have hh := (t.range s (sub hs)).2
  have hc := card_le_card_of_injOn h (s:=banks n W) (t:=Icc H ((n+1)^2))
    (fun p hp => mem_Icc.mpr ⟨bank p hp, (t.range p (sub hp)).2⟩) (t.inj.mono sub)
  rw [Nat.card_Icc] at hc;omega

private lemma realize_spill (n : ℕ) (hn : 2 ≤ n) :
    ∃ h H, Terrain n h ∧ LakeAt n H h (elbow n) ∧ H+(banks n (elbow n)).card = (n+1)^2+1 := by
  let W := elbow n
  let B := banks n W
  let s : Cell := (0, 1)
  let z : Cell := (1, 0)
  have bs : B ⊆ board n := fun p hp => (banks_mem.mp hp).1.1
  have hs : s ∈ B := by
    change s ∈ banks n (elbow n);rw [shore_exact n hn]
    exact shore_mem.mpr (Or.inr (Or.inl ⟨rfl, by omega, by omega⟩))
  have hz : z ∈ B := by
    change z ∈ banks n (elbow n);rw [shore_exact n hn]
    exact shore_mem.mpr (Or.inl ⟨⟨by omega, by omega⟩, rfl⟩)
  let low := board n \ B
  obtain ⟨h, t, _, spill, lowval, high⟩ := labels n low s z (fun p hp => (mem_sdiff.mp hp).1)
    (bs hs) (bs hz) (fun he => (mem_sdiff.mp he).2 hs)
    (fun he => (mem_sdiff.mp he).2 hz) (by decide)
  refine ⟨h, low.card+1, t, ?_, ?_⟩
  · refine ⟨⟨(1, 1), elbow_mem.mpr (Or.inl ⟨⟨le_rfl, by dsimp;omega⟩, rfl⟩)⟩,
      ?_, elbow_connected n hn, ?_, ?_, s, hs, spill, s, ?_, .refl⟩
    · intro p hp;rw [elbow_mem] at hp;apply mem_square.mpr;omega
    · intro w hw
      apply lowval w;apply mem_sdiff.mpr;constructor
      · rw [elbow_mem] at hw;apply mem_square.mpr;omega
      · exact fun he => (banks_mem.mp he).1.2 hw
    · intro p hp;by_cases he : p = s
      · rw [he, spill]
      · exact (high p (bs hp) (fun hl => (mem_sdiff.mp hl).2 hp) he).le
    · apply mem_sdiff.mpr;refine ⟨bs hs, ?_⟩
      intro hm;have := mem_square.mp hm;dsimp [s] at this;omega
  · change ((board n) \ B).card+1+B.card = (n+1)^2+1
    have le := card_le_card bs;rw [board_card] at le
    rw [card_sdiff_of_subset bs, board_card];omega

/-- A spanning lake meets every interior row and every interior column. -/
def FullSpan (n : ℕ) (W : Finset Cell) : Prop :=
  Icc (1:ℤ) (n-1) ⊆ W.image Prod.fst ∧ Icc (1:ℤ) (n-1) ⊆ W.image Prod.snd

/-- Every connected spanning patch uses at least 2b-1 cells in a b by b
interior. Each cut between consecutive columns needs an eastward edge.
In each row a rightmost cell provides a different cell with no eastward edge. -/
theorem spanning_area_lower {n : ℕ} (hn : 2 ≤ n) (W : Finset Cell)
    (conn : Linked Rook W) (span : FullSpan n W) : (n-1)+(n-2) ≤ W.card := by
  classical
  let E := W.filter fun p => (p.1+1, p.2) ∈ W
  have sub : E ⊆ W := filter_subset ..
  have east : Icc (1:ℤ) (n-2) ⊆ E.image Prod.fst := by
    intro x hx
    obtain ⟨hx1, hx2⟩ := mem_Icc.mp hx
    by_contra miss
    have cannot {p q : Cell} (hp : p∈W) (hq : q∈W) (adj : Rook p q)
        (hl : p.1 ≤ x) (hr : x < q.1) : False := by
      have d : p.1 = x ∧ q.1 = p.1+1 ∧ q.2 = p.2 := by unfold Rook at adj;omega
      apply miss;apply mem_image.mpr
      refine ⟨p, mem_filter.mpr ⟨hp, ?_⟩, d.1⟩
      simpa only [←d.2.1, ←d.2.2] using hq
    let f := fun p : Cell => decide (p.1 ≤ x)
    have same : ∀ p ∈ W, ∀ q ∈ W, Rook p q → f p = f q := by
      intro p hp q hq adj
      have rev : Rook q p := by unfold Rook at *;omega
      by_cases hl : p.1 ≤ x <;> by_cases hr : q.1 ≤ x <;> simp [f, hl, hr]
      · exact cannot hp hq adj hl (by omega)
      · exact cannot hq hp rev hr (by omega)
    obtain ⟨l, hl, el⟩ := mem_image.mp (span.1 (mem_Icc.mpr ⟨le_rfl, by omega⟩ : (1:ℤ)∈Icc (1:ℤ) ((n:ℤ)-1)))
    obtain ⟨r, hr, er⟩ := mem_image.mp (span.1 (mem_Icc.mpr ⟨by omega, le_rfl⟩ : ((n:ℤ)-1)∈Icc (1:ℤ) ((n:ℤ)-1)))
    have eq := conn f same l hl r hr
    simp [f, el, er, show ¬((n:ℤ)-1 ≤ x) by omega, hx1] at eq
  have rightmost : Icc (1:ℤ) (n-1) ⊆ (W\E).image Prod.snd := by
    intro y hy
    obtain ⟨q, hq, hqy⟩ := mem_image.mp (span.2 hy)
    let row := W.filter fun p => p.2 = y
    let xs := row.image Prod.fst
    have ne : xs.Nonempty := ⟨q.1, mem_image.mpr ⟨q, mem_filter.mpr ⟨hq, hqy⟩, rfl⟩⟩
    obtain ⟨p, hp, ep⟩ := mem_image.mp (max'_mem xs ne)
    have hr := mem_filter.mp hp
    apply mem_image.mpr;refine ⟨p, mem_sdiff.mpr ⟨hr.1, ?_⟩, hr.2⟩
    intro he
    have he' := (mem_filter.mp he).2
    have hmax := le_max' xs (p.1+1) (mem_image.mpr
      ⟨(p.1+1, p.2), mem_filter.mpr ⟨he', hr.2⟩, rfl⟩)
    omega
  have ea := (card_le_card east).trans card_image_le
  have rm := (card_le_card rightmost).trans card_image_le
  rw [Int.card_Icc] at ea rm
  rw [card_sdiff_of_subset sub] at rm
  have := card_le_card sub;omega

theorem elbow_is_minimal (n : ℕ) (hn : 2 ≤ n) :
    (elbow n).card = (n-1)+(n-2) ∧ FullSpan n (elbow n) := by
  classical
  constructor
  · have inter : (Icc (1:ℤ) (n-1) ×ˢ {(1:ℤ)}) ∩ ({(1:ℤ)} ×ˢ Icc (1:ℤ) (n-1)) = {(1, 1)} := by
      ext p;rcases p with ⟨x, y⟩;simp;omega
    have eq := card_union_add_card_inter (Icc (1:ℤ) (n-1) ×ˢ {(1:ℤ)})
      ({(1:ℤ)} ×ˢ Icc (1:ℤ) (n-1))
    rw [inter] at eq;simp only [card_product, card_singleton, mul_one, one_mul, Int.card_Icc] at eq
    unfold elbow;omega
  · constructor
    · intro x hx;exact mem_image.mpr ⟨(x, 1), elbow_mem.mpr (Or.inl ⟨mem_Icc.mp hx, rfl⟩), rfl⟩
    · intro y hy;exact mem_image.mpr ⟨(1, y), elbow_mem.mpr (Or.inr ⟨rfl, mem_Icc.mp hy⟩), rfl⟩

theorem spill_closed (n : ℕ) : highestSpill n =
    if n < 2 then 0 else if n = 2 then 6 else (n-1)^2+6 := by
  apply IsGreatest.csSup_eq
  by_cases hn : n < 2
  · rw [if_pos hn];refine ⟨Or.inl rfl, ?_⟩
    rintro v (rfl|⟨h, W, t, shape, lake⟩)
    · exact le_rfl
    · have := (oriented_elbow shape).1;omega
  · rw [if_neg hn]
    have hn' : 2 ≤ n := by omega
    have calcH (H B : ℕ) (count : B = if n = 2 then 4 else 4*(n-1)-1) :
        H+B ≤ (n+1)^2+1 ↔ H ≤ (if n = 2 then 6 else (n-1)^2+6) := by
      by_cases e : n = 2
      · subst n;norm_num at count ⊢;omega
      · obtain ⟨r, rfl⟩ : ∃ r, n = r+3 := ⟨n-3, by omega⟩
        rw [if_neg (by omega), show r+3-1 = r+2 by omega] at count ⊢
        have he : (r+3+1)^2+1 = (r+2)^2+6+(4*(r+2)-1) := by
          have t : 4*(r+2)-1 = 4*r+7 := by omega
          rw [t];ring
        rw [he, count];omega
    obtain ⟨h, H, t, lake, eq⟩ := realize_spill n hn'
    have sc := count_banks (elbow_spans n hn')
    have h0 := (calcH H _ sc).mp eq.le
    have h1 := calcH (H+1) _ sc
    have hh : H = (if n = 2 then 6 else (n-1)^2+6) := by omega
    refine ⟨Or.inr ⟨h, _, t, elbow_spans n hn', hh ▸ lake⟩, ?_⟩
    rintro v (rfl|⟨h, W, t, shape, lake⟩)
    · exact Nat.zero_le _
    · exact (calcH v _ (count_banks shape)).mp (spill_bound t shape lake)

theorem spill_polynomial (n : ℕ) (hn : 2 < n) : (highestSpill n:ℤ) = (n:ℤ)^2-2*n+7 := by
  rw [spill_closed, if_neg (by omega), if_neg (by omega)]
  push_cast [Nat.cast_sub (by omega : 1 ≤ n)];ring

theorem spill_recurrence (n : ℕ) (hn : 5 < n) :
    (highestSpill n:ℤ) = 3*(highestSpill (n-1):ℤ)-3*(highestSpill (n-2):ℤ)+highestSpill (n-3) := by
  rw [spill_polynomial n (by omega), spill_polynomial (n-1) (by omega),
    spill_polynomial (n-2) (by omega), spill_polynomial (n-3) (by omega)]
  push_cast [Nat.cast_sub (by omega : 1 ≤ n), Nat.cast_sub (by omega : 2 ≤ n),
    Nat.cast_sub (by omega : 3 ≤ n)];ring

open PowerSeries

theorem spill_gf : series highestSpill*(1-X)^3 = X^2*(6-8*X+3*X^2+X^3) := by
  have den : series highestSpill*(1-X)^3 = series highestSpill -
      C (3:ℤ)*(series highestSpill*X^1)+C (3:ℤ)*(series highestSpill*X^2)-series highestSpill*X^3 := by
    norm_num;ring
  have num : (X^2*(6-8*X+3*X^2+X^3):Series) = C (6:ℤ)*X^2-C (8:ℤ)*X^3+C (3:ℤ)*X^4+X^5 := by
    norm_num;ring
  rw [den, num];ext n
  simp only [map_add, map_sub, coeff_C_mul]
  simp only [coeff_mul_X_pow', coeff_X_pow, series, coeff_mk]
  by_cases hn : 5 < n
  · have hr := spill_recurrence n hn
    simp [show 1 ≤ n by omega, show 2 ≤ n by omega, show 3 ≤ n by omega, show n ≠ 2 by omega,
      show n ≠ 3 by omega, show n ≠ 4 by omega, show n ≠ 5 by omega, show 2 ≠ n by omega,
      show 3 ≠ n by omega, show 4 ≠ n by omega, show 5 ≠ n by omega];linarith
  · interval_cases n <;> norm_num [spill_closed]


end Conjectures.NumberSquareIslands
