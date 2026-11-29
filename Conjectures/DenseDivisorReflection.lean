module

public import Conjectures.DenseDivisorFibers

/-! # Complementary divisors reverse the order of two-dense blocks -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

theorem partner_mem {n d : ℕ} (hd : d∈n.divisors) : n/d∈n.divisors :=
  Nat.mem_divisors.mpr ⟨Nat.div_dvd_of_dvd (Nat.mem_divisors.mp hd).1,(Nat.mem_divisors.mp hd).2⟩

theorem partner_partner {n d : ℕ} (hd : d∈n.divisors) : n/(n/d)=d :=
  Nat.div_div_self (Nat.mem_divisors.mp hd).1 (Nat.mem_divisors.mp hd).2

theorem partner_le {n a b : ℕ} (ha : a∈n.divisors) (hb : b∈n.divisors) :
    n/a≤n/b ↔ b≤a := by
  constructor
  · intro h;simpa [partner_partner ha,partner_partner hb] using
      (Nat.div_le_div_left (a:=n) h (Nat.pos_of_mem_divisors (partner_mem ha)))
  · exact fun h => Nat.div_le_div_left h (Nat.pos_of_mem_divisors hb)

def flipGap (n : ℕ) (p : ℕ×ℕ) := (n/p.2,n/p.1)

theorem flip_mem {n : ℕ} {p : ℕ×ℕ} (hp : p∈cuts n) : flipGap n p∈cuts n := by
  obtain ⟨hm,hg,hadj⟩ := mem_filter.mp hp
  obtain ⟨ha,hb⟩ := mem_product.mp hm
  have a := Nat.mul_div_cancel' (Nat.mem_divisors.mp ha).1
  have b := Nat.mul_div_cancel' (Nat.mem_divisors.mp hb).1
  have hp := Nat.pos_of_mem_divisors (partner_mem hb)
  refine mem_filter.mpr ⟨mem_product.mpr ⟨partner_mem hb,partner_mem ha⟩,?_,?_⟩
  · change 2*(n/p.2)<n/p.1
    have h := Nat.mul_lt_mul_of_pos_right hg hp
    rw [b] at h
    by_contra! hle
    have h' := Nat.mul_le_mul_left p.1 hle
    rw [a] at h';nlinarith only [h,h']
  · intro e he
    rcases hadj (n/e) (partner_mem he) with h|h
    · right
      exact (partner_le ha (partner_mem he)).mpr h |> (fun h => by simpa [flipGap,partner_partner he] using h)
    · left
      exact (partner_le (partner_mem he) hb).mpr h |> (fun h => by simpa [flipGap,partner_partner he] using h)

theorem flip_twice {n : ℕ} {p : ℕ×ℕ} (hp : p∈cuts n) : flipGap n (flipGap n p)=p := by
  obtain ⟨ha,hb⟩ := mem_product.mp (mem_filter.mp hp).1
  exact Prod.ext (partner_partner ha) (partner_partner hb)

def blocks (n : ℕ) := 1+(cuts n).card

theorem rank_partner {n d : ℕ} (hd : d∈n.divisors) : rank n (n/d)+rank n d=blocks n+1 := by
  have h (p : ℕ×ℕ) (hp : p∈cuts n) : (flipGap n p).2≤n/d ↔ ¬p.2≤d := by
    obtain ⟨hm,hg,adj⟩ := mem_filter.mp hp
    rw [flipGap,partner_le (mem_product.mp hm).1 hd]
    have := adj d hd;omega
  have eqn : ((cuts n).filter (fun p => p.2≤n/d)).card=((cuts n).filter (fun p => ¬p.2≤d)).card := by
    symm
    apply card_bij' (fun p _ => flipGap n p) (fun p _ => flipGap n p)
    · intro p hp;have hh := mem_filter.mp hp
      exact mem_filter.mpr ⟨flip_mem hh.1,(h p hh.1).mpr hh.2⟩
    · intro p hp;have hh := mem_filter.mp hp
      refine mem_filter.mpr ⟨flip_mem hh.1,(h _ (flip_mem hh.1)).mp ?_⟩
      rw [flip_twice hh.1];exact hh.2
    · intro p hp;exact flip_twice (mem_filter.mp hp).1
    · intro p hp;exact flip_twice (mem_filter.mp hp).1
  have parts := card_filter_add_card_filter_not (s:=cuts n) (fun p => p.2≤d)
  unfold rank blocks;rw [eqn];omega

end Conjectures.DenseDivisors
