module

public import Conjectures.LozengeOrthant

/-! # Certificates for the local matching coefficients

Each equality checks one finite deletion state from the symbolic
orthant algorithm. The integers in the lists are coefficients of the
indicated triples of coordinate lower bounds. Every computation uses
kernel reduction on its already verified immediate predecessors.
-/

@[expose] public section
namespace Conjectures.Lozenge
namespace FiveData
private abbrev d (a b c : ℤ) : Vtx := (.down,a,b,c)
private abbrev u (a b c : ℤ) : Vtx := (.up,a,b,c)

private theorem state1 : compile 1 [d 0 0 0] = [((0,0,0),(-3))] := by
  change combine [] (gate (0,0,0) [((0,0,0),1)]) (gate (0,0,0) [((0,0,0),1)]) (gate (0,0,0) [((0,0,0),1)]) = _
  decide +kernel

private theorem state2 : compile 1 [u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-1))] := by
  change combine (compile 1 [d 0 0 0]) [] (gate (0,1,0) [((0,0,0),1)]) (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state1]
  decide +kernel

private theorem state3 : compile 1 [u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) [] (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state1]
  decide +kernel

private theorem state4 : compile 1 [u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) (gate (0,1,0) [((0,0,0),1)]) [] = _
  rw [state1]
  decide +kernel

private theorem state5 : compile 2 [d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),2),((1,0,0),2)] := by
  change combine [] (gate (0,0,0) (compile 1 [u 1 0 0,d 0 0 0])) (gate (0,0,0) (compile 1 [u 0 1 0,d 0 0 0])) (gate (0,0,0) (compile 1 [u 0 0 1,d 0 0 0])) = _
  rw [state2,state3,state4]
  decide +kernel

private theorem state6 : compile 1 [d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3))] := by
  change combine (compile 1 [u 1 0 0,d 0 0 0]) (gate (0,1,0) [((0,0,0),1)]) [] (gate (0,1,0) [((0,0,0),1)]) = _
  rw [state2]
  decide +kernel

private theorem state7 : compile 1 [d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,1,0),(-1))] := by
  change combine (compile 1 [u 1 0 0,d 0 0 0]) (gate (0,0,1) [((0,0,0),1)]) (gate (0,0,1) [((0,0,0),1)]) [] = _
  rw [state2]
  decide +kernel

private theorem state8 : compile 2 [u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),8),((0,1,1),2),((1,0,0),2)] := by
  change combine (compile 2 [d 0 0 0]) [] (gate (0,1,0) (compile 1 [d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 1 [d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state5,state6,state7]
  decide +kernel

private theorem state9 : compile 1 [d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3))] := by
  change combine (compile 1 [u 0 1 0,d 0 0 0]) [] (gate (1,0,0) [((0,0,0),1)]) (gate (1,0,0) [((0,0,0),1)]) = _
  rw [state3]
  decide +kernel

private theorem state10 : compile 1 [d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 0 1 0,d 0 0 0]) (gate (0,0,1) [((0,0,0),1)]) (gate (0,0,1) [((0,0,0),1)]) [] = _
  rw [state3]
  decide +kernel

private theorem state11 : compile 2 [u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),8),((1,0,1),2)] := by
  change combine (compile 2 [d 0 0 0]) (gate (1,0,0) (compile 1 [d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (0,0,1) (compile 1 [d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state5,state9,state10]
  decide +kernel

private theorem state12 : compile 1 [d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3))] := by
  change combine (compile 1 [u 0 0 1,d 0 0 0]) [] (gate (1,0,0) [((0,0,0),1)]) (gate (1,0,0) [((0,0,0),1)]) = _
  rw [state4]
  decide +kernel

private theorem state13 : compile 1 [d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 0 0 1,d 0 0 0]) (gate (0,1,0) [((0,0,0),1)]) [] (gate (0,1,0) [((0,0,0),1)]) = _
  rw [state4]
  decide +kernel

private theorem state14 : compile 2 [u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),8),((1,1,0),2)] := by
  change combine (compile 2 [d 0 0 0]) (gate (1,0,0) (compile 1 [d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 1 [d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state5,state12,state13]
  decide +kernel

private theorem state15 : compile 3 [d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-18)),((0,1,1),(-2)),((1,0,0),(-18)),((1,0,1),(-2)),((1,1,0),(-2))] := by
  change combine [] (gate (0,0,0) (compile 2 [u 1 0 0,d 0 0 0])) (gate (0,0,0) (compile 2 [u 0 1 0,d 0 0 0])) (gate (0,0,0) (compile 2 [u 0 0 1,d 0 0 0])) = _
  rw [state8,state11,state14]
  decide +kernel

private theorem state16 : compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-1)),((0,2,0),(-1))] := by
  change combine (compile 1 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,2,0) [((0,0,0),1)]) (gate (0,1,1) [((0,0,0),1)]) = _
  rw [state6]
  decide +kernel

