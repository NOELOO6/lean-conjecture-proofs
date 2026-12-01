import Span
import DecadeTable
import Mathlib.Tactic.Eval
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Decimal8
def primes : List ℕ := eval% fastList 9999
theorem list_ok : primes = listPrimes 9999 := (show primes = fastList 9999 by decide +kernel).trans (fastList_spec _)
def v0 : ℕ := eval% primes.length
theorem a0 : Nat.count Nat.Prime 10000 = v0 :=
  (starting (by decide) list_ok).trans (by decide +kernel)
def delta0 : ℕ := eval% countSpan primes 131072 10000 393216
theorem ok0 : countSpan primes 131072 10000 393216 = delta0 := by decide +kernel
def v1 := v0+delta0
theorem a1 : Nat.count Nat.Prime 403216 = v1 :=
  extend_count (lo:=10000) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a0 ok0
def delta1 : ℕ := eval% countSpan primes 131072 403216 393216
theorem ok1 : countSpan primes 131072 403216 393216 = delta1 := by decide +kernel
def v2 := v1+delta1
theorem a2 : Nat.count Nat.Prime 796432 = v2 :=
  extend_count (lo:=403216) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a1 ok1
def delta2 : ℕ := eval% countSpan primes 131072 796432 393216
theorem ok2 : countSpan primes 131072 796432 393216 = delta2 := by decide +kernel
def v3 := v2+delta2
theorem a3 : Nat.count Nat.Prime 1189648 = v3 :=
  extend_count (lo:=796432) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a2 ok2
def delta3 : ℕ := eval% countSpan primes 131072 1189648 393216
theorem ok3 : countSpan primes 131072 1189648 393216 = delta3 := by decide +kernel
def v4 := v3+delta3
theorem a4 : Nat.count Nat.Prime 1582864 = v4 :=
  extend_count (lo:=1189648) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a3 ok3
def delta4 : ℕ := eval% countSpan primes 131072 1582864 393216
theorem ok4 : countSpan primes 131072 1582864 393216 = delta4 := by decide +kernel
def v5 := v4+delta4
theorem a5 : Nat.count Nat.Prime 1976080 = v5 :=
  extend_count (lo:=1582864) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a4 ok4
def delta5 : ℕ := eval% countSpan primes 131072 1976080 393216
theorem ok5 : countSpan primes 131072 1976080 393216 = delta5 := by decide +kernel
def v6 := v5+delta5
theorem a6 : Nat.count Nat.Prime 2369296 = v6 :=
  extend_count (lo:=1976080) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a5 ok5
def delta6 : ℕ := eval% countSpan primes 131072 2369296 393216
theorem ok6 : countSpan primes 131072 2369296 393216 = delta6 := by decide +kernel
def v7 := v6+delta6
theorem a7 : Nat.count Nat.Prime 2762512 = v7 :=
  extend_count (lo:=2369296) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a6 ok6
def delta7 : ℕ := eval% countSpan primes 131072 2762512 393216
theorem ok7 : countSpan primes 131072 2762512 393216 = delta7 := by decide +kernel
def v8 := v7+delta7
theorem a8 : Nat.count Nat.Prime 3155728 = v8 :=
  extend_count (lo:=2762512) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a7 ok7
def delta8 : ℕ := eval% countSpan primes 131072 3155728 393216
theorem ok8 : countSpan primes 131072 3155728 393216 = delta8 := by decide +kernel
def v9 := v8+delta8
theorem a9 : Nat.count Nat.Prime 3548944 = v9 :=
  extend_count (lo:=3155728) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a8 ok8
def delta9 : ℕ := eval% countSpan primes 131072 3548944 393216
theorem ok9 : countSpan primes 131072 3548944 393216 = delta9 := by decide +kernel
def v10 := v9+delta9
theorem a10 : Nat.count Nat.Prime 3942160 = v10 :=
  extend_count (lo:=3548944) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a9 ok9
def delta10 : ℕ := eval% countSpan primes 131072 3942160 393216
theorem ok10 : countSpan primes 131072 3942160 393216 = delta10 := by decide +kernel
def v11 := v10+delta10
theorem a11 : Nat.count Nat.Prime 4335376 = v11 :=
  extend_count (lo:=3942160) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a10 ok10
def delta11 : ℕ := eval% countSpan primes 131072 4335376 393216
theorem ok11 : countSpan primes 131072 4335376 393216 = delta11 := by decide +kernel
def v12 := v11+delta11
theorem a12 : Nat.count Nat.Prime 4728592 = v12 :=
  extend_count (lo:=4335376) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a11 ok11
def delta12 : ℕ := eval% countSpan primes 131072 4728592 393216
theorem ok12 : countSpan primes 131072 4728592 393216 = delta12 := by decide +kernel
def v13 := v12+delta12
theorem a13 : Nat.count Nat.Prime 5121808 = v13 :=
  extend_count (lo:=4728592) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a12 ok12
def delta13 : ℕ := eval% countSpan primes 131072 5121808 393216
theorem ok13 : countSpan primes 131072 5121808 393216 = delta13 := by decide +kernel
def v14 := v13+delta13
theorem a14 : Nat.count Nat.Prime 5515024 = v14 :=
  extend_count (lo:=5121808) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a13 ok13
def delta14 : ℕ := eval% countSpan primes 131072 5515024 393216
theorem ok14 : countSpan primes 131072 5515024 393216 = delta14 := by decide +kernel
def v15 := v14+delta14
theorem a15 : Nat.count Nat.Prime 5908240 = v15 :=
  extend_count (lo:=5515024) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a14 ok14
def delta15 : ℕ := eval% countSpan primes 131072 5908240 393216
theorem ok15 : countSpan primes 131072 5908240 393216 = delta15 := by decide +kernel
def v16 := v15+delta15
theorem a16 : Nat.count Nat.Prime 6301456 = v16 :=
  extend_count (lo:=5908240) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a15 ok15
def delta16 : ℕ := eval% countSpan primes 131072 6301456 393216
theorem ok16 : countSpan primes 131072 6301456 393216 = delta16 := by decide +kernel
def v17 := v16+delta16
theorem a17 : Nat.count Nat.Prime 6694672 = v17 :=
  extend_count (lo:=6301456) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a16 ok16
def delta17 : ℕ := eval% countSpan primes 131072 6694672 393216
theorem ok17 : countSpan primes 131072 6694672 393216 = delta17 := by decide +kernel
def v18 := v17+delta17
theorem a18 : Nat.count Nat.Prime 7087888 = v18 :=
  extend_count (lo:=6694672) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a17 ok17
def delta18 : ℕ := eval% countSpan primes 131072 7087888 393216
theorem ok18 : countSpan primes 131072 7087888 393216 = delta18 := by decide +kernel
def v19 := v18+delta18
theorem a19 : Nat.count Nat.Prime 7481104 = v19 :=
  extend_count (lo:=7087888) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a18 ok18
def delta19 : ℕ := eval% countSpan primes 131072 7481104 393216
theorem ok19 : countSpan primes 131072 7481104 393216 = delta19 := by decide +kernel
def v20 := v19+delta19
theorem a20 : Nat.count Nat.Prime 7874320 = v20 :=
  extend_count (lo:=7481104) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a19 ok19
def delta20 : ℕ := eval% countSpan primes 131072 7874320 393216
theorem ok20 : countSpan primes 131072 7874320 393216 = delta20 := by decide +kernel
def v21 := v20+delta20
theorem a21 : Nat.count Nat.Prime 8267536 = v21 :=
  extend_count (lo:=7874320) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a20 ok20
def delta21 : ℕ := eval% countSpan primes 131072 8267536 393216
theorem ok21 : countSpan primes 131072 8267536 393216 = delta21 := by decide +kernel
def v22 := v21+delta21
theorem a22 : Nat.count Nat.Prime 8660752 = v22 :=
  extend_count (lo:=8267536) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a21 ok21
def delta22 : ℕ := eval% countSpan primes 131072 8660752 393216
theorem ok22 : countSpan primes 131072 8660752 393216 = delta22 := by decide +kernel
def v23 := v22+delta22
theorem a23 : Nat.count Nat.Prime 9053968 = v23 :=
  extend_count (lo:=8660752) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a22 ok22
def delta23 : ℕ := eval% countSpan primes 131072 9053968 393216
theorem ok23 : countSpan primes 131072 9053968 393216 = delta23 := by decide +kernel
def v24 := v23+delta23
theorem a24 : Nat.count Nat.Prime 9447184 = v24 :=
  extend_count (lo:=9053968) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a23 ok23
def delta24 : ℕ := eval% countSpan primes 131072 9447184 393216
theorem ok24 : countSpan primes 131072 9447184 393216 = delta24 := by decide +kernel
def v25 := v24+delta24
theorem a25 : Nat.count Nat.Prime 9840400 = v25 :=
  extend_count (lo:=9447184) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a24 ok24
def delta25 : ℕ := eval% countSpan primes 131072 9840400 393216
theorem ok25 : countSpan primes 131072 9840400 393216 = delta25 := by decide +kernel
def v26 := v25+delta25
theorem a26 : Nat.count Nat.Prime 10233616 = v26 :=
  extend_count (lo:=9840400) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a25 ok25
def delta26 : ℕ := eval% countSpan primes 131072 10233616 393216
theorem ok26 : countSpan primes 131072 10233616 393216 = delta26 := by decide +kernel
def v27 := v26+delta26
theorem a27 : Nat.count Nat.Prime 10626832 = v27 :=
  extend_count (lo:=10233616) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a26 ok26
def delta27 : ℕ := eval% countSpan primes 131072 10626832 393216
theorem ok27 : countSpan primes 131072 10626832 393216 = delta27 := by decide +kernel
def v28 := v27+delta27
theorem a28 : Nat.count Nat.Prime 11020048 = v28 :=
  extend_count (lo:=10626832) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a27 ok27
def delta28 : ℕ := eval% countSpan primes 131072 11020048 393216
theorem ok28 : countSpan primes 131072 11020048 393216 = delta28 := by decide +kernel
def v29 := v28+delta28
theorem a29 : Nat.count Nat.Prime 11413264 = v29 :=
  extend_count (lo:=11020048) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a28 ok28
def delta29 : ℕ := eval% countSpan primes 131072 11413264 393216
theorem ok29 : countSpan primes 131072 11413264 393216 = delta29 := by decide +kernel
def v30 := v29+delta29
theorem a30 : Nat.count Nat.Prime 11806480 = v30 :=
  extend_count (lo:=11413264) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a29 ok29
def delta30 : ℕ := eval% countSpan primes 131072 11806480 393216
theorem ok30 : countSpan primes 131072 11806480 393216 = delta30 := by decide +kernel
def v31 := v30+delta30
theorem a31 : Nat.count Nat.Prime 12199696 = v31 :=
  extend_count (lo:=11806480) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a30 ok30
