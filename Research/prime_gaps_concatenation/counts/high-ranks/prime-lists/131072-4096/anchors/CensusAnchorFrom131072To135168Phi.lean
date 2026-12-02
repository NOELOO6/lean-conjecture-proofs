import CensusAnchorFrom131072To135168Check0
import CensusAnchorFrom131072To135168Check1
import CensusAnchorFrom131072To135168Check2
import CensusAnchorFrom131072To135168Check3
import CensusAnchorFrom131072To135168Check4
import CensusAnchorFrom131072To135168Check5
import CensusAnchorFrom131072To135168Check6
import CensusAnchorFrom131072To135168Check7
import CensusAnchorFrom131072To135168Check8
import CensusAnchorFrom131072To135168Check9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom131072To135168
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b128_288 : (i : ℕ) → (128 ≤ i) → (i < 288) → test i=true := check_join b128_192 b192_288
theorem b0_288 : (i : ℕ) → (0 ≤ i) → (i < 288) → test i=true := check_join b0_128 b128_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b352_448 : (i : ℕ) → (352 ≤ i) → (i < 448) → test i=true := check_join b352 b384_448
theorem b288_448 : (i : ℕ) → (288 ≤ i) → (i < 448) → test i=true := check_join b288_352 b352_448
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b448_608 : (i : ℕ) → (448 ≤ i) → (i < 608) → test i=true := check_join b448_512 b512_608
theorem b288_608 : (i : ℕ) → (288 ≤ i) → (i < 608) → test i=true := check_join b288_448 b448_608
theorem b0_608 : (i : ℕ) → (0 ≤ i) → (i < 608) → test i=true := check_join b0_288 b288_608
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b608_736 : (i : ℕ) → (608 ≤ i) → (i < 736) → test i=true := check_join b608_672 b672_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b736_896 : (i : ℕ) → (736 ≤ i) → (i < 896) → test i=true := check_join b736_800 b800_896
theorem b608_896 : (i : ℕ) → (608 ≤ i) → (i < 896) → test i=true := check_join b608_736 b736_896
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b896_1056 : (i : ℕ) → (896 ≤ i) → (i < 1056) → test i=true := check_join b896_960 b960_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1056_1216 : (i : ℕ) → (1056 ≤ i) → (i < 1216) → test i=true := check_join b1056_1120 b1120_1216
theorem b896_1216 : (i : ℕ) → (896 ≤ i) → (i < 1216) → test i=true := check_join b896_1056 b1056_1216
theorem b608_1216 : (i : ℕ) → (608 ≤ i) → (i < 1216) → test i=true := check_join b608_896 b896_1216
theorem b0_1216 : (i : ℕ) → (0 ≤ i) → (i < 1216) → test i=true := check_join b0_608 b608_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1344_1504 : (i : ℕ) → (1344 ≤ i) → (i < 1504) → test i=true := check_join b1344_1408 b1408_1504
theorem b1216_1504 : (i : ℕ) → (1216 ≤ i) → (i < 1504) → test i=true := check_join b1216_1344 b1344_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1504_1664 : (i : ℕ) → (1504 ≤ i) → (i < 1664) → test i=true := check_join b1504_1568 b1568_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1664_1824 : (i : ℕ) → (1664 ≤ i) → (i < 1824) → test i=true := check_join b1664_1728 b1728_1824
theorem b1504_1824 : (i : ℕ) → (1504 ≤ i) → (i < 1824) → test i=true := check_join b1504_1664 b1664_1824
theorem b1216_1824 : (i : ℕ) → (1216 ≤ i) → (i < 1824) → test i=true := check_join b1216_1504 b1504_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1824_1984 : (i : ℕ) → (1824 ≤ i) → (i < 1984) → test i=true := check_join b1824_1888 b1888_1984
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2048_2144 : (i : ℕ) → (2048 ≤ i) → (i < 2144) → test i=true := check_join b2048 b2080_2144
theorem b1984_2144 : (i : ℕ) → (1984 ≤ i) → (i < 2144) → test i=true := check_join b1984_2048 b2048_2144
theorem b1824_2144 : (i : ℕ) → (1824 ≤ i) → (i < 2144) → test i=true := check_join b1824_1984 b1984_2144
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2144_2304 : (i : ℕ) → (2144 ≤ i) → (i < 2304) → test i=true := check_join b2144_2208 b2208_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2400_2437 : (i : ℕ) → (2400 ≤ i) → (i < 2437) → test i=true := check_join b2400 b2432
theorem b2368_2437 : (i : ℕ) → (2368 ≤ i) → (i < 2437) → test i=true := check_join b2368 b2400_2437
theorem b2304_2437 : (i : ℕ) → (2304 ≤ i) → (i < 2437) → test i=true := check_join b2304_2368 b2368_2437
theorem b2144_2437 : (i : ℕ) → (2144 ≤ i) → (i < 2437) → test i=true := check_join b2144_2304 b2304_2437
theorem b1824_2437 : (i : ℕ) → (1824 ≤ i) → (i < 2437) → test i=true := check_join b1824_2144 b2144_2437
theorem b1216_2437 : (i : ℕ) → (1216 ≤ i) → (i < 2437) → test i=true := check_join b1216_1824 b1824_2437
theorem b0_2437 : (i : ℕ) → (0 ≤ i) → (i < 2437) → test i=true := check_join b0_1216 b1216_2437
theorem sound (i : ℕ) (h : i<2437) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2437 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom131072To135168
#print axioms FiroozCount.CensusAnchorFrom131072To135168.sound
