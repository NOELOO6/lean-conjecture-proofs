import UniversalMask
import CoverTools
namespace FiroozCert
open Firoozbakht

theorem choose_offset : ∀ (g : R) (flip : Bool), ∃ r : Fin 22,
    (r.val : R)=g ∧ (Even r.val ↔ flip=false) := by decide +kernel

theorem cover_from_window {s n : ℕ} (long : 4≤s) (ps : List ℕ)
    (link : block s n=ps) (digits : ∀ p∈ps,sign (width p) = -1)
    (cover : majorityMask (walkMask ⟨0,0,0,0⟩ ps).mask=2^2662-1)
    (gap : (initial s 2).gap=0 ∨ (initial s 2).gap= -1) :
    ∃ k : ℕ, 1≤k ∧ k≠3 ∧ k%3≠1 ∧ ∀ m, ¬(primeConcat k m).Prime := by
  obtain ⟨flip,gap⟩ : ∃ f : Bool, (initial s 2).gap=(if f then -1 else 0) := by
    rcases gap with h|h
    · exact ⟨false,h⟩
    · exact ⟨true,h⟩
  obtain ⟨r,rr,et⟩ := choose_offset (initial s 1).gap flip
  let a := -(initial s 1).constant
  let b := if flip then (initial s 2).constant else -(initial s 2).constant
  obtain ⟨t,ht,tr,ex,pa,pb⟩:=universal_prefix cover s r r.isLt a b
  have length : ps.length=n := link ▸ block_length s n
  have le : t≤n := length ▸ ht
  have take : ps.take t=block s t := by rw [←link,block_take _ _ _ le]
  have hw (p : ℕ) (h : p∈block s t) : sign (width p) = -1 :=
    digits p (List.mem_of_mem_take (take ▸ h))
  have mod11 : (t:R)=(r.val:R) :=
    (ZMod.natCast_eq_natCast_iff' _ _ _).mpr (by omega)
  have parity : Even t ↔ flip=false := by
    rw [←et,Nat.even_iff,Nat.even_iff];omega
  rw [take] at pa pb
  exact ⟨s+t,by omega,by omega,ex,arbitrary_slope_exclusion long flip gap parity (mod11.trans rr) hw pa pb⟩
end FiroozCert
#print axioms FiroozCert.cover_from_window
