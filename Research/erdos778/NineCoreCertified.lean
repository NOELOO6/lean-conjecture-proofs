import FixedSixCertified
namespace Erdos778.FixedCore
open Erdos778.TruthTables Erdos778.FixedSix
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-! Edges among vertices 3 to 8 form bits 0 to 14 in lexicographic order,
edges within the marked triple 0,1,2 form bits 15 to 17, and the 18 crossing
edges then follow in lexicographic order. A set of vertices is a 9-bit mask.
The hypotheses below explicitly use an independent marked triple. -/

private theorem neg_true {b : Bool} (h : (!b) = true) : b = false := by
  cases b <;> trivial

structure Triangle where
  vertices : Nat
  a : Nat
  b : Nat
  c : Nat

def triples : List Triangle := [
  ⟨7,15,16,17⟩,
  ⟨11,15,18,24⟩,
  ⟨19,15,19,25⟩,
  ⟨35,15,20,26⟩,
  ⟨67,15,21,27⟩,
  ⟨131,15,22,28⟩,
  ⟨259,15,23,29⟩,
  ⟨13,16,18,30⟩,
  ⟨21,16,19,31⟩,
  ⟨37,16,20,32⟩,
  ⟨69,16,21,33⟩,
  ⟨133,16,22,34⟩,
  ⟨261,16,23,35⟩,
  ⟨25,0,18,19⟩,
  ⟨41,1,18,20⟩,
  ⟨73,2,18,21⟩,
  ⟨137,3,18,22⟩,
  ⟨265,4,18,23⟩,
  ⟨49,5,19,20⟩,
  ⟨81,6,19,21⟩,
  ⟨145,7,19,22⟩,
  ⟨273,8,19,23⟩,
  ⟨97,9,20,21⟩,
  ⟨161,10,20,22⟩,
  ⟨289,11,20,23⟩,
  ⟨193,12,21,22⟩,
  ⟨321,13,21,23⟩,
  ⟨385,14,22,23⟩,
  ⟨14,17,24,30⟩,
  ⟨22,17,25,31⟩,
  ⟨38,17,26,32⟩,
  ⟨70,17,27,33⟩,
  ⟨134,17,28,34⟩,
  ⟨262,17,29,35⟩,
  ⟨26,0,24,25⟩,
  ⟨42,1,24,26⟩,
  ⟨74,2,24,27⟩,
  ⟨138,3,24,28⟩,
  ⟨266,4,24,29⟩,
  ⟨50,5,25,26⟩,
  ⟨82,6,25,27⟩,
  ⟨146,7,25,28⟩,
  ⟨274,8,25,29⟩,
  ⟨98,9,26,27⟩,
  ⟨162,10,26,28⟩,
  ⟨290,11,26,29⟩,
  ⟨194,12,27,28⟩,
  ⟨322,13,27,29⟩,
  ⟨386,14,28,29⟩,
  ⟨28,0,30,31⟩,
  ⟨44,1,30,32⟩,
  ⟨76,2,30,33⟩,
  ⟨140,3,30,34⟩,
  ⟨268,4,30,35⟩,
  ⟨52,5,31,32⟩,
  ⟨84,6,31,33⟩,
  ⟨148,7,31,34⟩,
  ⟨276,8,31,35⟩,
  ⟨100,9,32,33⟩,
  ⟨164,10,32,34⟩,
  ⟨292,11,32,35⟩,
  ⟨196,12,33,34⟩,
  ⟨324,13,33,35⟩,
  ⟨388,14,34,35⟩,
  ⟨56,0,1,5⟩,
  ⟨88,0,2,6⟩,
  ⟨152,0,3,7⟩,
  ⟨280,0,4,8⟩,
  ⟨104,1,2,9⟩,
  ⟨168,1,3,10⟩,
  ⟨296,1,4,11⟩,
  ⟨200,2,3,12⟩,
  ⟨328,2,4,13⟩,
  ⟨392,3,4,14⟩,
  ⟨112,5,6,9⟩,
  ⟨176,5,7,10⟩,
  ⟨304,5,8,11⟩,
  ⟨208,6,7,12⟩,
  ⟨336,6,8,13⟩,
  ⟨400,7,8,14⟩,
  ⟨224,9,10,12⟩,
  ⟨352,9,11,13⟩,
  ⟨416,10,11,14⟩,
  ⟨448,12,13,14⟩]
