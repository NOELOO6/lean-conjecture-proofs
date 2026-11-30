import Pairing
import Relabel

namespace Erdos778
open OMA.S_erdos_778

abbrev EI := Fin 36
abbrev CI := Fin 126
def numberedEdge (i : EI) : Sym2 (Fin 9) := #[
  s((0: Fin 9),(1: Fin 9)),
  s((0: Fin 9),(2: Fin 9)),
  s((0: Fin 9),(3: Fin 9)),
  s((0: Fin 9),(4: Fin 9)),
  s((0: Fin 9),(5: Fin 9)),
  s((0: Fin 9),(6: Fin 9)),
  s((0: Fin 9),(7: Fin 9)),
  s((0: Fin 9),(8: Fin 9)),
  s((1: Fin 9),(2: Fin 9)),
  s((1: Fin 9),(3: Fin 9)),
  s((1: Fin 9),(4: Fin 9)),
  s((1: Fin 9),(5: Fin 9)),
  s((1: Fin 9),(6: Fin 9)),
  s((1: Fin 9),(7: Fin 9)),
  s((1: Fin 9),(8: Fin 9)),
  s((2: Fin 9),(3: Fin 9)),
  s((2: Fin 9),(4: Fin 9)),
  s((2: Fin 9),(5: Fin 9)),
  s((2: Fin 9),(6: Fin 9)),
  s((2: Fin 9),(7: Fin 9)),
  s((2: Fin 9),(8: Fin 9)),
  s((3: Fin 9),(4: Fin 9)),
  s((3: Fin 9),(5: Fin 9)),
  s((3: Fin 9),(6: Fin 9)),
  s((3: Fin 9),(7: Fin 9)),
  s((3: Fin 9),(8: Fin 9)),
  s((4: Fin 9),(5: Fin 9)),
  s((4: Fin 9),(6: Fin 9)),
  s((4: Fin 9),(7: Fin 9)),
  s((4: Fin 9),(8: Fin 9)),
  s((5: Fin 9),(6: Fin 9)),
  s((5: Fin 9),(7: Fin 9)),
  s((5: Fin 9),(8: Fin 9)),
  s((6: Fin 9),(7: Fin 9)),
  s((6: Fin 9),(8: Fin 9)),
  s((7: Fin 9),(8: Fin 9))][i.val]!
