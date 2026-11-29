import Conjectures.A214979

/-!
# The complete zero set for A214979 and A214980

Within the half-open interval [L(j+1),L(j+2)), the only ties are one or two
below the upper endpoint for even j. For odd j the offsets are one, two,
three and five, retaining only those in the stated interval. This sharpens
the infinite family in Kimberling’s 2020 conjecture.
-/

namespace Conjectures.KimberlingDigitTotals

open Conjectures.KimberlingDigitTotals.Ordered

def pre (l : Word) (r : ℕ) := (l.take r).sum

theorem fibWord_length (n : ℕ) : (fibWord n).length=Nat.fib n := by
  rw [← fib_prefix]; simp [digitPrefix]

private theorem pre_bump (l : Word) (r : ℕ) : pre (bump l) r=pre l r+min r l.length := by
  simp [pre,bump_take,bump_sum,List.length_take]

private theorem pre_join (a b : Word) (r : ℕ) : pre (a++b) r=pre a r+pre b (r-a.length) := by
  simp [pre,List.take_append]

private theorem swap_strict (a : Word) {r : ℕ} (h₁ : 0<r) (h₂ : r<2*a.length) :
    pre (a++bump a) r < pre (bump a++a) r := by
  simp only [pre_join,pre_bump,show (bump a).length=a.length by simp [bump]]
  omega

/-- With a common suffix, the first Fibonacci interchange is strict at
every interior prefix except possibly the last interior point. -/
theorem strict_rotation (j r : ℕ) (h₁ : 0<r) (h₂ : r+1<Nat.fib (j+2)) :
    pre (fibWord (j+1)++bump (fibWord j)) r < pre (bump (fibWord j)++fibWord (j+1)) r := by
  induction j using Nat.twoStepInduction generalizing r with
  | zero => simp at h₂
  | one => norm_num [Nat.fib_add_two] at h₂; omega
  | more j ih _ =>
    change r+1 < Nat.fib (j+4) at h₂
    let a:=fibWord (j+2)
    let b:=bump (fibWord (j+1))
    let c:=fibWord (j+1)
    let d:=bump (fibWord j)
    have ha : a.length=Nat.fib (j+2) := fibWord_length _
    have hc : c.length=Nat.fib (j+1) := fibWord_length _
    have hb : b.length=Nat.fib (j+1) := by simp [b,bump,fibWord_length]
    have hl : (bump a).length=a.length := by simp [bump]
    change pre ((a++b)++bump a) r < pre (bump a++(a++b)) r
    let mid := a++(bump a++b)
    have H₁ : Dominates (bump a++(a++b)) mid := by
      simpa only [mid,List.append_assoc] using (swap_copy a).append (Dominates.refl b)
    have H₂ : Dominates mid ((a++b)++bump a) := by
      have h := (Dominates.refl a).append (rotations (j+1)).2.bumped
      simpa only [mid,bump_append,List.append_assoc,a,b] using h
    by_cases hs : r<2*a.length
    · have h0 := swap_strict a h₁ hs
      have H : pre mid r < pre (bump a++(a++b)) r := by
        dsimp only [mid]
        rw [← List.append_assoc, ← List.append_assoc]
        simp only [pre_join,pre_bump,List.length_append,hl] at h0 ⊢
        omega
      exact (H₂.pref r).trans_lt H
    · let p:=r-a.length
      let q:=p-c.length
      have hp : r-a.length=p := rfl
      have hF : Nat.fib (j+4)=Nat.fib (j+2)+Nat.fib (j+3) := Nat.fib_add_two
      have hF' : Nat.fib (j+3)=Nat.fib (j+1)+Nat.fib (j+2) := Nat.fib_add_two
      have hF'' : Nat.fib (j+2)=Nat.fib j+Nat.fib (j+1) := Nat.fib_add_two
      have hq₁ : 0<q := by
        by_cases hj : j=0
        · subst j; norm_num [Nat.fib_add_two] at ha hc h₂; dsimp [p,q]; omega
        · have ht := Nat.fib_pos.mpr (Nat.pos_of_ne_zero hj)
          dsimp [q,p]; omega
      have hq₂ : q+1<Nat.fib (j+2) := by dsimp [q,p]; omega
      have hinner := ih q hq₁ hq₂
      have hflip : pre (c++(c++d)) p < pre ((c++d)++c) p := by
        rw [List.append_assoc]
        simp only [pre_join] at hinner ⊢
        dsimp [q,c,d] at *; omega
      have hr : pre (b++bump a) p < pre (bump a++b) p := by
        change pre (bump c++bump (c++d)) p < pre (bump (c++d)++bump c) p
        rw [←bump_append,←bump_append,pre_bump,pre_bump]
        simp only [List.length_append]; omega
      have H : pre ((a++b)++bump a) r < pre mid r := by
        rw [List.append_assoc]; dsimp only [mid]
        simp only [pre_join, hp] at hr ⊢; omega
      exact H.trans_le (H₁.pref r)

