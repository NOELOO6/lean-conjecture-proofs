import Span
import DecadeTable
import Mathlib.Tactic.Eval
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Decimal7
def primes : List ℕ := eval% fastList 3162
theorem list_ok : primes = listPrimes 3162 := (show primes = fastList 3162 by decide +kernel).trans (fastList_spec _)
def v0 : ℕ := eval% primes.length
theorem a0 : Nat.count Nat.Prime 3163 = v0 :=
  (starting (by decide) list_ok).trans (by decide +kernel)
def delta0 : ℕ := eval% countSpan primes 65536 3163 262144
theorem ok0 : countSpan primes 65536 3163 262144 = delta0 := by decide +kernel
def v1 := v0+delta0
theorem a1 : Nat.count Nat.Prime 265307 = v1 :=
  extend_count (lo:=3163) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a0 ok0
def delta1 : ℕ := eval% countSpan primes 65536 265307 262144
theorem ok1 : countSpan primes 65536 265307 262144 = delta1 := by decide +kernel
def v2 := v1+delta1
theorem a2 : Nat.count Nat.Prime 527451 = v2 :=
  extend_count (lo:=265307) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a1 ok1
def delta2 : ℕ := eval% countSpan primes 65536 527451 262144
theorem ok2 : countSpan primes 65536 527451 262144 = delta2 := by decide +kernel
def v3 := v2+delta2
theorem a3 : Nat.count Nat.Prime 789595 = v3 :=
  extend_count (lo:=527451) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a2 ok2
def delta3 : ℕ := eval% countSpan primes 65536 789595 262144
theorem ok3 : countSpan primes 65536 789595 262144 = delta3 := by decide +kernel
def v4 := v3+delta3
theorem a4 : Nat.count Nat.Prime 1051739 = v4 :=
  extend_count (lo:=789595) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a3 ok3
def delta4 : ℕ := eval% countSpan primes 65536 1051739 262144
theorem ok4 : countSpan primes 65536 1051739 262144 = delta4 := by decide +kernel
def v5 := v4+delta4
theorem a5 : Nat.count Nat.Prime 1313883 = v5 :=
  extend_count (lo:=1051739) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a4 ok4
def delta5 : ℕ := eval% countSpan primes 65536 1313883 262144
theorem ok5 : countSpan primes 65536 1313883 262144 = delta5 := by decide +kernel
def v6 := v5+delta5
theorem a6 : Nat.count Nat.Prime 1576027 = v6 :=
  extend_count (lo:=1313883) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a5 ok5
def delta6 : ℕ := eval% countSpan primes 65536 1576027 262144
theorem ok6 : countSpan primes 65536 1576027 262144 = delta6 := by decide +kernel
def v7 := v6+delta6
theorem a7 : Nat.count Nat.Prime 1838171 = v7 :=
  extend_count (lo:=1576027) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a6 ok6
def delta7 : ℕ := eval% countSpan primes 65536 1838171 262144
theorem ok7 : countSpan primes 65536 1838171 262144 = delta7 := by decide +kernel
def v8 := v7+delta7
theorem a8 : Nat.count Nat.Prime 2100315 = v8 :=
  extend_count (lo:=1838171) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a7 ok7
def delta8 : ℕ := eval% countSpan primes 65536 2100315 262144
theorem ok8 : countSpan primes 65536 2100315 262144 = delta8 := by decide +kernel
def v9 := v8+delta8
theorem a9 : Nat.count Nat.Prime 2362459 = v9 :=
  extend_count (lo:=2100315) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a8 ok8
def delta9 : ℕ := eval% countSpan primes 65536 2362459 262144
theorem ok9 : countSpan primes 65536 2362459 262144 = delta9 := by decide +kernel
def v10 := v9+delta9
theorem a10 : Nat.count Nat.Prime 2624603 = v10 :=
  extend_count (lo:=2362459) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a9 ok9
def delta10 : ℕ := eval% countSpan primes 65536 2624603 262144
theorem ok10 : countSpan primes 65536 2624603 262144 = delta10 := by decide +kernel
def v11 := v10+delta10
theorem a11 : Nat.count Nat.Prime 2886747 = v11 :=
  extend_count (lo:=2624603) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a10 ok10
def delta11 : ℕ := eval% countSpan primes 65536 2886747 262144
theorem ok11 : countSpan primes 65536 2886747 262144 = delta11 := by decide +kernel
def v12 := v11+delta11
theorem a12 : Nat.count Nat.Prime 3148891 = v12 :=
  extend_count (lo:=2886747) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a11 ok11
