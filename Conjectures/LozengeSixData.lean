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
namespace SixData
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

private theorem state83 : compile 5 [d 0 0 0] = [((0,0,0),(-243)),((0,0,1),(-630)),((0,0,2),(-64)),((0,1,0),(-630)),((0,1,1),(-386)),((0,1,2),(-6)),((0,2,0),(-64)),((0,2,1),(-6)),((1,0,0),(-630)),((1,0,1),(-386)),((1,0,2),(-6)),((1,1,0),(-386)),((1,1,1),(-24)),((1,2,0),(-6)),((2,0,0),(-64)),((2,0,1),(-6)),((2,1,0),(-6))] := by
  change combine [] (gate (0,0,0) (compile 4 [u 1 0 0,d 0 0 0])) (gate (0,0,0) (compile 4 [u 0 1 0,d 0 0 0])) (gate (0,0,0) (compile 4 [u 0 0 1,d 0 0 0])) = _
  rw [state52,state67,state82]
  decide +kernel

private theorem state84 : compile 1 [u 3 (-2) 0,d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-1)),((0,2,0),(-3)),((0,2,1),(-1)),((0,3,0),(-1))] := by
  change combine (compile 1 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,3,0) [((0,0,0),1)]) (gate (0,2,1) [((0,0,0),1)]) = _
  rw [state38]
  decide +kernel

private theorem state85 : compile 1 [u 2 (-2) 1,d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-1)),((0,2,0),(-4)),((0,3,0),(-1))] := by
  change combine (compile 1 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) (gate (0,3,0) [((0,0,0),1)]) [] = _
  rw [state38]
  decide +kernel

private theorem state86 : compile 2 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),21),((0,1,1),15),((0,2,0),30),((0,2,1),8),((0,3,0),2),((1,0,0),2)] := by
  change combine (compile 2 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) (compile 1 [u 3 (-2) 0,d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] (gate (0,2,0) (compile 1 [u 2 (-2) 1,d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state40,state84,state85]
  decide +kernel

private theorem state87 : compile 1 [u 3 (-1) (-1),d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-3)),((0,1,1),(-3)),((0,1,2),(-1)),((0,2,0),(-1)),((0,2,1),(-1))] := by
  change combine (compile 1 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,2,1) [((0,0,0),1)]) (gate (0,1,2) [((0,0,0),1)]) = _
  rw [state39]
  decide +kernel

private theorem state88 : compile 1 [u 2 0 (-1),d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-2)),((0,0,2),(-1)),((0,1,0),(-3)),((0,1,1),(-3)),((0,2,0),(-1))] := by
  change combine (compile 1 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,0,1) [((0,0,0),1)]) [] (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state39]
  decide +kernel

private theorem state89 : compile 2 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),21),((0,1,1),36),((0,1,2),2),((0,2,0),11),((0,2,1),6),((1,0,0),2)] := by
  change combine (compile 2 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,1,1) (compile 1 [u 3 (-1) (-1),d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,1,1) (compile 1 [u 2 0 (-1),d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] = _
  rw [state40,state87,state88]
  decide +kernel

private theorem state90 : compile 3 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-117)),((0,1,1),(-139)),((0,1,2),(-2)),((0,2,0),(-86)),((0,2,1),(-52)),((0,3,0),(-2)),((1,0,0),(-18)),((1,0,1),(-4)),((1,1,0),(-8)),((1,1,1),(-2)),((1,2,0),(-2))] := by
  change combine (compile 3 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,2,0) (compile 2 [d 2 (-2) 0,u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,1,1) (compile 2 [d 2 (-1) (-1),u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state44,state86,state89]
  decide +kernel

private theorem state91 : compile 1 [u 0 0 1,d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-6)),((0,2,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) [] [] = _
  rw [state41]
  decide +kernel

private theorem state92 : compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-6)),((0,2,0),(-2)),((1,1,0),(-1))] := by
  change combine (compile 1 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (1,1,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) [] = _
  rw [state41]
  decide +kernel

private theorem state93 : compile 2 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),48),((0,1,1),8),((0,2,0),16),((0,2,1),1),((1,0,0),2),((1,1,0),2)] := by
  change combine (compile 2 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,1,0) (compile 1 [u 0 0 1,d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,1,0) (compile 1 [u 0 (-1) 2,d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state43,state91,state92]
  decide +kernel

private theorem state94 : compile 1 [u 2 (-2) 1,d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-4)),((0,2,0),(-4)),((0,3,0),(-1))] := by
  change combine (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) [] (gate (0,3,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state42]
  decide +kernel

private theorem state95 : compile 1 [u 1 (-2) 2,d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-4)),((0,2,0),(-4)),((0,3,0),(-1))] := by
  change combine (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) (gate (0,3,0) [((0,0,0),1)]) [] = _
  rw [state42]
  decide +kernel

