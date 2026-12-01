import PopTotal
import DagPackets
namespace FiroozCount

def takeEighth (v : ℕ) : ℕ→ℕ
  | 0 => 0
  | k+1 => takeEighth v k+digit16 v (8*k)*65536^k

theorem takeEighth_bound (v k : ℕ) : takeEighth v k<65536^k := by
  induction k with
  | zero => simp [takeEighth]
  | succ k ih =>
    have r : digit16 v (8*k)<65536:=Nat.mod_lt _ (by decide)
    have pos : 0<65536^k:=by positivity
    rw [takeEighth,pow_succ]
    nlinarith only [ih,Nat.mul_le_mul_right (65536^k) (show digit16 v (8*k)+1≤65536 by omega)]

theorem takeEighth_lane (v k j : ℕ) (h : j<k) : digit16 (takeEighth v k) j=digit16 v (8*j) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [takeEighth]
    by_cases earlier : j<k
    · rw [digit16_low earlier,ih earlier]
    · have eq : j=k:=by omega
      subst j
      rw [digit16,Nat.add_mul_div_right _ _ (by positivity),Nat.div_eq_of_lt (takeEighth_bound v k),
        Nat.zero_add,Nat.mod_eq_of_lt (show digit16 v (8*k)<65536 from Nat.mod_lt _ (by decide))]

theorem stages_columns (x n : ℕ) : stages n x=columns x (laneMask n) 16 := by
  induction n generalizing x with
  | zero => simp [stages,cellMask,laneMask,bitStage,columns]
  | succ n ih =>
    rw [stages_split,shortStages_count,ih, laneMask_eq n,laneMask_eq (n+1),column_lanes]

def compactWords (bits n : ℕ) := takeEighth ((65536*stages n bits)*laneMask (n+1)) (n/8+1)

def rank128 (bits pref k : ℕ) :=
  readField pref (16*(k/128)) 16 + popWords ((bits>>>(128*(k/128)))%2^(k%128)) 8

theorem read_digit16 (t j : ℕ) : readField t (16*j) 16=digit16 t j := by
  unfold readField digit16
  rw [Nat.shiftRight_eq_div_pow,Nat.pow_mul];rfl

theorem rank128_spec {bits pref n k : ℕ} (same : pref=compactWords bits n)
    (bound : 16*n<65536) (fits : k≤16*n) : rank128 bits pref k=ones bits k := by
  rw [rank128,read_digit16,same,compactWords,takeEighth_lane _ _ _ (by omega),stages_columns]
  have v:=packed_word_spec bits 0 n (8*(k/128)) (by omega) (by omega)
  simp only [packedWords,Nat.zero_add] at v
  rw [v,show 16*(8*(k/128))=128*(k/128) by omega,pop_prefix (by decide) (by omega),
    ←ones_add,Nat.div_add_mod]

end FiroozCount
#print axioms FiroozCount.rank128_spec
