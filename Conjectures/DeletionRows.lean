module

public import Conjectures.RankPlacement

/-! # Triangular blocks and the addresses left after deleting them -/

@[expose] public section
namespace Conjectures.ColumnDeletion

def tri : ℕ → ℕ | 0 => 0 | n+1 => tri n+n+1
def rowStart (r t : ℕ) := r*t+tri t
def kept (r i : ℕ) := i+tri (i/r)
def erase (r : ℕ) (w : Word) : Word := fun i => w (kept r i)
def embed (r t i : ℕ) := i+tri (min t (i/r))

def Layout (r : ℕ) (w : Word) := ∀ t,
  (∀ u<r,w (rowStart r t+u)≤t) ∧
  (∀ j<t+1,w (rowStart r t+r+j)=t+1)

theorem tri_mono : Monotone tri := monotone_nat_of_le_succ (by intro n;rw [tri];omega)
theorem tri_closed (t : ℕ) : 2*tri t=t*(t+1) := by
  induction t with | zero => rfl | succ t ih => rw [tri];nlinarith

theorem start_succ (r t : ℕ) : rowStart r (t+1)=rowStart r t+r+t+1 := by
  unfold rowStart;rw [tri];ring
theorem start_mono (r : ℕ) : StrictMono (rowStart r) :=
  strictMono_nat_of_lt_succ (by intro t;rw [start_succ];omega)

theorem cell_row (r n : ℕ) : ∃ t u,u<r+t+1 ∧ n=rowStart r t+u := by
  induction n with
  | zero => exact ⟨0,0,by omega,rfl⟩
  | succ n ih =>
    obtain ⟨t,u,hu,e⟩:=ih
    by_cases z : u+1<r+t+1
    · exact ⟨t,u+1,z,by omega⟩
    · exact ⟨t+1,0,by omega,by rw [start_succ];omega⟩

theorem row_unique {r t s u v : ℕ} (hu : u<r+t+1) (hv : v<r+s+1)
    (e : rowStart r t+u=rowStart r s+v) : t=s ∧ u=v := by
  have one (a b f g : ℕ) (lt : a<b) (small : f<r+a+1) :
      rowStart r a+f<rowStart r b+g := by
    have h:=(start_mono r).monotone (show a+1≤b by omega)
    rw [start_succ] at h;omega
  rcases lt_trichotomy t s with h|h|h
  · have:=one t s u v h hu;omega
  · subst s;omega
  · have:=one s t v u h hv;omega

theorem kept_decomp {r : ℕ} (hr : 0<r) (i : ℕ) :
    kept r i=rowStart r (i/r)+i%r := by
  have :=Nat.mod_add_div i r;unfold kept rowStart;omega

theorem kept_at {r t u : ℕ} (hu : u<r) : kept r (r*t+u)=rowStart r t+u := by
  have e : (r*t+u)/r=t := by
    rw [Nat.mul_add_div (by omega : 0<r),Nat.div_eq_of_lt hu,Nat.add_zero]
  rw [kept,e,rowStart];omega

theorem remainder_width {r : ℕ} (hr : 0<r) (i : ℕ) : i%r<r+i/r+1 :=
  lt_of_lt_of_le (Nat.mod_lt i hr) ((Nat.le_add_right r (i/r)).trans (Nat.le_succ _))

theorem kept_inj {r : ℕ} (hr : 0<r) : Function.Injective (kept r) := by
  intro a b e
  rw [kept_decomp hr,kept_decomp hr] at e
  have dr:=row_unique (r:=r) (t:=a/r) (s:=b/r) (u:=a%r) (v:=b%r) (remainder_width hr a) (remainder_width hr b) e
  have eq : r*(a/r)=r*(b/r) := congrArg (r*·) dr.1
  have :=Nat.mod_add_div a r;have :=Nat.mod_add_div b r;omega

theorem kept_disjoint {r t j i : ℕ} (hr : 0<r) (hj : j<t+1) :
    kept r i≠rowStart r t+r+j := by
  rw [kept_decomp hr];intro e
  have :=row_unique (r:=r) (t:=i/r) (s:=t) (u:=i%r) (v:=r+j) (remainder_width hr i) (by omega : r+j<r+t+1)
    (show rowStart r (i/r)+i%r=rowStart r t+(r+j) by omega)
  have :=Nat.mod_lt i hr;omega

theorem embed_low {r t i : ℕ} (hr : 0<r) (h : i<r*(t+1)) :
    embed r t i=kept r i := by
  have lt : i/r<t+1 := (Nat.div_lt_iff_lt_mul hr).mpr (by simpa [Nat.mul_comm] using h)
  rw [embed,kept,min_eq_right (by omega)]
theorem embed_high {r t i : ℕ} (hr : 0<r) (h : r*t≤ i) :
    embed r t i=i+tri t := by
  have le : t≤ i/r := (Nat.le_div_iff_mul_le hr).mpr (by simpa [Nat.mul_comm] using h)
  rw [embed,min_eq_left le]

end Conjectures.ColumnDeletion