def delta31 : ℕ := eval% countSpan primes 131072 12199696 393216
theorem ok31 : countSpan primes 131072 12199696 393216 = delta31 := by decide +kernel
def v32 := v31+delta31
theorem a32 : Nat.count Nat.Prime 12592912 = v32 :=
  extend_count (lo:=12199696) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a31 ok31
def delta32 : ℕ := eval% countSpan primes 131072 12592912 393216
theorem ok32 : countSpan primes 131072 12592912 393216 = delta32 := by decide +kernel
def v33 := v32+delta32
theorem a33 : Nat.count Nat.Prime 12986128 = v33 :=
  extend_count (lo:=12592912) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a32 ok32
def delta33 : ℕ := eval% countSpan primes 131072 12986128 393216
theorem ok33 : countSpan primes 131072 12986128 393216 = delta33 := by decide +kernel
def v34 := v33+delta33
theorem a34 : Nat.count Nat.Prime 13379344 = v34 :=
  extend_count (lo:=12986128) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a33 ok33
def delta34 : ℕ := eval% countSpan primes 131072 13379344 393216
theorem ok34 : countSpan primes 131072 13379344 393216 = delta34 := by decide +kernel
def v35 := v34+delta34
theorem a35 : Nat.count Nat.Prime 13772560 = v35 :=
  extend_count (lo:=13379344) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a34 ok34
def delta35 : ℕ := eval% countSpan primes 131072 13772560 393216
theorem ok35 : countSpan primes 131072 13772560 393216 = delta35 := by decide +kernel
def v36 := v35+delta35
theorem a36 : Nat.count Nat.Prime 14165776 = v36 :=
  extend_count (lo:=13772560) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a35 ok35
def delta36 : ℕ := eval% countSpan primes 131072 14165776 393216
theorem ok36 : countSpan primes 131072 14165776 393216 = delta36 := by decide +kernel
def v37 := v36+delta36
theorem a37 : Nat.count Nat.Prime 14558992 = v37 :=
  extend_count (lo:=14165776) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a36 ok36
def delta37 : ℕ := eval% countSpan primes 131072 14558992 393216
theorem ok37 : countSpan primes 131072 14558992 393216 = delta37 := by decide +kernel
def v38 := v37+delta37
theorem a38 : Nat.count Nat.Prime 14952208 = v38 :=
  extend_count (lo:=14558992) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a37 ok37
def delta38 : ℕ := eval% countSpan primes 131072 14952208 393216
theorem ok38 : countSpan primes 131072 14952208 393216 = delta38 := by decide +kernel
def v39 := v38+delta38
theorem a39 : Nat.count Nat.Prime 15345424 = v39 :=
  extend_count (lo:=14952208) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a38 ok38
def delta39 : ℕ := eval% countSpan primes 131072 15345424 393216
theorem ok39 : countSpan primes 131072 15345424 393216 = delta39 := by decide +kernel
def v40 := v39+delta39
theorem a40 : Nat.count Nat.Prime 15738640 = v40 :=
  extend_count (lo:=15345424) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a39 ok39
def delta40 : ℕ := eval% countSpan primes 131072 15738640 393216
theorem ok40 : countSpan primes 131072 15738640 393216 = delta40 := by decide +kernel
def v41 := v40+delta40
theorem a41 : Nat.count Nat.Prime 16131856 = v41 :=
  extend_count (lo:=15738640) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a40 ok40
def delta41 : ℕ := eval% countSpan primes 131072 16131856 393216
theorem ok41 : countSpan primes 131072 16131856 393216 = delta41 := by decide +kernel
def v42 := v41+delta41
theorem a42 : Nat.count Nat.Prime 16525072 = v42 :=
  extend_count (lo:=16131856) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a41 ok41
def delta42 : ℕ := eval% countSpan primes 131072 16525072 393216
theorem ok42 : countSpan primes 131072 16525072 393216 = delta42 := by decide +kernel
def v43 := v42+delta42
theorem a43 : Nat.count Nat.Prime 16918288 = v43 :=
  extend_count (lo:=16525072) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a42 ok42
def delta43 : ℕ := eval% countSpan primes 131072 16918288 393216
theorem ok43 : countSpan primes 131072 16918288 393216 = delta43 := by decide +kernel
def v44 := v43+delta43
theorem a44 : Nat.count Nat.Prime 17311504 = v44 :=
  extend_count (lo:=16918288) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a43 ok43
def delta44 : ℕ := eval% countSpan primes 131072 17311504 393216
theorem ok44 : countSpan primes 131072 17311504 393216 = delta44 := by decide +kernel
def v45 := v44+delta44
theorem a45 : Nat.count Nat.Prime 17704720 = v45 :=
  extend_count (lo:=17311504) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a44 ok44
def delta45 : ℕ := eval% countSpan primes 131072 17704720 393216
theorem ok45 : countSpan primes 131072 17704720 393216 = delta45 := by decide +kernel
def v46 := v45+delta45
theorem a46 : Nat.count Nat.Prime 18097936 = v46 :=
  extend_count (lo:=17704720) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a45 ok45
def delta46 : ℕ := eval% countSpan primes 131072 18097936 393216
theorem ok46 : countSpan primes 131072 18097936 393216 = delta46 := by decide +kernel
def v47 := v46+delta46
theorem a47 : Nat.count Nat.Prime 18491152 = v47 :=
  extend_count (lo:=18097936) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a46 ok46
def delta47 : ℕ := eval% countSpan primes 131072 18491152 393216
theorem ok47 : countSpan primes 131072 18491152 393216 = delta47 := by decide +kernel
def v48 := v47+delta47
theorem a48 : Nat.count Nat.Prime 18884368 = v48 :=
  extend_count (lo:=18491152) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a47 ok47
def delta48 : ℕ := eval% countSpan primes 131072 18884368 393216
theorem ok48 : countSpan primes 131072 18884368 393216 = delta48 := by decide +kernel
def v49 := v48+delta48
theorem a49 : Nat.count Nat.Prime 19277584 = v49 :=
  extend_count (lo:=18884368) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a48 ok48
def delta49 : ℕ := eval% countSpan primes 131072 19277584 393216
theorem ok49 : countSpan primes 131072 19277584 393216 = delta49 := by decide +kernel
def v50 := v49+delta49
theorem a50 : Nat.count Nat.Prime 19670800 = v50 :=
  extend_count (lo:=19277584) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a49 ok49
def delta50 : ℕ := eval% countSpan primes 131072 19670800 393216
theorem ok50 : countSpan primes 131072 19670800 393216 = delta50 := by decide +kernel
def v51 := v50+delta50
theorem a51 : Nat.count Nat.Prime 20064016 = v51 :=
  extend_count (lo:=19670800) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a50 ok50
def delta51 : ℕ := eval% countSpan primes 131072 20064016 393216
theorem ok51 : countSpan primes 131072 20064016 393216 = delta51 := by decide +kernel
def v52 := v51+delta51
theorem a52 : Nat.count Nat.Prime 20457232 = v52 :=
  extend_count (lo:=20064016) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a51 ok51
def delta52 : ℕ := eval% countSpan primes 131072 20457232 393216
theorem ok52 : countSpan primes 131072 20457232 393216 = delta52 := by decide +kernel
def v53 := v52+delta52
theorem a53 : Nat.count Nat.Prime 20850448 = v53 :=
  extend_count (lo:=20457232) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a52 ok52
def delta53 : ℕ := eval% countSpan primes 131072 20850448 393216
theorem ok53 : countSpan primes 131072 20850448 393216 = delta53 := by decide +kernel
def v54 := v53+delta53
theorem a54 : Nat.count Nat.Prime 21243664 = v54 :=
  extend_count (lo:=20850448) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a53 ok53
def delta54 : ℕ := eval% countSpan primes 131072 21243664 393216
theorem ok54 : countSpan primes 131072 21243664 393216 = delta54 := by decide +kernel
def v55 := v54+delta54
theorem a55 : Nat.count Nat.Prime 21636880 = v55 :=
  extend_count (lo:=21243664) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a54 ok54
def delta55 : ℕ := eval% countSpan primes 131072 21636880 393216
theorem ok55 : countSpan primes 131072 21636880 393216 = delta55 := by decide +kernel
def v56 := v55+delta55
theorem a56 : Nat.count Nat.Prime 22030096 = v56 :=
  extend_count (lo:=21636880) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a55 ok55
def delta56 : ℕ := eval% countSpan primes 131072 22030096 393216
theorem ok56 : countSpan primes 131072 22030096 393216 = delta56 := by decide +kernel
def v57 := v56+delta56
theorem a57 : Nat.count Nat.Prime 22423312 = v57 :=
  extend_count (lo:=22030096) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a56 ok56
def delta57 : ℕ := eval% countSpan primes 131072 22423312 393216
theorem ok57 : countSpan primes 131072 22423312 393216 = delta57 := by decide +kernel
def v58 := v57+delta57
theorem a58 : Nat.count Nat.Prime 22816528 = v58 :=
  extend_count (lo:=22423312) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a57 ok57
def delta58 : ℕ := eval% countSpan primes 131072 22816528 393216
theorem ok58 : countSpan primes 131072 22816528 393216 = delta58 := by decide +kernel
def v59 := v58+delta58
theorem a59 : Nat.count Nat.Prime 23209744 = v59 :=
  extend_count (lo:=22816528) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a58 ok58
def delta59 : ℕ := eval% countSpan primes 131072 23209744 393216
theorem ok59 : countSpan primes 131072 23209744 393216 = delta59 := by decide +kernel
def v60 := v59+delta59
theorem a60 : Nat.count Nat.Prime 23602960 = v60 :=
  extend_count (lo:=23209744) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a59 ok59
def delta60 : ℕ := eval% countSpan primes 131072 23602960 393216
theorem ok60 : countSpan primes 131072 23602960 393216 = delta60 := by decide +kernel
def v61 := v60+delta60
theorem a61 : Nat.count Nat.Prime 23996176 = v61 :=
  extend_count (lo:=23602960) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a60 ok60
def delta61 : ℕ := eval% countSpan primes 131072 23996176 393216
theorem ok61 : countSpan primes 131072 23996176 393216 = delta61 := by decide +kernel
def v62 := v61+delta61
theorem a62 : Nat.count Nat.Prime 24389392 = v62 :=
  extend_count (lo:=23996176) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a61 ok61
def delta62 : ℕ := eval% countSpan primes 131072 24389392 393216
theorem ok62 : countSpan primes 131072 24389392 393216 = delta62 := by decide +kernel
def v63 := v62+delta62
theorem a63 : Nat.count Nat.Prime 24782608 = v63 :=
  extend_count (lo:=24389392) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a62 ok62
