import SievePattern
open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
private def smallTrial (n : ℕ) := (List.range 44).all (fun i => decide (n = i+2 ∨ n%(i+2) ≠ 0))

private theorem trial_prime {n : ℕ} (h : smallTrial n) (lo : 2≤n) (hi : n≤2048) : n.Prime := by
  by_contra hn
  have sq := Nat.minFac_sq_le_self (by omega : 0<n) hn
  have hp := Nat.minFac_prime (by omega : n≠1)
  have bd : n.minFac ≤ 45 := by by_contra! hh; nlinarith only [sq,hi,sq_nonneg (n.minFac-46:ℤ),hh]
  have two := hp.two_le
  have k := of_decide_eq_true (List.all_eq_true.mp h (n.minFac-2) (List.mem_range.mpr (by omega)))
  have add : n.minFac-2+2 = n.minFac := by omega
  change n = n.minFac-2+2 ∨ n%(n.minFac-2+2) ≠ 0 at k
  rw [add] at k
  rcases k with eq|no
  · exact hn (eq ▸ hp)
  · exact no (Nat.dvd_iff_mod_eq_zero.mp (Nat.minFac_dvd n))

private def goodRow (r : Row) := decide (2≤r.1 ∧ r.1 ≤ 2048 ∧ 2048+r.1 ≤ r.1*2^r.2) && smallTrial r.1
private def group0 : List Row := [(2,11),(3,10),(5,9),(7,9),(11,8),(13,8),(17,7),(19,7),(23,7),(29,7),(31,7),(37,6)]
private theorem groupOK0 : group0.all goodRow := by decide +kernel
private def group1 : List Row := [(41,6),(43,6),(47,6),(53,6),(59,6),(61,6),(67,5),(71,5),(73,5),(79,5),(83,5),(89,5)]
private theorem groupOK1 : group1.all goodRow := by decide +kernel
private def group2 : List Row := [(97,5),(101,5),(103,5),(107,5),(109,5),(113,5),(127,5),(131,5),(137,4),(139,4),(149,4),(151,4)]
private theorem groupOK2 : group2.all goodRow := by decide +kernel
private def group3 : List Row := [(157,4),(163,4),(167,4),(173,4),(179,4),(181,4),(191,4),(193,4),(197,4),(199,4),(211,4),(223,4)]
private theorem groupOK3 : group3.all goodRow := by decide +kernel
private def group4 : List Row := [(227,4),(229,4),(233,4),(239,4),(241,4),(251,4),(257,4),(263,4),(269,4),(271,4),(277,4),(281,4)]
private theorem groupOK4 : group4.all goodRow := by decide +kernel
private def group5 : List Row := [(283,4),(293,3),(307,3),(311,3),(313,3),(317,3),(331,3),(337,3),(347,3),(349,3),(353,3),(359,3)]
private theorem groupOK5 : group5.all goodRow := by decide +kernel
private def group6 : List Row := [(367,3),(373,3),(379,3),(383,3),(389,3),(397,3),(401,3),(409,3),(419,3),(421,3),(431,3),(433,3)]
private theorem groupOK6 : group6.all goodRow := by decide +kernel
private def group7 : List Row := [(439,3),(443,3),(449,3),(457,3),(461,3),(463,3),(467,3),(479,3),(487,3),(491,3),(499,3),(503,3)]
private theorem groupOK7 : group7.all goodRow := by decide +kernel
private def group8 : List Row := [(509,3),(521,3),(523,3),(541,3),(547,3),(557,3),(563,3),(569,3),(571,3),(577,3),(587,3),(593,3)]
private theorem groupOK8 : group8.all goodRow := by decide +kernel
private def group9 : List Row := [(599,3),(601,3),(607,3),(613,3),(617,3),(619,3),(631,3),(641,3),(643,3),(647,3),(653,3),(659,3)]
private theorem groupOK9 : group9.all goodRow := by decide +kernel
private def group10 : List Row := [(661,3),(673,3),(677,3),(683,2),(691,2),(701,2),(709,2),(719,2),(727,2),(733,2),(739,2),(743,2)]
private theorem groupOK10 : group10.all goodRow := by decide +kernel
private def group11 : List Row := [(751,2),(757,2),(761,2),(769,2),(773,2),(787,2),(797,2),(809,2),(811,2),(821,2),(823,2),(827,2)]
private theorem groupOK11 : group11.all goodRow := by decide +kernel
private def group12 : List Row := [(829,2),(839,2),(853,2),(857,2),(859,2),(863,2),(877,2),(881,2),(883,2),(887,2),(907,2),(911,2)]
private theorem groupOK12 : group12.all goodRow := by decide +kernel
private def group13 : List Row := [(919,2),(929,2),(937,2),(941,2),(947,2),(953,2),(967,2),(971,2),(977,2),(983,2),(991,2),(997,2)]
private theorem groupOK13 : group13.all goodRow := by decide +kernel
private def group14 : List Row := [(1009,2),(1013,2),(1019,2),(1021,2),(1031,2),(1033,2),(1039,2),(1049,2),(1051,2),(1061,2),(1063,2),(1069,2)]
private theorem groupOK14 : group14.all goodRow := by decide +kernel
private def group15 : List Row := [(1087,2),(1091,2),(1093,2),(1097,2),(1103,2),(1109,2),(1117,2),(1123,2),(1129,2),(1151,2),(1153,2),(1163,2)]
private theorem groupOK15 : group15.all goodRow := by decide +kernel
private def group16 : List Row := [(1171,2),(1181,2),(1187,2),(1193,2),(1201,2),(1213,2),(1217,2),(1223,2),(1229,2),(1231,2),(1237,2),(1249,2)]
private theorem groupOK16 : group16.all goodRow := by decide +kernel
private def group17 : List Row := [(1259,2),(1277,2),(1279,2),(1283,2),(1289,2),(1291,2),(1297,2),(1301,2),(1303,2),(1307,2),(1319,2),(1321,2)]
private theorem groupOK17 : group17.all goodRow := by decide +kernel
private def group18 : List Row := [(1327,2),(1361,2),(1367,2),(1373,2),(1381,2),(1399,2),(1409,2),(1423,2),(1427,2),(1429,2),(1433,2),(1439,2)]
private theorem groupOK18 : group18.all goodRow := by decide +kernel
private def group19 : List Row := [(1447,2),(1451,2),(1453,2),(1459,2),(1471,2),(1481,2),(1483,2),(1487,2),(1489,2),(1493,2),(1499,2),(1511,2)]
private theorem groupOK19 : group19.all goodRow := by decide +kernel
private def group20 : List Row := [(1523,2),(1531,2),(1543,2),(1549,2),(1553,2),(1559,2),(1567,2),(1571,2),(1579,2),(1583,2),(1597,2),(1601,2)]
private theorem groupOK20 : group20.all goodRow := by decide +kernel
private def group21 : List Row := [(1607,2),(1609,2),(1613,2),(1619,2),(1621,2),(1627,2),(1637,2),(1657,2),(1663,2),(1667,2),(1669,2),(1693,2)]
private theorem groupOK21 : group21.all goodRow := by decide +kernel
private def group22 : List Row := [(1697,2),(1699,2),(1709,2),(1721,2),(1723,2),(1733,2),(1741,2),(1747,2),(1753,2),(1759,2),(1777,2),(1783,2)]
private theorem groupOK22 : group22.all goodRow := by decide +kernel
private def group23 : List Row := [(1787,2),(1789,2),(1801,2),(1811,2),(1823,2),(1831,2),(1847,2),(1861,2),(1867,2),(1871,2),(1873,2),(1877,2)]
private theorem groupOK23 : group23.all goodRow := by decide +kernel
private def group24 : List Row := [(1879,2),(1889,2),(1901,2),(1907,2),(1913,2),(1931,2),(1933,2),(1949,2),(1951,2),(1973,2),(1979,2),(1987,2)]
private theorem groupOK24 : group24.all goodRow := by decide +kernel
private def group25 : List Row := [(1993,2),(1997,2),(1999,2),(2003,2),(2011,2),(2017,2),(2027,2),(2029,2),(2039,2)]
private theorem groupOK25 : group25.all goodRow := by decide +kernel
def primes : List Row := group0 ++ group1 ++ group2 ++ group3 ++ group4 ++ group5 ++ group6 ++ group7 ++ group8 ++ group9 ++ group10 ++ group11 ++ group12 ++ group13 ++ group14 ++ group15 ++ group16 ++ group17 ++ group18 ++ group19 ++ group20 ++ group21 ++ group22 ++ group23 ++ group24 ++ group25
private theorem join_good {a b : List Row} (ha : a.all goodRow) (hb : b.all goodRow) : (a++b).all goodRow := by simp [List.all_append,ha,hb]
set_option maxHeartbeats 5000000 in
private theorem goodPrimes : primes.all goodRow :=
  join_good (a:=group0) groupOK0 (join_good (a:=group1) groupOK1 (join_good (a:=group2) groupOK2 (join_good (a:=group3) groupOK3 (join_good (a:=group4) groupOK4 (join_good (a:=group5) groupOK5 (join_good (a:=group6) groupOK6 (join_good (a:=group7) groupOK7 (join_good (a:=group8) groupOK8 (join_good (a:=group9) groupOK9 (join_good (a:=group10) groupOK10 (join_good (a:=group11) groupOK11 (join_good (a:=group12) groupOK12 (join_good (a:=group13) groupOK13 (join_good (a:=group14) groupOK14 (join_good (a:=group15) groupOK15 (join_good (a:=group16) groupOK16 (join_good (a:=group17) groupOK17 (join_good (a:=group18) groupOK18 (join_good (a:=group19) groupOK19 (join_good (a:=group20) groupOK20 (join_good (a:=group21) groupOK21 (join_good (a:=group22) groupOK22 (join_good (a:=group23) groupOK23 (join_good (a:=group24) groupOK24 (groupOK25)))))))))))))))))))))))))

