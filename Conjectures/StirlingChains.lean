module

public import Conjectures.RectangularCauchyBinet

/-! Increasing m-subsets of [1,n+m] correspond exactly to chains
n ≥ j₁ ≥ ⋯ ≥ jₘ ≥ 0 via sₜ = n+t−jₜ. -/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Classical
noncomputable section

abbrev Chain (n m : ℕ) := {a : Fin m → Fin (n+1) // Antitone a}

private theorem index_low {m l : ℕ} (e : Fin m ↪o Fin l) (i : Fin m) : i.val≤(e i).val := by
  cases m with
  | zero => exact Fin.elim0 i
  | succ m =>
    induction i using Fin.induction with
    | zero => simp
    | succ i ih =>
      have hh : (e i.castSucc).val < (e i.succ).val := e.strictMono i.castSucc_lt_succ
      simp only [Fin.val_succ,Fin.val_castSucc] at ih ⊢
      omega

private theorem slack_mono {m l : ℕ} (e : Fin m ↪o Fin l) :
    Monotone (fun i : Fin m => (e i).val-i.val) := by
  cases m with
  | zero => intro i;exact Fin.elim0 i
  | succ m =>
    apply Fin.monotone_iff_le_succ.mpr
    intro i
    have hh : (e i.castSucc).val < (e i.succ).val := e.strictMono i.castSucc_lt_succ
    simp only [Fin.val_succ,Fin.val_castSucc]
    omega

private theorem index_high {m n : ℕ} (e : Fin m ↪o Fin (n+m)) (i : Fin m) :
    (e i).val≤n+i.val := by
  cases m with
  | zero => exact Fin.elim0 i
  | succ m =>
    have hh:=slack_mono e (Fin.le_last i)
    have b:=(e (Fin.last m)).isLt
    simp only [Fin.val_last] at hh
    omega

def toChain {m n : ℕ} (s : Selection (n+m) m) : Chain n m :=
  ⟨fun i => ⟨n+i.val-(index s i).val,by have:=index_low (index s) i;omega⟩,
   fun i j ij => by
     have h:=slack_mono (index s) ij
     change (index s i).val-i.val ≤ (index s j).val-j.val at h
     have h₁:=index_low (index s) i
     have h₂:=index_low (index s) j
     change n+j.val-(index s j).val ≤ n+i.val-(index s i).val
     omega⟩

def nodeIndex {m n : ℕ} (a : Chain n m) : Fin m ↪o Fin (n+m) :=
  OrderEmbedding.ofStrictMono
    (fun i => ⟨n+i.val-(a.val i).val,by have:=i.isLt;omega⟩)
    (by intro i j ij
        have d : (a.val j).val ≤ (a.val i).val := a.property ij.le
        have b:=(a.val i).isLt
        change n+i.val-(a.val i).val < n+j.val-(a.val j).val
        have lt : i.val<j.val := ij
        omega)

def fromChain {m n : ℕ} (a : Chain n m) : Selection (n+m) m :=
  ⟨univ.image (nodeIndex a),by rw [card_image_of_injective _ (nodeIndex a).injective,card_univ,Fintype.card_fin]⟩

theorem index_fromChain {m n : ℕ} (a : Chain n m) (i : Fin m) :
    index (fromChain a) i=nodeIndex a i := by
  have h:=orderEmbOfFin_unique (fromChain a).property (fun i => mem_image_of_mem (nodeIndex a) (mem_univ i)) (nodeIndex a).strictMono
  exact (congrFun h i).symm

def chainEquiv (n m : ℕ) : Selection (n+m) m ≃ Chain n m where
  toFun := toChain
  invFun := fromChain
  left_inv s := by
    apply Subtype.ext
    change univ.image (nodeIndex (toChain s))=s.val
    have eq : (nodeIndex (toChain s) : Fin m → Fin (n+m))=(index s : Fin m → Fin (n+m)) := by
      funext i;apply Fin.ext
      change n+i.val-(n+i.val-(index s i).val)=(index s i).val
      have:=index_high (index s) i;omega
    rw [eq];exact image_orderEmbOfFin_univ _ _
  right_inv a := by
    apply Subtype.ext;funext i;apply Fin.ext
    change n+i.val-(index (fromChain a) i).val=(a.val i).val
    rw [index_fromChain]
    change n+i.val-(n+i.val-(a.val i).val)=(a.val i).val
    have:=(a.val i).isLt;omega

theorem index_node {m n : ℕ} (s : Selection (n+m) m) (i : Fin m) :
    (index s i).val=n+i.val-((chainEquiv n m s).val i).val := by
  change (index s i).val=n+i.val-(n+i.val-(index s i).val)
  have:=index_high (index s) i;omega

end
end Conjectures.StirlingMinors