private theorem state17 : compile 1 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-4)),((0,2,0),(-1))] := by
  change combine (compile 1 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,1,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) [] = _
  rw [state6]
  decide +kernel

private theorem state18 : compile 2 [d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),21),((0,1,1),5),((0,2,0),2),((1,0,0),2)] := by
  change combine (compile 2 [u 1 0 0,d 0 0 0]) (gate (0,1,0) (compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] (gate (0,1,0) (compile 1 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state8,state16,state17]
  decide +kernel

private theorem state19 : compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((0,1,0),(-1)),((0,1,1),(-1))] := by
  change combine (compile 1 [d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,1,1) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state7]
  decide +kernel

private theorem state20 : compile 1 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-1)),((0,1,0),(-1))] := by
  change combine (compile 1 [d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,1) [((0,0,0),1)]) [] (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state7]
  decide +kernel

private theorem state21 : compile 2 [d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),2),((0,1,0),8),((0,1,1),5),((1,0,0),2)] := by
  change combine (compile 2 [u 1 0 0,d 0 0 0]) (gate (0,0,1) (compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 1 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] = _
  rw [state8,state19,state20]
  decide +kernel

private theorem state22 : compile 3 [u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-48)),((0,1,1),(-28)),((0,2,0),(-2)),((1,0,0),(-18)),((1,0,1),(-4)),((1,1,0),(-4))] := by
  change combine (compile 3 [d 0 0 0]) [] (gate (0,1,0) (compile 2 [d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 2 [d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state15,state18,state21]
  decide +kernel

private theorem state23 : compile 1 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-1)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) [] (gate (1,0,1) [((0,0,0),1)]) = _
  rw [state9]
  decide +kernel

private theorem state24 : compile 1 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-4)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) (gate (1,0,0) [((0,0,0),1)]) [] = _
  rw [state9]
  decide +kernel

private theorem state25 : compile 2 [d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),21),((1,0,1),5),((2,0,0),2)] := by
  change combine (compile 2 [u 0 1 0,d 0 0 0]) [] (gate (1,0,0) (compile 1 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,0) (compile 1 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state11,state23,state24]
  decide +kernel

private theorem state26 : compile 1 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,0,1) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state10]
  decide +kernel

private theorem state27 : compile 1 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((1,0,0),(-1)),((1,0,1),(-1))] := by
  change combine (compile 1 [d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (1,0,1) [((0,0,0),1)]) [] (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state10]
  decide +kernel

private theorem state28 : compile 2 [d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),2),((0,1,0),2),((1,0,0),8),((1,0,1),5)] := by
  change combine (compile 2 [u 0 1 0,d 0 0 0]) (gate (0,0,1) (compile 1 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,1) (compile 1 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] = _
  rw [state11,state26,state27]
  decide +kernel

private theorem state29 : compile 3 [u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-18)),((0,1,1),(-4)),((1,0,0),(-48)),((1,0,1),(-28)),((1,1,0),(-4)),((2,0,0),(-2))] := by
  change combine (compile 3 [d 0 0 0]) (gate (1,0,0) (compile 2 [d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (0,0,1) (compile 2 [d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state15,state25,state28]
  decide +kernel

private theorem state30 : compile 1 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-4)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) [] (gate (1,0,0) [((0,0,0),1)]) = _
  rw [state12]
  decide +kernel

private theorem state31 : compile 1 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-1)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) (gate (1,1,0) [((0,0,0),1)]) [] = _
  rw [state12]
  decide +kernel

