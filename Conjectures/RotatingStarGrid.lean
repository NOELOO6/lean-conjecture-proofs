module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Data.Rat.Floor
public import Mathlib.Tactic

/-! # Regular rational grids and the rotating-marker construction

Coordinates are measured in turns on the rational line. Translating a
whole grid by an integer leaves its set of points unchanged.
-/

@[expose] public section
namespace Conjectures.RotatingStars

structure Star where
  order : ℕ
  phase : ℚ
deriving DecidableEq

def onGrid (s : Star) (q : ℚ) : Prop := ∃ j : ℤ,q=s.phase+j/s.order

def lastPoint (s : Star) := s.phase-1/s.order

def nextOn (s : Star) (t : ℚ) : ℚ :=
  s.phase+((⌊(t-s.phase)*s.order⌋:ℤ)+1)/s.order

def nextPoint (c : Star) (older : List Star) (t : ℚ) : ℚ :=
  older.foldr (fun s b => min (nextOn s t) b) (nextOn c t)

structure Scene where
  current : Star
  older : List Star
deriving DecidableEq

def step (s : Scene) : Scene :=
  let l:=lastPoint s.current
  let u:=nextPoint s.current s.older l
  ⟨⟨s.current.order+1,(l+u)/2⟩,s.current::s.older⟩

def stage : ℕ → Scene
  | 0 => ⟨⟨1,0⟩,[]⟩
  | n+1 => step (stage n)

theorem order_at (n : ℕ) : (stage n).current.order=n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg (·+1) ih

theorem on_last (s : Star) : onGrid s (lastPoint s) := ⟨-1,by simp [lastPoint,sub_eq_add_neg,div_eq_mul_inv]⟩

theorem next_on (s : Star) (t : ℚ) : onGrid s (nextOn s t) :=
  ⟨⌊(t-s.phase)*s.order⌋+1,by simp [nextOn]⟩

theorem next_gt (s : Star) (t : ℚ) (h : 0 < s.order) : t < nextOn s t := by
  have hp : (0:ℚ)<s.order := by exact_mod_cast h
  have lt:=Int.lt_floor_add_one ((t-s.phase)*s.order)
  unfold nextOn
  apply (sub_lt_iff_lt_add').mp
  exact (lt_div_iff₀ hp).mpr lt

theorem next_min (s : Star) {t q : ℚ} (h : 0 < s.order) (ht : t < q) (hq : onGrid s q) :
    nextOn s t ≤ q := by
  obtain ⟨j,rfl⟩:=hq
  have hp : (0:ℚ)<s.order := by exact_mod_cast h
  have lt : (t-s.phase)*s.order < j := (lt_div_iff₀ hp).mp (by linarith)
  have hfloor : ⌊(t-s.phase)*s.order⌋+1 ≤ j := by
    have := Int.floor_lt.mpr lt
    omega
  unfold nextOn
  gcongr
  exact_mod_cast hfloor

theorem next_current_le (c : Star) (xs : List Star) (t : ℚ) :
    nextPoint c xs t ≤ nextOn c t := by
  induction xs with
  | nil => exact le_rfl
  | cons x xs ih => exact (min_le_right _ _).trans ih

theorem next_old_le (c z : Star) (xs : List Star) (t : ℚ) (hz : z∈xs) :
    nextPoint c xs t ≤ nextOn z t := by
  induction xs with
  | nil => cases hz
  | cons x xs ih =>
    rcases List.mem_cons.mp hz with rfl|h
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (ih h)

theorem next_mem (c : Star) (xs : List Star) (t : ℚ) :
    ∃ z∈c::xs,nextPoint c xs t=nextOn z t := by
  induction xs with
  | nil => exact ⟨c,by simp,rfl⟩
  | cons x xs ih =>
    rcases le_total (nextOn x t) (nextPoint c xs t) with h|h
    · exact ⟨x,by simp,min_eq_left h⟩
    · obtain ⟨z,hz,e⟩:=ih
      exact ⟨z,by simp only [List.mem_cons] at *;tauto,(min_eq_right h).trans e⟩

theorem positive_orders (n : ℕ) : ∀ z∈(stage n).current::(stage n).older, 0 < z.order := by
  induction n with
  | zero => intro z hz;simp [stage] at hz;subst z;decide
  | succ n ih =>
    intro z hz
    rcases List.mem_cons.mp hz with rfl|h
    · rw [order_at];omega
    · exact ih _ h

theorem advance (n : ℕ) :
    let c:=(stage n).current
    let u:=nextPoint c (stage n).older (lastPoint c)
    lastPoint c < u ∧ u ≤ c.phase := by
  dsimp only
  let c:=(stage n).current
  have pos : 0 < c.order := by dsimp [c];rw [order_at];omega
  have hp : (0:ℚ)<c.order := by exact_mod_cast pos
  constructor
  · obtain ⟨z,hz,e⟩:=next_mem c (stage n).older (lastPoint c)
    rw [e]
    exact next_gt _ _ (positive_orders _ _ hz)
  · apply (next_current_le c _ _).trans
    apply next_min _ pos (by change c.phase-1/c.order < c.phase;linarith [one_div_pos.mpr hp])
    exact ⟨0,by simp [c]⟩

theorem previous_between (n : ℕ) (hn : 1 ≤ n) :
    lastPoint (stage (n+1)).current < lastPoint (stage n).current ∧
      lastPoint (stage n).current < (stage (n+1)).current.phase := by
  let c:=(stage n).current
  let l:=lastPoint c
  let u:=nextPoint c (stage n).older l
  have h : l < u ∧ u ≤ c.phase := advance n
  have hn' : (1:ℚ)<c.order := by dsimp [c];rw [order_at];exact_mod_cast (by omega : 1 < n+1)
  have gap : u-l ≤ 1/c.order := by dsimp [l,lastPoint];linarith [h.2]
  have sep : 1/(c.order:ℚ) < 2/(c.order+1) := by
    apply (div_lt_div_iff₀ (by linarith) (by linarith)).mpr
    linarith
  change (l+u)/2-1/((c.order+1:ℕ):ℚ)<l ∧ l<(l+u)/2
  push_cast
  constructor <;> linarith [h.1,show 2/(c.order+1)=2*(1/(c.order+1:ℚ)) by ring]

end Conjectures.RotatingStars