private theorem state96 : compile 2 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),30),((0,1,1),6),((0,2,0),35),((0,2,1),3),((0,3,0),2),((1,0,0),2)] := by
  change combine (compile 2 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,2,0) (compile 1 [u 2 (-2) 1,d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] (gate (0,2,0) (compile 1 [u 1 (-2) 2,d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state43,state94,state95]
  decide +kernel

private theorem state97 : compile 3 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-174)),((0,1,1),(-81)),((0,2,0),(-116)),((0,2,1),(-22)),((0,3,0),(-2)),((1,0,0),(-18)),((1,0,1),(-4)),((1,1,0),(-12)),((1,2,0),(-2))] := by
  change combine (compile 3 [d 1 (-1) 0,u 1 0 0,d 0 0 0]) (gate (0,1,0) (compile 2 [d 0 (-1) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,2,0) (compile 2 [d 1 (-2) 1,u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] = _
  rw [state44,state93,state96]
  decide +kernel

private theorem state98 : compile 4 [d 1 (-1) 0,u 1 0 0,d 0 0 0] = [((0,0,0),81),((0,0,1),258),((0,0,2),30),((0,1,0),603),((0,1,1),578),((0,1,2),12),((0,2,0),232),((0,2,1),80),((0,3,0),4),((1,0,0),114),((1,0,1),62),((1,1,0),118),((1,1,1),18),((1,2,0),4),((2,0,0),4)] := by
  change combine (compile 4 [u 1 0 0,d 0 0 0]) (gate (0,1,0) (compile 3 [u 2 (-1) 0,d 1 (-1) 0,u 1 0 0,d 0 0 0])) [] (gate (0,1,0) (compile 3 [u 1 (-1) 1,d 1 (-1) 0,u 1 0 0,d 0 0 0])) = _
  rw [state52,state90,state97]
  decide +kernel

private theorem state99 : compile 1 [u 3 (-1) (-1),d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((0,1,0),(-1)),((0,1,1),(-3)),((0,1,2),(-1)),((0,2,1),(-1))] := by
  change combine (compile 1 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,2,1) [((0,0,0),1)]) (gate (0,1,2) [((0,0,0),1)]) = _
  rw [state45]
  decide +kernel

private theorem state100 : compile 1 [u 2 (-1) 0,d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((0,1,0),(-2)),((0,1,1),(-3)),((0,2,0),(-1))] := by
  change combine (compile 1 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,1,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) [] = _
  rw [state45]
  decide +kernel

private theorem state101 : compile 2 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),11),((0,1,0),8),((0,1,1),36),((0,1,2),6),((0,2,1),2),((1,0,0),2)] := by
  change combine (compile 2 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,1,1) (compile 1 [u 3 (-1) (-1),d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] (gate (0,1,1) (compile 1 [u 2 (-1) 0,d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state47,state99,state100]
  decide +kernel

private theorem state102 : compile 1 [u 3 0 (-2),d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-3)),((0,0,3),(-1)),((0,1,0),(-1)),((0,1,1),(-1)),((0,1,2),(-1))] := by
  change combine (compile 1 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,1,2) [((0,0,0),1)]) (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state46]
  decide +kernel

private theorem state103 : compile 1 [u 2 1 (-2),d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-4)),((0,0,3),(-1)),((0,1,0),(-1)),((0,1,1),(-1))] := by
  change combine (compile 1 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) [] (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state46]
  decide +kernel

private theorem state104 : compile 2 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),30),((0,0,3),2),((0,1,0),8),((0,1,1),15),((0,1,2),8),((1,0,0),2)] := by
  change combine (compile 2 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) (compile 1 [u 3 0 (-2),d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,2) (compile 1 [u 2 1 (-2),d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] = _
  rw [state47,state102,state103]
  decide +kernel

private theorem state105 : compile 3 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-117)),((0,0,2),(-86)),((0,0,3),(-2)),((0,1,0),(-48)),((0,1,1),(-139)),((0,1,2),(-52)),((0,2,0),(-2)),((0,2,1),(-2)),((1,0,0),(-18)),((1,0,1),(-8)),((1,0,2),(-2)),((1,1,0),(-4)),((1,1,1),(-2))] := by
  change combine (compile 3 [d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,1,1) (compile 2 [d 2 (-1) (-1),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,2) (compile 2 [d 2 0 (-2),u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state51,state101,state104]
  decide +kernel

private theorem state106 : compile 1 [u 0 2 (-1),d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-2)),((0,1,0),(-1)),((1,0,1),(-1))] := by
  change combine (compile 1 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (1,0,1) [((0,0,0),1)]) [] (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state48]
  decide +kernel

private theorem state107 : compile 1 [u 0 1 0,d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-1)),((0,1,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (1,0,0) [((0,0,0),1)]) [] [] = _
  rw [state48]
  decide +kernel

private theorem state108 : compile 2 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),48),((0,0,2),16),((0,1,0),8),((0,1,1),8),((0,1,2),1),((1,0,0),2),((1,0,1),2)] := by
  change combine (compile 2 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,0,1) (compile 1 [u 0 2 (-1),d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 1 [u 0 1 0,d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state50,state106,state107]
  decide +kernel

private theorem state109 : compile 1 [u 2 1 (-2),d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-4)),((0,0,3),(-1)),((0,1,0),(-1))] := by
  change combine (compile 1 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) [] (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state49]
  decide +kernel