private theorem state32 : compile 2 [d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),21),((1,1,0),5),((2,0,0),2)] := by
  change combine (compile 2 [u 0 0 1,d 0 0 0]) [] (gate (1,0,0) (compile 1 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,0,0) (compile 1 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state14,state30,state31]
  decide +kernel

private theorem state33 : compile 1 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-4)),((0,2,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,2,0) [((0,0,0),1)]) (gate (0,1,0) [((0,0,0),1)]) = _
  rw [state13]
  decide +kernel

private theorem state34 : compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-1)),((1,0,0),(-1)),((1,1,0),(-1))] := by
  change combine (compile 1 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (1,1,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) [] = _
  rw [state13]
  decide +kernel

private theorem state35 : compile 2 [d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),21),((0,2,0),2),((1,0,0),8),((1,1,0),5)] := by
  change combine (compile 2 [u 0 0 1,d 0 0 0]) (gate (0,1,0) (compile 1 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] (gate (0,1,0) (compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state14,state33,state34]
  decide +kernel

private theorem state36 : compile 3 [u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-48)),((0,1,1),(-4)),((0,2,0),(-2)),((1,0,0),(-48)),((1,0,1),(-4)),((1,1,0),(-28)),((2,0,0),(-2))] := by
  change combine (compile 3 [d 0 0 0]) (gate (1,0,0) (compile 2 [d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 2 [d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state15,state32,state35]
  decide +kernel

private theorem state37 : compile 4 [d 0 0 0] = [((0,0,0),81),((0,0,1),114),((0,0,2),4),((0,1,0),114),((0,1,1),36),((0,2,0),4),((1,0,0),114),((1,0,1),36),((1,1,0),36),((2,0,0),4)] := by
  change combine [] (gate (0,0,0) (compile 3 [u 1 0 0,d 0 0 0])) (gate (0,0,0) (compile 3 [u 0 1 0,d 0 0 0])) (gate (0,0,0) (compile 3 [u 0 0 1,d 0 0 0])) = _
  rw [state22,state29,state36]
  decide +kernel

private theorem state38 : compile 1 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-1)),((0,2,0),(-3))] := by
  change combine (compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) [] (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state16]
  decide +kernel

private theorem state39 : compile 1 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-3)),((0,2,0),(-1))] := by
  change combine (compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,1,1) [((0,0,0),1)]) (gate (0,1,1) [((0,0,0),1)]) [] = _
  rw [state16]
  decide +kernel

private theorem state40 : compile 2 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),21),((0,1,1),15),((0,2,0),11),((0,2,1),3),((1,0,0),2)] := by
  change combine (compile 2 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,2,0) (compile 1 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,1,1) (compile 1 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state18,state38,state39]
  decide +kernel

private theorem state41 : compile 1 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-6)),((0,2,0),(-1))] := by
  change combine (compile 1 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,1,0) [((0,0,0),1)]) (gate (0,1,0) [((0,0,0),1)]) = _
  rw [state17]
  decide +kernel

private theorem state42 : compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-4)),((0,2,0),(-3))] := by
  change combine (compile 1 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) [] (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state17]
  decide +kernel

private theorem state43 : compile 2 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),30),((0,1,1),6),((0,2,0),13),((0,2,1),1),((1,0,0),2)] := by
  change combine (compile 2 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,1,0) (compile 1 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,2,0) (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] = _
  rw [state18,state41,state42]
  decide +kernel

private theorem state44 : compile 3 [d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-117)),((0,1,1),(-65)),((0,2,0),(-26)),((0,2,1),(-4)),((1,0,0),(-18)),((1,0,1),(-4)),((1,1,0),(-8))] := by
  change combine (compile 3 [u 1 0 0,d 0 0 0]) (gate (0,1,0) (compile 2 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] (gate (0,1,0) (compile 2 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state22,state40,state43]
  decide +kernel

private theorem state45 : compile 1 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((0,1,0),(-1)),((0,1,1),(-3))] := by
  change combine (compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,1,1) [((0,0,0),1)]) [] (gate (0,1,1) [((0,0,0),1)]) = _
  rw [state19]
  decide +kernel

