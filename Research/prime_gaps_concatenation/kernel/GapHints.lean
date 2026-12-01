import Packets
import Mathlib.Data.Nat.Prime.Factorial

namespace FiroozCert

def hintWheel : ℕ := 0x4fe43c99ab1d4b82fb62181608cdf254da35e2509ca1ed2c61a2bc632b4ab01e7665bdc31494e92728925dd7211e8f94b33cf972e2da39b982cb3198b48b74f444d48c40a4286b87bea0b342dd5b00cfd3fe713196fe1a8ef91bfdb256567e83d0f5e4ef8f6f9ff93a21acff3cb617353bc083f1ab635e8507d26ee4308e43ea5d24dde0b1c0b54c1ae384925f2bc1b4283dd5a1d6818e43ed2055fb92d7615f7aeeeb20453336aede273f9dbc43147355bed9561b3167d47f61365a5992721e1c3cd5e6b1b79446b05bc870771d736d4107df5b51059b9a3bff8319130832b54f6820037de9ea7b9cf653b6d1c0d9a37e82d299f2b2116364710c914889f6c5c434731116567cef6d762085c1ce7e7f208db9f843b93d4478594a76af1793d223c27d0702cd452d627568648bad61b1ef7ec587d8ee97c3ad83eef04dd264c0ea1dad1adea22ae802a68734da7e4a1312de6e133630b46620919769a561060cc0caedfd396a9ade2550c1603d29840d68d64c2926fe0d7d245f1819f8ec09ed98e718eb0c68415bd6dbcceb2ae3a354611db9601f72512100a679c9baadc7e2ef50684dae00f67df611174a37f0e0d4ab9828a78c8e5d7a07fd94fd92813231964f0475240b9a774bf08d679d0ff0f27ba0923366a8e3d56f04134f2f87b6acb0e79f4806136de2f7443a0a3d2f3a4716ec861f62dcfc63f58a181987d26ec1c05015a9223b822688cd18e8934197b55f94bd3fbbf956d93c74cb54193fa4235492be0371bac7c60c03b2d3ab16fac739a8b664739ac4334684779568f7ba8358664e5012ef9447d20db63182edebe75ec48aa62444146a198b25836d74d954225debb8bde3fd1fc702db92d856c497cf39a316cdb72d61f205a8eeffbbf4e1c08e4fdc500a6931ff93603bdb5302749b6faa6674a337c963c027a1af07146ea2a7db8fb555d5fc9a6c63def4697757c11e623c79733d1a9e1ed585af2fe3667580230c2bfdb9bb81938dbf0a7cbf93ef619c08baa76

set_option maxRecDepth 8192 in
theorem hintWheel_dvd : hintWheel ∣ (4093 : ℕ).factorial := by decide +kernel

def smallHit (n : ℕ) : Bool := n.gcd 210 != 1 || n.gcd hintWheel != 1

theorem smallHit_sound {n : ℕ} (large : 4093 < n) (h : smallHit n = true) : ¬n.Prime := by
  intro hp
  have a := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt (by decide : 0<210) (by omega : 210<n))
  have b : n.Coprime hintWheel := hp.coprime_iff_not_dvd.mpr (fun d =>
    large.not_ge (hp.dvd_factorial.mp (d.trans hintWheel_dvd)))
  simp [smallHit,a.gcd_eq_one,b.gcd_eq_one] at h

def validHint (n d : ℕ) : Bool := 1<d && d<n && n%d=0

theorem validHint_sound {n d : ℕ} (h : validHint n d = true) : ¬n.Prime := by
  simp only [validHint,Bool.and_eq_true,decide_eq_true_eq] at h
  intro hp
  have := (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero h.2)
  omega

/-- Process the gap from high to low, consuming a 27-bit proper divisor precisely
when the small-factor wheel leaves the integer unmarked. -/
def readGap (lo : ℕ) : ℕ → ℕ → Option ℕ
  | 0,c => some c
  | k+1,c =>
    if smallHit (lo+k) then readGap lo k c
    else if validHint (lo+k) (c%134217728) then readGap lo k (c/134217728) else none

theorem readGap_sound {lo k c tail : ℕ} (large : 4093 < lo) (h : readGap lo k c = some tail) :
    ∀ x, lo ≤ x → x < lo+k → ¬x.Prime := by
  induction k generalizing c with
  | zero => omega
  | succ k ih =>
    rw [readGap] at h
    intro x h₁ h₂
    by_cases hit : smallHit (lo+k)
    · rw [if_pos hit] at h
      by_cases endpt : x=lo+k
      · exact endpt ▸ smallHit_sound (by omega) hit
      · exact ih h x h₁ (by omega)
    · rw [if_neg hit] at h
      split at h
      · rename_i div
        by_cases endpt : x=lo+k
        · exact endpt ▸ validHint_sound div
        · exact ih h x h₁ (by omega)
      · contradiction

def checkHoles (lo : ℕ) : List ℕ → ℕ → Bool
  | [],c => c==0
  | g::gs,c => 0<g && match readGap (lo+1) (g-1) c with
    | none => false
    | some tail => checkHoles (lo+g) gs tail

theorem exact_of_hints {lo : ℕ} {gs : List ℕ} {c : ℕ} (large : 4093 < lo)
    (primes : ∀ p ∈ expand lo gs, p.Prime) (ok : checkHoles lo gs c = true) :
    psFrom (lo+1) gs.sum = expand lo gs := by
  induction gs generalizing lo c with
  | nil => rfl
  | cons g gs ih =>
    simp only [checkHoles,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨hg,ok⟩ := ok
    have hp := primes (lo+g) List.mem_cons_self
    cases e : readGap (lo+1) (g-1) c with
    | none => simp [e] at ok
    | some tail =>
      have empty := psFrom_empty (readGap_sound (lo:=lo+1) (by omega) e)
      have endp := ih (lo:=lo+g) (c:=tail) (by omega)
        (fun p h => primes p (List.mem_cons_of_mem _ h)) (by simpa [e] using ok)
      rw [List.sum_cons, show g+gs.sum = (g-1)+(gs.sum+1) by omega,psFrom_add,empty,List.nil_append,
        show lo+1+(g-1)=lo+g by omega,psFrom,if_pos hp,endp,expand]

end FiroozCert
#print axioms FiroozCert.exact_of_hints
