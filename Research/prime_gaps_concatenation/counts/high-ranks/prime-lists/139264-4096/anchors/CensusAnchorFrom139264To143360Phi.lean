import CensusAnchorFrom139264To143360Check0
import CensusAnchorFrom139264To143360Check1
import CensusAnchorFrom139264To143360Check2
import CensusAnchorFrom139264To143360Check3
import CensusAnchorFrom139264To143360Check4
import CensusAnchorFrom139264To143360Check5
import CensusAnchorFrom139264To143360Check6
import CensusAnchorFrom139264To143360Check7
import CensusAnchorFrom139264To143360Check8
import CensusAnchorFrom139264To143360Check9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom139264To143360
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
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b544_640 : (i : ℕ) → (544 ≤ i) → (i < 640) → test i=true := check_join b544 b576_640
theorem b480_640 : (i : ℕ) → (480 ≤ i) → (i < 640) → test i=true := check_join b480_544 b544_640
theorem b320_640 : (i : ℕ) → (320 ≤ i) → (i < 640) → test i=true := check_join b320_480 b480_640
theorem b0_640 : (i : ℕ) → (0 ≤ i) → (i < 640) → test i=true := check_join b0_320 b320_640
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b704_800 : (i : ℕ) → (704 ≤ i) → (i < 800) → test i=true := check_join b704 b736_800
theorem b640_800 : (i : ℕ) → (640 ≤ i) → (i < 800) → test i=true := check_join b640_704 b704_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b800_960 : (i : ℕ) → (800 ≤ i) → (i < 960) → test i=true := check_join b800_864 b864_960
theorem b640_960 : (i : ℕ) → (640 ≤ i) → (i < 960) → test i=true := check_join b640_800 b800_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b960_1120 : (i : ℕ) → (960 ≤ i) → (i < 1120) → test i=true := check_join b960_1024 b1024_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1120_1280 : (i : ℕ) → (1120 ≤ i) → (i < 1280) → test i=true := check_join b1120_1184 b1184_1280
theorem b960_1280 : (i : ℕ) → (960 ≤ i) → (i < 1280) → test i=true := check_join b960_1120 b1120_1280
theorem b640_1280 : (i : ℕ) → (640 ≤ i) → (i < 1280) → test i=true := check_join b640_960 b960_1280
theorem b0_1280 : (i : ℕ) → (0 ≤ i) → (i < 1280) → test i=true := check_join b0_640 b640_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1280_1440 : (i : ℕ) → (1280 ≤ i) → (i < 1440) → test i=true := check_join b1280_1344 b1344_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1440_1600 : (i : ℕ) → (1440 ≤ i) → (i < 1600) → test i=true := check_join b1440_1504 b1504_1600
theorem b1280_1600 : (i : ℕ) → (1280 ≤ i) → (i < 1600) → test i=true := check_join b1280_1440 b1440_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1600_1760 : (i : ℕ) → (1600 ≤ i) → (i < 1760) → test i=true := check_join b1600_1664 b1664_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1760_1920 : (i : ℕ) → (1760 ≤ i) → (i < 1920) → test i=true := check_join b1760_1824 b1824_1920
theorem b1600_1920 : (i : ℕ) → (1600 ≤ i) → (i < 1920) → test i=true := check_join b1600_1760 b1760_1920
theorem b1280_1920 : (i : ℕ) → (1280 ≤ i) → (i < 1920) → test i=true := check_join b1280_1600 b1600_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1920_2080 : (i : ℕ) → (1920 ≤ i) → (i < 2080) → test i=true := check_join b1920_1984 b1984_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2080_2240 : (i : ℕ) → (2080 ≤ i) → (i < 2240) → test i=true := check_join b2080_2144 b2144_2240
theorem b1920_2240 : (i : ℕ) → (1920 ≤ i) → (i < 2240) → test i=true := check_join b1920_2080 b2080_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2304_2400 : (i : ℕ) → (2304 ≤ i) → (i < 2400) → test i=true := check_join b2304 b2336_2400
theorem b2240_2400 : (i : ℕ) → (2240 ≤ i) → (i < 2400) → test i=true := check_join b2240_2304 b2304_2400
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2496_2531 : (i : ℕ) → (2496 ≤ i) → (i < 2531) → test i=true := check_join b2496 b2528
theorem b2464_2531 : (i : ℕ) → (2464 ≤ i) → (i < 2531) → test i=true := check_join b2464 b2496_2531
theorem b2400_2531 : (i : ℕ) → (2400 ≤ i) → (i < 2531) → test i=true := check_join b2400_2464 b2464_2531
theorem b2240_2531 : (i : ℕ) → (2240 ≤ i) → (i < 2531) → test i=true := check_join b2240_2400 b2400_2531
theorem b1920_2531 : (i : ℕ) → (1920 ≤ i) → (i < 2531) → test i=true := check_join b1920_2240 b2240_2531
theorem b1280_2531 : (i : ℕ) → (1280 ≤ i) → (i < 2531) → test i=true := check_join b1280_1920 b1920_2531
theorem b0_2531 : (i : ℕ) → (0 ≤ i) → (i < 2531) → test i=true := check_join b0_1280 b1280_2531
theorem sound (i : ℕ) (h : i<2531) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2531 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom139264To143360
#print axioms FiroozCount.CensusAnchorFrom139264To143360.sound
