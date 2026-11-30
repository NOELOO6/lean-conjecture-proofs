module
public import Existence
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset

theorem tall (K : ℕ) : ∃ r, K<r ∧ K<arr r 0 := by
  classical
  let f := fun i => arr (K+1+i) 0
  have inj : Function.Injective f := by
    intro a b h
    have he := injective (a₁:=(K+1+a,0)) (a₂:=(K+1+b,0)) h
    have := congrArg Prod.fst he
    dsimp at this;omega
  by_contra! h
  have sub : (range (K+2)).image f ⊆ range (K+1) := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    apply mem_range.mpr
    have := h (K+1+i) (by omega)
    dsimp [f];omega
  have cnt := card_le_card sub
  rw [card_image_of_injective _ inj,card_range,card_range] at cnt
  omega

/-- For each prime there is an entire residue class of represented positive integers. -/
theorem represented_class (p : ℕ) (hp : p.Prime) : ∃ a : Fin p,
    ∀ m : ℕ, 0<m → m%p=a.val → ∃ r c, arr r c=m := by
  classical
  by_contra! miss
  choose v pv rv absent using miss
  let K := max p ((univ : Finset (Fin p)).sup v)
  have vk (a : Fin p) : v a ≤ K := (le_sup (f:=v) (mem_univ a)).trans (le_max_right ..)
  have pk : p≤K := le_max_left ..
  obtain ⟨r,hr,large⟩ := tall K
  let C := col arr r 0
  have low := col_lower (A:=arr) (r:=r) (c:=0) (t:=position r 0)
    (fun a b _ => admissible a b) (fun i hi => before (by omega))
  change r*(r+1)≤2*C at low
  have rle : r≤C := by
    have rr : 1≤r := by omega
    nlinarith [Nat.mul_le_mul_left r rr]
  let a : Fin p := ⟨(p-C%p)%p,Nat.mod_lt _ hp.pos⟩
  have dv : p ∣ C+v a := by
    apply Nat.dvd_of_mod_eq_zero
    rw [Nat.add_mod,rv]
    change (C%p+(p-C%p)%p)%p=0
    have rem := Nat.mod_lt C hp.pos
    by_cases hz : C%p=0
    · simp [hz]
    · rw [Nat.mod_eq_of_lt (by omega : p-C%p<p),Nat.add_sub_of_le rem.le,Nat.mod_self]
  have nonprime : ¬(C+v a).Prime := by
    intro q
    rcases (Nat.dvd_prime q).mp dv with e|e <;> have := hp.two_le <;> omega
  have cand : Eligible arr r 0 (v a) :=
    ⟨pv a,fun i j _ => absent a i j,by omega,fun _ => ⟨by change 2≤C+v a;have := hp.two_le;omega,nonprime⟩⟩
  have le := (least r 0).2 cand
  have := vk a
  omega
end PrimeArray
