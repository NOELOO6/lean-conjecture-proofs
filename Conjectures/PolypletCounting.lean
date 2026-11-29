import Conjectures.PolypletDecoration
import Mathlib.Data.Nat.Choose.Basic

/-! # Counting triangle decorations and bounding their multiplicities -/
namespace Conjectures.Polyplet
open Finset
noncomputable section
open Classical

theorem rooted_bound (t : Bool) (n : ℕ) : (grown t n).card ≤ (8*n)*count t n := by
  rw [card_eq_sum_card_image orbit (grown t n)]
  calc
    _ ≤ ∑ _ ∈ (grown t n).image orbit, 8*n := by
      apply sum_le_sum
      intro z hz
      obtain ⟨a,ha,rfl⟩ := mem_image.mp hz
      have sub : ((grown t n).filter fun s => orbit s = orbit a) ⊆ orbit a := by
        intro s hs
        obtain ⟨h,he⟩ := mem_filter.mp hs
        rw [←he]
        exact orbit_self (grown_props _ _ h).2.1
      exact (card_le_card sub).trans (by simpa [(grown_props _ _ ha).1] using orbit_bound a)
    _ = _ := by simp [count,Nat.mul_comm]

def choices (n k : ℕ) : Finset (Shape × Shape) :=
  (grown true n).biUnion fun s => ((sites s).powersetCard k).image fun d => (s,d)

theorem mem_choices {n k : ℕ} {s d : Shape} : (s,d) ∈ choices n k ↔
    s ∈ grown true n ∧ d ⊆ sites s ∧ d.card = k := by
  simp [choices, Finset.mem_powersetCard]

theorem choose_lower (b k : ℕ) (hb : 0 < b) : b^k ≤ (b*k).choose k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have ha : b*(k+1)-1+1=b*(k+1) := Nat.sub_add_cancel (Nat.mul_pos hb (Nat.succ_pos k))
    have hm : b*k ≤ b*(k+1)-1 := by rw [Nat.mul_succ]; omega
    have he := Nat.add_one_mul_choose_eq (b*(k+1)-1) k
    rw [ha] at he
    apply (Nat.le_of_mul_le_mul_right · (Nat.succ_pos k))
    calc
      b^(k+1)*(k+1) = (b*(k+1)) * b^k := by ring
      _ ≤ (b*(k+1)) * ((b*(k+1)-1).choose k) := Nat.mul_le_mul_left _ (ih.trans (Nat.choose_le_choose k hm))
      _ = _ := he

theorem choices_lower {n k b : ℕ} (hn : 2 ≤ n) (hb : 0 < b) (hnk : 9*(b*k) ≤ n) :
    count true n * b^k ≤ (choices n k).card := by
  have sum := card_eq_sum_card_fiberwise (s:=choices n k) (t:=grown true n) (f:=Prod.fst)
    (by rintro ⟨s,d⟩ h; exact (mem_choices.mp h).1)
  rw [sum]
  have ht : count true n ≤ (grown true n).card := card_image_le
  calc
    _ ≤ (grown true n).card * b^k := Nat.mul_le_mul_right _ ht
    _ = ∑ _ ∈ grown true n, b^k := by simp
    _ ≤ _ := by
      apply sum_le_sum
      intro s hs
      have hsub : b*k ≤ (sites s).card := by have := sites_large hs hn; omega
      have hin : ((sites s).powersetCard k).image (fun d => (s,d)) ⊆
          (choices n k).filter (fun p => p.1=s) := by
        intro p hp
        obtain ⟨d,hd,rfl⟩ := mem_image.mp hp
        exact mem_filter.mpr ⟨mem_choices.mpr ⟨hs,mem_powersetCard.mp hd⟩,rfl⟩
      have hcard := card_le_card hin
      rw [card_image_of_injective _ (fun _ _ e => congrArg Prod.snd e),card_powersetCard] at hcard
      exact (choose_lower b k hb).trans ((Nat.choose_le_choose k hsub).trans hcard)

def glue (p : Shape × Shape) : Shape := p.1 ∪ p.2

theorem choices_upper (n k : ℕ) : (choices n k).card ≤ (grown false (n+k)).card * 512^k := by
  have hmap : (choices n k : Set (Shape × Shape)).MapsTo glue (grown false (n+k)) := by
    rintro ⟨s,d⟩ hp
    obtain ⟨hs,hd,he⟩ := mem_choices.mp hp
    simpa [glue,he] using union_grown hs hd
  rw [card_eq_sum_card_fiberwise hmap]
  calc
    _ ≤ ∑ _ ∈ grown false (n+k), 512^k := by
      apply sum_le_sum
      intro z hz
      let fiber := (choices n k).filter fun p => glue p=z
      change fiber.card ≤ _
      by_cases h : fiber.Nonempty
      · obtain ⟨⟨a,e⟩,hp⟩ := h
        obtain ⟨he,hz'⟩ := mem_filter.mp hp
        obtain ⟨ha,_,hecard⟩ := mem_choices.mp he
        have hsize : (marked z).card ≤ 9*k := by simpa [←hz',glue,hecard] using marked_bound (d:=e) ha
        have hsub : fiber ⊆ (marked z).powerset.image (fun d => (z \ d,d)) := by
          rintro ⟨s,d⟩ hsd
          obtain ⟨hc,hu⟩ := mem_filter.mp hsd
          obtain ⟨_,hd,_⟩ := mem_choices.mp hc
          change s∪d=z at hu
          rw [←hu]
          refine mem_image.mpr ⟨d,mem_powerset.mpr (new_marked hd),?_⟩
          have hdis : Disjoint s d := disjoint_left.mpr fun x hxs hxd => (site_props (hd hxd)).1 hxs
          simp [Finset.union_sdiff_cancel_right hdis]
        calc
          _ ≤ _ := card_le_card hsub
          _ ≤ (marked z).powerset.card := card_image_le
          _ = 2^(marked z).card := card_powerset ..
          _ ≤ 2^(9*k) := Nat.pow_le_pow_right (by decide) hsize
          _ = 512^k := by rw [pow_mul]; rfl
      · simp [Finset.not_nonempty_iff_eq_empty.mp h]
    _ = _ := by simp

theorem free_inequality (b k : ℕ) (hb : 0 < b) (hk : 0 < k) :
    count true ((9*b)*k) * b^k ≤
      (8*((9*b+1)*k)) * count false ((9*b+1)*k) * 512^k := by
  let n := (9*b)*k
  have hn : 2 ≤ n := by dsimp [n]; have := Nat.mul_pos hb hk; nlinarith
  have he : n+k=(9*b+1)*k := by dsimp [n]; ring
  calc
    _ ≤ (choices n k).card := choices_lower hn hb (by dsimp [n]; rw [Nat.mul_assoc])
    _ ≤ (grown false (n+k)).card * 512^k := choices_upper n k
    _ ≤ ((8*(n+k))*count false (n+k)) * 512^k := Nat.mul_le_mul_right _ (rooted_bound _ _)
    _ = _ := by rw [he]

end
end Conjectures.Polyplet
