/-
Distances in the tetrastix graph

How large are the distance shells of the infinite tetrastix graph?

Allan C. Wechsler conjectured a repeating pattern in the sizes of the distance shells of
David Eppstein’s tetrastix graph. Its vertices are the points of the cubic lattice whose
three coordinates have mixed parity. Starting at (1,0,0), shells zero, one and two
contain 1, 4 and 12 vertices. At every larger radius n the count is 3n² + 2 for even n
and 3n² + 1 for odd n. The second differences are therefore 5, 8, 6, followed by
alternating 4 and 8.

The graph distance equals the Manhattan distance except at other vertices on the x-axis,
where a path must take a two-step detour. Grouping the lattice points by coordinate signs
and parities gives 48 admissible classes. Each class reduces to counting triples of
nonnegative integers of a prescribed sum. Earlier crystal-net tables list the first ten
shell sizes of the NbO net.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A342235.md
-/

module

public import Conjectures.TetrastixShells

/-! # The tetrastix coordination sequence (OEIS A342235)

The two nonzero axial vertices on each even Manhattan sphere move to
the next even graph sphere. All such transfers cancel from radius four
onwards. Radius two loses its two axial vertices.
-/

@[expose] public section
namespace Conjectures.Tetrastix
noncomputable section

def Away (n : ℕ) := {v : Vertex // ¬onAxis v.val ∧ norm v.val=n}
def Axial (d n : ℕ) := {v : Vertex // onAxis v.val ∧ norm v.val+d=n}
def shell (d n : ℕ) := {v : Vertex // (if onAxis v.val then norm v.val+d else norm v.val)=n}

instance awayFinite (n : ℕ) : Finite (Away n) := by
  let f (v : Away n) : manhattan n := ⟨v.val,v.property.2⟩
  exact Finite.of_injective f (fun _ _ h => Subtype.ext (congrArg (fun v : manhattan n => v.val) h))

theorem axis_info (d n : ℕ) : Finite (Axial d n) ∧
    Nat.card (Axial d n) = if d < n ∧ (n-d)%2=0 then 2 else 0 := by
  by_cases h : d < n ∧ (n-d)%2=0
  · rw [if_pos h]
    let t := n-d
    have ht : 0 < t := by dsimp [t]; omega
    have he : t%2=0 := h.2
    let pt (b : Bool) : Point := (if b then (t : ℤ) else -(t : ℤ),0,0)
    have va (b : Bool) : allowed (pt b) := by
      cases b <;> dsimp [pt,allowed] <;> omega
    have ax (b : Bool) : onAxis (pt b) := by
      cases b <;> dsimp [pt,onAxis] <;> omega
    have nu (b : Bool) : norm (pt b)+d=n := by
      cases b <;> simp [pt,norm,t] <;> omega
    let f (b : Bool) : Axial d n := ⟨⟨pt b,va b⟩,ax b,nu b⟩
    have inj : Function.Injective f := by
      intro b c eq
      have e := congrArg (fun v : Axial d n => v.val.val.1) eq
      cases b <;> cases c <;> simp [f,pt] at * <;> omega
    have sur : Function.Surjective f := by
      rintro ⟨⟨⟨x,y,z⟩,hv⟩,ha,hn⟩
      have hx : x≠0 := ha.1
      have hy : y=0 := ha.2.1
      have hz : z=0 := ha.2.2
      subst y
      subst z
      change x.natAbs+0+0+d=n at hn
      by_cases pos : 0 < x
      · refine ⟨true,Subtype.ext (Subtype.ext ?_)⟩
        change ((t : ℤ),0,0)=(x,0,0)
        have e : (t : ℤ)=x := by dsimp [t]; omega
        rw [e]
      · refine ⟨false,Subtype.ext (Subtype.ext ?_)⟩
        change (-(t : ℤ),0,0)=(x,0,0)
        have e : -(t : ℤ)=x := by dsimp [t]; omega
        rw [e]
    let e := Equiv.ofBijective f ⟨inj,sur⟩
    exact ⟨Finite.of_equiv Bool e,(Nat.card_congr e).symm.trans (by simp [Nat.card_eq_fintype_card])⟩
  · rw [if_neg h]
    have emp : IsEmpty (Axial d n) := by
      constructor
      rintro ⟨⟨⟨x,y,z⟩,hv⟩,ha,hn⟩
      have hx : x≠0 := ha.1
      have hy : y=0 := ha.2.1
      have hz : z=0 := ha.2.2
      subst y
      subst z
      change x.natAbs+0+0+d=n at hn
      dsimp only [allowed] at hv
      omega
    exact ⟨inferInstance,by simp⟩

def splitShell (d n : ℕ) : Away n ⊕ Axial d n ≃ shell d n where
  toFun
    | .inl v => ⟨v.val,by simpa only [if_neg v.property.1] using v.property.2⟩
    | .inr v => ⟨v.val,by simpa only [if_pos v.property.1] using v.property.2⟩
  invFun v := if h : onAxis v.val.val then
    .inr ⟨v.val,h,by simpa only [if_pos h] using v.property⟩ else
    .inl ⟨v.val,h,by simpa only [if_neg h] using v.property⟩
  left_inv := by
    rintro (v|v)
    · simp only [dif_neg v.property.1]
      rfl
    · simp only [dif_pos v.property.1]
      rfl
  right_inv := by
    intro v
    by_cases h : onAxis v.val.val
    · simp only [dif_pos h]; rfl
    · simp only [dif_neg h]; rfl

theorem shell_count (d n : ℕ) : Nat.card (shell d n)=
    Nat.card (Away n) + if d < n ∧ (n-d)%2=0 then 2 else 0 := by
  obtain ⟨hf,h⟩ := axis_info d n
  rw [← Nat.card_congr (splitShell d n),Nat.card_sum,h]

def sequence (n : ℕ) := Nat.card {v : Vertex // graph.dist origin v=n}

theorem remove_axis (n : ℕ) :
    sequence n + (if 0 < n ∧ n%2=0 then 2 else 0) =
    Nat.card (manhattan n) + (if 2 < n ∧ (n-2)%2=0 then 2 else 0) := by
  let zero : shell 0 n ≃ manhattan n := Equiv.subtypeEquivRight fun _ => by
    simp only [Nat.add_zero,ite_self]
  let two : shell 2 n ≃ {v : Vertex // graph.dist origin v=n} :=
    Equiv.subtypeEquivRight fun v => by
      rw [distance,length]
      by_cases h : onAxis v.val <;> simp only [h,if_true,if_false,add_zero]
  rw [sequence,← Nat.card_congr two,← Nat.card_congr zero,shell_count,shell_count,Nat.sub_zero]
  omega

theorem sphere_formula (n : ℕ) : sequence n=
    if n=0 then 1 else if n=2 then 12 else if n%2=0 then 3*n^2+2 else 3*n^2+1 := by
  have h := remove_axis n
  rw [manhattan_formula] at h
  by_cases h₀ : n=0
  · subst n
    norm_num at *
    assumption
  by_cases h₂ : n=2
  · subst n
    norm_num at *
    omega
  by_cases even : n%2=0
  · have hi : 2 < n := by omega
    have hp : (n-2)%2=0 := by omega
    simp [h₀,h₂,even,hi,hp,Nat.pos_of_ne_zero h₀] at *
    omega
  · have hp : ¬(2 < n ∧ (n-2)%2=0) := by omega
    simpa [h₀,h₂,even,hp] using h

def second (i : ℕ) : ℤ := (sequence (i+2) : ℤ)-2*(sequence (i+1) : ℤ)+sequence i

theorem wechsler (i : ℕ) : second i=
    if i=0 then 5 else if i=1 then 8 else if i=2 then 6 else if i%2=1 then 4 else 8 := by
  by_cases hi : i < 3
  · interval_cases i <;> norm_num [second,sphere_formula]
  have nz (j : ℕ) (hj : i ≤ j) : j≠0 ∧ j≠1 ∧ j≠2 := by omega
  have h₀ := nz i (by omega)
  have h₁ := nz (i+1) (by omega)
  by_cases even : i%2=0
  · have e₁ : (i+1)%2≠0 := by omega
    have e₂ : (i+2)%2=0 := by omega
    simp [second,sphere_formula,h₀,h₁,even,e₁,e₂]
    ring
  · have e : i%2=1 := by omega
    have e₁ : (i+1)%2=0 := by omega
    simp [second,sphere_formula,h₀,h₁,e,e₁]
    ring

#print axioms wechsler
end
end Conjectures.Tetrastix
