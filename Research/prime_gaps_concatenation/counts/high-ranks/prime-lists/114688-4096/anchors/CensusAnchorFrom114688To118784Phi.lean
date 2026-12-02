import CensusAnchorFrom114688To118784Check0
import CensusAnchorFrom114688To118784Check1
import CensusAnchorFrom114688To118784Check2
import CensusAnchorFrom114688To118784Check3
import CensusAnchorFrom114688To118784Check4
import CensusAnchorFrom114688To118784Check5
import CensusAnchorFrom114688To118784Check6
import CensusAnchorFrom114688To118784Check7
import CensusAnchorFrom114688To118784Check8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom114688To118784
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b192_256 : (i : ℕ) → (192 ≤ i) → (i < 256) → test i=true := check_join b192 b224
theorem b128_256 : (i : ℕ) → (128 ≤ i) → (i < 256) → test i=true := check_join b128_192 b192_256
theorem b0_256 : (i : ℕ) → (0 ≤ i) → (i < 256) → test i=true := check_join b0_128 b128_256
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b256_384 : (i : ℕ) → (256 ≤ i) → (i < 384) → test i=true := check_join b256_320 b320_384
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b384_544 : (i : ℕ) → (384 ≤ i) → (i < 544) → test i=true := check_join b384_448 b448_544
theorem b256_544 : (i : ℕ) → (256 ≤ i) → (i < 544) → test i=true := check_join b256_384 b384_544
theorem b0_544 : (i : ℕ) → (0 ≤ i) → (i < 544) → test i=true := check_join b0_256 b256_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b672_832 : (i : ℕ) → (672 ≤ i) → (i < 832) → test i=true := check_join b672_736 b736_832
theorem b544_832 : (i : ℕ) → (544 ≤ i) → (i < 832) → test i=true := check_join b544_672 b672_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b832_960 : (i : ℕ) → (832 ≤ i) → (i < 960) → test i=true := check_join b832_896 b896_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b960_1120 : (i : ℕ) → (960 ≤ i) → (i < 1120) → test i=true := check_join b960_1024 b1024_1120
theorem b832_1120 : (i : ℕ) → (832 ≤ i) → (i < 1120) → test i=true := check_join b832_960 b960_1120
theorem b544_1120 : (i : ℕ) → (544 ≤ i) → (i < 1120) → test i=true := check_join b544_832 b832_1120
theorem b0_1120 : (i : ℕ) → (0 ≤ i) → (i < 1120) → test i=true := check_join b0_544 b544_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1120_1248 : (i : ℕ) → (1120 ≤ i) → (i < 1248) → test i=true := check_join b1120_1184 b1184_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1248_1408 : (i : ℕ) → (1248 ≤ i) → (i < 1408) → test i=true := check_join b1248_1312 b1312_1408
theorem b1120_1408 : (i : ℕ) → (1120 ≤ i) → (i < 1408) → test i=true := check_join b1120_1248 b1248_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1408_1536 : (i : ℕ) → (1408 ≤ i) → (i < 1536) → test i=true := check_join b1408_1472 b1472_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1536_1696 : (i : ℕ) → (1536 ≤ i) → (i < 1696) → test i=true := check_join b1536_1600 b1600_1696
theorem b1408_1696 : (i : ℕ) → (1408 ≤ i) → (i < 1696) → test i=true := check_join b1408_1536 b1536_1696
theorem b1120_1696 : (i : ℕ) → (1120 ≤ i) → (i < 1696) → test i=true := check_join b1120_1408 b1408_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1824_1984 : (i : ℕ) → (1824 ≤ i) → (i < 1984) → test i=true := check_join b1824_1888 b1888_1984
theorem b1696_1984 : (i : ℕ) → (1696 ≤ i) → (i < 1984) → test i=true := check_join b1696_1824 b1824_1984
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b1984_2112 : (i : ℕ) → (1984 ≤ i) → (i < 2112) → test i=true := check_join b1984_2048 b2048_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2250 : (i : ℕ) → (2208 ≤ i) → (i < 2250) → test i=true := check_join b2208 b2240
theorem b2176_2250 : (i : ℕ) → (2176 ≤ i) → (i < 2250) → test i=true := check_join b2176 b2208_2250
theorem b2112_2250 : (i : ℕ) → (2112 ≤ i) → (i < 2250) → test i=true := check_join b2112_2176 b2176_2250
theorem b1984_2250 : (i : ℕ) → (1984 ≤ i) → (i < 2250) → test i=true := check_join b1984_2112 b2112_2250
theorem b1696_2250 : (i : ℕ) → (1696 ≤ i) → (i < 2250) → test i=true := check_join b1696_1984 b1984_2250
theorem b1120_2250 : (i : ℕ) → (1120 ≤ i) → (i < 2250) → test i=true := check_join b1120_1696 b1696_2250
theorem b0_2250 : (i : ℕ) → (0 ≤ i) → (i < 2250) → test i=true := check_join b0_1120 b1120_2250
theorem sound (i : ℕ) (h : i<2250) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2250 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom114688To118784
#print axioms FiroozCount.CensusAnchorFrom114688To118784.sound
