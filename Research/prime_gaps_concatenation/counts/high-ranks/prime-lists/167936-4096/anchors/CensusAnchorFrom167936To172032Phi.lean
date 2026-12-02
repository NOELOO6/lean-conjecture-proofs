import CensusAnchorFrom167936To172032Check0
import CensusAnchorFrom167936To172032Check1
import CensusAnchorFrom167936To172032Check2
import CensusAnchorFrom167936To172032Check3
import CensusAnchorFrom167936To172032Check4
import CensusAnchorFrom167936To172032Check5
import CensusAnchorFrom167936To172032Check6
import CensusAnchorFrom167936To172032Check7
import CensusAnchorFrom167936To172032Check8
import CensusAnchorFrom167936To172032Check9
import CensusAnchorFrom167936To172032Check10
import CensusAnchorFrom167936To172032Check11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom167936To172032
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b192_256 : (i : ℕ) → (192 ≤ i) → (i < 256) → test i=true := check_join b192 b224
theorem b160_256 : (i : ℕ) → (160 ≤ i) → (i < 256) → test i=true := check_join b160 b192_256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b256_352 : (i : ℕ) → (256 ≤ i) → (i < 352) → test i=true := check_join b256 b288_352
theorem b160_352 : (i : ℕ) → (160 ≤ i) → (i < 352) → test i=true := check_join b160_256 b256_352
theorem b0_352 : (i : ℕ) → (0 ≤ i) → (i < 352) → test i=true := check_join b0_160 b160_352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b352_448 : (i : ℕ) → (352 ≤ i) → (i < 448) → test i=true := check_join b352 b384_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b352_544 : (i : ℕ) → (352 ≤ i) → (i < 544) → test i=true := check_join b352_448 b448_544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b544_640 : (i : ℕ) → (544 ≤ i) → (i < 640) → test i=true := check_join b544 b576_640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b640_736 : (i : ℕ) → (640 ≤ i) → (i < 736) → test i=true := check_join b640 b672_736
theorem b544_736 : (i : ℕ) → (544 ≤ i) → (i < 736) → test i=true := check_join b544_640 b640_736
theorem b352_736 : (i : ℕ) → (352 ≤ i) → (i < 736) → test i=true := check_join b352_544 b544_736
theorem b0_736 : (i : ℕ) → (0 ≤ i) → (i < 736) → test i=true := check_join b0_352 b352_736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b736_928 : (i : ℕ) → (736 ≤ i) → (i < 928) → test i=true := check_join b736_832 b832_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b928_1120 : (i : ℕ) → (928 ≤ i) → (i < 1120) → test i=true := check_join b928_1024 b1024_1120
theorem b736_1120 : (i : ℕ) → (736 ≤ i) → (i < 1120) → test i=true := check_join b736_928 b928_1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1120_1312 : (i : ℕ) → (1120 ≤ i) → (i < 1312) → test i=true := check_join b1120_1216 b1216_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1312_1504 : (i : ℕ) → (1312 ≤ i) → (i < 1504) → test i=true := check_join b1312_1408 b1408_1504
theorem b1120_1504 : (i : ℕ) → (1120 ≤ i) → (i < 1504) → test i=true := check_join b1120_1312 b1312_1504
theorem b736_1504 : (i : ℕ) → (736 ≤ i) → (i < 1504) → test i=true := check_join b736_1120 b1120_1504
theorem b0_1504 : (i : ℕ) → (0 ≤ i) → (i < 1504) → test i=true := check_join b0_736 b736_1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1504_1696 : (i : ℕ) → (1504 ≤ i) → (i < 1696) → test i=true := check_join b1504_1600 b1600_1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1696_1888 : (i : ℕ) → (1696 ≤ i) → (i < 1888) → test i=true := check_join b1696_1792 b1792_1888
theorem b1504_1888 : (i : ℕ) → (1504 ≤ i) → (i < 1888) → test i=true := check_join b1504_1696 b1696_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1888_2080 : (i : ℕ) → (1888 ≤ i) → (i < 2080) → test i=true := check_join b1888_1984 b1984_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2080_2272 : (i : ℕ) → (2080 ≤ i) → (i < 2272) → test i=true := check_join b2080_2176 b2176_2272
theorem b1888_2272 : (i : ℕ) → (1888 ≤ i) → (i < 2272) → test i=true := check_join b1888_2080 b2080_2272
theorem b1504_2272 : (i : ℕ) → (1504 ≤ i) → (i < 2272) → test i=true := check_join b1504_1888 b1888_2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2272_2464 : (i : ℕ) → (2272 ≤ i) → (i < 2464) → test i=true := check_join b2272_2368 b2368_2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2464_2656 : (i : ℕ) → (2464 ≤ i) → (i < 2656) → test i=true := check_join b2464_2560 b2560_2656
theorem b2272_2656 : (i : ℕ) → (2272 ≤ i) → (i < 2656) → test i=true := check_join b2272_2464 b2464_2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2752_2848 : (i : ℕ) → (2752 ≤ i) → (i < 2848) → test i=true := check_join b2752 b2784_2848
theorem b2656_2848 : (i : ℕ) → (2656 ≤ i) → (i < 2848) → test i=true := check_join b2656_2752 b2752_2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2976_3039 : (i : ℕ) → (2976 ≤ i) → (i < 3039) → test i=true := check_join b2976 b3008
theorem b2944_3039 : (i : ℕ) → (2944 ≤ i) → (i < 3039) → test i=true := check_join b2944 b2976_3039
theorem b2848_3039 : (i : ℕ) → (2848 ≤ i) → (i < 3039) → test i=true := check_join b2848_2944 b2944_3039
theorem b2656_3039 : (i : ℕ) → (2656 ≤ i) → (i < 3039) → test i=true := check_join b2656_2848 b2848_3039
theorem b2272_3039 : (i : ℕ) → (2272 ≤ i) → (i < 3039) → test i=true := check_join b2272_2656 b2656_3039
theorem b1504_3039 : (i : ℕ) → (1504 ≤ i) → (i < 3039) → test i=true := check_join b1504_2272 b2272_3039
theorem b0_3039 : (i : ℕ) → (0 ≤ i) → (i < 3039) → test i=true := check_join b0_1504 b1504_3039
theorem sound (i : ℕ) (h : i<3039) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3039 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom167936To172032
#print axioms FiroozCount.CensusAnchorFrom167936To172032.sound
