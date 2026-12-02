import CensusAnchorFrom65536To69632Check0
import CensusAnchorFrom65536To69632Check1
import CensusAnchorFrom65536To69632Check2
import CensusAnchorFrom65536To69632Check3
import CensusAnchorFrom65536To69632Check4
import CensusAnchorFrom65536To69632Check5
import CensusAnchorFrom65536To69632Check6
import CensusAnchorFrom65536To69632Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom65536To69632
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b320_448 : (i : ℕ) → (320 ≤ i) → (i < 448) → test i=true := check_join b320_384 b384_448
theorem b224_448 : (i : ℕ) → (224 ≤ i) → (i < 448) → test i=true := check_join b224_320 b320_448
theorem b0_448 : (i : ℕ) → (0 ≤ i) → (i < 448) → test i=true := check_join b0_224 b224_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b448_672 : (i : ℕ) → (448 ≤ i) → (i < 672) → test i=true := check_join b448_544 b544_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b800_928 : (i : ℕ) → (800 ≤ i) → (i < 928) → test i=true := check_join b800_864 b864_928
theorem b672_928 : (i : ℕ) → (672 ≤ i) → (i < 928) → test i=true := check_join b672_800 b800_928
theorem b448_928 : (i : ℕ) → (448 ≤ i) → (i < 928) → test i=true := check_join b448_672 b672_928
theorem b0_928 : (i : ℕ) → (0 ≤ i) → (i < 928) → test i=true := check_join b0_448 b448_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1024_1152 : (i : ℕ) → (1024 ≤ i) → (i < 1152) → test i=true := check_join b1024_1088 b1088_1152
theorem b928_1152 : (i : ℕ) → (928 ≤ i) → (i < 1152) → test i=true := check_join b928_1024 b1024_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1152_1376 : (i : ℕ) → (1152 ≤ i) → (i < 1376) → test i=true := check_join b1152_1248 b1248_1376
theorem b928_1376 : (i : ℕ) → (928 ≤ i) → (i < 1376) → test i=true := check_join b928_1152 b1152_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1376_1600 : (i : ℕ) → (1376 ≤ i) → (i < 1600) → test i=true := check_join b1376_1472 b1472_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1836 : (i : ℕ) → (1792 ≤ i) → (i < 1836) → test i=true := check_join b1792 b1824
theorem b1728_1836 : (i : ℕ) → (1728 ≤ i) → (i < 1836) → test i=true := check_join b1728_1792 b1792_1836
theorem b1600_1836 : (i : ℕ) → (1600 ≤ i) → (i < 1836) → test i=true := check_join b1600_1728 b1728_1836
theorem b1376_1836 : (i : ℕ) → (1376 ≤ i) → (i < 1836) → test i=true := check_join b1376_1600 b1600_1836
theorem b928_1836 : (i : ℕ) → (928 ≤ i) → (i < 1836) → test i=true := check_join b928_1376 b1376_1836
theorem b0_1836 : (i : ℕ) → (0 ≤ i) → (i < 1836) → test i=true := check_join b0_928 b928_1836
theorem sound (i : ℕ) (h : i<1836) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1836 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom65536To69632
#print axioms FiroozCount.CensusAnchorFrom65536To69632.sound
