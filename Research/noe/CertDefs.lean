import LowSieve
import Mathlib.Tactic.Eval
namespace NoeDyadic.FiniteCheck

structure Chunk (l h : Px) where
  accepts : Px → Bool
  sound : l.sound → (∀ r, accepts r → r.sound) ∧ h.sound

def chunk {l h : Px} (xs : List Px) (hc : Sieve.batch l xs) (hm : h ∈ xs) : Chunk l h where
  accepts r := decide (r ∈ xs)
  sound start :=
    let all := Sieve.batch_sound start hc
    ⟨fun r hr => all r (of_decide_eq_true hr), all h hm⟩

def knownChunk {l h : Px} (xs : List Px) (mask : ℕ)
    (wide : 2048 ≤ l.x) (cert : mask = Sieve.marks (l.x+1) Sieve.wideRows)
    (ok : xs.all (fun r => Sieve.hit l r mask)) (last : h ∈ xs) : Chunk l h :=
  chunk xs (by simpa [Sieve.batch,Sieve.wideBatch,Nat.not_lt.mpr wide,cert] using ok) last

def joinChunk {l m h : Px} (a : Chunk l m) (b : Chunk m h) : Chunk l h where
  accepts r := if r.x ≤ m.x then a.accepts r else b.accepts r
  sound start := by
    obtain ⟨ha, hm⟩ := a.sound start
    obtain ⟨hb, hh⟩ := b.sound hm
    refine ⟨?_,hh⟩
    intro r ok
    by_cases hc : r.x ≤ m.x
    · exact ha r (by simpa [hc] using ok)
    · exact hb r (by simpa [hc] using ok)
end NoeDyadic.FiniteCheck
