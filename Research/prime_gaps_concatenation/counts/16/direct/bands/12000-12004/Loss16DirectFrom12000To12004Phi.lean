import Loss16DirectFrom12000To12004Check0
import Loss16DirectFrom12000To12004Check1
import Loss16DirectFrom12000To12004Check2
import Loss16DirectFrom12000To12004Check3
import Loss16DirectFrom12000To12004Check4
import Loss16DirectFrom12000To12004Check5
import Loss16DirectFrom12000To12004Check6
import Loss16DirectFrom12000To12004Check7
import Loss16DirectFrom12000To12004Check8
import Loss16DirectFrom12000To12004Check9
import Loss16DirectFrom12000To12004Check10
import Loss16DirectFrom12000To12004Check11
import Loss16DirectFrom12000To12004Check12
import Loss16DirectFrom12000To12004Check13
import Loss16DirectFrom12000To12004Check14
import Loss16DirectFrom12000To12004Check15
import Loss16DirectFrom12000To12004Check16
import Loss16DirectFrom12000To12004Check17
import Loss16DirectFrom12000To12004Check18
import Loss16DirectFrom12000To12004Check19
import Loss16DirectFrom12000To12004Check20
import Loss16DirectFrom12000To12004Check21
import Loss16DirectFrom12000To12004Check22
import Loss16DirectFrom12000To12004Check23
import Loss16DirectFrom12000To12004Check24
import Loss16DirectFrom12000To12004Check25
import Loss16DirectFrom12000To12004Check26
import Loss16DirectFrom12000To12004Check27
import Loss16DirectFrom12000To12004Check28
import Loss16DirectFrom12000To12004Check29
import Loss16DirectFrom12000To12004Check30
import Loss16DirectFrom12000To12004Check31
import Loss16DirectFrom12000To12004Check32
import Loss16DirectFrom12000To12004Check33
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss16DirectFrom12000To12004
theorem b0_16 : (i : ℕ) → (0 ≤ i) → (i < 16) → test i=true := check_join b0 b8
theorem b16_32 : (i : ℕ) → (16 ≤ i) → (i < 32) → test i=true := check_join b16 b24
theorem b0_32 : (i : ℕ) → (0 ≤ i) → (i < 32) → test i=true := check_join b0_16 b16_32
theorem b32_48 : (i : ℕ) → (32 ≤ i) → (i < 48) → test i=true := check_join b32 b40
theorem b48_64 : (i : ℕ) → (48 ≤ i) → (i < 64) → test i=true := check_join b48 b56
theorem b32_64 : (i : ℕ) → (32 ≤ i) → (i < 64) → test i=true := check_join b32_48 b48_64
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0_32 b32_64
theorem b64_80 : (i : ℕ) → (64 ≤ i) → (i < 80) → test i=true := check_join b64 b72
theorem b80_96 : (i : ℕ) → (80 ≤ i) → (i < 96) → test i=true := check_join b80 b88
theorem b64_96 : (i : ℕ) → (64 ≤ i) → (i < 96) → test i=true := check_join b64_80 b80_96
theorem b96_112 : (i : ℕ) → (96 ≤ i) → (i < 112) → test i=true := check_join b96 b104
theorem b112_128 : (i : ℕ) → (112 ≤ i) → (i < 128) → test i=true := check_join b112 b120
theorem b96_128 : (i : ℕ) → (96 ≤ i) → (i < 128) → test i=true := check_join b96_112 b112_128
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64_96 b96_128
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_144 : (i : ℕ) → (128 ≤ i) → (i < 144) → test i=true := check_join b128 b136
theorem b144_160 : (i : ℕ) → (144 ≤ i) → (i < 160) → test i=true := check_join b144 b152
theorem b128_160 : (i : ℕ) → (128 ≤ i) → (i < 160) → test i=true := check_join b128_144 b144_160
theorem b160_176 : (i : ℕ) → (160 ≤ i) → (i < 176) → test i=true := check_join b160 b168
theorem b176_192 : (i : ℕ) → (176 ≤ i) → (i < 192) → test i=true := check_join b176 b184
theorem b160_192 : (i : ℕ) → (160 ≤ i) → (i < 192) → test i=true := check_join b160_176 b176_192
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128_160 b160_192
theorem b192_208 : (i : ℕ) → (192 ≤ i) → (i < 208) → test i=true := check_join b192 b200
theorem b208_224 : (i : ℕ) → (208 ≤ i) → (i < 224) → test i=true := check_join b208 b216
theorem b192_224 : (i : ℕ) → (192 ≤ i) → (i < 224) → test i=true := check_join b192_208 b208_224
theorem b224_240 : (i : ℕ) → (224 ≤ i) → (i < 240) → test i=true := check_join b224 b232
theorem b248_264 : (i : ℕ) → (248 ≤ i) → (i < 264) → test i=true := check_join b248 b256
theorem b240_264 : (i : ℕ) → (240 ≤ i) → (i < 264) → test i=true := check_join b240 b248_264
theorem b224_264 : (i : ℕ) → (224 ≤ i) → (i < 264) → test i=true := check_join b224_240 b240_264
theorem b192_264 : (i : ℕ) → (192 ≤ i) → (i < 264) → test i=true := check_join b192_224 b224_264
theorem b128_264 : (i : ℕ) → (128 ≤ i) → (i < 264) → test i=true := check_join b128_192 b192_264
theorem b0_264 : (i : ℕ) → (0 ≤ i) → (i < 264) → test i=true := check_join b0_128 b128_264
theorem b264_280 : (i : ℕ) → (264 ≤ i) → (i < 280) → test i=true := check_join b264 b272
theorem b280_296 : (i : ℕ) → (280 ≤ i) → (i < 296) → test i=true := check_join b280 b288
theorem b264_296 : (i : ℕ) → (264 ≤ i) → (i < 296) → test i=true := check_join b264_280 b280_296
theorem b296_312 : (i : ℕ) → (296 ≤ i) → (i < 312) → test i=true := check_join b296 b304
theorem b312_328 : (i : ℕ) → (312 ≤ i) → (i < 328) → test i=true := check_join b312 b320
theorem b296_328 : (i : ℕ) → (296 ≤ i) → (i < 328) → test i=true := check_join b296_312 b312_328
theorem b264_328 : (i : ℕ) → (264 ≤ i) → (i < 328) → test i=true := check_join b264_296 b296_328
theorem b328_344 : (i : ℕ) → (328 ≤ i) → (i < 344) → test i=true := check_join b328 b336
theorem b344_360 : (i : ℕ) → (344 ≤ i) → (i < 360) → test i=true := check_join b344 b352
theorem b328_360 : (i : ℕ) → (328 ≤ i) → (i < 360) → test i=true := check_join b328_344 b344_360
theorem b360_376 : (i : ℕ) → (360 ≤ i) → (i < 376) → test i=true := check_join b360 b368
theorem b376_392 : (i : ℕ) → (376 ≤ i) → (i < 392) → test i=true := check_join b376 b384
theorem b360_392 : (i : ℕ) → (360 ≤ i) → (i < 392) → test i=true := check_join b360_376 b376_392
theorem b328_392 : (i : ℕ) → (328 ≤ i) → (i < 392) → test i=true := check_join b328_360 b360_392
theorem b264_392 : (i : ℕ) → (264 ≤ i) → (i < 392) → test i=true := check_join b264_328 b328_392
theorem b392_408 : (i : ℕ) → (392 ≤ i) → (i < 408) → test i=true := check_join b392 b400
theorem b408_424 : (i : ℕ) → (408 ≤ i) → (i < 424) → test i=true := check_join b408 b416
theorem b392_424 : (i : ℕ) → (392 ≤ i) → (i < 424) → test i=true := check_join b392_408 b408_424
theorem b424_440 : (i : ℕ) → (424 ≤ i) → (i < 440) → test i=true := check_join b424 b432
theorem b440_456 : (i : ℕ) → (440 ≤ i) → (i < 456) → test i=true := check_join b440 b448
theorem b424_456 : (i : ℕ) → (424 ≤ i) → (i < 456) → test i=true := check_join b424_440 b440_456
theorem b392_456 : (i : ℕ) → (392 ≤ i) → (i < 456) → test i=true := check_join b392_424 b424_456
theorem b456_472 : (i : ℕ) → (456 ≤ i) → (i < 472) → test i=true := check_join b456 b464
theorem b472_488 : (i : ℕ) → (472 ≤ i) → (i < 488) → test i=true := check_join b472 b480
theorem b456_488 : (i : ℕ) → (456 ≤ i) → (i < 488) → test i=true := check_join b456_472 b472_488
theorem b488_504 : (i : ℕ) → (488 ≤ i) → (i < 504) → test i=true := check_join b488 b496
theorem b512_528 : (i : ℕ) → (512 ≤ i) → (i < 528) → test i=true := check_join b512 b520
theorem b504_528 : (i : ℕ) → (504 ≤ i) → (i < 528) → test i=true := check_join b504 b512_528
theorem b488_528 : (i : ℕ) → (488 ≤ i) → (i < 528) → test i=true := check_join b488_504 b504_528
theorem b456_528 : (i : ℕ) → (456 ≤ i) → (i < 528) → test i=true := check_join b456_488 b488_528
theorem b392_528 : (i : ℕ) → (392 ≤ i) → (i < 528) → test i=true := check_join b392_456 b456_528
theorem b264_528 : (i : ℕ) → (264 ≤ i) → (i < 528) → test i=true := check_join b264_392 b392_528
theorem b0_528 : (i : ℕ) → (0 ≤ i) → (i < 528) → test i=true := check_join b0_264 b264_528
theorem b528_544 : (i : ℕ) → (528 ≤ i) → (i < 544) → test i=true := check_join b528 b536
theorem b544_560 : (i : ℕ) → (544 ≤ i) → (i < 560) → test i=true := check_join b544 b552
theorem b528_560 : (i : ℕ) → (528 ≤ i) → (i < 560) → test i=true := check_join b528_544 b544_560
theorem b560_576 : (i : ℕ) → (560 ≤ i) → (i < 576) → test i=true := check_join b560 b568
theorem b576_592 : (i : ℕ) → (576 ≤ i) → (i < 592) → test i=true := check_join b576 b584
theorem b560_592 : (i : ℕ) → (560 ≤ i) → (i < 592) → test i=true := check_join b560_576 b576_592
theorem b528_592 : (i : ℕ) → (528 ≤ i) → (i < 592) → test i=true := check_join b528_560 b560_592
theorem b592_608 : (i : ℕ) → (592 ≤ i) → (i < 608) → test i=true := check_join b592 b600
theorem b608_624 : (i : ℕ) → (608 ≤ i) → (i < 624) → test i=true := check_join b608 b616
theorem b592_624 : (i : ℕ) → (592 ≤ i) → (i < 624) → test i=true := check_join b592_608 b608_624
theorem b624_640 : (i : ℕ) → (624 ≤ i) → (i < 640) → test i=true := check_join b624 b632
theorem b640_656 : (i : ℕ) → (640 ≤ i) → (i < 656) → test i=true := check_join b640 b648
theorem b624_656 : (i : ℕ) → (624 ≤ i) → (i < 656) → test i=true := check_join b624_640 b640_656
theorem b592_656 : (i : ℕ) → (592 ≤ i) → (i < 656) → test i=true := check_join b592_624 b624_656
theorem b528_656 : (i : ℕ) → (528 ≤ i) → (i < 656) → test i=true := check_join b528_592 b592_656
theorem b656_672 : (i : ℕ) → (656 ≤ i) → (i < 672) → test i=true := check_join b656 b664
theorem b672_688 : (i : ℕ) → (672 ≤ i) → (i < 688) → test i=true := check_join b672 b680
theorem b656_688 : (i : ℕ) → (656 ≤ i) → (i < 688) → test i=true := check_join b656_672 b672_688
theorem b688_704 : (i : ℕ) → (688 ≤ i) → (i < 704) → test i=true := check_join b688 b696
theorem b704_720 : (i : ℕ) → (704 ≤ i) → (i < 720) → test i=true := check_join b704 b712
theorem b688_720 : (i : ℕ) → (688 ≤ i) → (i < 720) → test i=true := check_join b688_704 b704_720
theorem b656_720 : (i : ℕ) → (656 ≤ i) → (i < 720) → test i=true := check_join b656_688 b688_720
theorem b720_736 : (i : ℕ) → (720 ≤ i) → (i < 736) → test i=true := check_join b720 b728
theorem b736_752 : (i : ℕ) → (736 ≤ i) → (i < 752) → test i=true := check_join b736 b744
theorem b720_752 : (i : ℕ) → (720 ≤ i) → (i < 752) → test i=true := check_join b720_736 b736_752
theorem b752_768 : (i : ℕ) → (752 ≤ i) → (i < 768) → test i=true := check_join b752 b760
theorem b776_792 : (i : ℕ) → (776 ≤ i) → (i < 792) → test i=true := check_join b776 b784
theorem b768_792 : (i : ℕ) → (768 ≤ i) → (i < 792) → test i=true := check_join b768 b776_792
theorem b752_792 : (i : ℕ) → (752 ≤ i) → (i < 792) → test i=true := check_join b752_768 b768_792
theorem b720_792 : (i : ℕ) → (720 ≤ i) → (i < 792) → test i=true := check_join b720_752 b752_792
theorem b656_792 : (i : ℕ) → (656 ≤ i) → (i < 792) → test i=true := check_join b656_720 b720_792
theorem b528_792 : (i : ℕ) → (528 ≤ i) → (i < 792) → test i=true := check_join b528_656 b656_792
theorem b792_808 : (i : ℕ) → (792 ≤ i) → (i < 808) → test i=true := check_join b792 b800
theorem b808_824 : (i : ℕ) → (808 ≤ i) → (i < 824) → test i=true := check_join b808 b816
theorem b792_824 : (i : ℕ) → (792 ≤ i) → (i < 824) → test i=true := check_join b792_808 b808_824
theorem b824_840 : (i : ℕ) → (824 ≤ i) → (i < 840) → test i=true := check_join b824 b832
theorem b840_856 : (i : ℕ) → (840 ≤ i) → (i < 856) → test i=true := check_join b840 b848
theorem b824_856 : (i : ℕ) → (824 ≤ i) → (i < 856) → test i=true := check_join b824_840 b840_856
theorem b792_856 : (i : ℕ) → (792 ≤ i) → (i < 856) → test i=true := check_join b792_824 b824_856
theorem b856_872 : (i : ℕ) → (856 ≤ i) → (i < 872) → test i=true := check_join b856 b864
theorem b872_888 : (i : ℕ) → (872 ≤ i) → (i < 888) → test i=true := check_join b872 b880
theorem b856_888 : (i : ℕ) → (856 ≤ i) → (i < 888) → test i=true := check_join b856_872 b872_888
theorem b888_904 : (i : ℕ) → (888 ≤ i) → (i < 904) → test i=true := check_join b888 b896
theorem b904_920 : (i : ℕ) → (904 ≤ i) → (i < 920) → test i=true := check_join b904 b912
theorem b888_920 : (i : ℕ) → (888 ≤ i) → (i < 920) → test i=true := check_join b888_904 b904_920
theorem b856_920 : (i : ℕ) → (856 ≤ i) → (i < 920) → test i=true := check_join b856_888 b888_920
theorem b792_920 : (i : ℕ) → (792 ≤ i) → (i < 920) → test i=true := check_join b792_856 b856_920
theorem b920_936 : (i : ℕ) → (920 ≤ i) → (i < 936) → test i=true := check_join b920 b928
theorem b936_952 : (i : ℕ) → (936 ≤ i) → (i < 952) → test i=true := check_join b936 b944
theorem b920_952 : (i : ℕ) → (920 ≤ i) → (i < 952) → test i=true := check_join b920_936 b936_952
theorem b952_968 : (i : ℕ) → (952 ≤ i) → (i < 968) → test i=true := check_join b952 b960
theorem b968_984 : (i : ℕ) → (968 ≤ i) → (i < 984) → test i=true := check_join b968 b976
theorem b952_984 : (i : ℕ) → (952 ≤ i) → (i < 984) → test i=true := check_join b952_968 b968_984
theorem b920_984 : (i : ℕ) → (920 ≤ i) → (i < 984) → test i=true := check_join b920_952 b952_984
theorem b984_1000 : (i : ℕ) → (984 ≤ i) → (i < 1000) → test i=true := check_join b984 b992
theorem b1000_1016 : (i : ℕ) → (1000 ≤ i) → (i < 1016) → test i=true := check_join b1000 b1008
theorem b984_1016 : (i : ℕ) → (984 ≤ i) → (i < 1016) → test i=true := check_join b984_1000 b1000_1016
theorem b1016_1032 : (i : ℕ) → (1016 ≤ i) → (i < 1032) → test i=true := check_join b1016 b1024
theorem b1040_1056 : (i : ℕ) → (1040 ≤ i) → (i < 1056) → test i=true := check_join b1040 b1048
theorem b1032_1056 : (i : ℕ) → (1032 ≤ i) → (i < 1056) → test i=true := check_join b1032 b1040_1056
theorem b1016_1056 : (i : ℕ) → (1016 ≤ i) → (i < 1056) → test i=true := check_join b1016_1032 b1032_1056
theorem b984_1056 : (i : ℕ) → (984 ≤ i) → (i < 1056) → test i=true := check_join b984_1016 b1016_1056
theorem b920_1056 : (i : ℕ) → (920 ≤ i) → (i < 1056) → test i=true := check_join b920_984 b984_1056
theorem b792_1056 : (i : ℕ) → (792 ≤ i) → (i < 1056) → test i=true := check_join b792_920 b920_1056
theorem b528_1056 : (i : ℕ) → (528 ≤ i) → (i < 1056) → test i=true := check_join b528_792 b792_1056
theorem b0_1056 : (i : ℕ) → (0 ≤ i) → (i < 1056) → test i=true := check_join b0_528 b528_1056
theorem b1056_1072 : (i : ℕ) → (1056 ≤ i) → (i < 1072) → test i=true := check_join b1056 b1064
theorem b1072_1088 : (i : ℕ) → (1072 ≤ i) → (i < 1088) → test i=true := check_join b1072 b1080
theorem b1056_1088 : (i : ℕ) → (1056 ≤ i) → (i < 1088) → test i=true := check_join b1056_1072 b1072_1088
theorem b1088_1104 : (i : ℕ) → (1088 ≤ i) → (i < 1104) → test i=true := check_join b1088 b1096
theorem b1104_1120 : (i : ℕ) → (1104 ≤ i) → (i < 1120) → test i=true := check_join b1104 b1112
theorem b1088_1120 : (i : ℕ) → (1088 ≤ i) → (i < 1120) → test i=true := check_join b1088_1104 b1104_1120
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056_1088 b1088_1120
theorem b1120_1136 : (i : ℕ) → (1120 ≤ i) → (i < 1136) → test i=true := check_join b1120 b1128
theorem b1136_1152 : (i : ℕ) → (1136 ≤ i) → (i < 1152) → test i=true := check_join b1136 b1144
theorem b1120_1152 : (i : ℕ) → (1120 ≤ i) → (i < 1152) → test i=true := check_join b1120_1136 b1136_1152
theorem b1152_1168 : (i : ℕ) → (1152 ≤ i) → (i < 1168) → test i=true := check_join b1152 b1160
theorem b1168_1184 : (i : ℕ) → (1168 ≤ i) → (i < 1184) → test i=true := check_join b1168 b1176
theorem b1152_1184 : (i : ℕ) → (1152 ≤ i) → (i < 1184) → test i=true := check_join b1152_1168 b1168_1184
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120_1152 b1152_1184
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b1184_1200 : (i : ℕ) → (1184 ≤ i) → (i < 1200) → test i=true := check_join b1184 b1192
theorem b1200_1216 : (i : ℕ) → (1200 ≤ i) → (i < 1216) → test i=true := check_join b1200 b1208
theorem b1184_1216 : (i : ℕ) → (1184 ≤ i) → (i < 1216) → test i=true := check_join b1184_1200 b1200_1216
theorem b1216_1232 : (i : ℕ) → (1216 ≤ i) → (i < 1232) → test i=true := check_join b1216 b1224
theorem b1232_1248 : (i : ℕ) → (1232 ≤ i) → (i < 1248) → test i=true := check_join b1232 b1240
theorem b1216_1248 : (i : ℕ) → (1216 ≤ i) → (i < 1248) → test i=true := check_join b1216_1232 b1232_1248
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184_1216 b1216_1248
theorem b1248_1264 : (i : ℕ) → (1248 ≤ i) → (i < 1264) → test i=true := check_join b1248 b1256
theorem b1264_1280 : (i : ℕ) → (1264 ≤ i) → (i < 1280) → test i=true := check_join b1264 b1272
theorem b1248_1280 : (i : ℕ) → (1248 ≤ i) → (i < 1280) → test i=true := check_join b1248_1264 b1264_1280
theorem b1280_1296 : (i : ℕ) → (1280 ≤ i) → (i < 1296) → test i=true := check_join b1280 b1288
theorem b1304_1320 : (i : ℕ) → (1304 ≤ i) → (i < 1320) → test i=true := check_join b1304 b1312
theorem b1296_1320 : (i : ℕ) → (1296 ≤ i) → (i < 1320) → test i=true := check_join b1296 b1304_1320
theorem b1280_1320 : (i : ℕ) → (1280 ≤ i) → (i < 1320) → test i=true := check_join b1280_1296 b1296_1320
theorem b1248_1320 : (i : ℕ) → (1248 ≤ i) → (i < 1320) → test i=true := check_join b1248_1280 b1280_1320
theorem b1184_1320 : (i : ℕ) → (1184 ≤ i) → (i < 1320) → test i=true := check_join b1184_1248 b1248_1320
theorem b1056_1320 : (i : ℕ) → (1056 ≤ i) → (i < 1320) → test i=true := check_join b1056_1184 b1184_1320
theorem b1320_1336 : (i : ℕ) → (1320 ≤ i) → (i < 1336) → test i=true := check_join b1320 b1328
theorem b1336_1352 : (i : ℕ) → (1336 ≤ i) → (i < 1352) → test i=true := check_join b1336 b1344
theorem b1320_1352 : (i : ℕ) → (1320 ≤ i) → (i < 1352) → test i=true := check_join b1320_1336 b1336_1352
theorem b1352_1368 : (i : ℕ) → (1352 ≤ i) → (i < 1368) → test i=true := check_join b1352 b1360
theorem b1368_1384 : (i : ℕ) → (1368 ≤ i) → (i < 1384) → test i=true := check_join b1368 b1376
theorem b1352_1384 : (i : ℕ) → (1352 ≤ i) → (i < 1384) → test i=true := check_join b1352_1368 b1368_1384
theorem b1320_1384 : (i : ℕ) → (1320 ≤ i) → (i < 1384) → test i=true := check_join b1320_1352 b1352_1384
theorem b1384_1400 : (i : ℕ) → (1384 ≤ i) → (i < 1400) → test i=true := check_join b1384 b1392
theorem b1400_1416 : (i : ℕ) → (1400 ≤ i) → (i < 1416) → test i=true := check_join b1400 b1408
theorem b1384_1416 : (i : ℕ) → (1384 ≤ i) → (i < 1416) → test i=true := check_join b1384_1400 b1400_1416
theorem b1416_1432 : (i : ℕ) → (1416 ≤ i) → (i < 1432) → test i=true := check_join b1416 b1424
theorem b1432_1448 : (i : ℕ) → (1432 ≤ i) → (i < 1448) → test i=true := check_join b1432 b1440
theorem b1416_1448 : (i : ℕ) → (1416 ≤ i) → (i < 1448) → test i=true := check_join b1416_1432 b1432_1448
theorem b1384_1448 : (i : ℕ) → (1384 ≤ i) → (i < 1448) → test i=true := check_join b1384_1416 b1416_1448
theorem b1320_1448 : (i : ℕ) → (1320 ≤ i) → (i < 1448) → test i=true := check_join b1320_1384 b1384_1448
theorem b1448_1464 : (i : ℕ) → (1448 ≤ i) → (i < 1464) → test i=true := check_join b1448 b1456
theorem b1464_1480 : (i : ℕ) → (1464 ≤ i) → (i < 1480) → test i=true := check_join b1464 b1472
theorem b1448_1480 : (i : ℕ) → (1448 ≤ i) → (i < 1480) → test i=true := check_join b1448_1464 b1464_1480
theorem b1480_1496 : (i : ℕ) → (1480 ≤ i) → (i < 1496) → test i=true := check_join b1480 b1488
theorem b1496_1512 : (i : ℕ) → (1496 ≤ i) → (i < 1512) → test i=true := check_join b1496 b1504
theorem b1480_1512 : (i : ℕ) → (1480 ≤ i) → (i < 1512) → test i=true := check_join b1480_1496 b1496_1512
theorem b1448_1512 : (i : ℕ) → (1448 ≤ i) → (i < 1512) → test i=true := check_join b1448_1480 b1480_1512
theorem b1512_1528 : (i : ℕ) → (1512 ≤ i) → (i < 1528) → test i=true := check_join b1512 b1520
theorem b1528_1544 : (i : ℕ) → (1528 ≤ i) → (i < 1544) → test i=true := check_join b1528 b1536
theorem b1512_1544 : (i : ℕ) → (1512 ≤ i) → (i < 1544) → test i=true := check_join b1512_1528 b1528_1544
theorem b1544_1560 : (i : ℕ) → (1544 ≤ i) → (i < 1560) → test i=true := check_join b1544 b1552
theorem b1568_1584 : (i : ℕ) → (1568 ≤ i) → (i < 1584) → test i=true := check_join b1568 b1576
theorem b1560_1584 : (i : ℕ) → (1560 ≤ i) → (i < 1584) → test i=true := check_join b1560 b1568_1584
theorem b1544_1584 : (i : ℕ) → (1544 ≤ i) → (i < 1584) → test i=true := check_join b1544_1560 b1560_1584
theorem b1512_1584 : (i : ℕ) → (1512 ≤ i) → (i < 1584) → test i=true := check_join b1512_1544 b1544_1584
theorem b1448_1584 : (i : ℕ) → (1448 ≤ i) → (i < 1584) → test i=true := check_join b1448_1512 b1512_1584
theorem b1320_1584 : (i : ℕ) → (1320 ≤ i) → (i < 1584) → test i=true := check_join b1320_1448 b1448_1584
theorem b1056_1584 : (i : ℕ) → (1056 ≤ i) → (i < 1584) → test i=true := check_join b1056_1320 b1320_1584
theorem b1584_1600 : (i : ℕ) → (1584 ≤ i) → (i < 1600) → test i=true := check_join b1584 b1592
theorem b1600_1616 : (i : ℕ) → (1600 ≤ i) → (i < 1616) → test i=true := check_join b1600 b1608
theorem b1584_1616 : (i : ℕ) → (1584 ≤ i) → (i < 1616) → test i=true := check_join b1584_1600 b1600_1616
theorem b1616_1632 : (i : ℕ) → (1616 ≤ i) → (i < 1632) → test i=true := check_join b1616 b1624
theorem b1632_1648 : (i : ℕ) → (1632 ≤ i) → (i < 1648) → test i=true := check_join b1632 b1640
theorem b1616_1648 : (i : ℕ) → (1616 ≤ i) → (i < 1648) → test i=true := check_join b1616_1632 b1632_1648
theorem b1584_1648 : (i : ℕ) → (1584 ≤ i) → (i < 1648) → test i=true := check_join b1584_1616 b1616_1648
theorem b1648_1664 : (i : ℕ) → (1648 ≤ i) → (i < 1664) → test i=true := check_join b1648 b1656
theorem b1664_1680 : (i : ℕ) → (1664 ≤ i) → (i < 1680) → test i=true := check_join b1664 b1672
theorem b1648_1680 : (i : ℕ) → (1648 ≤ i) → (i < 1680) → test i=true := check_join b1648_1664 b1664_1680
theorem b1680_1696 : (i : ℕ) → (1680 ≤ i) → (i < 1696) → test i=true := check_join b1680 b1688
theorem b1696_1712 : (i : ℕ) → (1696 ≤ i) → (i < 1712) → test i=true := check_join b1696 b1704
theorem b1680_1712 : (i : ℕ) → (1680 ≤ i) → (i < 1712) → test i=true := check_join b1680_1696 b1696_1712
theorem b1648_1712 : (i : ℕ) → (1648 ≤ i) → (i < 1712) → test i=true := check_join b1648_1680 b1680_1712
theorem b1584_1712 : (i : ℕ) → (1584 ≤ i) → (i < 1712) → test i=true := check_join b1584_1648 b1648_1712
theorem b1712_1728 : (i : ℕ) → (1712 ≤ i) → (i < 1728) → test i=true := check_join b1712 b1720
theorem b1728_1744 : (i : ℕ) → (1728 ≤ i) → (i < 1744) → test i=true := check_join b1728 b1736
theorem b1712_1744 : (i : ℕ) → (1712 ≤ i) → (i < 1744) → test i=true := check_join b1712_1728 b1728_1744
theorem b1744_1760 : (i : ℕ) → (1744 ≤ i) → (i < 1760) → test i=true := check_join b1744 b1752
theorem b1760_1776 : (i : ℕ) → (1760 ≤ i) → (i < 1776) → test i=true := check_join b1760 b1768
theorem b1744_1776 : (i : ℕ) → (1744 ≤ i) → (i < 1776) → test i=true := check_join b1744_1760 b1760_1776
theorem b1712_1776 : (i : ℕ) → (1712 ≤ i) → (i < 1776) → test i=true := check_join b1712_1744 b1744_1776
theorem b1776_1792 : (i : ℕ) → (1776 ≤ i) → (i < 1792) → test i=true := check_join b1776 b1784
theorem b1792_1808 : (i : ℕ) → (1792 ≤ i) → (i < 1808) → test i=true := check_join b1792 b1800
theorem b1776_1808 : (i : ℕ) → (1776 ≤ i) → (i < 1808) → test i=true := check_join b1776_1792 b1792_1808
theorem b1808_1824 : (i : ℕ) → (1808 ≤ i) → (i < 1824) → test i=true := check_join b1808 b1816
theorem b1832_1848 : (i : ℕ) → (1832 ≤ i) → (i < 1848) → test i=true := check_join b1832 b1840
theorem b1824_1848 : (i : ℕ) → (1824 ≤ i) → (i < 1848) → test i=true := check_join b1824 b1832_1848
theorem b1808_1848 : (i : ℕ) → (1808 ≤ i) → (i < 1848) → test i=true := check_join b1808_1824 b1824_1848
theorem b1776_1848 : (i : ℕ) → (1776 ≤ i) → (i < 1848) → test i=true := check_join b1776_1808 b1808_1848
theorem b1712_1848 : (i : ℕ) → (1712 ≤ i) → (i < 1848) → test i=true := check_join b1712_1776 b1776_1848
theorem b1584_1848 : (i : ℕ) → (1584 ≤ i) → (i < 1848) → test i=true := check_join b1584_1712 b1712_1848
theorem b1848_1864 : (i : ℕ) → (1848 ≤ i) → (i < 1864) → test i=true := check_join b1848 b1856
theorem b1864_1880 : (i : ℕ) → (1864 ≤ i) → (i < 1880) → test i=true := check_join b1864 b1872
theorem b1848_1880 : (i : ℕ) → (1848 ≤ i) → (i < 1880) → test i=true := check_join b1848_1864 b1864_1880
theorem b1880_1896 : (i : ℕ) → (1880 ≤ i) → (i < 1896) → test i=true := check_join b1880 b1888
theorem b1896_1912 : (i : ℕ) → (1896 ≤ i) → (i < 1912) → test i=true := check_join b1896 b1904
theorem b1880_1912 : (i : ℕ) → (1880 ≤ i) → (i < 1912) → test i=true := check_join b1880_1896 b1896_1912
theorem b1848_1912 : (i : ℕ) → (1848 ≤ i) → (i < 1912) → test i=true := check_join b1848_1880 b1880_1912
theorem b1912_1928 : (i : ℕ) → (1912 ≤ i) → (i < 1928) → test i=true := check_join b1912 b1920
theorem b1928_1944 : (i : ℕ) → (1928 ≤ i) → (i < 1944) → test i=true := check_join b1928 b1936
theorem b1912_1944 : (i : ℕ) → (1912 ≤ i) → (i < 1944) → test i=true := check_join b1912_1928 b1928_1944
theorem b1944_1960 : (i : ℕ) → (1944 ≤ i) → (i < 1960) → test i=true := check_join b1944 b1952
theorem b1968_1984 : (i : ℕ) → (1968 ≤ i) → (i < 1984) → test i=true := check_join b1968 b1976
theorem b1960_1984 : (i : ℕ) → (1960 ≤ i) → (i < 1984) → test i=true := check_join b1960 b1968_1984
theorem b1944_1984 : (i : ℕ) → (1944 ≤ i) → (i < 1984) → test i=true := check_join b1944_1960 b1960_1984
theorem b1912_1984 : (i : ℕ) → (1912 ≤ i) → (i < 1984) → test i=true := check_join b1912_1944 b1944_1984
theorem b1848_1984 : (i : ℕ) → (1848 ≤ i) → (i < 1984) → test i=true := check_join b1848_1912 b1912_1984
theorem b1984_2000 : (i : ℕ) → (1984 ≤ i) → (i < 2000) → test i=true := check_join b1984 b1992
theorem b2000_2016 : (i : ℕ) → (2000 ≤ i) → (i < 2016) → test i=true := check_join b2000 b2008
theorem b1984_2016 : (i : ℕ) → (1984 ≤ i) → (i < 2016) → test i=true := check_join b1984_2000 b2000_2016
theorem b2016_2032 : (i : ℕ) → (2016 ≤ i) → (i < 2032) → test i=true := check_join b2016 b2024
theorem b2032_2048 : (i : ℕ) → (2032 ≤ i) → (i < 2048) → test i=true := check_join b2032 b2040
theorem b2016_2048 : (i : ℕ) → (2016 ≤ i) → (i < 2048) → test i=true := check_join b2016_2032 b2032_2048
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984_2016 b2016_2048
theorem b2048_2064 : (i : ℕ) → (2048 ≤ i) → (i < 2064) → test i=true := check_join b2048 b2056
theorem b2064_2080 : (i : ℕ) → (2064 ≤ i) → (i < 2080) → test i=true := check_join b2064 b2072
theorem b2048_2080 : (i : ℕ) → (2048 ≤ i) → (i < 2080) → test i=true := check_join b2048_2064 b2064_2080
theorem b2080_2096 : (i : ℕ) → (2080 ≤ i) → (i < 2096) → test i=true := check_join b2080 b2088
theorem b2104_2116 : (i : ℕ) → (2104 ≤ i) → (i < 2116) → test i=true := check_join b2104 b2112
theorem b2096_2116 : (i : ℕ) → (2096 ≤ i) → (i < 2116) → test i=true := check_join b2096 b2104_2116
theorem b2080_2116 : (i : ℕ) → (2080 ≤ i) → (i < 2116) → test i=true := check_join b2080_2096 b2096_2116
theorem b2048_2116 : (i : ℕ) → (2048 ≤ i) → (i < 2116) → test i=true := check_join b2048_2080 b2080_2116
theorem b1984_2116 : (i : ℕ) → (1984 ≤ i) → (i < 2116) → test i=true := check_join b1984_2048 b2048_2116
theorem b1848_2116 : (i : ℕ) → (1848 ≤ i) → (i < 2116) → test i=true := check_join b1848_1984 b1984_2116
theorem b1584_2116 : (i : ℕ) → (1584 ≤ i) → (i < 2116) → test i=true := check_join b1584_1848 b1848_2116
theorem b1056_2116 : (i : ℕ) → (1056 ≤ i) → (i < 2116) → test i=true := check_join b1056_1584 b1584_2116
theorem b0_2116 : (i : ℕ) → (0 ≤ i) → (i < 2116) → test i=true := check_join b0_1056 b1056_2116
theorem sound (i : ℕ) (h : i<2116) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  indexed_grid_sound DirectIn16Rank14Grid200.leaves DirectAtlasGrid200.valid DirectIn16Rank14Grid200.admissible DirectIn16Rank14Grid200.ranks Lmo16.index_actual (fun j hj=>b0_2116 j (Nat.zero_le _) hj) i h
end FiroozCount.Loss16DirectFrom12000To12004
#print axioms FiroozCount.Loss16DirectFrom12000To12004.sound