private theorem state46 : compile 1 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-3)),((0,1,0),(-1)),((0,1,1),(-1))] := by
  change combine (compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) [] = _
  rw [state19]
  decide +kernel

private theorem state47 : compile 2 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),11),((0,1,0),8),((0,1,1),15),((0,1,2),3),((1,0,0),2)] := by
  change combine (compile 2 [d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,1,1) (compile 1 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,2) (compile 1 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state21,state45,state46]
  decide +kernel

private theorem state48 : compile 1 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-1)),((0,1,0),(-1))] := by
  change combine (compile 1 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,0,1) [((0,0,0),1)]) (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state20]
  decide +kernel

private theorem state49 : compile 1 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-3)),((0,1,0),(-1))] := by
  change combine (compile 1 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) [] = _
  rw [state20]
  decide +kernel

private theorem state50 : compile 2 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),30),((0,0,2),13),((0,1,0),8),((0,1,1),6),((0,1,2),1),((1,0,0),2)] := by
  change combine (compile 2 [d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,1) (compile 1 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] (gate (0,0,2) (compile 1 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state21,state48,state49]
  decide +kernel

private theorem state51 : compile 3 [d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-117)),((0,0,2),(-26)),((0,1,0),(-48)),((0,1,1),(-65)),((0,1,2),(-4)),((0,2,0),(-2)),((1,0,0),(-18)),((1,0,1),(-8)),((1,1,0),(-4))] := by
  change combine (compile 3 [u 1 0 0,d 0 0 0]) (gate (0,0,1) (compile 2 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 2 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] = _
  rw [state22,state47,state50]
  decide +kernel

private theorem state52 : compile 4 [u 1 0 0,d 0 0 0] = [((0,0,0),81),((0,0,1),258),((0,0,2),30),((0,1,0),258),((0,1,1),262),((0,1,2),6),((0,2,0),30),((0,2,1),6),((1,0,0),114),((1,0,1),62),((1,1,0),62),((1,1,1),8),((2,0,0),4)] := by
  change combine (compile 4 [d 0 0 0]) [] (gate (0,1,0) (compile 3 [d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 3 [d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state37,state44,state51]
  decide +kernel

private theorem state53 : compile 1 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-1)),((2,0,0),(-3))] := by
  change combine (compile 1 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (2,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state23]
  decide +kernel

private theorem state54 : compile 1 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (1,0,1) [((0,0,0),1)]) (gate (1,0,1) [((0,0,0),1)]) [] = _
  rw [state23]
  decide +kernel

private theorem state55 : compile 2 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),21),((1,0,1),15),((2,0,0),11),((2,0,1),3)] := by
  change combine (compile 2 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) (compile 1 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (1,0,1) (compile 1 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state25,state53,state54]
  decide +kernel

private theorem state56 : compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-4)),((2,0,0),(-3))] := by
  change combine (compile 1 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (2,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state24]
  decide +kernel

private theorem state57 : compile 1 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-6)),((2,0,0),(-1))] := by
  change combine (compile 1 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) [] (gate (1,0,0) [((0,0,0),1)]) = _
  rw [state24]
  decide +kernel

private theorem state58 : compile 2 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),30),((1,0,1),6),((2,0,0),13),((2,0,1),1)] := by
  change combine (compile 2 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,0) (compile 1 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] = _
  rw [state25,state56,state57]
  decide +kernel

private theorem state59 : compile 3 [d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-18)),((0,1,1),(-4)),((1,0,0),(-117)),((1,0,1),(-65)),((1,1,0),(-8)),((2,0,0),(-26)),((2,0,1),(-4))] := by
  change combine (compile 3 [u 0 1 0,d 0 0 0]) [] (gate (1,0,0) (compile 2 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,0) (compile 2 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state29,state55,state58]
  decide +kernel

private theorem state60 : compile 1 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,1) [((0,0,0),1)]) [] (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state26]
  decide +kernel

private theorem state61 : compile 1 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-3)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) [] = _
  rw [state26]
  decide +kernel

