import FlatGlobal
namespace FiroozCount

def desc (sel : ℕ→Bool) (base : ℕ) : ℕ→List ℕ
  | 0 => []
  | k+1 =>
    let tail := desc sel base k
    if sel (base+k) then (base+k)::tail else tail

theorem desc_append (sel : ℕ→Bool) (base a b : ℕ) :
    desc sel base (a+b) = desc sel (base+a) b ++ desc sel base a := by
  induction b with
  | zero => simp [desc]
  | succ b ih =>
    rw [show a+(b+1)=(a+b)+1 by omega,desc,desc,ih]
    simp only [←Nat.add_assoc]
    split <;> simp_all

theorem desc_eq {sel other : ℕ→Bool} {lo k : ℕ}
    (h : ∀ i<k, sel (lo+i)=other (lo+i)) : desc sel lo k=desc other lo k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [desc,desc,h _ (by omega),ih (fun i hi => h i (by omega))]

theorem desc_prime {p : ℕ} (h : 7≤p) :
    desc (fun n => decide n.Prime) 0 (p+1)=fastList p := by
  rw [fastList_spec]
  induction p with
  | zero => omega
  | succ p ih =>
    by_cases start : p+1=7
    · rw [start];decide +kernel
    have le : 7≤p := by omega
    rw [desc,ih le]
    simp only [listPrimes]
    rw [levels.eq_2]
    have gt : 7<p+1 := by omega
    simp only [Nat.zero_add,gt,true_and]
    by_cases hp : (p+1).Prime <;> simp [hp,listPrimes]

def primeBitAt (bits : ℕ→ℕ) (w n : ℕ) := (bits (n/w)).testBit (n%w)

theorem primeBitAt_spec {bits : ℕ→ℕ} {w cap n : ℕ} (pos : 0<w)
    (source : bitSource bits w cap) (safe : n<cap) :
    primeBitAt bits w n=decide n.Prime := by
  have eq : n/w*w+n%w=n := by rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
  have check := source (n/w) (n%w) (Nat.mod_lt _ pos) (by rw [eq];exact safe)
  rw [eq] at check
  exact Bool.eq_iff_iff.mpr (by simpa only [decide_eq_true_eq,primeBitAt] using check)

theorem desc_filter {sel : ℕ→Bool} (base len y : ℕ) (h : y<base) :
    (desc sel base len).filter (fun n => y<n)=desc sel base len := by
  induction len with
  | zero => rfl
  | succ len ih =>
    rw [desc]
    split <;> simp [ih,show y<base+len by omega]

theorem desc_filter_empty {sel : ℕ→Bool} (base len y : ℕ) (h : base+len≤y+1) :
    (desc sel base len).filter (fun n => y<n)=[] := by
  induction len with
  | zero => rfl
  | succ len ih =>
    rw [desc]
    split <;> simp [ih (by omega),show ¬y<base+len by omega]

theorem outer_bits {bits : ℕ→ℕ} {w cap y root : ℕ} (pos : 0<w)
    (source : bitSource bits w cap) (safe : root<cap)
    (seven : 7≤root) (low : y≤root) :
    desc (primeBitAt bits w) (y+1) (root-y) =
      (fastList root).filter (fun p => y<p) := by
  rw [←desc_prime seven,show root+1=(y+1)+(root-y) by omega,desc_append]
  simp only [Nat.zero_add,List.filter_append,desc_filter (y+1) (root-y) y (by omega),
    desc_filter_empty 0 (y+1) y (by omega),List.append_nil]
  apply desc_eq
  intro i hi
  exact primeBitAt_spec pos source (by omega)

end FiroozCount
#print axioms FiroozCount.outer_bits
