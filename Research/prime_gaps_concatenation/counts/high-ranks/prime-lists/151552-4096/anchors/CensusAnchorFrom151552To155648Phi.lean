import CensusAnchorFrom151552To155648Check0
import CensusAnchorFrom151552To155648Check1
import CensusAnchorFrom151552To155648Check2
import CensusAnchorFrom151552To155648Check3
import CensusAnchorFrom151552To155648Check4
import CensusAnchorFrom151552To155648Check5
import CensusAnchorFrom151552To155648Check6
import CensusAnchorFrom151552To155648Check7
import CensusAnchorFrom151552To155648Check8
import CensusAnchorFrom151552To155648Check9
import CensusAnchorFrom151552To155648Check10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom151552To155648
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b160_320 : (i : ℕ) → (160 ≤ i) → (i < 320) → test i=true := check_join b160_224 b224_320
theorem b0_320 : (i : ℕ) → (0 ≤ i) → (i < 320) → test i=true := check_join b0_160 b160_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b320_480 : (i : ℕ) → (320 ≤ i) → (i < 480) → test i=true := check_join b320_384 b384_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b480_672 : (i : ℕ) → (480 ≤ i) → (i < 672) → test i=true := check_join b480_576 b576_672
theorem b320_672 : (i : ℕ) → (320 ≤ i) → (i < 672) → test i=true := check_join b320_480 b480_672
theorem b0_672 : (i : ℕ) → (0 ≤ i) → (i < 672) → test i=true := check_join b0_320 b320_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b672_832 : (i : ℕ) → (672 ≤ i) → (i < 832) → test i=true := check_join b672_736 b736_832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b832_1024 : (i : ℕ) → (832 ≤ i) → (i < 1024) → test i=true := check_join b832_928 b928_1024
theorem b672_1024 : (i : ℕ) → (672 ≤ i) → (i < 1024) → test i=true := check_join b672_832 b832_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1024_1184 : (i : ℕ) → (1024 ≤ i) → (i < 1184) → test i=true := check_join b1024_1088 b1088_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1184_1376 : (i : ℕ) → (1184 ≤ i) → (i < 1376) → test i=true := check_join b1184_1280 b1280_1376
theorem b1024_1376 : (i : ℕ) → (1024 ≤ i) → (i < 1376) → test i=true := check_join b1024_1184 b1184_1376
theorem b672_1376 : (i : ℕ) → (672 ≤ i) → (i < 1376) → test i=true := check_join b672_1024 b1024_1376
theorem b0_1376 : (i : ℕ) → (0 ≤ i) → (i < 1376) → test i=true := check_join b0_672 b672_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1376_1536 : (i : ℕ) → (1376 ≤ i) → (i < 1536) → test i=true := check_join b1376_1440 b1440_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1536_1696 : (i : ℕ) → (1536 ≤ i) → (i < 1696) → test i=true := check_join b1536_1600 b1600_1696
theorem b1376_1696 : (i : ℕ) → (1376 ≤ i) → (i < 1696) → test i=true := check_join b1376_1536 b1536_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1696_1856 : (i : ℕ) → (1696 ≤ i) → (i < 1856) → test i=true := check_join b1696_1760 b1760_1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b1856_2048 : (i : ℕ) → (1856 ≤ i) → (i < 2048) → test i=true := check_join b1856_1952 b1952_2048
theorem b1696_2048 : (i : ℕ) → (1696 ≤ i) → (i < 2048) → test i=true := check_join b1696_1856 b1856_2048
theorem b1376_2048 : (i : ℕ) → (1376 ≤ i) → (i < 2048) → test i=true := check_join b1376_1696 b1696_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2048_2208 : (i : ℕ) → (2048 ≤ i) → (i < 2208) → test i=true := check_join b2048_2112 b2112_2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2304_2400 : (i : ℕ) → (2304 ≤ i) → (i < 2400) → test i=true := check_join b2304 b2336_2400
theorem b2208_2400 : (i : ℕ) → (2208 ≤ i) → (i < 2400) → test i=true := check_join b2208_2304 b2304_2400
theorem b2048_2400 : (i : ℕ) → (2048 ≤ i) → (i < 2400) → test i=true := check_join b2048_2208 b2208_2400
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2400_2560 : (i : ℕ) → (2400 ≤ i) → (i < 2560) → test i=true := check_join b2400_2464 b2464_2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2688_2745 : (i : ℕ) → (2688 ≤ i) → (i < 2745) → test i=true := check_join b2688 b2720
theorem b2656_2745 : (i : ℕ) → (2656 ≤ i) → (i < 2745) → test i=true := check_join b2656 b2688_2745
theorem b2560_2745 : (i : ℕ) → (2560 ≤ i) → (i < 2745) → test i=true := check_join b2560_2656 b2656_2745
theorem b2400_2745 : (i : ℕ) → (2400 ≤ i) → (i < 2745) → test i=true := check_join b2400_2560 b2560_2745
theorem b2048_2745 : (i : ℕ) → (2048 ≤ i) → (i < 2745) → test i=true := check_join b2048_2400 b2400_2745
theorem b1376_2745 : (i : ℕ) → (1376 ≤ i) → (i < 2745) → test i=true := check_join b1376_2048 b2048_2745
theorem b0_2745 : (i : ℕ) → (0 ≤ i) → (i < 2745) → test i=true := check_join b0_1376 b1376_2745
theorem sound (i : ℕ) (h : i<2745) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2745 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom151552To155648
#print axioms FiroozCount.CensusAnchorFrom151552To155648.sound
