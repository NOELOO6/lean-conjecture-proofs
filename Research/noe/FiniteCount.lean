import Weights
import PrimeRow
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Tactic.Linarith

open Nat
namespace NoeDyadic.FiniteCheck

def wheel : ℕ := 19715709508360953114374661372140832573527668916105872794926333060297871449651734582409991668843441820266278378118728485148168052527337670919674223469012969178672977227072795398306263493830356381829963553984977106476223553289236874490965490814683907479774989742598973059492724655933525009014366770606113797909787756429946279379148422779873023509692425578789431844457340362331184484513003069790241825471100067435615791316203952602424495432459080705440658240652502007397553198195118594362221080000427604407098288753451636312836956904634164235592657407712347190431248214702715894315629036857892557110457128346323257946583100638693178044822811318079790804932655795200315297303921003642387711141261860563345607520337980150595956420269786329953669494070024182468864254588770792312987994835613679486548183532710482875782243678422568782859055176331229157823021755575280190
private def factors : List ℕ := [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283,293,307,311,313,317,331,337,347,349,353,359,367,373,379,383,389,397,401,409,419,421,431,433,439,443,449,457,461,463,467,479,487,491,499,503,509,521,523,541,547,557,563,569,571,577,587,593,599,601,607,613,617,619,631,641,643,647,653,659,661,673,677,683,691,701,709,719,727,733,739,743,751,757,761,769,773,787,797,809,811,821,823,827,829,839,853,857,859,863,877,881,883,887,907,911,919,929,937,941,947,953,967,971,977,983,991,997,1009,1013,1019,1021,1031,1033,1039,1049,1051,1061,1063,1069,1087,1091,1093,1097,1103,1109,1117,1123,1129,1151,1153,1163,1171,1181,1187,1193,1201,1213,1217,1223,1229,1231,1237,1249,1259,1277,1279,1283,1289,1291,1297,1301,1303,1307,1319,1321,1327,1361,1367,1373,1381,1399,1409,1423,1427,1429,1433,1439,1447,1451,1453,1459,1471,1481,1483,1487,1489,1493,1499,1511,1523,1531,1543,1549,1553,1559,1567,1571,1579,1583,1597,1601,1607,1609,1613,1619,1621,1627,1637,1657,1663,1667,1669,1693,1697,1699,1709,1721,1723,1733,1741,1747,1753,1759,1777,1783,1787,1789,1801,1811,1823,1831,1847,1861,1867,1871,1873,1877,1879,1889,1901,1907,1913,1931,1933,1949,1951,1973,1979,1987,1993,1997,1999,2003,2011,2017,2027,2029,2039]
set_option maxRecDepth 8192 in
private theorem wheel_factors : wheel = factors.prod := by decide +kernel
private theorem factors_valid : factors.all (fun n => decide (0<n ∧ n≤2048)) := by decide +kernel
private theorem bounded_prime_factor {p : ℕ} (hp : p.Prime) (l : List ℕ)
    (all : ∀ n ∈ l, 0<n ∧ n≤2048) (hd : p∣l.prod) : p≤2048 := by
  induction l with
  | nil => simp at hd; exact (hp.ne_one hd).elim
  | cons n rest ih =>
    rw [List.prod_cons] at hd
    rcases hp.dvd_mul.mp hd with hn|ht
    · obtain ⟨hl,hu⟩ := all n (by simp); exact (Nat.le_of_dvd hl hn).trans hu
    · exact ih (fun q hq => all q (by simp [hq])) ht
