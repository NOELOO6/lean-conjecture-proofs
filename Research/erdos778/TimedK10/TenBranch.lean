import TenInterface

namespace Erdos778.Ten
open OMA.S_erdos_778

/-- Each row gives a concrete legal reply and a map from the resulting labelling
to an already certified position. The two maps encode vertex images in hexadecimal digits. -/
structure ReplyRow where
  i : EI
  j : EI
  p : Nat
  q : Nat
  cr : Nat
  cb : Nat
deriving Inhabited

def vertexDigit (p : Nat) (v : Fin 10) : Fin 10 :=
  Fin.ofNat 10 ((p >>> (4*v.val)) % 16)

def afterBit (s : Nat) (take i : EI) : Bool := decide (i = take) || s.testBit i.val

def imageNumber (p : Nat) (e : EI) : Nat :=
  number (Sym2.map (vertexDigit p) (numberedEdge e))

def GoodRow (r b : Nat) (t : ReplyRow) : Prop :=
  r.testBit t.j.val = false ∧ b.testBit t.j.val = false ∧ t.i ≠ t.j ∧
  (∀ v, vertexDigit t.q (vertexDigit t.p v) = v) ∧
  (∀ v, vertexDigit t.p (vertexDigit t.q v) = v) ∧
  (∀ e : EI, t.cr.testBit (imageNumber t.p e) = afterBit r t.i e ∧
    t.cb.testBit (imageNumber t.p e) = afterBit b t.j e)

instance (r b : Nat) (t : ReplyRow) : Decidable (GoodRow r b t) := by
  unfold GoodRow; infer_instance

abbrev Blocked (k r b : Nat) := ¬ ForcesFour k (decode r) (decode b)

private theorem child_map (p : Equiv.Perm (Fin 10)) (r r' : Nat) (i : EI)
    (h : ∀ a : EI, r'.testBit (number (EdgePerm p (numberedEdge a))) = afterBit r i a) :
    mapBoard p (insert (numberedEdge i) (decode r)) = decode r' := by
  ext x
  obtain ⟨e, rfl⟩ := (EdgePerm p).surjective x
  rw [mem_mapBoard]
  by_cases he : e ∈ edges 10
  · obtain ⟨a,rfl⟩ := all_edges_numbered e he
    have him := (mem_edges_map p (numberedEdge a)).mpr (numbered_mem a)
    simp only [Finset.mem_insert, decode, Finset.mem_filter, him, numbered_mem, number_edge, true_and]
    rw [h a]
    simp [afterBit, edge_inj.eq_iff]
  · have him : EdgePerm p e ∉ edges 10 := fun h => he ((mem_edges_map p e).mp h)
    have hne : e ≠ numberedEdge i := fun h => he (h ▸ numbered_mem i)
    simp only [Finset.mem_insert, decode, Finset.mem_filter, he, him, hne, false_and, or_self]

private theorem play_row {k r b : Nat} {t : ReplyRow} (g : GoodRow r b t)
    (child : Blocked k t.cr t.cb) :
    ∃ f ∈ available (insert (numberedEdge t.i) (decode r)) (decode b),
      ¬ ForcesFour k (insert (numberedEdge t.i) (decode r)) (insert f (decode b)) := by
  obtain ⟨hr,hb,hn,hp,hq,h⟩ := g
  let p : Equiv.Perm (Fin 10) := ⟨vertexDigit t.p,vertexDigit t.q,hp,hq⟩
  refine ⟨numberedEdge t.j,?_,?_⟩
  · simp [mem_available,numbered_mem,edge_inj.eq_iff,edge_mem_decode,hr,hb,Ne.symm hn]
  · intro played
    have mapped := forcesFour_map p k _ _ played
    have hr' := child_map p r t.cr t.i (fun a => (h a).1)
    have hb' := child_map p b t.cb t.j (fun a => (h a).2)
    exact child (by simpa only [hr',hb'] using mapped)

def CheckedTable (r b : Nat) (rows : List ReplyRow) : Prop :=
  (∀ t ∈ rows, GoodRow r b t) ∧
    ∀ i : EI, r.testBit i.val = true ∨ b.testBit i.val = true ∨ rows.any (fun t => t.i == i) = true

instance (r b : Nat) (rows : List ReplyRow) : Decidable (CheckedTable r b rows) := by
  unfold CheckedTable; infer_instance

def Children (k : Nat) : List ReplyRow → Prop
  | [] => True
  | t::ts => Blocked k t.cr t.cb ∧ Children k ts

private theorem child_valid {k : Nat} {rows : List ReplyRow} (hc : Children k rows) :
    ∀ t ∈ rows, Blocked k t.cr t.cb := by
  induction rows with
  | nil => simp
  | cons a xs ih =>
    intro t ht
    rcases List.mem_cons.mp ht with rfl | h
    · exact hc.1
    · exact ih hc.2 _ h

theorem branch_blocks {k r b : Nat} {rows : List ReplyRow}
    (hc : (decode r).card = (decode b).card)
    (ht : CheckedTable r b rows) (children : Children k rows) :
    Blocked (k+2) r b := by
  apply round_blocks hc
  intro e he
  obtain ⟨i,rfl⟩ := all_edges_numbered e (mem_available.mp he).1
  rcases ht.2 i with h | h | h
  · exact False.elim ((mem_available.mp he).2.1 ((edge_mem_decode _ _).mpr h))
  · exact False.elim ((mem_available.mp he).2.2 ((edge_mem_decode _ _).mpr h))
  · obtain ⟨t, hmem, hi⟩ := List.any_eq_true.mp h
    have eq : t.i = i := beq_iff_eq.mp hi
    rw [← eq]
    exact play_row (ht.1 t hmem) (child_valid children t hmem)

#print axioms branch_blocks
end Erdos778.Ten
