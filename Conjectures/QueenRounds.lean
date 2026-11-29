module

public import Conjectures.QueenInitial

/-! # Least legal moves on the right, top, left and bottom of a shell -/

@[expose] public section
namespace Conjectures.QueenSpiral
noncomputable section

theorem right_move {s : State} {r : ℕ} (hr : 3≤r)
    (b : Board s (1-r) (r-1) (1-r) (r-1)) :
    blackMove s=index r .right ∧ Board (afterBlack s) (1-r) r (1-r) (r-1) := by
  have gx : goodB (r:ℤ) := by unfold goodB;omega
  have eq : spiral (index r .right)=bPoint r := at_index hr _
  have win : blackMove s=index r .right := by
    apply next_eq (black_legal b eq gx (by unfold Inside;omega))
    intro i hi
    have box:=earlier_box hr hi
    change Inside (1-r) r (spiral i).1 ∧ Inside (1-r) (r-1) (spiral i).2 at box
    apply black_illegal b
    apply black_coverage (r:=(r:ℤ)) (x:=(spiral i).1) (y:=(spiral i).2) (target:=r) (by exact_mod_cast hr) _ box.2 (by omega) _ (earlier_ne hr hi)
    · obtain ⟨l,u⟩:=box.1;exact ⟨by omega,u⟩
    · obtain ⟨l,u⟩:=box.1;unfold Inside;omega
  refine ⟨win,⟨?_,b.red⟩⟩
  change spans (insert (blackMove s) s.black) bPoint goodB _ _
  rw [win];apply span_extend b.black eq gx;intro x;unfold Inside;omega

theorem top_move {s : State} {r : ℕ} (hr : 3≤r)
    (b : Board s (1-r) r (1-r) (r-1)) :
    redMove s=index r .top ∧ Board (afterRed s) (1-r) r (1-r) r := by
  have gy : goodR (r:ℤ) := by unfold goodR;omega
  have eq : spiral (index r .top)=rPoint r := at_index hr _
  have win : redMove s=index r .top := by
    apply next_eq (red_legal b eq gy (by unfold Inside;omega))
    intro i hi
    have box:=earlier_box hr hi
    change Inside (1-r) r (spiral i).1 ∧ Inside (1-r) r (spiral i).2 at box
    apply red_illegal b
    apply red_coverage (r:=(r:ℤ)) (x:=(spiral i).1) (y:=(spiral i).2) (target:=r) (by exact_mod_cast hr) _ box.1 (by omega) _ (earlier_ne hr hi)
    · obtain ⟨l,u⟩:=box.2;exact ⟨by omega,u⟩
    · obtain ⟨l,u⟩:=box.2;unfold Inside;omega
  refine ⟨win,⟨b.black,?_⟩⟩
  change spans (insert (redMove s) s.red) rPoint goodR _ _
  rw [win];apply span_extend b.red eq gy;intro x;unfold Inside;omega

theorem left_move {s : State} {r : ℕ} (hr : 3≤r)
    (b : Board s (1-r) r (1-r) r) :
    blackMove s=index r .left ∧ Board (afterBlack s) (-r:ℤ) r (1-r) r := by
  have gx : goodB (-(r:ℤ)) := by unfold goodB;omega
  have eq : spiral (index r .left)=bPoint (-r:ℤ) := at_index hr _
  have win : blackMove s=index r .left := by
    apply next_eq (black_legal b eq gx (by unfold Inside;omega))
    intro i hi
    have box:=earlier_box hr hi
    change Inside (-r:ℤ) r (spiral i).1 ∧ Inside (1-r) r (spiral i).2 at box
    apply black_illegal b
    apply black_coverage (r:=(r:ℤ)) (x:=(spiral i).1) (y:=(spiral i).2) (target:= -(r:ℤ)) (by exact_mod_cast hr) box.1 box.2 (by omega) _ (earlier_ne hr hi)
    obtain ⟨l,u⟩:=box.1;unfold Inside;omega
  refine ⟨win,⟨?_,b.red⟩⟩
  change spans (insert (blackMove s) s.black) bPoint goodB _ _
  rw [win];apply span_extend b.black eq gx;intro x;unfold Inside;omega

theorem bottom_move {s : State} {r : ℕ} (hr : 3≤r)
    (b : Board s (-r:ℤ) r (1-r) r) :
    redMove s=index r .bottom ∧ Board (afterRed s) (-r:ℤ) r (-r:ℤ) r := by
  have gy : goodR (-(r:ℤ)) := by unfold goodR;omega
  have eq : spiral (index r .bottom)=rPoint (-r:ℤ) := at_index hr _
  have win : redMove s=index r .bottom := by
    apply next_eq (red_legal b eq gy (by unfold Inside;omega))
    intro i hi
    have box:=earlier_box hr hi
    change Inside (-r:ℤ) r (spiral i).1 ∧ Inside (-r:ℤ) r (spiral i).2 at box
    apply red_illegal b
    apply red_coverage (r:=(r:ℤ)) (x:=(spiral i).1) (y:=(spiral i).2) (target:= -(r:ℤ)) (by exact_mod_cast hr) box.2 box.1 (by omega) _ (earlier_ne hr hi)
    obtain ⟨l,u⟩:=box.2;unfold Inside;omega
  refine ⟨win,⟨b.black,?_⟩⟩
  change spans (insert (redMove s) s.red) rPoint goodR _ _
  rw [win];apply span_extend b.red eq gy;intro x;unfold Inside;omega

end
end Conjectures.QueenSpiral
