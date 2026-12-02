import FullRows
set_option maxRecDepth 8192
namespace FiroozCert.Full
open Firoozbakht
theorem at0 (h : Evidence) : At 3763 96 :=
  at_next (span:=3763) (n:=96) at_zero (h 0 (by decide)) (by decide +kernel)
theorem wit2 (h : Evidence) : Prefix From 2 0 8 :=
  join_prefix (t:=0) (k:=2) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=0) (b:=8) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit46 (h : Evidence) : Prefix From 46 1 7 :=
  join_prefix (t:=0) (k:=46) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=1) (b:=7) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit68 (h : Evidence) : Prefix From 68 6 2 :=
  join_prefix (t:=0) (k:=68) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=6) (b:=2) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full0 (h : Evidence) : Prefix From 96 1 5 :=
  join_prefix (t:=0) (k:=96) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=1) (b:=5) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at1 (h : Evidence) : At 7417 192 :=
  at_next (span:=3654) (n:=96) (at0 h) (h 1 (by decide)) (by decide +kernel)
theorem wit112 (h : Evidence) : Prefix From 112 10 4 :=
  join_prefix (t:=96) (k:=16) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=9) (b:=10) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit134 (h : Evidence) : Prefix From 134 7 4 :=
  join_prefix (t:=96) (k:=38) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=6) (b:=10) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit178 (h : Evidence) : Prefix From 178 4 0 :=
  join_prefix (t:=96) (k:=82) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=3) (b:=6) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full1 (h : Evidence) : Prefix From 192 5 10 :=
  join_prefix (t:=96) (k:=96) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=4) (b:=5) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at2 (h : Evidence) : At 10893 288 :=
  at_next (span:=3476) (n:=96) (at1 h) (h 2 (by decide)) (by decide +kernel)
theorem wit200 (h : Evidence) : Prefix From 200 3 3 :=
  join_prefix (t:=192) (k:=8) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=9) (b:=4) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit244 (h : Evidence) : Prefix From 244 8 7 :=
  join_prefix (t:=192) (k:=52) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=3) (b:=8) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit266 (h : Evidence) : Prefix From 266 8 2 :=
  join_prefix (t:=192) (k:=74) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=3) (b:=3) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full2 (h : Evidence) : Prefix From 288 2 1 :=
  join_prefix (t:=192) (k:=96) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=8) (b:=2) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at3 (h : Evidence) : At 14329 384 :=
  at_next (span:=3436) (n:=96) (at2 h) (h 3 (by decide)) (by decide +kernel)
theorem wit310 (h : Evidence) : Prefix From 310 7 7 :=
  join_prefix (t:=288) (k:=22) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=5) (b:=6) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit332 (h : Evidence) : Prefix From 332 9 8 :=
  join_prefix (t:=288) (k:=44) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=7) (b:=7) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit376 (h : Evidence) : Prefix From 376 6 1 :=
  join_prefix (t:=288) (k:=88) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=4) (b:=0) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full3 (h : Evidence) : Prefix From 384 10 4 :=
  join_prefix (t:=288) (k:=96) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=8) (b:=3) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at4 (h : Evidence) : At 17763 480 :=
  at_next (span:=3434) (n:=96) (at3 h) (h 4 (by decide)) (by decide +kernel)
theorem wit398 (h : Evidence) : Prefix From 398 8 3 :=
  join_prefix (t:=384) (k:=14) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=9) (b:=10) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit442 (h : Evidence) : Prefix From 442 1 0 :=
  join_prefix (t:=384) (k:=58) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=2) (b:=7) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit464 (h : Evidence) : Prefix From 464 5 10 :=
  join_prefix (t:=384) (k:=80) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=6) (b:=6) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full4 (h : Evidence) : Prefix From 480 6 3 :=
  join_prefix (t:=384) (k:=96) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=7) (b:=10) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at5 (h : Evidence) : At 21013 576 :=
  at_next (span:=3250) (n:=96) (at4 h) (h 5 (by decide)) (by decide +kernel)
theorem wit508 (h : Evidence) : Prefix From 508 8 0 :=
  join_prefix (t:=480) (k:=28) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=2) (b:=8) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit574 (h : Evidence) : Prefix From 574 1 10 :=
  join_prefix (t:=480) (k:=94) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=6) (b:=7) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full5 (h : Evidence) : Prefix From 576 1 7 :=
  join_prefix (t:=480) (k:=96) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=6) (b:=4) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at6 (h : Evidence) : At 24117 672 :=
  at_next (span:=3104) (n:=96) (at5 h) (h 6 (by decide)) (by decide +kernel)
theorem wit596 (h : Evidence) : Prefix From 596 7 8 :=
  join_prefix (t:=576) (k:=20) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=6) (b:=1) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit640 (h : Evidence) : Prefix From 640 2 0 :=
  join_prefix (t:=576) (k:=64) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=1) (b:=4) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full6 (h : Evidence) : Prefix From 672 5 7 :=
  join_prefix (t:=576) (k:=96) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=4) (b:=0) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at7 (h : Evidence) : At 27867 768 :=
  at_next (span:=3750) (n:=96) (at6 h) (h 7 (by decide)) (by decide +kernel)
theorem wit706 (h : Evidence) : Prefix From 706 10 9 :=
  join_prefix (t:=672) (k:=34) (full6 h)
    (local_prefix (off:=24117) (span:=3750) (ps:=row7) (a:=5) (b:=2) (at6 h) (h 7 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full7 (h : Evidence) : Prefix From 768 7 10 :=
  join_prefix (t:=672) (k:=96) (full6 h)
    (local_prefix (off:=24117) (span:=3750) (ps:=row7) (a:=2) (b:=3) (at6 h) (h 7 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at8 (h : Evidence) : At 31201 864 :=
  at_next (span:=3334) (n:=96) (at7 h) (h 8 (by decide)) (by decide +kernel)
theorem wit772 (h : Evidence) : Prefix From 772 8 9 :=
  join_prefix (t:=768) (k:=4) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=1) (b:=10) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit794 (h : Evidence) : Prefix From 794 7 2 :=
  join_prefix (t:=768) (k:=26) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=0) (b:=3) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit838 (h : Evidence) : Prefix From 838 9 1 :=
  join_prefix (t:=768) (k:=70) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=2) (b:=2) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit860 (h : Evidence) : Prefix From 860 4 5 :=
  join_prefix (t:=768) (k:=92) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=8) (b:=6) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full8 (h : Evidence) : Prefix From 864 0 2 :=
  join_prefix (t:=768) (k:=96) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=4) (b:=3) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at9 (h : Evidence) : At 35041 960 :=
  at_next (span:=3840) (n:=96) (at8 h) (h 9 (by decide)) (by decide +kernel)
theorem wit904 (h : Evidence) : Prefix From 904 4 9 :=
  join_prefix (t:=864) (k:=40) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=4) (b:=7) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit926 (h : Evidence) : Prefix From 926 6 8 :=
  join_prefix (t:=864) (k:=62) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=6) (b:=6) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full9 (h : Evidence) : Prefix From 960 3 1 :=
  join_prefix (t:=864) (k:=96) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=3) (b:=10) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at10 (h : Evidence) : At 38473 1056 :=
  at_next (span:=3432) (n:=96) (at9 h) (h 10 (by decide)) (by decide +kernel)
theorem wit970 (h : Evidence) : Prefix From 970 2 7 :=
  join_prefix (t:=960) (k:=10) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=10) (b:=6) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1036 (h : Evidence) : Prefix From 1036 9 3 :=
  join_prefix (t:=960) (k:=76) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=6) (b:=2) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full10 (h : Evidence) : Prefix From 1056 4 7 :=
  join_prefix (t:=960) (k:=96) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=1) (b:=6) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at11 (h : Evidence) : At 42837 1152 :=
  at_next (span:=4364) (n:=96) (at10 h) (h 11 (by decide)) (by decide +kernel)
theorem full11 (h : Evidence) : Prefix From 1152 1 4 :=
  join_prefix (t:=1056) (k:=96) (full10 h)
    (local_prefix (off:=38473) (span:=4364) (ps:=row11) (a:=8) (b:=8) (at10 h) (h 11 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at12 (h : Evidence) : At 46591 1248 :=
  at_next (span:=3754) (n:=96) (at11 h) (h 12 (by decide)) (by decide +kernel)
theorem wit1168 (h : Evidence) : Prefix From 1168 7 10 :=
  join_prefix (t:=1152) (k:=16) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=6) (b:=6) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1190 (h : Evidence) : Prefix From 1190 3 8 :=
  join_prefix (t:=1152) (k:=38) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=2) (b:=4) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1234 (h : Evidence) : Prefix From 1234 0 2 :=
  join_prefix (t:=1152) (k:=82) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=10) (b:=9) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full12 (h : Evidence) : Prefix From 1248 2 4 :=
  join_prefix (t:=1152) (k:=96) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=1) (b:=0) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at13 (h : Evidence) : At 50029 1344 :=
  at_next (span:=3438) (n:=96) (at12 h) (h 13 (by decide)) (by decide +kernel)
theorem wit1300 (h : Evidence) : Prefix From 1300 3 9 :=
  join_prefix (t:=1248) (k:=52) (full12 h)
    (local_prefix (off:=46591) (span:=3438) (ps:=row13) (a:=1) (b:=5) (at12 h) (h 13 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full13 (h : Evidence) : Prefix From 1344 5 3 :=
  join_prefix (t:=1248) (k:=96) (full12 h)
    (local_prefix (off:=46591) (span:=3438) (ps:=row13) (a:=3) (b:=10) (at12 h) (h 13 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at14 (h : Evidence) : At 53641 1440 :=
  at_next (span:=3612) (n:=96) (at13 h) (h 14 (by decide)) (by decide +kernel)
theorem wit1366 (h : Evidence) : Prefix From 1366 2 3 :=
  join_prefix (t:=1344) (k:=22) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=8) (b:=0) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1388 (h : Evidence) : Prefix From 1388 9 0 :=
  join_prefix (t:=1344) (k:=44) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=4) (b:=8) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1432 (h : Evidence) : Prefix From 1432 8 10 :=
  join_prefix (t:=1344) (k:=88) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=3) (b:=7) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full14 (h : Evidence) : Prefix From 1440 3 0 :=
  join_prefix (t:=1344) (k:=96) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=9) (b:=8) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at15 (h : Evidence) : At 57399 1536 :=
  at_next (span:=3758) (n:=96) (at14 h) (h 15 (by decide)) (by decide +kernel)
theorem wit1454 (h : Evidence) : Prefix From 1454 10 0 :=
  join_prefix (t:=1440) (k:=14) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=7) (b:=0) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1498 (h : Evidence) : Prefix From 1498 3 6 :=
  join_prefix (t:=1440) (k:=58) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=0) (b:=6) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full15 (h : Evidence) : Prefix From 1536 4 10 :=
  join_prefix (t:=1440) (k:=96) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=1) (b:=10) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at16 (h : Evidence) : At 60661 1632 :=
  at_next (span:=3262) (n:=96) (at15 h) (h 16 (by decide)) (by decide +kernel)
theorem wit1564 (h : Evidence) : Prefix From 1564 6 5 :=
  join_prefix (t:=1536) (k:=28) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=2) (b:=6) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1586 (h : Evidence) : Prefix From 1586 1 6 :=
  join_prefix (t:=1536) (k:=50) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=8) (b:=7) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full16 (h : Evidence) : Prefix From 1632 4 9 :=
  join_prefix (t:=1536) (k:=96) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=0) (b:=10) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at17 (h : Evidence) : At 63847 1728 :=
  at_next (span:=3186) (n:=96) (at16 h) (h 17 (by decide)) (by decide +kernel)
theorem wit1652 (h : Evidence) : Prefix From 1652 5 8 :=
  join_prefix (t:=1632) (k:=20) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=1) (b:=10) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1696 (h : Evidence) : Prefix From 1696 9 9 :=
  join_prefix (t:=1632) (k:=64) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=5) (b:=0) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1718 (h : Evidence) : Prefix From 1718 6 9 :=
  join_prefix (t:=1632) (k:=86) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=2) (b:=0) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full17 (h : Evidence) : Prefix From 1728 3 6 :=
  join_prefix (t:=1632) (k:=96) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=10) (b:=8) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at18 (h : Evidence) : At 67447 1824 :=
  at_next (span:=3600) (n:=96) (at17 h) (h 18 (by decide)) (by decide +kernel)
theorem wit1762 (h : Evidence) : Prefix From 1762 8 6 :=
  join_prefix (t:=1728) (k:=34) (full17 h)
    (local_prefix (off:=63847) (span:=3600) (ps:=row18) (a:=5) (b:=0) (at17 h) (h 18 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full18 (h : Evidence) : Prefix From 1824 8 0 :=
  join_prefix (t:=1728) (k:=96) (full17 h)
    (local_prefix (off:=63847) (span:=3600) (ps:=row18) (a:=5) (b:=5) (at17 h) (h 18 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at19 (h : Evidence) : At 70761 1920 :=
  at_next (span:=3314) (n:=96) (at18 h) (h 19 (by decide)) (by decide +kernel)
theorem wit1850 (h : Evidence) : Prefix From 1850 4 3 :=
  join_prefix (t:=1824) (k:=26) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=7) (b:=3) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1894 (h : Evidence) : Prefix From 1894 1 4 :=
  join_prefix (t:=1824) (k:=70) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=4) (b:=4) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit1916 (h : Evidence) : Prefix From 1916 2 10 :=
  join_prefix (t:=1824) (k:=92) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=5) (b:=10) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full19 (h : Evidence) : Prefix From 1920 10 5 :=
  join_prefix (t:=1824) (k:=96) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=2) (b:=5) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at20 (h : Evidence) : At 74449 2016 :=
  at_next (span:=3688) (n:=96) (at19 h) (h 20 (by decide)) (by decide +kernel)
