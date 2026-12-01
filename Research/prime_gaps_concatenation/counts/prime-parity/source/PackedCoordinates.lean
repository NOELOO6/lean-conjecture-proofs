module
public import PackedLaneCover
public import CapsuleCoordinates
@[expose] public section
namespace FiroozCapsule.Packed

theorem encode_const (n v : ℕ) : encode n (fun _=>v) = v*unit64 n := by
  induction n with
  | zero => simp [encode,unit64_zero]
  | succ n ih =>
    rw [encode,ih,unit64_succ]
    ring

theorem encode_append (n m : ℕ) (f : ℕ→ℕ) :
    encode (n+m) f=encode n f+((2^64)^n)*encode m (fun i=>f (n+i)) := by
  induction n generalizing f with
  | zero => simp [encode]
  | succ n ih =>
    rw [Nat.succ_add,encode,ih,encode,pow_succ]
    have same : encode m (fun i=>f (n+i+1))=encode m (fun i=>f (n+1+i)) :=
      encode_congr _ (fun i _=>congrArg f (by omega))
    rw [same]
    ring

def ordinal : ℕ → ℕ
  | 0 => encode 8 wheel
  | k+1 =>
    let n:=8*2^k
    let a:=ordinal k
    a+((a+(30*2^k)*unit64 n) <<< (64*n))

theorem ordinal_correct (k : ℕ) : ordinal k=encode (8*2^k) wheel := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have twice : 8*2^(k+1)=8*2^k+8*2^k := by rw [pow_succ];ring
    rw [ordinal,twice,encode_append,ih,Nat.shiftLeft_eq,Nat.pow_mul]
    have shift : encode (8*2^k) (fun i=>wheel (8*2^k+i)) =
        30*2^k*unit64 (8*2^k)+encode (8*2^k) wheel := by
      simp only [shift_wheel]
      rw [encode_add,encode_const]
    rw [shift]
    ring

def targets (start k : ℕ) := ordinal k + (30*start)*unit64 (8*2^k)

theorem targets_field {start k i : ℕ} (size : i<8*2^k)
    (bound : ∀ j<8*2^k,30*start+wheel j<2^64) :
    field (targets start k) i=30*start+wheel i := by
  rw [targets,ordinal_correct,←encode_const,←encode_add]
  rw [encode_field _ _ (fun j hj=>by simpa only [Nat.add_comm] using bound j hj) _ size,Nat.add_comm]

end FiroozCapsule.Packed
#print axioms FiroozCapsule.Packed.targets_field
