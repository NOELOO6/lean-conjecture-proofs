module

public import Conjectures.DeletionTransfer

/-! # Rank placement commutes with deletion of the triangular blocks -/

@[expose] public section
namespace Conjectures.ColumnDeletion
open Classical
noncomputable section

theorem thin_address {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) (i : ℕ) :
    address w (kept r i)=kept (r+1) (address (erase r w) i) := by
  have m:=Nat.mod_add_div i r
  have a:=small_address hr h (i/r) (Nat.mod_lt i hr)
  rw [kept_decomp hr];simpa only [show r*(i/r)+i%r=i by omega] using a

theorem no_spare_address {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) {i : ℕ}
    (missing : ¬∃ t,address (erase r w) t=i) : ¬∃ s,address w s=kept (r+1) i := by
  rintro ⟨s,eq⟩
  obtain ⟨t,u,hu,rfl⟩:=cell_row r s
  by_cases small : u<r
  · rw [small_address hr h t small] at eq
    exact missing ⟨r*t+u,kept_inj (by omega : 0<r+1) eq⟩
  · have j : u-r<t+1 := by omega
    rw [show rowStart r t+u=rowStart r t+r+(u-r) by omega,block_address hr h t j] at eq
    exact kept_disjoint (by omega : 0<r+1) j eq.symm

theorem intertwine {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) :
    erase (r+1) (place w)=place (erase r w) := by
  funext i;unfold erase
  change place w (kept (r+1) i)=place (erase r w) i
  by_cases assigned : ∃ t,address (erase r w) t=i
  · obtain ⟨t,rfl⟩:=assigned
    rw [←thin_address hr h,place_at,place_at];rfl
  · rw [place_missing assigned,place_missing (no_spare_address hr h assigned)]

theorem placed_prefix {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w)
    {t j : ℕ} (hj : j<(r+1)*(t+1)) : place (erase r w) j≤t := by
  let v:=erase r w
  by_cases a : ∃ i,address v i=j
  · obtain ⟨i,rfl⟩:=a
    change place v (address v i)≤t
    rw [place_at]
    have bound:=short_labels hr h t
    by_cases z : i<r*(t+1)
    · exact bound i z
    · by_contra! big
      have late:=vacancy_later v (show r*(t+1)≤ i by omega) (v i)
      have tail:=vacancy_tail (w:=v) bound (v i) (by omega)
      change vacancy v i (v i)<(r+1)*(t+1) at hj
      rw [tail] at late
      have e : (r+1)*(t+1)=r*(t+1)+t+1 := by ring
      omega
  · change place v j≤t
    rw [place_missing a];omega

theorem place_layout {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) :
    Layout (r+1) (place w) := by
  intro t;constructor
  · intro u hu
    have eq:=congrFun (intertwine hr h) ((r+1)*t+u)
    change place w (kept (r+1) ((r+1)*t+u))=_ at eq
    rw [kept_at hu] at eq;rw [eq]
    apply placed_prefix hr h
    nlinarith
  · intro j hj
    rw [←block_address hr h t hj,place_at];exact (h t).2 j hj

def layers (first : Word) : ℕ → Word
  | 0 => first
  | n+1 => erase (n+1) (layers first n)

theorem all_layers {first : Word} (base : Layout 1 first) (eq : erase 1 first=place first)
    (n : ℕ) : Layout (n+1) (layers first n) ∧ layers first (n+1)=place (layers first n) := by
  induction n with
  | zero => exact ⟨base,eq⟩
  | succ n ih =>
    have l:=place_layout (by omega : 0<n+1) ih.1
    have e:=intertwine (by omega : 0<n+1) ih.1
    constructor
    · rwa [ih.2]
    · change erase (n+1+1) (layers first (n+1))=place (layers first (n+1))
      calc
        _=erase (n+1+1) (place (layers first n)) := by rw [ih.2]
        _=place (erase (n+1) (layers first n)) := e
        _=_ := rfl

end
end Conjectures.ColumnDeletion