def validSplit (side : Nat) (x : Nat → Bool) : Bool :=
  let mono := triples.filter fun t =>
    ((t.vertices &&& side) == t.vertices) || ((t.vertices &&& side) == 0)
  mono.all fun t => !(x t.a && (x t.b && x t.c))

/-- Each disjunct tests a specific four-set. Four-sets avoiding the marked
triple are tested by the already verified six-vertex formula. -/
def blueFour (x : Nat → Bool) : Bool :=
  evaluate x sixFour || ((((((((x 15 && (x 16 && x 17)) && (x 18 && (x 24 && x 30))) || (((x 15 && (x 16 && x 17)) && (x 19 && (x 25 && x 31))) || ((x 15 && (x 16 && x 17)) && (x 20 && (x 26 && x 32))))) || (((x 15 && (x 16 && x 17)) && (x 21 && (x 27 && x 33))) || (((x 15 && (x 16 && x 17)) && (x 22 && (x 28 && x 34))) || ((x 15 && (x 16 && x 17)) && (x 23 && (x 29 && x 35)))))) || ((((x 0 && (x 15 && x 18)) && (x 19 && (x 24 && x 25))) || (((x 1 && (x 15 && x 18)) && (x 20 && (x 24 && x 26))) || ((x 2 && (x 15 && x 18)) && (x 21 && (x 24 && x 27))))) || ((((x 3 && (x 15 && x 18)) && (x 22 && (x 24 && x 28))) || ((x 4 && (x 15 && x 18)) && (x 23 && (x 24 && x 29)))) || (((x 5 && (x 15 && x 19)) && (x 20 && (x 25 && x 26))) || ((x 6 && (x 15 && x 19)) && (x 21 && (x 25 && x 27))))))) || (((((x 7 && (x 15 && x 19)) && (x 22 && (x 25 && x 28))) || (((x 8 && (x 15 && x 19)) && (x 23 && (x 25 && x 29))) || ((x 9 && (x 15 && x 20)) && (x 21 && (x 26 && x 27))))) || ((((x 10 && (x 15 && x 20)) && (x 22 && (x 26 && x 28))) || ((x 11 && (x 15 && x 20)) && (x 23 && (x 26 && x 29)))) || (((x 12 && (x 15 && x 21)) && (x 22 && (x 27 && x 28))) || ((x 13 && (x 15 && x 21)) && (x 23 && (x 27 && x 29)))))) || ((((x 14 && (x 15 && x 22)) && (x 23 && (x 28 && x 29))) || (((x 0 && (x 16 && x 18)) && (x 19 && (x 30 && x 31))) || ((x 1 && (x 16 && x 18)) && (x 20 && (x 30 && x 32))))) || ((((x 2 && (x 16 && x 18)) && (x 21 && (x 30 && x 33))) || ((x 3 && (x 16 && x 18)) && (x 22 && (x 30 && x 34)))) || (((x 4 && (x 16 && x 18)) && (x 23 && (x 30 && x 35))) || ((x 5 && (x 16 && x 19)) && (x 20 && (x 31 && x 32)))))))) || ((((((x 6 && (x 16 && x 19)) && (x 21 && (x 31 && x 33))) || (((x 7 && (x 16 && x 19)) && (x 22 && (x 31 && x 34))) || ((x 8 && (x 16 && x 19)) && (x 23 && (x 31 && x 35))))) || ((((x 9 && (x 16 && x 20)) && (x 21 && (x 32 && x 33))) || ((x 10 && (x 16 && x 20)) && (x 22 && (x 32 && x 34)))) || (((x 11 && (x 16 && x 20)) && (x 23 && (x 32 && x 35))) || ((x 12 && (x 16 && x 21)) && (x 22 && (x 33 && x 34)))))) || ((((x 13 && (x 16 && x 21)) && (x 23 && (x 33 && x 35))) || (((x 14 && (x 16 && x 22)) && (x 23 && (x 34 && x 35))) || ((x 0 && (x 1 && x 5)) && (x 18 && (x 19 && x 20))))) || ((((x 0 && (x 2 && x 6)) && (x 18 && (x 19 && x 21))) || ((x 0 && (x 3 && x 7)) && (x 18 && (x 19 && x 22)))) || (((x 0 && (x 4 && x 8)) && (x 18 && (x 19 && x 23))) || ((x 1 && (x 2 && x 9)) && (x 18 && (x 20 && x 21))))))) || (((((x 1 && (x 3 && x 10)) && (x 18 && (x 20 && x 22))) || (((x 1 && (x 4 && x 11)) && (x 18 && (x 20 && x 23))) || ((x 2 && (x 3 && x 12)) && (x 18 && (x 21 && x 22))))) || ((((x 2 && (x 4 && x 13)) && (x 18 && (x 21 && x 23))) || ((x 3 && (x 4 && x 14)) && (x 18 && (x 22 && x 23)))) || (((x 5 && (x 6 && x 9)) && (x 19 && (x 20 && x 21))) || ((x 5 && (x 7 && x 10)) && (x 19 && (x 20 && x 22)))))) || ((((x 5 && (x 8 && x 11)) && (x 19 && (x 20 && x 23))) || (((x 6 && (x 7 && x 12)) && (x 19 && (x 21 && x 22))) || ((x 6 && (x 8 && x 13)) && (x 19 && (x 21 && x 23))))) || ((((x 7 && (x 8 && x 14)) && (x 19 && (x 22 && x 23))) || ((x 9 && (x 10 && x 12)) && (x 20 && (x 21 && x 22)))) || (((x 9 && (x 11 && x 13)) && (x 20 && (x 21 && x 23))) || ((x 10 && (x 11 && x 14)) && (x 20 && (x 22 && x 23))))))))) || (((((((x 12 && (x 13 && x 14)) && (x 21 && (x 22 && x 23))) || (((x 0 && (x 17 && x 24)) && (x 25 && (x 30 && x 31))) || ((x 1 && (x 17 && x 24)) && (x 26 && (x 30 && x 32))))) || ((((x 2 && (x 17 && x 24)) && (x 27 && (x 30 && x 33))) || ((x 3 && (x 17 && x 24)) && (x 28 && (x 30 && x 34)))) || (((x 4 && (x 17 && x 24)) && (x 29 && (x 30 && x 35))) || ((x 5 && (x 17 && x 25)) && (x 26 && (x 31 && x 32)))))) || ((((x 6 && (x 17 && x 25)) && (x 27 && (x 31 && x 33))) || (((x 7 && (x 17 && x 25)) && (x 28 && (x 31 && x 34))) || ((x 8 && (x 17 && x 25)) && (x 29 && (x 31 && x 35))))) || ((((x 9 && (x 17 && x 26)) && (x 27 && (x 32 && x 33))) || ((x 10 && (x 17 && x 26)) && (x 28 && (x 32 && x 34)))) || (((x 11 && (x 17 && x 26)) && (x 29 && (x 32 && x 35))) || ((x 12 && (x 17 && x 27)) && (x 28 && (x 33 && x 34))))))) || (((((x 13 && (x 17 && x 27)) && (x 29 && (x 33 && x 35))) || (((x 14 && (x 17 && x 28)) && (x 29 && (x 34 && x 35))) || ((x 0 && (x 1 && x 5)) && (x 24 && (x 25 && x 26))))) || ((((x 0 && (x 2 && x 6)) && (x 24 && (x 25 && x 27))) || ((x 0 && (x 3 && x 7)) && (x 24 && (x 25 && x 28)))) || (((x 0 && (x 4 && x 8)) && (x 24 && (x 25 && x 29))) || ((x 1 && (x 2 && x 9)) && (x 24 && (x 26 && x 27)))))) || ((((x 1 && (x 3 && x 10)) && (x 24 && (x 26 && x 28))) || (((x 1 && (x 4 && x 11)) && (x 24 && (x 26 && x 29))) || ((x 2 && (x 3 && x 12)) && (x 24 && (x 27 && x 28))))) || ((((x 2 && (x 4 && x 13)) && (x 24 && (x 27 && x 29))) || ((x 3 && (x 4 && x 14)) && (x 24 && (x 28 && x 29)))) || (((x 5 && (x 6 && x 9)) && (x 25 && (x 26 && x 27))) || ((x 5 && (x 7 && x 10)) && (x 25 && (x 26 && x 28)))))))) || ((((((x 5 && (x 8 && x 11)) && (x 25 && (x 26 && x 29))) || (((x 6 && (x 7 && x 12)) && (x 25 && (x 27 && x 28))) || ((x 6 && (x 8 && x 13)) && (x 25 && (x 27 && x 29))))) || ((((x 7 && (x 8 && x 14)) && (x 25 && (x 28 && x 29))) || ((x 9 && (x 10 && x 12)) && (x 26 && (x 27 && x 28)))) || (((x 9 && (x 11 && x 13)) && (x 26 && (x 27 && x 29))) || ((x 10 && (x 11 && x 14)) && (x 26 && (x 28 && x 29)))))) || ((((x 12 && (x 13 && x 14)) && (x 27 && (x 28 && x 29))) || (((x 0 && (x 1 && x 5)) && (x 30 && (x 31 && x 32))) || ((x 0 && (x 2 && x 6)) && (x 30 && (x 31 && x 33))))) || ((((x 0 && (x 3 && x 7)) && (x 30 && (x 31 && x 34))) || ((x 0 && (x 4 && x 8)) && (x 30 && (x 31 && x 35)))) || (((x 1 && (x 2 && x 9)) && (x 30 && (x 32 && x 33))) || ((x 1 && (x 3 && x 10)) && (x 30 && (x 32 && x 34))))))) || (((((x 1 && (x 4 && x 11)) && (x 30 && (x 32 && x 35))) || (((x 2 && (x 3 && x 12)) && (x 30 && (x 33 && x 34))) || ((x 2 && (x 4 && x 13)) && (x 30 && (x 33 && x 35))))) || ((((x 3 && (x 4 && x 14)) && (x 30 && (x 34 && x 35))) || ((x 5 && (x 6 && x 9)) && (x 31 && (x 32 && x 33)))) || (((x 5 && (x 7 && x 10)) && (x 31 && (x 32 && x 34))) || ((x 5 && (x 8 && x 11)) && (x 31 && (x 32 && x 35)))))) || ((((x 6 && (x 7 && x 12)) && (x 31 && (x 33 && x 34))) || (((x 6 && (x 8 && x 13)) && (x 31 && (x 33 && x 35))) || ((x 7 && (x 8 && x 14)) && (x 31 && (x 34 && x 35))))) || ((((x 9 && (x 10 && x 12)) && (x 32 && (x 33 && x 34))) || ((x 9 && (x 11 && x 13)) && (x 32 && (x 33 && x 35)))) || (((x 10 && (x 11 && x 14)) && (x 32 && (x 34 && x 35))) || ((x 12 && (x 13 && x 14)) && (x 33 && (x 34 && x 35))))))))))