private def catches (p : ℕ) := decide (p.Prime → p ∣ wheel)
private theorem cover0 : rows catches 0 80 := by decide +kernel
private theorem cover80 : rows catches 80 80 := by decide +kernel
private theorem cover160 : rows catches 160 80 := by decide +kernel
private theorem cover240 : rows catches 240 80 := by decide +kernel
private theorem cover320 : rows catches 320 80 := by decide +kernel
private theorem cover400 : rows catches 400 80 := by decide +kernel
private theorem cover480 : rows catches 480 80 := by decide +kernel
private theorem cover560 : rows catches 560 80 := by decide +kernel
private theorem cover640 : rows catches 640 80 := by decide +kernel
private theorem cover720 : rows catches 720 80 := by decide +kernel
private theorem cover800 : rows catches 800 80 := by decide +kernel
private theorem cover880 : rows catches 880 80 := by decide +kernel
private theorem cover960 : rows catches 960 80 := by decide +kernel
private theorem cover1040 : rows catches 1040 80 := by decide +kernel
private theorem cover1120 : rows catches 1120 80 := by decide +kernel
private theorem cover1200 : rows catches 1200 80 := by decide +kernel
private theorem cover1280 : rows catches 1280 80 := by decide +kernel
private theorem cover1360 : rows catches 1360 80 := by decide +kernel
private theorem cover1440 : rows catches 1440 80 := by decide +kernel
private theorem cover1520 : rows catches 1520 80 := by decide +kernel
private theorem cover1600 : rows catches 1600 80 := by decide +kernel
private theorem cover1680 : rows catches 1680 80 := by decide +kernel
private theorem cover1760 : rows catches 1760 80 := by decide +kernel
private theorem cover1840 : rows catches 1840 80 := by decide +kernel
private theorem cover1920 : rows catches 1920 80 := by decide +kernel
private theorem cover2000 : rows catches 2000 49 := by decide +kernel

theorem divides_wheel {p : ℕ} (h : p.Prime) : p ∣ wheel ↔ p ≤ 2048 := by
  constructor
  · intro hd; rw [wheel_factors] at hd
    exact bounded_prime_factor h factors (fun n hn => of_decide_eq_true (List.all_eq_true.mp factors_valid n hn)) hd
  · intro hp
    have c : catches p := by
      by_cases h0 : p < 80
      · exact rows_sound cover0 (by omega) (by omega)
      by_cases h80 : p < 160
      · exact rows_sound cover80 (by omega) (by omega)
      by_cases h160 : p < 240
      · exact rows_sound cover160 (by omega) (by omega)
      by_cases h240 : p < 320
      · exact rows_sound cover240 (by omega) (by omega)
      by_cases h320 : p < 400
      · exact rows_sound cover320 (by omega) (by omega)
      by_cases h400 : p < 480
      · exact rows_sound cover400 (by omega) (by omega)
      by_cases h480 : p < 560
      · exact rows_sound cover480 (by omega) (by omega)
      by_cases h560 : p < 640
      · exact rows_sound cover560 (by omega) (by omega)
      by_cases h640 : p < 720
      · exact rows_sound cover640 (by omega) (by omega)
      by_cases h720 : p < 800
      · exact rows_sound cover720 (by omega) (by omega)
      by_cases h800 : p < 880
      · exact rows_sound cover800 (by omega) (by omega)
      by_cases h880 : p < 960
      · exact rows_sound cover880 (by omega) (by omega)
      by_cases h960 : p < 1040
      · exact rows_sound cover960 (by omega) (by omega)
      by_cases h1040 : p < 1120
      · exact rows_sound cover1040 (by omega) (by omega)
      by_cases h1120 : p < 1200
      · exact rows_sound cover1120 (by omega) (by omega)
      by_cases h1200 : p < 1280
      · exact rows_sound cover1200 (by omega) (by omega)
      by_cases h1280 : p < 1360
      · exact rows_sound cover1280 (by omega) (by omega)
      by_cases h1360 : p < 1440
      · exact rows_sound cover1360 (by omega) (by omega)
      by_cases h1440 : p < 1520
      · exact rows_sound cover1440 (by omega) (by omega)
      by_cases h1520 : p < 1600
      · exact rows_sound cover1520 (by omega) (by omega)
      by_cases h1600 : p < 1680
      · exact rows_sound cover1600 (by omega) (by omega)
      by_cases h1680 : p < 1760
      · exact rows_sound cover1680 (by omega) (by omega)
      by_cases h1760 : p < 1840
      · exact rows_sound cover1760 (by omega) (by omega)
      by_cases h1840 : p < 1920
      · exact rows_sound cover1840 (by omega) (by omega)
      by_cases h1920 : p < 2000
      · exact rows_sound cover1920 (by omega) (by omega)
      exact rows_sound cover2000 (by omega) (by omega)
    exact of_decide_eq_true c h