private theorem state110 : compile 1 [u 1 2 (-2),d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-4)),((0,0,3),(-1)),((0,1,0),(-1))] := by
  change combine (compile 1 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) [] (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state49]
  decide +kernel

private theorem state111 : compile 2 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),9),((0,0,1),30),((0,0,2),35),((0,0,3),2),((0,1,0),8),((0,1,1),6),((0,1,2),3),((1,0,0),2)] := by
  change combine (compile 2 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,2) (compile 1 [u 2 1 (-2),d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,2) (compile 1 [u 1 2 (-2),d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] = _
  rw [state50,state109,state110]
  decide +kernel

private theorem state112 : compile 3 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-174)),((0,0,2),(-116)),((0,0,3),(-2)),((0,1,0),(-48)),((0,1,1),(-81)),((0,1,2),(-22)),((0,2,0),(-2)),((1,0,0),(-18)),((1,0,1),(-12)),((1,0,2),(-2)),((1,1,0),(-4))] := by
  change combine (compile 3 [d 1 0 (-1),u 1 0 0,d 0 0 0]) (gate (0,0,1) (compile 2 [d 0 1 (-1),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] (gate (0,0,2) (compile 2 [d 1 1 (-2),u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state51,state108,state111]
  decide +kernel

private theorem state113 : compile 4 [d 1 0 (-1),u 1 0 0,d 0 0 0] = [((0,0,0),81),((0,0,1),603),((0,0,2),232),((0,0,3),4),((0,1,0),258),((0,1,1),578),((0,1,2),80),((0,2,0),30),((0,2,1),12),((1,0,0),114),((1,0,1),118),((1,0,2),4),((1,1,0),62),((1,1,1),18),((2,0,0),4)] := by
  change combine (compile 4 [u 1 0 0,d 0 0 0]) (gate (0,0,1) (compile 3 [u 2 0 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 3 [u 1 1 (-1),d 1 0 (-1),u 1 0 0,d 0 0 0])) [] = _
  rw [state52,state105,state112]
  decide +kernel

private theorem state114 : compile 5 [u 1 0 0,d 0 0 0] = [((0,0,0),(-243)),((0,0,1),(-1314)),((0,0,2),(-296)),((0,0,3),(-4)),((0,1,0),(-1314)),((0,1,1),(-2058)),((0,1,2),(-128)),((0,2,0),(-296)),((0,2,1),(-128)),((0,3,0),(-4)),((1,0,0),(-630)),((1,0,1),(-618)),((1,0,2),(-10)),((1,1,0),(-618)),((1,1,1),(-184)),((1,2,0),(-10)),((2,0,0),(-64)),((2,0,1),(-10)),((2,1,0),(-10))] := by
  change combine (compile 5 [d 0 0 0]) [] (gate (0,1,0) (compile 4 [d 1 (-1) 0,u 1 0 0,d 0 0 0])) (gate (0,0,1) (compile 4 [d 1 0 (-1),u 1 0 0,d 0 0 0])) = _
  rw [state83,state98,state113]
  decide +kernel

private theorem state115 : compile 1 [u (-2) 3 0,d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-1)),((2,0,0),(-3)),((2,0,1),(-1)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) [] (gate (2,0,1) [((0,0,0),1)]) = _
  rw [state53]
  decide +kernel

private theorem state116 : compile 1 [u (-2) 2 1,d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-1)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) [] = _
  rw [state53]
  decide +kernel

private theorem state117 : compile 2 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),21),((1,0,1),15),((2,0,0),30),((2,0,1),8),((3,0,0),2)] := by
  change combine (compile 2 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (2,0,0) (compile 1 [u (-2) 3 0,d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (2,0,0) (compile 1 [u (-2) 2 1,d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state55,state115,state116]
  decide +kernel

private theorem state118 : compile 1 [u 0 2 (-1),d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-2)),((0,0,2),(-1)),((1,0,0),(-3)),((1,0,1),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (0,0,1) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state54]
  decide +kernel

private theorem state119 : compile 1 [u (-1) 3 (-1),d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-3)),((1,0,1),(-3)),((1,0,2),(-1)),((2,0,0),(-1)),((2,0,1),(-1))] := by
  change combine (compile 1 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,1) [((0,0,0),1)]) [] (gate (1,0,2) [((0,0,0),1)]) = _
  rw [state54]
  decide +kernel

