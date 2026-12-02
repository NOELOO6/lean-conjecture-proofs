import CensusAnchorFrom176128To180224Check0
import CensusAnchorFrom176128To180224Check1
import CensusAnchorFrom176128To180224Check2
import CensusAnchorFrom176128To180224Check3
import CensusAnchorFrom176128To180224Check4
import CensusAnchorFrom176128To180224Check5
import CensusAnchorFrom176128To180224Check6
import CensusAnchorFrom176128To180224Check7
import CensusAnchorFrom176128To180224Check8
import CensusAnchorFrom176128To180224Check9
import CensusAnchorFrom176128To180224Check10
import CensusAnchorFrom176128To180224Check11
import CensusAnchorFrom176128To180224Check12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom176128To180224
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
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b576_800 : (i : ℕ) → (576 ≤ i) → (i < 800) → test i=true := check_join b576_672 b672_800
theorem b384_800 : (i : ℕ) → (384 ≤ i) → (i < 800) → test i=true := check_join b384_576 b576_800
theorem b0_800 : (i : ℕ) → (0 ≤ i) → (i < 800) → test i=true := check_join b0_384 b384_800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b800_992 : (i : ℕ) → (800 ≤ i) → (i < 992) → test i=true := check_join b800_896 b896_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b992_1184 : (i : ℕ) → (992 ≤ i) → (i < 1184) → test i=true := check_join b992_1088 b1088_1184
theorem b800_1184 : (i : ℕ) → (800 ≤ i) → (i < 1184) → test i=true := check_join b800_992 b992_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1184_1376 : (i : ℕ) → (1184 ≤ i) → (i < 1376) → test i=true := check_join b1184_1280 b1280_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1376_1600 : (i : ℕ) → (1376 ≤ i) → (i < 1600) → test i=true := check_join b1376_1472 b1472_1600
theorem b1184_1600 : (i : ℕ) → (1184 ≤ i) → (i < 1600) → test i=true := check_join b1184_1376 b1376_1600
theorem b800_1600 : (i : ℕ) → (800 ≤ i) → (i < 1600) → test i=true := check_join b800_1184 b1184_1600
theorem b0_1600 : (i : ℕ) → (0 ≤ i) → (i < 1600) → test i=true := check_join b0_800 b800_1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1600_1792 : (i : ℕ) → (1600 ≤ i) → (i < 1792) → test i=true := check_join b1600_1696 b1696_1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1792_1984 : (i : ℕ) → (1792 ≤ i) → (i < 1984) → test i=true := check_join b1792_1888 b1888_1984
theorem b1600_1984 : (i : ℕ) → (1600 ≤ i) → (i < 1984) → test i=true := check_join b1600_1792 b1792_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b1984_2176 : (i : ℕ) → (1984 ≤ i) → (i < 2176) → test i=true := check_join b1984_2080 b2080_2176
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2272_2400 : (i : ℕ) → (2272 ≤ i) → (i < 2400) → test i=true := check_join b2272_2336 b2336_2400
theorem b2176_2400 : (i : ℕ) → (2176 ≤ i) → (i < 2400) → test i=true := check_join b2176_2272 b2272_2400
theorem b1984_2400 : (i : ℕ) → (1984 ≤ i) → (i < 2400) → test i=true := check_join b1984_2176 b2176_2400
theorem b1600_2400 : (i : ℕ) → (1600 ≤ i) → (i < 2400) → test i=true := check_join b1600_1984 b1984_2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2400_2496 : (i : ℕ) → (2400 ≤ i) → (i < 2496) → test i=true := check_join b2400 b2432_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2400_2592 : (i : ℕ) → (2400 ≤ i) → (i < 2592) → test i=true := check_join b2400_2496 b2496_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2688_2816 : (i : ℕ) → (2688 ≤ i) → (i < 2816) → test i=true := check_join b2688_2752 b2752_2816
theorem b2592_2816 : (i : ℕ) → (2592 ≤ i) → (i < 2816) → test i=true := check_join b2592_2688 b2688_2816
theorem b2400_2816 : (i : ℕ) → (2400 ≤ i) → (i < 2816) → test i=true := check_join b2400_2592 b2592_2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2816_2912 : (i : ℕ) → (2816 ≤ i) → (i < 2912) → test i=true := check_join b2816 b2848_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b2816_3008 : (i : ℕ) → (2816 ≤ i) → (i < 3008) → test i=true := check_join b2816_2912 b2912_3008
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3168_3201 : (i : ℕ) → (3168 ≤ i) → (i < 3201) → test i=true := check_join b3168 b3200
theorem b3104_3201 : (i : ℕ) → (3104 ≤ i) → (i < 3201) → test i=true := check_join b3104_3168 b3168_3201
theorem b3008_3201 : (i : ℕ) → (3008 ≤ i) → (i < 3201) → test i=true := check_join b3008_3104 b3104_3201
theorem b2816_3201 : (i : ℕ) → (2816 ≤ i) → (i < 3201) → test i=true := check_join b2816_3008 b3008_3201
theorem b2400_3201 : (i : ℕ) → (2400 ≤ i) → (i < 3201) → test i=true := check_join b2400_2816 b2816_3201
theorem b1600_3201 : (i : ℕ) → (1600 ≤ i) → (i < 3201) → test i=true := check_join b1600_2400 b2400_3201
theorem b0_3201 : (i : ℕ) → (0 ≤ i) → (i < 3201) → test i=true := check_join b0_1600 b1600_3201
theorem sound (i : ℕ) (h : i<3201) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3201 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom176128To180224
#print axioms FiroozCount.CensusAnchorFrom176128To180224.sound
