module

public import Conjectures.DeletionRows

/-! # The infinite triangular array of queues

Column c has c+1 slots numbered from its bottom. Removing the bottom
of column i shifts its interior downward and shifts the tops of all
higher columns one column to the left.
-/

@[expose] public section
namespace Conjectures.ColumnDeletion
open Classical
noncomputable section
abbrev Board := ℕ → ℕ → ℕ
def initial : Board := fun c s => tri c+s
def oldCol (i c s : ℕ) := if s=c then skip i c else c
def oldSlot (i c s : ℕ) := if s=c then skip i c else if c=i then s+1 else s
def advance (b : Board) (i : ℕ) : Board := fun c s => b (oldCol i c s) (oldSlot i c s)

theorem advance_top (b : Board) (i c : ℕ) : advance b i c c=b (skip i c) (skip i c) := by
  simp [advance,oldCol,oldSlot]
theorem advance_interior (b : Board) (i c s : ℕ) (h : s<c) :
    advance b i c s=b c (if c=i then s+1 else s) := by
  simp [advance,oldCol,oldSlot,Nat.ne_of_lt h]

theorem valid_old (i c s : ℕ) (v : s≤c) :
    oldSlot i c s≤oldCol i c s ∧ (oldCol i c s≠i ∨ oldSlot i c s≠0) := by
  unfold oldCol oldSlot skip;split_ifs <;> omega
theorem old_inj {i c s d t : ℕ} (vs : s≤c) (vt : t≤d)
    (hc : oldCol i c s=oldCol i d t) (hs : oldSlot i c s=oldSlot i d t) :
    c=d ∧ s=t := by
  simp only [oldCol,oldSlot,skip] at hc hs
  split_ifs at * <;> omega

theorem old_surj {i c s : ℕ} (valid : s≤c) (away : c≠i ∨ s≠0) :
    ∃ d t,t≤d ∧ oldCol i d t=c ∧ oldSlot i d t=s := by
  by_cases z : i<c ∧ s=c
  · use c-1,c-1
    simp only [oldCol,oldSlot,if_pos rfl,skip]
    split_ifs <;> omega
  by_cases same : c=i
  · have lt : s-1<c := by omega
    refine ⟨c,s-1,lt.le,?_,?_⟩
    · rw [oldCol,if_neg (Nat.ne_of_lt lt)]
    · rw [oldSlot,if_neg (Nat.ne_of_lt lt),if_pos same];omega
  · use c,s
    simp only [oldCol,oldSlot,skip];split_ifs <;> omega

structure Correct (n : ℕ) (b : Board) : Prop where
  lower : ∀ c s,s≤c → n≤b c s
  covers : ∀ v,n≤v → ∃ c s,s≤c ∧ b c s=v
  unique : ∀ {c s d t},s≤c → t≤d → b c s=b d t → c=d ∧ s=t
  column : ∀ c s t,s<t → t≤c → b c s<b c t
  top : StrictMono (fun c => b c c)

theorem correct_initial : Correct 0 initial := by
  constructor
  · intros;omega
  · intro v _
    obtain ⟨c,s,sz,e⟩:=cell_row 0 v
    exact ⟨c,s,by omega,by simpa [rowStart,initial] using e.symm⟩
  · intro c s d t vs vt h
    exact row_unique (r:=0) (t:=c) (s:=d) (u:=s) (v:=t) (by omega) (by omega)
      (by simpa [rowStart,initial] using h)
  · intro c s t st _;unfold initial;omega
  · intro c d cd;change tri c+c<tri d+d;have m:=tri_mono cd.le;omega

theorem bottom_exists {n : ℕ} {b : Board} (h : Correct n b) : ∃ i,b i 0=n := by
  obtain ⟨c,s,sz,e⟩:=h.covers n le_rfl
  by_cases z : s=0
  · exact ⟨c,z ▸ e⟩
  · have :=h.column c 0 s (by omega) sz
    have :=h.lower c 0 (by omega);omega

theorem correct_step {n i : ℕ} {b : Board} (h : Correct n b) (hit : b i 0=n) :
    Correct (n+1) (advance b i) := by
  constructor
  · intro c s vs;unfold advance
    obtain ⟨v,away⟩:=valid_old i c s vs
    have l:=h.lower _ _ v
    by_contra! bad
    have eq:=h.unique v (Nat.zero_le i) (show b (oldCol i c s) (oldSlot i c s)=b i 0 by omega)
    omega
  · intro v hv
    obtain ⟨c,s,sz,eq⟩:=h.covers v (by omega)
    have away : c≠i ∨ s≠0 := by
      by_contra! z;obtain ⟨rfl,rfl⟩:=z;omega
    obtain ⟨d,t,sd,a,f⟩:=old_surj sz away
    exact ⟨d,t,sd,by simp only [advance,a,f,eq]⟩
  · intro c s d t vs vt e
    have pr:=h.unique (valid_old i c s vs).1 (valid_old i d t vt).1 e
    exact old_inj vs vt pr.1 pr.2
  · intro c s t st tc
    have sc : s<c := by omega
    rw [advance_interior b i c s sc]
    by_cases last : t=c
    · subst t;rw [advance_top]
      by_cases left : c< i
      · rw [skip,if_pos left,if_neg (by omega : c≠i)]
        exact h.column _ _ _ sc le_rfl
      · rw [skip,if_neg left]
        have hi:=h.top (Nat.lt_succ_self c)
        by_cases same : c=i
        · rw [if_pos same]
          rcases Nat.eq_or_lt_of_le (by omega : s+1≤c) with eq|lt
          · rwa [eq]
          · exact (h.column _ _ _ lt le_rfl).trans hi
        · rw [if_neg same];exact (h.column _ _ _ sc le_rfl).trans hi
    · rw [advance_interior b i c t (by omega)]
      by_cases same : c=i
      · rw [if_pos same,if_pos same];exact h.column _ _ _ (by omega) (by omega)
      · rw [if_neg same,if_neg same];exact h.column _ _ _ st tc
  · intro c d cd;change advance b i c c<advance b i d d
    rw [advance_top,advance_top];exact h.top (skip_strict i cd)

def choose (b : Board) (n : ℕ) := if h : ∃ i,b i 0=n then Nat.find h else 0
def board : ℕ → Board | 0 => initial | n+1 => advance (board n) (choose (board n) n)
def game (n : ℕ) := choose (board n) n

theorem choose_hits {n : ℕ} {b : Board} (h : Correct n b) : b (choose b n) 0=n := by
  have ex:=bottom_exists h
  rw [choose,dif_pos ex];exact Nat.find_spec ex

theorem board_correct (n : ℕ) : Correct n (board n) := by
  induction n with
  | zero => exact correct_initial
  | succ n ih => exact correct_step ih (choose_hits ih)
theorem hit (n : ℕ) : board n (game n) 0=n := choose_hits (board_correct n)

end
end Conjectures.ColumnDeletion