def delta63 : ℕ := eval% countSpan primes 131072 24782608 393216
theorem ok63 : countSpan primes 131072 24782608 393216 = delta63 := by decide +kernel
def v64 := v63+delta63
theorem a64 : Nat.count Nat.Prime 25175824 = v64 :=
  extend_count (lo:=24782608) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a63 ok63
def delta64 : ℕ := eval% countSpan primes 131072 25175824 393216
theorem ok64 : countSpan primes 131072 25175824 393216 = delta64 := by decide +kernel
def v65 := v64+delta64
theorem a65 : Nat.count Nat.Prime 25569040 = v65 :=
  extend_count (lo:=25175824) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a64 ok64
def delta65 : ℕ := eval% countSpan primes 131072 25569040 393216
theorem ok65 : countSpan primes 131072 25569040 393216 = delta65 := by decide +kernel
def v66 := v65+delta65
theorem a66 : Nat.count Nat.Prime 25962256 = v66 :=
  extend_count (lo:=25569040) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a65 ok65
def delta66 : ℕ := eval% countSpan primes 131072 25962256 393216
theorem ok66 : countSpan primes 131072 25962256 393216 = delta66 := by decide +kernel
def v67 := v66+delta66
theorem a67 : Nat.count Nat.Prime 26355472 = v67 :=
  extend_count (lo:=25962256) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a66 ok66
def delta67 : ℕ := eval% countSpan primes 131072 26355472 393216
theorem ok67 : countSpan primes 131072 26355472 393216 = delta67 := by decide +kernel
def v68 := v67+delta67
theorem a68 : Nat.count Nat.Prime 26748688 = v68 :=
  extend_count (lo:=26355472) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a67 ok67
def delta68 : ℕ := eval% countSpan primes 131072 26748688 393216
theorem ok68 : countSpan primes 131072 26748688 393216 = delta68 := by decide +kernel
def v69 := v68+delta68
theorem a69 : Nat.count Nat.Prime 27141904 = v69 :=
  extend_count (lo:=26748688) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a68 ok68
def delta69 : ℕ := eval% countSpan primes 131072 27141904 393216
theorem ok69 : countSpan primes 131072 27141904 393216 = delta69 := by decide +kernel
def v70 := v69+delta69
theorem a70 : Nat.count Nat.Prime 27535120 = v70 :=
  extend_count (lo:=27141904) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a69 ok69
def delta70 : ℕ := eval% countSpan primes 131072 27535120 393216
theorem ok70 : countSpan primes 131072 27535120 393216 = delta70 := by decide +kernel
def v71 := v70+delta70
theorem a71 : Nat.count Nat.Prime 27928336 = v71 :=
  extend_count (lo:=27535120) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a70 ok70
def delta71 : ℕ := eval% countSpan primes 131072 27928336 393216
theorem ok71 : countSpan primes 131072 27928336 393216 = delta71 := by decide +kernel
def v72 := v71+delta71
theorem a72 : Nat.count Nat.Prime 28321552 = v72 :=
  extend_count (lo:=27928336) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a71 ok71
def delta72 : ℕ := eval% countSpan primes 131072 28321552 393216
theorem ok72 : countSpan primes 131072 28321552 393216 = delta72 := by decide +kernel
def v73 := v72+delta72
theorem a73 : Nat.count Nat.Prime 28714768 = v73 :=
  extend_count (lo:=28321552) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a72 ok72
def delta73 : ℕ := eval% countSpan primes 131072 28714768 393216
theorem ok73 : countSpan primes 131072 28714768 393216 = delta73 := by decide +kernel
def v74 := v73+delta73
theorem a74 : Nat.count Nat.Prime 29107984 = v74 :=
  extend_count (lo:=28714768) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a73 ok73
def delta74 : ℕ := eval% countSpan primes 131072 29107984 393216
theorem ok74 : countSpan primes 131072 29107984 393216 = delta74 := by decide +kernel
def v75 := v74+delta74
theorem a75 : Nat.count Nat.Prime 29501200 = v75 :=
  extend_count (lo:=29107984) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a74 ok74
def delta75 : ℕ := eval% countSpan primes 131072 29501200 393216
theorem ok75 : countSpan primes 131072 29501200 393216 = delta75 := by decide +kernel
def v76 := v75+delta75
theorem a76 : Nat.count Nat.Prime 29894416 = v76 :=
  extend_count (lo:=29501200) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a75 ok75
def delta76 : ℕ := eval% countSpan primes 131072 29894416 393216
theorem ok76 : countSpan primes 131072 29894416 393216 = delta76 := by decide +kernel
def v77 := v76+delta76
theorem a77 : Nat.count Nat.Prime 30287632 = v77 :=
  extend_count (lo:=29894416) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a76 ok76
def delta77 : ℕ := eval% countSpan primes 131072 30287632 393216
theorem ok77 : countSpan primes 131072 30287632 393216 = delta77 := by decide +kernel
def v78 := v77+delta77
theorem a78 : Nat.count Nat.Prime 30680848 = v78 :=
  extend_count (lo:=30287632) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a77 ok77
def delta78 : ℕ := eval% countSpan primes 131072 30680848 393216
theorem ok78 : countSpan primes 131072 30680848 393216 = delta78 := by decide +kernel
def v79 := v78+delta78
theorem a79 : Nat.count Nat.Prime 31074064 = v79 :=
  extend_count (lo:=30680848) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a78 ok78
def delta79 : ℕ := eval% countSpan primes 131072 31074064 393216
theorem ok79 : countSpan primes 131072 31074064 393216 = delta79 := by decide +kernel
def v80 := v79+delta79
theorem a80 : Nat.count Nat.Prime 31467280 = v80 :=
  extend_count (lo:=31074064) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a79 ok79
def delta80 : ℕ := eval% countSpan primes 131072 31467280 393216
theorem ok80 : countSpan primes 131072 31467280 393216 = delta80 := by decide +kernel
def v81 := v80+delta80
theorem a81 : Nat.count Nat.Prime 31860496 = v81 :=
  extend_count (lo:=31467280) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a80 ok80
def delta81 : ℕ := eval% countSpan primes 131072 31860496 393216
theorem ok81 : countSpan primes 131072 31860496 393216 = delta81 := by decide +kernel
def v82 := v81+delta81
theorem a82 : Nat.count Nat.Prime 32253712 = v82 :=
  extend_count (lo:=31860496) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a81 ok81
def delta82 : ℕ := eval% countSpan primes 131072 32253712 393216
theorem ok82 : countSpan primes 131072 32253712 393216 = delta82 := by decide +kernel
def v83 := v82+delta82
theorem a83 : Nat.count Nat.Prime 32646928 = v83 :=
  extend_count (lo:=32253712) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a82 ok82
def delta83 : ℕ := eval% countSpan primes 131072 32646928 393216
theorem ok83 : countSpan primes 131072 32646928 393216 = delta83 := by decide +kernel
def v84 := v83+delta83
theorem a84 : Nat.count Nat.Prime 33040144 = v84 :=
  extend_count (lo:=32646928) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a83 ok83
def delta84 : ℕ := eval% countSpan primes 131072 33040144 393216
theorem ok84 : countSpan primes 131072 33040144 393216 = delta84 := by decide +kernel
def v85 := v84+delta84
theorem a85 : Nat.count Nat.Prime 33433360 = v85 :=
  extend_count (lo:=33040144) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a84 ok84
def delta85 : ℕ := eval% countSpan primes 131072 33433360 393216
theorem ok85 : countSpan primes 131072 33433360 393216 = delta85 := by decide +kernel
def v86 := v85+delta85
theorem a86 : Nat.count Nat.Prime 33826576 = v86 :=
  extend_count (lo:=33433360) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a85 ok85
def delta86 : ℕ := eval% countSpan primes 131072 33826576 393216
theorem ok86 : countSpan primes 131072 33826576 393216 = delta86 := by decide +kernel
def v87 := v86+delta86
theorem a87 : Nat.count Nat.Prime 34219792 = v87 :=
  extend_count (lo:=33826576) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a86 ok86
def delta87 : ℕ := eval% countSpan primes 131072 34219792 393216
theorem ok87 : countSpan primes 131072 34219792 393216 = delta87 := by decide +kernel
def v88 := v87+delta87
theorem a88 : Nat.count Nat.Prime 34613008 = v88 :=
  extend_count (lo:=34219792) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a87 ok87
def delta88 : ℕ := eval% countSpan primes 131072 34613008 393216
theorem ok88 : countSpan primes 131072 34613008 393216 = delta88 := by decide +kernel
def v89 := v88+delta88
theorem a89 : Nat.count Nat.Prime 35006224 = v89 :=
  extend_count (lo:=34613008) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a88 ok88
def delta89 : ℕ := eval% countSpan primes 131072 35006224 393216
theorem ok89 : countSpan primes 131072 35006224 393216 = delta89 := by decide +kernel
def v90 := v89+delta89
theorem a90 : Nat.count Nat.Prime 35399440 = v90 :=
  extend_count (lo:=35006224) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a89 ok89
def delta90 : ℕ := eval% countSpan primes 131072 35399440 393216
theorem ok90 : countSpan primes 131072 35399440 393216 = delta90 := by decide +kernel
def v91 := v90+delta90
theorem a91 : Nat.count Nat.Prime 35792656 = v91 :=
  extend_count (lo:=35399440) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a90 ok90
def delta91 : ℕ := eval% countSpan primes 131072 35792656 393216
theorem ok91 : countSpan primes 131072 35792656 393216 = delta91 := by decide +kernel
def v92 := v91+delta91
theorem a92 : Nat.count Nat.Prime 36185872 = v92 :=
  extend_count (lo:=35792656) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a91 ok91
def delta92 : ℕ := eval% countSpan primes 131072 36185872 393216
theorem ok92 : countSpan primes 131072 36185872 393216 = delta92 := by decide +kernel
def v93 := v92+delta92
theorem a93 : Nat.count Nat.Prime 36579088 = v93 :=
  extend_count (lo:=36185872) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a92 ok92
def delta93 : ℕ := eval% countSpan primes 131072 36579088 393216
theorem ok93 : countSpan primes 131072 36579088 393216 = delta93 := by decide +kernel
def v94 := v93+delta93
theorem a94 : Nat.count Nat.Prime 36972304 = v94 :=
  extend_count (lo:=36579088) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a93 ok93
def delta94 : ℕ := eval% countSpan primes 131072 36972304 393216
theorem ok94 : countSpan primes 131072 36972304 393216 = delta94 := by decide +kernel
def v95 := v94+delta94
theorem a95 : Nat.count Nat.Prime 37365520 = v95 :=
  extend_count (lo:=36972304) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a94 ok94