private theorem state120 : compile 2 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),21),((1,0,1),36),((1,0,2),2),((2,0,0),11),((2,0,1),6)] := by
  change combine (compile 2 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (1,0,1) (compile 1 [u 0 2 (-1),d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,1) (compile 1 [u (-1) 3 (-1),d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] = _
  rw [state55,state118,state119]
  decide +kernel

private theorem state121 : compile 3 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-18)),((0,1,1),(-4)),((1,0,0),(-117)),((1,0,1),(-139)),((1,0,2),(-2)),((1,1,0),(-8)),((1,1,1),(-2)),((2,0,0),(-86)),((2,0,1),(-52)),((2,1,0),(-2)),((3,0,0),(-2))] := by
  change combine (compile 3 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) (compile 2 [d (-2) 2 0,u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (1,0,1) (compile 2 [d (-1) 2 (-1),u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state59,state117,state120]
  decide +kernel

private theorem state122 : compile 1 [u (-2) 2 1,d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-4)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) [] (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state56]
  decide +kernel

private theorem state123 : compile 1 [u (-2) 1 2,d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-4)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) [] = _
  rw [state56]
  decide +kernel

private theorem state124 : compile 2 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),30),((1,0,1),6),((2,0,0),35),((2,0,1),3),((3,0,0),2)] := by
  change combine (compile 2 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (2,0,0) (compile 1 [u (-2) 2 1,d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (2,0,0) (compile 1 [u (-2) 1 2,d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state58,state122,state123]
  decide +kernel

private theorem state125 : compile 1 [u 0 0 1,d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-1)),((1,0,0),(-6)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) [] (gate (0,1,0) [((0,0,0),1)]) [] = _
  rw [state57]
  decide +kernel

private theorem state126 : compile 1 [u (-1) 0 2,d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((1,0,0),(-6)),((1,1,0),(-1)),((2,0,0),(-2))] := by
  change combine (compile 1 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) (gate (1,1,0) [((0,0,0),1)]) [] = _
  rw [state57]
  decide +kernel

private theorem state127 : compile 2 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),8),((0,1,0),2),((1,0,0),48),((1,0,1),8),((1,1,0),2),((2,0,0),16),((2,0,1),1)] := by
  change combine (compile 2 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (1,0,0) (compile 1 [u 0 0 1,d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (1,0,0) (compile 1 [u (-1) 0 2,d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state58,state125,state126]
  decide +kernel

private theorem state128 : compile 3 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-48)),((0,0,2),(-2)),((0,1,0),(-18)),((0,1,1),(-4)),((1,0,0),(-174)),((1,0,1),(-81)),((1,1,0),(-12)),((2,0,0),(-116)),((2,0,1),(-22)),((2,1,0),(-2)),((3,0,0),(-2))] := by
  change combine (compile 3 [d (-1) 1 0,u 0 1 0,d 0 0 0]) (gate (2,0,0) (compile 2 [d (-2) 1 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,0) (compile 2 [d (-1) 0 1,u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) [] = _
  rw [state59,state124,state127]
  decide +kernel

private theorem state129 : compile 4 [d (-1) 1 0,u 0 1 0,d 0 0 0] = [((0,0,0),81),((0,0,1),258),((0,0,2),30),((0,1,0),114),((0,1,1),62),((0,2,0),4),((1,0,0),603),((1,0,1),578),((1,0,2),12),((1,1,0),118),((1,1,1),18),((2,0,0),232),((2,0,1),80),((2,1,0),4),((3,0,0),4)] := by
  change combine (compile 4 [u 0 1 0,d 0 0 0]) [] (gate (1,0,0) (compile 3 [u (-1) 2 0,d (-1) 1 0,u 0 1 0,d 0 0 0])) (gate (1,0,0) (compile 3 [u (-1) 1 1,d (-1) 1 0,u 0 1 0,d 0 0 0])) = _
  rw [state67,state121,state128]
  decide +kernel

private theorem state130 : compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-2)),((0,1,1),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,1,1) [((0,0,0),1)]) (gate (0,0,2) [((0,0,0),1)]) = _
  rw [state60]
  decide +kernel

private theorem state131 : compile 1 [u 1 0 0,d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-6)),((0,0,2),(-1)),((0,1,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,1,0) [((0,0,0),1)]) [] = _
  rw [state60]
  decide +kernel

private theorem state132 : compile 2 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),48),((0,0,2),16),((0,1,0),2),((0,1,1),2),((1,0,0),8),((1,0,1),8),((1,0,2),1)] := by
  change combine (compile 2 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,1) (compile 1 [u 2 0 (-1),d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] (gate (0,0,1) (compile 1 [u 1 0 0,d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state62,state130,state131]
  decide +kernel

private theorem state133 : compile 1 [u 2 1 (-2),d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-4)),((0,0,3),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state61]
  decide +kernel

private theorem state134 : compile 1 [u 1 2 (-2),d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-4)),((0,0,2),(-4)),((0,0,3),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,2) [((0,0,0),1)]) [] (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state61]
  decide +kernel

