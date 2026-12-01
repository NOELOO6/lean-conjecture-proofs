import WheelPattern
namespace FiroozCount.Wheel30

def wheelPrimes (ps : List ℕ) := ps.filter (fun p=>5<p)

theorem large_coprime {p : ℕ} (hp : p.Prime) (big : 5<p) : p.Coprime 30 := by
  by_contra h
  rcases excluded_prime hp h with rfl|rfl|rfl <;> omega

theorem mark_wheel {base width i : ℕ} (ix : i<width) (ps : List ℕ)
    (good : ∀ p∈ps,0<p ∧ p.Coprime 30) :
    (mark base (ps.map (wheelRow width))).testBit i ↔ ∃ p∈ps,p∣value (base+i) := by
  induction ps with
  | nil => simp [mark]
  | cons p ps ih =>
    obtain ⟨pos,cop⟩:=good p List.mem_cons_self
    have step : 0<8*p:=by omega
    let j:=base%(8*p)+i
    have lt : j<8*p*2^((width/(8*p)+2).log2+1) := by
      have a:=row_fits (width:=width) step
      have b:=Nat.mod_lt base step
      dsimp [j];omega
    have mask : (copies (8*p) (firstMask p) ((width/(8*p)+2).log2+1)).testBit j ↔ p∣value (base+i) := by
      rw [copies_spec step (fun t h=>(firstMask_spec pos cop t).mp h |>.1),firstMask_spec pos cop,
        and_iff_right lt,and_iff_right (Nat.mod_lt _ step)]
      dsimp [j];rw [Nat.mod_add_mod,divisor_period pos]
    simp only [List.map_cons,wheelRow,mark,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      ih (fun q h=>good q (List.mem_cons_of_mem _ h)),List.exists_mem_cons_iff]
    exact or_congr_left mask

def smallMask (ps : List ℕ) := flags ((wheelPrimes ps).map slot)
def wheelBits (width base : ℕ) (rows : List (ℕ×ℕ)) (small : ℕ) :=
  let bad:=mark base rows ||| (1 >>> base)
  ((2^width-1) ^^^ (bad%2^width)) ||| ((small>>>base)%2^width)

theorem mem_wheel {y p : ℕ} (seven : 7≤y) :
    p∈wheelPrimes (listPrimes y) ↔ p.Prime ∧ p≤y ∧ 5<p := by
  simp only [wheelPrimes,List.mem_filter,mem_listPrimes seven,decide_eq_true_eq,and_assoc]

theorem small_spec {y : ℕ} (seven : 7≤y) (j : ℕ) :
    (smallMask (listPrimes y)).testBit j ↔ (value j).Prime ∧ value j≤y := by
  unfold smallMask;rw [flags_spec,List.mem_map]
  constructor
  · rintro ⟨p,h,rfl⟩
    obtain ⟨hp,lo,hi⟩:=(mem_wheel seven).mp h
    rw [value_slot p (large_coprime hp hi)]
    exact ⟨hp,lo⟩
  · rintro ⟨hp,lo⟩
    have cop:=value_coprime j
    have big : 5<value j := by
      by_contra! h
      have tab : ∀ k : Fin 6,k.val.Prime → ¬k.val.Coprime 30 := by decide +kernel
      exact tab ⟨value j,by omega⟩ hp cop
    exact ⟨value j,(mem_wheel seven).mpr ⟨hp,lo,big⟩,slot_value j⟩

theorem wheel_bits_spec {width base y i : ℕ} (seven : 7≤y) (ix : i<width)
    (cap : value (base+i)<(y+1)^2) :
    (wheelBits width base ((wheelPrimes (listPrimes y)).map (wheelRow width)) (smallMask (listPrimes y))).testBit i ↔
      (value (base+i)).Prime := by
  let j:=base+i
  have two (h : j≠0) : 2≤value j := by
    have cop:=value_coprime j
    have nz : value j≠0:=by rintro eq;rw [eq] at cop;exact (by decide : ¬(0:ℕ).Coprime 30) cop
    have one : value j≠1:=by intro he;have v:=slot_value j;rw [he] at v;exact h (v.symm.trans (by rfl))
    omega
  have mask:=mark_wheel (base:=base) ix (wheelPrimes (listPrimes y)) (fun p h=>
    let v:=(mem_wheel seven).mp h
    ⟨v.1.pos,large_coprime v.1 v.2.2⟩)
  have cond : ¬((mark base ((wheelPrimes (listPrimes y)).map (wheelRow width))).testBit i=true ∨ j=0) ∨
      (smallMask (listPrimes y)).testBit j=true ↔ (value j).Prime := by
    rw [small_spec seven,mask]
    constructor
    · rintro (good|⟨prime,_⟩)
      · by_contra hn
        have two' := two (fun eq=>good (Or.inr eq))
        let q:=(value j).minFac
        have prime : q.Prime:=Nat.minFac_prime (by omega)
        have fac : q∣value j:=Nat.minFac_dvd _
        have small : q≤y:=by
          have sq:=Nat.minFac_sq_le_self (by omega : 0<value j) hn
          by_contra! h
          exact cap.not_ge ((Nat.pow_le_pow_left h 2).trans sq)
        have cop:= (value_coprime j).coprime_dvd_left fac
        have big : 5<q := by
          by_contra! h
          have tab : ∀ k : Fin 6,k.val.Prime → ¬k.val.Coprime 30 := by decide +kernel
          exact tab ⟨q,by omega⟩ prime cop
        exact good (Or.inl ⟨q,(mem_wheel seven).mpr ⟨prime,small,big⟩,fac⟩)
      · exact prime
    · intro prime
      by_cases small : value j≤y
      · exact Or.inr ⟨prime,small⟩
      left;rintro (⟨p,hp,d⟩|eq)
      · have a:=(mem_wheel seven).mp hp
        exact small ((Nat.prime_dvd_prime_iff_eq a.1 prime).mp d ▸ a.2.1)
      · rw [eq] at prime;exact (by decide : ¬(value 0).Prime) prime
  have one (k : ℕ) : (1:ℕ).testBit k ↔ k=0 := by cases k <;> simp [Nat.testBit_succ]
  have off (k : ℕ) : (1:ℕ).testBit k=false ↔ ¬k=0 := by rw [←one];cases (1:ℕ).testBit k <;> decide
  simpa only [wheelBits,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,
    Nat.testBit_two_pow_sub_one,ix,decide_true,Bool.true_and,Bool.true_xor,Bool.or_eq_true,
    Bool.not_eq_true',Bool.or_eq_false_iff,Bool.not_eq_true,not_or,Bool.not_eq_true',one,off,j] using cond

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.wheel_bits_spec
