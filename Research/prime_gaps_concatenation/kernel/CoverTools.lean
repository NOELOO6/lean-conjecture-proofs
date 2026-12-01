import Packets

namespace FiroozCert
open Firoozbakht

theorem psFrom_count (lo n : ℕ) :
    Nat.count Nat.Prime (lo+n) = Nat.count Nat.Prime lo + (psFrom lo n).length := by
  induction n generalizing lo with
  | zero => simp [psFrom]
  | succ n ih =>
    have tail := ih (lo+1)
    rw [Nat.count_succ] at tail
    rw [show lo+(n+1)=lo+1+n by omega,tail,psFrom]
    by_cases h : lo.Prime <;> simp [h,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem block_take (s a b : ℕ) (h : a ≤ b) : (block s b).take a = block s a := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [block_add', List.take_left' (block_length s a)]

theorem alternating_append (xs ys : List ℕ) :
    alternating (xs++ys) = (-1:R)^ys.length * alternating xs + alternating ys := by
  induction xs with
  | nil => simp [alternating]
  | cons p ps ih =>
    simp only [List.cons_append, alternating, List.length_append, pow_add,ih]
    ring

scoped notation "From" => (Nat.count Nat.Prime (10^16+1))

def At (off i : ℕ) : Prop := Nat.count Nat.Prime (10^16+1+off) = From+i

def Prefix (s t : ℕ) (a b : R) :=
  ordinary (block s t) = a ∧ alternating (block s t) = b

theorem start_count (x : ℕ) : Nat.count Nat.Prime (x+0) = Nat.count Nat.Prime x+0 := by simp only [Nat.add_zero]

theorem at_zero : At 0 0 := start_count (10^16+1)

theorem prefix_zero : Prefix From 0 0 0 := by simp [Prefix,block,ordinary,alternating]

theorem at_next {off i span n : ℕ} {ps : List ℕ}
    (prev : At off i) (hp : psFrom (10^16+1+off) span = ps) (len : ps.length = n) :
    At (off+span) (i+n) := by
  unfold At at *
  rw [← Nat.add_assoc,psFrom_count,hp,len,prev,Nat.add_assoc]

theorem local_prefix {off i span j : ℕ} {ps : List ℕ} {a b : R}
    (prev : At off i) (hp : psFrom (10^16+1+off) span = ps)
    (hj : j ≤ ps.length) (sums : ordinary (ps.take j) = a ∧ alternating (ps.take j) = b) :
    Prefix (From+i) j a b := by
  have act := actual_block (10^16+1+off) span
  rw [hp,prev] at act
  have eq := congrArg (List.take j) act
  rw [block_take _ _ _ hj] at eq
  simpa only [Prefix,eq] using sums

theorem ordinary_append (xs ys : List ℕ) : ordinary (xs++ys) = ordinary xs + ordinary ys := by
  have cons (p : ℕ) (ps : List ℕ) : ordinary (p::ps) = (p:R) + ordinary ps := rfl
  induction xs with
  | nil => simp only [List.nil_append,show ordinary [] = 0 from rfl,zero_add]
  | cons p ps ih => rw [List.cons_append,cons,cons,ih,add_assoc]

theorem join_prefix {s t k : ℕ} {a b c d : R} (h : Prefix s t a b)
    (h' : Prefix (s+t) k c d) :
    Prefix s (t+k) (a+c) ((-1:R)^k*b+d) := by
  obtain ⟨u,v⟩ := h
  obtain ⟨w,z⟩ := h'
  unfold Prefix
  rw [block_add',ordinary_append,u,w,alternating_append,block_length,v,z]
  exact ⟨rfl,rfl⟩

theorem in_window {off n t : ℕ} (a : At off n) (hu : 10^16+1+off ≤ 10^17) (ht : t ≤ n) :
    ∀ p ∈ block From t, sign (width p) = -1 := by
  have hi : From+t ≤ below 17 := by
    calc From+t ≤ From+n := Nat.add_le_add_left ht _
         _ = Nat.count Nat.Prime (10^16+1+off) := a.symm
         _ ≤ below 17 := Nat.count_monotone _ hu
  have hlo : below 16 ≤ From := Nat.count_monotone _ (by decide : 10^16 ≤ 10^16+1)
  intro p hp
  rw [block_width (e:=16) hlo hi p hp]
  decide

end FiroozCert
