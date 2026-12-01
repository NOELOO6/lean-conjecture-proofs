import SieveTreeErrors

namespace FiroozCount.SignedTree
open Finset
open scoped BigOperators

/-- A contiguous index space for the three ranges in the already checked sieve graph. -/
def code (nodes leaves i : ℕ) :=
  if i<nodes then i else if i<nodes+leaves then receiptFlag+(i-nodes)
  else deletionBase+(i-(nodes+leaves))

def index (nodes leaves ref : ℕ) :=
  if ref<receiptFlag then ref else if ref<deletionBase then nodes+(ref-receiptFlag)
  else nodes+leaves+(ref-deletionBase)

def rawChild (rows : ℕ→PhiNode) (right : Bool) (i : ℕ) :=
  if right then (rows i).right else (rows i).left

def vertices (nodes leaves losses : ℕ) := nodes+leaves+losses

def child {N : ℕ} (nonempty : 0<N) (nodes leaves : ℕ) (rows : ℕ→PhiNode)
    (side : Bool) (i : Fin N) : Fin N :=
  ⟨index nodes leaves (rawChild rows side i.val)%N,Nat.mod_lt _ nonempty⟩

def interior {N : ℕ} (nodes : ℕ) := univ.filter (fun i : Fin N => i.val<nodes)

theorem mem_interior {N nodes : ℕ} (i : Fin N) : i∈interior nodes ↔ i.val<nodes := by
  simp [interior]

/-- At each vertex the checks use its own inverse edge or one of its two child edges. -/
theorem error_from_terminals {R : Type*} [CommRing R] {nodes leaves losses : ℕ}
    (root : Fin (vertices nodes leaves losses)) (nr : root.val<nodes) (small : nodes≤receiptFlag)
    (fit : receiptFlag+leaves≤deletionBase) (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode)
    (ds : ℕ→SieveDeletion) (gate : ℕ→ℕ→Bool) (gaps : GapSound gate)
    (shape : ∀ i<nodes,linkedLossStep gate terms ds rows leaves losses i=true)
    (weight : Fin (vertices nodes leaves losses) → R)
    (parent : Fin (vertices nodes leaves losses) → Option (Fin (vertices nodes leaves losses) × Bool))
    (nz : 0<vertices nodes leaves losses)
    (edges : ∀ side i, i.val<nodes → code nodes leaves (child nz nodes leaves rows side i).val = rawChild rows side i.val)
    (back : ∀ side i, i.val<nodes → parent (child nz nodes leaves rows side i)=some (i,side))
    (forward : ∀ i, match parent i with
      | none => True | some (j,b) => j.val<nodes ∧ child nz nodes leaves rows b j=i)
    (balance : ∀ i, weight i = (if i=root then 1 else 0)+
      routed parent weight false i - routed parent weight true i) :
    (phi (rows root).x (rows root).p.factorial : R) - (rows root).val =
      ∑ i ∈ univ \ interior nodes, weight i * refError R terms rows ds (code nodes leaves i.val) := by
  let value := fun i : Fin (vertices nodes leaves losses) => refError R terms rows ds (code nodes leaves i.val)
  have read_node (i : Fin (vertices nodes leaves losses)) (h : i.val<nodes) :
      value i = (phi (rows i).x (rows i).p.factorial : R) - (rows i).val := by
    simp only [value,code,if_pos h,refError,if_pos (h.trans_le small)]
  rw [←read_node root nr]
  apply weighted_sieve_single_parent (interior nodes) root weight value (child nz nodes leaves rows) parent
  · intro b i hi;exact back b i ((mem_interior i).mp hi)
  · intro i j b h
    have link:=forward i
    rw [h] at link
    exact ⟨(mem_interior j).mpr link.1,link.2⟩
  · intro i hi
    have hn:=(mem_interior i).mp hi
    rw [read_node i hn]
    change _ = refError R terms rows ds (code nodes leaves _) - refError R terms rows ds (code nodes leaves _)
    rw [edges false i hn,edges true i hn]
    exact linked_step_error gaps fit (shape i hn)
  · exact balance

end FiroozCount.SignedTree
#print axioms FiroozCount.SignedTree.error_from_terminals