theorem wit1960 (h : Evidence) : Prefix From 1960 3 4 :=
  join_prefix (t:=1920) (k:=40) (full19 h)
    (local_prefix (off:=70761) (span:=3688) (ps:=row20) (a:=4) (b:=10) (at19 h) (h 20 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full20 (h : Evidence) : Prefix From 2016 6 5 :=
  join_prefix (t:=1920) (k:=96) (full19 h)
    (local_prefix (off:=70761) (span:=3688) (ps:=row20) (a:=7) (b:=0) (at19 h) (h 20 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at21 (h : Evidence) : At 77947 2112 :=
  at_next (span:=3498) (n:=96) (at20 h) (h 21 (by decide)) (by decide +kernel)
theorem wit2048 (h : Evidence) : Prefix From 2048 1 5 :=
  join_prefix (t:=2016) (k:=32) (full20 h)
    (local_prefix (off:=74449) (span:=3498) (ps:=row21) (a:=6) (b:=0) (at20 h) (h 21 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full21 (h : Evidence) : Prefix From 2112 1 2 :=
  join_prefix (t:=2016) (k:=96) (full20 h)
    (local_prefix (off:=74449) (span:=3498) (ps:=row21) (a:=6) (b:=8) (at20 h) (h 21 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at22 (h : Evidence) : At 81879 2208 :=
  at_next (span:=3932) (n:=96) (at21 h) (h 22 (by decide)) (by decide +kernel)
theorem wit2158 (h : Evidence) : Prefix From 2158 8 5 :=
  join_prefix (t:=2112) (k:=46) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=7) (b:=3) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2180 (h : Evidence) : Prefix From 2180 4 4 :=
  join_prefix (t:=2112) (k:=68) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=3) (b:=2) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full22 (h : Evidence) : Prefix From 2208 9 0 :=
  join_prefix (t:=2112) (k:=96) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=8) (b:=9) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at23 (h : Evidence) : At 84933 2304 :=
  at_next (span:=3054) (n:=96) (at22 h) (h 23 (by decide)) (by decide +kernel)
theorem wit2224 (h : Evidence) : Prefix From 2224 10 8 :=
  join_prefix (t:=2208) (k:=16) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=1) (b:=8) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2246 (h : Evidence) : Prefix From 2246 0 7 :=
  join_prefix (t:=2208) (k:=38) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=2) (b:=7) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full23 (h : Evidence) : Prefix From 2304 9 3 :=
  join_prefix (t:=2208) (k:=96) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=0) (b:=3) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at24 (h : Evidence) : At 89037 2400 :=
  at_next (span:=4104) (n:=96) (at23 h) (h 24 (by decide)) (by decide +kernel)
theorem wit2312 (h : Evidence) : Prefix From 2312 7 3 :=
  join_prefix (t:=2304) (k:=8) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=9) (b:=0) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2356 (h : Evidence) : Prefix From 2356 0 4 :=
  join_prefix (t:=2304) (k:=52) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=2) (b:=1) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2378 (h : Evidence) : Prefix From 2378 10 1 :=
  join_prefix (t:=2304) (k:=74) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=1) (b:=9) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full24 (h : Evidence) : Prefix From 2400 1 0 :=
  join_prefix (t:=2304) (k:=96) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=3) (b:=8) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at25 (h : Evidence) : At 92551 2496 :=
  at_next (span:=3514) (n:=96) (at24 h) (h 25 (by decide)) (by decide +kernel)
theorem wit2422 (h : Evidence) : Prefix From 2422 4 6 :=
  join_prefix (t:=2400) (k:=22) (full24 h)
    (local_prefix (off:=89037) (span:=3514) (ps:=row25) (a:=3) (b:=6) (at24 h) (h 25 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full25 (h : Evidence) : Prefix From 2496 3 10 :=
  join_prefix (t:=2400) (k:=96) (full24 h)
    (local_prefix (off:=89037) (span:=3514) (ps:=row25) (a:=2) (b:=10) (at24 h) (h 25 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at26 (h : Evidence) : At 96207 2592 :=
  at_next (span:=3656) (n:=96) (at25 h) (h 26 (by decide)) (by decide +kernel)
theorem wit2510 (h : Evidence) : Prefix From 2510 0 1 :=
  join_prefix (t:=2496) (k:=14) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=8) (b:=2) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2576 (h : Evidence) : Prefix From 2576 7 9 :=
  join_prefix (t:=2496) (k:=80) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=4) (b:=10) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full26 (h : Evidence) : Prefix From 2592 2 8 :=
  join_prefix (t:=2496) (k:=96) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=10) (b:=9) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at27 (h : Evidence) : At 99607 2688 :=
  at_next (span:=3400) (n:=96) (at26 h) (h 27 (by decide)) (by decide +kernel)
theorem wit2620 (h : Evidence) : Prefix From 2620 10 6 :=
  join_prefix (t:=2592) (k:=28) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=8) (b:=9) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2642 (h : Evidence) : Prefix From 2642 5 1 :=
  join_prefix (t:=2592) (k:=50) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=3) (b:=4) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit2686 (h : Evidence) : Prefix From 2686 6 7 :=
  join_prefix (t:=2592) (k:=94) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=4) (b:=10) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full27 (h : Evidence) : Prefix From 2688 2 6 :=
  join_prefix (t:=2592) (k:=96) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=0) (b:=9) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at28 (h : Evidence) : At 103363 2784 :=
  at_next (span:=3756) (n:=96) (at27 h) (h 28 (by decide)) (by decide +kernel)