def numberedFour (c : CI) : Finset (Fin 9) := #[
  ({0,1,2,3} : Finset (Fin 9)),
  ({0,1,2,4} : Finset (Fin 9)),
  ({0,1,2,5} : Finset (Fin 9)),
  ({0,1,2,6} : Finset (Fin 9)),
  ({0,1,2,7} : Finset (Fin 9)),
  ({0,1,2,8} : Finset (Fin 9)),
  ({0,1,3,4} : Finset (Fin 9)),
  ({0,1,3,5} : Finset (Fin 9)),
  ({0,1,3,6} : Finset (Fin 9)),
  ({0,1,3,7} : Finset (Fin 9)),
  ({0,1,3,8} : Finset (Fin 9)),
  ({0,1,4,5} : Finset (Fin 9)),
  ({0,1,4,6} : Finset (Fin 9)),
  ({0,1,4,7} : Finset (Fin 9)),
  ({0,1,4,8} : Finset (Fin 9)),
  ({0,1,5,6} : Finset (Fin 9)),
  ({0,1,5,7} : Finset (Fin 9)),
  ({0,1,5,8} : Finset (Fin 9)),
  ({0,1,6,7} : Finset (Fin 9)),
  ({0,1,6,8} : Finset (Fin 9)),
  ({0,1,7,8} : Finset (Fin 9)),
  ({0,2,3,4} : Finset (Fin 9)),
  ({0,2,3,5} : Finset (Fin 9)),
  ({0,2,3,6} : Finset (Fin 9)),
  ({0,2,3,7} : Finset (Fin 9)),
  ({0,2,3,8} : Finset (Fin 9)),
  ({0,2,4,5} : Finset (Fin 9)),
  ({0,2,4,6} : Finset (Fin 9)),
  ({0,2,4,7} : Finset (Fin 9)),
  ({0,2,4,8} : Finset (Fin 9)),
  ({0,2,5,6} : Finset (Fin 9)),
  ({0,2,5,7} : Finset (Fin 9)),
  ({0,2,5,8} : Finset (Fin 9)),
  ({0,2,6,7} : Finset (Fin 9)),
  ({0,2,6,8} : Finset (Fin 9)),
  ({0,2,7,8} : Finset (Fin 9)),
  ({0,3,4,5} : Finset (Fin 9)),
  ({0,3,4,6} : Finset (Fin 9)),
  ({0,3,4,7} : Finset (Fin 9)),
  ({0,3,4,8} : Finset (Fin 9)),
  ({0,3,5,6} : Finset (Fin 9)),
  ({0,3,5,7} : Finset (Fin 9)),
  ({0,3,5,8} : Finset (Fin 9)),
  ({0,3,6,7} : Finset (Fin 9)),
  ({0,3,6,8} : Finset (Fin 9)),
  ({0,3,7,8} : Finset (Fin 9)),
  ({0,4,5,6} : Finset (Fin 9)),
  ({0,4,5,7} : Finset (Fin 9)),
  ({0,4,5,8} : Finset (Fin 9)),
  ({0,4,6,7} : Finset (Fin 9)),
  ({0,4,6,8} : Finset (Fin 9)),
  ({0,4,7,8} : Finset (Fin 9)),
  ({0,5,6,7} : Finset (Fin 9)),
  ({0,5,6,8} : Finset (Fin 9)),
  ({0,5,7,8} : Finset (Fin 9)),
  ({0,6,7,8} : Finset (Fin 9)),
  ({1,2,3,4} : Finset (Fin 9)),
  ({1,2,3,5} : Finset (Fin 9)),
  ({1,2,3,6} : Finset (Fin 9)),
  ({1,2,3,7} : Finset (Fin 9)),
  ({1,2,3,8} : Finset (Fin 9)),
  ({1,2,4,5} : Finset (Fin 9)),
  ({1,2,4,6} : Finset (Fin 9)),
  ({1,2,4,7} : Finset (Fin 9)),
  ({1,2,4,8} : Finset (Fin 9)),
  ({1,2,5,6} : Finset (Fin 9)),
  ({1,2,5,7} : Finset (Fin 9)),
  ({1,2,5,8} : Finset (Fin 9)),
  ({1,2,6,7} : Finset (Fin 9)),
  ({1,2,6,8} : Finset (Fin 9)),
  ({1,2,7,8} : Finset (Fin 9)),
  ({1,3,4,5} : Finset (Fin 9)),
  ({1,3,4,6} : Finset (Fin 9)),
  ({1,3,4,7} : Finset (Fin 9)),
  ({1,3,4,8} : Finset (Fin 9)),
  ({1,3,5,6} : Finset (Fin 9)),
  ({1,3,5,7} : Finset (Fin 9)),
  ({1,3,5,8} : Finset (Fin 9)),
  ({1,3,6,7} : Finset (Fin 9)),
  ({1,3,6,8} : Finset (Fin 9)),
  ({1,3,7,8} : Finset (Fin 9)),
  ({1,4,5,6} : Finset (Fin 9)),
  ({1,4,5,7} : Finset (Fin 9)),
  ({1,4,5,8} : Finset (Fin 9)),
  ({1,4,6,7} : Finset (Fin 9)),
  ({1,4,6,8} : Finset (Fin 9)),
  ({1,4,7,8} : Finset (Fin 9)),
  ({1,5,6,7} : Finset (Fin 9)),
  ({1,5,6,8} : Finset (Fin 9)),
  ({1,5,7,8} : Finset (Fin 9)),
  ({1,6,7,8} : Finset (Fin 9)),
  ({2,3,4,5} : Finset (Fin 9)),
  ({2,3,4,6} : Finset (Fin 9)),
  ({2,3,4,7} : Finset (Fin 9)),
  ({2,3,4,8} : Finset (Fin 9)),
  ({2,3,5,6} : Finset (Fin 9)),
  ({2,3,5,7} : Finset (Fin 9)),
  ({2,3,5,8} : Finset (Fin 9)),
  ({2,3,6,7} : Finset (Fin 9)),
  ({2,3,6,8} : Finset (Fin 9)),
  ({2,3,7,8} : Finset (Fin 9)),
  ({2,4,5,6} : Finset (Fin 9)),
  ({2,4,5,7} : Finset (Fin 9)),
  ({2,4,5,8} : Finset (Fin 9)),
  ({2,4,6,7} : Finset (Fin 9)),
  ({2,4,6,8} : Finset (Fin 9)),
  ({2,4,7,8} : Finset (Fin 9)),
  ({2,5,6,7} : Finset (Fin 9)),
  ({2,5,6,8} : Finset (Fin 9)),
  ({2,5,7,8} : Finset (Fin 9)),
  ({2,6,7,8} : Finset (Fin 9)),
  ({3,4,5,6} : Finset (Fin 9)),
  ({3,4,5,7} : Finset (Fin 9)),
  ({3,4,5,8} : Finset (Fin 9)),
  ({3,4,6,7} : Finset (Fin 9)),
  ({3,4,6,8} : Finset (Fin 9)),
  ({3,4,7,8} : Finset (Fin 9)),
  ({3,5,6,7} : Finset (Fin 9)),
  ({3,5,6,8} : Finset (Fin 9)),
  ({3,5,7,8} : Finset (Fin 9)),
  ({3,6,7,8} : Finset (Fin 9)),
  ({4,5,6,7} : Finset (Fin 9)),
  ({4,5,6,8} : Finset (Fin 9)),
  ({4,5,7,8} : Finset (Fin 9)),
  ({4,6,7,8} : Finset (Fin 9)),
  ({5,6,7,8} : Finset (Fin 9))][c.val]!
