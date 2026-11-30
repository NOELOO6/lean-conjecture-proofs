import Conjectures.DottedEBijection
import Mathlib.Order.Interval.Finset.Fin

namespace Conjectures.DottedEmbedding
open Function Set Finset
noncomputable section
open Classical

def total (N m : ℕ) : ℕ := Fintype.card (Draw (Fin N) (Fin m))
def count (m k : ℕ) : ℕ := total (m+k) m

end
end Conjectures.DottedEmbedding
