module

public import Conjectures.ColumnBoard
public import Conjectures.DeletionPlacement

/-! # How the initial top cells encode the second deletion layer -/

@[expose] public section
namespace Conjectures.ColumnDeletion
open Classical
noncomputable section

theorem interior_moves {n c s : ℕ} (hs : s<c) (future : n<board n c s) :
    ∃ t,t<c ∧ board (n+1) c t=board n c s := by
  change ∃ t,t<c ∧ advance (board n) (game n) c t=board n c s
  by_cases same : c=game n
  · have nz : s≠0 := by
      intro z;rw [z,same,hit] at future;omega
    use s-1
    have lt : s-1<c := by omega
    rw [advance_interior _ _ _ _ lt,if_pos same,Nat.sub_add_cancel (by omega)]
    exact ⟨lt,rfl⟩
  · exact ⟨s,hs,by rw [advance_interior _ _ _ _ hs,if_neg same]⟩

theorem interior_stays (d n c s : ℕ) (sc : s<c) (value : board n c s=n+d) :
    game (n+d)=c := by
  induction d generalizing n s with
  | zero =>
    simp only [Nat.add_zero] at value ⊢
    exact ((board_correct n).unique (Nat.zero_le (game n)) sc.le ((hit n).trans value.symm)).1
  | succ d ih =>
    obtain ⟨t,ht,e⟩:=interior_moves (n:=n) sc (by omega)
    rw [show n+d.succ=(n+1)+d by omega]
    apply ih (n+1) t ht;omega

theorem interior_label (n c s : ℕ) (sc : s<c) : game (board n c s)=c := by
  have ge:=(board_correct n).lower c s sc.le
  have e : board n c s=n+(board n c s-n) := by omega
  nth_rw 1 [e];exact interior_stays _ n c s sc e

theorem top_labels (n c : ℕ) : board n c c=kept 1 (vacancy game n c) := by
  induction n generalizing c with
  | zero => simp [board,initial,kept,vacancy,add_comm]
  | succ n ih =>
    change advance (board n) (game n) c c=kept 1 (vacancy game n (skip (game n) c))
    rw [advance_top,ih]

theorem same_letter (n : ℕ) : game (kept 1 (address game n))=game n := by
  rw [address,←top_labels]
  let c:=game n
  change game (board n c c)=c
  by_cases zero : c=0
  · have eq : board n c c=n := by
      have h : board n c 0=n := hit n
      rwa [zero] at h ⊢
    rw [eq]
  · have lt : c-1<c := by omega
    have e : board (n+1) c (c-1)=board n c c := by
      change advance (board n) c c (c-1)=_
      rw [advance_interior _ _ _ _ lt,if_pos rfl,Nat.sub_add_cancel (by omega)]
    rw [←e];exact interior_label _ _ _ lt

theorem every_top (j : ℕ) : ∃ n,address game n=j := by
  let n:=kept 1 j+1
  rcases slot_status game n j with ⟨s,_,e⟩|⟨c,e⟩
  · exact ⟨s,e⟩
  · have l:=(board_correct n).lower c c le_rfl
    rw [top_labels,e] at l
    dsimp [n] at l;omega

theorem original_placement : erase 1 game=place game := by
  funext j;obtain ⟨n,rfl⟩:=every_top j
  rw [place_at];exact same_letter n

theorem original_layout : Layout 1 game := by
  intro t;constructor
  · intro u hu
    have e : rowStart 1 t+u=kept 1 t := by simp [rowStart,kept,show u=0 by omega]
    rw [e]
    obtain ⟨n,hn⟩:=every_top t
    have lower:=(vacancy_bounds game n (game n)).1
    change game n≤address game n at lower
    rwa [←hn,same_letter]
  · intro j hj
    have e : rowStart 1 t+1+j=board 0 (t+1) j := by
      change rowStart 1 t+1+j=tri (t+1)+j
      unfold rowStart;rw [tri];ring
    rw [e];exact interior_label 0 (t+1) j hj

theorem hasler_sada (r : ℕ) : Layout (r+1) (layers game r) :=
  (all_layers original_layout original_placement r).1

end
end Conjectures.ColumnDeletion