private theorem state135 : compile 2 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),30),((0,0,2),35),((0,0,3),2),((0,1,0),2),((1,0,0),8),((1,0,1),6),((1,0,2),3)] := by
  change combine (compile 2 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,2) (compile 1 [u 2 1 (-2),d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,2) (compile 1 [u 1 2 (-2),d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] = _
  rw [state62,state133,state134]
  decide +kernel

private theorem state136 : compile 3 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-174)),((0,0,2),(-116)),((0,0,3),(-2)),((0,1,0),(-18)),((0,1,1),(-12)),((0,1,2),(-2)),((1,0,0),(-48)),((1,0,1),(-81)),((1,0,2),(-22)),((1,1,0),(-4)),((2,0,0),(-2))] := by
  change combine (compile 3 [d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,0,1) (compile 2 [d 1 0 (-1),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,2) (compile 2 [d 1 1 (-2),u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state66,state132,state135]
  decide +kernel

private theorem state137 : compile 1 [u (-1) 3 (-1),d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((1,0,0),(-1)),((1,0,1),(-3)),((1,0,2),(-1)),((2,0,1),(-1))] := by
  change combine (compile 1 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (2,0,1) [((0,0,0),1)]) [] (gate (1,0,2) [((0,0,0),1)]) = _
  rw [state63]
  decide +kernel

private theorem state138 : compile 1 [u (-1) 2 0,d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-1)),((1,0,0),(-2)),((1,0,1),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) (gate (1,0,0) [((0,0,0),1)]) [] = _
  rw [state63]
  decide +kernel

private theorem state139 : compile 2 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),11),((0,1,0),2),((1,0,0),8),((1,0,1),36),((1,0,2),6),((2,0,1),2)] := by
  change combine (compile 2 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (1,0,1) (compile 1 [u (-1) 3 (-1),d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (1,0,1) (compile 1 [u (-1) 2 0,d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state65,state137,state138]
  decide +kernel

private theorem state140 : compile 1 [u 1 2 (-2),d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-4)),((0,0,3),(-1)),((1,0,0),(-1)),((1,0,1),(-1))] := by
  change combine (compile 1 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) [] (gate (0,0,2) [((0,0,0),1)]) (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state64]
  decide +kernel

private theorem state141 : compile 1 [u 0 3 (-2),d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-3)),((0,0,2),(-3)),((0,0,3),(-1)),((1,0,0),(-1)),((1,0,1),(-1)),((1,0,2),(-1))] := by
  change combine (compile 1 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (1,0,2) [((0,0,0),1)]) [] (gate (0,0,3) [((0,0,0),1)]) = _
  rw [state64]
  decide +kernel