def test (n : ℕ) : Bool :=
  if n≤2048 then decide n.Prime else decide (Nat.gcd n wheel=1)

theorem test_spec {n : ℕ} (h : n≤4194304) : test n ↔ n.Prime := by
  by_cases hn : n≤2048
  · simp [test,hn]
  simp only [test,if_neg hn,decide_eq_true_eq]
  change n.Coprime wheel ↔ n.Prime
  constructor
  · intro hc
    by_contra hp
    have hl := Nat.minFac_sq_le_self (show 0<n by omega) hp
    have hprime := Nat.minFac_prime (show n≠1 by omega)
    have hb : n.minFac≤2048 := by by_contra! hh; nlinarith only [hl,h,sq_nonneg (n.minFac-2049:ℤ),hh]
    have hd := Nat.dvd_gcd (Nat.minFac_dvd n) ((divides_wheel hprime).2 hb)
    rw [hc.gcd_eq_one] at hd
    exact hprime.ne_one (Nat.dvd_one.mp hd)
  · intro hp; exact hp.coprime_iff_not_dvd.mpr (fun hd => hn ((divides_wheel hp).1 hd))

def countFrom (base : ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | k+1, acc => countFrom base k (acc+(test (base+(k+1))).toNat)

theorem test_step {n : ℕ} (h : n+1 ≤ 4194304) :
    (n+1).primeCounting = n.primeCounting + (test (n+1)).toNat := by
  change Nat.count Nat.Prime (n+1+1) = Nat.count Nat.Prime (n+1) + _
  rw [Nat.count_succ]
  cases e : test (n+1)
  · have hn : ¬ (n+1).Prime := by intro hp; have hh := (test_spec h).2 hp; simp [e] at hh
    simp [hn]
  · have hp := (test_spec h).1 e
    simp [hp]

theorem countFrom_sound (base k acc : ℕ) (h : base+k ≤ 4194304) :
    countFrom base k acc + base.primeCounting = acc + (base+k).primeCounting := by
  induction k generalizing acc with
  | zero => simp [countFrom]
  | succ k ih =>
    rw [countFrom,ih _ (by omega),← Nat.add_assoc base k 1,test_step (by omega)]
    omega

def link (l h : Px) : Bool := decide (l.x ≤ h.x ∧ h.x ≤ 4194304 ∧
  countFrom l.x (h.x-l.x) l.p=h.p)

def chain (l : Px) : List Px → Bool
  | [] => true
  | r::rs => link l r && chain r rs

theorem link_sound {l h : Px} (hl : l.sound) (hm : link l h) : h.sound := by
  obtain ⟨le,cap,hp⟩ := of_decide_eq_true hm
  have he : l.x+(h.x-l.x)=h.x := by omega
  have z := countFrom_sound l.x (h.x-l.x) l.p (by omega)
  rw [hp,he,← hl] at z; exact Nat.add_left_cancel (by omega : l.p+h.p=l.p+h.x.primeCounting)

theorem chain_sound {l : Px} {rs : List Px} (hl : l.sound) (hc : chain l rs) :
    ∀ r ∈ rs, r.sound := by
  induction rs generalizing l with
  | nil => simp
  | cons h t ih =>
    obtain ⟨s,c⟩ := Bool.and_eq_true_iff.mp hc
    have hh := link_sound hl s
    intro r hr; rcases List.mem_cons.mp hr with e|ht
    · simpa [e] using hh
    · exact ih hh c r ht
end NoeDyadic.FiniteCheck
