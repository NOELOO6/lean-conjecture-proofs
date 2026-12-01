import Num3
open Finset
namespace ProgressionEstimate
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
private theorem row_1_0 : ∀ j : Fin 64, raw (0+j.val) 1 := by decide +kernel
private theorem row_1_64 : ∀ j : Fin 64, raw (64+j.val) 1 := by decide +kernel
private theorem row_1_128 : ∀ j : Fin 64, raw (128+j.val) 1 := by decide +kernel
private theorem row_1_192 : ∀ j : Fin 64, raw (192+j.val) 1 := by decide +kernel
private theorem row_1_256 : ∀ j : Fin 64, raw (256+j.val) 1 := by decide +kernel
private theorem row_1_320 : ∀ j : Fin 64, raw (320+j.val) 1 := by decide +kernel
private theorem row_1_384 : ∀ j : Fin 64, raw (384+j.val) 1 := by decide +kernel
private theorem row_1_448 : ∀ j : Fin 64, raw (448+j.val) 1 := by decide +kernel
private theorem row_1_512 : ∀ j : Fin 64, raw (512+j.val) 1 := by decide +kernel
private theorem row_1_576 : ∀ j : Fin 64, raw (576+j.val) 1 := by decide +kernel
private theorem row_1_640 : ∀ j : Fin 64, raw (640+j.val) 1 := by decide +kernel
private theorem row_1_704 : ∀ j : Fin 64, raw (704+j.val) 1 := by decide +kernel
private theorem row_1_768 : ∀ j : Fin 64, raw (768+j.val) 1 := by decide +kernel
private theorem row_1_832 : ∀ j : Fin 64, raw (832+j.val) 1 := by decide +kernel
private theorem row_1_896 : ∀ j : Fin 64, raw (896+j.val) 1 := by decide +kernel
private theorem row_1_960 : ∀ j : Fin 64, raw (960+j.val) 1 := by decide +kernel
private theorem row_1_1024 : ∀ j : Fin 64, raw (1024+j.val) 1 := by decide +kernel
private theorem row_1_1088 : ∀ j : Fin 64, raw (1088+j.val) 1 := by decide +kernel
private theorem row_1_1152 : ∀ j : Fin 64, raw (1152+j.val) 1 := by decide +kernel
private theorem row_1_1216 : ∀ j : Fin 64, raw (1216+j.val) 1 := by decide +kernel
private theorem row_1_1280 : ∀ j : Fin 64, raw (1280+j.val) 1 := by decide +kernel
private theorem row_1_1344 : ∀ j : Fin 64, raw (1344+j.val) 1 := by decide +kernel
private theorem row_1_1408 : ∀ j : Fin 64, raw (1408+j.val) 1 := by decide +kernel
private theorem row_1_1472 : ∀ j : Fin 64, raw (1472+j.val) 1 := by decide +kernel
private theorem row_1_1536 : ∀ j : Fin 64, raw (1536+j.val) 1 := by decide +kernel
private theorem row_1_1600 : ∀ j : Fin 64, raw (1600+j.val) 1 := by decide +kernel
private theorem row_1_1664 : ∀ j : Fin 64, raw (1664+j.val) 1 := by decide +kernel
private theorem row_1_1728 : ∀ j : Fin 64, raw (1728+j.val) 1 := by decide +kernel
private theorem row_1_1792 : ∀ j : Fin 64, raw (1792+j.val) 1 := by decide +kernel
private theorem row_1_1856 : ∀ j : Fin 64, raw (1856+j.val) 1 := by decide +kernel
private theorem row_1_1920 : ∀ j : Fin 64, raw (1920+j.val) 1 := by decide +kernel
private theorem row_1_1984 : ∀ j : Fin 64, raw (1984+j.val) 1 := by decide +kernel
private theorem row_1_2048 : ∀ j : Fin 64, raw (2048+j.val) 1 := by decide +kernel
private theorem row_1_2112 : ∀ j : Fin 64, raw (2112+j.val) 1 := by decide +kernel
private theorem row_1_2176 : ∀ j : Fin 64, raw (2176+j.val) 1 := by decide +kernel
private theorem row_1_2240 : ∀ j : Fin 64, raw (2240+j.val) 1 := by decide +kernel
private theorem row_1_2304 : ∀ j : Fin 64, raw (2304+j.val) 1 := by decide +kernel
private theorem row_1_2368 : ∀ j : Fin 64, raw (2368+j.val) 1 := by decide +kernel
private theorem row_1_2432 : ∀ j : Fin 64, raw (2432+j.val) 1 := by decide +kernel
private theorem row_1_2496 : ∀ j : Fin 64, raw (2496+j.val) 1 := by decide +kernel
private theorem row_1_2560 : ∀ j : Fin 64, raw (2560+j.val) 1 := by decide +kernel
private theorem row_1_2624 : ∀ j : Fin 64, raw (2624+j.val) 1 := by decide +kernel
private theorem row_1_2688 : ∀ j : Fin 64, raw (2688+j.val) 1 := by decide +kernel
private theorem row_1_2752 : ∀ j : Fin 64, raw (2752+j.val) 1 := by decide +kernel
private theorem row_1_2816 : ∀ j : Fin 64, raw (2816+j.val) 1 := by decide +kernel
private theorem row_1_2880 : ∀ j : Fin 64, raw (2880+j.val) 1 := by decide +kernel
private theorem row_1_2944 : ∀ j : Fin 64, raw (2944+j.val) 1 := by decide +kernel
private theorem row_1_3008 : ∀ j : Fin 64, raw (3008+j.val) 1 := by decide +kernel
private theorem row_1_3072 : ∀ j : Fin 64, raw (3072+j.val) 1 := by decide +kernel
private theorem row_1_3136 : ∀ j : Fin 64, raw (3136+j.val) 1 := by decide +kernel
private theorem row_1_3200 : ∀ j : Fin 64, raw (3200+j.val) 1 := by decide +kernel
private theorem row_1_3264 : ∀ j : Fin 64, raw (3264+j.val) 1 := by decide +kernel
private theorem row_1_3328 : ∀ j : Fin 64, raw (3328+j.val) 1 := by decide +kernel
private theorem row_1_3392 : ∀ j : Fin 64, raw (3392+j.val) 1 := by decide +kernel
private theorem row_1_3456 : ∀ j : Fin 64, raw (3456+j.val) 1 := by decide +kernel
private theorem row_1_3520 : ∀ j : Fin 64, raw (3520+j.val) 1 := by decide +kernel
private theorem row_1_3584 : ∀ j : Fin 64, raw (3584+j.val) 1 := by decide +kernel
private theorem row_1_3648 : ∀ j : Fin 64, raw (3648+j.val) 1 := by decide +kernel
private theorem row_1_3712 : ∀ j : Fin 64, raw (3712+j.val) 1 := by decide +kernel
private theorem row_1_3776 : ∀ j : Fin 64, raw (3776+j.val) 1 := by decide +kernel
private theorem row_1_3840 : ∀ j : Fin 64, raw (3840+j.val) 1 := by decide +kernel
private theorem row_1_3904 : ∀ j : Fin 64, raw (3904+j.val) 1 := by decide +kernel
private theorem row_1_3968 : ∀ j : Fin 64, raw (3968+j.val) 1 := by decide +kernel
private theorem row_1_4032 : ∀ j : Fin 64, raw (4032+j.val) 1 := by decide +kernel
private theorem row_1_4096 : ∀ j : Fin 64, raw (4096+j.val) 1 := by decide +kernel
private theorem row_1_4160 : ∀ j : Fin 64, raw (4160+j.val) 1 := by decide +kernel
private theorem row_1_4224 : ∀ j : Fin 64, raw (4224+j.val) 1 := by decide +kernel
private theorem row_1_4288 : ∀ j : Fin 64, raw (4288+j.val) 1 := by decide +kernel
private theorem row_1_4352 : ∀ j : Fin 64, raw (4352+j.val) 1 := by decide +kernel
private theorem row_1_4416 : ∀ j : Fin 64, raw (4416+j.val) 1 := by decide +kernel
private theorem row_1_4480 : ∀ j : Fin 64, raw (4480+j.val) 1 := by decide +kernel
private theorem row_1_4544 : ∀ j : Fin 64, raw (4544+j.val) 1 := by decide +kernel
private theorem row_1_4608 : ∀ j : Fin 64, raw (4608+j.val) 1 := by decide +kernel
private theorem row_1_4672 : ∀ j : Fin 64, raw (4672+j.val) 1 := by decide +kernel
private theorem row_1_4736 : ∀ j : Fin 64, raw (4736+j.val) 1 := by decide +kernel
private theorem row_1_4800 : ∀ j : Fin 64, raw (4800+j.val) 1 := by decide +kernel
private theorem row_1_4864 : ∀ j : Fin 64, raw (4864+j.val) 1 := by decide +kernel
private theorem row_1_4928 : ∀ j : Fin 64, raw (4928+j.val) 1 := by decide +kernel
private theorem row_1_4992 : ∀ j : Fin 9, raw (4992+j.val) 1 := by decide +kernel
private theorem bounded_1 {R : ℕ} (h : R<5001) : raw R 1 := by
  by_cases h0 : R < 64
  · have hh := row_1_0 ⟨R-0,by omega⟩
    simpa only [show 0+(R-0)=R by omega] using hh
  by_cases h64 : R < 128
  · have hh := row_1_64 ⟨R-64,by omega⟩
    simpa only [show 64+(R-64)=R by omega] using hh
  by_cases h128 : R < 192
  · have hh := row_1_128 ⟨R-128,by omega⟩
    simpa only [show 128+(R-128)=R by omega] using hh
  by_cases h192 : R < 256
  · have hh := row_1_192 ⟨R-192,by omega⟩
    simpa only [show 192+(R-192)=R by omega] using hh
  by_cases h256 : R < 320
  · have hh := row_1_256 ⟨R-256,by omega⟩
    simpa only [show 256+(R-256)=R by omega] using hh
  by_cases h320 : R < 384
  · have hh := row_1_320 ⟨R-320,by omega⟩
    simpa only [show 320+(R-320)=R by omega] using hh
  by_cases h384 : R < 448
  · have hh := row_1_384 ⟨R-384,by omega⟩
    simpa only [show 384+(R-384)=R by omega] using hh
  by_cases h448 : R < 512
  · have hh := row_1_448 ⟨R-448,by omega⟩
    simpa only [show 448+(R-448)=R by omega] using hh
  by_cases h512 : R < 576
  · have hh := row_1_512 ⟨R-512,by omega⟩
    simpa only [show 512+(R-512)=R by omega] using hh
  by_cases h576 : R < 640
  · have hh := row_1_576 ⟨R-576,by omega⟩
    simpa only [show 576+(R-576)=R by omega] using hh
  by_cases h640 : R < 704
  · have hh := row_1_640 ⟨R-640,by omega⟩
    simpa only [show 640+(R-640)=R by omega] using hh
  by_cases h704 : R < 768
  · have hh := row_1_704 ⟨R-704,by omega⟩
    simpa only [show 704+(R-704)=R by omega] using hh
  by_cases h768 : R < 832
  · have hh := row_1_768 ⟨R-768,by omega⟩
    simpa only [show 768+(R-768)=R by omega] using hh
  by_cases h832 : R < 896
  · have hh := row_1_832 ⟨R-832,by omega⟩
    simpa only [show 832+(R-832)=R by omega] using hh
  by_cases h896 : R < 960
  · have hh := row_1_896 ⟨R-896,by omega⟩
    simpa only [show 896+(R-896)=R by omega] using hh
  by_cases h960 : R < 1024
  · have hh := row_1_960 ⟨R-960,by omega⟩
    simpa only [show 960+(R-960)=R by omega] using hh
  by_cases h1024 : R < 1088
  · have hh := row_1_1024 ⟨R-1024,by omega⟩
    simpa only [show 1024+(R-1024)=R by omega] using hh
  by_cases h1088 : R < 1152
  · have hh := row_1_1088 ⟨R-1088,by omega⟩
    simpa only [show 1088+(R-1088)=R by omega] using hh
  by_cases h1152 : R < 1216
  · have hh := row_1_1152 ⟨R-1152,by omega⟩
    simpa only [show 1152+(R-1152)=R by omega] using hh
  by_cases h1216 : R < 1280
  · have hh := row_1_1216 ⟨R-1216,by omega⟩
    simpa only [show 1216+(R-1216)=R by omega] using hh
  by_cases h1280 : R < 1344
  · have hh := row_1_1280 ⟨R-1280,by omega⟩
    simpa only [show 1280+(R-1280)=R by omega] using hh
  by_cases h1344 : R < 1408
  · have hh := row_1_1344 ⟨R-1344,by omega⟩
    simpa only [show 1344+(R-1344)=R by omega] using hh
  by_cases h1408 : R < 1472
  · have hh := row_1_1408 ⟨R-1408,by omega⟩
    simpa only [show 1408+(R-1408)=R by omega] using hh
  by_cases h1472 : R < 1536
  · have hh := row_1_1472 ⟨R-1472,by omega⟩
    simpa only [show 1472+(R-1472)=R by omega] using hh
  by_cases h1536 : R < 1600
  · have hh := row_1_1536 ⟨R-1536,by omega⟩
    simpa only [show 1536+(R-1536)=R by omega] using hh
  by_cases h1600 : R < 1664
  · have hh := row_1_1600 ⟨R-1600,by omega⟩
    simpa only [show 1600+(R-1600)=R by omega] using hh
  by_cases h1664 : R < 1728
  · have hh := row_1_1664 ⟨R-1664,by omega⟩
    simpa only [show 1664+(R-1664)=R by omega] using hh
  by_cases h1728 : R < 1792
  · have hh := row_1_1728 ⟨R-1728,by omega⟩
    simpa only [show 1728+(R-1728)=R by omega] using hh
  by_cases h1792 : R < 1856
  · have hh := row_1_1792 ⟨R-1792,by omega⟩
    simpa only [show 1792+(R-1792)=R by omega] using hh
  by_cases h1856 : R < 1920
  · have hh := row_1_1856 ⟨R-1856,by omega⟩
    simpa only [show 1856+(R-1856)=R by omega] using hh
  by_cases h1920 : R < 1984
  · have hh := row_1_1920 ⟨R-1920,by omega⟩
    simpa only [show 1920+(R-1920)=R by omega] using hh
  by_cases h1984 : R < 2048
  · have hh := row_1_1984 ⟨R-1984,by omega⟩
    simpa only [show 1984+(R-1984)=R by omega] using hh
  by_cases h2048 : R < 2112
  · have hh := row_1_2048 ⟨R-2048,by omega⟩
    simpa only [show 2048+(R-2048)=R by omega] using hh
  by_cases h2112 : R < 2176
  · have hh := row_1_2112 ⟨R-2112,by omega⟩
    simpa only [show 2112+(R-2112)=R by omega] using hh
  by_cases h2176 : R < 2240
  · have hh := row_1_2176 ⟨R-2176,by omega⟩
    simpa only [show 2176+(R-2176)=R by omega] using hh
  by_cases h2240 : R < 2304
  · have hh := row_1_2240 ⟨R-2240,by omega⟩
    simpa only [show 2240+(R-2240)=R by omega] using hh
  by_cases h2304 : R < 2368
  · have hh := row_1_2304 ⟨R-2304,by omega⟩
    simpa only [show 2304+(R-2304)=R by omega] using hh
  by_cases h2368 : R < 2432
  · have hh := row_1_2368 ⟨R-2368,by omega⟩
    simpa only [show 2368+(R-2368)=R by omega] using hh
  by_cases h2432 : R < 2496
  · have hh := row_1_2432 ⟨R-2432,by omega⟩
    simpa only [show 2432+(R-2432)=R by omega] using hh
  by_cases h2496 : R < 2560
  · have hh := row_1_2496 ⟨R-2496,by omega⟩
    simpa only [show 2496+(R-2496)=R by omega] using hh
  by_cases h2560 : R < 2624
  · have hh := row_1_2560 ⟨R-2560,by omega⟩
    simpa only [show 2560+(R-2560)=R by omega] using hh
  by_cases h2624 : R < 2688
  · have hh := row_1_2624 ⟨R-2624,by omega⟩
    simpa only [show 2624+(R-2624)=R by omega] using hh
  by_cases h2688 : R < 2752
  · have hh := row_1_2688 ⟨R-2688,by omega⟩
    simpa only [show 2688+(R-2688)=R by omega] using hh
  by_cases h2752 : R < 2816
  · have hh := row_1_2752 ⟨R-2752,by omega⟩
    simpa only [show 2752+(R-2752)=R by omega] using hh
  by_cases h2816 : R < 2880
  · have hh := row_1_2816 ⟨R-2816,by omega⟩
    simpa only [show 2816+(R-2816)=R by omega] using hh
  by_cases h2880 : R < 2944
  · have hh := row_1_2880 ⟨R-2880,by omega⟩
    simpa only [show 2880+(R-2880)=R by omega] using hh
  by_cases h2944 : R < 3008
  · have hh := row_1_2944 ⟨R-2944,by omega⟩
    simpa only [show 2944+(R-2944)=R by omega] using hh
  by_cases h3008 : R < 3072
  · have hh := row_1_3008 ⟨R-3008,by omega⟩
    simpa only [show 3008+(R-3008)=R by omega] using hh
  by_cases h3072 : R < 3136
  · have hh := row_1_3072 ⟨R-3072,by omega⟩
    simpa only [show 3072+(R-3072)=R by omega] using hh
  by_cases h3136 : R < 3200
  · have hh := row_1_3136 ⟨R-3136,by omega⟩
    simpa only [show 3136+(R-3136)=R by omega] using hh
  by_cases h3200 : R < 3264
  · have hh := row_1_3200 ⟨R-3200,by omega⟩
    simpa only [show 3200+(R-3200)=R by omega] using hh
  by_cases h3264 : R < 3328
  · have hh := row_1_3264 ⟨R-3264,by omega⟩
    simpa only [show 3264+(R-3264)=R by omega] using hh
  by_cases h3328 : R < 3392
  · have hh := row_1_3328 ⟨R-3328,by omega⟩
    simpa only [show 3328+(R-3328)=R by omega] using hh
  by_cases h3392 : R < 3456
  · have hh := row_1_3392 ⟨R-3392,by omega⟩
    simpa only [show 3392+(R-3392)=R by omega] using hh
  by_cases h3456 : R < 3520
  · have hh := row_1_3456 ⟨R-3456,by omega⟩
    simpa only [show 3456+(R-3456)=R by omega] using hh
  by_cases h3520 : R < 3584
  · have hh := row_1_3520 ⟨R-3520,by omega⟩
    simpa only [show 3520+(R-3520)=R by omega] using hh
  by_cases h3584 : R < 3648
  · have hh := row_1_3584 ⟨R-3584,by omega⟩
    simpa only [show 3584+(R-3584)=R by omega] using hh
  by_cases h3648 : R < 3712
  · have hh := row_1_3648 ⟨R-3648,by omega⟩
    simpa only [show 3648+(R-3648)=R by omega] using hh
  by_cases h3712 : R < 3776
  · have hh := row_1_3712 ⟨R-3712,by omega⟩
    simpa only [show 3712+(R-3712)=R by omega] using hh
  by_cases h3776 : R < 3840
  · have hh := row_1_3776 ⟨R-3776,by omega⟩
    simpa only [show 3776+(R-3776)=R by omega] using hh
  by_cases h3840 : R < 3904
  · have hh := row_1_3840 ⟨R-3840,by omega⟩
    simpa only [show 3840+(R-3840)=R by omega] using hh
  by_cases h3904 : R < 3968
  · have hh := row_1_3904 ⟨R-3904,by omega⟩
    simpa only [show 3904+(R-3904)=R by omega] using hh
  by_cases h3968 : R < 4032
  · have hh := row_1_3968 ⟨R-3968,by omega⟩
    simpa only [show 3968+(R-3968)=R by omega] using hh
  by_cases h4032 : R < 4096
  · have hh := row_1_4032 ⟨R-4032,by omega⟩
    simpa only [show 4032+(R-4032)=R by omega] using hh
  by_cases h4096 : R < 4160
  · have hh := row_1_4096 ⟨R-4096,by omega⟩
    simpa only [show 4096+(R-4096)=R by omega] using hh
  by_cases h4160 : R < 4224
  · have hh := row_1_4160 ⟨R-4160,by omega⟩
    simpa only [show 4160+(R-4160)=R by omega] using hh
  by_cases h4224 : R < 4288
  · have hh := row_1_4224 ⟨R-4224,by omega⟩
    simpa only [show 4224+(R-4224)=R by omega] using hh
  by_cases h4288 : R < 4352
  · have hh := row_1_4288 ⟨R-4288,by omega⟩
    simpa only [show 4288+(R-4288)=R by omega] using hh
  by_cases h4352 : R < 4416
  · have hh := row_1_4352 ⟨R-4352,by omega⟩
    simpa only [show 4352+(R-4352)=R by omega] using hh
  by_cases h4416 : R < 4480
  · have hh := row_1_4416 ⟨R-4416,by omega⟩
    simpa only [show 4416+(R-4416)=R by omega] using hh
  by_cases h4480 : R < 4544
  · have hh := row_1_4480 ⟨R-4480,by omega⟩
    simpa only [show 4480+(R-4480)=R by omega] using hh
  by_cases h4544 : R < 4608
  · have hh := row_1_4544 ⟨R-4544,by omega⟩
    simpa only [show 4544+(R-4544)=R by omega] using hh
  by_cases h4608 : R < 4672
  · have hh := row_1_4608 ⟨R-4608,by omega⟩
    simpa only [show 4608+(R-4608)=R by omega] using hh
  by_cases h4672 : R < 4736
  · have hh := row_1_4672 ⟨R-4672,by omega⟩
    simpa only [show 4672+(R-4672)=R by omega] using hh
  by_cases h4736 : R < 4800
  · have hh := row_1_4736 ⟨R-4736,by omega⟩
    simpa only [show 4736+(R-4736)=R by omega] using hh
  by_cases h4800 : R < 4864
  · have hh := row_1_4800 ⟨R-4800,by omega⟩
    simpa only [show 4800+(R-4800)=R by omega] using hh
  by_cases h4864 : R < 4928
  · have hh := row_1_4864 ⟨R-4864,by omega⟩
    simpa only [show 4864+(R-4864)=R by omega] using hh
  by_cases h4928 : R < 4992
  · have hh := row_1_4928 ⟨R-4928,by omega⟩
    simpa only [show 4928+(R-4928)=R by omega] using hh
  have hh := row_1_4992 ⟨R-4992,by omega⟩
  simpa only [show 4992+(R-4992)=R by omega] using hh