def delta95 : ℕ := eval% countSpan primes 131072 37365520 393216
theorem ok95 : countSpan primes 131072 37365520 393216 = delta95 := by decide +kernel
def v96 := v95+delta95
theorem a96 : Nat.count Nat.Prime 37758736 = v96 :=
  extend_count (lo:=37365520) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a95 ok95
def delta96 : ℕ := eval% countSpan primes 131072 37758736 393216
theorem ok96 : countSpan primes 131072 37758736 393216 = delta96 := by decide +kernel
def v97 := v96+delta96
theorem a97 : Nat.count Nat.Prime 38151952 = v97 :=
  extend_count (lo:=37758736) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a96 ok96
def delta97 : ℕ := eval% countSpan primes 131072 38151952 393216
theorem ok97 : countSpan primes 131072 38151952 393216 = delta97 := by decide +kernel
def v98 := v97+delta97
theorem a98 : Nat.count Nat.Prime 38545168 = v98 :=
  extend_count (lo:=38151952) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a97 ok97
def delta98 : ℕ := eval% countSpan primes 131072 38545168 393216
theorem ok98 : countSpan primes 131072 38545168 393216 = delta98 := by decide +kernel
def v99 := v98+delta98
theorem a99 : Nat.count Nat.Prime 38938384 = v99 :=
  extend_count (lo:=38545168) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a98 ok98
def delta99 : ℕ := eval% countSpan primes 131072 38938384 393216
theorem ok99 : countSpan primes 131072 38938384 393216 = delta99 := by decide +kernel
def v100 := v99+delta99
theorem a100 : Nat.count Nat.Prime 39331600 = v100 :=
  extend_count (lo:=38938384) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a99 ok99
def delta100 : ℕ := eval% countSpan primes 131072 39331600 393216
theorem ok100 : countSpan primes 131072 39331600 393216 = delta100 := by decide +kernel
def v101 := v100+delta100
theorem a101 : Nat.count Nat.Prime 39724816 = v101 :=
  extend_count (lo:=39331600) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a100 ok100
def delta101 : ℕ := eval% countSpan primes 131072 39724816 393216
theorem ok101 : countSpan primes 131072 39724816 393216 = delta101 := by decide +kernel
def v102 := v101+delta101
theorem a102 : Nat.count Nat.Prime 40118032 = v102 :=
  extend_count (lo:=39724816) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a101 ok101
def delta102 : ℕ := eval% countSpan primes 131072 40118032 393216
theorem ok102 : countSpan primes 131072 40118032 393216 = delta102 := by decide +kernel
def v103 := v102+delta102
theorem a103 : Nat.count Nat.Prime 40511248 = v103 :=
  extend_count (lo:=40118032) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a102 ok102
def delta103 : ℕ := eval% countSpan primes 131072 40511248 393216
theorem ok103 : countSpan primes 131072 40511248 393216 = delta103 := by decide +kernel
def v104 := v103+delta103
theorem a104 : Nat.count Nat.Prime 40904464 = v104 :=
  extend_count (lo:=40511248) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a103 ok103
def delta104 : ℕ := eval% countSpan primes 131072 40904464 393216
theorem ok104 : countSpan primes 131072 40904464 393216 = delta104 := by decide +kernel
def v105 := v104+delta104
theorem a105 : Nat.count Nat.Prime 41297680 = v105 :=
  extend_count (lo:=40904464) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a104 ok104
def delta105 : ℕ := eval% countSpan primes 131072 41297680 393216
theorem ok105 : countSpan primes 131072 41297680 393216 = delta105 := by decide +kernel
def v106 := v105+delta105
theorem a106 : Nat.count Nat.Prime 41690896 = v106 :=
  extend_count (lo:=41297680) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a105 ok105
def delta106 : ℕ := eval% countSpan primes 131072 41690896 393216
theorem ok106 : countSpan primes 131072 41690896 393216 = delta106 := by decide +kernel
def v107 := v106+delta106
theorem a107 : Nat.count Nat.Prime 42084112 = v107 :=
  extend_count (lo:=41690896) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a106 ok106
def delta107 : ℕ := eval% countSpan primes 131072 42084112 393216
theorem ok107 : countSpan primes 131072 42084112 393216 = delta107 := by decide +kernel
def v108 := v107+delta107
theorem a108 : Nat.count Nat.Prime 42477328 = v108 :=
  extend_count (lo:=42084112) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a107 ok107
def delta108 : ℕ := eval% countSpan primes 131072 42477328 393216
theorem ok108 : countSpan primes 131072 42477328 393216 = delta108 := by decide +kernel
def v109 := v108+delta108
theorem a109 : Nat.count Nat.Prime 42870544 = v109 :=
  extend_count (lo:=42477328) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a108 ok108
def delta109 : ℕ := eval% countSpan primes 131072 42870544 393216
theorem ok109 : countSpan primes 131072 42870544 393216 = delta109 := by decide +kernel
def v110 := v109+delta109
theorem a110 : Nat.count Nat.Prime 43263760 = v110 :=
  extend_count (lo:=42870544) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a109 ok109
def delta110 : ℕ := eval% countSpan primes 131072 43263760 393216
theorem ok110 : countSpan primes 131072 43263760 393216 = delta110 := by decide +kernel
def v111 := v110+delta110
theorem a111 : Nat.count Nat.Prime 43656976 = v111 :=
  extend_count (lo:=43263760) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a110 ok110
def delta111 : ℕ := eval% countSpan primes 131072 43656976 393216
theorem ok111 : countSpan primes 131072 43656976 393216 = delta111 := by decide +kernel
def v112 := v111+delta111
theorem a112 : Nat.count Nat.Prime 44050192 = v112 :=
  extend_count (lo:=43656976) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a111 ok111
def delta112 : ℕ := eval% countSpan primes 131072 44050192 393216
theorem ok112 : countSpan primes 131072 44050192 393216 = delta112 := by decide +kernel
def v113 := v112+delta112
theorem a113 : Nat.count Nat.Prime 44443408 = v113 :=
  extend_count (lo:=44050192) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a112 ok112
def delta113 : ℕ := eval% countSpan primes 131072 44443408 393216
theorem ok113 : countSpan primes 131072 44443408 393216 = delta113 := by decide +kernel
def v114 := v113+delta113
theorem a114 : Nat.count Nat.Prime 44836624 = v114 :=
  extend_count (lo:=44443408) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a113 ok113
def delta114 : ℕ := eval% countSpan primes 131072 44836624 393216
theorem ok114 : countSpan primes 131072 44836624 393216 = delta114 := by decide +kernel
def v115 := v114+delta114
theorem a115 : Nat.count Nat.Prime 45229840 = v115 :=
  extend_count (lo:=44836624) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a114 ok114
def delta115 : ℕ := eval% countSpan primes 131072 45229840 393216
theorem ok115 : countSpan primes 131072 45229840 393216 = delta115 := by decide +kernel
def v116 := v115+delta115
theorem a116 : Nat.count Nat.Prime 45623056 = v116 :=
  extend_count (lo:=45229840) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a115 ok115
def delta116 : ℕ := eval% countSpan primes 131072 45623056 393216
theorem ok116 : countSpan primes 131072 45623056 393216 = delta116 := by decide +kernel
def v117 := v116+delta116
theorem a117 : Nat.count Nat.Prime 46016272 = v117 :=
  extend_count (lo:=45623056) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a116 ok116
def delta117 : ℕ := eval% countSpan primes 131072 46016272 393216
theorem ok117 : countSpan primes 131072 46016272 393216 = delta117 := by decide +kernel
def v118 := v117+delta117
theorem a118 : Nat.count Nat.Prime 46409488 = v118 :=
  extend_count (lo:=46016272) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a117 ok117
def delta118 : ℕ := eval% countSpan primes 131072 46409488 393216
theorem ok118 : countSpan primes 131072 46409488 393216 = delta118 := by decide +kernel
def v119 := v118+delta118
theorem a119 : Nat.count Nat.Prime 46802704 = v119 :=
  extend_count (lo:=46409488) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a118 ok118
def delta119 : ℕ := eval% countSpan primes 131072 46802704 393216
theorem ok119 : countSpan primes 131072 46802704 393216 = delta119 := by decide +kernel
def v120 := v119+delta119
theorem a120 : Nat.count Nat.Prime 47195920 = v120 :=
  extend_count (lo:=46802704) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a119 ok119
def delta120 : ℕ := eval% countSpan primes 131072 47195920 393216
theorem ok120 : countSpan primes 131072 47195920 393216 = delta120 := by decide +kernel
def v121 := v120+delta120
theorem a121 : Nat.count Nat.Prime 47589136 = v121 :=
  extend_count (lo:=47195920) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a120 ok120
def delta121 : ℕ := eval% countSpan primes 131072 47589136 393216
theorem ok121 : countSpan primes 131072 47589136 393216 = delta121 := by decide +kernel
def v122 := v121+delta121
theorem a122 : Nat.count Nat.Prime 47982352 = v122 :=
  extend_count (lo:=47589136) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a121 ok121
def delta122 : ℕ := eval% countSpan primes 131072 47982352 393216
theorem ok122 : countSpan primes 131072 47982352 393216 = delta122 := by decide +kernel
def v123 := v122+delta122
theorem a123 : Nat.count Nat.Prime 48375568 = v123 :=
  extend_count (lo:=47982352) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a122 ok122
def delta123 : ℕ := eval% countSpan primes 131072 48375568 393216
theorem ok123 : countSpan primes 131072 48375568 393216 = delta123 := by decide +kernel
def v124 := v123+delta123
theorem a124 : Nat.count Nat.Prime 48768784 = v124 :=
  extend_count (lo:=48375568) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a123 ok123
def delta124 : ℕ := eval% countSpan primes 131072 48768784 393216
theorem ok124 : countSpan primes 131072 48768784 393216 = delta124 := by decide +kernel
def v125 := v124+delta124
theorem a125 : Nat.count Nat.Prime 49162000 = v125 :=
  extend_count (lo:=48768784) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a124 ok124
def delta125 : ℕ := eval% countSpan primes 131072 49162000 393216
theorem ok125 : countSpan primes 131072 49162000 393216 = delta125 := by decide +kernel
def v126 := v125+delta125
theorem a126 : Nat.count Nat.Prime 49555216 = v126 :=
  extend_count (lo:=49162000) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a125 ok125
def delta126 : ℕ := eval% countSpan primes 131072 49555216 393216
theorem ok126 : countSpan primes 131072 49555216 393216 = delta126 := by decide +kernel
def v127 := v126+delta126
theorem a127 : Nat.count Nat.Prime 49948432 = v127 :=
  extend_count (lo:=49555216) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a126 ok126
