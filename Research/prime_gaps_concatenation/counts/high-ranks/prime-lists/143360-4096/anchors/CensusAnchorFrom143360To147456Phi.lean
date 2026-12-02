import CensusAnchorFrom143360To147456Check0
import CensusAnchorFrom143360To147456Check1
import CensusAnchorFrom143360To147456Check2
import CensusAnchorFrom143360To147456Check3
import CensusAnchorFrom143360To147456Check4
import CensusAnchorFrom143360To147456Check5
import CensusAnchorFrom143360To147456Check6
import CensusAnchorFrom143360To147456Check7
import CensusAnchorFrom143360To147456Check8
import CensusAnchorFrom143360To147456Check9
import CensusAnchorFrom143360To147456Check10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom143360To147456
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
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1120_1312 : (i : ℕ) → (1120 ≤ i) → (i < 1312) → test i=true := check_join b1120_1216 b1216_1312
theorem b960_1312 : (i : ℕ) → (960 ≤ i) → (i < 1312) → test i=true := check_join b960_1120 b1120_1312
theorem b640_1312 : (i : ℕ) → (640 ≤ i) → (i < 1312) → test i=true := check_join b640_960 b960_1312
theorem b0_1312 : (i : ℕ) → (0 ≤ i) → (i < 1312) → test i=true := check_join b0_640 b640_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1312_1472 : (i : ℕ) → (1312 ≤ i) → (i < 1472) → test i=true := check_join b1312_1376 b1376_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1312_1632 : (i : ℕ) → (1312 ≤ i) → (i < 1632) → test i=true := check_join b1312_1472 b1472_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1632_1792 : (i : ℕ) → (1632 ≤ i) → (i < 1792) → test i=true := check_join b1632_1696 b1696_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1792_1952 : (i : ℕ) → (1792 ≤ i) → (i < 1952) → test i=true := check_join b1792_1856 b1856_1952
theorem b1632_1952 : (i : ℕ) → (1632 ≤ i) → (i < 1952) → test i=true := check_join b1632_1792 b1792_1952
theorem b1312_1952 : (i : ℕ) → (1312 ≤ i) → (i < 1952) → test i=true := check_join b1312_1632 b1632_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1952_2112 : (i : ℕ) → (1952 ≤ i) → (i < 2112) → test i=true := check_join b1952_2016 b2016_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2112_2272 : (i : ℕ) → (2112 ≤ i) → (i < 2272) → test i=true := check_join b2112_2176 b2176_2272
theorem b1952_2272 : (i : ℕ) → (1952 ≤ i) → (i < 2272) → test i=true := check_join b1952_2112 b2112_2272
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2272_2432 : (i : ℕ) → (2272 ≤ i) → (i < 2432) → test i=true := check_join b2272_2336 b2336_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2560_2602 : (i : ℕ) → (2560 ≤ i) → (i < 2602) → test i=true := check_join b2560 b2592
theorem b2528_2602 : (i : ℕ) → (2528 ≤ i) → (i < 2602) → test i=true := check_join b2528 b2560_2602
theorem b2432_2602 : (i : ℕ) → (2432 ≤ i) → (i < 2602) → test i=true := check_join b2432_2528 b2528_2602
theorem b2272_2602 : (i : ℕ) → (2272 ≤ i) → (i < 2602) → test i=true := check_join b2272_2432 b2432_2602
theorem b1952_2602 : (i : ℕ) → (1952 ≤ i) → (i < 2602) → test i=true := check_join b1952_2272 b2272_2602
theorem b1312_2602 : (i : ℕ) → (1312 ≤ i) → (i < 2602) → test i=true := check_join b1312_1952 b1952_2602
theorem b0_2602 : (i : ℕ) → (0 ≤ i) → (i < 2602) → test i=true := check_join b0_1312 b1312_2602
theorem sound (i : ℕ) (h : i<2602) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2602 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom143360To147456
#print axioms FiroozCount.CensusAnchorFrom143360To147456.sound