def delta12 : ℕ := eval% countSpan primes 65536 3148891 262144
theorem ok12 : countSpan primes 65536 3148891 262144 = delta12 := by decide +kernel
def v13 := v12+delta12
theorem a13 : Nat.count Nat.Prime 3411035 = v13 :=
  extend_count (lo:=3148891) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a12 ok12
def delta13 : ℕ := eval% countSpan primes 65536 3411035 262144
theorem ok13 : countSpan primes 65536 3411035 262144 = delta13 := by decide +kernel
def v14 := v13+delta13
theorem a14 : Nat.count Nat.Prime 3673179 = v14 :=
  extend_count (lo:=3411035) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a13 ok13
def delta14 : ℕ := eval% countSpan primes 65536 3673179 262144
theorem ok14 : countSpan primes 65536 3673179 262144 = delta14 := by decide +kernel
def v15 := v14+delta14
theorem a15 : Nat.count Nat.Prime 3935323 = v15 :=
  extend_count (lo:=3673179) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a14 ok14
def delta15 : ℕ := eval% countSpan primes 65536 3935323 262144
theorem ok15 : countSpan primes 65536 3935323 262144 = delta15 := by decide +kernel
def v16 := v15+delta15
theorem a16 : Nat.count Nat.Prime 4197467 = v16 :=
  extend_count (lo:=3935323) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a15 ok15
def delta16 : ℕ := eval% countSpan primes 65536 4197467 262144
theorem ok16 : countSpan primes 65536 4197467 262144 = delta16 := by decide +kernel
def v17 := v16+delta16
theorem a17 : Nat.count Nat.Prime 4459611 = v17 :=
  extend_count (lo:=4197467) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a16 ok16
def delta17 : ℕ := eval% countSpan primes 65536 4459611 262144
theorem ok17 : countSpan primes 65536 4459611 262144 = delta17 := by decide +kernel
def v18 := v17+delta17
theorem a18 : Nat.count Nat.Prime 4721755 = v18 :=
  extend_count (lo:=4459611) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a17 ok17
def delta18 : ℕ := eval% countSpan primes 65536 4721755 262144
theorem ok18 : countSpan primes 65536 4721755 262144 = delta18 := by decide +kernel
def v19 := v18+delta18
theorem a19 : Nat.count Nat.Prime 4983899 = v19 :=
  extend_count (lo:=4721755) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a18 ok18
def delta19 : ℕ := eval% countSpan primes 65536 4983899 262144
theorem ok19 : countSpan primes 65536 4983899 262144 = delta19 := by decide +kernel
def v20 := v19+delta19
theorem a20 : Nat.count Nat.Prime 5246043 = v20 :=
  extend_count (lo:=4983899) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a19 ok19
def delta20 : ℕ := eval% countSpan primes 65536 5246043 262144
theorem ok20 : countSpan primes 65536 5246043 262144 = delta20 := by decide +kernel
def v21 := v20+delta20
theorem a21 : Nat.count Nat.Prime 5508187 = v21 :=
  extend_count (lo:=5246043) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a20 ok20
def delta21 : ℕ := eval% countSpan primes 65536 5508187 262144
theorem ok21 : countSpan primes 65536 5508187 262144 = delta21 := by decide +kernel
def v22 := v21+delta21
theorem a22 : Nat.count Nat.Prime 5770331 = v22 :=
  extend_count (lo:=5508187) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a21 ok21
def delta22 : ℕ := eval% countSpan primes 65536 5770331 262144
theorem ok22 : countSpan primes 65536 5770331 262144 = delta22 := by decide +kernel
def v23 := v22+delta22
theorem a23 : Nat.count Nat.Prime 6032475 = v23 :=
  extend_count (lo:=5770331) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a22 ok22
def delta23 : ℕ := eval% countSpan primes 65536 6032475 262144
theorem ok23 : countSpan primes 65536 6032475 262144 = delta23 := by decide +kernel
def v24 := v23+delta23
theorem a24 : Nat.count Nat.Prime 6294619 = v24 :=
  extend_count (lo:=6032475) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a23 ok23
def delta24 : ℕ := eval% countSpan primes 65536 6294619 262144
theorem ok24 : countSpan primes 65536 6294619 262144 = delta24 := by decide +kernel
def v25 := v24+delta24
theorem a25 : Nat.count Nat.Prime 6556763 = v25 :=
  extend_count (lo:=6294619) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a24 ok24
def delta25 : ℕ := eval% countSpan primes 65536 6556763 262144
theorem ok25 : countSpan primes 65536 6556763 262144 = delta25 := by decide +kernel
def v26 := v25+delta25
theorem a26 : Nat.count Nat.Prime 6818907 = v26 :=
  extend_count (lo:=6556763) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a25 ok25