def delta127 : ℕ := eval% countSpan primes 131072 49948432 393216
theorem ok127 : countSpan primes 131072 49948432 393216 = delta127 := by decide +kernel
def v128 := v127+delta127
theorem a128 : Nat.count Nat.Prime 50341648 = v128 :=
  extend_count (lo:=49948432) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a127 ok127
def delta128 : ℕ := eval% countSpan primes 131072 50341648 393216
theorem ok128 : countSpan primes 131072 50341648 393216 = delta128 := by decide +kernel
def v129 := v128+delta128
theorem a129 : Nat.count Nat.Prime 50734864 = v129 :=
  extend_count (lo:=50341648) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a128 ok128
def delta129 : ℕ := eval% countSpan primes 131072 50734864 393216
theorem ok129 : countSpan primes 131072 50734864 393216 = delta129 := by decide +kernel
def v130 := v129+delta129
theorem a130 : Nat.count Nat.Prime 51128080 = v130 :=
  extend_count (lo:=50734864) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a129 ok129
def delta130 : ℕ := eval% countSpan primes 131072 51128080 393216
theorem ok130 : countSpan primes 131072 51128080 393216 = delta130 := by decide +kernel
def v131 := v130+delta130
theorem a131 : Nat.count Nat.Prime 51521296 = v131 :=
  extend_count (lo:=51128080) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a130 ok130
def delta131 : ℕ := eval% countSpan primes 131072 51521296 393216
theorem ok131 : countSpan primes 131072 51521296 393216 = delta131 := by decide +kernel
def v132 := v131+delta131
theorem a132 : Nat.count Nat.Prime 51914512 = v132 :=
  extend_count (lo:=51521296) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a131 ok131
def delta132 : ℕ := eval% countSpan primes 131072 51914512 393216
theorem ok132 : countSpan primes 131072 51914512 393216 = delta132 := by decide +kernel
def v133 := v132+delta132
theorem a133 : Nat.count Nat.Prime 52307728 = v133 :=
  extend_count (lo:=51914512) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a132 ok132
def delta133 : ℕ := eval% countSpan primes 131072 52307728 393216
theorem ok133 : countSpan primes 131072 52307728 393216 = delta133 := by decide +kernel
def v134 := v133+delta133
theorem a134 : Nat.count Nat.Prime 52700944 = v134 :=
  extend_count (lo:=52307728) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a133 ok133
def delta134 : ℕ := eval% countSpan primes 131072 52700944 393216
theorem ok134 : countSpan primes 131072 52700944 393216 = delta134 := by decide +kernel
def v135 := v134+delta134
theorem a135 : Nat.count Nat.Prime 53094160 = v135 :=
  extend_count (lo:=52700944) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a134 ok134
def delta135 : ℕ := eval% countSpan primes 131072 53094160 393216
theorem ok135 : countSpan primes 131072 53094160 393216 = delta135 := by decide +kernel
def v136 := v135+delta135
theorem a136 : Nat.count Nat.Prime 53487376 = v136 :=
  extend_count (lo:=53094160) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a135 ok135
def delta136 : ℕ := eval% countSpan primes 131072 53487376 393216
theorem ok136 : countSpan primes 131072 53487376 393216 = delta136 := by decide +kernel
def v137 := v136+delta136
theorem a137 : Nat.count Nat.Prime 53880592 = v137 :=
  extend_count (lo:=53487376) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a136 ok136
def delta137 : ℕ := eval% countSpan primes 131072 53880592 393216
theorem ok137 : countSpan primes 131072 53880592 393216 = delta137 := by decide +kernel
def v138 := v137+delta137
theorem a138 : Nat.count Nat.Prime 54273808 = v138 :=
  extend_count (lo:=53880592) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a137 ok137
def delta138 : ℕ := eval% countSpan primes 131072 54273808 393216
theorem ok138 : countSpan primes 131072 54273808 393216 = delta138 := by decide +kernel
def v139 := v138+delta138
theorem a139 : Nat.count Nat.Prime 54667024 = v139 :=
  extend_count (lo:=54273808) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a138 ok138
def delta139 : ℕ := eval% countSpan primes 131072 54667024 393216
theorem ok139 : countSpan primes 131072 54667024 393216 = delta139 := by decide +kernel
def v140 := v139+delta139
theorem a140 : Nat.count Nat.Prime 55060240 = v140 :=
  extend_count (lo:=54667024) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a139 ok139
def delta140 : ℕ := eval% countSpan primes 131072 55060240 393216
theorem ok140 : countSpan primes 131072 55060240 393216 = delta140 := by decide +kernel
def v141 := v140+delta140
theorem a141 : Nat.count Nat.Prime 55453456 = v141 :=
  extend_count (lo:=55060240) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a140 ok140
def delta141 : ℕ := eval% countSpan primes 131072 55453456 393216
theorem ok141 : countSpan primes 131072 55453456 393216 = delta141 := by decide +kernel
def v142 := v141+delta141
theorem a142 : Nat.count Nat.Prime 55846672 = v142 :=
  extend_count (lo:=55453456) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a141 ok141
def delta142 : ℕ := eval% countSpan primes 131072 55846672 393216
theorem ok142 : countSpan primes 131072 55846672 393216 = delta142 := by decide +kernel
def v143 := v142+delta142
theorem a143 : Nat.count Nat.Prime 56239888 = v143 :=
  extend_count (lo:=55846672) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a142 ok142
def delta143 : ℕ := eval% countSpan primes 131072 56239888 393216
theorem ok143 : countSpan primes 131072 56239888 393216 = delta143 := by decide +kernel
def v144 := v143+delta143
theorem a144 : Nat.count Nat.Prime 56633104 = v144 :=
  extend_count (lo:=56239888) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a143 ok143
def delta144 : ℕ := eval% countSpan primes 131072 56633104 393216
theorem ok144 : countSpan primes 131072 56633104 393216 = delta144 := by decide +kernel
def v145 := v144+delta144
theorem a145 : Nat.count Nat.Prime 57026320 = v145 :=
  extend_count (lo:=56633104) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a144 ok144
def delta145 : ℕ := eval% countSpan primes 131072 57026320 393216
theorem ok145 : countSpan primes 131072 57026320 393216 = delta145 := by decide +kernel
def v146 := v145+delta145
theorem a146 : Nat.count Nat.Prime 57419536 = v146 :=
  extend_count (lo:=57026320) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a145 ok145
def delta146 : ℕ := eval% countSpan primes 131072 57419536 393216
theorem ok146 : countSpan primes 131072 57419536 393216 = delta146 := by decide +kernel
def v147 := v146+delta146
theorem a147 : Nat.count Nat.Prime 57812752 = v147 :=
  extend_count (lo:=57419536) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a146 ok146
def delta147 : ℕ := eval% countSpan primes 131072 57812752 393216
theorem ok147 : countSpan primes 131072 57812752 393216 = delta147 := by decide +kernel
def v148 := v147+delta147
theorem a148 : Nat.count Nat.Prime 58205968 = v148 :=
  extend_count (lo:=57812752) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a147 ok147
def delta148 : ℕ := eval% countSpan primes 131072 58205968 393216
theorem ok148 : countSpan primes 131072 58205968 393216 = delta148 := by decide +kernel
def v149 := v148+delta148
theorem a149 : Nat.count Nat.Prime 58599184 = v149 :=
  extend_count (lo:=58205968) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a148 ok148
def delta149 : ℕ := eval% countSpan primes 131072 58599184 393216
theorem ok149 : countSpan primes 131072 58599184 393216 = delta149 := by decide +kernel
def v150 := v149+delta149
theorem a150 : Nat.count Nat.Prime 58992400 = v150 :=
  extend_count (lo:=58599184) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a149 ok149
def delta150 : ℕ := eval% countSpan primes 131072 58992400 393216
theorem ok150 : countSpan primes 131072 58992400 393216 = delta150 := by decide +kernel
def v151 := v150+delta150
theorem a151 : Nat.count Nat.Prime 59385616 = v151 :=
  extend_count (lo:=58992400) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a150 ok150
def delta151 : ℕ := eval% countSpan primes 131072 59385616 393216
theorem ok151 : countSpan primes 131072 59385616 393216 = delta151 := by decide +kernel
def v152 := v151+delta151
theorem a152 : Nat.count Nat.Prime 59778832 = v152 :=
  extend_count (lo:=59385616) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a151 ok151
def delta152 : ℕ := eval% countSpan primes 131072 59778832 393216
theorem ok152 : countSpan primes 131072 59778832 393216 = delta152 := by decide +kernel
def v153 := v152+delta152
theorem a153 : Nat.count Nat.Prime 60172048 = v153 :=
  extend_count (lo:=59778832) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a152 ok152
def delta153 : ℕ := eval% countSpan primes 131072 60172048 393216
theorem ok153 : countSpan primes 131072 60172048 393216 = delta153 := by decide +kernel
def v154 := v153+delta153
theorem a154 : Nat.count Nat.Prime 60565264 = v154 :=
  extend_count (lo:=60172048) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a153 ok153
def delta154 : ℕ := eval% countSpan primes 131072 60565264 393216
theorem ok154 : countSpan primes 131072 60565264 393216 = delta154 := by decide +kernel
def v155 := v154+delta154
theorem a155 : Nat.count Nat.Prime 60958480 = v155 :=
  extend_count (lo:=60565264) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a154 ok154
def delta155 : ℕ := eval% countSpan primes 131072 60958480 393216
theorem ok155 : countSpan primes 131072 60958480 393216 = delta155 := by decide +kernel
def v156 := v155+delta155
theorem a156 : Nat.count Nat.Prime 61351696 = v156 :=
  extend_count (lo:=60958480) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a155 ok155
def delta156 : ℕ := eval% countSpan primes 131072 61351696 393216
theorem ok156 : countSpan primes 131072 61351696 393216 = delta156 := by decide +kernel
def v157 := v156+delta156
theorem a157 : Nat.count Nat.Prime 61744912 = v157 :=
  extend_count (lo:=61351696) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a156 ok156
def delta157 : ℕ := eval% countSpan primes 131072 61744912 393216
theorem ok157 : countSpan primes 131072 61744912 393216 = delta157 := by decide +kernel
def v158 := v157+delta157
theorem a158 : Nat.count Nat.Prime 62138128 = v158 :=
  extend_count (lo:=61744912) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a157 ok157
def delta158 : ℕ := eval% countSpan primes 131072 62138128 393216
theorem ok158 : countSpan primes 131072 62138128 393216 = delta158 := by decide +kernel
def v159 := v158+delta158
theorem a159 : Nat.count Nat.Prime 62531344 = v159 :=
  extend_count (lo:=62138128) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a158 ok158
def delta159 : ℕ := eval% countSpan primes 131072 62531344 393216
theorem ok159 : countSpan primes 131072 62531344 393216 = delta159 := by decide +kernel
def v160 := v159+delta159
theorem a160 : Nat.count Nat.Prime 62924560 = v160 :=
  extend_count (lo:=62531344) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a159 ok159
