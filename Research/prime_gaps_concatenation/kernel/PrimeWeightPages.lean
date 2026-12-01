import PrimeWeightPlanes

namespace FiroozCount.PrimeWeights
open Finset
open scoped BigOperators

/-- The weighted sum over the actual primes in successive pages. -/
def evalPages (width start : ℕ) : List (ℕ → ℕ) → ℕ
  | [] => 0
  | f :: fs => (∑ i ∈ range width, if (start+i).Prime then f i else 0) +
      evalPages width (start+width) fs

theorem evalPages_append (w s : ℕ) (a b : List (ℕ → ℕ)) :
    evalPages w s (a++b) = evalPages w s a + evalPages w (s+w*a.length) b := by
  induction a generalizing s with
  | nil => simp [evalPages]
  | cons f fs ih =>
    simp only [List.cons_append, List.length_cons, evalPages, ih, Nat.mul_succ]
    have offset : s+w+w*fs.length = s+(w*fs.length+w) := by omega
    rw [offset, Nat.add_assoc]

structure PageCertificate (width start count total : ℕ) where
  pages : List (ℕ → ℕ)
  length_eq : pages.length = count
  checked : evalPages width start pages = total

def singletonPage {w s v : ℕ} (f : ℕ → ℕ)
    (h : (∑ i ∈ range w, if (s+i).Prime then f i else 0) = v) :
    PageCertificate w s 1 v := ⟨[f],rfl,by simpa only [evalPages,Nat.add_zero] using h⟩

def joinPages {w s a b u v : ℕ} (left : PageCertificate w s a u)
    (right : PageCertificate w (s+w*a) b v) : PageCertificate w s (a+b) (u+v) :=
  ⟨left.pages++right.pages, by simp only [List.length_append,left.length_eq,right.length_eq],
    by rw [evalPages_append,left.length_eq,left.checked,right.checked]⟩

end FiroozCount.PrimeWeights
#print axioms FiroozCount.PrimeWeights.evalPages_append