private theorem state62 : compile 2 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),30),((0,0,2),13),((0,1,0),2),((1,0,0),8),((1,0,1),6),((1,0,2),1)] := by
  change combine (compile 2 [d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,0,1) (compile 1 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,2) (compile 1 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state28,state60,state61]
  decide +kernel

private theorem state63 : compile 1 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((1,0,0),(-1)),((1,0,1),(-3))] := by
  change combine (compile 1 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (1,0,1) [((0,0,0),1)]) (gate (1,0,1) [((0,0,0),1)]) = _
  rw [state27]
  decide +kernel

private theorem state64 : compile 1 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-3)),((1,0,0),(-1)),((1,0,1),(-1))] := by
  change combine (compile 1 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) [] = _
  rw [state27]
  decide +kernel

private theorem state65 : compile 2 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),11),((0,1,0),2),((1,0,0),8),((1,0,1),15),((1,0,2),3)] := by
  change combine (compile 2 [d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (1,0,1) (compile 1 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] (gate (0,0,2) (compile 1 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state28,state63,state64]
  decide +kernel

private theorem state66 : compile 3 [d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-117)),((0,0,2),(-26)),((0,1,0),(-18)),((0,1,1),(-8)),((1,0,0),(-48)),((1,0,1),(-65)),((1,0,2),(-4)),((1,1,0),(-4)),((2,0,0),(-2))] := by
  change combine (compile 3 [u 0 1 0,d 0 0 0]) (gate (0,0,1) (compile 2 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,1) (compile 2 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] = _
  rw [state29,state62,state65]
  decide +kernel

private theorem state67 : compile 4 [u 0 1 0,d 0 0 0] = [((0,0,0),81),((0,0,1),258),((0,0,2),30),((0,1,0),114),((0,1,1),62),((0,2,0),4),((1,0,0),258),((1,0,1),262),((1,0,2),6),((1,1,0),62),((1,1,1),8),((2,0,0),30),((2,0,1),6)] := by
  change combine (compile 4 [d 0 0 0]) (gate (1,0,0) (compile 3 [d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (0,0,1) (compile 3 [d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state37,state59,state66]
  decide +kernel

private theorem state68 : compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-4)),((2,0,0),(-3))] := by
  change combine (compile 1 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] (gate (2,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state30]
  decide +kernel

private theorem state69 : compile 1 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-6)),((2,0,0),(-1))] := by
  change combine (compile 1 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) (gate (1,0,0) [((0,0,0),1)]) [] = _
  rw [state30]
  decide +kernel

private theorem state70 : compile 2 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),30),((1,1,0),6),((2,0,0),13),((2,1,0),1)] := by
  change combine (compile 2 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] (gate (1,0,0) (compile 1 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state32,state68,state69]
  decide +kernel

private theorem state71 : compile 1 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-1)),((2,0,0),(-3))] := by
  change combine (compile 1 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] (gate (2,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state31]
  decide +kernel

private theorem state72 : compile 1 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (1,1,0) [((0,0,0),1)]) [] (gate (1,1,0) [((0,0,0),1)]) = _
  rw [state31]
  decide +kernel

private theorem state73 : compile 2 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),21),((1,1,0),15),((2,0,0),11),((2,1,0),3)] := by
  change combine (compile 2 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) (compile 1 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,1,0) (compile 1 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state32,state71,state72]
  decide +kernel

private theorem state74 : compile 3 [d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-48)),((0,1,1),(-4)),((0,2,0),(-2)),((1,0,0),(-117)),((1,0,1),(-8)),((1,1,0),(-65)),((2,0,0),(-26)),((2,1,0),(-4))] := by
  change combine (compile 3 [u 0 0 1,d 0 0 0]) [] (gate (1,0,0) (compile 2 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,0,0) (compile 2 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state36,state70,state73]
  decide +kernel

private theorem state75 : compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-4)),((0,2,0),(-3)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) [] (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state33]
  decide +kernel

private theorem state76 : compile 1 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-6)),((0,2,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,1,0) [((0,0,0),1)]) (gate (0,1,0) [((0,0,0),1)]) [] = _
  rw [state33]
  decide +kernel

private theorem state77 : compile 2 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),30),((0,2,0),13),((1,0,0),8),((1,1,0),6),((1,2,0),1)] := by
  change combine (compile 2 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,2,0) (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 1 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state35,state75,state76]
  decide +kernel

