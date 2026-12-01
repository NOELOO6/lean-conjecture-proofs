import WheelIndex
namespace FiroozCount.Wheel30

def marks (xs : List ℕ) := FiroozCount.flags xs

theorem small_classes (q : ℕ) (h : q<30) (cop : q.Coprime 30) :
    q∈[1,7,11,13,17,19,23,29] := by
  have t : ∀ i : Fin 30,i.val.Coprime 30 → i.val∈[1,7,11,13,17,19,23,29] := by decide +kernel
  exact t ⟨q,h⟩ cop

theorem classe_ok {k : ℕ} (h : k∈[1,7,11,13,17,19,23,29]) : k<30 ∧ k.Coprime 30 := by
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

def firstMask (p : ℕ) := marks ([1,7,11,13,17,19,23,29].map (fun k=>slot (p*k)))

theorem slot_lt_blocks {n k : ℕ} (h : n<30*k) : slot n<8*k := by
  have t : before (n%30)<8 := (table ⟨n%30,Nat.mod_lt _ (by decide)⟩).1
  unfold slot;omega

theorem val_lt_blocks {i k : ℕ} (h : i<8*k) : value i<30*k := by
  have t : residue (i%8)<30 := (digits ⟨i%8,Nat.mod_lt _ (by decide)⟩).1
  unfold value;omega

theorem firstMask_spec {p : ℕ} (pos : 0<p) (cop : p.Coprime 30) (i : ℕ) :
    (firstMask p).testBit i ↔ i<8*p ∧ p∣value i := by
  rw [firstMask,marks,flags_spec,List.mem_map]
  constructor
  · rintro ⟨k,inside,h⟩
    obtain ⟨low,good⟩:=classe_ok inside
    have bound : p*k<30*p:=by simpa only [Nat.mul_comm 30 p] using Nat.mul_lt_mul_of_pos_left low pos
    rw [←h,value_slot _ (cop.mul_left good)]
    exact ⟨slot_lt_blocks bound,dvd_mul_right _ _⟩
  · rintro ⟨bound,k,h⟩
    have good:=value_coprime i
    have val := val_lt_blocks bound
    rw [h] at good val
    have small : k<30 := Nat.lt_of_mul_lt_mul_left (by simpa [Nat.mul_comm 30 p] using val : p*k<p*30)
    exact ⟨k,small_classes _ small (good.coprime_dvd_left (dvd_mul_left _ _)),h ▸ slot_value i⟩

def copies (step mask : ℕ) : ℕ→ℕ
  | 0 => mask
  | k+1 => let a:=copies step mask k; a ||| (a <<< (step*2^k))

theorem copies_spec {step mask : ℕ} (pos : 0<step) (tight : ∀ i,mask.testBit i=true → i<step)
    (h j : ℕ) : (copies step mask h).testBit j ↔ j<step*2^h ∧ mask.testBit (j%step) := by
  induction h generalizing j with
  | zero =>
    simp only [copies,pow_zero,Nat.mul_one]
    by_cases inb : j<step
    · simp [inb,Nat.mod_eq_of_lt inb]
    · have off : mask.testBit j=false:=Bool.eq_false_iff.mpr (fun on=>inb (tight _ on))
      simp [inb,off]
  | succ h ih =>
    let size:=step*2^h
    have dbl : step*2^(h+1)=size+size:=by simp [size,pow_succ];ring
    have mpos : 0<size:=Nat.mul_pos pos (by positivity)
    rw [copies,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq,ih,ih,dbl]
    change (j<size ∧ mask.testBit (j%step)) ∨
      size≤j ∧ j-size<size ∧ mask.testBit ((j-size)%step) ↔ _
    by_cases low : j<size
    · simp [low,show ¬size≤j by omega,show j<size+size by omega]
    · have le : size≤j:=by omega
      have rem : j%step=(j-size)%step := by
        conv_lhs => rw [show j=j-size+step*2^h by dsimp [size] at *;omega,Nat.add_mul_mod_self_left]
      simp only [low,false_and,false_or,le,true_and,←rem]
      constructor <;> rintro ⟨a,b⟩ <;> exact ⟨by omega,b⟩

theorem divisor_period {p : ℕ} (pos : 0<p) (i : ℕ) :
    p∣value (i%(8*p)) ↔ p∣value i := by
  have split : i=i%(8*p)+8*(p*(i/(8*p))) := by
    rw [←Nat.mul_assoc];exact (Nat.mod_add_div i (8*p)).symm
  have eq : value i=value (i%(8*p))+p*(30*(i/(8*p))) := by
    conv_lhs => rw [split,shift_value]
    ring
  rw [eq,Nat.dvd_add_iff_left (dvd_mul_right _ _)]

def wheelRow (width p : ℕ) :=
  let step:=8*p
  (step,copies step (firstMask p) ((width/step+2).log2+1))

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.firstMask_spec
