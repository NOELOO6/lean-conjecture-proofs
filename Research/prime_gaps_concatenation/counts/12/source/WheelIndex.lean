import PackedRange
namespace FiroozCount.Wheel30

def residue : ℕ→ℕ
  | 0 => 1 | 1 => 7 | 2 => 11 | 3 => 13 | 4 => 17 | 5 => 19 | 6 => 23 | _ => 29

def before (r : ℕ) := if r≤1 then 0 else if r≤7 then 1 else if r≤11 then 2 else
  if r≤13 then 3 else if r≤17 then 4 else if r≤19 then 5 else if r≤23 then 6 else
  if r≤29 then 7 else 8

def value (i : ℕ) := 30*(i/8)+residue (i%8)
def slot (n : ℕ) := 8*(n/30)+before (n%30)

theorem table (r : Fin 30) :
    (before r.val<8) ∧ (r.val.Coprime 30 ↔ residue (before r.val)=r.val) ∧
    (before (r.val+1)=before r.val+if r.val.Coprime 30 then 1 else 0) := by
  revert r;decide +kernel

theorem digits (j : Fin 8) : residue j.val<30 ∧ (residue j.val).Coprime 30 ∧ before (residue j.val)=j.val := by
  revert j;decide +kernel

theorem coprime_mod (n : ℕ) : (n%30).Coprime 30 ↔ n.Coprime 30 := by
  change Nat.gcd (n%30) 30=1 ↔ Nat.gcd n 30=1
  rw [←Nat.gcd_rec,Nat.gcd_comm]

theorem value_coprime (i : ℕ) : (value i).Coprime 30 := by
  have t:=digits ⟨i%8,Nat.mod_lt _ (by decide)⟩
  have cap : residue (i%8)<30 := t.1
  apply (coprime_mod _).mp
  have v : value i%30=residue (i%8) := by unfold value;omega
  rw [v];exact t.2.1

theorem slot_value (i : ℕ) : slot (value i)=i := by
  have t:=digits ⟨i%8,Nat.mod_lt _ (by decide)⟩
  have cap : residue (i%8)<30:=t.1
  have div : value i/30=i/8 := by unfold value;omega
  have rem : value i%30=residue (i%8) := by unfold value;omega
  rw [slot,div,rem];change 8*(i/8)+before (residue (i%8))=i
  rw [show before (residue (i%8))=i%8 from t.2.2];omega

theorem value_slot (n : ℕ) (cop : n.Coprime 30) : value (slot n)=n := by
  have t:=table ⟨n%30,Nat.mod_lt _ (by decide)⟩
  have cap : before (n%30)<8:=t.1
  have div : slot n/8=n/30 := by unfold slot;omega
  have rem : slot n%8=before (n%30) := by unfold slot;omega
  rw [value,div,rem];rw [show residue (before (n%30))=n%30 from t.2.1.mp ((coprime_mod n).mpr cop)];omega

theorem slot_succ (n : ℕ) : slot (n+1)=slot n+if n.Coprime 30 then 1 else 0 := by
  have t:=table ⟨n%30,Nat.mod_lt _ (by decide)⟩
  by_cases last : n%30=29
  · have eq : (n+1)%30=0 := by omega
    have div : (n+1)/30=n/30+1 := by omega
    have cop : n.Coprime 30 := (coprime_mod n).mp (by rw [last];decide)
    rw [slot,slot,eq,div,last,if_pos cop];simp [before];omega
  · have rem : (n+1)%30=n%30+1 := by omega
    have div : (n+1)/30=n/30 := by omega
    rw [slot,slot,div,rem]; have h : before (n%30+1)=before (n%30)+if (n%30).Coprime 30 then 1 else 0 := t.2.2
    simp only [h,coprime_mod,Nat.add_assoc]

theorem excluded_prime {n : ℕ} (hp : n.Prime) (bad : ¬n.Coprime 30) : n=2 ∨ n=3 ∨ n=5 := by
  have d : n∣30 := not_not.mp (fun h => bad (hp.coprime_iff_not_dvd.mpr h))
  have small := Nat.le_of_dvd (by decide : 0<30) d
  have tab : ∀ i : Fin 31,i.val.Prime → i.val∣30 → i.val=2 ∨ i.val=3 ∨ i.val=5 := by decide +kernel
  exact tab ⟨n,by omega⟩ hp d

def smallCount (n : ℕ) := (if 2<n then 1 else 0)+(if 3<n then 1 else 0)+(if 5<n then 1 else 0)

theorem split_count (n : ℕ) : Nat.count Nat.Prime n=smallCount n+Nat.count (fun i=>(value i).Prime) (slot n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.count_succ Nat.Prime,ih,slot_succ]
    by_cases cop : n.Coprime 30
    · have no : n≠2 ∧ n≠3 ∧ n≠5 := by
        constructor
        · rintro rfl;exact (by decide : ¬(2:ℕ).Coprime 30) cop
        constructor
        · rintro rfl;exact (by decide : ¬(3:ℕ).Coprime 30) cop
        · rintro rfl;exact (by decide : ¬(5:ℕ).Coprime 30) cop
      rw [if_pos cop,Nat.count_succ,value_slot n cop]
      unfold smallCount;split_ifs <;> omega
    · simp only [if_neg cop,Nat.add_zero]
      by_cases prime : n.Prime
      · rcases excluded_prime prime cop with rfl|rfl|rfl <;> simp [smallCount,prime] <;> omega
      · have no : n≠2 ∧ n≠3 ∧ n≠5 := by
          constructor
          · rintro rfl;exact prime (by decide)
          constructor <;> rintro rfl <;> exact prime (by decide)
        simp only [if_neg prime,Nat.add_zero];unfold smallCount;split_ifs <;> omega

theorem shift_value (i k : ℕ) : value (i+8*k)=value i+30*k := by
  unfold value
  rw [Nat.add_mul_div_left _ _ (by decide),Nat.add_mul_mod_self_left]
  ring

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.split_count
