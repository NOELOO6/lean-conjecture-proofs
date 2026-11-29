module

public import Conjectures.XXOXXMetric
public import Conjectures.XXOXXInventory
public import Conjectures.XXOXXTiling

/-! # Coordination generating functions of the XXOXX tiling -/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries
open scoped PowerSeries
noncomputable section

def coordination (v : Vertex) (n : ℕ) := Nat.card {w : Vertex // graph.dist v w=n}
def gf (v : Vertex) : S := mk fun n => (coordination v n : ℤ)

theorem gf_iso (e : SimpleGraph.Iso graph graph) (v : Vertex) : gf (e v)=gf v :=
  (Graded.congr_series e.toEquiv (graph.dist v) (graph.dist (e v))
    (fun w => (iso_dist e v w).symm)).symm

theorem gf_translate (t : Kind) (p : Point) : gf (t,p)=gf (origin t) := by
  have h := gf_iso (translateIso p) (origin t)
  simpa only [translateIso,translate,origin,RelIso.coe_fn_mk,Equiv.coe_fn_mk,Prod.zero_eq_mk,
    ← Prod.zero_eq_mk,zero_add] using h

theorem gf_mate (t : Kind) : gf (origin (mate t))=gf (origin t) := by
  have h := gf_iso flipIso (origin t)
  simpa [flipIso,flipV,origin] using h

theorem color_formula (o : Base)
    (hm : ∀ v : Vertex,graph.dist (origin (baseKind o)) v=label o v)
    (v : Vertex) (hv : v.1=baseKind o ∨ v.1=mate (baseKind o)) :
    (1-X^2)*(1-X^4)*gf v=interpret (numerator o) := by
  obtain ⟨t,p⟩ := v
  rw [gf_translate]
  have hg : gf (origin (baseKind o))=Graded.series (label o) := by
    change Graded.series (graph.dist (origin (baseKind o)))=_
    rw [funext hm]
  rcases hv with rfl|rfl
  · rw [hg,series_formula]
  · rw [gf_mate,hg,series_formula]

end
end Conjectures.XXOXX