def fourMask (c : CI) : Nat := #[
  33543,
  66827,
  133395,
  266531,
  532803,
  1065347,
  2098701,
  4196885,
  8393253,
  16785989,
  33571461,
  67111961,
  134222889,
  268444745,
  536888457,
  1073748017,
  2147493969,
  4294985873,
  8589946977,
  17179889825,
  34359763137,
  2195470,
  4358166,
  8683558,
  17334342,
  34635910,
  67305498,
  134545450,
  269025354,
  537985162,
  1074135090,
  2148139090,
  4296147090,
  8590721122,
  17181180066,
  34361311426,
  73400348,
  144703532,
  287309900,
  572522636,
  1086324788,
  2168455252,
  4332716180,
  8615100516,
  17221812388,
  34410070212,
  1275068472,
  2483028056,
  4898947224,
  8992587880,
  17850957992,
  35165044936,
  11811160176,
  22548578480,
  40802189520,
  60129542368,
  2197248,
  4360960,
  8688384,
  17343232,
  34652928,
  67308800,
  134550784,
  269034752,
  538002688,
  1074141440,
  2148149504,
  4296165632,
  8590733568,
  17181200640,
  34361336064,
  73403904,
  144709120,
  287319552,
  572540416,
  1086331392,
  2168465920,
  4332734976,
  8615113216,
  17221833216,
  34410095104,
  1275075584,
  2483039232,
  4898966528,
  8992601088,
  17850979328,
  35165070336,
  11811174400,
  22548600832,
  40802215936,
  60129570816,
  73629696,
  145063936,
  287932416,
  573669376,
  1086750720,
  2169143296,
  4333928448,
  8615919616,
  17223155712,
  34411675648,
  1275527168,
  2483748864,
  4900192256,
  8993439744,
  17852334080,
  35166683136,
  11812077568,
  22550020096,
  40803893248,
  60131377152,
  1289748480,
  2506096640,
  4938792960,
  9019850752,
  17894998016,
  35217473536,
  11840520192,
  22594715648,
  40856715264,
  60188262400,
  12280922112,
  23286775808,
  41674604544,
  61069066240,
  67645734912][c.val]!
def number : Sym2 (Fin 9) → Nat :=
  Sym2.lift ⟨fun x y =>
    let a := min x.val y.val
    let b := max x.val y.val
    if a = b then 36 else a*(17-a)/2 + (b-a-1), by intro a b; simp [min_comm,max_comm]⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

theorem number_edge : ∀ i : EI, number (numberedEdge i) = i.val := by decide +kernel

