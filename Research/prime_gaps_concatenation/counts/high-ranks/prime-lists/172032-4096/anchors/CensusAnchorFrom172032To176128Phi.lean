import CensusAnchorFrom172032To176128Check0
import CensusAnchorFrom172032To176128Check1
import CensusAnchorFrom172032To176128Check2
import CensusAnchorFrom172032To176128Check3
import CensusAnchorFrom172032To176128Check4
import CensusAnchorFrom172032To176128Check5
import CensusAnchorFrom172032To176128Check6
import CensusAnchorFrom172032To176128Check7
import CensusAnchorFrom172032To176128Check8
import CensusAnchorFrom172032To176128Check9
import CensusAnchorFrom172032To176128Check10
import CensusAnchorFrom172032To176128Check11
import CensusAnchorFrom172032To176128Check12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom172032To176128
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b288_384 : (i : ℕ) → (288 ≤ i) → (i < 384) → test i=true := check_join b288 b320_384
theorem b192_384 : (i : ℕ) → (192 ≤ i) → (i < 384) → test i=true := check_join b192_288 b288_384
theorem b0_384 : (i : ℕ) → (0 ≤ i) → (i < 384) → test i=true := check_join b0_192 b192_384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b384_576 : (i : ℕ) → (384 ≤ i) → (i < 576) → test i=true := check_join b384_480 b480_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b576_768 : (i : ℕ) → (576 ≤ i) → (i < 768) → test i=true := check_join b576_672 b672_768
theorem b384_768 : (i : ℕ) → (384 ≤ i) → (i < 768) → test i=true := check_join b384_576 b576_768
theorem b0_768 : (i : ℕ) → (0 ≤ i) → (i < 768) → test i=true := check_join b0_384 b384_768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b768_960 : (i : ℕ) → (768 ≤ i) → (i < 960) → test i=true := check_join b768_864 b864_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b960_1152 : (i : ℕ) → (960 ≤ i) → (i < 1152) → test i=true := check_join b960_1056 b1056_1152
theorem b768_1152 : (i : ℕ) → (768 ≤ i) → (i < 1152) → test i=true := check_join b768_960 b960_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1152_1344 : (i : ℕ) → (1152 ≤ i) → (i < 1344) → test i=true := check_join b1152_1248 b1248_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1344_1568 : (i : ℕ) → (1344 ≤ i) → (i < 1568) → test i=true := check_join b1344_1440 b1440_1568
theorem b1152_1568 : (i : ℕ) → (1152 ≤ i) → (i < 1568) → test i=true := check_join b1152_1344 b1344_1568
theorem b768_1568 : (i : ℕ) → (768 ≤ i) → (i < 1568) → test i=true := check_join b768_1152 b1152_1568
theorem b0_1568 : (i : ℕ) → (0 ≤ i) → (i < 1568) → test i=true := check_join b0_768 b768_1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1568_1760 : (i : ℕ) → (1568 ≤ i) → (i < 1760) → test i=true := check_join b1568_1664 b1664_1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1760_1952 : (i : ℕ) → (1760 ≤ i) → (i < 1952) → test i=true := check_join b1760_1856 b1856_1952
theorem b1568_1952 : (i : ℕ) → (1568 ≤ i) → (i < 1952) → test i=true := check_join b1568_1760 b1760_1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2048_2144 : (i : ℕ) → (2048 ≤ i) → (i < 2144) → test i=true := check_join b2048 b2080_2144
theorem b1952_2144 : (i : ℕ) → (1952 ≤ i) → (i < 2144) → test i=true := check_join b1952_2048 b2048_2144
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2144_2336 : (i : ℕ) → (2144 ≤ i) → (i < 2336) → test i=true := check_join b2144_2240 b2240_2336
theorem b1952_2336 : (i : ℕ) → (1952 ≤ i) → (i < 2336) → test i=true := check_join b1952_2144 b2144_2336
theorem b1568_2336 : (i : ℕ) → (1568 ≤ i) → (i < 2336) → test i=true := check_join b1568_1952 b1952_2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2336_2528 : (i : ℕ) → (2336 ≤ i) → (i < 2528) → test i=true := check_join b2336_2432 b2432_2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2528_2720 : (i : ℕ) → (2528 ≤ i) → (i < 2720) → test i=true := check_join b2528_2624 b2624_2720
theorem b2336_2720 : (i : ℕ) → (2336 ≤ i) → (i < 2720) → test i=true := check_join b2336_2528 b2528_2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2720_2816 : (i : ℕ) → (2720 ≤ i) → (i < 2816) → test i=true := check_join b2720 b2752_2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2816_2912 : (i : ℕ) → (2816 ≤ i) → (i < 2912) → test i=true := check_join b2816 b2848_2912
theorem b2720_2912 : (i : ℕ) → (2720 ≤ i) → (i < 2912) → test i=true := check_join b2720_2816 b2816_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3127 : (i : ℕ) → (3072 ≤ i) → (i < 3127) → test i=true := check_join b3072 b3104
theorem b3008_3127 : (i : ℕ) → (3008 ≤ i) → (i < 3127) → test i=true := check_join b3008_3072 b3072_3127
theorem b2912_3127 : (i : ℕ) → (2912 ≤ i) → (i < 3127) → test i=true := check_join b2912_3008 b3008_3127
theorem b2720_3127 : (i : ℕ) → (2720 ≤ i) → (i < 3127) → test i=true := check_join b2720_2912 b2912_3127
theorem b2336_3127 : (i : ℕ) → (2336 ≤ i) → (i < 3127) → test i=true := check_join b2336_2720 b2720_3127
theorem b1568_3127 : (i : ℕ) → (1568 ≤ i) → (i < 3127) → test i=true := check_join b1568_2336 b2336_3127
theorem b0_3127 : (i : ℕ) → (0 ≤ i) → (i < 3127) → test i=true := check_join b0_1568 b1568_3127
theorem sound (i : ℕ) (h : i<3127) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3127 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom172032To176128
#print axioms FiroozCount.CensusAnchorFrom172032To176128.sound