def delta26 : ℕ := eval% countSpan primes 65536 6818907 262144
theorem ok26 : countSpan primes 65536 6818907 262144 = delta26 := by decide +kernel
def v27 := v26+delta26
theorem a27 : Nat.count Nat.Prime 7081051 = v27 :=
  extend_count (lo:=6818907) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a26 ok26
def delta27 : ℕ := eval% countSpan primes 65536 7081051 262144
theorem ok27 : countSpan primes 65536 7081051 262144 = delta27 := by decide +kernel
def v28 := v27+delta27
theorem a28 : Nat.count Nat.Prime 7343195 = v28 :=
  extend_count (lo:=7081051) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a27 ok27
def delta28 : ℕ := eval% countSpan primes 65536 7343195 262144
theorem ok28 : countSpan primes 65536 7343195 262144 = delta28 := by decide +kernel
def v29 := v28+delta28
theorem a29 : Nat.count Nat.Prime 7605339 = v29 :=
  extend_count (lo:=7343195) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a28 ok28
def delta29 : ℕ := eval% countSpan primes 65536 7605339 262144
theorem ok29 : countSpan primes 65536 7605339 262144 = delta29 := by decide +kernel
def v30 := v29+delta29
theorem a30 : Nat.count Nat.Prime 7867483 = v30 :=
  extend_count (lo:=7605339) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a29 ok29
def delta30 : ℕ := eval% countSpan primes 65536 7867483 262144
theorem ok30 : countSpan primes 65536 7867483 262144 = delta30 := by decide +kernel
def v31 := v30+delta30
theorem a31 : Nat.count Nat.Prime 8129627 = v31 :=
  extend_count (lo:=7867483) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a30 ok30
def delta31 : ℕ := eval% countSpan primes 65536 8129627 262144
theorem ok31 : countSpan primes 65536 8129627 262144 = delta31 := by decide +kernel
def v32 := v31+delta31
theorem a32 : Nat.count Nat.Prime 8391771 = v32 :=
  extend_count (lo:=8129627) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a31 ok31
def delta32 : ℕ := eval% countSpan primes 65536 8391771 262144
theorem ok32 : countSpan primes 65536 8391771 262144 = delta32 := by decide +kernel
def v33 := v32+delta32
theorem a33 : Nat.count Nat.Prime 8653915 = v33 :=
  extend_count (lo:=8391771) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a32 ok32
def delta33 : ℕ := eval% countSpan primes 65536 8653915 262144
theorem ok33 : countSpan primes 65536 8653915 262144 = delta33 := by decide +kernel
def v34 := v33+delta33
theorem a34 : Nat.count Nat.Prime 8916059 = v34 :=
  extend_count (lo:=8653915) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a33 ok33
def delta34 : ℕ := eval% countSpan primes 65536 8916059 262144
theorem ok34 : countSpan primes 65536 8916059 262144 = delta34 := by decide +kernel
def v35 := v34+delta34
theorem a35 : Nat.count Nat.Prime 9178203 = v35 :=
  extend_count (lo:=8916059) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a34 ok34
def delta35 : ℕ := eval% countSpan primes 65536 9178203 262144
theorem ok35 : countSpan primes 65536 9178203 262144 = delta35 := by decide +kernel
def v36 := v35+delta35
theorem a36 : Nat.count Nat.Prime 9440347 = v36 :=
  extend_count (lo:=9178203) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a35 ok35
def delta36 : ℕ := eval% countSpan primes 65536 9440347 262144
theorem ok36 : countSpan primes 65536 9440347 262144 = delta36 := by decide +kernel
def v37 := v36+delta36
theorem a37 : Nat.count Nat.Prime 9702491 = v37 :=
  extend_count (lo:=9440347) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a36 ok36
def delta37 : ℕ := eval% countSpan primes 65536 9702491 262144
theorem ok37 : countSpan primes 65536 9702491 262144 = delta37 := by decide +kernel
def v38 := v37+delta37
theorem a38 : Nat.count Nat.Prime 9964635 = v38 :=
  extend_count (lo:=9702491) (len:=262144) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a37 ok37
def delta38 : ℕ := eval% countSpan primes 65536 9964635 35365
theorem ok38 : countSpan primes 65536 9964635 35365 = delta38 := by decide +kernel
def v39 := v38+delta38
theorem a39 : Nat.count Nat.Prime 10000000 = v39 :=
  extend_count (lo:=9964635) (len:=35365) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a38 ok38
theorem certified : Firoozbakht.below 7 = Firoozbakht.tabulated 7 :=
  (congrArg (Nat.count Nat.Prime) (by decide : 10^7=10000000)).trans (a39.trans (by decide +kernel))
end FiroozCount.Decimal7
#print axioms FiroozCount.Decimal7.certified
