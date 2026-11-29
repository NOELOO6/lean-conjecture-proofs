module

public import Conjectures.BrockhausGreedy

/-! # Exhaustion of the fixed points

In a block the even-offset entries are F+t. The odd-offset entries are B+t,
where B is the start of the next logarithmic interval. Equality with the
position occurs only at the two endpoints. -/
@[expose] public section
namespace Conjectures.Brockhaus
noncomputable section

theorem no_interior {j n : ℕ} (lo : point j < n) (hi : n < point (j+1)) : b n≠n := by
  intro h
  let t:=(n-point j)/2
  have he:=end_eq j
  have hg:=gap_eq j
  have ht : t ≤ gap j := by dsimp [t];omega
  have hs:=all_stages (closed_point j) t ht
  have cases' : n=point j+2*t ∨ n=point j+2*t+1 := by dsimp [t];omega
  rcases cases' with heven|hodd
  · rw [heven,hs.1] at h;omega
  · rw [hodd,next_high ht hs] at h;omega

theorem exhausted (j n : ℕ) (hn : n∈fixedPts) (hb : n ≤ point j) : n∈Set.range point := by
  obtain ⟨hp,hf⟩:=hn
  induction j with
  | zero =>
    change n ≤ 1 at hb
    exact ⟨0,by change 1=n; omega⟩
  | succ j ih =>
    by_cases h : n ≤ point j
    · exact ih h
    · by_cases e : n=point (j+1)
      · exact ⟨_,e.symm⟩
      · exact (no_interior (j:=j) (by omega) (by omega) hf).elim

theorem fixed_range : fixedPts=Set.range point := by
  ext n
  constructor
  · intro hn
    exact exhausted n n hn (point_strict.id_le n)
  · rintro ⟨j,rfl⟩
    exact ⟨point_pos j,(closed_point j).1⟩

theorem fixed_infinite : fixedPts.Infinite := by
  rw [fixed_range]
  exact Set.infinite_range_of_injective point_strict.injective

theorem enumerated (j : ℕ) : a (j+1)=point j := by
  have inside (n : ℕ) : point n∈fixedPts := fixed_range ▸ Set.mem_range_self n
  have h:=Nat.nth_comp_of_strictMono (p:=fun n => n∈fixedPts) (n:=j) point_strict
    (fun n hn => fixed_range ▸ hn) (fun hf => (fixed_infinite hf).elim)
  have total : (fun i => point i∈fixedPts)=(fun _ : ℕ => True) :=
    funext (fun i => propext ⟨fun _ => trivial,fun _ => inside i⟩)
  rw [total,Nat.nth_true] at h
  exact h.symm

end
end Conjectures.Brockhaus