private theorem row_2_0 : ∀ j : Fin 64, raw (0+j.val) 2 := by decide +kernel
private theorem row_2_64 : ∀ j : Fin 64, raw (64+j.val) 2 := by decide +kernel
private theorem row_2_128 : ∀ j : Fin 64, raw (128+j.val) 2 := by decide +kernel
private theorem row_2_192 : ∀ j : Fin 64, raw (192+j.val) 2 := by decide +kernel
private theorem row_2_256 : ∀ j : Fin 64, raw (256+j.val) 2 := by decide +kernel
private theorem row_2_320 : ∀ j : Fin 64, raw (320+j.val) 2 := by decide +kernel
private theorem row_2_384 : ∀ j : Fin 64, raw (384+j.val) 2 := by decide +kernel
private theorem row_2_448 : ∀ j : Fin 64, raw (448+j.val) 2 := by decide +kernel
private theorem row_2_512 : ∀ j : Fin 64, raw (512+j.val) 2 := by decide +kernel
private theorem row_2_576 : ∀ j : Fin 64, raw (576+j.val) 2 := by decide +kernel
private theorem row_2_640 : ∀ j : Fin 64, raw (640+j.val) 2 := by decide +kernel
private theorem row_2_704 : ∀ j : Fin 64, raw (704+j.val) 2 := by decide +kernel
private theorem row_2_768 : ∀ j : Fin 64, raw (768+j.val) 2 := by decide +kernel
private theorem row_2_832 : ∀ j : Fin 64, raw (832+j.val) 2 := by decide +kernel
private theorem row_2_896 : ∀ j : Fin 64, raw (896+j.val) 2 := by decide +kernel
private theorem row_2_960 : ∀ j : Fin 64, raw (960+j.val) 2 := by decide +kernel
private theorem row_2_1024 : ∀ j : Fin 64, raw (1024+j.val) 2 := by decide +kernel
private theorem row_2_1088 : ∀ j : Fin 64, raw (1088+j.val) 2 := by decide +kernel
private theorem row_2_1152 : ∀ j : Fin 64, raw (1152+j.val) 2 := by decide +kernel
private theorem row_2_1216 : ∀ j : Fin 64, raw (1216+j.val) 2 := by decide +kernel
private theorem row_2_1280 : ∀ j : Fin 64, raw (1280+j.val) 2 := by decide +kernel
private theorem row_2_1344 : ∀ j : Fin 64, raw (1344+j.val) 2 := by decide +kernel
private theorem row_2_1408 : ∀ j : Fin 64, raw (1408+j.val) 2 := by decide +kernel
private theorem row_2_1472 : ∀ j : Fin 64, raw (1472+j.val) 2 := by decide +kernel
private theorem row_2_1536 : ∀ j : Fin 64, raw (1536+j.val) 2 := by decide +kernel
private theorem row_2_1600 : ∀ j : Fin 64, raw (1600+j.val) 2 := by decide +kernel
private theorem row_2_1664 : ∀ j : Fin 64, raw (1664+j.val) 2 := by decide +kernel
private theorem row_2_1728 : ∀ j : Fin 64, raw (1728+j.val) 2 := by decide +kernel
private theorem row_2_1792 : ∀ j : Fin 64, raw (1792+j.val) 2 := by decide +kernel
private theorem row_2_1856 : ∀ j : Fin 64, raw (1856+j.val) 2 := by decide +kernel
private theorem row_2_1920 : ∀ j : Fin 64, raw (1920+j.val) 2 := by decide +kernel
private theorem row_2_1984 : ∀ j : Fin 64, raw (1984+j.val) 2 := by decide +kernel
private theorem row_2_2048 : ∀ j : Fin 64, raw (2048+j.val) 2 := by decide +kernel
private theorem row_2_2112 : ∀ j : Fin 64, raw (2112+j.val) 2 := by decide +kernel
private theorem row_2_2176 : ∀ j : Fin 64, raw (2176+j.val) 2 := by decide +kernel
private theorem row_2_2240 : ∀ j : Fin 64, raw (2240+j.val) 2 := by decide +kernel
private theorem row_2_2304 : ∀ j : Fin 64, raw (2304+j.val) 2 := by decide +kernel
private theorem row_2_2368 : ∀ j : Fin 64, raw (2368+j.val) 2 := by decide +kernel
private theorem row_2_2432 : ∀ j : Fin 64, raw (2432+j.val) 2 := by decide +kernel
private theorem row_2_2496 : ∀ j : Fin 64, raw (2496+j.val) 2 := by decide +kernel
private theorem row_2_2560 : ∀ j : Fin 64, raw (2560+j.val) 2 := by decide +kernel
private theorem row_2_2624 : ∀ j : Fin 64, raw (2624+j.val) 2 := by decide +kernel
private theorem row_2_2688 : ∀ j : Fin 64, raw (2688+j.val) 2 := by decide +kernel
private theorem row_2_2752 : ∀ j : Fin 64, raw (2752+j.val) 2 := by decide +kernel
private theorem row_2_2816 : ∀ j : Fin 64, raw (2816+j.val) 2 := by decide +kernel
private theorem row_2_2880 : ∀ j : Fin 64, raw (2880+j.val) 2 := by decide +kernel
private theorem row_2_2944 : ∀ j : Fin 64, raw (2944+j.val) 2 := by decide +kernel
private theorem row_2_3008 : ∀ j : Fin 64, raw (3008+j.val) 2 := by decide +kernel
private theorem row_2_3072 : ∀ j : Fin 64, raw (3072+j.val) 2 := by decide +kernel
private theorem row_2_3136 : ∀ j : Fin 64, raw (3136+j.val) 2 := by decide +kernel
private theorem row_2_3200 : ∀ j : Fin 64, raw (3200+j.val) 2 := by decide +kernel
private theorem row_2_3264 : ∀ j : Fin 64, raw (3264+j.val) 2 := by decide +kernel
private theorem row_2_3328 : ∀ j : Fin 64, raw (3328+j.val) 2 := by decide +kernel
private theorem row_2_3392 : ∀ j : Fin 64, raw (3392+j.val) 2 := by decide +kernel
private theorem row_2_3456 : ∀ j : Fin 64, raw (3456+j.val) 2 := by decide +kernel
private theorem row_2_3520 : ∀ j : Fin 64, raw (3520+j.val) 2 := by decide +kernel
private theorem row_2_3584 : ∀ j : Fin 64, raw (3584+j.val) 2 := by decide +kernel
private theorem row_2_3648 : ∀ j : Fin 64, raw (3648+j.val) 2 := by decide +kernel
private theorem row_2_3712 : ∀ j : Fin 64, raw (3712+j.val) 2 := by decide +kernel
private theorem row_2_3776 : ∀ j : Fin 64, raw (3776+j.val) 2 := by decide +kernel
private theorem row_2_3840 : ∀ j : Fin 64, raw (3840+j.val) 2 := by decide +kernel
private theorem row_2_3904 : ∀ j : Fin 64, raw (3904+j.val) 2 := by decide +kernel
private theorem row_2_3968 : ∀ j : Fin 64, raw (3968+j.val) 2 := by decide +kernel
private theorem row_2_4032 : ∀ j : Fin 64, raw (4032+j.val) 2 := by decide +kernel
private theorem row_2_4096 : ∀ j : Fin 64, raw (4096+j.val) 2 := by decide +kernel
private theorem row_2_4160 : ∀ j : Fin 64, raw (4160+j.val) 2 := by decide +kernel
private theorem row_2_4224 : ∀ j : Fin 64, raw (4224+j.val) 2 := by decide +kernel
private theorem row_2_4288 : ∀ j : Fin 64, raw (4288+j.val) 2 := by decide +kernel
private theorem row_2_4352 : ∀ j : Fin 64, raw (4352+j.val) 2 := by decide +kernel
private theorem row_2_4416 : ∀ j : Fin 64, raw (4416+j.val) 2 := by decide +kernel
private theorem row_2_4480 : ∀ j : Fin 64, raw (4480+j.val) 2 := by decide +kernel
private theorem row_2_4544 : ∀ j : Fin 64, raw (4544+j.val) 2 := by decide +kernel
private theorem row_2_4608 : ∀ j : Fin 64, raw (4608+j.val) 2 := by decide +kernel
private theorem row_2_4672 : ∀ j : Fin 64, raw (4672+j.val) 2 := by decide +kernel
private theorem row_2_4736 : ∀ j : Fin 64, raw (4736+j.val) 2 := by decide +kernel
private theorem row_2_4800 : ∀ j : Fin 64, raw (4800+j.val) 2 := by decide +kernel
private theorem row_2_4864 : ∀ j : Fin 64, raw (4864+j.val) 2 := by decide +kernel
private theorem row_2_4928 : ∀ j : Fin 64, raw (4928+j.val) 2 := by decide +kernel
private theorem row_2_4992 : ∀ j : Fin 9, raw (4992+j.val) 2 := by decide +kernel
private theorem bounded_2 {R : ℕ} (h : R<5001) : raw R 2 := by
  by_cases h0 : R < 64
  · have hh := row_2_0 ⟨R-0,by omega⟩
    simpa only [show 0+(R-0)=R by omega] using hh
  by_cases h64 : R < 128
  · have hh := row_2_64 ⟨R-64,by omega⟩
    simpa only [show 64+(R-64)=R by omega] using hh
  by_cases h128 : R < 192
  · have hh := row_2_128 ⟨R-128,by omega⟩
    simpa only [show 128+(R-128)=R by omega] using hh
  by_cases h192 : R < 256
  · have hh := row_2_192 ⟨R-192,by omega⟩
    simpa only [show 192+(R-192)=R by omega] using hh
  by_cases h256 : R < 320
  · have hh := row_2_256 ⟨R-256,by omega⟩
    simpa only [show 256+(R-256)=R by omega] using hh
  by_cases h320 : R < 384
  · have hh := row_2_320 ⟨R-320,by omega⟩
    simpa only [show 320+(R-320)=R by omega] using hh
  by_cases h384 : R < 448
  · have hh := row_2_384 ⟨R-384,by omega⟩
    simpa only [show 384+(R-384)=R by omega] using hh
  by_cases h448 : R < 512
  · have hh := row_2_448 ⟨R-448,by omega⟩
    simpa only [show 448+(R-448)=R by omega] using hh
  by_cases h512 : R < 576
  · have hh := row_2_512 ⟨R-512,by omega⟩
    simpa only [show 512+(R-512)=R by omega] using hh
  by_cases h576 : R < 640
  · have hh := row_2_576 ⟨R-576,by omega⟩
    simpa only [show 576+(R-576)=R by omega] using hh
  by_cases h640 : R < 704
  · have hh := row_2_640 ⟨R-640,by omega⟩
    simpa only [show 640+(R-640)=R by omega] using hh
  by_cases h704 : R < 768
  · have hh := row_2_704 ⟨R-704,by omega⟩
    simpa only [show 704+(R-704)=R by omega] using hh
  by_cases h768 : R < 832
  · have hh := row_2_768 ⟨R-768,by omega⟩
    simpa only [show 768+(R-768)=R by omega] using hh
  by_cases h832 : R < 896
  · have hh := row_2_832 ⟨R-832,by omega⟩
    simpa only [show 832+(R-832)=R by omega] using hh
  by_cases h896 : R < 960
  · have hh := row_2_896 ⟨R-896,by omega⟩
    simpa only [show 896+(R-896)=R by omega] using hh
  by_cases h960 : R < 1024
  · have hh := row_2_960 ⟨R-960,by omega⟩
    simpa only [show 960+(R-960)=R by omega] using hh
  by_cases h1024 : R < 1088
  · have hh := row_2_1024 ⟨R-1024,by omega⟩
    simpa only [show 1024+(R-1024)=R by omega] using hh
  by_cases h1088 : R < 1152
  · have hh := row_2_1088 ⟨R-1088,by omega⟩
    simpa only [show 1088+(R-1088)=R by omega] using hh
  by_cases h1152 : R < 1216
  · have hh := row_2_1152 ⟨R-1152,by omega⟩
    simpa only [show 1152+(R-1152)=R by omega] using hh
  by_cases h1216 : R < 1280
  · have hh := row_2_1216 ⟨R-1216,by omega⟩
    simpa only [show 1216+(R-1216)=R by omega] using hh
  by_cases h1280 : R < 1344
  · have hh := row_2_1280 ⟨R-1280,by omega⟩
    simpa only [show 1280+(R-1280)=R by omega] using hh
  by_cases h1344 : R < 1408
  · have hh := row_2_1344 ⟨R-1344,by omega⟩
    simpa only [show 1344+(R-1344)=R by omega] using hh
  by_cases h1408 : R < 1472
  · have hh := row_2_1408 ⟨R-1408,by omega⟩
    simpa only [show 1408+(R-1408)=R by omega] using hh
  by_cases h1472 : R < 1536
  · have hh := row_2_1472 ⟨R-1472,by omega⟩
    simpa only [show 1472+(R-1472)=R by omega] using hh
  by_cases h1536 : R < 1600
  · have hh := row_2_1536 ⟨R-1536,by omega⟩
    simpa only [show 1536+(R-1536)=R by omega] using hh
  by_cases h1600 : R < 1664
  · have hh := row_2_1600 ⟨R-1600,by omega⟩
    simpa only [show 1600+(R-1600)=R by omega] using hh
  by_cases h1664 : R < 1728
  · have hh := row_2_1664 ⟨R-1664,by omega⟩
    simpa only [show 1664+(R-1664)=R by omega] using hh
  by_cases h1728 : R < 1792
  · have hh := row_2_1728 ⟨R-1728,by omega⟩
    simpa only [show 1728+(R-1728)=R by omega] using hh
  by_cases h1792 : R < 1856
  · have hh := row_2_1792 ⟨R-1792,by omega⟩
    simpa only [show 1792+(R-1792)=R by omega] using hh
  by_cases h1856 : R < 1920
  · have hh := row_2_1856 ⟨R-1856,by omega⟩
    simpa only [show 1856+(R-1856)=R by omega] using hh
  by_cases h1920 : R < 1984
  · have hh := row_2_1920 ⟨R-1920,by omega⟩
    simpa only [show 1920+(R-1920)=R by omega] using hh
  by_cases h1984 : R < 2048
  · have hh := row_2_1984 ⟨R-1984,by omega⟩
    simpa only [show 1984+(R-1984)=R by omega] using hh
  by_cases h2048 : R < 2112
  · have hh := row_2_2048 ⟨R-2048,by omega⟩
    simpa only [show 2048+(R-2048)=R by omega] using hh
  by_cases h2112 : R < 2176
  · have hh := row_2_2112 ⟨R-2112,by omega⟩
    simpa only [show 2112+(R-2112)=R by omega] using hh
  by_cases h2176 : R < 2240
  · have hh := row_2_2176 ⟨R-2176,by omega⟩
    simpa only [show 2176+(R-2176)=R by omega] using hh
  by_cases h2240 : R < 2304
  · have hh := row_2_2240 ⟨R-2240,by omega⟩
    simpa only [show 2240+(R-2240)=R by omega] using hh
  by_cases h2304 : R < 2368
  · have hh := row_2_2304 ⟨R-2304,by omega⟩
    simpa only [show 2304+(R-2304)=R by omega] using hh
  by_cases h2368 : R < 2432
  · have hh := row_2_2368 ⟨R-2368,by omega⟩
    simpa only [show 2368+(R-2368)=R by omega] using hh
  by_cases h2432 : R < 2496
  · have hh := row_2_2432 ⟨R-2432,by omega⟩
    simpa only [show 2432+(R-2432)=R by omega] using hh
  by_cases h2496 : R < 2560
  · have hh := row_2_2496 ⟨R-2496,by omega⟩
    simpa only [show 2496+(R-2496)=R by omega] using hh
  by_cases h2560 : R < 2624
  · have hh := row_2_2560 ⟨R-2560,by omega⟩
    simpa only [show 2560+(R-2560)=R by omega] using hh
  by_cases h2624 : R < 2688
  · have hh := row_2_2624 ⟨R-2624,by omega⟩
    simpa only [show 2624+(R-2624)=R by omega] using hh
  by_cases h2688 : R < 2752
  · have hh := row_2_2688 ⟨R-2688,by omega⟩
    simpa only [show 2688+(R-2688)=R by omega] using hh
  by_cases h2752 : R < 2816
  · have hh := row_2_2752 ⟨R-2752,by omega⟩
    simpa only [show 2752+(R-2752)=R by omega] using hh
  by_cases h2816 : R < 2880
  · have hh := row_2_2816 ⟨R-2816,by omega⟩
    simpa only [show 2816+(R-2816)=R by omega] using hh
  by_cases h2880 : R < 2944
  · have hh := row_2_2880 ⟨R-2880,by omega⟩
    simpa only [show 2880+(R-2880)=R by omega] using hh
  by_cases h2944 : R < 3008
  · have hh := row_2_2944 ⟨R-2944,by omega⟩
    simpa only [show 2944+(R-2944)=R by omega] using hh
  by_cases h3008 : R < 3072
  · have hh := row_2_3008 ⟨R-3008,by omega⟩
    simpa only [show 3008+(R-3008)=R by omega] using hh
  by_cases h3072 : R < 3136
  · have hh := row_2_3072 ⟨R-3072,by omega⟩
    simpa only [show 3072+(R-3072)=R by omega] using hh
  by_cases h3136 : R < 3200
  · have hh := row_2_3136 ⟨R-3136,by omega⟩
    simpa only [show 3136+(R-3136)=R by omega] using hh
  by_cases h3200 : R < 3264
  · have hh := row_2_3200 ⟨R-3200,by omega⟩
    simpa only [show 3200+(R-3200)=R by omega] using hh
  by_cases h3264 : R < 3328
  · have hh := row_2_3264 ⟨R-3264,by omega⟩
    simpa only [show 3264+(R-3264)=R by omega] using hh
  by_cases h3328 : R < 3392
  · have hh := row_2_3328 ⟨R-3328,by omega⟩
    simpa only [show 3328+(R-3328)=R by omega] using hh
  by_cases h3392 : R < 3456
  · have hh := row_2_3392 ⟨R-3392,by omega⟩
    simpa only [show 3392+(R-3392)=R by omega] using hh
  by_cases h3456 : R < 3520
  · have hh := row_2_3456 ⟨R-3456,by omega⟩
    simpa only [show 3456+(R-3456)=R by omega] using hh
  by_cases h3520 : R < 3584
  · have hh := row_2_3520 ⟨R-3520,by omega⟩
    simpa only [show 3520+(R-3520)=R by omega] using hh
  by_cases h3584 : R < 3648
  · have hh := row_2_3584 ⟨R-3584,by omega⟩
    simpa only [show 3584+(R-3584)=R by omega] using hh
  by_cases h3648 : R < 3712
  · have hh := row_2_3648 ⟨R-3648,by omega⟩
    simpa only [show 3648+(R-3648)=R by omega] using hh
  by_cases h3712 : R < 3776
  · have hh := row_2_3712 ⟨R-3712,by omega⟩
    simpa only [show 3712+(R-3712)=R by omega] using hh
  by_cases h3776 : R < 3840
  · have hh := row_2_3776 ⟨R-3776,by omega⟩
    simpa only [show 3776+(R-3776)=R by omega] using hh
  by_cases h3840 : R < 3904
  · have hh := row_2_3840 ⟨R-3840,by omega⟩
    simpa only [show 3840+(R-3840)=R by omega] using hh
  by_cases h3904 : R < 3968
  · have hh := row_2_3904 ⟨R-3904,by omega⟩
    simpa only [show 3904+(R-3904)=R by omega] using hh
  by_cases h3968 : R < 4032
  · have hh := row_2_3968 ⟨R-3968,by omega⟩
    simpa only [show 3968+(R-3968)=R by omega] using hh
  by_cases h4032 : R < 4096
  · have hh := row_2_4032 ⟨R-4032,by omega⟩
    simpa only [show 4032+(R-4032)=R by omega] using hh
  by_cases h4096 : R < 4160
  · have hh := row_2_4096 ⟨R-4096,by omega⟩
    simpa only [show 4096+(R-4096)=R by omega] using hh
  by_cases h4160 : R < 4224
  · have hh := row_2_4160 ⟨R-4160,by omega⟩
    simpa only [show 4160+(R-4160)=R by omega] using hh
  by_cases h4224 : R < 4288
  · have hh := row_2_4224 ⟨R-4224,by omega⟩
    simpa only [show 4224+(R-4224)=R by omega] using hh
  by_cases h4288 : R < 4352
  · have hh := row_2_4288 ⟨R-4288,by omega⟩
    simpa only [show 4288+(R-4288)=R by omega] using hh
  by_cases h4352 : R < 4416
  · have hh := row_2_4352 ⟨R-4352,by omega⟩
    simpa only [show 4352+(R-4352)=R by omega] using hh
  by_cases h4416 : R < 4480
  · have hh := row_2_4416 ⟨R-4416,by omega⟩
    simpa only [show 4416+(R-4416)=R by omega] using hh
  by_cases h4480 : R < 4544
  · have hh := row_2_4480 ⟨R-4480,by omega⟩
    simpa only [show 4480+(R-4480)=R by omega] using hh
  by_cases h4544 : R < 4608
  · have hh := row_2_4544 ⟨R-4544,by omega⟩
    simpa only [show 4544+(R-4544)=R by omega] using hh
  by_cases h4608 : R < 4672
  · have hh := row_2_4608 ⟨R-4608,by omega⟩
    simpa only [show 4608+(R-4608)=R by omega] using hh
  by_cases h4672 : R < 4736
  · have hh := row_2_4672 ⟨R-4672,by omega⟩
    simpa only [show 4672+(R-4672)=R by omega] using hh
  by_cases h4736 : R < 4800
  · have hh := row_2_4736 ⟨R-4736,by omega⟩
    simpa only [show 4736+(R-4736)=R by omega] using hh
  by_cases h4800 : R < 4864
  · have hh := row_2_4800 ⟨R-4800,by omega⟩
    simpa only [show 4800+(R-4800)=R by omega] using hh
  by_cases h4864 : R < 4928
  · have hh := row_2_4864 ⟨R-4864,by omega⟩
    simpa only [show 4864+(R-4864)=R by omega] using hh
  by_cases h4928 : R < 4992
  · have hh := row_2_4928 ⟨R-4928,by omega⟩
    simpa only [show 4928+(R-4928)=R by omega] using hh
  have hh := row_2_4992 ⟨R-4992,by omega⟩
  simpa only [show 4992+(R-4992)=R by omega] using hh
theorem bounded_kernel {R u : ℕ} (hR : R<5001) (hu : u.Coprime 3) (h : u<3) : raw R u := by
  have units : ∀ a : Fin 3, a.val.Coprime 3 → a.val=1 ∨ a.val=2 := by decide +kernel
  rcases units ⟨u,h⟩ hu with h1|h2
  · change u=1 at h1; subst u; exact bounded_1 hR
  · change u=2 at h2; subst u; exact bounded_2 hR
end ProgressionEstimate