def delta160 : ℕ := eval% countSpan primes 131072 62924560 393216
theorem ok160 : countSpan primes 131072 62924560 393216 = delta160 := by decide +kernel
def v161 := v160+delta160
theorem a161 : Nat.count Nat.Prime 63317776 = v161 :=
  extend_count (lo:=62924560) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a160 ok160
def delta161 : ℕ := eval% countSpan primes 131072 63317776 393216
theorem ok161 : countSpan primes 131072 63317776 393216 = delta161 := by decide +kernel
def v162 := v161+delta161
theorem a162 : Nat.count Nat.Prime 63710992 = v162 :=
  extend_count (lo:=63317776) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a161 ok161
def delta162 : ℕ := eval% countSpan primes 131072 63710992 393216
theorem ok162 : countSpan primes 131072 63710992 393216 = delta162 := by decide +kernel
def v163 := v162+delta162
theorem a163 : Nat.count Nat.Prime 64104208 = v163 :=
  extend_count (lo:=63710992) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a162 ok162
def delta163 : ℕ := eval% countSpan primes 131072 64104208 393216
theorem ok163 : countSpan primes 131072 64104208 393216 = delta163 := by decide +kernel
def v164 := v163+delta163
theorem a164 : Nat.count Nat.Prime 64497424 = v164 :=
  extend_count (lo:=64104208) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a163 ok163
def delta164 : ℕ := eval% countSpan primes 131072 64497424 393216
theorem ok164 : countSpan primes 131072 64497424 393216 = delta164 := by decide +kernel
def v165 := v164+delta164
theorem a165 : Nat.count Nat.Prime 64890640 = v165 :=
  extend_count (lo:=64497424) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a164 ok164
def delta165 : ℕ := eval% countSpan primes 131072 64890640 393216
theorem ok165 : countSpan primes 131072 64890640 393216 = delta165 := by decide +kernel
def v166 := v165+delta165
theorem a166 : Nat.count Nat.Prime 65283856 = v166 :=
  extend_count (lo:=64890640) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a165 ok165
def delta166 : ℕ := eval% countSpan primes 131072 65283856 393216
theorem ok166 : countSpan primes 131072 65283856 393216 = delta166 := by decide +kernel
def v167 := v166+delta166
theorem a167 : Nat.count Nat.Prime 65677072 = v167 :=
  extend_count (lo:=65283856) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a166 ok166
def delta167 : ℕ := eval% countSpan primes 131072 65677072 393216
theorem ok167 : countSpan primes 131072 65677072 393216 = delta167 := by decide +kernel
def v168 := v167+delta167
theorem a168 : Nat.count Nat.Prime 66070288 = v168 :=
  extend_count (lo:=65677072) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a167 ok167
def delta168 : ℕ := eval% countSpan primes 131072 66070288 393216
theorem ok168 : countSpan primes 131072 66070288 393216 = delta168 := by decide +kernel
def v169 := v168+delta168
theorem a169 : Nat.count Nat.Prime 66463504 = v169 :=
  extend_count (lo:=66070288) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a168 ok168
def delta169 : ℕ := eval% countSpan primes 131072 66463504 393216
theorem ok169 : countSpan primes 131072 66463504 393216 = delta169 := by decide +kernel
def v170 := v169+delta169
theorem a170 : Nat.count Nat.Prime 66856720 = v170 :=
  extend_count (lo:=66463504) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a169 ok169
def delta170 : ℕ := eval% countSpan primes 131072 66856720 393216
theorem ok170 : countSpan primes 131072 66856720 393216 = delta170 := by decide +kernel
def v171 := v170+delta170
theorem a171 : Nat.count Nat.Prime 67249936 = v171 :=
  extend_count (lo:=66856720) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a170 ok170
def delta171 : ℕ := eval% countSpan primes 131072 67249936 393216
theorem ok171 : countSpan primes 131072 67249936 393216 = delta171 := by decide +kernel
def v172 := v171+delta171
theorem a172 : Nat.count Nat.Prime 67643152 = v172 :=
  extend_count (lo:=67249936) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a171 ok171
def delta172 : ℕ := eval% countSpan primes 131072 67643152 393216
theorem ok172 : countSpan primes 131072 67643152 393216 = delta172 := by decide +kernel
def v173 := v172+delta172
theorem a173 : Nat.count Nat.Prime 68036368 = v173 :=
  extend_count (lo:=67643152) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a172 ok172
def delta173 : ℕ := eval% countSpan primes 131072 68036368 393216
theorem ok173 : countSpan primes 131072 68036368 393216 = delta173 := by decide +kernel
def v174 := v173+delta173
theorem a174 : Nat.count Nat.Prime 68429584 = v174 :=
  extend_count (lo:=68036368) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a173 ok173
def delta174 : ℕ := eval% countSpan primes 131072 68429584 393216
theorem ok174 : countSpan primes 131072 68429584 393216 = delta174 := by decide +kernel
def v175 := v174+delta174
theorem a175 : Nat.count Nat.Prime 68822800 = v175 :=
  extend_count (lo:=68429584) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a174 ok174
def delta175 : ℕ := eval% countSpan primes 131072 68822800 393216
theorem ok175 : countSpan primes 131072 68822800 393216 = delta175 := by decide +kernel
def v176 := v175+delta175
theorem a176 : Nat.count Nat.Prime 69216016 = v176 :=
  extend_count (lo:=68822800) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a175 ok175
def delta176 : ℕ := eval% countSpan primes 131072 69216016 393216
theorem ok176 : countSpan primes 131072 69216016 393216 = delta176 := by decide +kernel
def v177 := v176+delta176
theorem a177 : Nat.count Nat.Prime 69609232 = v177 :=
  extend_count (lo:=69216016) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a176 ok176
def delta177 : ℕ := eval% countSpan primes 131072 69609232 393216
theorem ok177 : countSpan primes 131072 69609232 393216 = delta177 := by decide +kernel
def v178 := v177+delta177
theorem a178 : Nat.count Nat.Prime 70002448 = v178 :=
  extend_count (lo:=69609232) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a177 ok177
def delta178 : ℕ := eval% countSpan primes 131072 70002448 393216
theorem ok178 : countSpan primes 131072 70002448 393216 = delta178 := by decide +kernel
def v179 := v178+delta178
theorem a179 : Nat.count Nat.Prime 70395664 = v179 :=
  extend_count (lo:=70002448) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a178 ok178
def delta179 : ℕ := eval% countSpan primes 131072 70395664 393216
theorem ok179 : countSpan primes 131072 70395664 393216 = delta179 := by decide +kernel
def v180 := v179+delta179
theorem a180 : Nat.count Nat.Prime 70788880 = v180 :=
  extend_count (lo:=70395664) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a179 ok179
def delta180 : ℕ := eval% countSpan primes 131072 70788880 393216
theorem ok180 : countSpan primes 131072 70788880 393216 = delta180 := by decide +kernel
def v181 := v180+delta180
theorem a181 : Nat.count Nat.Prime 71182096 = v181 :=
  extend_count (lo:=70788880) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a180 ok180
def delta181 : ℕ := eval% countSpan primes 131072 71182096 393216
theorem ok181 : countSpan primes 131072 71182096 393216 = delta181 := by decide +kernel
def v182 := v181+delta181
theorem a182 : Nat.count Nat.Prime 71575312 = v182 :=
  extend_count (lo:=71182096) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a181 ok181
def delta182 : ℕ := eval% countSpan primes 131072 71575312 393216
theorem ok182 : countSpan primes 131072 71575312 393216 = delta182 := by decide +kernel
def v183 := v182+delta182
theorem a183 : Nat.count Nat.Prime 71968528 = v183 :=
  extend_count (lo:=71575312) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a182 ok182
def delta183 : ℕ := eval% countSpan primes 131072 71968528 393216
theorem ok183 : countSpan primes 131072 71968528 393216 = delta183 := by decide +kernel
def v184 := v183+delta183
theorem a184 : Nat.count Nat.Prime 72361744 = v184 :=
  extend_count (lo:=71968528) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a183 ok183
def delta184 : ℕ := eval% countSpan primes 131072 72361744 393216
theorem ok184 : countSpan primes 131072 72361744 393216 = delta184 := by decide +kernel
def v185 := v184+delta184
theorem a185 : Nat.count Nat.Prime 72754960 = v185 :=
  extend_count (lo:=72361744) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a184 ok184
def delta185 : ℕ := eval% countSpan primes 131072 72754960 393216
theorem ok185 : countSpan primes 131072 72754960 393216 = delta185 := by decide +kernel
def v186 := v185+delta185
theorem a186 : Nat.count Nat.Prime 73148176 = v186 :=
  extend_count (lo:=72754960) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a185 ok185
def delta186 : ℕ := eval% countSpan primes 131072 73148176 393216
theorem ok186 : countSpan primes 131072 73148176 393216 = delta186 := by decide +kernel
def v187 := v186+delta186
theorem a187 : Nat.count Nat.Prime 73541392 = v187 :=
  extend_count (lo:=73148176) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a186 ok186
def delta187 : ℕ := eval% countSpan primes 131072 73541392 393216
theorem ok187 : countSpan primes 131072 73541392 393216 = delta187 := by decide +kernel
def v188 := v187+delta187
theorem a188 : Nat.count Nat.Prime 73934608 = v188 :=
  extend_count (lo:=73541392) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a187 ok187
def delta188 : ℕ := eval% countSpan primes 131072 73934608 393216
theorem ok188 : countSpan primes 131072 73934608 393216 = delta188 := by decide +kernel
def v189 := v188+delta188
theorem a189 : Nat.count Nat.Prime 74327824 = v189 :=
  extend_count (lo:=73934608) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a188 ok188
def delta189 : ℕ := eval% countSpan primes 131072 74327824 393216
theorem ok189 : countSpan primes 131072 74327824 393216 = delta189 := by decide +kernel
def v190 := v189+delta189
theorem a190 : Nat.count Nat.Prime 74721040 = v190 :=
  extend_count (lo:=74327824) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a189 ok189
def delta190 : ℕ := eval% countSpan primes 131072 74721040 393216
theorem ok190 : countSpan primes 131072 74721040 393216 = delta190 := by decide +kernel
def v191 := v190+delta190
theorem a191 : Nat.count Nat.Prime 75114256 = v191 :=
  extend_count (lo:=74721040) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a190 ok190
def delta191 : ℕ := eval% countSpan primes 131072 75114256 393216
theorem ok191 : countSpan primes 131072 75114256 393216 = delta191 := by decide +kernel
def v192 := v191+delta191
theorem a192 : Nat.count Nat.Prime 75507472 = v192 :=
  extend_count (lo:=75114256) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a191 ok191
