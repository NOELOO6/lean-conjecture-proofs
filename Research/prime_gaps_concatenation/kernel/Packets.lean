import Interval
namespace FiroozCert

def gaps : ℕ → ℕ → List ℕ
  | 0,_ => []
  | n+1,c => let a := gamma c; a.1 :: gaps n a.2

def expand (lo : ℕ) : List ℕ → List ℕ
  | [] => []
  | h::hs => (lo+h) :: expand (lo+h) hs

def verifyGaps (lo : ℕ) : List ℕ → ℕ → Bool
  | [],c => c==0
  | h::hs,c => 0<h && clear (lo+1) (h-1) &&
      match check 32 (lo+h) c with
      | none => false
      | some cc => verifyGaps (lo+h) hs cc

theorem verifyGaps_sound {lo : ℕ} {hs : List ℕ} {c : ℕ} (hlo : wheel < lo)
    (ok : verifyGaps lo hs c = true) : psFrom (lo+1) hs.sum = expand lo hs := by
  induction hs generalizing lo c with
  | nil => rfl
  | cons h hs ih =>
    simp only [verifyGaps, Bool.and_eq_true, decide_eq_true_eq] at ok
    rcases ok with ⟨⟨hh,hc⟩,ht⟩
    cases e : check 32 (lo+h) c with
    | none => simp [e] at ht
    | some cc =>
      have hp := check_sound e
      have empty := psFrom_empty (clear_sound (lo:=lo+1) (by omega) hc)
      have tail := ih (lo:=lo+h) (c:=cc) (by omega) (by simpa [e] using ht)
      rw [List.sum_cons, show h+hs.sum = (h-1) + (hs.sum+1) by omega, psFrom_add,empty,List.nil_append,
        show lo+1+(h-1) = lo+h by omega,psFrom,if_pos hp,tail,expand]

structure Packet where
  num : ℕ
  gapBits : ℕ
  proofBits : ℕ

def Packet.gs (p : Packet) := gaps p.num p.gapBits

def packetCheck (lo : ℕ) (p : Packet) := verifyGaps lo p.gs p.proofBits

def packetSpan (p : Packet) := p.gs.sum

def packetPrimes (lo : ℕ) (p : Packet) := expand lo p.gs

theorem packet_sound {lo : ℕ} {p : Packet} (hlo : wheel < lo)
    (h : packetCheck lo p = true) : psFrom (lo+1) (packetSpan p) = packetPrimes lo p :=
  verifyGaps_sound hlo h
end FiroozCert
#print axioms FiroozCert.packet_sound