theorem numbered_mem : ∀ i : EI, numberedEdge i ∈ edges 9 := by decide +kernel

theorem all_edges_numbered : ∀ e ∈ edges 9, ∃ i : EI, numberedEdge i = e := by decide +kernel

theorem all_fours_numbered : ∀ t ∈ (Finset.univ : Finset (Fin 9)).powersetCard 4,
    ∃ c : CI, numberedFour c = t := by decide +kernel

theorem numbered_incidence : ∀ (c : CI) (i : EI), (fourMask c).testBit i.val = true ↔
    numberedEdge i ∈ cliqueEdges (numberedFour c) := by decide +kernel

def decode (r : Nat) := (edges 9).filter fun e => r.testBit (number e)

@[simp] theorem edge_mem_decode (r : Nat) (i : EI) :
    numberedEdge i ∈ decode r ↔ r.testBit i.val = true := by
  simp [decode,number_edge,numbered_mem]

theorem edge_inj : Function.Injective numberedEdge := by
  intro i j h
  have h' := congrArg number h
  simpa only [number_edge,Fin.val_inj] using h'

/-- Pull a permutation of the 36 actual edges back to all unordered vertex pairs. -/
def liftMate (m : EI → EI) (e : Sym2 (Fin 9)) : Sym2 (Fin 9) :=
  if h : number e < 36 then numberedEdge (m ⟨number e,h⟩) else e

@[simp] theorem lift_numbered (m : EI → EI) (i : EI) :
    liftMate m (numberedEdge i) = numberedEdge (m i) := by simp [liftMate,number_edge]

theorem lift_invol (m : EI → EI) (hinv : Function.Involutive m) :
    Function.Involutive (liftMate m) := by
  intro e
  by_cases he : e ∈ edges 9
  · obtain ⟨i,rfl⟩ := all_edges_numbered e he
    simp [hinv i]
  · have hn : 36 ≤ number e := by
      obtain ⟨x,y⟩ := e
      simp [edges,Sym2.mk_isDiag_iff] at he
      subst y
      simp [number]
    simp [liftMate, Nat.not_lt.mpr hn]

/-- A check on 36 numbered edges and 126 numbered cliques suffices for one leaf. -/
theorem numbered_leaf (r b : Nat) (m : EI → EI) (hinv : Function.Involutive m)
    (hfree : ∀ i : EI, r.testBit i.val = false → b.testBit i.val = false →
      r.testBit (m i).val = false ∧ b.testBit (m i).val = false ∧ m i ≠ i)
    (hcov : ∀ c : CI, (∃ i : EI, (fourMask c).testBit i.val = true ∧ b.testBit i.val = true) ∨
      ∃ i : EI, (fourMask c).testBit i.val = true ∧ (fourMask c).testBit (m i).val = true ∧
        r.testBit i.val = false ∧ b.testBit i.val = false) :
    PairInvariant (decode r) (decode b) (liftMate m) := by
  apply pairing_of_four_tests (lift_invol m hinv)
  · intro e he
    obtain ⟨i,rfl⟩ := all_edges_numbered e (mem_available.mp he).1
    have h := mem_available.mp he
    simp only [edge_mem_decode,Bool.not_eq_true] at h
    obtain ⟨ha,hb,hn⟩ := hfree i h.2.1 h.2.2
    simp only [lift_numbered,mem_available,numbered_mem,true_and,edge_mem_decode,Bool.not_eq_true]
    exact ⟨⟨ha,hb⟩,fun h => hn (edge_inj h)⟩
  · intro s hs hd
    obtain ⟨c,rfl⟩ := all_fours_numbered s (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,hs⟩)
    rcases hcov c with ⟨i,hi,hb⟩ | ⟨i,hi,hmi,hr,hb⟩
    · exact False.elim (Finset.disjoint_left.mp hd ((numbered_incidence c i).mp hi)
        ((edge_mem_decode _ _).mpr hb))
    · refine ⟨numberedEdge i,(numbered_incidence c i).mp hi,?_,?_,⟩
      · simpa only [lift_numbered] using (numbered_incidence c (m i)).mp hmi
      · simp [mem_available,numbered_mem,hr,hb]

#print axioms numbered_leaf
end Erdos778