private theorem state142 : compile 2 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),9),((0,0,1),21),((0,0,2),30),((0,0,3),2),((0,1,0),2),((1,0,0),8),((1,0,1),15),((1,0,2),8)] := by
  change combine (compile 2 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (0,0,2) (compile 1 [u 1 2 (-2),d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,2) (compile 1 [u 0 3 (-2),d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] = _
  rw [state65,state140,state141]
  decide +kernel

private theorem state143 : compile 3 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-117)),((0,0,2),(-86)),((0,0,3),(-2)),((0,1,0),(-18)),((0,1,1),(-8)),((0,1,2),(-2)),((1,0,0),(-48)),((1,0,1),(-139)),((1,0,2),(-52)),((1,1,0),(-4)),((1,1,1),(-2)),((2,0,0),(-2)),((2,0,1),(-2))] := by
  change combine (compile 3 [d 0 1 (-1),u 0 1 0,d 0 0 0]) (gate (1,0,1) (compile 2 [d (-1) 2 (-1),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] (gate (0,0,2) (compile 2 [d 0 2 (-2),u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state66,state139,state142]
  decide +kernel

private theorem state144 : compile 4 [d 0 1 (-1),u 0 1 0,d 0 0 0] = [((0,0,0),81),((0,0,1),603),((0,0,2),232),((0,0,3),4),((0,1,0),114),((0,1,1),118),((0,1,2),4),((0,2,0),4),((1,0,0),258),((1,0,1),578),((1,0,2),80),((1,1,0),62),((1,1,1),18),((2,0,0),30),((2,0,1),12)] := by
  change combine (compile 4 [u 0 1 0,d 0 0 0]) (gate (0,0,1) (compile 3 [u 1 1 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) (gate (0,0,1) (compile 3 [u 0 2 (-1),d 0 1 (-1),u 0 1 0,d 0 0 0])) [] = _
  rw [state67,state136,state143]
  decide +kernel

private theorem state145 : compile 5 [u 0 1 0,d 0 0 0] = [((0,0,0),(-243)),((0,0,1),(-1314)),((0,0,2),(-296)),((0,0,3),(-4)),((0,1,0),(-630)),((0,1,1),(-618)),((0,1,2),(-10)),((0,2,0),(-64)),((0,2,1),(-10)),((1,0,0),(-1314)),((1,0,1),(-2058)),((1,0,2),(-128)),((1,1,0),(-618)),((1,1,1),(-184)),((1,2,0),(-10)),((2,0,0),(-296)),((2,0,1),(-128)),((2,1,0),(-10)),((3,0,0),(-4))] := by
  change combine (compile 5 [d 0 0 0]) (gate (1,0,0) (compile 4 [d (-1) 1 0,u 0 1 0,d 0 0 0])) [] (gate (0,0,1) (compile 4 [d 0 1 (-1),u 0 1 0,d 0 0 0])) = _
  rw [state83,state129,state144]
  decide +kernel

private theorem state146 : compile 1 [u (-2) 2 1,d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-4)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) [] (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state68]
  decide +kernel

private theorem state147 : compile 1 [u (-2) 1 2,d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-4)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) (gate (2,0,0) [((0,0,0),1)]) [] = _
  rw [state68]
  decide +kernel

private theorem state148 : compile 2 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),30),((1,1,0),6),((2,0,0),35),((2,1,0),3),((3,0,0),2)] := by
  change combine (compile 2 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] (gate (2,0,0) (compile 1 [u (-2) 2 1,d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (2,0,0) (compile 1 [u (-2) 1 2,d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state70,state146,state147]
  decide +kernel

private theorem state149 : compile 1 [u 0 1 0,d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-1)),((1,0,0),(-6)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] [] (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state69]
  decide +kernel

private theorem state150 : compile 1 [u (-1) 2 0,d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-6)),((1,0,1),(-1)),((2,0,0),(-2))] := by
  change combine (compile 1 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) [] (gate (1,0,1) [((0,0,0),1)]) = _
  rw [state69]
  decide +kernel

private theorem state151 : compile 2 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),48),((1,0,1),2),((1,1,0),8),((2,0,0),16),((2,1,0),1)] := by
  change combine (compile 2 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (1,0,0) (compile 1 [u 0 1 0,d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,0,0) (compile 1 [u (-1) 2 0,d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state70,state149,state150]
  decide +kernel

private theorem state152 : compile 3 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-48)),((0,1,1),(-4)),((0,2,0),(-2)),((1,0,0),(-174)),((1,0,1),(-12)),((1,1,0),(-81)),((2,0,0),(-116)),((2,0,1),(-2)),((2,1,0),(-22)),((3,0,0),(-2))] := by
  change combine (compile 3 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) (compile 2 [d (-2) 1 1,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] (gate (1,0,0) (compile 2 [d (-1) 1 0,u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state74,state148,state151]
  decide +kernel

private theorem state153 : compile 1 [u (-2) 1 2,d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-1)),((2,0,0),(-4)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) [] (gate (2,0,0) [((0,0,0),1)]) = _
  rw [state71]
  decide +kernel

private theorem state154 : compile 1 [u (-2) 0 3,d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-1)),((2,0,0),(-3)),((2,1,0),(-1)),((3,0,0),(-1))] := by
  change combine (compile 1 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (3,0,0) [((0,0,0),1)]) (gate (2,1,0) [((0,0,0),1)]) [] = _
  rw [state71]
  decide +kernel

private theorem state155 : compile 2 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),21),((1,1,0),15),((2,0,0),30),((2,1,0),8),((3,0,0),2)] := by
  change combine (compile 2 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] (gate (2,0,0) (compile 1 [u (-2) 1 2,d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (2,0,0) (compile 1 [u (-2) 0 3,d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state73,state153,state154]
  decide +kernel

private theorem state156 : compile 1 [u 0 (-1) 2,d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-2)),((0,2,0),(-1)),((1,0,0),(-3)),((1,1,0),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) [] (gate (0,2,0) [((0,0,0),1)]) (gate (0,1,0) [((0,0,0),1)]) = _
  rw [state72]
  decide +kernel

private theorem state157 : compile 1 [u (-1) (-1) 3,d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-1)),((1,0,0),(-3)),((1,1,0),(-3)),((1,2,0),(-1)),((2,0,0),(-1)),((2,1,0),(-1))] := by
  change combine (compile 1 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,1,0) [((0,0,0),1)]) (gate (1,2,0) [((0,0,0),1)]) [] = _
  rw [state72]
  decide +kernel

