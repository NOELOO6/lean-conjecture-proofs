import Conjectures.PolypletModel
import Conjectures.PolypletLimits

/-! # A finite exponential bound for the unrestricted polyplet count

A rooted shape with n cells has a closed king walk of length 2(n−1)
visiting precisely those cells. At each added cell the walk takes one
out-and-back detour. There are at most nine choices for each step.
-/
namespace Conjectures.Polyplet
open Finset
noncomputable section
open Classical

inductive Walk : Cell → List Cell → Cell → Prop where
  | nil (p) : Walk p [] p
  | step {p v q xs} : v ∈ box p → Walk v xs q → Walk p (p::xs) q

theorem detour {p q : Cell} {xs : List Cell} (h : Walk p xs q) {u v : Cell}
    (hu : u ∈ insert q xs.toFinset) (hv : Adj u v) :
    ∃ ys, Walk p ys q ∧ ys.length=xs.length+2 ∧
      insert q ys.toFinset = insert v (insert q xs.toFinset) := by
  classical
  induction h with
  | nil p =>
    have he : u=p := by simpa using hu
    subst u
    exact ⟨[p,v],.step (mem_box hv) (.step (mem_box (adj_symm hv)) (.nil _)),rfl,
      by ext x; simp; tauto⟩
  | @step p z q xs hp h ih =>
    by_cases he : u=p
    · subst u
      exact ⟨p::v::p::xs,.step (mem_box hv) (.step (mem_box (adj_symm hv)) (.step hp h)),rfl,
        by ext x; simp; tauto⟩
    · have hu' : u ∈ insert q xs.toFinset := by simpa [he] using hu
      obtain ⟨ys,walk,len,sites⟩ := ih hu'
      refine ⟨p::ys,.step hp walk,by simp [len];omega,?_⟩
      ext y
      have heq := Finset.ext_iff.mp sites y
      simp at heq ⊢
      tauto

def paths : ℕ → Cell → Finset (List Cell)
  | 0,_ => {[]}
  | k+1,p => (box p).biUnion fun v => (paths k v).image (List.cons p)

theorem walk_mem {p q xs} (h : Walk p xs q) : xs ∈ paths xs.length p := by
  induction h with
  | nil p => simp [paths]
  | step hv _ ih => exact mem_biUnion.mpr ⟨_,hv,mem_image.mpr ⟨_,ih,rfl⟩⟩

theorem paths_bound (k : ℕ) (p : Cell) : (paths k p).card ≤ 9^k := by
  induction k generalizing p with
  | zero => simp [paths]
  | succ k ih =>
    calc
      _ ≤ ∑ v ∈ box p, ((paths k v).image (List.cons p)).card := card_biUnion_le
      _ ≤ ∑ _ ∈ box p, 9^k := sum_le_sum fun v _ => card_image_le.trans (ih v)
      _ = _ := by simp [box_card,pow_succ,Nat.mul_comm]

theorem walk_spans {s : Shape} (n : ℕ) (hs : s ∈ grown false n) :
    ∃ xs, Walk (0,0) xs (0,0) ∧ xs.length=2*(n-1) ∧ insert (0,0) xs.toFinset=s := by
  induction n using Nat.strong_induction_on generalizing s with
  | h n ih =>
    match n with
    | 0 => simp [grown] at hs
    | 1 =>
      simp only [grown,mem_singleton] at hs
      exact ⟨[],.nil _,rfl,by simp [hs]⟩
    | n+2 =>
      obtain ⟨a,ha,hc⟩ := mem_biUnion.mp hs
      obtain ⟨v,_,⟨u,hu,adj⟩,_,rfl⟩ := mem_child.mp hc
      obtain ⟨xs,hx,hsize,hset⟩ := ih (n+1) (by omega) ha
      obtain ⟨ys,hy,hlen,hcover⟩ := detour hx (by simpa [hset] using hu : u ∈ insert (0,0) xs.toFinset) adj
      exact ⟨ys,hy,by omega,hcover.trans (congrArg (insert v) hset)⟩

theorem count_bound (n : ℕ) : count false n ≤ 81^n := by
  have sub : grown false n ⊆ (paths (2*(n-1)) (0,0)).image (fun xs => insert (0,0) xs.toFinset) := by
    intro s hs
    obtain ⟨xs,h,l,e⟩ := walk_spans n hs
    exact mem_image.mpr ⟨xs,l ▸ walk_mem h,e⟩
  calc
    _ ≤ (grown false n).card := card_image_le
    _ ≤ _ := card_le_card sub
    _ ≤ _ := card_image_le
    _ ≤ _ := paths_bound _ _
    _ ≤ 9^(2*n) := Nat.pow_le_pow_right (by decide) (by omega)
    _ = _ := by rw [pow_mul]; rfl

end
end Conjectures.Polyplet