open Conjectures.KimberlingDigitTotals.Ordered

def blockTie (j r : ℕ) := pre (zBlock j) r=pre (lBlock j) r
def tailWord (j : ℕ) : Word := (bump (fibWord (j+1)) ++ fibWord (j+2)) ++ bump (fibWord (j+1))

private theorem prefix_join' (a b : Word) (r : ℕ) : pre (a++b) r=pre a r+pre b (r-a.length) := by
  simp [pre,List.take_append]
private theorem pre_after (a b : Word) (r : ℕ) : pre (a++b) (a.length+r)=a.sum+pre b r := by
  simp [pre,List.take_append,List.take_of_length_le]
private theorem pre_bumped (a : Word) (r : ℕ) : pre (bump a) r=pre a r+min r a.length := by
  simp [pre,bump_take,bump_sum]
theorem z_len (j : ℕ) : (zBlock j).length=lucas (j+2) := by rw [← zBlock_eq]; simp [digitPrefix]
theorem l_len (j : ℕ) : (lBlock j).length=lucas (j+2) := by simp [lBlock,digitPrefix]

theorem z_split (j : ℕ) : zBlock (j+2)=zBlock (j+1)++bump (tailWord j) := by
  simp only [zBlock, tailWord, fibWord,bump_append,List.append_assoc]

theorem tail_dom (j : ℕ) : Dominates (tailWord j) (zBlock j) := by
  simpa only [tailWord,zBlock,fibWord,List.append_assoc] using (rotations (j+1)).1.append (Dominates.refl (bump (fibWord (j+1))))

theorem new_tie (j r : ℕ) : blockTie (j+2) (lucas (j+3)+r) ↔ pre (tailWord j) r=pre (lBlock j) r := by
  have hz := z_len (j+1)
  have hl := l_len (j+1)
  have hsum := (block_dom (j+1)).total
  have hlen := (tail_dom j).len.trans (block_dom j).len
  unfold blockTie
  rw [z_split,lBlock_step,← hz,pre_after,hz,←hl,pre_after,hsum,pre_bumped,pre_bumped,hlen]
  omega

theorem inherits (j r : ℕ) (h : blockTie (j+2) (lucas (j+3)+r)) : blockTie j r := by
  have h₁ := (tail_dom j).pref r
  have h₂ := (block_dom j).pref r
  have h₃ := (new_tie j r).mp h
  unfold blockTie pre at *; omega

theorem last_part (j r : ℕ) (h : Nat.fib (j+3)≤r) :
    blockTie (j+2) (lucas (j+3)+r) ↔ blockTie j r := by
  rw [new_tie,blockTie]
  let a:=fibWord (j+2)
  let b:=bump (fibWord (j+1))
  change (pre ((b++a)++b) r=_) ↔ (pre ((a++b)++b) r=_)
  have ha : a.length=Nat.fib (j+2) := fibWord_length _
  have hb : b.length=Nat.fib (j+1) := by simp [b,bump,fibWord_length]
  have hf : Nat.fib (j+3)=Nat.fib (j+1)+Nat.fib (j+2) := Nat.fib_add_two
  have h₁ : (b++a).length≤r := by simp [ha,hb]; omega
  have h₂ : (a++b).length≤r := by simp [ha,hb]; omega
  rw [prefix_join' (b++a),prefix_join' (a++b)]
  have he₁ : pre (b++a) r=(b++a).sum := by simp only [pre,List.take_of_length_le h₁]
  have he₂ : pre (a++b) r=(a++b).sum := by simp only [pre,List.take_of_length_le h₂]
  rw [he₁,he₂]
  simp only [List.length_append,List.sum_append,Nat.add_comm a.length b.length,Nat.add_comm a.sum b.sum]


theorem first_part (j r : ℕ) (hr : 0<r) (hu : r+1<Nat.fib (j+3)) :
    ¬blockTie (j+2) (lucas (j+3)+r) := by
  intro h
  have ht := strict_rotation (j+1) r hr hu
  let a:=fibWord (j+2)
  let b:=bump (fibWord (j+1))
  have h₁ : pre (a++b) r < pre (b++a) r := ht
  have h₂ : pre (zBlock j) r < pre (tailWord j) r := by
    change pre ((a++b)++b) r < pre ((b++a)++b) r
    rw [prefix_join' (a++b), prefix_join' (b++a)]
    simp only [List.length_append,Nat.add_comm a.length b.length]; omega
  have h₃ := (new_tie j r).mp h
  have h₄ := (block_dom j).pref r
  unfold pre at *; omega

open Conjectures.KimberlingDigitTotals.Ordered

def endpointOffset (j x : ℕ) : Prop :=
  x=lucas (j+2) ∨ x+1=lucas (j+2) ∨
    (j%2=1 ∧ (x+2=lucas (j+2) ∨ x+4=lucas (j+2)))
