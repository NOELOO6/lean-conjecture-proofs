import CensusAnchorFrom163840To167936Check0
import CensusAnchorFrom163840To167936Check1
import CensusAnchorFrom163840To167936Check2
import CensusAnchorFrom163840To167936Check3
import CensusAnchorFrom163840To167936Check4
import CensusAnchorFrom163840To167936Check5
import CensusAnchorFrom163840To167936Check6
import CensusAnchorFrom163840To167936Check7
import CensusAnchorFrom163840To167936Check8
import CensusAnchorFrom163840To167936Check9
import CensusAnchorFrom163840To167936Check10
import CensusAnchorFrom163840To167936Check11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom163840To167936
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
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b736_896 : (i : ℕ) → (736 ≤ i) → (i < 896) → test i=true := check_join b736_800 b800_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b896_1088 : (i : ℕ) → (896 ≤ i) → (i < 1088) → test i=true := check_join b896_992 b992_1088
theorem b736_1088 : (i : ℕ) → (736 ≤ i) → (i < 1088) → test i=true := check_join b736_896 b896_1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1088_1280 : (i : ℕ) → (1088 ≤ i) → (i < 1280) → test i=true := check_join b1088_1184 b1184_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1280_1472 : (i : ℕ) → (1280 ≤ i) → (i < 1472) → test i=true := check_join b1280_1376 b1376_1472
theorem b1088_1472 : (i : ℕ) → (1088 ≤ i) → (i < 1472) → test i=true := check_join b1088_1280 b1280_1472
theorem b736_1472 : (i : ℕ) → (736 ≤ i) → (i < 1472) → test i=true := check_join b736_1088 b1088_1472
theorem b0_1472 : (i : ℕ) → (0 ≤ i) → (i < 1472) → test i=true := check_join b0_736 b736_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1632_1824 : (i : ℕ) → (1632 ≤ i) → (i < 1824) → test i=true := check_join b1632_1728 b1728_1824
theorem b1472_1824 : (i : ℕ) → (1472 ≤ i) → (i < 1824) → test i=true := check_join b1472_1632 b1632_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1824_2016 : (i : ℕ) → (1824 ≤ i) → (i < 2016) → test i=true := check_join b1824_1920 b1920_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2016_2208 : (i : ℕ) → (2016 ≤ i) → (i < 2208) → test i=true := check_join b2016_2112 b2112_2208
theorem b1824_2208 : (i : ℕ) → (1824 ≤ i) → (i < 2208) → test i=true := check_join b1824_2016 b2016_2208
theorem b1472_2208 : (i : ℕ) → (1472 ≤ i) → (i < 2208) → test i=true := check_join b1472_1824 b1824_2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2304_2400 : (i : ℕ) → (2304 ≤ i) → (i < 2400) → test i=true := check_join b2304 b2336_2400
theorem b2208_2400 : (i : ℕ) → (2208 ≤ i) → (i < 2400) → test i=true := check_join b2208_2304 b2304_2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2400_2496 : (i : ℕ) → (2400 ≤ i) → (i < 2496) → test i=true := check_join b2400 b2432_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2400_2592 : (i : ℕ) → (2400 ≤ i) → (i < 2592) → test i=true := check_join b2400_2496 b2496_2592
theorem b2208_2592 : (i : ℕ) → (2208 ≤ i) → (i < 2592) → test i=true := check_join b2208_2400 b2400_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2592_2784 : (i : ℕ) → (2592 ≤ i) → (i < 2784) → test i=true := check_join b2592_2688 b2688_2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2912_2951 : (i : ℕ) → (2912 ≤ i) → (i < 2951) → test i=true := check_join b2912 b2944
theorem b2880_2951 : (i : ℕ) → (2880 ≤ i) → (i < 2951) → test i=true := check_join b2880 b2912_2951
theorem b2784_2951 : (i : ℕ) → (2784 ≤ i) → (i < 2951) → test i=true := check_join b2784_2880 b2880_2951
theorem b2592_2951 : (i : ℕ) → (2592 ≤ i) → (i < 2951) → test i=true := check_join b2592_2784 b2784_2951
theorem b2208_2951 : (i : ℕ) → (2208 ≤ i) → (i < 2951) → test i=true := check_join b2208_2592 b2592_2951
theorem b1472_2951 : (i : ℕ) → (1472 ≤ i) → (i < 2951) → test i=true := check_join b1472_2208 b2208_2951
theorem b0_2951 : (i : ℕ) → (0 ≤ i) → (i < 2951) → test i=true := check_join b0_1472 b1472_2951
theorem sound (i : ℕ) (h : i<2951) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2951 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom163840To167936
#print axioms FiroozCount.CensusAnchorFrom163840To167936.sound
