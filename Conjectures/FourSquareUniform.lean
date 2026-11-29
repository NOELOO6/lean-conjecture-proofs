module

public import Conjectures.FourSquareBalance

/-! # A uniform bound from Legendre's three-square theorem

Choose one coordinate equal to floor(sqrt(n/2)) or its successor.
For n not divisible by eight, a suitable parity makes the complement
an admissible sum of three squares. Each remaining coordinate is at
most floor(sqrt(n/2))+1.
-/

@[expose] public section
namespace Conjectures.FourSquareBalance

def ThreeSquares := ∀ n : ℕ,(¬∃ a b : ℕ,n=4^a*(8*b+7)) →
  ∃ x y z : ℕ,x^2+y^2+z^2=n

theorem parity_choice {n : ℕ} (good : n%8≠0) (t : ℕ) :
    ∃ x, (x=t ∨ x=t+1) ∧ (n+8-x^2%8)%8 ∈ ([1,2,3,5,6]:List ℕ) := by
  have choose (p : ℕ) (hp : p<2) : ∃ x,(x=t ∨ x=t+1) ∧ x%2=p := by
    by_cases h : t%2=p
    · exact ⟨t,Or.inl rfl,h⟩
    · exact ⟨t+1,Or.inr rfl,by omega⟩
  let p := if n%8=1 ∨ n%8=5 then 0 else 1
  obtain ⟨x,where_,hx⟩:=choose p (by dsimp [p];split <;> omega)
  refine ⟨x,where_,?_⟩
  have hs:=sq_res x
  dsimp [p] at hx
  simp only [List.mem_cons,List.mem_singleton]
  split_ifs at hx <;> omega

theorem primitive_upper (three : ThreeSquares) {n : ℕ} (hn : 18≤n) (good : n%8≠0) :
    minimum n≤(n/2).sqrt+1 := by
  let t:=(n/2).sqrt
  have low : t^2≤n/2 := Nat.sqrt_le' _
  have high : n/2<(t+1)^2 := Nat.lt_succ_sqrt' _
  have ht : 3≤t := Nat.le_sqrt'.mpr (by omega)
  obtain ⟨x,hx,mod⟩:=parity_choice good t
  have xb : x≤t+1 := by omega
  have xx : x^2≤n := by
    have := Nat.pow_le_pow_left xb 2
    have : (t+1)^2≤2*t^2 := by nlinarith [Nat.mul_le_mul (show 3≤t by omega) (show 3≤t by omega)]
    omega
  have congr : (n-x^2)%8=(n+8-x^2%8)%8 := by omega
  rw [←congr] at mod
  have avoid (u : ℕ) (m : u%8 ∈ ([1,2,3,5,6]:List ℕ)) : ¬∃ a b : ℕ,u=4^a*(8*b+7) := by
    simp at m
    rintro ⟨a,b,e⟩
    cases a with
    | zero => simp only [pow_zero,one_mul] at e;omega
    | succ a =>
      have dv : 4∣u := ⟨4^a*(8*b+7),by rw [e,pow_succ 4 a];ring⟩
      obtain ⟨j,ej⟩:=dv;omega
  have ok:=avoid (n-x^2) mod
  obtain ⟨y,z,w,e⟩:=three _ ok
  have xs : t^2≤x^2 := Nat.pow_le_pow_left (by omega : t≤x) 2
  have nh : n<2*(t+1)^2 := by omega
  have add:=Nat.sub_add_cancel xx
  have lim : n-x^2<(t+2)^2 := by nlinarith
  have small (a : ℕ) (ha : a^2≤n-x^2) : a≤t+1 := by
    by_contra! h
    have :=Nat.pow_le_pow_left (by omega : t+2≤a) 2
    omega
  exact min_le ⟨x,y,z,w,by omega,xb,small y (by omega),small z (by omega),small w (by omega)⟩

theorem large_bound (three : ThreeSquares) {n : ℕ} (hn : 4608≤n) (h : n%8≠0) :
    324*(minimum n)^2≤169*n := by
  let t := (n/2).sqrt
  have ht : 48≤t := Nat.le_sqrt'.mpr (by omega)
  have l : t^2≤n/2 := Nat.sqrt_le' _
  have up:=primitive_upper three (by omega : 18≤n) h
  have sq:=Nat.pow_le_pow_left up 2
  change minimum n^2≤(t+1)^2 at sq
  have aux : 324*(t+1)^2≤338*t^2 := by
    obtain ⟨v,hv⟩:=Nat.exists_eq_add_of_le ht
    rw [hv];nlinarith
  omega

end Conjectures.FourSquareBalance