def delta192 : ℕ := eval% countSpan primes 131072 75507472 393216
theorem ok192 : countSpan primes 131072 75507472 393216 = delta192 := by decide +kernel
def v193 := v192+delta192
theorem a193 : Nat.count Nat.Prime 75900688 = v193 :=
  extend_count (lo:=75507472) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a192 ok192
def delta193 : ℕ := eval% countSpan primes 131072 75900688 393216
theorem ok193 : countSpan primes 131072 75900688 393216 = delta193 := by decide +kernel
def v194 := v193+delta193
theorem a194 : Nat.count Nat.Prime 76293904 = v194 :=
  extend_count (lo:=75900688) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a193 ok193
def delta194 : ℕ := eval% countSpan primes 131072 76293904 393216
theorem ok194 : countSpan primes 131072 76293904 393216 = delta194 := by decide +kernel
def v195 := v194+delta194
theorem a195 : Nat.count Nat.Prime 76687120 = v195 :=
  extend_count (lo:=76293904) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a194 ok194
def delta195 : ℕ := eval% countSpan primes 131072 76687120 393216
theorem ok195 : countSpan primes 131072 76687120 393216 = delta195 := by decide +kernel
def v196 := v195+delta195
theorem a196 : Nat.count Nat.Prime 77080336 = v196 :=
  extend_count (lo:=76687120) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a195 ok195
def delta196 : ℕ := eval% countSpan primes 131072 77080336 393216
theorem ok196 : countSpan primes 131072 77080336 393216 = delta196 := by decide +kernel
def v197 := v196+delta196
theorem a197 : Nat.count Nat.Prime 77473552 = v197 :=
  extend_count (lo:=77080336) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a196 ok196
def delta197 : ℕ := eval% countSpan primes 131072 77473552 393216
theorem ok197 : countSpan primes 131072 77473552 393216 = delta197 := by decide +kernel
def v198 := v197+delta197
theorem a198 : Nat.count Nat.Prime 77866768 = v198 :=
  extend_count (lo:=77473552) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a197 ok197
def delta198 : ℕ := eval% countSpan primes 131072 77866768 393216
theorem ok198 : countSpan primes 131072 77866768 393216 = delta198 := by decide +kernel
def v199 := v198+delta198
theorem a199 : Nat.count Nat.Prime 78259984 = v199 :=
  extend_count (lo:=77866768) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a198 ok198
def delta199 : ℕ := eval% countSpan primes 131072 78259984 393216
theorem ok199 : countSpan primes 131072 78259984 393216 = delta199 := by decide +kernel
def v200 := v199+delta199
theorem a200 : Nat.count Nat.Prime 78653200 = v200 :=
  extend_count (lo:=78259984) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a199 ok199
def delta200 : ℕ := eval% countSpan primes 131072 78653200 393216
theorem ok200 : countSpan primes 131072 78653200 393216 = delta200 := by decide +kernel
def v201 := v200+delta200
theorem a201 : Nat.count Nat.Prime 79046416 = v201 :=
  extend_count (lo:=78653200) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a200 ok200
def delta201 : ℕ := eval% countSpan primes 131072 79046416 393216
theorem ok201 : countSpan primes 131072 79046416 393216 = delta201 := by decide +kernel
def v202 := v201+delta201
theorem a202 : Nat.count Nat.Prime 79439632 = v202 :=
  extend_count (lo:=79046416) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a201 ok201
def delta202 : ℕ := eval% countSpan primes 131072 79439632 393216
theorem ok202 : countSpan primes 131072 79439632 393216 = delta202 := by decide +kernel
def v203 := v202+delta202
theorem a203 : Nat.count Nat.Prime 79832848 = v203 :=
  extend_count (lo:=79439632) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a202 ok202
def delta203 : ℕ := eval% countSpan primes 131072 79832848 393216
theorem ok203 : countSpan primes 131072 79832848 393216 = delta203 := by decide +kernel
def v204 := v203+delta203
theorem a204 : Nat.count Nat.Prime 80226064 = v204 :=
  extend_count (lo:=79832848) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a203 ok203
def delta204 : ℕ := eval% countSpan primes 131072 80226064 393216
theorem ok204 : countSpan primes 131072 80226064 393216 = delta204 := by decide +kernel
def v205 := v204+delta204
theorem a205 : Nat.count Nat.Prime 80619280 = v205 :=
  extend_count (lo:=80226064) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a204 ok204
def delta205 : ℕ := eval% countSpan primes 131072 80619280 393216
theorem ok205 : countSpan primes 131072 80619280 393216 = delta205 := by decide +kernel
def v206 := v205+delta205
theorem a206 : Nat.count Nat.Prime 81012496 = v206 :=
  extend_count (lo:=80619280) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a205 ok205
def delta206 : ℕ := eval% countSpan primes 131072 81012496 393216
theorem ok206 : countSpan primes 131072 81012496 393216 = delta206 := by decide +kernel
def v207 := v206+delta206
theorem a207 : Nat.count Nat.Prime 81405712 = v207 :=
  extend_count (lo:=81012496) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a206 ok206
def delta207 : ℕ := eval% countSpan primes 131072 81405712 393216
theorem ok207 : countSpan primes 131072 81405712 393216 = delta207 := by decide +kernel
def v208 := v207+delta207
theorem a208 : Nat.count Nat.Prime 81798928 = v208 :=
  extend_count (lo:=81405712) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a207 ok207
def delta208 : ℕ := eval% countSpan primes 131072 81798928 393216
theorem ok208 : countSpan primes 131072 81798928 393216 = delta208 := by decide +kernel
def v209 := v208+delta208
theorem a209 : Nat.count Nat.Prime 82192144 = v209 :=
  extend_count (lo:=81798928) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a208 ok208
def delta209 : ℕ := eval% countSpan primes 131072 82192144 393216
theorem ok209 : countSpan primes 131072 82192144 393216 = delta209 := by decide +kernel
def v210 := v209+delta209
theorem a210 : Nat.count Nat.Prime 82585360 = v210 :=
  extend_count (lo:=82192144) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a209 ok209
def delta210 : ℕ := eval% countSpan primes 131072 82585360 393216
theorem ok210 : countSpan primes 131072 82585360 393216 = delta210 := by decide +kernel
def v211 := v210+delta210
theorem a211 : Nat.count Nat.Prime 82978576 = v211 :=
  extend_count (lo:=82585360) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a210 ok210
def delta211 : ℕ := eval% countSpan primes 131072 82978576 393216
theorem ok211 : countSpan primes 131072 82978576 393216 = delta211 := by decide +kernel
def v212 := v211+delta211
theorem a212 : Nat.count Nat.Prime 83371792 = v212 :=
  extend_count (lo:=82978576) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a211 ok211
def delta212 : ℕ := eval% countSpan primes 131072 83371792 393216
theorem ok212 : countSpan primes 131072 83371792 393216 = delta212 := by decide +kernel
def v213 := v212+delta212
theorem a213 : Nat.count Nat.Prime 83765008 = v213 :=
  extend_count (lo:=83371792) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a212 ok212
def delta213 : ℕ := eval% countSpan primes 131072 83765008 393216
theorem ok213 : countSpan primes 131072 83765008 393216 = delta213 := by decide +kernel
def v214 := v213+delta213
theorem a214 : Nat.count Nat.Prime 84158224 = v214 :=
  extend_count (lo:=83765008) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a213 ok213
def delta214 : ℕ := eval% countSpan primes 131072 84158224 393216
theorem ok214 : countSpan primes 131072 84158224 393216 = delta214 := by decide +kernel
def v215 := v214+delta214
theorem a215 : Nat.count Nat.Prime 84551440 = v215 :=
  extend_count (lo:=84158224) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a214 ok214
def delta215 : ℕ := eval% countSpan primes 131072 84551440 393216
theorem ok215 : countSpan primes 131072 84551440 393216 = delta215 := by decide +kernel
def v216 := v215+delta215
theorem a216 : Nat.count Nat.Prime 84944656 = v216 :=
  extend_count (lo:=84551440) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a215 ok215
def delta216 : ℕ := eval% countSpan primes 131072 84944656 393216
theorem ok216 : countSpan primes 131072 84944656 393216 = delta216 := by decide +kernel
def v217 := v216+delta216
theorem a217 : Nat.count Nat.Prime 85337872 = v217 :=
  extend_count (lo:=84944656) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a216 ok216
def delta217 : ℕ := eval% countSpan primes 131072 85337872 393216
theorem ok217 : countSpan primes 131072 85337872 393216 = delta217 := by decide +kernel
def v218 := v217+delta217
theorem a218 : Nat.count Nat.Prime 85731088 = v218 :=
  extend_count (lo:=85337872) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a217 ok217
def delta218 : ℕ := eval% countSpan primes 131072 85731088 393216
theorem ok218 : countSpan primes 131072 85731088 393216 = delta218 := by decide +kernel
def v219 := v218+delta218
theorem a219 : Nat.count Nat.Prime 86124304 = v219 :=
  extend_count (lo:=85731088) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a218 ok218
def delta219 : ℕ := eval% countSpan primes 131072 86124304 393216
theorem ok219 : countSpan primes 131072 86124304 393216 = delta219 := by decide +kernel
def v220 := v219+delta219
theorem a220 : Nat.count Nat.Prime 86517520 = v220 :=
  extend_count (lo:=86124304) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a219 ok219
def delta220 : ℕ := eval% countSpan primes 131072 86517520 393216
theorem ok220 : countSpan primes 131072 86517520 393216 = delta220 := by decide +kernel
def v221 := v220+delta220
theorem a221 : Nat.count Nat.Prime 86910736 = v221 :=
  extend_count (lo:=86517520) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a220 ok220
def delta221 : ℕ := eval% countSpan primes 131072 86910736 393216
theorem ok221 : countSpan primes 131072 86910736 393216 = delta221 := by decide +kernel
def v222 := v221+delta221
theorem a222 : Nat.count Nat.Prime 87303952 = v222 :=
  extend_count (lo:=86910736) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a221 ok221
def delta222 : ℕ := eval% countSpan primes 131072 87303952 393216
theorem ok222 : countSpan primes 131072 87303952 393216 = delta222 := by decide +kernel
def v223 := v222+delta222
theorem a223 : Nat.count Nat.Prime 87697168 = v223 :=
  extend_count (lo:=87303952) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a222 ok222
def delta223 : ℕ := eval% countSpan primes 131072 87697168 393216
theorem ok223 : countSpan primes 131072 87697168 393216 = delta223 := by decide +kernel
def v224 := v223+delta223
theorem a224 : Nat.count Nat.Prime 88090384 = v224 :=
  extend_count (lo:=87697168) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a223 ok223
