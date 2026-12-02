"""Generate the signed error certificate for every edge of the complete 99,999 sieve."""
from pathlib import Path
import sys
raw,out=map(Path,sys.argv[1:3])
graph=(raw/'graph.bin').read_bytes()
terms=(raw/'receipts.terms').read_bytes()
losses=(raw/'deletions.bin').read_bytes()
n,l,d=len(graph)//28,len(terms)//18,len(losses)//21
total=n+l+d
assert (n,l,d)==(62,33,30)
def index(ref):
    if ref<2**31:return ref
    if ref<3*2**30:return n+ref-2**31
    return n+l+ref-3*2**30
owner=[0]*total;weight=[0]*total;root=n-1;weight[root]=1
for i in reversed(range(n)):
    assert weight[i] in (1,10)
    for side in (0,1):
        a=28*i+20+4*side
        j=index(int.from_bytes(graph[a:a+4],'little'))
        assert 0<=j<total and not owner[j]
        owner[j]=1+2*i+side
        weight[j]=weight[i] if not side else 11-weight[i]
assert owner.count(0)==1 and all(v in (1,10) for v in weight)
packed=sum(v<<(8*i) for i,v in enumerate(owner))
bits=sum((v==10)<<i for i,v in enumerate(weight))
s="""import RankOnlySieveTree
import SharedLower5Shape
import SharedLower5LeafDone
import SharedLower5GridDone
import SharedLower5GapDone
import Loss5Input
import Mathlib.Data.ZMod.Basic
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace FiroozCount.SignedTree.Pilot
open Finset
open scoped BigOperators
open SharedLower5
abbrev V := Fin 125
abbrev R := ZMod 11
def W (i : V) : R := if (SIGNBITS : ℕ).testBit i.val then -1 else 1
def owner (i : V) : Option (V × Bool) :=
  let v:=((PARENTS : ℕ) >>> (8*i.val))%256
  if v=0 then none else some (⟨((v-1)/2)%125,Nat.mod_lt _ (by decide)⟩, decide ((v-1)%2=1))
def root : V := 61
def branch := child (N:=125) (by decide) 62 33 rows
theorem edges : ∀ side (i : V), i.val<62 → code 62 33 (branch side i).val = rawChild rows side i.val := by decide +kernel
theorem back : ∀ side (i : V), i.val<62 → owner (branch side i) = some (i,side) := by decide +kernel
def parentTest (i : V) : Bool := match owner i with
  | none => true | some (j,b) => decide (j.val<62 ∧ branch b j=i)
theorem parent_tests : ∀ i : V, parentTest i=true := by decide +kernel
theorem weights : ∀ i : V, W i=(if i=root then 1 else 0)+routed owner W false i-routed owner W true i := by decide +kernel

theorem gaps : GapSound gate := by
  apply prevGate_sound Lmo5.small_rank_ok
  intro q h active
  have t:=allGap q (by omega)
  simpa only [gapTest,active,decide_false,Bool.false_or] using t

theorem original : (phi (rows root).x (rows root).p.factorial : R) - (rows root).val =
    ∑ i ∈ univ \\ interior 62, W i * refError R terms rows deletions (code 62 33 i.val) :=
  by
    apply error_from_terminals (nodes:=62) (leaves:=33) (losses:=30) root (by decide) (by decide) (by decide)
      terms rows deletions gate gaps allStep W owner (by decide) edges back _ weights
    intro i
    have certified := parent_tests i
    cases eq : owner i with
    | none => trivial
    | some pair =>
      obtain ⟨j,b⟩:=pair
      simp only [parentTest,eq,decide_eq_true_eq] at certified
      exact ⟨certified.1, by simpa [branch,child,vertices] using certified.2⟩

def kind (j : ℕ) := (lossWord j)>>>160
def residual (i : V) := bookedError R 62 33 29 kind Loss5.pc Lmo5.smallRank Lmo5.atPrime deletions i.val

theorem domains : ∀ j : Fin 29, rankDomain (kind j.val) 316 184 (deletions j.val)=true := by decide +kernel

theorem terminal_residual (i : V) (leaf : i ∉ interior 62) :
    refError R terms rows deletions (code 62 33 i.val) = residual i := by
  apply terminal_rank_error (nodes:=62) (leaves:=33) (losses:=30) (ranks:=29) terms rows deletions kind
    Loss5.ranks Lmo5.small_rank_ok Lmo5.index_actual (by decide) _ _ _ i leaf
  · intro j hj
    exact receipt_ok Loss5.leaves (terms j) (of_decide_eq_true (allLeaf j hj))
  · intro j low high
    obtain rfl : j=29 := by omega
    exact ⟨by decide +kernel, deletion_atlas_check_ok _ Atlas5.valid Lmo5.small_rank_ok Lmo5.index_actual (allGrid 0 (by decide))⟩
  · intro j hj;exact domains ⟨j,hj⟩

theorem global_error : (∑ i ∈ univ \\ interior 62, W i * residual i) = 0 := by
  change (∑ i ∈ univ \\ interior 62, W i * bookedError R 62 33 29 kind Loss5.pc Lmo5.smallRank Lmo5.atPrime deletions i.val)=0
  exact (sum_rank_errors (nodes:=62) (leaves:=33) (losses:=30) (ranks:=29) (by decide) kind Loss5.pc Lmo5.smallRank Lmo5.atPrime deletions W).trans (by decide +kernel)

theorem rough_residue : (phi 99999 (181 : ℕ).factorial : R) = 10 := by
  have equality:=original
  have sub : (∑ i ∈ univ \\ interior 62, W i * refError R terms rows deletions (code 62 33 i.val)) =
    ∑ i ∈ univ \\ interior 62, W i * residual i :=
    sum_congr rfl fun i h => congrArg (W i * ·) (terminal_residual i (mem_sdiff.mp h).2)
  rw [sub,global_error] at equality
  have coords : (rows root).x=99999 ∧ (rows root).p=181 ∧ (rows root).val=10163 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at equality
  exact (sub_eq_zero.mp equality).trans (by decide)

end FiroozCount.SignedTree.Pilot
#print axioms FiroozCount.SignedTree.Pilot.rough_residue
"""
out.write_text(s.replace('SIGNBITS',hex(bits)).replace('PARENTS',hex(packed)))