private instance (j x : ℕ) : Decidable (endpointOffset j x) := by unfold endpointOffset; infer_instance
private instance (j x : ℕ) : Decidable (blockTie j x) := by unfold blockTie; infer_instance

private theorem starts (j : ℕ) (hj : j<6) :
    ∀ x : Fin (lucas (j+2)+1), lucas (j+1)<x.val → (blockTie j x ↔ endpointOffset j x) := by
  rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

private theorem left_gap (k : ℕ) (hk : 4≤k) : lucas (k+1)+1 < Nat.fib (k+3) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  have hl := lucas_fib (j+3)
  have ha : Nat.fib (j+7)=Nat.fib (j+5)+Nat.fib (j+6) := Nat.fib_add_two
  have hb : Nat.fib (j+5)=Nat.fib (j+3)+Nat.fib (j+4) := Nat.fib_add_two
  have hc : 2≤Nat.fib (j+4) := by
    exact (by decide : 2≤Nat.fib 3).trans (Nat.fib_mono (by omega))
  change lucas (j+3+2)=Nat.fib (j+6)+Nat.fib (j+4) at hl
  have h3 : 2≤Nat.fib (j+3) := (by decide : 2≤Nat.fib 3).trans (Nat.fib_mono (by omega))
  rw [show 4+j+1=j+3+2 by omega,show 4+j+3=j+7 by omega,hl]
  omega

private theorem small_tail (k r : ℕ) (hk : 4≤k) (h : endpointOffset k r) :
    Nat.fib (k+3) ≤ r := by
  have hl := lucas_fib k
  have hf : 4≤Nat.fib (k+1) := (by decide : 4≤Nat.fib 5).trans (Nat.fib_mono (by omega))
  unfold endpointOffset at h; omega

private theorem shift_offset (k r : ℕ) :
    endpointOffset (k+2) (lucas (k+3)+r) ↔ endpointOffset k r := by
  have hl : lucas (k+4)=lucas (k+3)+lucas (k+2) := rfl
  unfold endpointOffset
  change (_=lucas (k+4) ∨ _=lucas (k+4) ∨ (_ ∧ (_=lucas (k+4) ∨ _=lucas (k+4)))) ↔ _
  omega

theorem tie_locations (j x : ℕ) (hl : lucas (j+1)<x) (hu : x≤lucas (j+2)) :
    blockTie j x ↔ endpointOffset j x := by
  induction j using Nat.strong_induction_on generalizing x with
  | h j ih =>
    by_cases hj : j<6
    · exact starts j hj ⟨x,by omega⟩ hl
    · let k:=j-2
      have he : j=k+2 := by dsimp [k]; omega
      have hk : 4≤k := by dsimp [k]; omega
      have hs : k<j := by omega
      let r:=x-lucas (k+3)
      have hl' : lucas (k+3)<x := by rw [he] at hl; exact hl
      have hx : x=lucas (k+3)+r := by dsimp [r]; omega
      have hp : 0<r := by dsimp [r]; omega
      have hf : lucas (k+4)=lucas (k+3)+lucas (k+2) := rfl
      have hle : r≤lucas (k+2) := by rw [he] at hu; change x≤lucas (k+4) at hu; omega
      rw [he,hx,shift_offset]
      by_cases hfirst : r≤lucas (k+1)
      · have hgap := left_gap k hk
        have hno := first_part k r hp (by omega)
        exact ⟨fun h => (hno h).elim,fun h => by have := small_tail k r hk h; omega⟩
      · have Hind := ih k hs r (by omega) hle
        constructor
        · exact fun h => Hind.mp (inherits _ _ h)
        · intro h
          exact (last_part k r (small_tail _ _ hk h)).mpr (Hind.mpr h)

/-- Classification in the inclusive indexing of A214979/A214980. -/
theorem exact_zero_positions (j n : ℕ) (hl : lucas (j+1)≤n) (hu : n<lucas (j+2)) :
    lucasTotal n=fibonacciTotal n ↔ endpointOffset j (n+1) := by
  have h := tie_locations j (n+1) (by omega) (by omega)
  unfold blockTie pre at h
  rw [←zBlock_eq,lBlock,prefix_take _ (by omega),prefix_take _ (by omega),prefix_sum,prefix_sum] at h
  exact eq_comm.trans h

open Conjectures.KimberlingDigitTotals.Ordered Conjectures.KimberlingDigitTotals.Fuel

/-- The same zero set for the fuel-based registry definition. -/
theorem exact_fuel_zeros (j n : ℕ) (hl : lucas (j+1)≤n) (hu : n<lucas (j+2)) :
    U n=V n ↔ endpointOffset j (n+1) := by
  rw [(tie_equiv_n n).1,(tie_equiv_n n).2]
  exact exact_zero_positions j n hl hu

end Conjectures.KimberlingDigitTotals