theorem wit2774 (h : Evidence) : Prefix From 2774 6 0 :=
  join_prefix (t:=2688) (k:=86) (full27 h)
    (local_prefix (off:=99607) (span:=3756) (ps:=row28) (a:=4) (b:=5) (at27 h) (h 28 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full28 (h : Evidence) : Prefix From 2784 2 7 :=
  join_prefix (t:=2688) (k:=96) (full27 h)
    (local_prefix (off:=99607) (span:=3756) (ps:=row28) (a:=0) (b:=1) (at27 h) (h 28 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at29 (h : Evidence) : At 106531 2880 :=
  at_next (span:=3168) (n:=96) (at28 h) (h 29 (by decide)) (by decide +kernel)
theorem wit2818 (h : Evidence) : Prefix From 2818 2 6 :=
  join_prefix (t:=2784) (k:=34) (full28 h)
    (local_prefix (off:=103363) (span:=3168) (ps:=row29) (a:=0) (b:=10) (at28 h) (h 29 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full29 (h : Evidence) : Prefix From 2880 2 4 :=
  join_prefix (t:=2784) (k:=96) (full28 h)
    (local_prefix (off:=103363) (span:=3168) (ps:=row29) (a:=0) (b:=8) (at28 h) (h 29 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at30 (h : Evidence) : At 109939 2976 :=
  at_next (span:=3408) (n:=96) (at29 h) (h 30 (by decide)) (by decide +kernel)
theorem wit2906 (h : Evidence) : Prefix From 2906 3 0 :=
  join_prefix (t:=2880) (k:=26) (full29 h)
    (local_prefix (off:=106531) (span:=3408) (ps:=row30) (a:=1) (b:=7) (at29 h) (h 30 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full30 (h : Evidence) : Prefix From 2976 0 9 :=
  join_prefix (t:=2880) (k:=96) (full29 h)
    (local_prefix (off:=106531) (span:=3408) (ps:=row30) (a:=9) (b:=5) (at29 h) (h 30 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at31 (h : Evidence) : At 113583 3072 :=
  at_next (span:=3644) (n:=96) (at30 h) (h 31 (by decide)) (by decide +kernel)
theorem wit3016 (h : Evidence) : Prefix From 3016 9 5 :=
  join_prefix (t:=2976) (k:=40) (full30 h)
    (local_prefix (off:=109939) (span:=3644) (ps:=row31) (a:=9) (b:=7) (at30 h) (h 31 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full31 (h : Evidence) : Prefix From 3072 10 4 :=
  join_prefix (t:=2976) (k:=96) (full30 h)
    (local_prefix (off:=109939) (span:=3644) (ps:=row31) (a:=10) (b:=6) (at30 h) (h 31 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at32 (h : Evidence) : At 117679 3168 :=
  at_next (span:=4096) (n:=96) (at31 h) (h 32 (by decide)) (by decide +kernel)
theorem wit3104 (h : Evidence) : Prefix From 3104 3 5 :=
  join_prefix (t:=3072) (k:=32) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=4) (b:=1) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit3148 (h : Evidence) : Prefix From 3148 2 5 :=
  join_prefix (t:=3072) (k:=76) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=3) (b:=1) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full32 (h : Evidence) : Prefix From 3168 3 4 :=
  join_prefix (t:=3072) (k:=96) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=4) (b:=0) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at33 (h : Evidence) : At 121167 3264 :=
  at_next (span:=3488) (n:=96) (at32 h) (h 33 (by decide)) (by decide +kernel)
theorem wit3170 (h : Evidence) : Prefix From 3170 6 10 :=
  join_prefix (t:=3168) (k:=2) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=3) (b:=6) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit3214 (h : Evidence) : Prefix From 3214 4 7 :=
  join_prefix (t:=3168) (k:=46) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=1) (b:=3) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full33 (h : Evidence) : Prefix From 3264 9 1 :=
  join_prefix (t:=3168) (k:=96) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=6) (b:=8) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at34 (h : Evidence) : At 124593 3360 :=
  at_next (span:=3426) (n:=96) (at33 h) (h 34 (by decide)) (by decide +kernel)
theorem wit3280 (h : Evidence) : Prefix From 3280 5 0 :=
  join_prefix (t:=3264) (k:=16) (full33 h)
    (local_prefix (off:=121167) (span:=3426) (ps:=row34) (a:=7) (b:=10) (at33 h) (h 34 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full34 (h : Evidence) : Prefix From 3360 0 2 :=
  join_prefix (t:=3264) (k:=96) (full33 h)
    (local_prefix (off:=121167) (span:=3426) (ps:=row34) (a:=2) (b:=1) (at33 h) (h 34 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at35 (h : Evidence) : At 128419 3456 :=
  at_next (span:=3826) (n:=96) (at34 h) (h 35 (by decide)) (by decide +kernel)
theorem wit3412 (h : Evidence) : Prefix From 3412 5 3 :=
  join_prefix (t:=3360) (k:=52) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=5) (b:=1) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit3434 (h : Evidence) : Prefix From 3434 9 6 :=
  join_prefix (t:=3360) (k:=74) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=9) (b:=4) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full35 (h : Evidence) : Prefix From 3456 8 7 :=
  join_prefix (t:=3360) (k:=96) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=8) (b:=5) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at36 (h : Evidence) : At 132061 3552 :=
  at_next (span:=3642) (n:=96) (at35 h) (h 36 (by decide)) (by decide +kernel)
theorem full36 (h : Evidence) : Prefix From 3552 3 10 :=
  join_prefix (t:=3456) (k:=96) (full35 h)
    (local_prefix (off:=128419) (span:=3642) (ps:=row36) (a:=6) (b:=3) (at35 h) (h 36 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at37 (h : Evidence) : At 135619 3648 :=
  at_next (span:=3558) (n:=96) (at36 h) (h 37 (by decide)) (by decide +kernel)
theorem wit3610 (h : Evidence) : Prefix From 3610 2 1 :=
  join_prefix (t:=3552) (k:=58) (full36 h)
    (local_prefix (off:=132061) (span:=3558) (ps:=row37) (a:=10) (b:=2) (at36 h) (h 37 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full37 (h : Evidence) : Prefix From 3648 3 0 :=
  join_prefix (t:=3552) (k:=96) (full36 h)
    (local_prefix (off:=132061) (span:=3558) (ps:=row37) (a:=0) (b:=1) (at36 h) (h 37 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at38 (h : Evidence) : At 138933 3744 :=
  at_next (span:=3314) (n:=96) (at37 h) (h 38 (by decide)) (by decide +kernel)
theorem wit3676 (h : Evidence) : Prefix From 3676 6 4 :=
  join_prefix (t:=3648) (k:=28) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=3) (b:=4) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit3698 (h : Evidence) : Prefix From 3698 10 2 :=
  join_prefix (t:=3648) (k:=50) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=7) (b:=2) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full38 (h : Evidence) : Prefix From 3744 9 2 :=
  join_prefix (t:=3648) (k:=96) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=6) (b:=2) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at39 (h : Evidence) : At 142393 3840 :=
  at_next (span:=3460) (n:=96) (at38 h) (h 39 (by decide)) (by decide +kernel)
theorem wit3764 (h : Evidence) : Prefix From 3764 5 7 :=
  join_prefix (t:=3744) (k:=20) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=7) (b:=5) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit3808 (h : Evidence) : Prefix From 3808 5 5 :=
  join_prefix (t:=3744) (k:=64) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=7) (b:=3) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full39 (h : Evidence) : Prefix From 3840 7 2 :=
  join_prefix (t:=3744) (k:=96) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=9) (b:=0) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at40 (h : Evidence) : At 146113 3936 :=
  at_next (span:=3720) (n:=96) (at39 h) (h 40 (by decide)) (by decide +kernel)
theorem wit3874 (h : Evidence) : Prefix From 3874 10 3 :=
  join_prefix (t:=3840) (k:=34) (full39 h)
    (local_prefix (off:=142393) (span:=3720) (ps:=row40) (a:=3) (b:=1) (at39 h) (h 40 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full40 (h : Evidence) : Prefix From 3936 1 5 :=
  join_prefix (t:=3840) (k:=96) (full39 h)
    (local_prefix (off:=142393) (span:=3720) (ps:=row40) (a:=5) (b:=3) (at39 h) (h 40 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at41 (h : Evidence) : At 150057 4032 :=
  at_next (span:=3944) (n:=96) (at40 h) (h 41 (by decide)) (by decide +kernel)
theorem wit3962 (h : Evidence) : Prefix From 3962 0 3 :=
  join_prefix (t:=3936) (k:=26) (full40 h)
    (local_prefix (off:=146113) (span:=3944) (ps:=row41) (a:=10) (b:=9) (at40 h) (h 41 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full41 (h : Evidence) : Prefix From 4032 10 0 :=
  join_prefix (t:=3936) (k:=96) (full40 h)
    (local_prefix (off:=146113) (span:=3944) (ps:=row41) (a:=9) (b:=6) (at40 h) (h 41 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at42 (h : Evidence) : At 153147 4128 :=
  at_next (span:=3090) (n:=96) (at41 h) (h 42 (by decide)) (by decide +kernel)
theorem full42 (h : Evidence) : Prefix From 4128 5 8 :=
  join_prefix (t:=4032) (k:=96) (full41 h)
    (local_prefix (off:=150057) (span:=3090) (ps:=row42) (a:=6) (b:=8) (at41 h) (h 42 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at43 (h : Evidence) : At 156363 4224 :=
  at_next (span:=3216) (n:=96) (at42 h) (h 43 (by decide)) (by decide +kernel)
theorem full43 (h : Evidence) : Prefix From 4224 5 5 :=
  join_prefix (t:=4128) (k:=96) (full42 h)
    (local_prefix (off:=153147) (span:=3216) (ps:=row43) (a:=0) (b:=8) (at42 h) (h 43 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at44 (h : Evidence) : At 159529 4320 :=
  at_next (span:=3166) (n:=96) (at43 h) (h 44 (by decide)) (by decide +kernel)
theorem wit4292 (h : Evidence) : Prefix From 4292 8 8 :=
  join_prefix (t:=4224) (k:=68) (full43 h)
    (local_prefix (off:=156363) (span:=3166) (ps:=row44) (a:=3) (b:=3) (at43 h) (h 44 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full44 (h : Evidence) : Prefix From 4320 8 5 :=
  join_prefix (t:=4224) (k:=96) (full43 h)
    (local_prefix (off:=156363) (span:=3166) (ps:=row44) (a:=3) (b:=0) (at43 h) (h 44 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at45 (h : Evidence) : At 163177 4416 :=
  at_next (span:=3648) (n:=96) (at44 h) (h 45 (by decide)) (by decide +kernel)
theorem wit4358 (h : Evidence) : Prefix From 4358 5 4 :=
  join_prefix (t:=4320) (k:=38) (full44 h)
    (local_prefix (off:=159529) (span:=3648) (ps:=row45) (a:=8) (b:=10) (at44 h) (h 45 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full45 (h : Evidence) : Prefix From 4416 10 0 :=
  join_prefix (t:=4320) (k:=96) (full44 h)
    (local_prefix (off:=159529) (span:=3648) (ps:=row45) (a:=2) (b:=6) (at44 h) (h 45 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at46 (h : Evidence) : At 166651 4512 :=
  at_next (span:=3474) (n:=96) (at45 h) (h 46 (by decide)) (by decide +kernel)
theorem wit4490 (h : Evidence) : Prefix From 4490 5 6 :=
  join_prefix (t:=4416) (k:=74) (full45 h)
    (local_prefix (off:=163177) (span:=3474) (ps:=row46) (a:=6) (b:=6) (at45 h) (h 46 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full46 (h : Evidence) : Prefix From 4512 2 0 :=
  join_prefix (t:=4416) (k:=96) (full45 h)
    (local_prefix (off:=163177) (span:=3474) (ps:=row46) (a:=3) (b:=0) (at45 h) (h 46 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at47 (h : Evidence) : At 170463 4608 :=
  at_next (span:=3812) (n:=96) (at46 h) (h 47 (by decide)) (by decide +kernel)
theorem wit4556 (h : Evidence) : Prefix From 4556 9 2 :=
  join_prefix (t:=4512) (k:=44) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=7) (b:=2) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit4600 (h : Evidence) : Prefix From 4600 2 8 :=
  join_prefix (t:=4512) (k:=88) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=0) (b:=8) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full47 (h : Evidence) : Prefix From 4608 7 3 :=
  join_prefix (t:=4512) (k:=96) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=5) (b:=3) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at48 (h : Evidence) : At 174081 4704 :=
  at_next (span:=3618) (n:=96) (at47 h) (h 48 (by decide)) (by decide +kernel)
theorem wit4622 (h : Evidence) : Prefix From 4622 3 1 :=
  join_prefix (t:=4608) (k:=14) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=7) (b:=9) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit4666 (h : Evidence) : Prefix From 4666 3 7 :=
  join_prefix (t:=4608) (k:=58) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=7) (b:=4) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full48 (h : Evidence) : Prefix From 4704 4 5 :=
  join_prefix (t:=4608) (k:=96) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=8) (b:=2) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at49 (h : Evidence) : At 177927 4800 :=
  at_next (span:=3846) (n:=96) (at48 h) (h 49 (by decide)) (by decide +kernel)
theorem wit4798 (h : Evidence) : Prefix From 4798 3 10 :=
  join_prefix (t:=4704) (k:=94) (full48 h)
    (local_prefix (off:=174081) (span:=3846) (ps:=row49) (a:=10) (b:=5) (at48 h) (h 49 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full49 (h : Evidence) : Prefix From 4800 1 7 :=
  join_prefix (t:=4704) (k:=96) (full48 h)
    (local_prefix (off:=174081) (span:=3846) (ps:=row49) (a:=8) (b:=2) (at48 h) (h 49 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at50 (h : Evidence) : At 181221 4896 :=
  at_next (span:=3294) (n:=96) (at49 h) (h 50 (by decide)) (by decide +kernel)
theorem full50 (h : Evidence) : Prefix From 4896 1 7 :=
  join_prefix (t:=4800) (k:=96) (full49 h)
    (local_prefix (off:=177927) (span:=3294) (ps:=row50) (a:=0) (b:=0) (at49 h) (h 50 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at51 (h : Evidence) : At 184477 4992 :=
  at_next (span:=3256) (n:=96) (at50 h) (h 51 (by decide)) (by decide +kernel)
theorem wit4952 (h : Evidence) : Prefix From 4952 8 1 :=
  join_prefix (t:=4896) (k:=56) (full50 h)
    (local_prefix (off:=181221) (span:=3256) (ps:=row51) (a:=7) (b:=5) (at50 h) (h 51 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full51 (h : Evidence) : Prefix From 4992 0 8 :=
  join_prefix (t:=4896) (k:=96) (full50 h)
    (local_prefix (off:=181221) (span:=3256) (ps:=row51) (a:=10) (b:=1) (at50 h) (h 51 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at52 (h : Evidence) : At 188437 5088 :=
  at_next (span:=3960) (n:=96) (at51 h) (h 52 (by decide)) (by decide +kernel)
theorem wit5062 (h : Evidence) : Prefix From 5062 1 2 :=
  join_prefix (t:=4992) (k:=70) (full51 h)
    (local_prefix (off:=184477) (span:=3960) (ps:=row52) (a:=1) (b:=5) (at51 h) (h 52 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full52 (h : Evidence) : Prefix From 5088 6 9 :=
  join_prefix (t:=4992) (k:=96) (full51 h)
    (local_prefix (off:=184477) (span:=3960) (ps:=row52) (a:=6) (b:=1) (at51 h) (h 52 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at53 (h : Evidence) : At 192177 5184 :=
  at_next (span:=3740) (n:=96) (at52 h) (h 53 (by decide)) (by decide +kernel)
theorem full53 (h : Evidence) : Prefix From 5184 2 6 :=
  join_prefix (t:=5088) (k:=96) (full52 h)
    (local_prefix (off:=188437) (span:=3740) (ps:=row53) (a:=7) (b:=8) (at52 h) (h 53 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at54 (h : Evidence) : At 195547 5280 :=
  at_next (span:=3370) (n:=96) (at53 h) (h 54 (by decide)) (by decide +kernel)
theorem wit5260 (h : Evidence) : Prefix From 5260 3 2 :=
  join_prefix (t:=5184) (k:=76) (full53 h)
    (local_prefix (off:=192177) (span:=3370) (ps:=row54) (a:=1) (b:=7) (at53 h) (h 54 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full54 (h : Evidence) : Prefix From 5280 7 4 :=
  join_prefix (t:=5184) (k:=96) (full53 h)
    (local_prefix (off:=192177) (span:=3370) (ps:=row54) (a:=5) (b:=9) (at53 h) (h 54 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at55 (h : Evidence) : At 198891 5376 :=
  at_next (span:=3344) (n:=96) (at54 h) (h 55 (by decide)) (by decide +kernel)
theorem full55 (h : Evidence) : Prefix From 5376 1 1 :=
  join_prefix (t:=5280) (k:=96) (full54 h)
    (local_prefix (off:=195547) (span:=3344) (ps:=row55) (a:=5) (b:=8) (at54 h) (h 55 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at56 (h : Evidence) : At 201859 5472 :=
  at_next (span:=2968) (n:=96) (at55 h) (h 56 (by decide)) (by decide +kernel)
theorem wit5392 (h : Evidence) : Prefix From 5392 7 5 :=
  join_prefix (t:=5376) (k:=16) (full55 h)
    (local_prefix (off:=198891) (span:=2968) (ps:=row56) (a:=6) (b:=4) (at55 h) (h 56 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full56 (h : Evidence) : Prefix From 5472 0 0 :=
  join_prefix (t:=5376) (k:=96) (full55 h)
    (local_prefix (off:=198891) (span:=2968) (ps:=row56) (a:=10) (b:=10) (at55 h) (h 56 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at57 (h : Evidence) : At 205617 5568 :=
  at_next (span:=3758) (n:=96) (at56 h) (h 57 (by decide)) (by decide +kernel)
theorem wit5524 (h : Evidence) : Prefix From 5524 4 2 :=
  join_prefix (t:=5472) (k:=52) (full56 h)
    (local_prefix (off:=201859) (span:=3758) (ps:=row57) (a:=4) (b:=2) (at56 h) (h 57 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full57 (h : Evidence) : Prefix From 5568 3 3 :=
  join_prefix (t:=5472) (k:=96) (full56 h)
    (local_prefix (off:=201859) (span:=3758) (ps:=row57) (a:=3) (b:=3) (at56 h) (h 57 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at58 (h : Evidence) : At 208783 5664 :=
  at_next (span:=3166) (n:=96) (at57 h) (h 58 (by decide)) (by decide +kernel)
theorem wit5656 (h : Evidence) : Prefix From 5656 0 5 :=
  join_prefix (t:=5568) (k:=88) (full57 h)
    (local_prefix (off:=205617) (span:=3166) (ps:=row58) (a:=8) (b:=2) (at57 h) (h 58 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full58 (h : Evidence) : Prefix From 5664 0 3 :=
  join_prefix (t:=5568) (k:=96) (full57 h)
    (local_prefix (off:=205617) (span:=3166) (ps:=row58) (a:=8) (b:=0) (at57 h) (h 58 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at59 (h : Evidence) : At 211911 5760 :=
  at_next (span:=3128) (n:=96) (at58 h) (h 59 (by decide)) (by decide +kernel)
theorem full59 (h : Evidence) : Prefix From 5760 9 2 :=
  join_prefix (t:=5664) (k:=96) (full58 h)
    (local_prefix (off:=208783) (span:=3128) (ps:=row59) (a:=9) (b:=10) (at58 h) (h 59 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at60 (h : Evidence) : At 215733 5856 :=
  at_next (span:=3822) (n:=96) (at59 h) (h 60 (by decide)) (by decide +kernel)
theorem wit5854 (h : Evidence) : Prefix From 5854 0 0 :=
  join_prefix (t:=5760) (k:=94) (full59 h)
    (local_prefix (off:=211911) (span:=3822) (ps:=row60) (a:=2) (b:=9) (at59 h) (h 60 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full60 (h : Evidence) : Prefix From 5856 0 4 :=
  join_prefix (t:=5760) (k:=96) (full59 h)
    (local_prefix (off:=211911) (span:=3822) (ps:=row60) (a:=2) (b:=2) (at59 h) (h 60 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at61 (h : Evidence) : At 219451 5952 :=
  at_next (span:=3718) (n:=96) (at60 h) (h 61 (by decide)) (by decide +kernel)
theorem wit5876 (h : Evidence) : Prefix From 5876 9 10 :=
  join_prefix (t:=5856) (k:=20) (full60 h)
    (local_prefix (off:=215733) (span:=3718) (ps:=row61) (a:=9) (b:=6) (at60 h) (h 61 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full61 (h : Evidence) : Prefix From 5952 6 10 :=
  join_prefix (t:=5856) (k:=96) (full60 h)
    (local_prefix (off:=215733) (span:=3718) (ps:=row61) (a:=6) (b:=6) (at60 h) (h 61 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at62 (h : Evidence) : At 222853 6048 :=
  at_next (span:=3402) (n:=96) (at61 h) (h 62 (by decide)) (by decide +kernel)
theorem full62 (h : Evidence) : Prefix From 6048 5 6 :=
  join_prefix (t:=5952) (k:=96) (full61 h)
    (local_prefix (off:=219451) (span:=3402) (ps:=row62) (a:=10) (b:=7) (at61 h) (h 62 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at63 (h : Evidence) : At 226681 6144 :=
  at_next (span:=3828) (n:=96) (at62 h) (h 63 (by decide)) (by decide +kernel)
theorem wit6074 (h : Evidence) : Prefix From 6074 1 9 :=
  join_prefix (t:=6048) (k:=26) (full62 h)
    (local_prefix (off:=222853) (span:=3828) (ps:=row63) (a:=7) (b:=3) (at62 h) (h 63 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full63 (h : Evidence) : Prefix From 6144 2 1 :=
  join_prefix (t:=6048) (k:=96) (full62 h)
    (local_prefix (off:=222853) (span:=3828) (ps:=row63) (a:=8) (b:=6) (at62 h) (h 63 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at64 (h : Evidence) : At 230509 6240 :=
  at_next (span:=3828) (n:=96) (at63 h) (h 64 (by decide)) (by decide +kernel)
theorem full64 (h : Evidence) : Prefix From 6240 10 6 :=
  join_prefix (t:=6144) (k:=96) (full63 h)
    (local_prefix (off:=226681) (span:=3828) (ps:=row64) (a:=8) (b:=5) (at63 h) (h 64 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at65 (h : Evidence) : At 233629 6336 :=
  at_next (span:=3120) (n:=96) (at64 h) (h 65 (by decide)) (by decide +kernel)
theorem full65 (h : Evidence) : Prefix From 6336 0 9 :=
  join_prefix (t:=6240) (k:=96) (full64 h)
    (local_prefix (off:=230509) (span:=3120) (ps:=row65) (a:=1) (b:=3) (at64 h) (h 65 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at66 (h : Evidence) : At 237589 6432 :=
  at_next (span:=3960) (n:=96) (at65 h) (h 66 (by decide)) (by decide +kernel)
theorem wit6382 (h : Evidence) : Prefix From 6382 7 1 :=
  join_prefix (t:=6336) (k:=46) (full65 h)
    (local_prefix (off:=233629) (span:=3960) (ps:=row66) (a:=7) (b:=3) (at65 h) (h 66 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full66 (h : Evidence) : Prefix From 6432 2 7 :=
  join_prefix (t:=6336) (k:=96) (full65 h)
    (local_prefix (off:=233629) (span:=3960) (ps:=row66) (a:=2) (b:=9) (at65 h) (h 66 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at67 (h : Evidence) : At 240711 6528 :=
  at_next (span:=3122) (n:=96) (at66 h) (h 67 (by decide)) (by decide +kernel)
theorem full67 (h : Evidence) : Prefix From 6528 2 10 :=
  join_prefix (t:=6432) (k:=96) (full66 h)
    (local_prefix (off:=237589) (span:=3122) (ps:=row67) (a:=0) (b:=3) (at66 h) (h 67 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at68 (h : Evidence) : At 244147 6624 :=
  at_next (span:=3436) (n:=96) (at67 h) (h 68 (by decide)) (by decide +kernel)
theorem full68 (h : Evidence) : Prefix From 6624 4 9 :=
  join_prefix (t:=6528) (k:=96) (full67 h)
    (local_prefix (off:=240711) (span:=3436) (ps:=row68) (a:=2) (b:=10) (at67 h) (h 68 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at69 (h : Evidence) : At 247749 6720 :=
  at_next (span:=3602) (n:=96) (at68 h) (h 69 (by decide)) (by decide +kernel)
theorem full69 (h : Evidence) : Prefix From 6720 10 6 :=
  join_prefix (t:=6624) (k:=96) (full68 h)
    (local_prefix (off:=244147) (span:=3602) (ps:=row69) (a:=6) (b:=8) (at68 h) (h 69 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at70 (h : Evidence) : At 251619 6816 :=
  at_next (span:=3870) (n:=96) (at69 h) (h 70 (by decide)) (by decide +kernel)
theorem full70 (h : Evidence) : Prefix From 6816 9 6 :=
  join_prefix (t:=6720) (k:=96) (full69 h)
    (local_prefix (off:=247749) (span:=3870) (ps:=row70) (a:=10) (b:=0) (at69 h) (h 70 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at71 (h : Evidence) : At 255081 6912 :=
  at_next (span:=3462) (n:=96) (at70 h) (h 71 (by decide)) (by decide +kernel)
theorem wit6866 (h : Evidence) : Prefix From 6866 2 4 :=
  join_prefix (t:=6816) (k:=50) (full70 h)
    (local_prefix (off:=251619) (span:=3462) (ps:=row71) (a:=4) (b:=9) (at70 h) (h 71 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full71 (h : Evidence) : Prefix From 6912 9 9 :=
  join_prefix (t:=6816) (k:=96) (full70 h)
    (local_prefix (off:=251619) (span:=3462) (ps:=row71) (a:=0) (b:=3) (at70 h) (h 71 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at72 (h : Evidence) : At 258393 7008 :=
  at_next (span:=3312) (n:=96) (at71 h) (h 72 (by decide)) (by decide +kernel)
theorem full72 (h : Evidence) : Prefix From 7008 6 5 :=
  join_prefix (t:=6912) (k:=96) (full71 h)
    (local_prefix (off:=255081) (span:=3312) (ps:=row72) (a:=8) (b:=7) (at71 h) (h 72 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at73 (h : Evidence) : At 261891 7104 :=
  at_next (span:=3498) (n:=96) (at72 h) (h 73 (by decide)) (by decide +kernel)
theorem wit7042 (h : Evidence) : Prefix From 7042 4 1 :=
  join_prefix (t:=7008) (k:=34) (full72 h)
    (local_prefix (off:=258393) (span:=3498) (ps:=row73) (a:=9) (b:=7) (at72 h) (h 73 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full73 (h : Evidence) : Prefix From 7104 8 10 :=
  join_prefix (t:=7008) (k:=96) (full72 h)
    (local_prefix (off:=258393) (span:=3498) (ps:=row73) (a:=2) (b:=5) (at72 h) (h 73 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at74 (h : Evidence) : At 265497 7200 :=
  at_next (span:=3606) (n:=96) (at73 h) (h 74 (by decide)) (by decide +kernel)
theorem wit7174 (h : Evidence) : Prefix From 7174 1 3 :=
  join_prefix (t:=7104) (k:=70) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=4) (b:=4) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit7196 (h : Evidence) : Prefix From 7196 2 2 :=
  join_prefix (t:=7104) (k:=92) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=5) (b:=3) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full74 (h : Evidence) : Prefix From 7200 7 3 :=
  join_prefix (t:=7104) (k:=96) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=10) (b:=4) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at75 (h : Evidence) : At 268897 7296 :=
  at_next (span:=3400) (n:=96) (at74 h) (h 75 (by decide)) (by decide +kernel)
theorem wit7262 (h : Evidence) : Prefix From 7262 2 9 :=
  join_prefix (t:=7200) (k:=62) (full74 h)
    (local_prefix (off:=265497) (span:=3400) (ps:=row75) (a:=6) (b:=6) (at74 h) (h 75 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full75 (h : Evidence) : Prefix From 7296 8 7 :=
  join_prefix (t:=7200) (k:=96) (full74 h)
    (local_prefix (off:=265497) (span:=3400) (ps:=row75) (a:=1) (b:=4) (at74 h) (h 75 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at76 (h : Evidence) : At 272461 7392 :=
  at_next (span:=3564) (n:=96) (at75 h) (h 76 (by decide)) (by decide +kernel)
theorem full76 (h : Evidence) : Prefix From 7392 3 6 :=
  join_prefix (t:=7296) (k:=96) (full75 h)
    (local_prefix (off:=268897) (span:=3564) (ps:=row76) (a:=6) (b:=10) (at75 h) (h 76 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at77 (h : Evidence) : At 275353 7488 :=
  at_next (span:=2892) (n:=96) (at76 h) (h 77 (by decide)) (by decide +kernel)
theorem full77 (h : Evidence) : Prefix From 7488 3 7 :=
  join_prefix (t:=7392) (k:=96) (full76 h)
    (local_prefix (off:=272461) (span:=2892) (ps:=row77) (a:=0) (b:=1) (at76 h) (h 77 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at78 (h : Evidence) : At 278811 7584 :=
  at_next (span:=3458) (n:=96) (at77 h) (h 78 (by decide)) (by decide +kernel)
theorem full78 (h : Evidence) : Prefix From 7584 9 7 :=
  join_prefix (t:=7488) (k:=96) (full77 h)
    (local_prefix (off:=275353) (span:=3458) (ps:=row78) (a:=6) (b:=0) (at77 h) (h 78 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at79 (h : Evidence) : At 282027 7680 :=
  at_next (span:=3216) (n:=96) (at78 h) (h 79 (by decide)) (by decide +kernel)
theorem wit7636 (h : Evidence) : Prefix From 7636 0 6 :=
  join_prefix (t:=7584) (k:=52) (full78 h)
    (local_prefix (off:=278811) (span:=3216) (ps:=row79) (a:=2) (b:=10) (at78 h) (h 79 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full79 (h : Evidence) : Prefix From 7680 7 9 :=
  join_prefix (t:=7584) (k:=96) (full78 h)
    (local_prefix (off:=278811) (span:=3216) (ps:=row79) (a:=9) (b:=2) (at78 h) (h 79 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at80 (h : Evidence) : At 285411 7776 :=
  at_next (span:=3384) (n:=96) (at79 h) (h 80 (by decide)) (by decide +kernel)
theorem full80 (h : Evidence) : Prefix From 7776 3 5 :=
  join_prefix (t:=7680) (k:=96) (full79 h)
    (local_prefix (off:=282027) (span:=3384) (ps:=row80) (a:=7) (b:=7) (at79 h) (h 80 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at81 (h : Evidence) : At 289447 7872 :=
  at_next (span:=4036) (n:=96) (at80 h) (h 81 (by decide)) (by decide +kernel)
theorem wit7790 (h : Evidence) : Prefix From 7790 7 0 :=
  join_prefix (t:=7776) (k:=14) (full80 h)
    (local_prefix (off:=285411) (span:=4036) (ps:=row81) (a:=4) (b:=6) (at80 h) (h 81 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full81 (h : Evidence) : Prefix From 7872 2 2 :=
  join_prefix (t:=7776) (k:=96) (full80 h)
    (local_prefix (off:=285411) (span:=4036) (ps:=row81) (a:=10) (b:=8) (at80 h) (h 81 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at82 (h : Evidence) : At 292591 7968 :=
  at_next (span:=3144) (n:=96) (at81 h) (h 82 (by decide)) (by decide +kernel)
theorem wit7900 (h : Evidence) : Prefix From 7900 10 5 :=
  join_prefix (t:=7872) (k:=28) (full81 h)
    (local_prefix (off:=289447) (span:=3144) (ps:=row82) (a:=8) (b:=3) (at81 h) (h 82 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full82 (h : Evidence) : Prefix From 7968 5 1 :=
  join_prefix (t:=7872) (k:=96) (full81 h)
    (local_prefix (off:=289447) (span:=3144) (ps:=row82) (a:=3) (b:=10) (at81 h) (h 82 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at83 (h : Evidence) : At 296203 8064 :=
  at_next (span:=3612) (n:=96) (at82 h) (h 83 (by decide)) (by decide +kernel)
theorem full83 (h : Evidence) : Prefix From 8064 9 10 :=
  join_prefix (t:=7968) (k:=96) (full82 h)
    (local_prefix (off:=292591) (span:=3612) (ps:=row83) (a:=4) (b:=9) (at82 h) (h 83 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at84 (h : Evidence) : At 299461 8160 :=
  at_next (span:=3258) (n:=96) (at83 h) (h 84 (by decide)) (by decide +kernel)
theorem full84 (h : Evidence) : Prefix From 8160 9 4 :=
  join_prefix (t:=8064) (k:=96) (full83 h)
    (local_prefix (off:=296203) (span:=3258) (ps:=row84) (a:=0) (b:=5) (at83 h) (h 84 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at85 (h : Evidence) : At 302707 8256 :=
  at_next (span:=3246) (n:=96) (at84 h) (h 85 (by decide)) (by decide +kernel)
theorem wit8164 (h : Evidence) : Prefix From 8164 0 10 :=
  join_prefix (t:=8160) (k:=4) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=2) (b:=6) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
theorem wit8252 (h : Evidence) : Prefix From 8252 7 6 :=
  join_prefix (t:=8160) (k:=92) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=9) (b:=2) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full85 (h : Evidence) : Prefix From 8256 1 2 :=
  join_prefix (t:=8160) (k:=96) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=3) (b:=9) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at86 (h : Evidence) : At 306049 8352 :=
  at_next (span:=3342) (n:=96) (at85 h) (h 86 (by decide)) (by decide +kernel)
theorem full86 (h : Evidence) : Prefix From 8352 3 6 :=
  join_prefix (t:=8256) (k:=96) (full85 h)
    (local_prefix (off:=302707) (span:=3342) (ps:=row86) (a:=2) (b:=4) (at85 h) (h 86 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at87 (h : Evidence) : At 309591 8448 :=
  at_next (span:=3542) (n:=96) (at86 h) (h 87 (by decide)) (by decide +kernel)
theorem full87 (h : Evidence) : Prefix From 8448 8 10 :=
  join_prefix (t:=8352) (k:=96) (full86 h)
    (local_prefix (off:=306049) (span:=3542) (ps:=row87) (a:=5) (b:=4) (at86 h) (h 87 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at88 (h : Evidence) : At 313333 8544 :=
  at_next (span:=3742) (n:=96) (at87 h) (h 88 (by decide)) (by decide +kernel)
theorem full88 (h : Evidence) : Prefix From 8544 2 4 :=
  join_prefix (t:=8448) (k:=96) (full87 h)
    (local_prefix (off:=309591) (span:=3742) (ps:=row88) (a:=5) (b:=5) (at87 h) (h 88 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at89 (h : Evidence) : At 317001 8640 :=
  at_next (span:=3668) (n:=96) (at88 h) (h 89 (by decide)) (by decide +kernel)
theorem full89 (h : Evidence) : Prefix From 8640 6 5 :=
  join_prefix (t:=8544) (k:=96) (full88 h)
    (local_prefix (off:=313333) (span:=3668) (ps:=row89) (a:=4) (b:=1) (at88 h) (h 89 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at90 (h : Evidence) : At 320641 8736 :=
  at_next (span:=3640) (n:=96) (at89 h) (h 90 (by decide)) (by decide +kernel)
theorem full90 (h : Evidence) : Prefix From 8736 0 2 :=
  join_prefix (t:=8640) (k:=96) (full89 h)
    (local_prefix (off:=317001) (span:=3640) (ps:=row90) (a:=5) (b:=8) (at89 h) (h 90 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at91 (h : Evidence) : At 324253 8832 :=
  at_next (span:=3612) (n:=96) (at90 h) (h 91 (by decide)) (by decide +kernel)
theorem full91 (h : Evidence) : Prefix From 8832 0 0 :=
  join_prefix (t:=8736) (k:=96) (full90 h)
    (local_prefix (off:=320641) (span:=3612) (ps:=row91) (a:=0) (b:=9) (at90 h) (h 91 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at92 (h : Evidence) : At 327853 8928 :=
  at_next (span:=3600) (n:=96) (at91 h) (h 92 (by decide)) (by decide +kernel)
theorem wit8846 (h : Evidence) : Prefix From 8846 4 8 :=
  join_prefix (t:=8832) (k:=14) (full91 h)
    (local_prefix (off:=324253) (span:=3600) (ps:=row92) (a:=4) (b:=8) (at91 h) (h 92 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full92 (h : Evidence) : Prefix From 8928 7 7 :=
  join_prefix (t:=8832) (k:=96) (full91 h)
    (local_prefix (off:=324253) (span:=3600) (ps:=row92) (a:=7) (b:=7) (at91 h) (h 92 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at93 (h : Evidence) : At 331197 9024 :=
  at_next (span:=3344) (n:=96) (at92 h) (h 93 (by decide)) (by decide +kernel)
theorem full93 (h : Evidence) : Prefix From 9024 2 4 :=
  join_prefix (t:=8928) (k:=96) (full92 h)
    (local_prefix (off:=327853) (span:=3344) (ps:=row93) (a:=6) (b:=8) (at92 h) (h 93 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at94 (h : Evidence) : At 334683 9120 :=
  at_next (span:=3486) (n:=96) (at93 h) (h 94 (by decide)) (by decide +kernel)
theorem full94 (h : Evidence) : Prefix From 9120 2 3 :=
  join_prefix (t:=9024) (k:=96) (full93 h)
    (local_prefix (off:=331197) (span:=3486) (ps:=row94) (a:=0) (b:=10) (at93 h) (h 94 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at95 (h : Evidence) : At 338457 9216 :=
  at_next (span:=3774) (n:=96) (at94 h) (h 95 (by decide)) (by decide +kernel)
theorem full95 (h : Evidence) : Prefix From 9216 8 4 :=
  join_prefix (t:=9120) (k:=96) (full94 h)
    (local_prefix (off:=334683) (span:=3774) (ps:=row95) (a:=6) (b:=1) (at94 h) (h 95 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at96 (h : Evidence) : At 341961 9312 :=
  at_next (span:=3504) (n:=96) (at95 h) (h 96 (by decide)) (by decide +kernel)
theorem full96 (h : Evidence) : Prefix From 9312 7 5 :=
  join_prefix (t:=9216) (k:=96) (full95 h)
    (local_prefix (off:=338457) (span:=3504) (ps:=row96) (a:=10) (b:=1) (at95 h) (h 96 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at97 (h : Evidence) : At 345231 9408 :=
  at_next (span:=3270) (n:=96) (at96 h) (h 97 (by decide)) (by decide +kernel)
theorem full97 (h : Evidence) : Prefix From 9408 3 5 :=
  join_prefix (t:=9312) (k:=96) (full96 h)
    (local_prefix (off:=341961) (span:=3270) (ps:=row97) (a:=7) (b:=0) (at96 h) (h 97 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at98 (h : Evidence) : At 348411 9504 :=
  at_next (span:=3180) (n:=96) (at97 h) (h 98 (by decide)) (by decide +kernel)
theorem wit9418 (h : Evidence) : Prefix From 9418 0 9 :=
  join_prefix (t:=9408) (k:=10) (full97 h)
    (local_prefix (off:=345231) (span:=3180) (ps:=row98) (a:=8) (b:=4) (at97 h) (h 98 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full98 (h : Evidence) : Prefix From 9504 8 9 :=
  join_prefix (t:=9408) (k:=96) (full97 h)
    (local_prefix (off:=345231) (span:=3180) (ps:=row98) (a:=5) (b:=4) (at97 h) (h 98 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at99 (h : Evidence) : At 352227 9600 :=
  at_next (span:=3816) (n:=96) (at98 h) (h 99 (by decide)) (by decide +kernel)
theorem full99 (h : Evidence) : Prefix From 9600 2 1 :=
  join_prefix (t:=9504) (k:=96) (full98 h)
    (local_prefix (off:=348411) (span:=3816) (ps:=row99) (a:=5) (b:=3) (at98 h) (h 99 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at100 (h : Evidence) : At 355489 9696 :=
  at_next (span:=3262) (n:=96) (at99 h) (h 100 (by decide)) (by decide +kernel)
theorem full100 (h : Evidence) : Prefix From 9696 7 1 :=
  join_prefix (t:=9600) (k:=96) (full99 h)
    (local_prefix (off:=352227) (span:=3262) (ps:=row100) (a:=5) (b:=0) (at99 h) (h 100 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at101 (h : Evidence) : At 359067 9792 :=
  at_next (span:=3578) (n:=96) (at100 h) (h 101 (by decide)) (by decide +kernel)
theorem full101 (h : Evidence) : Prefix From 9792 9 5 :=
  join_prefix (t:=9696) (k:=96) (full100 h)
    (local_prefix (off:=355489) (span:=3578) (ps:=row101) (a:=2) (b:=4) (at100 h) (h 101 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at102 (h : Evidence) : At 362947 9888 :=
  at_next (span:=3880) (n:=96) (at101 h) (h 102 (by decide)) (by decide +kernel)
theorem full102 (h : Evidence) : Prefix From 9888 10 7 :=
  join_prefix (t:=9792) (k:=96) (full101 h)
    (local_prefix (off:=359067) (span:=3880) (ps:=row102) (a:=1) (b:=2) (at101 h) (h 102 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at103 (h : Evidence) : At 366507 9984 :=
  at_next (span:=3560) (n:=96) (at102 h) (h 103 (by decide)) (by decide +kernel)
theorem full103 (h : Evidence) : Prefix From 9984 0 7 :=
  join_prefix (t:=9888) (k:=96) (full102 h)
    (local_prefix (off:=362947) (span:=3560) (ps:=row103) (a:=1) (b:=0) (at102 h) (h 103 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at104 (h : Evidence) : At 370329 10080 :=
  at_next (span:=3822) (n:=96) (at103 h) (h 104 (by decide)) (by decide +kernel)
theorem full104 (h : Evidence) : Prefix From 10080 2 8 :=
  join_prefix (t:=9984) (k:=96) (full103 h)
    (local_prefix (off:=366507) (span:=3822) (ps:=row104) (a:=2) (b:=1) (at103 h) (h 104 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at105 (h : Evidence) : At 373963 10176 :=
  at_next (span:=3634) (n:=96) (at104 h) (h 105 (by decide)) (by decide +kernel)
theorem full105 (h : Evidence) : Prefix From 10176 4 0 :=
  join_prefix (t:=10080) (k:=96) (full104 h)
    (local_prefix (off:=370329) (span:=3634) (ps:=row105) (a:=2) (b:=3) (at104 h) (h 105 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at106 (h : Evidence) : At 377533 10272 :=
  at_next (span:=3570) (n:=96) (at105 h) (h 106 (by decide)) (by decide +kernel)
theorem full106 (h : Evidence) : Prefix From 10272 6 6 :=
  join_prefix (t:=10176) (k:=96) (full105 h)
    (local_prefix (off:=373963) (span:=3570) (ps:=row106) (a:=2) (b:=6) (at105 h) (h 106 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at107 (h : Evidence) : At 380989 10368 :=
  at_next (span:=3456) (n:=96) (at106 h) (h 107 (by decide)) (by decide +kernel)
theorem full107 (h : Evidence) : Prefix From 10368 3 0 :=
  join_prefix (t:=10272) (k:=96) (full106 h)
    (local_prefix (off:=377533) (span:=3456) (ps:=row107) (a:=8) (b:=5) (at106 h) (h 107 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at108 (h : Evidence) : At 384397 10464 :=
  at_next (span:=3408) (n:=96) (at107 h) (h 108 (by decide)) (by decide +kernel)
theorem wit10430 (h : Evidence) : Prefix From 10430 6 6 :=
  join_prefix (t:=10368) (k:=62) (full107 h)
    (local_prefix (off:=380989) (span:=3408) (ps:=row108) (a:=3) (b:=6) (at107 h) (h 108 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full108 (h : Evidence) : Prefix From 10464 10 2 :=
  join_prefix (t:=10368) (k:=96) (full107 h)
    (local_prefix (off:=380989) (span:=3408) (ps:=row108) (a:=7) (b:=2) (at107 h) (h 108 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at109 (h : Evidence) : At 388479 10560 :=
  at_next (span:=4082) (n:=96) (at108 h) (h 109 (by decide)) (by decide +kernel)
theorem full109 (h : Evidence) : Prefix From 10560 6 3 :=
  join_prefix (t:=10464) (k:=96) (full108 h)
    (local_prefix (off:=384397) (span:=4082) (ps:=row109) (a:=7) (b:=1) (at108 h) (h 109 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at110 (h : Evidence) : At 391971 10656 :=
  at_next (span:=3492) (n:=96) (at109 h) (h 110 (by decide)) (by decide +kernel)
theorem full110 (h : Evidence) : Prefix From 10656 5 2 :=
  join_prefix (t:=10560) (k:=96) (full109 h)
    (local_prefix (off:=388479) (span:=3492) (ps:=row110) (a:=10) (b:=10) (at109 h) (h 110 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at111 (h : Evidence) : At 395533 10752 :=
  at_next (span:=3562) (n:=96) (at110 h) (h 111 (by decide)) (by decide +kernel)
theorem full111 (h : Evidence) : Prefix From 10752 7 9 :=
  join_prefix (t:=10656) (k:=96) (full110 h)
    (local_prefix (off:=391971) (span:=3562) (ps:=row111) (a:=2) (b:=7) (at110 h) (h 111 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at112 (h : Evidence) : At 399001 10848 :=
  at_next (span:=3468) (n:=96) (at111 h) (h 112 (by decide)) (by decide +kernel)
theorem full112 (h : Evidence) : Prefix From 10848 5 10 :=
  join_prefix (t:=10752) (k:=96) (full111 h)
    (local_prefix (off:=395533) (span:=3468) (ps:=row112) (a:=9) (b:=1) (at111 h) (h 112 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at113 (h : Evidence) : At 402799 10944 :=
  at_next (span:=3798) (n:=96) (at112 h) (h 113 (by decide)) (by decide +kernel)
theorem full113 (h : Evidence) : Prefix From 10944 4 2 :=
  join_prefix (t:=10848) (k:=96) (full112 h)
    (local_prefix (off:=399001) (span:=3798) (ps:=row113) (a:=10) (b:=3) (at112 h) (h 113 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at114 (h : Evidence) : At 406323 11040 :=
  at_next (span:=3524) (n:=96) (at113 h) (h 114 (by decide)) (by decide +kernel)
theorem full114 (h : Evidence) : Prefix From 11040 7 3 :=
  join_prefix (t:=10944) (k:=96) (full113 h)
    (local_prefix (off:=402799) (span:=3524) (ps:=row114) (a:=3) (b:=1) (at113 h) (h 114 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at115 (h : Evidence) : At 410011 11136 :=
  at_next (span:=3688) (n:=96) (at114 h) (h 115 (by decide)) (by decide +kernel)
theorem wit11068 (h : Evidence) : Prefix From 11068 9 7 :=
  join_prefix (t:=11040) (k:=28) (full114 h)
    (local_prefix (off:=406323) (span:=3688) (ps:=row115) (a:=2) (b:=4) (at114 h) (h 115 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full115 (h : Evidence) : Prefix From 11136 0 4 :=
  join_prefix (t:=11040) (k:=96) (full114 h)
    (local_prefix (off:=406323) (span:=3688) (ps:=row115) (a:=4) (b:=1) (at114 h) (h 115 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at116 (h : Evidence) : At 413749 11232 :=
  at_next (span:=3738) (n:=96) (at115 h) (h 116 (by decide)) (by decide +kernel)
theorem wit11222 (h : Evidence) : Prefix From 11222 6 3 :=
  join_prefix (t:=11136) (k:=86) (full115 h)
    (local_prefix (off:=410011) (span:=3738) (ps:=row116) (a:=6) (b:=10) (at115 h) (h 116 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full116 (h : Evidence) : Prefix From 11232 9 7 :=
  join_prefix (t:=11136) (k:=96) (full115 h)
    (local_prefix (off:=410011) (span:=3738) (ps:=row116) (a:=9) (b:=3) (at115 h) (h 116 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at117 (h : Evidence) : At 417253 11328 :=
  at_next (span:=3504) (n:=96) (at116 h) (h 117 (by decide)) (by decide +kernel)
theorem full117 (h : Evidence) : Prefix From 11328 5 1 :=
  join_prefix (t:=11232) (k:=96) (full116 h)
    (local_prefix (off:=413749) (span:=3504) (ps:=row117) (a:=7) (b:=5) (at116 h) (h 117 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at118 (h : Evidence) : At 420747 11424 :=
  at_next (span:=3494) (n:=96) (at117 h) (h 118 (by decide)) (by decide +kernel)
theorem full118 (h : Evidence) : Prefix From 11424 6 3 :=
  join_prefix (t:=11328) (k:=96) (full117 h)
    (local_prefix (off:=417253) (span:=3494) (ps:=row118) (a:=1) (b:=2) (at117 h) (h 118 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at119 (h : Evidence) : At 424201 11520 :=
  at_next (span:=3454) (n:=96) (at118 h) (h 119 (by decide)) (by decide +kernel)
theorem full119 (h : Evidence) : Prefix From 11520 9 10 :=
  join_prefix (t:=11424) (k:=96) (full118 h)
    (local_prefix (off:=420747) (span:=3454) (ps:=row119) (a:=3) (b:=7) (at118 h) (h 119 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at120 (h : Evidence) : At 427329 11616 :=
  at_next (span:=3128) (n:=96) (at119 h) (h 120 (by decide)) (by decide +kernel)
theorem full120 (h : Evidence) : Prefix From 11616 6 1 :=
  join_prefix (t:=11520) (k:=96) (full119 h)
    (local_prefix (off:=424201) (span:=3128) (ps:=row120) (a:=8) (b:=2) (at119 h) (h 120 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at121 (h : Evidence) : At 430723 11712 :=
  at_next (span:=3394) (n:=96) (at120 h) (h 121 (by decide)) (by decide +kernel)
theorem full121 (h : Evidence) : Prefix From 11712 6 1 :=
  join_prefix (t:=11616) (k:=96) (full120 h)
    (local_prefix (off:=427329) (span:=3394) (ps:=row121) (a:=0) (b:=0) (at120 h) (h 121 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at122 (h : Evidence) : At 434193 11808 :=
  at_next (span:=3470) (n:=96) (at121 h) (h 122 (by decide)) (by decide +kernel)
theorem full122 (h : Evidence) : Prefix From 11808 9 7 :=
  join_prefix (t:=11712) (k:=96) (full121 h)
    (local_prefix (off:=430723) (span:=3470) (ps:=row122) (a:=3) (b:=6) (at121 h) (h 122 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at123 (h : Evidence) : At 437947 11904 :=
  at_next (span:=3754) (n:=96) (at122 h) (h 123 (by decide)) (by decide +kernel)
theorem full123 (h : Evidence) : Prefix From 11904 0 2 :=
  join_prefix (t:=11808) (k:=96) (full122 h)
    (local_prefix (off:=434193) (span:=3754) (ps:=row123) (a:=2) (b:=6) (at122 h) (h 123 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at124 (h : Evidence) : At 441051 12000 :=
  at_next (span:=3104) (n:=96) (at123 h) (h 124 (by decide)) (by decide +kernel)
theorem full124 (h : Evidence) : Prefix From 12000 7 7 :=
  join_prefix (t:=11904) (k:=96) (full123 h)
    (local_prefix (off:=437947) (span:=3104) (ps:=row124) (a:=7) (b:=5) (at123 h) (h 124 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at125 (h : Evidence) : At 444193 12096 :=
  at_next (span:=3142) (n:=96) (at124 h) (h 125 (by decide)) (by decide +kernel)
theorem full125 (h : Evidence) : Prefix From 12096 3 3 :=
  join_prefix (t:=12000) (k:=96) (full124 h)
    (local_prefix (off:=441051) (span:=3142) (ps:=row125) (a:=7) (b:=7) (at124 h) (h 125 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at126 (h : Evidence) : At 448077 12192 :=
  at_next (span:=3884) (n:=96) (at125 h) (h 126 (by decide)) (by decide +kernel)
theorem full126 (h : Evidence) : Prefix From 12192 10 9 :=
  join_prefix (t:=12096) (k:=96) (full125 h)
    (local_prefix (off:=444193) (span:=3884) (ps:=row126) (a:=7) (b:=6) (at125 h) (h 126 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at127 (h : Evidence) : At 451507 12288 :=
  at_next (span:=3430) (n:=96) (at126 h) (h 127 (by decide)) (by decide +kernel)
theorem full127 (h : Evidence) : Prefix From 12288 4 0 :=
  join_prefix (t:=12192) (k:=96) (full126 h)
    (local_prefix (off:=448077) (span:=3430) (ps:=row127) (a:=5) (b:=2) (at126 h) (h 127 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at128 (h : Evidence) : At 454797 12384 :=
  at_next (span:=3290) (n:=96) (at127 h) (h 128 (by decide)) (by decide +kernel)
theorem full128 (h : Evidence) : Prefix From 12384 2 4 :=
  join_prefix (t:=12288) (k:=96) (full127 h)
    (local_prefix (off:=451507) (span:=3290) (ps:=row128) (a:=9) (b:=4) (at127 h) (h 128 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at129 (h : Evidence) : At 458073 12480 :=
  at_next (span:=3276) (n:=96) (at128 h) (h 129 (by decide)) (by decide +kernel)
theorem wit12410 (h : Evidence) : Prefix From 12410 5 2 :=
  join_prefix (t:=12384) (k:=26) (full128 h)
    (local_prefix (off:=454797) (span:=3276) (ps:=row129) (a:=3) (b:=9) (at128 h) (h 129 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full129 (h : Evidence) : Prefix From 12480 4 10 :=
  join_prefix (t:=12384) (k:=96) (full128 h)
    (local_prefix (off:=454797) (span:=3276) (ps:=row129) (a:=2) (b:=6) (at128 h) (h 129 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at130 (h : Evidence) : At 461253 12576 :=
  at_next (span:=3180) (n:=96) (at129 h) (h 130 (by decide)) (by decide +kernel)
theorem full130 (h : Evidence) : Prefix From 12576 6 6 :=
  join_prefix (t:=12480) (k:=96) (full129 h)
    (local_prefix (off:=458073) (span:=3180) (ps:=row130) (a:=2) (b:=7) (at129 h) (h 130 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at131 (h : Evidence) : At 464521 12672 :=
  at_next (span:=3268) (n:=96) (at130 h) (h 131 (by decide)) (by decide +kernel)
theorem full131 (h : Evidence) : Prefix From 12672 9 9 :=
  join_prefix (t:=12576) (k:=96) (full130 h)
    (local_prefix (off:=461253) (span:=3268) (ps:=row131) (a:=3) (b:=3) (at130 h) (h 131 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at132 (h : Evidence) : At 468109 12768 :=
  at_next (span:=3588) (n:=96) (at131 h) (h 132 (by decide)) (by decide +kernel)
theorem full132 (h : Evidence) : Prefix From 12768 2 6 :=
  join_prefix (t:=12672) (k:=96) (full131 h)
    (local_prefix (off:=464521) (span:=3588) (ps:=row132) (a:=4) (b:=8) (at131 h) (h 132 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at133 (h : Evidence) : At 471781 12864 :=
  at_next (span:=3672) (n:=96) (at132 h) (h 133 (by decide)) (by decide +kernel)
theorem full133 (h : Evidence) : Prefix From 12864 2 4 :=
  join_prefix (t:=12768) (k:=96) (full132 h)
    (local_prefix (off:=468109) (span:=3672) (ps:=row133) (a:=0) (b:=9) (at132 h) (h 133 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at134 (h : Evidence) : At 475501 12960 :=
  at_next (span:=3720) (n:=96) (at133 h) (h 134 (by decide)) (by decide +kernel)
theorem full134 (h : Evidence) : Prefix From 12960 7 6 :=
  join_prefix (t:=12864) (k:=96) (full133 h)
    (local_prefix (off:=471781) (span:=3720) (ps:=row134) (a:=5) (b:=2) (at133 h) (h 134 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at135 (h : Evidence) : At 478801 13056 :=
  at_next (span:=3300) (n:=96) (at134 h) (h 135 (by decide)) (by decide +kernel)
theorem full135 (h : Evidence) : Prefix From 13056 8 9 :=
  join_prefix (t:=12960) (k:=96) (full134 h)
    (local_prefix (off:=475501) (span:=3300) (ps:=row135) (a:=1) (b:=3) (at134 h) (h 135 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at136 (h : Evidence) : At 483643 13152 :=
  at_next (span:=4842) (n:=96) (at135 h) (h 136 (by decide)) (by decide +kernel)
theorem wit13136 (h : Evidence) : Prefix From 13136 1 1 :=
  join_prefix (t:=13056) (k:=80) (full135 h)
    (local_prefix (off:=478801) (span:=4842) (ps:=row136) (a:=4) (b:=3) (at135 h) (h 136 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full136 (h : Evidence) : Prefix From 13152 2 9 :=
  join_prefix (t:=13056) (k:=96) (full135 h)
    (local_prefix (off:=478801) (span:=4842) (ps:=row136) (a:=5) (b:=0) (at135 h) (h 136 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at137 (h : Evidence) : At 487741 13248 :=
  at_next (span:=4098) (n:=96) (at136 h) (h 137 (by decide)) (by decide +kernel)
theorem wit13180 (h : Evidence) : Prefix From 13180 5 9 :=
  join_prefix (t:=13152) (k:=28) (full136 h)
    (local_prefix (off:=483643) (span:=4098) (ps:=row137) (a:=3) (b:=0) (at136 h) (h 137 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full137 (h : Evidence) : Prefix From 13248 3 1 :=
  join_prefix (t:=13152) (k:=96) (full136 h)
    (local_prefix (off:=483643) (span:=4098) (ps:=row137) (a:=1) (b:=3) (at136 h) (h 137 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at138 (h : Evidence) : At 490683 13344 :=
  at_next (span:=2942) (n:=96) (at137 h) (h 138 (by decide)) (by decide +kernel)
theorem full138 (h : Evidence) : Prefix From 13344 5 1 :=
  join_prefix (t:=13248) (k:=96) (full137 h)
    (local_prefix (off:=487741) (span:=2942) (ps:=row138) (a:=2) (b:=0) (at137 h) (h 138 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at139 (h : Evidence) : At 493947 13440 :=
  at_next (span:=3264) (n:=96) (at138 h) (h 139 (by decide)) (by decide +kernel)
theorem full139 (h : Evidence) : Prefix From 13440 1 2 :=
  join_prefix (t:=13344) (k:=96) (full138 h)
    (local_prefix (off:=490683) (span:=3264) (ps:=row139) (a:=7) (b:=1) (at138 h) (h 139 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at140 (h : Evidence) : At 497019 13536 :=
  at_next (span:=3072) (n:=96) (at139 h) (h 140 (by decide)) (by decide +kernel)
theorem full140 (h : Evidence) : Prefix From 13536 4 6 :=
  join_prefix (t:=13440) (k:=96) (full139 h)
    (local_prefix (off:=493947) (span:=3072) (ps:=row140) (a:=3) (b:=4) (at139 h) (h 140 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at141 (h : Evidence) : At 500847 13632 :=
  at_next (span:=3828) (n:=96) (at140 h) (h 141 (by decide)) (by decide +kernel)
theorem full141 (h : Evidence) : Prefix From 13632 5 4 :=
  join_prefix (t:=13536) (k:=96) (full140 h)
    (local_prefix (off:=497019) (span:=3828) (ps:=row141) (a:=1) (b:=9) (at140 h) (h 141 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at142 (h : Evidence) : At 503497 13728 :=
  at_next (span:=2650) (n:=96) (at141 h) (h 142 (by decide)) (by decide +kernel)
theorem wit13642 (h : Evidence) : Prefix From 13642 10 10 :=
  join_prefix (t:=13632) (k:=10) (full141 h)
    (local_prefix (off:=500847) (span:=2650) (ps:=row142) (a:=5) (b:=6) (at141 h) (h 142 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full142 (h : Evidence) : Prefix From 13728 5 5 :=
  join_prefix (t:=13632) (k:=96) (full141 h)
    (local_prefix (off:=500847) (span:=2650) (ps:=row142) (a:=0) (b:=1) (at141 h) (h 142 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at143 (h : Evidence) : At 506937 13824 :=
  at_next (span:=3440) (n:=96) (at142 h) (h 143 (by decide)) (by decide +kernel)
theorem wit13730 (h : Evidence) : Prefix From 13730 9 4 :=
  join_prefix (t:=13728) (k:=2) (full142 h)
    (local_prefix (off:=503497) (span:=3440) (ps:=row143) (a:=4) (b:=10) (at142 h) (h 143 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full143 (h : Evidence) : Prefix From 13824 2 3 :=
  join_prefix (t:=13728) (k:=96) (full142 h)
    (local_prefix (off:=503497) (span:=3440) (ps:=row143) (a:=8) (b:=9) (at142 h) (h 143 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at144 (h : Evidence) : At 510601 13920 :=
  at_next (span:=3664) (n:=96) (at143 h) (h 144 (by decide)) (by decide +kernel)
theorem full144 (h : Evidence) : Prefix From 13920 7 6 :=
  join_prefix (t:=13824) (k:=96) (full143 h)
    (local_prefix (off:=506937) (span:=3664) (ps:=row144) (a:=5) (b:=3) (at143 h) (h 144 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at145 (h : Evidence) : At 513681 14016 :=
  at_next (span:=3080) (n:=96) (at144 h) (h 145 (by decide)) (by decide +kernel)
theorem full145 (h : Evidence) : Prefix From 14016 10 5 :=
  join_prefix (t:=13920) (k:=96) (full144 h)
    (local_prefix (off:=510601) (span:=3080) (ps:=row145) (a:=3) (b:=10) (at144 h) (h 145 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at146 (h : Evidence) : At 517179 14112 :=
  at_next (span:=3498) (n:=96) (at145 h) (h 146 (by decide)) (by decide +kernel)
theorem full146 (h : Evidence) : Prefix From 14112 1 9 :=
  join_prefix (t:=14016) (k:=96) (full145 h)
    (local_prefix (off:=513681) (span:=3498) (ps:=row146) (a:=2) (b:=4) (at145 h) (h 146 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at147 (h : Evidence) : At 520339 14208 :=
  at_next (span:=3160) (n:=96) (at146 h) (h 147 (by decide)) (by decide +kernel)
theorem full147 (h : Evidence) : Prefix From 14208 1 10 :=
  join_prefix (t:=14112) (k:=96) (full146 h)
    (local_prefix (off:=517179) (span:=3160) (ps:=row147) (a:=0) (b:=1) (at146 h) (h 147 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at148 (h : Evidence) : At 524103 14304 :=
  at_next (span:=3764) (n:=96) (at147 h) (h 148 (by decide)) (by decide +kernel)
theorem full148 (h : Evidence) : Prefix From 14304 2 5 :=
  join_prefix (t:=14208) (k:=96) (full147 h)
    (local_prefix (off:=520339) (span:=3764) (ps:=row148) (a:=1) (b:=6) (at147 h) (h 148 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at149 (h : Evidence) : At 528073 14400 :=
  at_next (span:=3970) (n:=96) (at148 h) (h 149 (by decide)) (by decide +kernel)
theorem full149 (h : Evidence) : Prefix From 14400 4 6 :=
  join_prefix (t:=14304) (k:=96) (full148 h)
    (local_prefix (off:=524103) (span:=3970) (ps:=row149) (a:=2) (b:=1) (at148 h) (h 149 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at150 (h : Evidence) : At 531417 14496 :=
  at_next (span:=3344) (n:=96) (at149 h) (h 150 (by decide)) (by decide +kernel)
theorem full150 (h : Evidence) : Prefix From 14496 9 8 :=
  join_prefix (t:=14400) (k:=96) (full149 h)
    (local_prefix (off:=528073) (span:=3344) (ps:=row150) (a:=5) (b:=2) (at149 h) (h 150 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at151 (h : Evidence) : At 534741 14592 :=
  at_next (span:=3324) (n:=96) (at150 h) (h 151 (by decide)) (by decide +kernel)
theorem wit14522 (h : Evidence) : Prefix From 14522 1 8 :=
  join_prefix (t:=14496) (k:=26) (full150 h)
    (local_prefix (off:=531417) (span:=3324) (ps:=row151) (a:=3) (b:=0) (at150 h) (h 151 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full151 (h : Evidence) : Prefix From 14592 7 10 :=
  join_prefix (t:=14496) (k:=96) (full150 h)
    (local_prefix (off:=531417) (span:=3324) (ps:=row151) (a:=9) (b:=2) (at150 h) (h 151 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at152 (h : Evidence) : At 538629 14688 :=
  at_next (span:=3888) (n:=96) (at151 h) (h 152 (by decide)) (by decide +kernel)
theorem full152 (h : Evidence) : Prefix From 14688 5 6 :=
  join_prefix (t:=14592) (k:=96) (full151 h)
    (local_prefix (off:=534741) (span:=3888) (ps:=row152) (a:=9) (b:=7) (at151 h) (h 152 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at153 (h : Evidence) : At 542179 14784 :=
  at_next (span:=3550) (n:=96) (at152 h) (h 153 (by decide)) (by decide +kernel)
theorem full153 (h : Evidence) : Prefix From 14784 5 1 :=
  join_prefix (t:=14688) (k:=96) (full152 h)
    (local_prefix (off:=538629) (span:=3550) (ps:=row153) (a:=0) (b:=6) (at152 h) (h 153 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at154 (h : Evidence) : At 545899 14880 :=
  at_next (span:=3720) (n:=96) (at153 h) (h 154 (by decide)) (by decide +kernel)
theorem full154 (h : Evidence) : Prefix From 14880 4 3 :=
  join_prefix (t:=14784) (k:=96) (full153 h)
    (local_prefix (off:=542179) (span:=3720) (ps:=row154) (a:=10) (b:=2) (at153 h) (h 154 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at155 (h : Evidence) : At 549607 14976 :=
  at_next (span:=3708) (n:=96) (at154 h) (h 155 (by decide)) (by decide +kernel)
theorem full155 (h : Evidence) : Prefix From 14976 8 4 :=
  join_prefix (t:=14880) (k:=96) (full154 h)
    (local_prefix (off:=545899) (span:=3708) (ps:=row155) (a:=4) (b:=1) (at154 h) (h 155 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at156 (h : Evidence) : At 552871 15072 :=
  at_next (span:=3264) (n:=96) (at155 h) (h 156 (by decide)) (by decide +kernel)
theorem full156 (h : Evidence) : Prefix From 15072 1 3 :=
  join_prefix (t:=14976) (k:=96) (full155 h)
    (local_prefix (off:=549607) (span:=3264) (ps:=row156) (a:=4) (b:=10) (at155 h) (h 156 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at157 (h : Evidence) : At 556623 15168 :=
  at_next (span:=3752) (n:=96) (at156 h) (h 157 (by decide)) (by decide +kernel)
theorem full157 (h : Evidence) : Prefix From 15168 3 2 :=
  join_prefix (t:=15072) (k:=96) (full156 h)
    (local_prefix (off:=552871) (span:=3752) (ps:=row157) (a:=2) (b:=10) (at156 h) (h 157 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at158 (h : Evidence) : At 559971 15264 :=
  at_next (span:=3348) (n:=96) (at157 h) (h 158 (by decide)) (by decide +kernel)
theorem full158 (h : Evidence) : Prefix From 15264 9 10 :=
  join_prefix (t:=15168) (k:=96) (full157 h)
    (local_prefix (off:=556623) (span:=3348) (ps:=row158) (a:=6) (b:=8) (at157 h) (h 158 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at159 (h : Evidence) : At 563007 15360 :=
  at_next (span:=3036) (n:=96) (at158 h) (h 159 (by decide)) (by decide +kernel)
theorem full159 (h : Evidence) : Prefix From 15360 6 3 :=
  join_prefix (t:=15264) (k:=96) (full158 h)
    (local_prefix (off:=559971) (span:=3036) (ps:=row159) (a:=8) (b:=4) (at158 h) (h 159 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at160 (h : Evidence) : At 566833 15456 :=
  at_next (span:=3826) (n:=96) (at159 h) (h 160 (by decide)) (by decide +kernel)
theorem full160 (h : Evidence) : Prefix From 15456 2 6 :=
  join_prefix (t:=15360) (k:=96) (full159 h)
    (local_prefix (off:=563007) (span:=3826) (ps:=row160) (a:=7) (b:=3) (at159 h) (h 160 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at161 (h : Evidence) : At 570469 15552 :=
  at_next (span:=3636) (n:=96) (at160 h) (h 161 (by decide)) (by decide +kernel)
theorem full161 (h : Evidence) : Prefix From 15552 7 6 :=
  join_prefix (t:=15456) (k:=96) (full160 h)
    (local_prefix (off:=566833) (span:=3636) (ps:=row161) (a:=5) (b:=0) (at160 h) (h 161 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at162 (h : Evidence) : At 574011 15648 :=
  at_next (span:=3542) (n:=96) (at161 h) (h 162 (by decide)) (by decide +kernel)
theorem full162 (h : Evidence) : Prefix From 15648 1 5 :=
  join_prefix (t:=15552) (k:=96) (full161 h)
    (local_prefix (off:=570469) (span:=3542) (ps:=row162) (a:=5) (b:=10) (at161 h) (h 162 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at163 (h : Evidence) : At 577887 15744 :=
  at_next (span:=3876) (n:=96) (at162 h) (h 163 (by decide)) (by decide +kernel)
theorem full163 (h : Evidence) : Prefix From 15744 3 2 :=
  join_prefix (t:=15648) (k:=96) (full162 h)
    (local_prefix (off:=574011) (span:=3876) (ps:=row163) (a:=2) (b:=8) (at162 h) (h 163 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at164 (h : Evidence) : At 582003 15840 :=
  at_next (span:=4116) (n:=96) (at163 h) (h 164 (by decide)) (by decide +kernel)
theorem full164 (h : Evidence) : Prefix From 15840 5 3 :=
  join_prefix (t:=15744) (k:=96) (full163 h)
    (local_prefix (off:=577887) (span:=4116) (ps:=row164) (a:=2) (b:=1) (at163 h) (h 164 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at165 (h : Evidence) : At 585297 15936 :=
  at_next (span:=3294) (n:=96) (at164 h) (h 165 (by decide)) (by decide +kernel)
theorem full165 (h : Evidence) : Prefix From 15936 2 0 :=
  join_prefix (t:=15840) (k:=96) (full164 h)
    (local_prefix (off:=582003) (span:=3294) (ps:=row165) (a:=8) (b:=8) (at164 h) (h 165 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at166 (h : Evidence) : At 588849 16032 :=
  at_next (span:=3552) (n:=96) (at165 h) (h 166 (by decide)) (by decide +kernel)
theorem full166 (h : Evidence) : Prefix From 16032 9 8 :=
  join_prefix (t:=15936) (k:=96) (full165 h)
    (local_prefix (off:=585297) (span:=3552) (ps:=row166) (a:=7) (b:=8) (at165 h) (h 166 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at167 (h : Evidence) : At 592507 16128 :=
  at_next (span:=3658) (n:=96) (at166 h) (h 167 (by decide)) (by decide +kernel)
theorem full167 (h : Evidence) : Prefix From 16128 2 3 :=
  join_prefix (t:=16032) (k:=96) (full166 h)
    (local_prefix (off:=588849) (span:=3658) (ps:=row167) (a:=4) (b:=6) (at166 h) (h 167 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at168 (h : Evidence) : At 596479 16224 :=
  at_next (span:=3972) (n:=96) (at167 h) (h 168 (by decide)) (by decide +kernel)
theorem full168 (h : Evidence) : Prefix From 16224 2 3 :=
  join_prefix (t:=16128) (k:=96) (full167 h)
    (local_prefix (off:=592507) (span:=3972) (ps:=row168) (a:=0) (b:=0) (at167 h) (h 168 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at169 (h : Evidence) : At 599619 16320 :=
  at_next (span:=3140) (n:=96) (at168 h) (h 169 (by decide)) (by decide +kernel)
theorem full169 (h : Evidence) : Prefix From 16320 5 10 :=
  join_prefix (t:=16224) (k:=96) (full168 h)
    (local_prefix (off:=596479) (span:=3140) (ps:=row169) (a:=3) (b:=7) (at168 h) (h 169 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at170 (h : Evidence) : At 603559 16416 :=
  at_next (span:=3940) (n:=96) (at169 h) (h 170 (by decide)) (by decide +kernel)
theorem full170 (h : Evidence) : Prefix From 16416 1 9 :=
  join_prefix (t:=16320) (k:=96) (full169 h)
    (local_prefix (off:=599619) (span:=3940) (ps:=row170) (a:=7) (b:=10) (at169 h) (h 170 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at171 (h : Evidence) : At 607131 16512 :=
  at_next (span:=3572) (n:=96) (at170 h) (h 171 (by decide)) (by decide +kernel)
theorem full171 (h : Evidence) : Prefix From 16512 7 6 :=
  join_prefix (t:=16416) (k:=96) (full170 h)
    (local_prefix (off:=603559) (span:=3572) (ps:=row171) (a:=6) (b:=8) (at170 h) (h 171 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at172 (h : Evidence) : At 610723 16608 :=
  at_next (span:=3592) (n:=96) (at171 h) (h 172 (by decide)) (by decide +kernel)
theorem full172 (h : Evidence) : Prefix From 16608 9 1 :=
  join_prefix (t:=16512) (k:=96) (full171 h)
    (local_prefix (off:=607131) (span:=3592) (ps:=row172) (a:=2) (b:=6) (at171 h) (h 172 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at173 (h : Evidence) : At 613731 16704 :=
  at_next (span:=3008) (n:=96) (at172 h) (h 173 (by decide)) (by decide +kernel)
theorem full173 (h : Evidence) : Prefix From 16704 9 5 :=
  join_prefix (t:=16608) (k:=96) (full172 h)
    (local_prefix (off:=610723) (span:=3008) (ps:=row173) (a:=0) (b:=4) (at172 h) (h 173 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at174 (h : Evidence) : At 617161 16800 :=
  at_next (span:=3430) (n:=96) (at173 h) (h 174 (by decide)) (by decide +kernel)
theorem full174 (h : Evidence) : Prefix From 16800 0 10 :=
  join_prefix (t:=16704) (k:=96) (full173 h)
    (local_prefix (off:=613731) (span:=3430) (ps:=row174) (a:=2) (b:=5) (at173 h) (h 174 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at175 (h : Evidence) : At 621219 16896 :=
  at_next (span:=4058) (n:=96) (at174 h) (h 175 (by decide)) (by decide +kernel)
theorem full175 (h : Evidence) : Prefix From 16896 8 3 :=
  join_prefix (t:=16800) (k:=96) (full174 h)
    (local_prefix (off:=617161) (span:=4058) (ps:=row175) (a:=8) (b:=4) (at174 h) (h 175 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at176 (h : Evidence) : At 624519 16992 :=
  at_next (span:=3300) (n:=96) (at175 h) (h 176 (by decide)) (by decide +kernel)
theorem full176 (h : Evidence) : Prefix From 16992 2 0 :=
  join_prefix (t:=16896) (k:=96) (full175 h)
    (local_prefix (off:=621219) (span:=3300) (ps:=row176) (a:=5) (b:=8) (at175 h) (h 176 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at177 (h : Evidence) : At 628357 17088 :=
  at_next (span:=3838) (n:=96) (at176 h) (h 177 (by decide)) (by decide +kernel)
theorem wit17008 (h : Evidence) : Prefix From 17008 8 4 :=
  join_prefix (t:=16992) (k:=16) (full176 h)
    (local_prefix (off:=624519) (span:=3838) (ps:=row177) (a:=6) (b:=4) (at176 h) (h 177 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full177 (h : Evidence) : Prefix From 17088 9 5 :=
  join_prefix (t:=16992) (k:=96) (full176 h)
    (local_prefix (off:=624519) (span:=3838) (ps:=row177) (a:=7) (b:=5) (at176 h) (h 177 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at178 (h : Evidence) : At 631789 17184 :=
  at_next (span:=3432) (n:=96) (at177 h) (h 178 (by decide)) (by decide +kernel)
theorem full178 (h : Evidence) : Prefix From 17184 7 8 :=
  join_prefix (t:=17088) (k:=96) (full177 h)
    (local_prefix (off:=628357) (span:=3432) (ps:=row178) (a:=9) (b:=3) (at177 h) (h 178 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at179 (h : Evidence) : At 635473 17280 :=
  at_next (span:=3684) (n:=96) (at178 h) (h 179 (by decide)) (by decide +kernel)
theorem full179 (h : Evidence) : Prefix From 17280 4 5 :=
  join_prefix (t:=17184) (k:=96) (full178 h)
    (local_prefix (off:=631789) (span:=3684) (ps:=row179) (a:=8) (b:=8) (at178 h) (h 179 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at180 (h : Evidence) : At 638611 17376 :=
  at_next (span:=3138) (n:=96) (at179 h) (h 180 (by decide)) (by decide +kernel)
theorem full180 (h : Evidence) : Prefix From 17376 6 10 :=
  join_prefix (t:=17280) (k:=96) (full179 h)
    (local_prefix (off:=635473) (span:=3138) (ps:=row180) (a:=2) (b:=5) (at179 h) (h 180 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at181 (h : Evidence) : At 642061 17472 :=
  at_next (span:=3450) (n:=96) (at180 h) (h 181 (by decide)) (by decide +kernel)
theorem full181 (h : Evidence) : Prefix From 17472 1 7 :=
  join_prefix (t:=17376) (k:=96) (full180 h)
    (local_prefix (off:=638611) (span:=3450) (ps:=row181) (a:=6) (b:=8) (at180 h) (h 181 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at182 (h : Evidence) : At 645481 17568 :=
  at_next (span:=3420) (n:=96) (at181 h) (h 182 (by decide)) (by decide +kernel)
theorem full182 (h : Evidence) : Prefix From 17568 0 7 :=
  join_prefix (t:=17472) (k:=96) (full181 h)
    (local_prefix (off:=642061) (span:=3420) (ps:=row182) (a:=10) (b:=0) (at181 h) (h 182 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at183 (h : Evidence) : At 648837 17664 :=
  at_next (span:=3356) (n:=96) (at182 h) (h 183 (by decide)) (by decide +kernel)
theorem full183 (h : Evidence) : Prefix From 17664 9 8 :=
  join_prefix (t:=17568) (k:=96) (full182 h)
    (local_prefix (off:=645481) (span:=3356) (ps:=row183) (a:=9) (b:=1) (at182 h) (h 183 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at184 (h : Evidence) : At 652309 17760 :=
  at_next (span:=3472) (n:=96) (at183 h) (h 184 (by decide)) (by decide +kernel)
theorem full184 (h : Evidence) : Prefix From 17760 0 9 :=
  join_prefix (t:=17664) (k:=96) (full183 h)
    (local_prefix (off:=648837) (span:=3472) (ps:=row184) (a:=2) (b:=1) (at183 h) (h 184 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at185 (h : Evidence) : At 655683 17856 :=
  at_next (span:=3374) (n:=96) (at184 h) (h 185 (by decide)) (by decide +kernel)
theorem full185 (h : Evidence) : Prefix From 17856 10 2 :=
  join_prefix (t:=17760) (k:=96) (full184 h)
    (local_prefix (off:=652309) (span:=3374) (ps:=row185) (a:=10) (b:=4) (at184 h) (h 185 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at186 (h : Evidence) : At 659289 17952 :=
  at_next (span:=3606) (n:=96) (at185 h) (h 186 (by decide)) (by decide +kernel)
theorem full186 (h : Evidence) : Prefix From 17952 7 1 :=
  join_prefix (t:=17856) (k:=96) (full185 h)
    (local_prefix (off:=655683) (span:=3606) (ps:=row186) (a:=8) (b:=10) (at185 h) (h 186 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at187 (h : Evidence) : At 662667 18048 :=
  at_next (span:=3378) (n:=96) (at186 h) (h 187 (by decide)) (by decide +kernel)
theorem full187 (h : Evidence) : Prefix From 18048 3 4 :=
  join_prefix (t:=17952) (k:=96) (full186 h)
    (local_prefix (off:=659289) (span:=3378) (ps:=row187) (a:=7) (b:=3) (at186 h) (h 187 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at188 (h : Evidence) : At 666171 18144 :=
  at_next (span:=3504) (n:=96) (at187 h) (h 188 (by decide)) (by decide +kernel)
theorem wit18130 (h : Evidence) : Prefix From 18130 4 10 :=
  join_prefix (t:=18048) (k:=82) (full187 h)
    (local_prefix (off:=662667) (span:=3504) (ps:=row188) (a:=1) (b:=6) (at187 h) (h 188 (by decide)) (by decide +kernel) (by decide +kernel))
theorem full188 (h : Evidence) : Prefix From 18144 4 9 :=
  join_prefix (t:=18048) (k:=96) (full187 h)
    (local_prefix (off:=662667) (span:=3504) (ps:=row188) (a:=1) (b:=5) (at187 h) (h 188 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at189 (h : Evidence) : At 669967 18240 :=
  at_next (span:=3796) (n:=96) (at188 h) (h 189 (by decide)) (by decide +kernel)
theorem full189 (h : Evidence) : Prefix From 18240 5 5 :=
  join_prefix (t:=18144) (k:=96) (full188 h)
    (local_prefix (off:=666171) (span:=3796) (ps:=row189) (a:=1) (b:=7) (at188 h) (h 189 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at190 (h : Evidence) : At 673003 18336 :=
  at_next (span:=3036) (n:=96) (at189 h) (h 190 (by decide)) (by decide +kernel)
theorem full190 (h : Evidence) : Prefix From 18336 1 3 :=
  join_prefix (t:=18240) (k:=96) (full189 h)
    (local_prefix (off:=669967) (span:=3036) (ps:=row190) (a:=7) (b:=9) (at189 h) (h 190 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at191 (h : Evidence) : At 676579 18432 :=
  at_next (span:=3576) (n:=96) (at190 h) (h 191 (by decide)) (by decide +kernel)
theorem full191 (h : Evidence) : Prefix From 18432 2 5 :=
  join_prefix (t:=18336) (k:=96) (full190 h)
    (local_prefix (off:=673003) (span:=3576) (ps:=row191) (a:=1) (b:=2) (at190 h) (h 191 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at192 (h : Evidence) : At 680499 18528 :=
  at_next (span:=3920) (n:=96) (at191 h) (h 192 (by decide)) (by decide +kernel)
theorem full192 (h : Evidence) : Prefix From 18528 0 1 :=
  join_prefix (t:=18432) (k:=96) (full191 h)
    (local_prefix (off:=676579) (span:=3920) (ps:=row192) (a:=9) (b:=7) (at191 h) (h 192 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at193 (h : Evidence) : At 683983 18624 :=
  at_next (span:=3484) (n:=96) (at192 h) (h 193 (by decide)) (by decide +kernel)
theorem full193 (h : Evidence) : Prefix From 18624 5 4 :=
  join_prefix (t:=18528) (k:=96) (full192 h)
    (local_prefix (off:=680499) (span:=3484) (ps:=row193) (a:=5) (b:=3) (at192 h) (h 193 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at194 (h : Evidence) : At 687133 18720 :=
  at_next (span:=3150) (n:=96) (at193 h) (h 194 (by decide)) (by decide +kernel)
theorem full194 (h : Evidence) : Prefix From 18720 3 4 :=
  join_prefix (t:=18624) (k:=96) (full193 h)
    (local_prefix (off:=683983) (span:=3150) (ps:=row194) (a:=9) (b:=0) (at193 h) (h 194 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at195 (h : Evidence) : At 690759 18816 :=
  at_next (span:=3626) (n:=96) (at194 h) (h 195 (by decide)) (by decide +kernel)
theorem full195 (h : Evidence) : Prefix From 18816 7 9 :=
  join_prefix (t:=18720) (k:=96) (full194 h)
    (local_prefix (off:=687133) (span:=3626) (ps:=row195) (a:=4) (b:=5) (at194 h) (h 195 (by decide)) (by decide +kernel) (by decide +kernel))
theorem at196 (h : Evidence) : At 692419 18856 :=
  at_next (span:=1660) (n:=40) (at195 h) (h 196 (by decide)) (by decide +kernel)
theorem full196 (h : Evidence) : Prefix From 18856 10 7 :=
  join_prefix (t:=18816) (k:=40) (full195 h)
    (local_prefix (off:=690759) (span:=1660) (ps:=row196) (a:=3) (b:=9) (at195 h) (h 196 (by decide)) (by decide +kernel) (by decide +kernel))
def Eligible (t : ℕ) := Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t ≤ 18856
theorem all_pairs (h : Evidence) (x y : R) : ∃ t, Eligible t ∧ Prefix From t x y := by
  change Fin 11 at x y
  rcases x with ⟨x,hx⟩
  rcases y with ⟨y,hy⟩
  interval_cases x
  · interval_cases y
    · exact ⟨5854,by unfold Eligible; decide +kernel,wit5854 h⟩
    · exact ⟨2510,by unfold Eligible; decide +kernel,wit2510 h⟩
    · exact ⟨1234,by unfold Eligible; decide +kernel,wit1234 h⟩
    · exact ⟨3962,by unfold Eligible; decide +kernel,wit3962 h⟩
    · exact ⟨2356,by unfold Eligible; decide +kernel,wit2356 h⟩
    · exact ⟨5656,by unfold Eligible; decide +kernel,wit5656 h⟩
    · exact ⟨7636,by unfold Eligible; decide +kernel,wit7636 h⟩
    · exact ⟨2246,by unfold Eligible; decide +kernel,wit2246 h⟩
    · exact ⟨2,by unfold Eligible; decide +kernel,wit2 h⟩
    · exact ⟨9418,by unfold Eligible; decide +kernel,wit9418 h⟩
    · exact ⟨8164,by unfold Eligible; decide +kernel,wit8164 h⟩
  · interval_cases y
    · exact ⟨442,by unfold Eligible; decide +kernel,wit442 h⟩
    · exact ⟨13136,by unfold Eligible; decide +kernel,wit13136 h⟩
    · exact ⟨5062,by unfold Eligible; decide +kernel,wit5062 h⟩
    · exact ⟨7174,by unfold Eligible; decide +kernel,wit7174 h⟩
    · exact ⟨1894,by unfold Eligible; decide +kernel,wit1894 h⟩
    · exact ⟨2048,by unfold Eligible; decide +kernel,wit2048 h⟩
    · exact ⟨1586,by unfold Eligible; decide +kernel,wit1586 h⟩
    · exact ⟨46,by unfold Eligible; decide +kernel,wit46 h⟩
    · exact ⟨14522,by unfold Eligible; decide +kernel,wit14522 h⟩
    · exact ⟨6074,by unfold Eligible; decide +kernel,wit6074 h⟩
    · exact ⟨574,by unfold Eligible; decide +kernel,wit574 h⟩
  · interval_cases y
    · exact ⟨640,by unfold Eligible; decide +kernel,wit640 h⟩
    · exact ⟨3610,by unfold Eligible; decide +kernel,wit3610 h⟩
    · exact ⟨7196,by unfold Eligible; decide +kernel,wit7196 h⟩
    · exact ⟨1366,by unfold Eligible; decide +kernel,wit1366 h⟩
    · exact ⟨6866,by unfold Eligible; decide +kernel,wit6866 h⟩
    · exact ⟨3148,by unfold Eligible; decide +kernel,wit3148 h⟩
    · exact ⟨2818,by unfold Eligible; decide +kernel,wit2818 h⟩
    · exact ⟨970,by unfold Eligible; decide +kernel,wit970 h⟩
    · exact ⟨4600,by unfold Eligible; decide +kernel,wit4600 h⟩
    · exact ⟨7262,by unfold Eligible; decide +kernel,wit7262 h⟩
    · exact ⟨1916,by unfold Eligible; decide +kernel,wit1916 h⟩
  · interval_cases y
    · exact ⟨2906,by unfold Eligible; decide +kernel,wit2906 h⟩
    · exact ⟨4622,by unfold Eligible; decide +kernel,wit4622 h⟩
    · exact ⟨5260,by unfold Eligible; decide +kernel,wit5260 h⟩
    · exact ⟨200,by unfold Eligible; decide +kernel,wit200 h⟩
    · exact ⟨1960,by unfold Eligible; decide +kernel,wit1960 h⟩
    · exact ⟨3104,by unfold Eligible; decide +kernel,wit3104 h⟩
    · exact ⟨1498,by unfold Eligible; decide +kernel,wit1498 h⟩
    · exact ⟨4666,by unfold Eligible; decide +kernel,wit4666 h⟩
    · exact ⟨1190,by unfold Eligible; decide +kernel,wit1190 h⟩
    · exact ⟨1300,by unfold Eligible; decide +kernel,wit1300 h⟩
    · exact ⟨4798,by unfold Eligible; decide +kernel,wit4798 h⟩
  · interval_cases y
    · exact ⟨178,by unfold Eligible; decide +kernel,wit178 h⟩
    · exact ⟨7042,by unfold Eligible; decide +kernel,wit7042 h⟩
    · exact ⟨5524,by unfold Eligible; decide +kernel,wit5524 h⟩
    · exact ⟨1850,by unfold Eligible; decide +kernel,wit1850 h⟩
    · exact ⟨2180,by unfold Eligible; decide +kernel,wit2180 h⟩
    · exact ⟨860,by unfold Eligible; decide +kernel,wit860 h⟩
    · exact ⟨2422,by unfold Eligible; decide +kernel,wit2422 h⟩
    · exact ⟨3214,by unfold Eligible; decide +kernel,wit3214 h⟩
    · exact ⟨8846,by unfold Eligible; decide +kernel,wit8846 h⟩
    · exact ⟨904,by unfold Eligible; decide +kernel,wit904 h⟩
    · exact ⟨18130,by unfold Eligible; decide +kernel,wit18130 h⟩
  · interval_cases y
    · exact ⟨3280,by unfold Eligible; decide +kernel,wit3280 h⟩
    · exact ⟨2642,by unfold Eligible; decide +kernel,wit2642 h⟩
    · exact ⟨12410,by unfold Eligible; decide +kernel,wit12410 h⟩
    · exact ⟨3412,by unfold Eligible; decide +kernel,wit3412 h⟩
    · exact ⟨4358,by unfold Eligible; decide +kernel,wit4358 h⟩
    · exact ⟨3808,by unfold Eligible; decide +kernel,wit3808 h⟩
    · exact ⟨4490,by unfold Eligible; decide +kernel,wit4490 h⟩
    · exact ⟨3764,by unfold Eligible; decide +kernel,wit3764 h⟩
    · exact ⟨1652,by unfold Eligible; decide +kernel,wit1652 h⟩
    · exact ⟨13180,by unfold Eligible; decide +kernel,wit13180 h⟩
    · exact ⟨464,by unfold Eligible; decide +kernel,wit464 h⟩
  · interval_cases y
    · exact ⟨2774,by unfold Eligible; decide +kernel,wit2774 h⟩
    · exact ⟨376,by unfold Eligible; decide +kernel,wit376 h⟩
    · exact ⟨68,by unfold Eligible; decide +kernel,wit68 h⟩
    · exact ⟨11222,by unfold Eligible; decide +kernel,wit11222 h⟩
    · exact ⟨3676,by unfold Eligible; decide +kernel,wit3676 h⟩
    · exact ⟨1564,by unfold Eligible; decide +kernel,wit1564 h⟩
    · exact ⟨10430,by unfold Eligible; decide +kernel,wit10430 h⟩
    · exact ⟨2686,by unfold Eligible; decide +kernel,wit2686 h⟩
    · exact ⟨926,by unfold Eligible; decide +kernel,wit926 h⟩
    · exact ⟨1718,by unfold Eligible; decide +kernel,wit1718 h⟩
    · exact ⟨3170,by unfold Eligible; decide +kernel,wit3170 h⟩
  · interval_cases y
    · exact ⟨7790,by unfold Eligible; decide +kernel,wit7790 h⟩
    · exact ⟨6382,by unfold Eligible; decide +kernel,wit6382 h⟩
    · exact ⟨794,by unfold Eligible; decide +kernel,wit794 h⟩
    · exact ⟨2312,by unfold Eligible; decide +kernel,wit2312 h⟩
    · exact ⟨134,by unfold Eligible; decide +kernel,wit134 h⟩
    · exact ⟨5392,by unfold Eligible; decide +kernel,wit5392 h⟩
    · exact ⟨8252,by unfold Eligible; decide +kernel,wit8252 h⟩
    · exact ⟨310,by unfold Eligible; decide +kernel,wit310 h⟩
    · exact ⟨596,by unfold Eligible; decide +kernel,wit596 h⟩
    · exact ⟨2576,by unfold Eligible; decide +kernel,wit2576 h⟩
    · exact ⟨1168,by unfold Eligible; decide +kernel,wit1168 h⟩
  · interval_cases y
    · exact ⟨508,by unfold Eligible; decide +kernel,wit508 h⟩
    · exact ⟨4952,by unfold Eligible; decide +kernel,wit4952 h⟩
    · exact ⟨266,by unfold Eligible; decide +kernel,wit266 h⟩
    · exact ⟨398,by unfold Eligible; decide +kernel,wit398 h⟩
    · exact ⟨17008,by unfold Eligible; decide +kernel,wit17008 h⟩
    · exact ⟨2158,by unfold Eligible; decide +kernel,wit2158 h⟩
    · exact ⟨1762,by unfold Eligible; decide +kernel,wit1762 h⟩
    · exact ⟨244,by unfold Eligible; decide +kernel,wit244 h⟩
    · exact ⟨4292,by unfold Eligible; decide +kernel,wit4292 h⟩
    · exact ⟨772,by unfold Eligible; decide +kernel,wit772 h⟩
    · exact ⟨1432,by unfold Eligible; decide +kernel,wit1432 h⟩
  · interval_cases y
    · exact ⟨1388,by unfold Eligible; decide +kernel,wit1388 h⟩
    · exact ⟨838,by unfold Eligible; decide +kernel,wit838 h⟩
    · exact ⟨4556,by unfold Eligible; decide +kernel,wit4556 h⟩
    · exact ⟨1036,by unfold Eligible; decide +kernel,wit1036 h⟩
    · exact ⟨13730,by unfold Eligible; decide +kernel,wit13730 h⟩
    · exact ⟨3016,by unfold Eligible; decide +kernel,wit3016 h⟩
    · exact ⟨3434,by unfold Eligible; decide +kernel,wit3434 h⟩
    · exact ⟨11068,by unfold Eligible; decide +kernel,wit11068 h⟩
    · exact ⟨332,by unfold Eligible; decide +kernel,wit332 h⟩
    · exact ⟨1696,by unfold Eligible; decide +kernel,wit1696 h⟩
    · exact ⟨5876,by unfold Eligible; decide +kernel,wit5876 h⟩
  · interval_cases y
    · exact ⟨1454,by unfold Eligible; decide +kernel,wit1454 h⟩
    · exact ⟨2378,by unfold Eligible; decide +kernel,wit2378 h⟩
    · exact ⟨3698,by unfold Eligible; decide +kernel,wit3698 h⟩
    · exact ⟨3874,by unfold Eligible; decide +kernel,wit3874 h⟩
    · exact ⟨112,by unfold Eligible; decide +kernel,wit112 h⟩
    · exact ⟨7900,by unfold Eligible; decide +kernel,wit7900 h⟩
    · exact ⟨2620,by unfold Eligible; decide +kernel,wit2620 h⟩
    · exact ⟨18856,by unfold Eligible; decide +kernel,full196 h⟩
    · exact ⟨2224,by unfold Eligible; decide +kernel,wit2224 h⟩
    · exact ⟨706,by unfold Eligible; decide +kernel,wit706 h⟩
    · exact ⟨13642,by unfold Eligible; decide +kernel,wit13642 h⟩
end FiroozCert.Full