private theorem state158 : compile 2 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),8),((1,0,0),21),((1,1,0),36),((1,2,0),2),((2,0,0),11),((2,1,0),6)] := by
  change combine (compile 2 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (1,1,0) (compile 1 [u 0 (-1) 2,d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] (gate (1,1,0) (compile 1 [u (-1) (-1) 3,d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state73,state156,state157]
  decide +kernel

private theorem state159 : compile 3 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-48)),((0,1,1),(-4)),((0,2,0),(-2)),((1,0,0),(-117)),((1,0,1),(-8)),((1,1,0),(-139)),((1,1,1),(-2)),((1,2,0),(-2)),((2,0,0),(-86)),((2,0,1),(-2)),((2,1,0),(-52)),((3,0,0),(-2))] := by
  change combine (compile 3 [d (-1) 0 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) (compile 2 [d (-2) 0 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,1,0) (compile 2 [d (-1) (-1) 2,u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state74,state155,state158]
  decide +kernel

private theorem state160 : compile 4 [d (-1) 0 1,u 0 0 1,d 0 0 0] = [((0,0,0),81),((0,0,1),114),((0,0,2),4),((0,1,0),258),((0,1,1),62),((0,2,0),30),((1,0,0),603),((1,0,1),118),((1,1,0),578),((1,1,1),18),((1,2,0),12),((2,0,0),232),((2,0,1),4),((2,1,0),80),((3,0,0),4)] := by
  change combine (compile 4 [u 0 0 1,d 0 0 0]) [] (gate (1,0,0) (compile 3 [u (-1) 1 1,d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (1,0,0) (compile 3 [u (-1) 0 2,d (-1) 0 1,u 0 0 1,d 0 0 0])) = _
  rw [state82,state152,state159]
  decide +kernel

private theorem state161 : compile 1 [u 2 (-2) 1,d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-4)),((0,2,0),(-4)),((0,3,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,3,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state75]
  decide +kernel

private theorem state162 : compile 1 [u 1 (-2) 2,d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-4)),((0,2,0),(-4)),((0,3,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,2,0) [((0,0,0),1)]) (gate (0,3,0) [((0,0,0),1)]) [] = _
  rw [state75]
  decide +kernel

private theorem state163 : compile 2 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),30),((0,2,0),35),((0,3,0),2),((1,0,0),8),((1,1,0),6),((1,2,0),3)] := by
  change combine (compile 2 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,2,0) (compile 1 [u 2 (-2) 1,d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] (gate (0,2,0) (compile 1 [u 1 (-2) 2,d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state77,state161,state162]
  decide +kernel

private theorem state164 : compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-6)),((0,1,1),(-1)),((0,2,0),(-2)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,2,0) [((0,0,0),1)]) (gate (0,1,1) [((0,0,0),1)]) = _
  rw [state76]
  decide +kernel

private theorem state165 : compile 1 [u 1 0 0,d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,0,1),(-1)),((0,1,0),(-6)),((0,2,0),(-1)),((1,0,0),(-1))] := by
  change combine (compile 1 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] [] (gate (0,0,1) [((0,0,0),1)]) = _
  rw [state76]
  decide +kernel

private theorem state166 : compile 2 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),48),((0,1,1),2),((0,2,0),16),((1,0,0),8),((1,1,0),8),((1,2,0),1)] := by
  change combine (compile 2 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,1,0) (compile 1 [u 2 (-1) 0,d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 1 [u 1 0 0,d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state77,state164,state165]
  decide +kernel

private theorem state167 : compile 3 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-174)),((0,1,1),(-12)),((0,2,0),(-116)),((0,2,1),(-2)),((0,3,0),(-2)),((1,0,0),(-48)),((1,0,1),(-4)),((1,1,0),(-81)),((1,2,0),(-22)),((2,0,0),(-2))] := by
  change combine (compile 3 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,2,0) (compile 2 [d 1 (-2) 1,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 2 [d 1 (-1) 0,u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state81,state163,state166]
  decide +kernel

private theorem state168 : compile 1 [u (-1) 0 2,d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-1)),((1,0,0),(-2)),((1,1,0),(-3)),((2,0,0),(-1))] := by
  change combine (compile 1 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (2,0,0) [((0,0,0),1)]) [] (gate (1,0,0) [((0,0,0),1)]) = _
  rw [state78]
  decide +kernel

private theorem state169 : compile 1 [u (-1) (-1) 3,d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-1)),((1,0,0),(-1)),((1,1,0),(-3)),((1,2,0),(-1)),((2,1,0),(-1))] := by
  change combine (compile 1 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (2,1,0) [((0,0,0),1)]) (gate (1,2,0) [((0,0,0),1)]) [] = _
  rw [state78]
  decide +kernel