theorem row_spec {r : Row} (hr : r ∈ primes) :
    r.1.Prime ∧ r.1 ≤ 2048 ∧ 2048+r.1 ≤ r.1*2^r.2 :=
  by
  obtain ⟨bounds,cert⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp goodPrimes r hr)
  obtain ⟨lo,hi,cap⟩ := of_decide_eq_true bounds
  exact ⟨trial_prime cert lo hi,hi,cap⟩

set_option maxRecDepth 8192 in
private theorem rows_product : (primes.map Prod.fst).prod = wheel := by decide +kernel

theorem divisor_row {p : ℕ} (hp : p.Prime) (xs : List Row)
    (valid : ∀ r ∈ xs, r.1.Prime) (hd : p ∣ (xs.map Prod.fst).prod) :
    ∃ r ∈ xs, r.1=p := by
  induction xs with
  | nil => simp at hd; exact (hp.ne_one hd).elim
  | cons r rs ih =>
    simp only [List.map_cons,List.prod_cons] at hd
    rcases hp.dvd_mul.mp hd with d|d
    · exact ⟨r,by simp,((Nat.prime_dvd_prime_iff_eq hp (valid r (by simp))).mp d).symm⟩
    · obtain ⟨s,hs,eq⟩ := ih (fun s hs => valid s (by simp [hs])) d
      exact ⟨s,by simp [hs],eq⟩

theorem in_rows {p : ℕ} (hp : p.Prime) (small : p ≤ 2048) : ∃ r ∈ primes, r.1=p := by
  apply divisor_row hp primes (fun r hr => (row_spec hr).1)
  rw [rows_product]; exact (divides_wheel hp).2 small


end Sieve
end NoeDyadic.FiniteCheck
