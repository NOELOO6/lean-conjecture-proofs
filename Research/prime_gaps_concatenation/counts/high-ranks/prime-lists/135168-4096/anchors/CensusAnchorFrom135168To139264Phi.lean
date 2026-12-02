import CensusAnchorFrom135168To139264Check0
import CensusAnchorFrom135168To139264Check1
import CensusAnchorFrom135168To139264Check2
import CensusAnchorFrom135168To139264Check3
import CensusAnchorFrom135168To139264Check4
import CensusAnchorFrom135168To139264Check5
import CensusAnchorFrom135168To139264Check6
import CensusAnchorFrom135168To139264Check7
import CensusAnchorFrom135168To139264Check8
import CensusAnchorFrom135168To139264Check9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom135168To139264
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
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b608_768 : (i : ℕ) → (608 ≤ i) → (i < 768) → test i=true := check_join b608_672 b672_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b768_928 : (i : ℕ) → (768 ≤ i) → (i < 928) → test i=true := check_join b768_832 b832_928
theorem b608_928 : (i : ℕ) → (608 ≤ i) → (i < 928) → test i=true := check_join b608_768 b768_928
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b928_1088 : (i : ℕ) → (928 ≤ i) → (i < 1088) → test i=true := check_join b928_992 b992_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1088_1248 : (i : ℕ) → (1088 ≤ i) → (i < 1248) → test i=true := check_join b1088_1152 b1152_1248
theorem b928_1248 : (i : ℕ) → (928 ≤ i) → (i < 1248) → test i=true := check_join b928_1088 b1088_1248
theorem b608_1248 : (i : ℕ) → (608 ≤ i) → (i < 1248) → test i=true := check_join b608_928 b928_1248
theorem b0_1248 : (i : ℕ) → (0 ≤ i) → (i < 1248) → test i=true := check_join b0_608 b608_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1376_1536 : (i : ℕ) → (1376 ≤ i) → (i < 1536) → test i=true := check_join b1376_1440 b1440_1536
theorem b1248_1536 : (i : ℕ) → (1248 ≤ i) → (i < 1536) → test i=true := check_join b1248_1376 b1376_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1536_1696 : (i : ℕ) → (1536 ≤ i) → (i < 1696) → test i=true := check_join b1536_1600 b1600_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1696_1856 : (i : ℕ) → (1696 ≤ i) → (i < 1856) → test i=true := check_join b1696_1760 b1760_1856
theorem b1536_1856 : (i : ℕ) → (1536 ≤ i) → (i < 1856) → test i=true := check_join b1536_1696 b1696_1856
theorem b1248_1856 : (i : ℕ) → (1248 ≤ i) → (i < 1856) → test i=true := check_join b1248_1536 b1536_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1856_2016 : (i : ℕ) → (1856 ≤ i) → (i < 2016) → test i=true := check_join b1856_1920 b1920_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2016_2176 : (i : ℕ) → (2016 ≤ i) → (i < 2176) → test i=true := check_join b2016_2080 b2080_2176
theorem b1856_2176 : (i : ℕ) → (1856 ≤ i) → (i < 2176) → test i=true := check_join b1856_2016 b2016_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2432_2481 : (i : ℕ) → (2432 ≤ i) → (i < 2481) → test i=true := check_join b2432 b2464
theorem b2400_2481 : (i : ℕ) → (2400 ≤ i) → (i < 2481) → test i=true := check_join b2400 b2432_2481
theorem b2336_2481 : (i : ℕ) → (2336 ≤ i) → (i < 2481) → test i=true := check_join b2336_2400 b2400_2481
theorem b2176_2481 : (i : ℕ) → (2176 ≤ i) → (i < 2481) → test i=true := check_join b2176_2336 b2336_2481
theorem b1856_2481 : (i : ℕ) → (1856 ≤ i) → (i < 2481) → test i=true := check_join b1856_2176 b2176_2481
theorem b1248_2481 : (i : ℕ) → (1248 ≤ i) → (i < 2481) → test i=true := check_join b1248_1856 b1856_2481
theorem b0_2481 : (i : ℕ) → (0 ≤ i) → (i < 2481) → test i=true := check_join b0_1248 b1248_2481
theorem sound (i : ℕ) (h : i<2481) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2481 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom135168To139264
#print axioms FiroozCount.CensusAnchorFrom135168To139264.sound
