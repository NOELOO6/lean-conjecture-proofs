import Interface

namespace Erdos778
open OMA.S_erdos_778

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

-- Incidence columns of the 126 cliques, checked once against their masks.
def incidence (i : Nat) : Nat := #[
  2097151,
  68717379647,
  70300089714625,
  4434262684104770,
  32025551489435780,
  51326466722140424,
  61548782161306128,
  66767350247605280,
  2361111183840784678975,
  2415492689773238702573505,
  152360105679767530595448898,
  1100389570259969913160697988,
  1763563967898306215467061512,
  2114800051883916718230544912,
  2294108685973191410344150048,
  2532825320380121827858848940033,
  159761113829970125699564829671426,
  1153841820656827955679363929735172,
  1849229878925271150243319212146696,
  2217526944133618154282926961852432,
  2405545277300660445148880320856096,
  163557388182083666680799028515438656,
  1181247815091388977837035130435141760,
  1892593200240685451996421730974302464,
  2269035400876248947949675706253836800,
  2461150790686757690438101570569634816,
  18627382729594904716099718987198236672,
  29307983005542057135812642168025124864,
  34669072617092542784057814301687160832,
  37353515455894761517228487359378505728,
  51012209839887866572389187944861171712,
  56664352064183907263657392245655535616,
  59494321261352434801596327701956919296,
  67979031406164007825673356329655468032,
  70824592943414564132831625009573658624,
  76515716017915676747148162369410039808][i]!

theorem incidence_ok : ∀ (i : EI) (c : CI),
    (incidence i.val).testBit c.val = (fourMask c).testBit i.val := by decide +kernel

def partner (m i : Nat) : Nat := ((m >>> (6*i)) &&& 63) % 36

def partners (m : Nat) (i : EI) : EI := ⟨partner m i.val, Nat.mod_lt _ (by decide)⟩

def contribution (r b m i : Nat) :=
  if b.testBit i then incidence i else if r.testBit i then 0
  else incidence i &&& incidence (partner m i)

def unionThrough (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => unionThrough f n ||| f n

theorem member_unionThrough (f : Nat → Nat) (n k : Nat) :
    (unionThrough f n).testBit k = true → ∃ i < n, (f i).testBit k = true := by
  induction n with
  | zero => simp [unionThrough]
  | succ n ih =>
    simp only [unionThrough,Nat.testBit_or,Bool.or_eq_true]
    rintro (h | h)
    · obtain ⟨i,hi,hit⟩ := ih h
      exact ⟨i,by omega,hit⟩
    · exact ⟨n,by omega,h⟩

def allThrough (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => allThrough f n && f n

theorem allThrough_ok (f : Nat → Bool) (n : Nat) (h : allThrough f n = true) :
    ∀ i < n, f i = true := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨hs,hf⟩ := Bool.and_eq_true_iff.mp h
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact ih hs _ hi
    · exact hf

def partnerOK (r b m i : Nat) : Bool :=
  let j := partner m i
  (partner m j == i) && (r.testBit i || b.testBit i ||
    (!r.testBit j && !b.testBit j && !(j == i)))

def pairCheck (r b m : Nat) : Bool :=
  allThrough (partnerOK r b m) 36 &&
    (unionThrough (contribution r b m) 36 == 2^126-1)

theorem pairCheck_sound {r b m : Nat} (h : pairCheck r b m = true) :
    PairInvariant (decode r) (decode b) (liftMate (partners m)) := by
  obtain ⟨hg,hc⟩ := Bool.and_eq_true_iff.mp h
  have hp (i : EI) := allThrough_ok _ _ hg i.val i.isLt
  have hv (i : EI) : (partner m (partner m i.val) = i.val) ∧
      (r.testBit i.val = true ∨ b.testBit i.val = true ∨
      (r.testBit (partner m i.val) = false ∧ b.testBit (partner m i.val) = false ∧
        partner m i.val ≠ i.val)) := by
    simpa [partnerOK,or_assoc,and_assoc] using hp i
  apply numbered_leaf r b (partners m)
  · intro i
    exact Fin.ext (hv i).1
  · intro i hr hb
    obtain ⟨hr',hb',hne⟩ := (hv i).2.resolve_left (by simp [hr]) |>.resolve_left (by simp [hb])
    exact ⟨hr',hb', fun h => hne (congrArg Fin.val h)⟩
  · intro c
    have hc' : unionThrough (contribution r b m) 36 = 2^126-1 := beq_iff_eq.mp hc
    have hit : (unionThrough (contribution r b m) 36).testBit c.val = true := by
      rw [hc',Nat.testBit_two_pow_sub_one]; simpa using c.isLt
    obtain ⟨i,hi,hit⟩ := member_unionThrough _ _ _ hit
    let x : EI := ⟨i,hi⟩
    cases hb : b.testBit i with
    | true =>
      left
      exact ⟨x,(incidence_ok x c) ▸ (by simpa only [contribution,hb,if_true] using hit : (incidence i).testBit c.val = true),hb⟩
    | false =>
      cases hr : r.testBit i with
      | true => simp [contribution,hb,hr] at hit
      | false =>
        right
        have hbits : (incidence i).testBit c.val = true ∧
            (incidence (partner m i)).testBit c.val = true := by
          simpa [contribution,hb,hr] using hit
        exact ⟨x,(incidence_ok x c) ▸ hbits.1,(incidence_ok (partners m x) c) ▸ hbits.2,hr,hb⟩

def numberedSet (r : Nat) := (Finset.univ : Finset EI).filter fun i => r.testBit i.val

theorem decode_image (r : Nat) : decode r = (numberedSet r).image numberedEdge := by
  ext e
  constructor
  · intro he
    obtain ⟨i,rfl⟩ := all_edges_numbered e (Finset.mem_filter.mp he).1
    exact Finset.mem_image.mpr ⟨i,by simpa [numberedSet] using (edge_mem_decode r i).mp he,rfl⟩
  · intro h
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp h
    exact (edge_mem_decode r i).mpr (by simpa [numberedSet] using hi)

theorem decode_card (r : Nat) : (decode r).card = (numberedSet r).card := by
  rw [decode_image, Finset.card_image_of_injective _ edge_inj]

theorem decode_disjoint {r b : Nat} (h : r &&& b = 0) : Disjoint (decode r) (decode b) := by
  rw [Finset.disjoint_left]
  intro e hr hb
  obtain ⟨i,rfl⟩ := all_edges_numbered e (Finset.mem_filter.mp hr).1
  have hit := congrArg (fun z : Nat => z.testBit i.val) h
  simpa [(edge_mem_decode r i).mp hr,(edge_mem_decode b i).mp hb] using hit

theorem checked_leaf (r b m d : Nat) (good : pairCheck r b m = true)
    (disj : r &&& b = 0) (cnt : (numberedSet r).card = (numberedSet b).card) (hd : d ≤ 18) :
    ¬ ForcesFour (36 - 2*d) (decode r) (decode b) := by
  rw [show 36-2*d = 2*(18-d) by omega]
  exact pairing_blocks _ _ _ _ (pairCheck_sound good) (decode_disjoint disj)
    (by simpa only [decode_card] using cnt)

#print axioms checked_leaf
end Erdos778
