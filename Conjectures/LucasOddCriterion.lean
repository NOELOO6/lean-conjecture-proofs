import Conjectures.A399306

/-!
# When the A094291 binomial maximum is a nonsquare

The exact test below applies at every index. It compares the square of
n+1 with two explicit quadratic expressions in a parity-constrained d.
-/
namespace Conjectures.LucasOdd

theorem middle_ratio (n r : ℕ) :
    middle n (r+1)*(r+1)^2=middle n r*(((n+r+1)/2-r)*((n+r)/2+1)) := by
  let a:=(n+r)/2
  let b:=(n+r+1)/2
  have h1:=Nat.choose_succ_right_eq b r
  have h2:=(Nat.add_one_mul_choose_eq a r).symm
  unfold middle
  rw [show (n+(r+1))/2=b by dsimp [b]; omega,show (n+(r+1)+1)/2=a+1 by dsimp [a]; omega]
  change b.choose (r+1)*(a+1).choose (r+1)*(r+1)^2=a.choose r*b.choose r*((b-r)*(a+1))
  calc
    _ = (b.choose (r+1)*(r+1))*((a+1).choose (r+1)*(r+1)) := by ring
    _ = _ := by rw [h1,h2]; ring



open Finset Conjectures.LucasOdd.Model
private theorem middle_square {n r : ℕ} (he : (n+r)%2=0) : IsSquare (middle n r) := by
  have h : (n+r+1)/2=(n+r)/2 := by omega
  exact ⟨((n+r)/2).choose r,by simp [middle,h]⟩

private theorem max_attained (n : ℕ) : ∃ r ≤ n, M n=middle n r := by
  let s:=((range (n+1) ×ˢ range (n+1)).filter fun p : ℕ×ℕ => p.2 ≤ p.1)
  have hs : s.Nonempty := ⟨(0,0),by simp [s]⟩
  obtain ⟨⟨i,j⟩,hm,he⟩:=Finset.exists_mem_eq_sup s hs (fun p : ℕ×ℕ => p.1.choose p.2*(n-p.2).choose (n-p.1))
  change M n=i.choose j*(n-j).choose (n-i) at he
  simp only [s,mem_filter,mem_product,mem_range] at hm
  refine ⟨i-j,by omega,le_antisymm ?_ (middle_le_M _ _ (by omega))⟩
  rw [he]; exact balanced_bound n i j hm.2 (by omega)

theorem exact_test (n : ℕ) : ¬IsSquare (M n) ↔ ∃ d ≤ n, (n+1)%2=d%2 ∧
    5*d^2 < (n+1)^2 ∧ (n+1)^2 < 5*d^2+8*d+4 := by
  constructor
  · intro h
    obtain ⟨r,hr,he⟩:=max_attained n
    have hp : (n+r)%2≠0 := fun hh => h (he.symm ▸ middle_square hh)
    have hr0 : 0 < r := by
      by_contra! hh
      have hz : r=0 := by omega
      rw [he,hz] at h; exact h ⟨1,by simp [middle]⟩
    obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hr0)
    have high (j : ℕ) (hj : j ≤ n) (hj' : (n+j)%2=0) : middle n j < middle n (k+1) := by
      apply lt_of_le_of_ne
      · rw [←he]; exact middle_le_M _ _ hj
      · intro hh; apply h; rw [he,←hh]; exact middle_square hj'
    have hprev:=high k (by omega) (by omega)
    have hnext:=high (k+2) (by omega) (by omega)
    let a:=(n+k+1)/2
    let b:=a+1-(k+1)
    have hratio1 := middle_ratio n k
    have hratio2 := middle_ratio n (k+1)
    have pa : (n+k)/2=a := by dsimp [a]; omega
    have pb : (n+k+1)/2-k=b := by dsimp [a,b]; omega
    have pc : (n+(k+1)+1)/2-(k+1)=b := by dsimp [a,b]; omega
    have pd : (n+(k+1))/2=a := by dsimp [a]; omega
    rw [pb,pa] at hratio1
    rw [pc,pd] at hratio2
    have low : (k+1)^2 < b*(a+1) := by
      by_contra! hh
      have H:=Nat.mul_le_mul_left (middle n k) hh
      rw [←hratio1] at H
      exact (not_lt_of_ge (Nat.le_of_mul_le_mul_right H (by positivity))) hprev
    have upp : b*(a+1) < (k+1+1)^2 := by
      by_contra! hh
      have H:=Nat.mul_le_mul_left (middle n (k+1)) hh
      rw [←hratio2] at H
      exact (not_lt_of_ge (Nat.le_of_mul_le_mul_right H (by positivity))) hnext
    have e1 : a+1=b+(k+1) := by dsimp [a,b]; omega
    have e2 : n+1=b+b+(k+1) := by dsimp [a,b]; omega
    refine ⟨k+1,hr,by omega,?_⟩
    rw [e1] at low upp
    rw [e2]
    constructor <;> nlinarith
  · rintro ⟨d,hd,hp,hl,hu⟩; exact nonsquare_test hd hp hl hu

end Conjectures.LucasOdd
