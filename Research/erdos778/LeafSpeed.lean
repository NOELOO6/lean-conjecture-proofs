import FastLeaf

namespace Erdos778
open OMA.S_erdos_778

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

def incidenceWord : Nat := 0xe641904019040100032080200040000354852080520802000a4100400080000cc912410124100400248200800100002cc23082030820080061040100020000aa84a1040a1040100142080200040002660982081820802003041004000800070681a0101a010040034020080010001a15054020540200800a80401000200058320c8040c804010019008020004000e0380e0080e00802001c0100400080007680069000690004000d200080010001b500152001520008002a400100020005b200324003240010006480020004000e38003880038800200071000400080007e0001e0001e00040003c000800100000769a400000691000000d220000200001b554800001522000002a440000400005b2c9000003244000006488000080000e38e20000038880000071100001000007e078000001e10000003c2000020000007fe00000007c0000000f80000400000000769a46910000000001a4420000000001b5549522000000000548840000000005b2c93244000000000c9108000000000e38e23888000000000e22100000000007e0781e100000000007842000000000007fe007c00000000001f0400000000000007fff0000000000003f000000000000000003b4d2348869108000000000000000000daaa4a91152210000000000000000002d96499223244200000000000000000071c711c44388840000000000000000003f03c0f081e10800000000000000000003ff003e007c100000000000000000000003fff8000fc00000000000000000000000001fffff
def fastIncidence (i : Nat) := (incidenceWord >>> (126*i)) &&& (2^126-1)

theorem fastIncidence_ok : ∀ i : Fin 36, fastIncidence i.val = incidence i.val := by decide +kernel

def fastPart (r b m i : Nat) :=
  if b.testBit i then fastIncidence i else if r.testBit i then 0
  else fastIncidence i &&& fastIncidence (partner m i)

theorem unionThrough_congr (f g : Nat → Nat) (n : Nat) (h : ∀ i < n, f i = g i) :
    unionThrough f n = unionThrough g n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [unionThrough,ih (fun i hi => h i (by omega)),h k (Nat.lt_succ_self k)]

theorem fast_cover (r b m : Nat) :
    unionThrough (fastPart r b m) 36 = unionThrough (contribution r b m) 36 := by
  apply unionThrough_congr
  intro i hi
  simp only [fastPart,contribution,fastIncidence_ok ⟨i,hi⟩,
    fastIncidence_ok (partners m ⟨i,hi⟩)]
  change (if _ then _ else if _ then _ else _ &&& fastIncidence (partner m i)) = _
  rw [fastIncidence_ok (⟨partner m i,Nat.mod_lt _ (by decide)⟩ : EI)]

def countBits (r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => countBits r k + (r.testBit k).toNat

theorem countBits_range (r n : Nat) :
    countBits r n = ((Finset.range n).filter fun i => r.testBit i).card := by
  induction n with
  | zero => simp [countBits]
  | succ n ih =>
    rw [countBits,ih,Finset.range_add_one,Finset.filter_insert]
    cases h : r.testBit n <;> simp [h]

theorem countBits_card (r : Nat) : countBits r 36 = (numberedSet r).card := by
  rw [countBits_range]
  have h : ((numberedSet r).image Fin.val) =
      (Finset.range 36).filter (fun i => r.testBit i) := by
    ext x
    simp only [numberedSet,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and,
      Finset.mem_range]
    constructor
    · rintro ⟨i,hr,rfl⟩
      exact ⟨i.isLt,hr⟩
    · rintro ⟨hx,h⟩
      exact ⟨⟨x,hx⟩,h,rfl⟩
  rw [← h,Finset.card_image_of_injective _ Fin.val_injective]

def fastLeafOK (r b m d : Nat) : Bool :=
  (r &&& b == 0) && (d ≤ 18) && (countBits r 36 == countBits b 36) &&
  allThrough (partnerOK r b m) 36 && (unionThrough (fastPart r b m) 36 == 2^126-1)

theorem fastChecked (r b m d : Nat) (good : fastLeafOK r b m d = true) :
    ¬ ForcesFour (36 - 2*d) (decode r) (decode b) := by
  simp only [fastLeafOK,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at good
  apply checked_leaf r b m d _ good.1.1.1.1 _ good.1.1.1.2
  · exact Bool.and_eq_true_iff.mpr ⟨good.1.2,beq_iff_eq.mpr ((fast_cover _ _ _).symm.trans good.2)⟩
  · simpa only [countBits_card] using good.1.1.2

#print axioms fastChecked
end Erdos778