private theorem state170 : compile 2 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),21),((0,2,0),11),((1,0,0),8),((1,1,0),36),((1,2,0),6),((2,1,0),2)] := by
  change combine (compile 2 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (1,1,0) (compile 1 [u (-1) 0 2,d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (1,1,0) (compile 1 [u (-1) (-1) 3,d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state80,state168,state169]
  decide +kernel

private theorem state171 : compile 1 [u 1 (-2) 2,d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-4)),((0,3,0),(-1)),((1,0,0),(-1)),((1,1,0),(-1))] := by
  change combine (compile 1 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) [] (gate (0,3,0) [((0,0,0),1)]) (gate (0,2,0) [((0,0,0),1)]) = _
  rw [state79]
  decide +kernel

private theorem state172 : compile 1 [u 0 (-2) 3,d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-3)),((0,1,0),(-3)),((0,2,0),(-3)),((0,3,0),(-1)),((1,0,0),(-1)),((1,1,0),(-1)),((1,2,0),(-1))] := by
  change combine (compile 1 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (1,2,0) [((0,0,0),1)]) (gate (0,3,0) [((0,0,0),1)]) [] = _
  rw [state79]
  decide +kernel

private theorem state173 : compile 2 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),9),((0,0,1),2),((0,1,0),21),((0,2,0),30),((0,3,0),2),((1,0,0),8),((1,1,0),15),((1,2,0),8)] := by
  change combine (compile 2 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (0,2,0) (compile 1 [u 1 (-2) 2,d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] (gate (0,2,0) (compile 1 [u 0 (-2) 3,d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state80,state171,state172]
  decide +kernel

private theorem state174 : compile 3 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),(-27)),((0,0,1),(-18)),((0,1,0),(-117)),((0,1,1),(-8)),((0,2,0),(-86)),((0,2,1),(-2)),((0,3,0),(-2)),((1,0,0),(-48)),((1,0,1),(-4)),((1,1,0),(-139)),((1,1,1),(-2)),((1,2,0),(-52)),((2,0,0),(-2)),((2,1,0),(-2))] := by
  change combine (compile 3 [d 0 (-1) 1,u 0 0 1,d 0 0 0]) (gate (1,1,0) (compile 2 [d (-1) (-1) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) (gate (0,2,0) (compile 2 [d 0 (-2) 2,u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state81,state170,state173]
  decide +kernel

private theorem state175 : compile 4 [d 0 (-1) 1,u 0 0 1,d 0 0 0] = [((0,0,0),81),((0,0,1),114),((0,0,2),4),((0,1,0),603),((0,1,1),118),((0,2,0),232),((0,2,1),4),((0,3,0),4),((1,0,0),258),((1,0,1),62),((1,1,0),578),((1,1,1),18),((1,2,0),80),((2,0,0),30),((2,1,0),12)] := by
  change combine (compile 4 [u 0 0 1,d 0 0 0]) (gate (0,1,0) (compile 3 [u 1 (-1) 1,d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] (gate (0,1,0) (compile 3 [u 0 (-1) 2,d 0 (-1) 1,u 0 0 1,d 0 0 0])) = _
  rw [state82,state167,state174]
  decide +kernel

private theorem state176 : compile 5 [u 0 0 1,d 0 0 0] = [((0,0,0),(-243)),((0,0,1),(-630)),((0,0,2),(-64)),((0,1,0),(-1314)),((0,1,1),(-618)),((0,1,2),(-10)),((0,2,0),(-296)),((0,2,1),(-10)),((0,3,0),(-4)),((1,0,0),(-1314)),((1,0,1),(-618)),((1,0,2),(-10)),((1,1,0),(-2058)),((1,1,1),(-184)),((1,2,0),(-128)),((2,0,0),(-296)),((2,0,1),(-10)),((2,1,0),(-128)),((3,0,0),(-4))] := by
  change combine (compile 5 [d 0 0 0]) (gate (1,0,0) (compile 4 [d (-1) 0 1,u 0 0 1,d 0 0 0])) (gate (0,1,0) (compile 4 [d 0 (-1) 1,u 0 0 1,d 0 0 0])) [] = _
  rw [state83,state160,state175]
  decide +kernel

theorem roots_5 : rootTerms 5 = [((0,0,0),(-729)),((0,0,1),(-3258)),((0,0,2),(-656)),((0,0,3),(-8)),((0,1,0),(-3258)),((0,1,1),(-3294)),((0,1,2),(-148)),((0,2,0),(-656)),((0,2,1),(-148)),((0,3,0),(-8)),((1,0,0),(-3258)),((1,0,1),(-3294)),((1,0,2),(-148)),((1,1,0),(-3294)),((1,1,1),(-552)),((1,2,0),(-148)),((2,0,0),(-656)),((2,0,1),(-148)),((2,1,0),(-148)),((3,0,0),(-8))] := by
  change collect ((compile 5 [u 1 0 0,d 0 0 0])++(compile 5 [u 0 1 0,d 0 0 0])++(compile 5 [u 0 0 1,d 0 0 0])) = _
  rw [state114,state145,state176]
  decide +kernel

end SixData
end Conjectures.Lozenge
