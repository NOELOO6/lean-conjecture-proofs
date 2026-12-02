import CensusAnchorFrom229376To233472Check0
import CensusAnchorFrom229376To233472Check1
import CensusAnchorFrom229376To233472Check2
import CensusAnchorFrom229376To233472Check3
import CensusAnchorFrom229376To233472Check4
import CensusAnchorFrom229376To233472Check5
import CensusAnchorFrom229376To233472Check6
import CensusAnchorFrom229376To233472Check7
import CensusAnchorFrom229376To233472Check8
import CensusAnchorFrom229376To233472Check9
import CensusAnchorFrom229376To233472Check10
import CensusAnchorFrom229376To233472Check11
import CensusAnchorFrom229376To233472Check12
import CensusAnchorFrom229376To233472Check13
import CensusAnchorFrom229376To233472Check14
import CensusAnchorFrom229376To233472Check15
import CensusAnchorFrom229376To233472Check16
import CensusAnchorFrom229376To233472Check17
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom229376To233472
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
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b544_800 : (i : ℕ) → (544 ≤ i) → (i < 800) → test i=true := check_join b544_672 b672_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b800_928 : (i : ℕ) → (800 ≤ i) → (i < 928) → test i=true := check_join b800_864 b864_928
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b928_1088 : (i : ℕ) → (928 ≤ i) → (i < 1088) → test i=true := check_join b928_992 b992_1088
theorem b800_1088 : (i : ℕ) → (800 ≤ i) → (i < 1088) → test i=true := check_join b800_928 b928_1088
theorem b544_1088 : (i : ℕ) → (544 ≤ i) → (i < 1088) → test i=true := check_join b544_800 b800_1088
theorem b0_1088 : (i : ℕ) → (0 ≤ i) → (i < 1088) → test i=true := check_join b0_544 b544_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1088_1344 : (i : ℕ) → (1088 ≤ i) → (i < 1344) → test i=true := check_join b1088_1216 b1216_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1344_1472 : (i : ℕ) → (1344 ≤ i) → (i < 1472) → test i=true := check_join b1344_1408 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1344_1632 : (i : ℕ) → (1344 ≤ i) → (i < 1632) → test i=true := check_join b1344_1472 b1472_1632
theorem b1088_1632 : (i : ℕ) → (1088 ≤ i) → (i < 1632) → test i=true := check_join b1088_1344 b1344_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1760_1920 : (i : ℕ) → (1760 ≤ i) → (i < 1920) → test i=true := check_join b1760_1824 b1824_1920
theorem b1632_1920 : (i : ℕ) → (1632 ≤ i) → (i < 1920) → test i=true := check_join b1632_1760 b1760_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1920_2048 : (i : ℕ) → (1920 ≤ i) → (i < 2048) → test i=true := check_join b1920_1984 b1984_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2048_2208 : (i : ℕ) → (2048 ≤ i) → (i < 2208) → test i=true := check_join b2048_2112 b2112_2208
theorem b1920_2208 : (i : ℕ) → (1920 ≤ i) → (i < 2208) → test i=true := check_join b1920_2048 b2048_2208
theorem b1632_2208 : (i : ℕ) → (1632 ≤ i) → (i < 2208) → test i=true := check_join b1632_1920 b1920_2208
theorem b1088_2208 : (i : ℕ) → (1088 ≤ i) → (i < 2208) → test i=true := check_join b1088_1632 b1632_2208
theorem b0_2208 : (i : ℕ) → (0 ≤ i) → (i < 2208) → test i=true := check_join b0_1088 b1088_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2208_2336 : (i : ℕ) → (2208 ≤ i) → (i < 2336) → test i=true := check_join b2208_2272 b2272_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2336_2464 : (i : ℕ) → (2336 ≤ i) → (i < 2464) → test i=true := check_join b2336_2400 b2400_2464
theorem b2208_2464 : (i : ℕ) → (2208 ≤ i) → (i < 2464) → test i=true := check_join b2208_2336 b2336_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2464_2592 : (i : ℕ) → (2464 ≤ i) → (i < 2592) → test i=true := check_join b2464_2528 b2528_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2592_2752 : (i : ℕ) → (2592 ≤ i) → (i < 2752) → test i=true := check_join b2592_2656 b2656_2752
theorem b2464_2752 : (i : ℕ) → (2464 ≤ i) → (i < 2752) → test i=true := check_join b2464_2592 b2592_2752
theorem b2208_2752 : (i : ℕ) → (2208 ≤ i) → (i < 2752) → test i=true := check_join b2208_2464 b2464_2752
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2752_2880 : (i : ℕ) → (2752 ≤ i) → (i < 2880) → test i=true := check_join b2752_2816 b2816_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2880_3008 : (i : ℕ) → (2880 ≤ i) → (i < 3008) → test i=true := check_join b2880_2944 b2944_3008
theorem b2752_3008 : (i : ℕ) → (2752 ≤ i) → (i < 3008) → test i=true := check_join b2752_2880 b2880_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3200_3296 : (i : ℕ) → (3200 ≤ i) → (i < 3296) → test i=true := check_join b3200 b3232_3296
theorem b3136_3296 : (i : ℕ) → (3136 ≤ i) → (i < 3296) → test i=true := check_join b3136_3200 b3200_3296
theorem b3008_3296 : (i : ℕ) → (3008 ≤ i) → (i < 3296) → test i=true := check_join b3008_3136 b3136_3296
theorem b2752_3296 : (i : ℕ) → (2752 ≤ i) → (i < 3296) → test i=true := check_join b2752_3008 b3008_3296
theorem b2208_3296 : (i : ℕ) → (2208 ≤ i) → (i < 3296) → test i=true := check_join b2208_2752 b2752_3296
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3296_3424 : (i : ℕ) → (3296 ≤ i) → (i < 3424) → test i=true := check_join b3296_3360 b3360_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3424_3552 : (i : ℕ) → (3424 ≤ i) → (i < 3552) → test i=true := check_join b3424_3488 b3488_3552
theorem b3296_3552 : (i : ℕ) → (3296 ≤ i) → (i < 3552) → test i=true := check_join b3296_3424 b3424_3552
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3552_3680 : (i : ℕ) → (3552 ≤ i) → (i < 3680) → test i=true := check_join b3552_3616 b3616_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3680_3840 : (i : ℕ) → (3680 ≤ i) → (i < 3840) → test i=true := check_join b3680_3744 b3744_3840
theorem b3552_3840 : (i : ℕ) → (3552 ≤ i) → (i < 3840) → test i=true := check_join b3552_3680 b3680_3840
theorem b3296_3840 : (i : ℕ) → (3296 ≤ i) → (i < 3840) → test i=true := check_join b3296_3552 b3552_3840
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3840_3968 : (i : ℕ) → (3840 ≤ i) → (i < 3968) → test i=true := check_join b3840_3904 b3904_3968
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b3968_4128 : (i : ℕ) → (3968 ≤ i) → (i < 4128) → test i=true := check_join b3968_4032 b4032_4128
theorem b3840_4128 : (i : ℕ) → (3840 ≤ i) → (i < 4128) → test i=true := check_join b3840_3968 b3968_4128
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4128_4256 : (i : ℕ) → (4128 ≤ i) → (i < 4256) → test i=true := check_join b4128_4192 b4192_4256
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4352_4387 : (i : ℕ) → (4352 ≤ i) → (i < 4387) → test i=true := check_join b4352 b4384
theorem b4320_4387 : (i : ℕ) → (4320 ≤ i) → (i < 4387) → test i=true := check_join b4320 b4352_4387
theorem b4256_4387 : (i : ℕ) → (4256 ≤ i) → (i < 4387) → test i=true := check_join b4256_4320 b4320_4387
theorem b4128_4387 : (i : ℕ) → (4128 ≤ i) → (i < 4387) → test i=true := check_join b4128_4256 b4256_4387
theorem b3840_4387 : (i : ℕ) → (3840 ≤ i) → (i < 4387) → test i=true := check_join b3840_4128 b4128_4387
theorem b3296_4387 : (i : ℕ) → (3296 ≤ i) → (i < 4387) → test i=true := check_join b3296_3840 b3840_4387
theorem b2208_4387 : (i : ℕ) → (2208 ≤ i) → (i < 4387) → test i=true := check_join b2208_3296 b3296_4387
theorem b0_4387 : (i : ℕ) → (0 ≤ i) → (i < 4387) → test i=true := check_join b0_2208 b2208_4387
theorem sound (i : ℕ) (h : i<4387) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4387 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom229376To233472
#print axioms FiroozCount.CensusAnchorFrom229376To233472.sound