/-- Each K4-free blue graph on nine vertices admits a partition into two
triangle-free induced subgraphs keeping a prescribed independent triple in
one part. The marked triple is labelled 0,1,2. -/
theorem marked_triple_partition (x : Nat → Bool) (hfour : blueFour x = false)
    (ht0 : x 15 = false) (ht1 : x 16 = false) (ht2 : x 17 = false) :
    ∃ s : Nat, s < 512 ∧ (s &&& 7) = 7 ∧ validSplit s x = true := by
  have H := six_partition x (Bool.or_eq_false_iff.mp hfour).1
  simp only [admitsPartition, evaluate,Bool.or_eq_true,or_assoc] at H
  rcases H with h | h | h | h | h | h | h | h | h | h | h | h
  · refine ⟨15,by decide,by decide,?_⟩
    change (!((((x 5 && (x 6 && x 9)) || (x 5 && (x 7 && x 10))) || ((x 5 && (x 8 && x 11)) || ((x 6 && (x 7 && x 12)) || (x 6 && (x 8 && x 13))))) || (((x 7 && (x 8 && x 14)) || (x 9 && (x 10 && x 12))) || ((x 9 && (x 11 && x 13)) || ((x 10 && (x 11 && x 14)) || (x 12 && (x 13 && x 14))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 18 && x 24)) && (!(x 16 && (x 18 && x 30)) && (!(x 17 && (x 24 && x 30)) && (!(x 5 && (x 6 && x 9)) && (!(x 5 && (x 7 && x 10)) && (!(x 5 && (x 8 && x 11)) && (!(x 6 && (x 7 && x 12)) && (!(x 6 && (x 8 && x 13)) && (!(x 7 && (x 8 && x 14)) && (!(x 9 && (x 10 && x 12)) && (!(x 9 && (x 11 && x 13)) && (!(x 10 && (x 11 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨23,by decide,by decide,?_⟩
    change (!((((x 1 && (x 2 && x 9)) || (x 1 && (x 3 && x 10))) || ((x 1 && (x 4 && x 11)) || ((x 2 && (x 3 && x 12)) || (x 2 && (x 4 && x 13))))) || (((x 3 && (x 4 && x 14)) || (x 9 && (x 10 && x 12))) || ((x 9 && (x 11 && x 13)) || ((x 10 && (x 11 && x 14)) || (x 12 && (x 13 && x 14))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 19 && x 25)) && (!(x 16 && (x 19 && x 31)) && (!(x 17 && (x 25 && x 31)) && (!(x 1 && (x 2 && x 9)) && (!(x 1 && (x 3 && x 10)) && (!(x 1 && (x 4 && x 11)) && (!(x 2 && (x 3 && x 12)) && (!(x 2 && (x 4 && x 13)) && (!(x 3 && (x 4 && x 14)) && (!(x 9 && (x 10 && x 12)) && (!(x 9 && (x 11 && x 13)) && (!(x 10 && (x 11 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨39,by decide,by decide,?_⟩
    change (!((((x 0 && (x 2 && x 6)) || (x 0 && (x 3 && x 7))) || ((x 0 && (x 4 && x 8)) || ((x 2 && (x 3 && x 12)) || (x 2 && (x 4 && x 13))))) || (((x 3 && (x 4 && x 14)) || (x 6 && (x 7 && x 12))) || ((x 6 && (x 8 && x 13)) || ((x 7 && (x 8 && x 14)) || (x 12 && (x 13 && x 14))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 20 && x 26)) && (!(x 16 && (x 20 && x 32)) && (!(x 17 && (x 26 && x 32)) && (!(x 0 && (x 2 && x 6)) && (!(x 0 && (x 3 && x 7)) && (!(x 0 && (x 4 && x 8)) && (!(x 2 && (x 3 && x 12)) && (!(x 2 && (x 4 && x 13)) && (!(x 3 && (x 4 && x 14)) && (!(x 6 && (x 7 && x 12)) && (!(x 6 && (x 8 && x 13)) && (!(x 7 && (x 8 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨71,by decide,by decide,?_⟩
    change (!((((x 0 && (x 1 && x 5)) || (x 0 && (x 3 && x 7))) || ((x 0 && (x 4 && x 8)) || ((x 1 && (x 3 && x 10)) || (x 1 && (x 4 && x 11))))) || (((x 3 && (x 4 && x 14)) || (x 5 && (x 7 && x 10))) || ((x 5 && (x 8 && x 11)) || ((x 7 && (x 8 && x 14)) || (x 10 && (x 11 && x 14))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 21 && x 27)) && (!(x 16 && (x 21 && x 33)) && (!(x 17 && (x 27 && x 33)) && (!(x 0 && (x 1 && x 5)) && (!(x 0 && (x 3 && x 7)) && (!(x 0 && (x 4 && x 8)) && (!(x 1 && (x 3 && x 10)) && (!(x 1 && (x 4 && x 11)) && (!(x 3 && (x 4 && x 14)) && (!(x 5 && (x 7 && x 10)) && (!(x 5 && (x 8 && x 11)) && (!(x 7 && (x 8 && x 14)) && (!(x 10 && (x 11 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨135,by decide,by decide,?_⟩
    change (!((((x 0 && (x 1 && x 5)) || (x 0 && (x 2 && x 6))) || ((x 0 && (x 4 && x 8)) || ((x 1 && (x 2 && x 9)) || (x 1 && (x 4 && x 11))))) || (((x 2 && (x 4 && x 13)) || (x 5 && (x 6 && x 9))) || ((x 5 && (x 8 && x 11)) || ((x 6 && (x 8 && x 13)) || (x 9 && (x 11 && x 13))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 22 && x 28)) && (!(x 16 && (x 22 && x 34)) && (!(x 17 && (x 28 && x 34)) && (!(x 0 && (x 1 && x 5)) && (!(x 0 && (x 2 && x 6)) && (!(x 0 && (x 4 && x 8)) && (!(x 1 && (x 2 && x 9)) && (!(x 1 && (x 4 && x 11)) && (!(x 2 && (x 4 && x 13)) && (!(x 5 && (x 6 && x 9)) && (!(x 5 && (x 8 && x 11)) && (!(x 6 && (x 8 && x 13)) && (!(x 9 && (x 11 && x 13)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨263,by decide,by decide,?_⟩
    change (!((((x 0 && (x 1 && x 5)) || (x 0 && (x 2 && x 6))) || ((x 0 && (x 3 && x 7)) || ((x 1 && (x 2 && x 9)) || (x 1 && (x 3 && x 10))))) || (((x 2 && (x 3 && x 12)) || (x 5 && (x 6 && x 9))) || ((x 5 && (x 7 && x 10)) || ((x 6 && (x 7 && x 12)) || (x 9 && (x 10 && x 12))))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩,⟨⟨hp5,hp6⟩,⟨hp7,⟨hp8,hp9⟩⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 23 && x 29)) && (!(x 16 && (x 23 && x 35)) && (!(x 17 && (x 29 && x 35)) && (!(x 0 && (x 1 && x 5)) && (!(x 0 && (x 2 && x 6)) && (!(x 0 && (x 3 && x 7)) && (!(x 1 && (x 2 && x 9)) && (!(x 1 && (x 3 && x 10)) && (!(x 2 && (x 3 && x 12)) && (!(x 5 && (x 6 && x 9)) && (!(x 5 && (x 7 && x 10)) && (!(x 6 && (x 7 && x 12)) && (!(x 9 && (x 10 && x 12)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,hp5,hp6,hp7,hp8,hp9,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨31,by decide,by decide,?_⟩
    change (!((x 0 || (x 9 && (x 10 && x 12))) || ((x 9 && (x 11 && x 13)) || ((x 10 && (x 11 && x 14)) || (x 12 && (x 13 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 18 && x 24)) && (!(x 15 && (x 19 && x 25)) && (!(x 16 && (x 18 && x 30)) && (!(x 16 && (x 19 && x 31)) && (!(x 0 && (x 18 && x 19)) && (!(x 17 && (x 24 && x 30)) && (!(x 17 && (x 25 && x 31)) && (!(x 0 && (x 24 && x 25)) && (!(x 0 && (x 30 && x 31)) && (!(x 9 && (x 10 && x 12)) && (!(x 9 && (x 11 && x 13)) && (!(x 10 && (x 11 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨47,by decide,by decide,?_⟩
    change (!((x 1 || (x 6 && (x 7 && x 12))) || ((x 6 && (x 8 && x 13)) || ((x 7 && (x 8 && x 14)) || (x 12 && (x 13 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 18 && x 24)) && (!(x 15 && (x 20 && x 26)) && (!(x 16 && (x 18 && x 30)) && (!(x 16 && (x 20 && x 32)) && (!(x 1 && (x 18 && x 20)) && (!(x 17 && (x 24 && x 30)) && (!(x 17 && (x 26 && x 32)) && (!(x 1 && (x 24 && x 26)) && (!(x 1 && (x 30 && x 32)) && (!(x 6 && (x 7 && x 12)) && (!(x 6 && (x 8 && x 13)) && (!(x 7 && (x 8 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨55,by decide,by decide,?_⟩
    change (!((x 5 || (x 2 && (x 3 && x 12))) || ((x 2 && (x 4 && x 13)) || ((x 3 && (x 4 && x 14)) || (x 12 && (x 13 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 19 && x 25)) && (!(x 15 && (x 20 && x 26)) && (!(x 16 && (x 19 && x 31)) && (!(x 16 && (x 20 && x 32)) && (!(x 5 && (x 19 && x 20)) && (!(x 17 && (x 25 && x 31)) && (!(x 17 && (x 26 && x 32)) && (!(x 5 && (x 25 && x 26)) && (!(x 5 && (x 31 && x 32)) && (!(x 2 && (x 3 && x 12)) && (!(x 2 && (x 4 && x 13)) && (!(x 3 && (x 4 && x 14)) && (!(x 12 && (x 13 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨79,by decide,by decide,?_⟩
    change (!((x 2 || (x 5 && (x 7 && x 10))) || ((x 5 && (x 8 && x 11)) || ((x 7 && (x 8 && x 14)) || (x 10 && (x 11 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 18 && x 24)) && (!(x 15 && (x 21 && x 27)) && (!(x 16 && (x 18 && x 30)) && (!(x 16 && (x 21 && x 33)) && (!(x 2 && (x 18 && x 21)) && (!(x 17 && (x 24 && x 30)) && (!(x 17 && (x 27 && x 33)) && (!(x 2 && (x 24 && x 27)) && (!(x 2 && (x 30 && x 33)) && (!(x 5 && (x 7 && x 10)) && (!(x 5 && (x 8 && x 11)) && (!(x 7 && (x 8 && x 14)) && (!(x 10 && (x 11 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨87,by decide,by decide,?_⟩
    change (!((x 6 || (x 1 && (x 3 && x 10))) || ((x 1 && (x 4 && x 11)) || ((x 3 && (x 4 && x 14)) || (x 10 && (x 11 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 19 && x 25)) && (!(x 15 && (x 21 && x 27)) && (!(x 16 && (x 19 && x 31)) && (!(x 16 && (x 21 && x 33)) && (!(x 6 && (x 19 && x 21)) && (!(x 17 && (x 25 && x 31)) && (!(x 17 && (x 27 && x 33)) && (!(x 6 && (x 25 && x 27)) && (!(x 6 && (x 31 && x 33)) && (!(x 1 && (x 3 && x 10)) && (!(x 1 && (x 4 && x 11)) && (!(x 3 && (x 4 && x 14)) && (!(x 10 && (x 11 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]
  · refine ⟨103,by decide,by decide,?_⟩
    change (!((x 9 || (x 0 && (x 3 && x 7))) || ((x 0 && (x 4 && x 8)) || ((x 3 && (x 4 && x 14)) || (x 7 && (x 8 && x 14)))))) = true at h
    have hn := neg_true h
    simp only [Bool.or_eq_false_iff] at hn
    obtain ⟨⟨hp0,hp1⟩,⟨hp2,⟨hp3,hp4⟩⟩⟩ := hn
    change (!(x 15 && (x 16 && x 17)) && (!(x 15 && (x 20 && x 26)) && (!(x 15 && (x 21 && x 27)) && (!(x 16 && (x 20 && x 32)) && (!(x 16 && (x 21 && x 33)) && (!(x 9 && (x 20 && x 21)) && (!(x 17 && (x 26 && x 32)) && (!(x 17 && (x 27 && x 33)) && (!(x 9 && (x 26 && x 27)) && (!(x 9 && (x 32 && x 33)) && (!(x 0 && (x 3 && x 7)) && (!(x 0 && (x 4 && x 8)) && (!(x 3 && (x 4 && x 14)) && (!(x 7 && (x 8 && x 14)) && true)))))))))))))) = true
    simp only [hp0,hp1,hp2,hp3,hp4,ht0,ht1,ht2,Bool.false_and,Bool.and_false,Bool.not_false,Bool.true_and]

#print axioms marked_triple_partition
end Erdos778.FixedCore
