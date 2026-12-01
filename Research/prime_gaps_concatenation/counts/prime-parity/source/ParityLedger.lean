import ParityGroups
namespace FiroozCount.PrimeParity
open Finset

def groupTerm (x base off l b : ℕ) :=
  if (l-rejected b off l)%2=0 then 0 else halfParity (x/(base+off)^2)

private theorem term_ok {x base off l b : ℕ} (pos : 0<base+off) (width : l ≤ 32768)
    (room : 1+x+32768 ≤ 2^62)
    (mask : ∀ i < l, Squarefree (base+off+i) ↔ b.testBit (off+i)=false)
    (ends : x/(base+off)^2=x/(base+off+(l-1))^2) :
    groupTerm x base off l b=linearSum (contribution x) (base+off) l % 2 := by
  rw [group_value pos width mask ends,groupTerm,Nat.mul_mod]
  split
  · rename_i h;rw [h,Nat.zero_mul]
  · rename_i h
    have one : (l-rejected b off l)%2=1 := by omega
    rw [one,Nat.one_mul,Nat.mod_mod,half_value]
    have := (Nat.sqrt_le_self (x/(base+off)^2)).trans (Nat.div_le_self x _)
    omega

/-- The lengths partition the interval. Each quotient equality and each parity is checked. -/
def evalGroups (x base stop b : ℕ) (off : ℕ) : List ℕ→Option ℕ
  | [] => if off=stop then some 0 else none
  | l::ls =>
    if 0<l ∧ off+l ≤ stop ∧ x/(base+off)^2=x/(base+off+(l-1))^2 then
      (evalGroups x base stop b (off+l) ls).map (fun v=>(groupTerm x base off l b+v)%2)
    else none

theorem eval_groups_ok {x base stop b : ℕ} (pos : 0<base) (width : stop ≤ 32768)
    (room : 1+x+32768 ≤ 2^62)
    (mask : ∀ j < stop, Squarefree (base+j) ↔ b.testBit j=false)
    (ls : List ℕ) {off v : ℕ} (ok : evalGroups x base stop b off ls=some v) :
    v=linearSum (contribution x) (base+off) (stop-off)%2 := by
  induction ls generalizing off v with
  | nil =>
    rw [evalGroups] at ok
    split at ok
    · rename_i eq;cases ok;rw [eq,Nat.sub_self];rfl
    · contradiction
  | cons l ls ih =>
    rw [evalGroups] at ok
    split at ok
    · rename_i h
      obtain ⟨len,within,ends⟩:=h
      cases tail : evalGroups x base stop b (off+l) ls with
      | none => rw [tail] at ok;contradiction
      | some z =>
        rw [tail] at ok
        have vEq : (groupTerm x base off l b+z)%2=v := Option.some.inj ok
        have suffix := ih tail
        have firstPart := term_ok (by omega : 0<base+off) (by omega : l ≤ 32768) room
          (fun i hi=>by simpa only [Nat.add_assoc] using mask (off+i) (by omega)) ends
        rw [←vEq,firstPart,suffix,←Nat.add_mod,←Nat.add_assoc,←linear_add]
        congr 3 <;> omega
    · contradiction

theorem window_certificate {x base stop w limit b off v : ℕ} (ls : List ℕ) (pos : 0<base)
    (cut : stop ≤ w) (width : w ≤ 32768) (room : 1+x+32768 ≤ 2^62) (two : 2 ≤ limit)
    (bound : base+w ≤ (limit+1)^2) (bits : squareRows base w (limit-1)=b)
    (ok : evalGroups x base stop b off ls=some v) :
    linearSum (contribution x) (base+off) (stop-off)%2=v :=
  (eval_groups_ok pos (cut.trans width) room (fun j hj=>bits ▸ squarefree_window two (hj.trans_le cut) pos bound) ls ok).symm

theorem all_groups (x : ℕ) : paritySum x=linearSum (contribution x) 1 x.sqrt := by
  rw [linear_fin,paritySum]
  symm
  apply sum_nbij' (1+·) (·-1)
  · intro j hj;have := mem_range.mp hj;exact mem_Ioc.mpr ⟨by omega,by omega⟩
  · intro j hj;have := mem_Ioc.mp hj;exact mem_range.mpr (by omega)
  · intro _ _;omega
  · intro j hj;have := mem_Ioc.mp hj;omega
  · intro _ _;rfl

theorem piece_join {x a m n u v z : ℕ}
    (l : linearSum (contribution x) a m%2=u) (r : linearSum (contribution x) (a+m) n%2=v)
    (eq : (u+v)%2=z) : linearSum (contribution x) a (m+n)%2=z := by
  rw [linear_add,Nat.add_mod,l,r,eq]

theorem checked_chunk {q a n v : ℕ} (pos : 0<a) (room : a+n+32768 ≤ 2^62)
    (numeric : packedSum q a n=v) : linearSum (fun j=>q/j) a n%2=v :=
  (packed_sum_value pos room).symm.trans numeric

theorem chunk_join {q a m n u v z : ℕ}
    (l : linearSum (fun j=>q/j) a m%2=u) (r : linearSum (fun j=>q/j) (a+m) n%2=v)
    (eq : (u+v)%2=z) : linearSum (fun j=>q/j) a (m+n)%2=z := by
  rw [linear_add,Nat.add_mod,l,r,eq]

theorem half_from_chunks {q s v : ℕ} (root : q.sqrt=s)
    (chunks : linearSum (fun j=>q/j) 1 s%2=v) : halfDivisor q%2=v := by
  rw [halfDivisor,start_at_one,root];exact chunks

theorem early_single {x d q b : ℕ} (good : Squarefree d) (quot : x/d^2=q)
    (proved : halfDivisor q%2=b) : linearSum (contribution x) d 1%2=b := by
  simp only [linearSum,Nat.add_zero,contribution,if_pos good,quot,Nat.zero_add,proved]

theorem prime_parity_from_sum {x s h v p : ℕ} (root : x.sqrt=s) (two : 2≤s)
    (count : linearSum (contribution x) 1 s%2=v)
    (higher : primePowers x=x.primeCounting+h) (bits : (v+h)%2=p) : x.primeCounting%2=p := by
  have eq:=prime_powers_parity (root ▸ two)
  rw [all_groups,root,count,higher] at eq
  omega

/-- Normalize the coordinates before substituting a proof about a long interval. -/
theorem merge_at {f : ℕ→ℕ} {a b m n total u v z : ℕ} (adj : a+m=b) (len : m+n=total)
    (l : linearSum f a m%2=u) (r : linearSum f b n%2=v) (numeric : (u+v)%2=z) :
    linearSum f a total%2=z := by
  rw [←len,linear_add,adj,Nat.add_mod,l,r,numeric]

theorem window_at {x base stop w limit b off v a n : ℕ} (ls : List ℕ)
    (left : base+off=a) (length : stop-off=n) (pos : 0<base)
    (cut : stop ≤ w) (width : w ≤ 32768) (room : 1+x+32768 ≤ 2^62) (two : 2 ≤ limit)
    (bound : base+w ≤ (limit+1)^2) (bits : squareRows base w (limit-1)=b)
    (ok : evalGroups x base stop b off ls=some v) :
    linearSum (contribution x) a n%2=v := by
  rw [←left,←length]
  exact window_certificate ls pos cut width room two bound bits ok

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.window_certificate