private theorem state78 : compile 1 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-1)),((1,0,0),(-1)),((1,1,0),(-3))] := by
  change combine (compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (1,1,0) [((0,0,0),1)]) (gate (1,1,0) [((0,0,0),1)]) = _
  rw [state34]
  decide +kernel

private theorem state79 : compile 1 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-3)),((1,0,0),(-1)),((1,1,0),(-1))] := by
  change combine (compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) [] (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state34]
  decide +kernel

private theorem state80 : compile 2 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),21),((0,2,0),11),((1,0,0),8),((1,1,0),15),((1,2,0),3)] := by
  change combine (compile 2 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (1,1,0) (compile 1 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (0,2,0) (compile 1 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state35,state78,state79]
  decide +kernel

private theorem state81 : compile 3 [d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-117)),((0,1,1),(-8)),((0,2,0),(-26)),((1,0,0),(-48)),((1,0,1),(-4)),((1,1,0),(-65)),((1,2,0),(-4)),((2,0,0),(-2))] := by
  change combine (compile 3 [u 0 0 1,d 0 0 0]) (gate (0,1,0) (compile 2 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] (gate (0,1,0) (compile 2 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state36,state77,state80]
  decide +kernel

private theorem state82 : compile 4 [u 0 0 1,d 0 0 0] = [((0,0,0),81),((0,0,1),114),((0,0,2),4),((0,1,0),258),((0,1,1),62),((0,2,0),30),((1,0,0),258),((1,0,1),62),((1,1,0),262),((1,1,1),8),((1,2,0),6),((2,0,0),30),((2,1,0),6)] := by
  change combine (compile 4 [d 0 0 0]) (gate (1,0,0) (compile 3 [d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 3 [d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state37,state74,state81]
  decide +kernel

theorem roots_0 : rootTerms 0 = [((0,0,0),3)] := by
  decide +kernel

theorem roots_1 : rootTerms 1 = [((0,0,0),(-9)),((0,0,1),(-2)),((0,1,0),(-2)),((1,0,0),(-2))] := by
  change collect ((compile 1 [u 1 0 0,d 0 0 0])++(compile 1 [u 0 1 0,d 0 0 0])++(compile 1 [u 0 0 1,d 0 0 0])) = _
  rw [state2,state3,state4]
  decide +kernel

theorem roots_2 : rootTerms 2 = [((0,0,0),27),((0,0,1),18),((0,1,0),18),((0,1,1),2),((1,0,0),18),((1,0,1),2),((1,1,0),2)] := by
  change collect ((compile 2 [u 1 0 0,d 0 0 0])++(compile 2 [u 0 1 0,d 0 0 0])++(compile 2 [u 0 0 1,d 0 0 0])) = _
  rw [state8,state11,state14]
  decide +kernel

theorem roots_3 : rootTerms 3 = [((0,0,0),(-81)),((0,0,1),(-114)),((0,0,2),(-4)),((0,1,0),(-114)),((0,1,1),(-36)),((0,2,0),(-4)),((1,0,0),(-114)),((1,0,1),(-36)),((1,1,0),(-36)),((2,0,0),(-4))] := by
  change collect ((compile 3 [u 1 0 0,d 0 0 0])++(compile 3 [u 0 1 0,d 0 0 0])++(compile 3 [u 0 0 1,d 0 0 0])) = _
  rw [state22,state29,state36]
  decide +kernel

theorem roots_4 : rootTerms 4 = [((0,0,0),243),((0,0,1),630),((0,0,2),64),((0,1,0),630),((0,1,1),386),((0,1,2),6),((0,2,0),64),((0,2,1),6),((1,0,0),630),((1,0,1),386),((1,0,2),6),((1,1,0),386),((1,1,1),24),((1,2,0),6),((2,0,0),64),((2,0,1),6),((2,1,0),6)] := by
  change collect ((compile 4 [u 1 0 0,d 0 0 0])++(compile 4 [u 0 1 0,d 0 0 0])++(compile 4 [u 0 0 1,d 0 0 0])) = _
  rw [state52,state67,state82]
  decide +kernel

end FiveData
end Conjectures.Lozenge
