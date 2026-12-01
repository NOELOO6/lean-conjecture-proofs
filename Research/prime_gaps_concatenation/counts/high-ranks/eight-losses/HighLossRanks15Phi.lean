import HighLossRanks15Check0
import HighLossRanks15Check1
import HighLossRanks15Check2
import HighLossRanks15Check3
import HighLossRanks15Check4
import HighLossRanks15Check5
import HighLossRanks15Check6
import HighLossRanks15Check7
import HighLossRanks15Check8
import HighLossRanks15Check9
import HighLossRanks15Check10
import HighLossRanks15Check11
import HighLossRanks15Check12
import HighLossRanks15Check13
import HighLossRanks15Check14
import HighLossRanks15Check15
import HighLossRanks15Check16
import HighLossRanks15Check17
import HighLossRanks15Check18
import HighLossRanks15Check19
import HighLossRanks15Check20
import HighLossRanks15Check21
import HighLossRanks15Check22
import HighLossRanks15Check23
import HighLossRanks15Check24
import HighLossRanks15Check25
import HighLossRanks15Check26
import HighLossRanks15Check27
import HighLossRanks15Check28
import HighLossRanks15Check29
import HighLossRanks15Check30
import HighLossRanks15Check31
import HighLossRanks15Check32
import HighLossRanks15Check33
import HighLossRanks15Check34
import HighLossRanks15Check35
import HighLossRanks15Check36
import HighLossRanks15Check37
import HighLossRanks15Check38
import HighLossRanks15Check39
import HighLossRanks15Check40
import HighLossRanks15Check41
import HighLossRanks15Check42
import HighLossRanks15Check43
import HighLossRanks15Check44
import HighLossRanks15Check45
import HighLossRanks15Check46
import HighLossRanks15Check47
import HighLossRanks15Check48
import HighLossRanks15Check49
import HighLossRanks15Check50
import HighLossRanks15Check51
import HighLossRanks15Check52
import HighLossRanks15Check53
import HighLossRanks15Check54
import HighLossRanks15Check55
import HighLossRanks15Check56
import HighLossRanks15Check57
import HighLossRanks15Check58
import HighLossRanks15Check59
import HighLossRanks15Check60
import HighLossRanks15Check61
import HighLossRanks15Check62
import HighLossRanks15Check63
import HighLossRanks15Check64
import HighLossRanks15Check65
import HighLossRanks15Check66
import HighLossRanks15Check67
import HighLossRanks15Check68
import HighLossRanks15Check69
import HighLossRanks15Check70
import HighLossRanks15Check71
import HighLossRanks15Check72
import HighLossRanks15Check73
import HighLossRanks15Check74
import HighLossRanks15Check75
import HighLossRanks15Check76
import HighLossRanks15Check77
import HighLossRanks15Check78
import HighLossRanks15Check79
import HighLossRanks15Check80
import HighLossRanks15Check81
import HighLossRanks15Check82
import HighLossRanks15Check83
import HighLossRanks15Check84
import HighLossRanks15Check85
import HighLossRanks15Check86
import HighLossRanks15Check87
import HighLossRanks15Check88
import HighLossRanks15Check89
import HighLossRanks15Check90
import HighLossRanks15Check91
import HighLossRanks15Check92
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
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
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2208_2368 : (i : ℕ) → (2208 ≤ i) → (i < 2368) → test i=true := check_join b2208_2272 b2272_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2368_2560 : (i : ℕ) → (2368 ≤ i) → (i < 2560) → test i=true := check_join b2368_2464 b2464_2560
theorem b2208_2560 : (i : ℕ) → (2208 ≤ i) → (i < 2560) → test i=true := check_join b2208_2368 b2368_2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2560_2752 : (i : ℕ) → (2560 ≤ i) → (i < 2752) → test i=true := check_join b2560_2656 b2656_2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2752_2848 : (i : ℕ) → (2752 ≤ i) → (i < 2848) → test i=true := check_join b2752 b2784_2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2752_2944 : (i : ℕ) → (2752 ≤ i) → (i < 2944) → test i=true := check_join b2752_2848 b2848_2944
theorem b2560_2944 : (i : ℕ) → (2560 ≤ i) → (i < 2944) → test i=true := check_join b2560_2752 b2752_2944
theorem b2208_2944 : (i : ℕ) → (2208 ≤ i) → (i < 2944) → test i=true := check_join b2208_2560 b2560_2944
theorem b1472_2944 : (i : ℕ) → (1472 ≤ i) → (i < 2944) → test i=true := check_join b1472_2208 b2208_2944
theorem b0_2944 : (i : ℕ) → (0 ≤ i) → (i < 2944) → test i=true := check_join b0_1472 b1472_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b2944_3104 : (i : ℕ) → (2944 ≤ i) → (i < 3104) → test i=true := check_join b2944_3008 b3008_3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3104_3200 : (i : ℕ) → (3104 ≤ i) → (i < 3200) → test i=true := check_join b3104 b3136_3200
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3200_3296 : (i : ℕ) → (3200 ≤ i) → (i < 3296) → test i=true := check_join b3200 b3232_3296
theorem b3104_3296 : (i : ℕ) → (3104 ≤ i) → (i < 3296) → test i=true := check_join b3104_3200 b3200_3296
theorem b2944_3296 : (i : ℕ) → (2944 ≤ i) → (i < 3296) → test i=true := check_join b2944_3104 b3104_3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3296_3392 : (i : ℕ) → (3296 ≤ i) → (i < 3392) → test i=true := check_join b3296 b3328_3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3392_3488 : (i : ℕ) → (3392 ≤ i) → (i < 3488) → test i=true := check_join b3392 b3424_3488
theorem b3296_3488 : (i : ℕ) → (3296 ≤ i) → (i < 3488) → test i=true := check_join b3296_3392 b3392_3488
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3488_3584 : (i : ℕ) → (3488 ≤ i) → (i < 3584) → test i=true := check_join b3488 b3520_3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3584_3680 : (i : ℕ) → (3584 ≤ i) → (i < 3680) → test i=true := check_join b3584 b3616_3680
theorem b3488_3680 : (i : ℕ) → (3488 ≤ i) → (i < 3680) → test i=true := check_join b3488_3584 b3584_3680
theorem b3296_3680 : (i : ℕ) → (3296 ≤ i) → (i < 3680) → test i=true := check_join b3296_3488 b3488_3680
theorem b2944_3680 : (i : ℕ) → (2944 ≤ i) → (i < 3680) → test i=true := check_join b2944_3296 b3296_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3680_3840 : (i : ℕ) → (3680 ≤ i) → (i < 3840) → test i=true := check_join b3680_3744 b3744_3840
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3840_3936 : (i : ℕ) → (3840 ≤ i) → (i < 3936) → test i=true := check_join b3840 b3872_3936
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3936_4032 : (i : ℕ) → (3936 ≤ i) → (i < 4032) → test i=true := check_join b3936 b3968_4032
theorem b3840_4032 : (i : ℕ) → (3840 ≤ i) → (i < 4032) → test i=true := check_join b3840_3936 b3936_4032
theorem b3680_4032 : (i : ℕ) → (3680 ≤ i) → (i < 4032) → test i=true := check_join b3680_3840 b3840_4032
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4128_4224 : (i : ℕ) → (4128 ≤ i) → (i < 4224) → test i=true := check_join b4128 b4160_4224
theorem b4032_4224 : (i : ℕ) → (4032 ≤ i) → (i < 4224) → test i=true := check_join b4032_4128 b4128_4224
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4224_4320 : (i : ℕ) → (4224 ≤ i) → (i < 4320) → test i=true := check_join b4224 b4256_4320
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4320_4416 : (i : ℕ) → (4320 ≤ i) → (i < 4416) → test i=true := check_join b4320 b4352_4416
theorem b4224_4416 : (i : ℕ) → (4224 ≤ i) → (i < 4416) → test i=true := check_join b4224_4320 b4320_4416
theorem b4032_4416 : (i : ℕ) → (4032 ≤ i) → (i < 4416) → test i=true := check_join b4032_4224 b4224_4416
theorem b3680_4416 : (i : ℕ) → (3680 ≤ i) → (i < 4416) → test i=true := check_join b3680_4032 b4032_4416
theorem b2944_4416 : (i : ℕ) → (2944 ≤ i) → (i < 4416) → test i=true := check_join b2944_3680 b3680_4416
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4480_4576 : (i : ℕ) → (4480 ≤ i) → (i < 4576) → test i=true := check_join b4480 b4512_4576
theorem b4416_4576 : (i : ℕ) → (4416 ≤ i) → (i < 4576) → test i=true := check_join b4416_4480 b4480_4576
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4576_4672 : (i : ℕ) → (4576 ≤ i) → (i < 4672) → test i=true := check_join b4576 b4608_4672
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4672_4768 : (i : ℕ) → (4672 ≤ i) → (i < 4768) → test i=true := check_join b4672 b4704_4768
theorem b4576_4768 : (i : ℕ) → (4576 ≤ i) → (i < 4768) → test i=true := check_join b4576_4672 b4672_4768
theorem b4416_4768 : (i : ℕ) → (4416 ≤ i) → (i < 4768) → test i=true := check_join b4416_4576 b4576_4768
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4768_4864 : (i : ℕ) → (4768 ≤ i) → (i < 4864) → test i=true := check_join b4768 b4800_4864
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4864_4960 : (i : ℕ) → (4864 ≤ i) → (i < 4960) → test i=true := check_join b4864 b4896_4960
theorem b4768_4960 : (i : ℕ) → (4768 ≤ i) → (i < 4960) → test i=true := check_join b4768_4864 b4864_4960
theorem b4992_5056 : (i : ℕ) → (4992 ≤ i) → (i < 5056) → test i=true := check_join b4992 b5024
theorem b4960_5056 : (i : ℕ) → (4960 ≤ i) → (i < 5056) → test i=true := check_join b4960 b4992_5056
theorem b5088_5152 : (i : ℕ) → (5088 ≤ i) → (i < 5152) → test i=true := check_join b5088 b5120
theorem b5056_5152 : (i : ℕ) → (5056 ≤ i) → (i < 5152) → test i=true := check_join b5056 b5088_5152
theorem b4960_5152 : (i : ℕ) → (4960 ≤ i) → (i < 5152) → test i=true := check_join b4960_5056 b5056_5152
theorem b4768_5152 : (i : ℕ) → (4768 ≤ i) → (i < 5152) → test i=true := check_join b4768_4960 b4960_5152
theorem b4416_5152 : (i : ℕ) → (4416 ≤ i) → (i < 5152) → test i=true := check_join b4416_4768 b4768_5152
theorem b5152_5216 : (i : ℕ) → (5152 ≤ i) → (i < 5216) → test i=true := check_join b5152 b5184
theorem b5248_5312 : (i : ℕ) → (5248 ≤ i) → (i < 5312) → test i=true := check_join b5248 b5280
theorem b5216_5312 : (i : ℕ) → (5216 ≤ i) → (i < 5312) → test i=true := check_join b5216 b5248_5312
theorem b5152_5312 : (i : ℕ) → (5152 ≤ i) → (i < 5312) → test i=true := check_join b5152_5216 b5216_5312
theorem b5344_5408 : (i : ℕ) → (5344 ≤ i) → (i < 5408) → test i=true := check_join b5344 b5376
theorem b5312_5408 : (i : ℕ) → (5312 ≤ i) → (i < 5408) → test i=true := check_join b5312 b5344_5408
theorem b5440_5504 : (i : ℕ) → (5440 ≤ i) → (i < 5504) → test i=true := check_join b5440 b5472
theorem b5408_5504 : (i : ℕ) → (5408 ≤ i) → (i < 5504) → test i=true := check_join b5408 b5440_5504
theorem b5312_5504 : (i : ℕ) → (5312 ≤ i) → (i < 5504) → test i=true := check_join b5312_5408 b5408_5504
theorem b5152_5504 : (i : ℕ) → (5152 ≤ i) → (i < 5504) → test i=true := check_join b5152_5312 b5312_5504
theorem b5536_5600 : (i : ℕ) → (5536 ≤ i) → (i < 5600) → test i=true := check_join b5536 b5568
theorem b5504_5600 : (i : ℕ) → (5504 ≤ i) → (i < 5600) → test i=true := check_join b5504 b5536_5600
theorem b5632_5696 : (i : ℕ) → (5632 ≤ i) → (i < 5696) → test i=true := check_join b5632 b5664
theorem b5600_5696 : (i : ℕ) → (5600 ≤ i) → (i < 5696) → test i=true := check_join b5600 b5632_5696
theorem b5504_5696 : (i : ℕ) → (5504 ≤ i) → (i < 5696) → test i=true := check_join b5504_5600 b5600_5696
theorem b5728_5792 : (i : ℕ) → (5728 ≤ i) → (i < 5792) → test i=true := check_join b5728 b5760
theorem b5696_5792 : (i : ℕ) → (5696 ≤ i) → (i < 5792) → test i=true := check_join b5696 b5728_5792
theorem b5824_5888 : (i : ℕ) → (5824 ≤ i) → (i < 5888) → test i=true := check_join b5824 b5856
theorem b5792_5888 : (i : ℕ) → (5792 ≤ i) → (i < 5888) → test i=true := check_join b5792 b5824_5888
theorem b5696_5888 : (i : ℕ) → (5696 ≤ i) → (i < 5888) → test i=true := check_join b5696_5792 b5792_5888
theorem b5504_5888 : (i : ℕ) → (5504 ≤ i) → (i < 5888) → test i=true := check_join b5504_5696 b5696_5888
theorem b5152_5888 : (i : ℕ) → (5152 ≤ i) → (i < 5888) → test i=true := check_join b5152_5504 b5504_5888
theorem b4416_5888 : (i : ℕ) → (4416 ≤ i) → (i < 5888) → test i=true := check_join b4416_5152 b5152_5888
theorem b2944_5888 : (i : ℕ) → (2944 ≤ i) → (i < 5888) → test i=true := check_join b2944_4416 b4416_5888
theorem b0_5888 : (i : ℕ) → (0 ≤ i) → (i < 5888) → test i=true := check_join b0_2944 b2944_5888
theorem b5888_5952 : (i : ℕ) → (5888 ≤ i) → (i < 5952) → test i=true := check_join b5888 b5920
theorem b5984_6048 : (i : ℕ) → (5984 ≤ i) → (i < 6048) → test i=true := check_join b5984 b6016
theorem b5952_6048 : (i : ℕ) → (5952 ≤ i) → (i < 6048) → test i=true := check_join b5952 b5984_6048
theorem b5888_6048 : (i : ℕ) → (5888 ≤ i) → (i < 6048) → test i=true := check_join b5888_5952 b5952_6048
theorem b6080_6144 : (i : ℕ) → (6080 ≤ i) → (i < 6144) → test i=true := check_join b6080 b6112
theorem b6048_6144 : (i : ℕ) → (6048 ≤ i) → (i < 6144) → test i=true := check_join b6048 b6080_6144
theorem b6176_6240 : (i : ℕ) → (6176 ≤ i) → (i < 6240) → test i=true := check_join b6176 b6208
theorem b6144_6240 : (i : ℕ) → (6144 ≤ i) → (i < 6240) → test i=true := check_join b6144 b6176_6240
theorem b6048_6240 : (i : ℕ) → (6048 ≤ i) → (i < 6240) → test i=true := check_join b6048_6144 b6144_6240
theorem b5888_6240 : (i : ℕ) → (5888 ≤ i) → (i < 6240) → test i=true := check_join b5888_6048 b6048_6240
theorem b6272_6336 : (i : ℕ) → (6272 ≤ i) → (i < 6336) → test i=true := check_join b6272 b6304
theorem b6240_6336 : (i : ℕ) → (6240 ≤ i) → (i < 6336) → test i=true := check_join b6240 b6272_6336
theorem b6368_6432 : (i : ℕ) → (6368 ≤ i) → (i < 6432) → test i=true := check_join b6368 b6400
theorem b6336_6432 : (i : ℕ) → (6336 ≤ i) → (i < 6432) → test i=true := check_join b6336 b6368_6432
theorem b6240_6432 : (i : ℕ) → (6240 ≤ i) → (i < 6432) → test i=true := check_join b6240_6336 b6336_6432
theorem b6464_6528 : (i : ℕ) → (6464 ≤ i) → (i < 6528) → test i=true := check_join b6464 b6496
theorem b6432_6528 : (i : ℕ) → (6432 ≤ i) → (i < 6528) → test i=true := check_join b6432 b6464_6528
theorem b6560_6624 : (i : ℕ) → (6560 ≤ i) → (i < 6624) → test i=true := check_join b6560 b6592
theorem b6528_6624 : (i : ℕ) → (6528 ≤ i) → (i < 6624) → test i=true := check_join b6528 b6560_6624
theorem b6432_6624 : (i : ℕ) → (6432 ≤ i) → (i < 6624) → test i=true := check_join b6432_6528 b6528_6624
theorem b6240_6624 : (i : ℕ) → (6240 ≤ i) → (i < 6624) → test i=true := check_join b6240_6432 b6432_6624
theorem b5888_6624 : (i : ℕ) → (5888 ≤ i) → (i < 6624) → test i=true := check_join b5888_6240 b6240_6624
theorem b6624_6688 : (i : ℕ) → (6624 ≤ i) → (i < 6688) → test i=true := check_join b6624 b6656
theorem b6720_6784 : (i : ℕ) → (6720 ≤ i) → (i < 6784) → test i=true := check_join b6720 b6752
theorem b6688_6784 : (i : ℕ) → (6688 ≤ i) → (i < 6784) → test i=true := check_join b6688 b6720_6784
theorem b6624_6784 : (i : ℕ) → (6624 ≤ i) → (i < 6784) → test i=true := check_join b6624_6688 b6688_6784
theorem b6816_6880 : (i : ℕ) → (6816 ≤ i) → (i < 6880) → test i=true := check_join b6816 b6848
theorem b6784_6880 : (i : ℕ) → (6784 ≤ i) → (i < 6880) → test i=true := check_join b6784 b6816_6880
theorem b6912_6976 : (i : ℕ) → (6912 ≤ i) → (i < 6976) → test i=true := check_join b6912 b6944
theorem b6880_6976 : (i : ℕ) → (6880 ≤ i) → (i < 6976) → test i=true := check_join b6880 b6912_6976
theorem b6784_6976 : (i : ℕ) → (6784 ≤ i) → (i < 6976) → test i=true := check_join b6784_6880 b6880_6976
theorem b6624_6976 : (i : ℕ) → (6624 ≤ i) → (i < 6976) → test i=true := check_join b6624_6784 b6784_6976
theorem b7008_7072 : (i : ℕ) → (7008 ≤ i) → (i < 7072) → test i=true := check_join b7008 b7040
theorem b6976_7072 : (i : ℕ) → (6976 ≤ i) → (i < 7072) → test i=true := check_join b6976 b7008_7072
theorem b7104_7168 : (i : ℕ) → (7104 ≤ i) → (i < 7168) → test i=true := check_join b7104 b7136
theorem b7072_7168 : (i : ℕ) → (7072 ≤ i) → (i < 7168) → test i=true := check_join b7072 b7104_7168
theorem b6976_7168 : (i : ℕ) → (6976 ≤ i) → (i < 7168) → test i=true := check_join b6976_7072 b7072_7168
theorem b7200_7264 : (i : ℕ) → (7200 ≤ i) → (i < 7264) → test i=true := check_join b7200 b7232
theorem b7168_7264 : (i : ℕ) → (7168 ≤ i) → (i < 7264) → test i=true := check_join b7168 b7200_7264
theorem b7296_7360 : (i : ℕ) → (7296 ≤ i) → (i < 7360) → test i=true := check_join b7296 b7328
theorem b7264_7360 : (i : ℕ) → (7264 ≤ i) → (i < 7360) → test i=true := check_join b7264 b7296_7360
theorem b7168_7360 : (i : ℕ) → (7168 ≤ i) → (i < 7360) → test i=true := check_join b7168_7264 b7264_7360
theorem b6976_7360 : (i : ℕ) → (6976 ≤ i) → (i < 7360) → test i=true := check_join b6976_7168 b7168_7360
theorem b6624_7360 : (i : ℕ) → (6624 ≤ i) → (i < 7360) → test i=true := check_join b6624_6976 b6976_7360
theorem b5888_7360 : (i : ℕ) → (5888 ≤ i) → (i < 7360) → test i=true := check_join b5888_6624 b6624_7360
theorem b7360_7424 : (i : ℕ) → (7360 ≤ i) → (i < 7424) → test i=true := check_join b7360 b7392
theorem b7456_7520 : (i : ℕ) → (7456 ≤ i) → (i < 7520) → test i=true := check_join b7456 b7488
theorem b7424_7520 : (i : ℕ) → (7424 ≤ i) → (i < 7520) → test i=true := check_join b7424 b7456_7520
theorem b7360_7520 : (i : ℕ) → (7360 ≤ i) → (i < 7520) → test i=true := check_join b7360_7424 b7424_7520
theorem b7552_7616 : (i : ℕ) → (7552 ≤ i) → (i < 7616) → test i=true := check_join b7552 b7584
theorem b7520_7616 : (i : ℕ) → (7520 ≤ i) → (i < 7616) → test i=true := check_join b7520 b7552_7616
theorem b7648_7712 : (i : ℕ) → (7648 ≤ i) → (i < 7712) → test i=true := check_join b7648 b7680
theorem b7616_7712 : (i : ℕ) → (7616 ≤ i) → (i < 7712) → test i=true := check_join b7616 b7648_7712
theorem b7520_7712 : (i : ℕ) → (7520 ≤ i) → (i < 7712) → test i=true := check_join b7520_7616 b7616_7712
theorem b7360_7712 : (i : ℕ) → (7360 ≤ i) → (i < 7712) → test i=true := check_join b7360_7520 b7520_7712
theorem b7744_7808 : (i : ℕ) → (7744 ≤ i) → (i < 7808) → test i=true := check_join b7744 b7776
theorem b7712_7808 : (i : ℕ) → (7712 ≤ i) → (i < 7808) → test i=true := check_join b7712 b7744_7808
theorem b7840_7904 : (i : ℕ) → (7840 ≤ i) → (i < 7904) → test i=true := check_join b7840 b7872
theorem b7808_7904 : (i : ℕ) → (7808 ≤ i) → (i < 7904) → test i=true := check_join b7808 b7840_7904
theorem b7712_7904 : (i : ℕ) → (7712 ≤ i) → (i < 7904) → test i=true := check_join b7712_7808 b7808_7904
theorem b7936_8000 : (i : ℕ) → (7936 ≤ i) → (i < 8000) → test i=true := check_join b7936 b7968
theorem b7904_8000 : (i : ℕ) → (7904 ≤ i) → (i < 8000) → test i=true := check_join b7904 b7936_8000
theorem b8032_8096 : (i : ℕ) → (8032 ≤ i) → (i < 8096) → test i=true := check_join b8032 b8064
theorem b8000_8096 : (i : ℕ) → (8000 ≤ i) → (i < 8096) → test i=true := check_join b8000 b8032_8096
theorem b7904_8096 : (i : ℕ) → (7904 ≤ i) → (i < 8096) → test i=true := check_join b7904_8000 b8000_8096
theorem b7712_8096 : (i : ℕ) → (7712 ≤ i) → (i < 8096) → test i=true := check_join b7712_7904 b7904_8096
theorem b7360_8096 : (i : ℕ) → (7360 ≤ i) → (i < 8096) → test i=true := check_join b7360_7712 b7712_8096
theorem b8096_8160 : (i : ℕ) → (8096 ≤ i) → (i < 8160) → test i=true := check_join b8096 b8128
theorem b8192_8256 : (i : ℕ) → (8192 ≤ i) → (i < 8256) → test i=true := check_join b8192 b8224
theorem b8160_8256 : (i : ℕ) → (8160 ≤ i) → (i < 8256) → test i=true := check_join b8160 b8192_8256
theorem b8096_8256 : (i : ℕ) → (8096 ≤ i) → (i < 8256) → test i=true := check_join b8096_8160 b8160_8256
theorem b8288_8352 : (i : ℕ) → (8288 ≤ i) → (i < 8352) → test i=true := check_join b8288 b8320
theorem b8256_8352 : (i : ℕ) → (8256 ≤ i) → (i < 8352) → test i=true := check_join b8256 b8288_8352
theorem b8384_8448 : (i : ℕ) → (8384 ≤ i) → (i < 8448) → test i=true := check_join b8384 b8416
theorem b8352_8448 : (i : ℕ) → (8352 ≤ i) → (i < 8448) → test i=true := check_join b8352 b8384_8448
theorem b8256_8448 : (i : ℕ) → (8256 ≤ i) → (i < 8448) → test i=true := check_join b8256_8352 b8352_8448
theorem b8096_8448 : (i : ℕ) → (8096 ≤ i) → (i < 8448) → test i=true := check_join b8096_8256 b8256_8448
theorem b8480_8544 : (i : ℕ) → (8480 ≤ i) → (i < 8544) → test i=true := check_join b8480 b8512
theorem b8448_8544 : (i : ℕ) → (8448 ≤ i) → (i < 8544) → test i=true := check_join b8448 b8480_8544
theorem b8576_8640 : (i : ℕ) → (8576 ≤ i) → (i < 8640) → test i=true := check_join b8576 b8608
theorem b8544_8640 : (i : ℕ) → (8544 ≤ i) → (i < 8640) → test i=true := check_join b8544 b8576_8640
theorem b8448_8640 : (i : ℕ) → (8448 ≤ i) → (i < 8640) → test i=true := check_join b8448_8544 b8544_8640
theorem b8672_8736 : (i : ℕ) → (8672 ≤ i) → (i < 8736) → test i=true := check_join b8672 b8704
theorem b8640_8736 : (i : ℕ) → (8640 ≤ i) → (i < 8736) → test i=true := check_join b8640 b8672_8736
theorem b8768_8832 : (i : ℕ) → (8768 ≤ i) → (i < 8832) → test i=true := check_join b8768 b8800
theorem b8736_8832 : (i : ℕ) → (8736 ≤ i) → (i < 8832) → test i=true := check_join b8736 b8768_8832
theorem b8640_8832 : (i : ℕ) → (8640 ≤ i) → (i < 8832) → test i=true := check_join b8640_8736 b8736_8832
theorem b8448_8832 : (i : ℕ) → (8448 ≤ i) → (i < 8832) → test i=true := check_join b8448_8640 b8640_8832
theorem b8096_8832 : (i : ℕ) → (8096 ≤ i) → (i < 8832) → test i=true := check_join b8096_8448 b8448_8832
theorem b7360_8832 : (i : ℕ) → (7360 ≤ i) → (i < 8832) → test i=true := check_join b7360_8096 b8096_8832
theorem b5888_8832 : (i : ℕ) → (5888 ≤ i) → (i < 8832) → test i=true := check_join b5888_7360 b7360_8832
theorem b8832_8896 : (i : ℕ) → (8832 ≤ i) → (i < 8896) → test i=true := check_join b8832 b8864
theorem b8928_8992 : (i : ℕ) → (8928 ≤ i) → (i < 8992) → test i=true := check_join b8928 b8960
theorem b8896_8992 : (i : ℕ) → (8896 ≤ i) → (i < 8992) → test i=true := check_join b8896 b8928_8992
theorem b8832_8992 : (i : ℕ) → (8832 ≤ i) → (i < 8992) → test i=true := check_join b8832_8896 b8896_8992
theorem b9024_9088 : (i : ℕ) → (9024 ≤ i) → (i < 9088) → test i=true := check_join b9024 b9056
theorem b8992_9088 : (i : ℕ) → (8992 ≤ i) → (i < 9088) → test i=true := check_join b8992 b9024_9088
theorem b9120_9184 : (i : ℕ) → (9120 ≤ i) → (i < 9184) → test i=true := check_join b9120 b9152
theorem b9088_9184 : (i : ℕ) → (9088 ≤ i) → (i < 9184) → test i=true := check_join b9088 b9120_9184
theorem b8992_9184 : (i : ℕ) → (8992 ≤ i) → (i < 9184) → test i=true := check_join b8992_9088 b9088_9184
theorem b8832_9184 : (i : ℕ) → (8832 ≤ i) → (i < 9184) → test i=true := check_join b8832_8992 b8992_9184
theorem b9216_9280 : (i : ℕ) → (9216 ≤ i) → (i < 9280) → test i=true := check_join b9216 b9248
theorem b9184_9280 : (i : ℕ) → (9184 ≤ i) → (i < 9280) → test i=true := check_join b9184 b9216_9280
theorem b9312_9376 : (i : ℕ) → (9312 ≤ i) → (i < 9376) → test i=true := check_join b9312 b9344
theorem b9280_9376 : (i : ℕ) → (9280 ≤ i) → (i < 9376) → test i=true := check_join b9280 b9312_9376
theorem b9184_9376 : (i : ℕ) → (9184 ≤ i) → (i < 9376) → test i=true := check_join b9184_9280 b9280_9376
theorem b9408_9472 : (i : ℕ) → (9408 ≤ i) → (i < 9472) → test i=true := check_join b9408 b9440
theorem b9376_9472 : (i : ℕ) → (9376 ≤ i) → (i < 9472) → test i=true := check_join b9376 b9408_9472
theorem b9504_9568 : (i : ℕ) → (9504 ≤ i) → (i < 9568) → test i=true := check_join b9504 b9536
theorem b9472_9568 : (i : ℕ) → (9472 ≤ i) → (i < 9568) → test i=true := check_join b9472 b9504_9568
theorem b9376_9568 : (i : ℕ) → (9376 ≤ i) → (i < 9568) → test i=true := check_join b9376_9472 b9472_9568
theorem b9184_9568 : (i : ℕ) → (9184 ≤ i) → (i < 9568) → test i=true := check_join b9184_9376 b9376_9568
theorem b8832_9568 : (i : ℕ) → (8832 ≤ i) → (i < 9568) → test i=true := check_join b8832_9184 b9184_9568
theorem b9568_9632 : (i : ℕ) → (9568 ≤ i) → (i < 9632) → test i=true := check_join b9568 b9600
theorem b9664_9728 : (i : ℕ) → (9664 ≤ i) → (i < 9728) → test i=true := check_join b9664 b9696
theorem b9632_9728 : (i : ℕ) → (9632 ≤ i) → (i < 9728) → test i=true := check_join b9632 b9664_9728
theorem b9568_9728 : (i : ℕ) → (9568 ≤ i) → (i < 9728) → test i=true := check_join b9568_9632 b9632_9728
theorem b9760_9824 : (i : ℕ) → (9760 ≤ i) → (i < 9824) → test i=true := check_join b9760 b9792
theorem b9728_9824 : (i : ℕ) → (9728 ≤ i) → (i < 9824) → test i=true := check_join b9728 b9760_9824
theorem b9856_9920 : (i : ℕ) → (9856 ≤ i) → (i < 9920) → test i=true := check_join b9856 b9888
theorem b9824_9920 : (i : ℕ) → (9824 ≤ i) → (i < 9920) → test i=true := check_join b9824 b9856_9920
theorem b9728_9920 : (i : ℕ) → (9728 ≤ i) → (i < 9920) → test i=true := check_join b9728_9824 b9824_9920
theorem b9568_9920 : (i : ℕ) → (9568 ≤ i) → (i < 9920) → test i=true := check_join b9568_9728 b9728_9920
theorem b9952_10016 : (i : ℕ) → (9952 ≤ i) → (i < 10016) → test i=true := check_join b9952 b9984
theorem b9920_10016 : (i : ℕ) → (9920 ≤ i) → (i < 10016) → test i=true := check_join b9920 b9952_10016
theorem b10048_10112 : (i : ℕ) → (10048 ≤ i) → (i < 10112) → test i=true := check_join b10048 b10080
theorem b10016_10112 : (i : ℕ) → (10016 ≤ i) → (i < 10112) → test i=true := check_join b10016 b10048_10112
theorem b9920_10112 : (i : ℕ) → (9920 ≤ i) → (i < 10112) → test i=true := check_join b9920_10016 b10016_10112
theorem b10144_10208 : (i : ℕ) → (10144 ≤ i) → (i < 10208) → test i=true := check_join b10144 b10176
theorem b10112_10208 : (i : ℕ) → (10112 ≤ i) → (i < 10208) → test i=true := check_join b10112 b10144_10208
theorem b10240_10304 : (i : ℕ) → (10240 ≤ i) → (i < 10304) → test i=true := check_join b10240 b10272
theorem b10208_10304 : (i : ℕ) → (10208 ≤ i) → (i < 10304) → test i=true := check_join b10208 b10240_10304
theorem b10112_10304 : (i : ℕ) → (10112 ≤ i) → (i < 10304) → test i=true := check_join b10112_10208 b10208_10304
theorem b9920_10304 : (i : ℕ) → (9920 ≤ i) → (i < 10304) → test i=true := check_join b9920_10112 b10112_10304
theorem b9568_10304 : (i : ℕ) → (9568 ≤ i) → (i < 10304) → test i=true := check_join b9568_9920 b9920_10304
theorem b8832_10304 : (i : ℕ) → (8832 ≤ i) → (i < 10304) → test i=true := check_join b8832_9568 b9568_10304
theorem b10304_10368 : (i : ℕ) → (10304 ≤ i) → (i < 10368) → test i=true := check_join b10304 b10336
theorem b10400_10464 : (i : ℕ) → (10400 ≤ i) → (i < 10464) → test i=true := check_join b10400 b10432
theorem b10368_10464 : (i : ℕ) → (10368 ≤ i) → (i < 10464) → test i=true := check_join b10368 b10400_10464
theorem b10304_10464 : (i : ℕ) → (10304 ≤ i) → (i < 10464) → test i=true := check_join b10304_10368 b10368_10464
theorem b10496_10560 : (i : ℕ) → (10496 ≤ i) → (i < 10560) → test i=true := check_join b10496 b10528
theorem b10464_10560 : (i : ℕ) → (10464 ≤ i) → (i < 10560) → test i=true := check_join b10464 b10496_10560
theorem b10592_10656 : (i : ℕ) → (10592 ≤ i) → (i < 10656) → test i=true := check_join b10592 b10624
theorem b10560_10656 : (i : ℕ) → (10560 ≤ i) → (i < 10656) → test i=true := check_join b10560 b10592_10656
theorem b10464_10656 : (i : ℕ) → (10464 ≤ i) → (i < 10656) → test i=true := check_join b10464_10560 b10560_10656
theorem b10304_10656 : (i : ℕ) → (10304 ≤ i) → (i < 10656) → test i=true := check_join b10304_10464 b10464_10656
theorem b10688_10752 : (i : ℕ) → (10688 ≤ i) → (i < 10752) → test i=true := check_join b10688 b10720
theorem b10656_10752 : (i : ℕ) → (10656 ≤ i) → (i < 10752) → test i=true := check_join b10656 b10688_10752
theorem b10784_10848 : (i : ℕ) → (10784 ≤ i) → (i < 10848) → test i=true := check_join b10784 b10816
theorem b10752_10848 : (i : ℕ) → (10752 ≤ i) → (i < 10848) → test i=true := check_join b10752 b10784_10848
theorem b10656_10848 : (i : ℕ) → (10656 ≤ i) → (i < 10848) → test i=true := check_join b10656_10752 b10752_10848
theorem b10880_10944 : (i : ℕ) → (10880 ≤ i) → (i < 10944) → test i=true := check_join b10880 b10912
theorem b10848_10944 : (i : ℕ) → (10848 ≤ i) → (i < 10944) → test i=true := check_join b10848 b10880_10944
theorem b10976_11040 : (i : ℕ) → (10976 ≤ i) → (i < 11040) → test i=true := check_join b10976 b11008
theorem b10944_11040 : (i : ℕ) → (10944 ≤ i) → (i < 11040) → test i=true := check_join b10944 b10976_11040
theorem b10848_11040 : (i : ℕ) → (10848 ≤ i) → (i < 11040) → test i=true := check_join b10848_10944 b10944_11040
theorem b10656_11040 : (i : ℕ) → (10656 ≤ i) → (i < 11040) → test i=true := check_join b10656_10848 b10848_11040
theorem b10304_11040 : (i : ℕ) → (10304 ≤ i) → (i < 11040) → test i=true := check_join b10304_10656 b10656_11040
theorem b11072_11136 : (i : ℕ) → (11072 ≤ i) → (i < 11136) → test i=true := check_join b11072 b11104
theorem b11040_11136 : (i : ℕ) → (11040 ≤ i) → (i < 11136) → test i=true := check_join b11040 b11072_11136
theorem b11168_11232 : (i : ℕ) → (11168 ≤ i) → (i < 11232) → test i=true := check_join b11168 b11200
theorem b11136_11232 : (i : ℕ) → (11136 ≤ i) → (i < 11232) → test i=true := check_join b11136 b11168_11232
theorem b11040_11232 : (i : ℕ) → (11040 ≤ i) → (i < 11232) → test i=true := check_join b11040_11136 b11136_11232
theorem b11264_11328 : (i : ℕ) → (11264 ≤ i) → (i < 11328) → test i=true := check_join b11264 b11296
theorem b11232_11328 : (i : ℕ) → (11232 ≤ i) → (i < 11328) → test i=true := check_join b11232 b11264_11328
theorem b11360_11424 : (i : ℕ) → (11360 ≤ i) → (i < 11424) → test i=true := check_join b11360 b11392
theorem b11328_11424 : (i : ℕ) → (11328 ≤ i) → (i < 11424) → test i=true := check_join b11328 b11360_11424
theorem b11232_11424 : (i : ℕ) → (11232 ≤ i) → (i < 11424) → test i=true := check_join b11232_11328 b11328_11424
theorem b11040_11424 : (i : ℕ) → (11040 ≤ i) → (i < 11424) → test i=true := check_join b11040_11232 b11232_11424
theorem b11456_11520 : (i : ℕ) → (11456 ≤ i) → (i < 11520) → test i=true := check_join b11456 b11488
theorem b11424_11520 : (i : ℕ) → (11424 ≤ i) → (i < 11520) → test i=true := check_join b11424 b11456_11520
theorem b11552_11616 : (i : ℕ) → (11552 ≤ i) → (i < 11616) → test i=true := check_join b11552 b11584
theorem b11520_11616 : (i : ℕ) → (11520 ≤ i) → (i < 11616) → test i=true := check_join b11520 b11552_11616
theorem b11424_11616 : (i : ℕ) → (11424 ≤ i) → (i < 11616) → test i=true := check_join b11424_11520 b11520_11616
theorem b11648_11712 : (i : ℕ) → (11648 ≤ i) → (i < 11712) → test i=true := check_join b11648 b11680
theorem b11616_11712 : (i : ℕ) → (11616 ≤ i) → (i < 11712) → test i=true := check_join b11616 b11648_11712
theorem b11744_11808 : (i : ℕ) → (11744 ≤ i) → (i < 11808) → test i=true := check_join b11744 b11776
theorem b11712_11808 : (i : ℕ) → (11712 ≤ i) → (i < 11808) → test i=true := check_join b11712 b11744_11808
theorem b11616_11808 : (i : ℕ) → (11616 ≤ i) → (i < 11808) → test i=true := check_join b11616_11712 b11712_11808
theorem b11424_11808 : (i : ℕ) → (11424 ≤ i) → (i < 11808) → test i=true := check_join b11424_11616 b11616_11808
theorem b11040_11808 : (i : ℕ) → (11040 ≤ i) → (i < 11808) → test i=true := check_join b11040_11424 b11424_11808
theorem b10304_11808 : (i : ℕ) → (10304 ≤ i) → (i < 11808) → test i=true := check_join b10304_11040 b11040_11808
theorem b8832_11808 : (i : ℕ) → (8832 ≤ i) → (i < 11808) → test i=true := check_join b8832_10304 b10304_11808
theorem b5888_11808 : (i : ℕ) → (5888 ≤ i) → (i < 11808) → test i=true := check_join b5888_8832 b8832_11808
theorem b0_11808 : (i : ℕ) → (0 ≤ i) → (i < 11808) → test i=true := check_join b0_5888 b5888_11808
theorem b11808_11872 : (i : ℕ) → (11808 ≤ i) → (i < 11872) → test i=true := check_join b11808 b11840
theorem b11904_11968 : (i : ℕ) → (11904 ≤ i) → (i < 11968) → test i=true := check_join b11904 b11936
theorem b11872_11968 : (i : ℕ) → (11872 ≤ i) → (i < 11968) → test i=true := check_join b11872 b11904_11968
theorem b11808_11968 : (i : ℕ) → (11808 ≤ i) → (i < 11968) → test i=true := check_join b11808_11872 b11872_11968
theorem b12000_12064 : (i : ℕ) → (12000 ≤ i) → (i < 12064) → test i=true := check_join b12000 b12032
theorem b11968_12064 : (i : ℕ) → (11968 ≤ i) → (i < 12064) → test i=true := check_join b11968 b12000_12064
theorem b12096_12160 : (i : ℕ) → (12096 ≤ i) → (i < 12160) → test i=true := check_join b12096 b12128
theorem b12064_12160 : (i : ℕ) → (12064 ≤ i) → (i < 12160) → test i=true := check_join b12064 b12096_12160
theorem b11968_12160 : (i : ℕ) → (11968 ≤ i) → (i < 12160) → test i=true := check_join b11968_12064 b12064_12160
theorem b11808_12160 : (i : ℕ) → (11808 ≤ i) → (i < 12160) → test i=true := check_join b11808_11968 b11968_12160
theorem b12192_12256 : (i : ℕ) → (12192 ≤ i) → (i < 12256) → test i=true := check_join b12192 b12224
theorem b12160_12256 : (i : ℕ) → (12160 ≤ i) → (i < 12256) → test i=true := check_join b12160 b12192_12256
theorem b12288_12352 : (i : ℕ) → (12288 ≤ i) → (i < 12352) → test i=true := check_join b12288 b12320
theorem b12256_12352 : (i : ℕ) → (12256 ≤ i) → (i < 12352) → test i=true := check_join b12256 b12288_12352
theorem b12160_12352 : (i : ℕ) → (12160 ≤ i) → (i < 12352) → test i=true := check_join b12160_12256 b12256_12352
theorem b12384_12448 : (i : ℕ) → (12384 ≤ i) → (i < 12448) → test i=true := check_join b12384 b12416
theorem b12352_12448 : (i : ℕ) → (12352 ≤ i) → (i < 12448) → test i=true := check_join b12352 b12384_12448
theorem b12480_12544 : (i : ℕ) → (12480 ≤ i) → (i < 12544) → test i=true := check_join b12480 b12512
theorem b12448_12544 : (i : ℕ) → (12448 ≤ i) → (i < 12544) → test i=true := check_join b12448 b12480_12544
theorem b12352_12544 : (i : ℕ) → (12352 ≤ i) → (i < 12544) → test i=true := check_join b12352_12448 b12448_12544
theorem b12160_12544 : (i : ℕ) → (12160 ≤ i) → (i < 12544) → test i=true := check_join b12160_12352 b12352_12544
theorem b11808_12544 : (i : ℕ) → (11808 ≤ i) → (i < 12544) → test i=true := check_join b11808_12160 b12160_12544
theorem b12544_12608 : (i : ℕ) → (12544 ≤ i) → (i < 12608) → test i=true := check_join b12544 b12576
theorem b12640_12704 : (i : ℕ) → (12640 ≤ i) → (i < 12704) → test i=true := check_join b12640 b12672
theorem b12608_12704 : (i : ℕ) → (12608 ≤ i) → (i < 12704) → test i=true := check_join b12608 b12640_12704
theorem b12544_12704 : (i : ℕ) → (12544 ≤ i) → (i < 12704) → test i=true := check_join b12544_12608 b12608_12704
theorem b12736_12800 : (i : ℕ) → (12736 ≤ i) → (i < 12800) → test i=true := check_join b12736 b12768
theorem b12704_12800 : (i : ℕ) → (12704 ≤ i) → (i < 12800) → test i=true := check_join b12704 b12736_12800
theorem b12832_12896 : (i : ℕ) → (12832 ≤ i) → (i < 12896) → test i=true := check_join b12832 b12864
theorem b12800_12896 : (i : ℕ) → (12800 ≤ i) → (i < 12896) → test i=true := check_join b12800 b12832_12896
theorem b12704_12896 : (i : ℕ) → (12704 ≤ i) → (i < 12896) → test i=true := check_join b12704_12800 b12800_12896
theorem b12544_12896 : (i : ℕ) → (12544 ≤ i) → (i < 12896) → test i=true := check_join b12544_12704 b12704_12896
theorem b12928_12992 : (i : ℕ) → (12928 ≤ i) → (i < 12992) → test i=true := check_join b12928 b12960
theorem b12896_12992 : (i : ℕ) → (12896 ≤ i) → (i < 12992) → test i=true := check_join b12896 b12928_12992
theorem b13024_13088 : (i : ℕ) → (13024 ≤ i) → (i < 13088) → test i=true := check_join b13024 b13056
theorem b12992_13088 : (i : ℕ) → (12992 ≤ i) → (i < 13088) → test i=true := check_join b12992 b13024_13088
theorem b12896_13088 : (i : ℕ) → (12896 ≤ i) → (i < 13088) → test i=true := check_join b12896_12992 b12992_13088
theorem b13120_13184 : (i : ℕ) → (13120 ≤ i) → (i < 13184) → test i=true := check_join b13120 b13152
theorem b13088_13184 : (i : ℕ) → (13088 ≤ i) → (i < 13184) → test i=true := check_join b13088 b13120_13184
theorem b13216_13280 : (i : ℕ) → (13216 ≤ i) → (i < 13280) → test i=true := check_join b13216 b13248
theorem b13184_13280 : (i : ℕ) → (13184 ≤ i) → (i < 13280) → test i=true := check_join b13184 b13216_13280
theorem b13088_13280 : (i : ℕ) → (13088 ≤ i) → (i < 13280) → test i=true := check_join b13088_13184 b13184_13280
theorem b12896_13280 : (i : ℕ) → (12896 ≤ i) → (i < 13280) → test i=true := check_join b12896_13088 b13088_13280
theorem b12544_13280 : (i : ℕ) → (12544 ≤ i) → (i < 13280) → test i=true := check_join b12544_12896 b12896_13280
theorem b11808_13280 : (i : ℕ) → (11808 ≤ i) → (i < 13280) → test i=true := check_join b11808_12544 b12544_13280
theorem b13280_13344 : (i : ℕ) → (13280 ≤ i) → (i < 13344) → test i=true := check_join b13280 b13312
theorem b13376_13440 : (i : ℕ) → (13376 ≤ i) → (i < 13440) → test i=true := check_join b13376 b13408
theorem b13344_13440 : (i : ℕ) → (13344 ≤ i) → (i < 13440) → test i=true := check_join b13344 b13376_13440
theorem b13280_13440 : (i : ℕ) → (13280 ≤ i) → (i < 13440) → test i=true := check_join b13280_13344 b13344_13440
theorem b13472_13536 : (i : ℕ) → (13472 ≤ i) → (i < 13536) → test i=true := check_join b13472 b13504
theorem b13440_13536 : (i : ℕ) → (13440 ≤ i) → (i < 13536) → test i=true := check_join b13440 b13472_13536
theorem b13568_13632 : (i : ℕ) → (13568 ≤ i) → (i < 13632) → test i=true := check_join b13568 b13600
theorem b13536_13632 : (i : ℕ) → (13536 ≤ i) → (i < 13632) → test i=true := check_join b13536 b13568_13632
theorem b13440_13632 : (i : ℕ) → (13440 ≤ i) → (i < 13632) → test i=true := check_join b13440_13536 b13536_13632
theorem b13280_13632 : (i : ℕ) → (13280 ≤ i) → (i < 13632) → test i=true := check_join b13280_13440 b13440_13632
theorem b13664_13728 : (i : ℕ) → (13664 ≤ i) → (i < 13728) → test i=true := check_join b13664 b13696
theorem b13632_13728 : (i : ℕ) → (13632 ≤ i) → (i < 13728) → test i=true := check_join b13632 b13664_13728
theorem b13760_13824 : (i : ℕ) → (13760 ≤ i) → (i < 13824) → test i=true := check_join b13760 b13792
theorem b13728_13824 : (i : ℕ) → (13728 ≤ i) → (i < 13824) → test i=true := check_join b13728 b13760_13824
theorem b13632_13824 : (i : ℕ) → (13632 ≤ i) → (i < 13824) → test i=true := check_join b13632_13728 b13728_13824
theorem b13856_13920 : (i : ℕ) → (13856 ≤ i) → (i < 13920) → test i=true := check_join b13856 b13888
theorem b13824_13920 : (i : ℕ) → (13824 ≤ i) → (i < 13920) → test i=true := check_join b13824 b13856_13920
theorem b13952_14016 : (i : ℕ) → (13952 ≤ i) → (i < 14016) → test i=true := check_join b13952 b13984
theorem b13920_14016 : (i : ℕ) → (13920 ≤ i) → (i < 14016) → test i=true := check_join b13920 b13952_14016
theorem b13824_14016 : (i : ℕ) → (13824 ≤ i) → (i < 14016) → test i=true := check_join b13824_13920 b13920_14016
theorem b13632_14016 : (i : ℕ) → (13632 ≤ i) → (i < 14016) → test i=true := check_join b13632_13824 b13824_14016
theorem b13280_14016 : (i : ℕ) → (13280 ≤ i) → (i < 14016) → test i=true := check_join b13280_13632 b13632_14016
theorem b14016_14080 : (i : ℕ) → (14016 ≤ i) → (i < 14080) → test i=true := check_join b14016 b14048
theorem b14112_14176 : (i : ℕ) → (14112 ≤ i) → (i < 14176) → test i=true := check_join b14112 b14144
theorem b14080_14176 : (i : ℕ) → (14080 ≤ i) → (i < 14176) → test i=true := check_join b14080 b14112_14176
theorem b14016_14176 : (i : ℕ) → (14016 ≤ i) → (i < 14176) → test i=true := check_join b14016_14080 b14080_14176
theorem b14208_14272 : (i : ℕ) → (14208 ≤ i) → (i < 14272) → test i=true := check_join b14208 b14240
theorem b14176_14272 : (i : ℕ) → (14176 ≤ i) → (i < 14272) → test i=true := check_join b14176 b14208_14272
theorem b14304_14368 : (i : ℕ) → (14304 ≤ i) → (i < 14368) → test i=true := check_join b14304 b14336
theorem b14272_14368 : (i : ℕ) → (14272 ≤ i) → (i < 14368) → test i=true := check_join b14272 b14304_14368
theorem b14176_14368 : (i : ℕ) → (14176 ≤ i) → (i < 14368) → test i=true := check_join b14176_14272 b14272_14368
theorem b14016_14368 : (i : ℕ) → (14016 ≤ i) → (i < 14368) → test i=true := check_join b14016_14176 b14176_14368
theorem b14400_14464 : (i : ℕ) → (14400 ≤ i) → (i < 14464) → test i=true := check_join b14400 b14432
theorem b14368_14464 : (i : ℕ) → (14368 ≤ i) → (i < 14464) → test i=true := check_join b14368 b14400_14464
theorem b14496_14560 : (i : ℕ) → (14496 ≤ i) → (i < 14560) → test i=true := check_join b14496 b14528
theorem b14464_14560 : (i : ℕ) → (14464 ≤ i) → (i < 14560) → test i=true := check_join b14464 b14496_14560
theorem b14368_14560 : (i : ℕ) → (14368 ≤ i) → (i < 14560) → test i=true := check_join b14368_14464 b14464_14560
theorem b14592_14656 : (i : ℕ) → (14592 ≤ i) → (i < 14656) → test i=true := check_join b14592 b14624
theorem b14560_14656 : (i : ℕ) → (14560 ≤ i) → (i < 14656) → test i=true := check_join b14560 b14592_14656
theorem b14688_14752 : (i : ℕ) → (14688 ≤ i) → (i < 14752) → test i=true := check_join b14688 b14720
theorem b14656_14752 : (i : ℕ) → (14656 ≤ i) → (i < 14752) → test i=true := check_join b14656 b14688_14752
theorem b14560_14752 : (i : ℕ) → (14560 ≤ i) → (i < 14752) → test i=true := check_join b14560_14656 b14656_14752
theorem b14368_14752 : (i : ℕ) → (14368 ≤ i) → (i < 14752) → test i=true := check_join b14368_14560 b14560_14752
theorem b14016_14752 : (i : ℕ) → (14016 ≤ i) → (i < 14752) → test i=true := check_join b14016_14368 b14368_14752
theorem b13280_14752 : (i : ℕ) → (13280 ≤ i) → (i < 14752) → test i=true := check_join b13280_14016 b14016_14752
theorem b11808_14752 : (i : ℕ) → (11808 ≤ i) → (i < 14752) → test i=true := check_join b11808_13280 b13280_14752
theorem b14752_14816 : (i : ℕ) → (14752 ≤ i) → (i < 14816) → test i=true := check_join b14752 b14784
theorem b14848_14912 : (i : ℕ) → (14848 ≤ i) → (i < 14912) → test i=true := check_join b14848 b14880
theorem b14816_14912 : (i : ℕ) → (14816 ≤ i) → (i < 14912) → test i=true := check_join b14816 b14848_14912
theorem b14752_14912 : (i : ℕ) → (14752 ≤ i) → (i < 14912) → test i=true := check_join b14752_14816 b14816_14912
theorem b14944_15008 : (i : ℕ) → (14944 ≤ i) → (i < 15008) → test i=true := check_join b14944 b14976
theorem b14912_15008 : (i : ℕ) → (14912 ≤ i) → (i < 15008) → test i=true := check_join b14912 b14944_15008
theorem b15040_15104 : (i : ℕ) → (15040 ≤ i) → (i < 15104) → test i=true := check_join b15040 b15072
theorem b15008_15104 : (i : ℕ) → (15008 ≤ i) → (i < 15104) → test i=true := check_join b15008 b15040_15104
theorem b14912_15104 : (i : ℕ) → (14912 ≤ i) → (i < 15104) → test i=true := check_join b14912_15008 b15008_15104
theorem b14752_15104 : (i : ℕ) → (14752 ≤ i) → (i < 15104) → test i=true := check_join b14752_14912 b14912_15104
theorem b15136_15200 : (i : ℕ) → (15136 ≤ i) → (i < 15200) → test i=true := check_join b15136 b15168
theorem b15104_15200 : (i : ℕ) → (15104 ≤ i) → (i < 15200) → test i=true := check_join b15104 b15136_15200
theorem b15232_15296 : (i : ℕ) → (15232 ≤ i) → (i < 15296) → test i=true := check_join b15232 b15264
theorem b15200_15296 : (i : ℕ) → (15200 ≤ i) → (i < 15296) → test i=true := check_join b15200 b15232_15296
theorem b15104_15296 : (i : ℕ) → (15104 ≤ i) → (i < 15296) → test i=true := check_join b15104_15200 b15200_15296
theorem b15328_15392 : (i : ℕ) → (15328 ≤ i) → (i < 15392) → test i=true := check_join b15328 b15360
theorem b15296_15392 : (i : ℕ) → (15296 ≤ i) → (i < 15392) → test i=true := check_join b15296 b15328_15392
theorem b15424_15488 : (i : ℕ) → (15424 ≤ i) → (i < 15488) → test i=true := check_join b15424 b15456
theorem b15392_15488 : (i : ℕ) → (15392 ≤ i) → (i < 15488) → test i=true := check_join b15392 b15424_15488
theorem b15296_15488 : (i : ℕ) → (15296 ≤ i) → (i < 15488) → test i=true := check_join b15296_15392 b15392_15488
theorem b15104_15488 : (i : ℕ) → (15104 ≤ i) → (i < 15488) → test i=true := check_join b15104_15296 b15296_15488
theorem b14752_15488 : (i : ℕ) → (14752 ≤ i) → (i < 15488) → test i=true := check_join b14752_15104 b15104_15488
theorem b15488_15552 : (i : ℕ) → (15488 ≤ i) → (i < 15552) → test i=true := check_join b15488 b15520
theorem b15584_15648 : (i : ℕ) → (15584 ≤ i) → (i < 15648) → test i=true := check_join b15584 b15616
theorem b15552_15648 : (i : ℕ) → (15552 ≤ i) → (i < 15648) → test i=true := check_join b15552 b15584_15648
theorem b15488_15648 : (i : ℕ) → (15488 ≤ i) → (i < 15648) → test i=true := check_join b15488_15552 b15552_15648
theorem b15680_15744 : (i : ℕ) → (15680 ≤ i) → (i < 15744) → test i=true := check_join b15680 b15712
theorem b15648_15744 : (i : ℕ) → (15648 ≤ i) → (i < 15744) → test i=true := check_join b15648 b15680_15744
theorem b15776_15840 : (i : ℕ) → (15776 ≤ i) → (i < 15840) → test i=true := check_join b15776 b15808
theorem b15744_15840 : (i : ℕ) → (15744 ≤ i) → (i < 15840) → test i=true := check_join b15744 b15776_15840
theorem b15648_15840 : (i : ℕ) → (15648 ≤ i) → (i < 15840) → test i=true := check_join b15648_15744 b15744_15840
theorem b15488_15840 : (i : ℕ) → (15488 ≤ i) → (i < 15840) → test i=true := check_join b15488_15648 b15648_15840
theorem b15872_15936 : (i : ℕ) → (15872 ≤ i) → (i < 15936) → test i=true := check_join b15872 b15904
theorem b15840_15936 : (i : ℕ) → (15840 ≤ i) → (i < 15936) → test i=true := check_join b15840 b15872_15936
theorem b15968_16032 : (i : ℕ) → (15968 ≤ i) → (i < 16032) → test i=true := check_join b15968 b16000
theorem b15936_16032 : (i : ℕ) → (15936 ≤ i) → (i < 16032) → test i=true := check_join b15936 b15968_16032
theorem b15840_16032 : (i : ℕ) → (15840 ≤ i) → (i < 16032) → test i=true := check_join b15840_15936 b15936_16032
theorem b16064_16128 : (i : ℕ) → (16064 ≤ i) → (i < 16128) → test i=true := check_join b16064 b16096
theorem b16032_16128 : (i : ℕ) → (16032 ≤ i) → (i < 16128) → test i=true := check_join b16032 b16064_16128
theorem b16160_16224 : (i : ℕ) → (16160 ≤ i) → (i < 16224) → test i=true := check_join b16160 b16192
theorem b16128_16224 : (i : ℕ) → (16128 ≤ i) → (i < 16224) → test i=true := check_join b16128 b16160_16224
theorem b16032_16224 : (i : ℕ) → (16032 ≤ i) → (i < 16224) → test i=true := check_join b16032_16128 b16128_16224
theorem b15840_16224 : (i : ℕ) → (15840 ≤ i) → (i < 16224) → test i=true := check_join b15840_16032 b16032_16224
theorem b15488_16224 : (i : ℕ) → (15488 ≤ i) → (i < 16224) → test i=true := check_join b15488_15840 b15840_16224
theorem b14752_16224 : (i : ℕ) → (14752 ≤ i) → (i < 16224) → test i=true := check_join b14752_15488 b15488_16224
theorem b16224_16288 : (i : ℕ) → (16224 ≤ i) → (i < 16288) → test i=true := check_join b16224 b16256
theorem b16320_16384 : (i : ℕ) → (16320 ≤ i) → (i < 16384) → test i=true := check_join b16320 b16352
theorem b16288_16384 : (i : ℕ) → (16288 ≤ i) → (i < 16384) → test i=true := check_join b16288 b16320_16384
theorem b16224_16384 : (i : ℕ) → (16224 ≤ i) → (i < 16384) → test i=true := check_join b16224_16288 b16288_16384
theorem b16416_16480 : (i : ℕ) → (16416 ≤ i) → (i < 16480) → test i=true := check_join b16416 b16448
theorem b16384_16480 : (i : ℕ) → (16384 ≤ i) → (i < 16480) → test i=true := check_join b16384 b16416_16480
theorem b16512_16576 : (i : ℕ) → (16512 ≤ i) → (i < 16576) → test i=true := check_join b16512 b16544
theorem b16480_16576 : (i : ℕ) → (16480 ≤ i) → (i < 16576) → test i=true := check_join b16480 b16512_16576
theorem b16384_16576 : (i : ℕ) → (16384 ≤ i) → (i < 16576) → test i=true := check_join b16384_16480 b16480_16576
theorem b16224_16576 : (i : ℕ) → (16224 ≤ i) → (i < 16576) → test i=true := check_join b16224_16384 b16384_16576
theorem b16608_16672 : (i : ℕ) → (16608 ≤ i) → (i < 16672) → test i=true := check_join b16608 b16640
theorem b16576_16672 : (i : ℕ) → (16576 ≤ i) → (i < 16672) → test i=true := check_join b16576 b16608_16672
theorem b16704_16768 : (i : ℕ) → (16704 ≤ i) → (i < 16768) → test i=true := check_join b16704 b16736
theorem b16672_16768 : (i : ℕ) → (16672 ≤ i) → (i < 16768) → test i=true := check_join b16672 b16704_16768
theorem b16576_16768 : (i : ℕ) → (16576 ≤ i) → (i < 16768) → test i=true := check_join b16576_16672 b16672_16768
theorem b16800_16864 : (i : ℕ) → (16800 ≤ i) → (i < 16864) → test i=true := check_join b16800 b16832
theorem b16768_16864 : (i : ℕ) → (16768 ≤ i) → (i < 16864) → test i=true := check_join b16768 b16800_16864
theorem b16896_16960 : (i : ℕ) → (16896 ≤ i) → (i < 16960) → test i=true := check_join b16896 b16928
theorem b16864_16960 : (i : ℕ) → (16864 ≤ i) → (i < 16960) → test i=true := check_join b16864 b16896_16960
theorem b16768_16960 : (i : ℕ) → (16768 ≤ i) → (i < 16960) → test i=true := check_join b16768_16864 b16864_16960
theorem b16576_16960 : (i : ℕ) → (16576 ≤ i) → (i < 16960) → test i=true := check_join b16576_16768 b16768_16960
theorem b16224_16960 : (i : ℕ) → (16224 ≤ i) → (i < 16960) → test i=true := check_join b16224_16576 b16576_16960
theorem b16992_17056 : (i : ℕ) → (16992 ≤ i) → (i < 17056) → test i=true := check_join b16992 b17024
theorem b16960_17056 : (i : ℕ) → (16960 ≤ i) → (i < 17056) → test i=true := check_join b16960 b16992_17056
theorem b17088_17152 : (i : ℕ) → (17088 ≤ i) → (i < 17152) → test i=true := check_join b17088 b17120
theorem b17056_17152 : (i : ℕ) → (17056 ≤ i) → (i < 17152) → test i=true := check_join b17056 b17088_17152
theorem b16960_17152 : (i : ℕ) → (16960 ≤ i) → (i < 17152) → test i=true := check_join b16960_17056 b17056_17152
theorem b17184_17248 : (i : ℕ) → (17184 ≤ i) → (i < 17248) → test i=true := check_join b17184 b17216
theorem b17152_17248 : (i : ℕ) → (17152 ≤ i) → (i < 17248) → test i=true := check_join b17152 b17184_17248
theorem b17280_17344 : (i : ℕ) → (17280 ≤ i) → (i < 17344) → test i=true := check_join b17280 b17312
theorem b17248_17344 : (i : ℕ) → (17248 ≤ i) → (i < 17344) → test i=true := check_join b17248 b17280_17344
theorem b17152_17344 : (i : ℕ) → (17152 ≤ i) → (i < 17344) → test i=true := check_join b17152_17248 b17248_17344
theorem b16960_17344 : (i : ℕ) → (16960 ≤ i) → (i < 17344) → test i=true := check_join b16960_17152 b17152_17344
theorem b17376_17440 : (i : ℕ) → (17376 ≤ i) → (i < 17440) → test i=true := check_join b17376 b17408
theorem b17344_17440 : (i : ℕ) → (17344 ≤ i) → (i < 17440) → test i=true := check_join b17344 b17376_17440
theorem b17472_17536 : (i : ℕ) → (17472 ≤ i) → (i < 17536) → test i=true := check_join b17472 b17504
theorem b17440_17536 : (i : ℕ) → (17440 ≤ i) → (i < 17536) → test i=true := check_join b17440 b17472_17536
theorem b17344_17536 : (i : ℕ) → (17344 ≤ i) → (i < 17536) → test i=true := check_join b17344_17440 b17440_17536
theorem b17568_17632 : (i : ℕ) → (17568 ≤ i) → (i < 17632) → test i=true := check_join b17568 b17600
theorem b17536_17632 : (i : ℕ) → (17536 ≤ i) → (i < 17632) → test i=true := check_join b17536 b17568_17632
theorem b17664_17728 : (i : ℕ) → (17664 ≤ i) → (i < 17728) → test i=true := check_join b17664 b17696
theorem b17632_17728 : (i : ℕ) → (17632 ≤ i) → (i < 17728) → test i=true := check_join b17632 b17664_17728
theorem b17536_17728 : (i : ℕ) → (17536 ≤ i) → (i < 17728) → test i=true := check_join b17536_17632 b17632_17728
theorem b17344_17728 : (i : ℕ) → (17344 ≤ i) → (i < 17728) → test i=true := check_join b17344_17536 b17536_17728
theorem b16960_17728 : (i : ℕ) → (16960 ≤ i) → (i < 17728) → test i=true := check_join b16960_17344 b17344_17728
theorem b16224_17728 : (i : ℕ) → (16224 ≤ i) → (i < 17728) → test i=true := check_join b16224_16960 b16960_17728
theorem b14752_17728 : (i : ℕ) → (14752 ≤ i) → (i < 17728) → test i=true := check_join b14752_16224 b16224_17728
theorem b11808_17728 : (i : ℕ) → (11808 ≤ i) → (i < 17728) → test i=true := check_join b11808_14752 b14752_17728
theorem b17728_17792 : (i : ℕ) → (17728 ≤ i) → (i < 17792) → test i=true := check_join b17728 b17760
theorem b17824_17888 : (i : ℕ) → (17824 ≤ i) → (i < 17888) → test i=true := check_join b17824 b17856
theorem b17792_17888 : (i : ℕ) → (17792 ≤ i) → (i < 17888) → test i=true := check_join b17792 b17824_17888
theorem b17728_17888 : (i : ℕ) → (17728 ≤ i) → (i < 17888) → test i=true := check_join b17728_17792 b17792_17888
theorem b17920_17984 : (i : ℕ) → (17920 ≤ i) → (i < 17984) → test i=true := check_join b17920 b17952
theorem b17888_17984 : (i : ℕ) → (17888 ≤ i) → (i < 17984) → test i=true := check_join b17888 b17920_17984
theorem b18016_18080 : (i : ℕ) → (18016 ≤ i) → (i < 18080) → test i=true := check_join b18016 b18048
theorem b17984_18080 : (i : ℕ) → (17984 ≤ i) → (i < 18080) → test i=true := check_join b17984 b18016_18080
theorem b17888_18080 : (i : ℕ) → (17888 ≤ i) → (i < 18080) → test i=true := check_join b17888_17984 b17984_18080
theorem b17728_18080 : (i : ℕ) → (17728 ≤ i) → (i < 18080) → test i=true := check_join b17728_17888 b17888_18080
theorem b18112_18176 : (i : ℕ) → (18112 ≤ i) → (i < 18176) → test i=true := check_join b18112 b18144
theorem b18080_18176 : (i : ℕ) → (18080 ≤ i) → (i < 18176) → test i=true := check_join b18080 b18112_18176
theorem b18208_18272 : (i : ℕ) → (18208 ≤ i) → (i < 18272) → test i=true := check_join b18208 b18240
theorem b18176_18272 : (i : ℕ) → (18176 ≤ i) → (i < 18272) → test i=true := check_join b18176 b18208_18272
theorem b18080_18272 : (i : ℕ) → (18080 ≤ i) → (i < 18272) → test i=true := check_join b18080_18176 b18176_18272
theorem b18304_18368 : (i : ℕ) → (18304 ≤ i) → (i < 18368) → test i=true := check_join b18304 b18336
theorem b18272_18368 : (i : ℕ) → (18272 ≤ i) → (i < 18368) → test i=true := check_join b18272 b18304_18368
theorem b18400_18464 : (i : ℕ) → (18400 ≤ i) → (i < 18464) → test i=true := check_join b18400 b18432
theorem b18368_18464 : (i : ℕ) → (18368 ≤ i) → (i < 18464) → test i=true := check_join b18368 b18400_18464
theorem b18272_18464 : (i : ℕ) → (18272 ≤ i) → (i < 18464) → test i=true := check_join b18272_18368 b18368_18464
theorem b18080_18464 : (i : ℕ) → (18080 ≤ i) → (i < 18464) → test i=true := check_join b18080_18272 b18272_18464
theorem b17728_18464 : (i : ℕ) → (17728 ≤ i) → (i < 18464) → test i=true := check_join b17728_18080 b18080_18464
theorem b18464_18528 : (i : ℕ) → (18464 ≤ i) → (i < 18528) → test i=true := check_join b18464 b18496
theorem b18560_18624 : (i : ℕ) → (18560 ≤ i) → (i < 18624) → test i=true := check_join b18560 b18592
theorem b18528_18624 : (i : ℕ) → (18528 ≤ i) → (i < 18624) → test i=true := check_join b18528 b18560_18624
theorem b18464_18624 : (i : ℕ) → (18464 ≤ i) → (i < 18624) → test i=true := check_join b18464_18528 b18528_18624
theorem b18656_18720 : (i : ℕ) → (18656 ≤ i) → (i < 18720) → test i=true := check_join b18656 b18688
theorem b18624_18720 : (i : ℕ) → (18624 ≤ i) → (i < 18720) → test i=true := check_join b18624 b18656_18720
theorem b18752_18816 : (i : ℕ) → (18752 ≤ i) → (i < 18816) → test i=true := check_join b18752 b18784
theorem b18720_18816 : (i : ℕ) → (18720 ≤ i) → (i < 18816) → test i=true := check_join b18720 b18752_18816
theorem b18624_18816 : (i : ℕ) → (18624 ≤ i) → (i < 18816) → test i=true := check_join b18624_18720 b18720_18816
theorem b18464_18816 : (i : ℕ) → (18464 ≤ i) → (i < 18816) → test i=true := check_join b18464_18624 b18624_18816
theorem b18848_18912 : (i : ℕ) → (18848 ≤ i) → (i < 18912) → test i=true := check_join b18848 b18880
theorem b18816_18912 : (i : ℕ) → (18816 ≤ i) → (i < 18912) → test i=true := check_join b18816 b18848_18912
theorem b18944_19008 : (i : ℕ) → (18944 ≤ i) → (i < 19008) → test i=true := check_join b18944 b18976
theorem b18912_19008 : (i : ℕ) → (18912 ≤ i) → (i < 19008) → test i=true := check_join b18912 b18944_19008
theorem b18816_19008 : (i : ℕ) → (18816 ≤ i) → (i < 19008) → test i=true := check_join b18816_18912 b18912_19008
theorem b19040_19104 : (i : ℕ) → (19040 ≤ i) → (i < 19104) → test i=true := check_join b19040 b19072
theorem b19008_19104 : (i : ℕ) → (19008 ≤ i) → (i < 19104) → test i=true := check_join b19008 b19040_19104
theorem b19136_19200 : (i : ℕ) → (19136 ≤ i) → (i < 19200) → test i=true := check_join b19136 b19168
theorem b19104_19200 : (i : ℕ) → (19104 ≤ i) → (i < 19200) → test i=true := check_join b19104 b19136_19200
theorem b19008_19200 : (i : ℕ) → (19008 ≤ i) → (i < 19200) → test i=true := check_join b19008_19104 b19104_19200
theorem b18816_19200 : (i : ℕ) → (18816 ≤ i) → (i < 19200) → test i=true := check_join b18816_19008 b19008_19200
theorem b18464_19200 : (i : ℕ) → (18464 ≤ i) → (i < 19200) → test i=true := check_join b18464_18816 b18816_19200
theorem b17728_19200 : (i : ℕ) → (17728 ≤ i) → (i < 19200) → test i=true := check_join b17728_18464 b18464_19200
theorem b19200_19264 : (i : ℕ) → (19200 ≤ i) → (i < 19264) → test i=true := check_join b19200 b19232
theorem b19296_19360 : (i : ℕ) → (19296 ≤ i) → (i < 19360) → test i=true := check_join b19296 b19328
theorem b19264_19360 : (i : ℕ) → (19264 ≤ i) → (i < 19360) → test i=true := check_join b19264 b19296_19360
theorem b19200_19360 : (i : ℕ) → (19200 ≤ i) → (i < 19360) → test i=true := check_join b19200_19264 b19264_19360
theorem b19392_19456 : (i : ℕ) → (19392 ≤ i) → (i < 19456) → test i=true := check_join b19392 b19424
theorem b19360_19456 : (i : ℕ) → (19360 ≤ i) → (i < 19456) → test i=true := check_join b19360 b19392_19456
theorem b19488_19552 : (i : ℕ) → (19488 ≤ i) → (i < 19552) → test i=true := check_join b19488 b19520
theorem b19456_19552 : (i : ℕ) → (19456 ≤ i) → (i < 19552) → test i=true := check_join b19456 b19488_19552
theorem b19360_19552 : (i : ℕ) → (19360 ≤ i) → (i < 19552) → test i=true := check_join b19360_19456 b19456_19552
theorem b19200_19552 : (i : ℕ) → (19200 ≤ i) → (i < 19552) → test i=true := check_join b19200_19360 b19360_19552
theorem b19584_19648 : (i : ℕ) → (19584 ≤ i) → (i < 19648) → test i=true := check_join b19584 b19616
theorem b19552_19648 : (i : ℕ) → (19552 ≤ i) → (i < 19648) → test i=true := check_join b19552 b19584_19648
theorem b19680_19744 : (i : ℕ) → (19680 ≤ i) → (i < 19744) → test i=true := check_join b19680 b19712
theorem b19648_19744 : (i : ℕ) → (19648 ≤ i) → (i < 19744) → test i=true := check_join b19648 b19680_19744
theorem b19552_19744 : (i : ℕ) → (19552 ≤ i) → (i < 19744) → test i=true := check_join b19552_19648 b19648_19744
theorem b19776_19840 : (i : ℕ) → (19776 ≤ i) → (i < 19840) → test i=true := check_join b19776 b19808
theorem b19744_19840 : (i : ℕ) → (19744 ≤ i) → (i < 19840) → test i=true := check_join b19744 b19776_19840
theorem b19872_19936 : (i : ℕ) → (19872 ≤ i) → (i < 19936) → test i=true := check_join b19872 b19904
theorem b19840_19936 : (i : ℕ) → (19840 ≤ i) → (i < 19936) → test i=true := check_join b19840 b19872_19936
theorem b19744_19936 : (i : ℕ) → (19744 ≤ i) → (i < 19936) → test i=true := check_join b19744_19840 b19840_19936
theorem b19552_19936 : (i : ℕ) → (19552 ≤ i) → (i < 19936) → test i=true := check_join b19552_19744 b19744_19936
theorem b19200_19936 : (i : ℕ) → (19200 ≤ i) → (i < 19936) → test i=true := check_join b19200_19552 b19552_19936
theorem b19936_20000 : (i : ℕ) → (19936 ≤ i) → (i < 20000) → test i=true := check_join b19936 b19968
theorem b20032_20096 : (i : ℕ) → (20032 ≤ i) → (i < 20096) → test i=true := check_join b20032 b20064
theorem b20000_20096 : (i : ℕ) → (20000 ≤ i) → (i < 20096) → test i=true := check_join b20000 b20032_20096
theorem b19936_20096 : (i : ℕ) → (19936 ≤ i) → (i < 20096) → test i=true := check_join b19936_20000 b20000_20096
theorem b20128_20192 : (i : ℕ) → (20128 ≤ i) → (i < 20192) → test i=true := check_join b20128 b20160
theorem b20096_20192 : (i : ℕ) → (20096 ≤ i) → (i < 20192) → test i=true := check_join b20096 b20128_20192
theorem b20224_20288 : (i : ℕ) → (20224 ≤ i) → (i < 20288) → test i=true := check_join b20224 b20256
theorem b20192_20288 : (i : ℕ) → (20192 ≤ i) → (i < 20288) → test i=true := check_join b20192 b20224_20288
theorem b20096_20288 : (i : ℕ) → (20096 ≤ i) → (i < 20288) → test i=true := check_join b20096_20192 b20192_20288
theorem b19936_20288 : (i : ℕ) → (19936 ≤ i) → (i < 20288) → test i=true := check_join b19936_20096 b20096_20288
theorem b20320_20384 : (i : ℕ) → (20320 ≤ i) → (i < 20384) → test i=true := check_join b20320 b20352
theorem b20288_20384 : (i : ℕ) → (20288 ≤ i) → (i < 20384) → test i=true := check_join b20288 b20320_20384
theorem b20416_20480 : (i : ℕ) → (20416 ≤ i) → (i < 20480) → test i=true := check_join b20416 b20448
theorem b20384_20480 : (i : ℕ) → (20384 ≤ i) → (i < 20480) → test i=true := check_join b20384 b20416_20480
theorem b20288_20480 : (i : ℕ) → (20288 ≤ i) → (i < 20480) → test i=true := check_join b20288_20384 b20384_20480
theorem b20512_20576 : (i : ℕ) → (20512 ≤ i) → (i < 20576) → test i=true := check_join b20512 b20544
theorem b20480_20576 : (i : ℕ) → (20480 ≤ i) → (i < 20576) → test i=true := check_join b20480 b20512_20576
theorem b20608_20672 : (i : ℕ) → (20608 ≤ i) → (i < 20672) → test i=true := check_join b20608 b20640
theorem b20576_20672 : (i : ℕ) → (20576 ≤ i) → (i < 20672) → test i=true := check_join b20576 b20608_20672
theorem b20480_20672 : (i : ℕ) → (20480 ≤ i) → (i < 20672) → test i=true := check_join b20480_20576 b20576_20672
theorem b20288_20672 : (i : ℕ) → (20288 ≤ i) → (i < 20672) → test i=true := check_join b20288_20480 b20480_20672
theorem b19936_20672 : (i : ℕ) → (19936 ≤ i) → (i < 20672) → test i=true := check_join b19936_20288 b20288_20672
theorem b19200_20672 : (i : ℕ) → (19200 ≤ i) → (i < 20672) → test i=true := check_join b19200_19936 b19936_20672
theorem b17728_20672 : (i : ℕ) → (17728 ≤ i) → (i < 20672) → test i=true := check_join b17728_19200 b19200_20672
theorem b20672_20736 : (i : ℕ) → (20672 ≤ i) → (i < 20736) → test i=true := check_join b20672 b20704
theorem b20768_20832 : (i : ℕ) → (20768 ≤ i) → (i < 20832) → test i=true := check_join b20768 b20800
theorem b20736_20832 : (i : ℕ) → (20736 ≤ i) → (i < 20832) → test i=true := check_join b20736 b20768_20832
theorem b20672_20832 : (i : ℕ) → (20672 ≤ i) → (i < 20832) → test i=true := check_join b20672_20736 b20736_20832
theorem b20864_20928 : (i : ℕ) → (20864 ≤ i) → (i < 20928) → test i=true := check_join b20864 b20896
theorem b20832_20928 : (i : ℕ) → (20832 ≤ i) → (i < 20928) → test i=true := check_join b20832 b20864_20928
theorem b20960_21024 : (i : ℕ) → (20960 ≤ i) → (i < 21024) → test i=true := check_join b20960 b20992
theorem b20928_21024 : (i : ℕ) → (20928 ≤ i) → (i < 21024) → test i=true := check_join b20928 b20960_21024
theorem b20832_21024 : (i : ℕ) → (20832 ≤ i) → (i < 21024) → test i=true := check_join b20832_20928 b20928_21024
theorem b20672_21024 : (i : ℕ) → (20672 ≤ i) → (i < 21024) → test i=true := check_join b20672_20832 b20832_21024
theorem b21056_21120 : (i : ℕ) → (21056 ≤ i) → (i < 21120) → test i=true := check_join b21056 b21088
theorem b21024_21120 : (i : ℕ) → (21024 ≤ i) → (i < 21120) → test i=true := check_join b21024 b21056_21120
theorem b21152_21216 : (i : ℕ) → (21152 ≤ i) → (i < 21216) → test i=true := check_join b21152 b21184
theorem b21120_21216 : (i : ℕ) → (21120 ≤ i) → (i < 21216) → test i=true := check_join b21120 b21152_21216
theorem b21024_21216 : (i : ℕ) → (21024 ≤ i) → (i < 21216) → test i=true := check_join b21024_21120 b21120_21216
theorem b21248_21312 : (i : ℕ) → (21248 ≤ i) → (i < 21312) → test i=true := check_join b21248 b21280
theorem b21216_21312 : (i : ℕ) → (21216 ≤ i) → (i < 21312) → test i=true := check_join b21216 b21248_21312
theorem b21344_21408 : (i : ℕ) → (21344 ≤ i) → (i < 21408) → test i=true := check_join b21344 b21376
theorem b21312_21408 : (i : ℕ) → (21312 ≤ i) → (i < 21408) → test i=true := check_join b21312 b21344_21408
theorem b21216_21408 : (i : ℕ) → (21216 ≤ i) → (i < 21408) → test i=true := check_join b21216_21312 b21312_21408
theorem b21024_21408 : (i : ℕ) → (21024 ≤ i) → (i < 21408) → test i=true := check_join b21024_21216 b21216_21408
theorem b20672_21408 : (i : ℕ) → (20672 ≤ i) → (i < 21408) → test i=true := check_join b20672_21024 b21024_21408
theorem b21408_21472 : (i : ℕ) → (21408 ≤ i) → (i < 21472) → test i=true := check_join b21408 b21440
theorem b21504_21568 : (i : ℕ) → (21504 ≤ i) → (i < 21568) → test i=true := check_join b21504 b21536
theorem b21472_21568 : (i : ℕ) → (21472 ≤ i) → (i < 21568) → test i=true := check_join b21472 b21504_21568
theorem b21408_21568 : (i : ℕ) → (21408 ≤ i) → (i < 21568) → test i=true := check_join b21408_21472 b21472_21568
theorem b21600_21664 : (i : ℕ) → (21600 ≤ i) → (i < 21664) → test i=true := check_join b21600 b21632
theorem b21568_21664 : (i : ℕ) → (21568 ≤ i) → (i < 21664) → test i=true := check_join b21568 b21600_21664
theorem b21696_21760 : (i : ℕ) → (21696 ≤ i) → (i < 21760) → test i=true := check_join b21696 b21728
theorem b21664_21760 : (i : ℕ) → (21664 ≤ i) → (i < 21760) → test i=true := check_join b21664 b21696_21760
theorem b21568_21760 : (i : ℕ) → (21568 ≤ i) → (i < 21760) → test i=true := check_join b21568_21664 b21664_21760
theorem b21408_21760 : (i : ℕ) → (21408 ≤ i) → (i < 21760) → test i=true := check_join b21408_21568 b21568_21760
theorem b21792_21856 : (i : ℕ) → (21792 ≤ i) → (i < 21856) → test i=true := check_join b21792 b21824
theorem b21760_21856 : (i : ℕ) → (21760 ≤ i) → (i < 21856) → test i=true := check_join b21760 b21792_21856
theorem b21888_21952 : (i : ℕ) → (21888 ≤ i) → (i < 21952) → test i=true := check_join b21888 b21920
theorem b21856_21952 : (i : ℕ) → (21856 ≤ i) → (i < 21952) → test i=true := check_join b21856 b21888_21952
theorem b21760_21952 : (i : ℕ) → (21760 ≤ i) → (i < 21952) → test i=true := check_join b21760_21856 b21856_21952
theorem b21984_22048 : (i : ℕ) → (21984 ≤ i) → (i < 22048) → test i=true := check_join b21984 b22016
theorem b21952_22048 : (i : ℕ) → (21952 ≤ i) → (i < 22048) → test i=true := check_join b21952 b21984_22048
theorem b22080_22144 : (i : ℕ) → (22080 ≤ i) → (i < 22144) → test i=true := check_join b22080 b22112
theorem b22048_22144 : (i : ℕ) → (22048 ≤ i) → (i < 22144) → test i=true := check_join b22048 b22080_22144
theorem b21952_22144 : (i : ℕ) → (21952 ≤ i) → (i < 22144) → test i=true := check_join b21952_22048 b22048_22144
theorem b21760_22144 : (i : ℕ) → (21760 ≤ i) → (i < 22144) → test i=true := check_join b21760_21952 b21952_22144
theorem b21408_22144 : (i : ℕ) → (21408 ≤ i) → (i < 22144) → test i=true := check_join b21408_21760 b21760_22144
theorem b20672_22144 : (i : ℕ) → (20672 ≤ i) → (i < 22144) → test i=true := check_join b20672_21408 b21408_22144
theorem b22144_22208 : (i : ℕ) → (22144 ≤ i) → (i < 22208) → test i=true := check_join b22144 b22176
theorem b22240_22304 : (i : ℕ) → (22240 ≤ i) → (i < 22304) → test i=true := check_join b22240 b22272
theorem b22208_22304 : (i : ℕ) → (22208 ≤ i) → (i < 22304) → test i=true := check_join b22208 b22240_22304
theorem b22144_22304 : (i : ℕ) → (22144 ≤ i) → (i < 22304) → test i=true := check_join b22144_22208 b22208_22304
theorem b22336_22400 : (i : ℕ) → (22336 ≤ i) → (i < 22400) → test i=true := check_join b22336 b22368
theorem b22304_22400 : (i : ℕ) → (22304 ≤ i) → (i < 22400) → test i=true := check_join b22304 b22336_22400
theorem b22432_22496 : (i : ℕ) → (22432 ≤ i) → (i < 22496) → test i=true := check_join b22432 b22464
theorem b22400_22496 : (i : ℕ) → (22400 ≤ i) → (i < 22496) → test i=true := check_join b22400 b22432_22496
theorem b22304_22496 : (i : ℕ) → (22304 ≤ i) → (i < 22496) → test i=true := check_join b22304_22400 b22400_22496
theorem b22144_22496 : (i : ℕ) → (22144 ≤ i) → (i < 22496) → test i=true := check_join b22144_22304 b22304_22496
theorem b22528_22592 : (i : ℕ) → (22528 ≤ i) → (i < 22592) → test i=true := check_join b22528 b22560
theorem b22496_22592 : (i : ℕ) → (22496 ≤ i) → (i < 22592) → test i=true := check_join b22496 b22528_22592
theorem b22624_22688 : (i : ℕ) → (22624 ≤ i) → (i < 22688) → test i=true := check_join b22624 b22656
theorem b22592_22688 : (i : ℕ) → (22592 ≤ i) → (i < 22688) → test i=true := check_join b22592 b22624_22688
theorem b22496_22688 : (i : ℕ) → (22496 ≤ i) → (i < 22688) → test i=true := check_join b22496_22592 b22592_22688
theorem b22720_22784 : (i : ℕ) → (22720 ≤ i) → (i < 22784) → test i=true := check_join b22720 b22752
theorem b22688_22784 : (i : ℕ) → (22688 ≤ i) → (i < 22784) → test i=true := check_join b22688 b22720_22784
theorem b22816_22880 : (i : ℕ) → (22816 ≤ i) → (i < 22880) → test i=true := check_join b22816 b22848
theorem b22784_22880 : (i : ℕ) → (22784 ≤ i) → (i < 22880) → test i=true := check_join b22784 b22816_22880
theorem b22688_22880 : (i : ℕ) → (22688 ≤ i) → (i < 22880) → test i=true := check_join b22688_22784 b22784_22880
theorem b22496_22880 : (i : ℕ) → (22496 ≤ i) → (i < 22880) → test i=true := check_join b22496_22688 b22688_22880
theorem b22144_22880 : (i : ℕ) → (22144 ≤ i) → (i < 22880) → test i=true := check_join b22144_22496 b22496_22880
theorem b22912_22976 : (i : ℕ) → (22912 ≤ i) → (i < 22976) → test i=true := check_join b22912 b22944
theorem b22880_22976 : (i : ℕ) → (22880 ≤ i) → (i < 22976) → test i=true := check_join b22880 b22912_22976
theorem b23008_23072 : (i : ℕ) → (23008 ≤ i) → (i < 23072) → test i=true := check_join b23008 b23040
theorem b22976_23072 : (i : ℕ) → (22976 ≤ i) → (i < 23072) → test i=true := check_join b22976 b23008_23072
theorem b22880_23072 : (i : ℕ) → (22880 ≤ i) → (i < 23072) → test i=true := check_join b22880_22976 b22976_23072
theorem b23104_23168 : (i : ℕ) → (23104 ≤ i) → (i < 23168) → test i=true := check_join b23104 b23136
theorem b23072_23168 : (i : ℕ) → (23072 ≤ i) → (i < 23168) → test i=true := check_join b23072 b23104_23168
theorem b23200_23264 : (i : ℕ) → (23200 ≤ i) → (i < 23264) → test i=true := check_join b23200 b23232
theorem b23168_23264 : (i : ℕ) → (23168 ≤ i) → (i < 23264) → test i=true := check_join b23168 b23200_23264
theorem b23072_23264 : (i : ℕ) → (23072 ≤ i) → (i < 23264) → test i=true := check_join b23072_23168 b23168_23264
theorem b22880_23264 : (i : ℕ) → (22880 ≤ i) → (i < 23264) → test i=true := check_join b22880_23072 b23072_23264
theorem b23296_23360 : (i : ℕ) → (23296 ≤ i) → (i < 23360) → test i=true := check_join b23296 b23328
theorem b23264_23360 : (i : ℕ) → (23264 ≤ i) → (i < 23360) → test i=true := check_join b23264 b23296_23360
theorem b23392_23456 : (i : ℕ) → (23392 ≤ i) → (i < 23456) → test i=true := check_join b23392 b23424
theorem b23360_23456 : (i : ℕ) → (23360 ≤ i) → (i < 23456) → test i=true := check_join b23360 b23392_23456
theorem b23264_23456 : (i : ℕ) → (23264 ≤ i) → (i < 23456) → test i=true := check_join b23264_23360 b23360_23456
theorem b23488_23552 : (i : ℕ) → (23488 ≤ i) → (i < 23552) → test i=true := check_join b23488 b23520
theorem b23456_23552 : (i : ℕ) → (23456 ≤ i) → (i < 23552) → test i=true := check_join b23456 b23488_23552
theorem b23584_23640 : (i : ℕ) → (23584 ≤ i) → (i < 23640) → test i=true := check_join b23584 b23616
theorem b23552_23640 : (i : ℕ) → (23552 ≤ i) → (i < 23640) → test i=true := check_join b23552 b23584_23640
theorem b23456_23640 : (i : ℕ) → (23456 ≤ i) → (i < 23640) → test i=true := check_join b23456_23552 b23552_23640
theorem b23264_23640 : (i : ℕ) → (23264 ≤ i) → (i < 23640) → test i=true := check_join b23264_23456 b23456_23640
theorem b22880_23640 : (i : ℕ) → (22880 ≤ i) → (i < 23640) → test i=true := check_join b22880_23264 b23264_23640
theorem b22144_23640 : (i : ℕ) → (22144 ≤ i) → (i < 23640) → test i=true := check_join b22144_22880 b22880_23640
theorem b20672_23640 : (i : ℕ) → (20672 ≤ i) → (i < 23640) → test i=true := check_join b20672_22144 b22144_23640
theorem b17728_23640 : (i : ℕ) → (17728 ≤ i) → (i < 23640) → test i=true := check_join b17728_20672 b20672_23640
theorem b11808_23640 : (i : ℕ) → (11808 ≤ i) → (i < 23640) → test i=true := check_join b11808_17728 b17728_23640
theorem b0_23640 : (i : ℕ) → (0 ≤ i) → (i < 23640) → test i=true := check_join b0_11808 b11808_23640
theorem sound (i : ℕ) (h : i<23640) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_23640 j (Nat.zero_le _) hj) i h
end FiroozCount.HighLossRanks15
#print axioms FiroozCount.HighLossRanks15.sound