def delta224 : ℕ := eval% countSpan primes 131072 88090384 393216
theorem ok224 : countSpan primes 131072 88090384 393216 = delta224 := by decide +kernel
def v225 := v224+delta224
theorem a225 : Nat.count Nat.Prime 88483600 = v225 :=
  extend_count (lo:=88090384) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a224 ok224
def delta225 : ℕ := eval% countSpan primes 131072 88483600 393216
theorem ok225 : countSpan primes 131072 88483600 393216 = delta225 := by decide +kernel
def v226 := v225+delta225
theorem a226 : Nat.count Nat.Prime 88876816 = v226 :=
  extend_count (lo:=88483600) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a225 ok225
def delta226 : ℕ := eval% countSpan primes 131072 88876816 393216
theorem ok226 : countSpan primes 131072 88876816 393216 = delta226 := by decide +kernel
def v227 := v226+delta226
theorem a227 : Nat.count Nat.Prime 89270032 = v227 :=
  extend_count (lo:=88876816) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a226 ok226
def delta227 : ℕ := eval% countSpan primes 131072 89270032 393216
theorem ok227 : countSpan primes 131072 89270032 393216 = delta227 := by decide +kernel
def v228 := v227+delta227
theorem a228 : Nat.count Nat.Prime 89663248 = v228 :=
  extend_count (lo:=89270032) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a227 ok227
def delta228 : ℕ := eval% countSpan primes 131072 89663248 393216
theorem ok228 : countSpan primes 131072 89663248 393216 = delta228 := by decide +kernel
def v229 := v228+delta228
theorem a229 : Nat.count Nat.Prime 90056464 = v229 :=
  extend_count (lo:=89663248) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a228 ok228
def delta229 : ℕ := eval% countSpan primes 131072 90056464 393216
theorem ok229 : countSpan primes 131072 90056464 393216 = delta229 := by decide +kernel
def v230 := v229+delta229
theorem a230 : Nat.count Nat.Prime 90449680 = v230 :=
  extend_count (lo:=90056464) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a229 ok229
def delta230 : ℕ := eval% countSpan primes 131072 90449680 393216
theorem ok230 : countSpan primes 131072 90449680 393216 = delta230 := by decide +kernel
def v231 := v230+delta230
theorem a231 : Nat.count Nat.Prime 90842896 = v231 :=
  extend_count (lo:=90449680) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a230 ok230
def delta231 : ℕ := eval% countSpan primes 131072 90842896 393216
theorem ok231 : countSpan primes 131072 90842896 393216 = delta231 := by decide +kernel
def v232 := v231+delta231
theorem a232 : Nat.count Nat.Prime 91236112 = v232 :=
  extend_count (lo:=90842896) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a231 ok231
def delta232 : ℕ := eval% countSpan primes 131072 91236112 393216
theorem ok232 : countSpan primes 131072 91236112 393216 = delta232 := by decide +kernel
def v233 := v232+delta232
theorem a233 : Nat.count Nat.Prime 91629328 = v233 :=
  extend_count (lo:=91236112) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a232 ok232
def delta233 : ℕ := eval% countSpan primes 131072 91629328 393216
theorem ok233 : countSpan primes 131072 91629328 393216 = delta233 := by decide +kernel
def v234 := v233+delta233
theorem a234 : Nat.count Nat.Prime 92022544 = v234 :=
  extend_count (lo:=91629328) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a233 ok233
def delta234 : ℕ := eval% countSpan primes 131072 92022544 393216
theorem ok234 : countSpan primes 131072 92022544 393216 = delta234 := by decide +kernel
def v235 := v234+delta234
theorem a235 : Nat.count Nat.Prime 92415760 = v235 :=
  extend_count (lo:=92022544) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a234 ok234
def delta235 : ℕ := eval% countSpan primes 131072 92415760 393216
theorem ok235 : countSpan primes 131072 92415760 393216 = delta235 := by decide +kernel
def v236 := v235+delta235
theorem a236 : Nat.count Nat.Prime 92808976 = v236 :=
  extend_count (lo:=92415760) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a235 ok235
def delta236 : ℕ := eval% countSpan primes 131072 92808976 393216
theorem ok236 : countSpan primes 131072 92808976 393216 = delta236 := by decide +kernel
def v237 := v236+delta236
theorem a237 : Nat.count Nat.Prime 93202192 = v237 :=
  extend_count (lo:=92808976) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a236 ok236
def delta237 : ℕ := eval% countSpan primes 131072 93202192 393216
theorem ok237 : countSpan primes 131072 93202192 393216 = delta237 := by decide +kernel
def v238 := v237+delta237
theorem a238 : Nat.count Nat.Prime 93595408 = v238 :=
  extend_count (lo:=93202192) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a237 ok237
def delta238 : ℕ := eval% countSpan primes 131072 93595408 393216
theorem ok238 : countSpan primes 131072 93595408 393216 = delta238 := by decide +kernel
def v239 := v238+delta238
theorem a239 : Nat.count Nat.Prime 93988624 = v239 :=
  extend_count (lo:=93595408) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a238 ok238
def delta239 : ℕ := eval% countSpan primes 131072 93988624 393216
theorem ok239 : countSpan primes 131072 93988624 393216 = delta239 := by decide +kernel
def v240 := v239+delta239
theorem a240 : Nat.count Nat.Prime 94381840 = v240 :=
  extend_count (lo:=93988624) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a239 ok239
def delta240 : ℕ := eval% countSpan primes 131072 94381840 393216
theorem ok240 : countSpan primes 131072 94381840 393216 = delta240 := by decide +kernel
def v241 := v240+delta240
theorem a241 : Nat.count Nat.Prime 94775056 = v241 :=
  extend_count (lo:=94381840) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a240 ok240
def delta241 : ℕ := eval% countSpan primes 131072 94775056 393216
theorem ok241 : countSpan primes 131072 94775056 393216 = delta241 := by decide +kernel
def v242 := v241+delta241
theorem a242 : Nat.count Nat.Prime 95168272 = v242 :=
  extend_count (lo:=94775056) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a241 ok241
def delta242 : ℕ := eval% countSpan primes 131072 95168272 393216
theorem ok242 : countSpan primes 131072 95168272 393216 = delta242 := by decide +kernel
def v243 := v242+delta242
theorem a243 : Nat.count Nat.Prime 95561488 = v243 :=
  extend_count (lo:=95168272) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a242 ok242
def delta243 : ℕ := eval% countSpan primes 131072 95561488 393216
theorem ok243 : countSpan primes 131072 95561488 393216 = delta243 := by decide +kernel
def v244 := v243+delta243
theorem a244 : Nat.count Nat.Prime 95954704 = v244 :=
  extend_count (lo:=95561488) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a243 ok243
def delta244 : ℕ := eval% countSpan primes 131072 95954704 393216
theorem ok244 : countSpan primes 131072 95954704 393216 = delta244 := by decide +kernel
def v245 := v244+delta244
theorem a245 : Nat.count Nat.Prime 96347920 = v245 :=
  extend_count (lo:=95954704) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a244 ok244
def delta245 : ℕ := eval% countSpan primes 131072 96347920 393216
theorem ok245 : countSpan primes 131072 96347920 393216 = delta245 := by decide +kernel
def v246 := v245+delta245
theorem a246 : Nat.count Nat.Prime 96741136 = v246 :=
  extend_count (lo:=96347920) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a245 ok245
def delta246 : ℕ := eval% countSpan primes 131072 96741136 393216
theorem ok246 : countSpan primes 131072 96741136 393216 = delta246 := by decide +kernel
def v247 := v246+delta246
theorem a247 : Nat.count Nat.Prime 97134352 = v247 :=
  extend_count (lo:=96741136) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a246 ok246
def delta247 : ℕ := eval% countSpan primes 131072 97134352 393216
theorem ok247 : countSpan primes 131072 97134352 393216 = delta247 := by decide +kernel
def v248 := v247+delta247
theorem a248 : Nat.count Nat.Prime 97527568 = v248 :=
  extend_count (lo:=97134352) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a247 ok247
def delta248 : ℕ := eval% countSpan primes 131072 97527568 393216
theorem ok248 : countSpan primes 131072 97527568 393216 = delta248 := by decide +kernel
def v249 := v248+delta248
theorem a249 : Nat.count Nat.Prime 97920784 = v249 :=
  extend_count (lo:=97527568) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a248 ok248
def delta249 : ℕ := eval% countSpan primes 131072 97920784 393216
theorem ok249 : countSpan primes 131072 97920784 393216 = delta249 := by decide +kernel
def v250 := v249+delta249
theorem a250 : Nat.count Nat.Prime 98314000 = v250 :=
  extend_count (lo:=97920784) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a249 ok249
def delta250 : ℕ := eval% countSpan primes 131072 98314000 393216
theorem ok250 : countSpan primes 131072 98314000 393216 = delta250 := by decide +kernel
def v251 := v250+delta250
theorem a251 : Nat.count Nat.Prime 98707216 = v251 :=
  extend_count (lo:=98314000) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a250 ok250
def delta251 : ℕ := eval% countSpan primes 131072 98707216 393216
theorem ok251 : countSpan primes 131072 98707216 393216 = delta251 := by decide +kernel
def v252 := v251+delta251
theorem a252 : Nat.count Nat.Prime 99100432 = v252 :=
  extend_count (lo:=98707216) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a251 ok251
def delta252 : ℕ := eval% countSpan primes 131072 99100432 393216
theorem ok252 : countSpan primes 131072 99100432 393216 = delta252 := by decide +kernel
def v253 := v252+delta252
theorem a253 : Nat.count Nat.Prime 99493648 = v253 :=
  extend_count (lo:=99100432) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a252 ok252
def delta253 : ℕ := eval% countSpan primes 131072 99493648 393216
theorem ok253 : countSpan primes 131072 99493648 393216 = delta253 := by decide +kernel
def v254 := v253+delta253
theorem a254 : Nat.count Nat.Prime 99886864 = v254 :=
  extend_count (lo:=99493648) (len:=393216) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a253 ok253
def delta254 : ℕ := eval% countSpan primes 131072 99886864 113136
theorem ok254 : countSpan primes 131072 99886864 113136 = delta254 := by decide +kernel
def v255 := v254+delta254
theorem a255 : Nat.count Nat.Prime 100000000 = v255 :=
  extend_count (lo:=99886864) (len:=113136) list_ok (by decide) (by decide) (by decide) (by decide) (by decide) a254 ok254
theorem certified : Firoozbakht.below 8 = Firoozbakht.tabulated 8 :=
  (congrArg (Nat.count Nat.Prime) (by decide : 10^8=100000000)).trans (a255.trans (by decide +kernel))
end FiroozCount.Decimal8
#print axioms FiroozCount.Decimal8.certified
