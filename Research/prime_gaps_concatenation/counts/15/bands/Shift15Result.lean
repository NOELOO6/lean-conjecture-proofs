import Shift15Part0
import Shift15Part1
import Shift15Part2
import Shift15Part3
import Shift15Part4
import Shift15Part5
import Shift15Part6
import Shift15Part7
import Shift15Part8
import Shift15Part9
import Shift15Part10
import Shift15Part11
import Shift15Part12
import Shift15Part13
import Shift15Part14
import Shift15Part15
import Shift15Part16
import Shift15Part17
import Shift15Part18
import Shift15Part19
import Shift15Part20
import Shift15Part21
import Shift15Part22
import Shift15Part23
import Shift15Part24
import Shift15Part25
import Shift15Part26
import Shift15Part27
import Shift15Part28
import Shift15Part29
import Shift15Part30
import Shift15Part31
import Shift15Part32
import Shift15Part33
import Shift15Part34
import Shift15Part35
import Shift15Part36
import Shift15Part37
import Shift15Part38
import Shift15Part39
import Shift15Part40
import Shift15Part41
import Shift15Part42
import Shift15Part43
import Shift15Part44
import Shift15Part45
import Shift15Part46
import Shift15Part47
import Shift15Part48
import Shift15Part49
import Shift15Part50
import Shift15Part51
import Shift15Part52
import Shift15Part53
import Shift15Part54
import Shift15Part55
import Shift15Part56
import Shift15Part57
import Shift15Part58
import Shift15Part59
import Shift15Part60
import Shift15Part61
import Shift15Part62
import Shift15Part63
import Shift15Part64
import Shift15Part65
import Shift15Part66
import Shift15Part67
import Shift15Part68
import Shift15Part69
import Shift15Part70
import Shift15Part71
import Shift15Part72
import Shift15Part73
import Shift15Part74
import Shift15Part75
import Shift15Part76
import Shift15Part77
import Shift15Part78
import Shift15Part79
import Shift15Part80
import Shift15Part81
import Shift15Part82
import Shift15Part83
import Shift15Part84
import Shift15Part85
import Shift15Part86
import Shift15Part87
import Shift15Part88
import Shift15Part89
import Shift15Part90
import Shift15Part91
import Shift15Part92
import Shift15Part93
import Shift15Part94
import Shift15Part95
import Shift15Part96
import Shift15Part97
import Shift15Part98
import Shift15Part99
import Shift15Part100
import Shift15Part101
import Shift15Part102
import Shift15Part103
import Shift15Part104
import Shift15Part105
import Shift15Part106
import Shift15Part107
import Shift15Part108
import Shift15Part109
import Shift15Part110
import Shift15Part111
import Shift15Part112
import Shift15Part113
import Shift15Part114
import Shift15Part115
import Shift15Part116
import Shift15Part117
import Shift15Part118
import Shift15Part119
import Shift15Part120
import Shift15Part121
import Shift15Part122
import Shift15Part123
import Shift15Part124
import Shift15Part125
import Shift15Part126
import Shift15Part127
import Shift15Part128
import Shift15Part129
import Shift15Part130
import Shift15Part131
import Shift15Part132
import Shift15Part133
import Shift15Part134
import Shift15Part135
import Shift15Part136
import Shift15Part137
import Shift15Part138
import Shift15Part139
import Shift15Part140
import Shift15Part141
import Shift15Part142
import Shift15Part143
import Shift15Part144
import Shift15Part145
import Shift15Part146
import Shift15Part147
import Shift15Part148
import Shift15Part149
import Shift15Part150
import Shift15Part151
import Shift15Part152
import Shift15Part153
import Shift15Part154
import Shift15Part155
import Shift15Part156
import Shift15Part157
import Shift15Part158
import Shift15Part159
import Shift15Part160
import Shift15Part161
import Shift15Part162
import Shift15Part163
import Shift15Part164
import Shift15Part165
import Shift15Part166
import Shift15Part167
import Shift15Part168
import Shift15Part169
import Shift15Part170
import Shift15Part171
import Shift15Part172
import Shift15Part173
import Shift15Part174
import Shift15Part175
import Shift15Part176
import Shift15Part177
import Shift15Part178
import Shift15Part179
import Shift15Part180
import Shift15Part181
import Shift15Part182
import Shift15Part183
import Shift15Part184
import Shift15Part185
import Shift15Part186
import Shift15Part187
import Shift15Part188
import Shift15Part189
import Shift15Part190
import Shift15Part191
import Shift15Part192
import Shift15Part193
import Shift15Part194
import Shift15Part195
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo15
theorem startBand2048_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 2048 4096=(-14548387880536:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 2048 2048 2048 (-9972127573864:ℤ) (-4576260306672:ℤ) startBand2048_2048 startBand4096_2048
theorem startBand0_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 6144=(21278673003667:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 2048 4096 (35827060884203:ℤ) (-14548387880536:ℤ) startBand0_2048 startBand2048_4096
theorem startBand8192_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 8192 4096=(-3503371249153:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 8192 2048 2048 (-2090768755356:ℤ) (-1412602493797:ℤ) startBand8192_2048 startBand10240_2048
theorem startBand6144_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 6144 6144=(-6304118004934:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 6144 2048 4096 (-2800746755781:ℤ) (-3503371249153:ℤ) startBand6144_2048 startBand8192_4096
theorem startBand0_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 12288=(14974554998733:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 6144 6144 (21278673003667:ℤ) (-6304118004934:ℤ) startBand0_6144 startBand6144_6144
theorem startBand14336_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 14336 4096=(-1865479390055:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 14336 2048 2048 (-1070220301107:ℤ) (-795259088948:ℤ) startBand14336_2048 startBand16384_2048
theorem startBand12288_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 12288 6144=(-2998153050834:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 12288 2048 4096 (-1132673660779:ℤ) (-1865479390055:ℤ) startBand12288_2048 startBand14336_4096
theorem startBand20480_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 20480 4096=(-1150440729907:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 20480 2048 2048 (-578338281289:ℤ) (-572102448618:ℤ) startBand20480_2048 startBand22528_2048
theorem startBand18432_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 18432 6144=(-1733942832722:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 18432 2048 4096 (-583502102815:ℤ) (-1150440729907:ℤ) startBand18432_2048 startBand20480_4096
theorem startBand12288_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 12288 12288=(-4732095883556:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 12288 6144 6144 (-2998153050834:ℤ) (-1733942832722:ℤ) startBand12288_6144 startBand18432_6144
theorem startBand0_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 24576=(10242459115177:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 12288 12288 (14974554998733:ℤ) (-4732095883556:ℤ) startBand0_12288 startBand12288_12288
theorem startBand26624_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 26624 4096=(-741222839503:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 26624 2048 2048 (-448964542576:ℤ) (-292258296927:ℤ) startBand26624_2048 startBand28672_2048
theorem startBand24576_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 6144=(-1092140541767:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 2048 4096 (-350917702264:ℤ) (-741222839503:ℤ) startBand24576_2048 startBand26624_4096
theorem startBand32768_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 32768 4096=(-604666308489:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 32768 2048 2048 (-364194514174:ℤ) (-240471794315:ℤ) startBand32768_2048 startBand34816_2048
theorem startBand30720_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 30720 6144=(-918367745865:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 30720 2048 4096 (-313701437376:ℤ) (-604666308489:ℤ) startBand30720_2048 startBand32768_4096
theorem startBand24576_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 12288=(-2010508287632:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 6144 6144 (-1092140541767:ℤ) (-918367745865:ℤ) startBand24576_6144 startBand30720_6144
theorem startBand38912_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 38912 4096=(-510131926832:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 38912 2048 2048 (-218167370759:ℤ) (-291964556073:ℤ) startBand38912_2048 startBand40960_2048
theorem startBand36864_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 36864 6144=(-722319328141:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 36864 2048 4096 (-212187401309:ℤ) (-510131926832:ℤ) startBand36864_2048 startBand38912_4096
theorem startBand45056_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 45056 4096=(-301325160996:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 45056 2048 2048 (-124365930745:ℤ) (-176959230251:ℤ) startBand45056_2048 startBand47104_2048
theorem startBand43008_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 43008 6144=(-438469653552:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 43008 2048 4096 (-137144492556:ℤ) (-301325160996:ℤ) startBand43008_2048 startBand45056_4096
theorem startBand36864_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 36864 12288=(-1160788981693:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 36864 6144 6144 (-722319328141:ℤ) (-438469653552:ℤ) startBand36864_6144 startBand43008_6144
theorem startBand24576_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 24576=(-3171297269325:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 24576 12288 12288 (-2010508287632:ℤ) (-1160788981693:ℤ) startBand24576_12288 startBand36864_12288
theorem startBand0_49152 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 49152=(7071161845852:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 24576 24576 (10242459115177:ℤ) (-3171297269325:ℤ) startBand0_24576 startBand24576_24576
theorem startBand51200_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 51200 4096=(-308615158261:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 51200 2048 2048 (-182061752941:ℤ) (-126553405320:ℤ) startBand51200_2048 startBand53248_2048
theorem startBand49152_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 6144=(-472263505861:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 2048 4096 (-163648347600:ℤ) (-308615158261:ℤ) startBand49152_2048 startBand51200_4096
theorem startBand57344_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 57344 4096=(-193700499174:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 57344 2048 2048 (-117391651934:ℤ) (-76308847240:ℤ) startBand57344_2048 startBand59392_2048
theorem startBand55296_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 55296 6144=(-405096417747:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 55296 2048 4096 (-211395918573:ℤ) (-193700499174:ℤ) startBand55296_2048 startBand57344_4096
theorem startBand49152_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 12288=(-877359923608:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 6144 6144 (-472263505861:ℤ) (-405096417747:ℤ) startBand49152_6144 startBand55296_6144
theorem startBand63488_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 63488 4096=(-223931739724:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 63488 2048 2048 (-83983279046:ℤ) (-139948460678:ℤ) startBand63488_2048 startBand65536_2048
theorem startBand61440_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 61440 6144=(-331256006290:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 61440 2048 4096 (-107324266566:ℤ) (-223931739724:ℤ) startBand61440_2048 startBand63488_4096
theorem startBand69632_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 69632 4096=(-239775639447:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 69632 2048 2048 (-120285997890:ℤ) (-119489641557:ℤ) startBand69632_2048 startBand71680_2048
theorem startBand67584_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 67584 6144=(-275781990005:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 67584 2048 4096 (-36006350558:ℤ) (-239775639447:ℤ) startBand67584_2048 startBand69632_4096
theorem startBand61440_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 61440 12288=(-607037996295:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 61440 6144 6144 (-331256006290:ℤ) (-275781990005:ℤ) startBand61440_6144 startBand67584_6144
theorem startBand49152_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 24576=(-1484397919903:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 12288 12288 (-877359923608:ℤ) (-607037996295:ℤ) startBand49152_12288 startBand61440_12288
theorem startBand75776_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 75776 4096=(-155369956351:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 75776 2048 2048 (-103944412086:ℤ) (-51425544265:ℤ) startBand75776_2048 startBand77824_2048
theorem startBand73728_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 6144=(-236078896860:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 2048 4096 (-80708940509:ℤ) (-155369956351:ℤ) startBand73728_2048 startBand75776_4096
theorem startBand81920_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 81920 4096=(-121219046062:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 81920 2048 2048 (-61443039708:ℤ) (-59776006354:ℤ) startBand81920_2048 startBand83968_2048
theorem startBand79872_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 79872 6144=(-224358572917:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 79872 2048 4096 (-103139526855:ℤ) (-121219046062:ℤ) startBand79872_2048 startBand81920_4096
theorem startBand73728_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 12288=(-460437469777:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 6144 6144 (-236078896860:ℤ) (-224358572917:ℤ) startBand73728_6144 startBand79872_6144
theorem startBand88064_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 88064 4096=(-108768929193:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 88064 2048 2048 (-67311267676:ℤ) (-41457661517:ℤ) startBand88064_2048 startBand90112_2048
theorem startBand86016_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 86016 6144=(-178278393420:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 86016 2048 4096 (-69509464227:ℤ) (-108768929193:ℤ) startBand86016_2048 startBand88064_4096
theorem startBand92160_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 92160 4096=(-181271561784:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 92160 2048 2048 (-102217263445:ℤ) (-79054298339:ℤ) startBand92160_2048 startBand94208_2048
theorem startBand96256_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 96256 4096=(-86598715219:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 96256 2048 2048 (-32081621651:ℤ) (-54517093568:ℤ) startBand96256_2048 startBand98304_2048
theorem startBand92160_8192 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 92160 8192=(-267870277003:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 92160 4096 4096 (-181271561784:ℤ) (-86598715219:ℤ) startBand92160_4096 startBand96256_4096
theorem startBand86016_14336 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 86016 14336=(-446148670423:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 86016 6144 8192 (-178278393420:ℤ) (-267870277003:ℤ) startBand86016_6144 startBand92160_8192
theorem startBand73728_26624 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 26624=(-906586140200:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 73728 12288 14336 (-460437469777:ℤ) (-446148670423:ℤ) startBand73728_12288 startBand86016_14336
theorem startBand49152_51200 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 51200=(-2390984060103:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 49152 24576 26624 (-1484397919903:ℤ) (-906586140200:ℤ) startBand49152_24576 startBand73728_26624
theorem startBand0_100352 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 100352=(4680177785749:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 49152 51200 (7071161845852:ℤ) (-2390984060103:ℤ) startBand0_49152 startBand49152_51200
theorem startBand102400_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 102400 4096=(-77975013907:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 102400 2048 2048 (-26796953444:ℤ) (-51178060463:ℤ) startBand102400_2048 startBand104448_2048
theorem startBand100352_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 6144=(-158524146432:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 2048 4096 (-80549132525:ℤ) (-77975013907:ℤ) startBand100352_2048 startBand102400_4096
theorem startBand108544_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 108544 4096=(-79901575879:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 108544 2048 2048 (-34411873054:ℤ) (-45489702825:ℤ) startBand108544_2048 startBand110592_2048
theorem startBand106496_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 106496 6144=(-125572758575:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 106496 2048 4096 (-45671182696:ℤ) (-79901575879:ℤ) startBand106496_2048 startBand108544_4096
theorem startBand100352_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 12288=(-284096905007:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 6144 6144 (-158524146432:ℤ) (-125572758575:ℤ) startBand100352_6144 startBand106496_6144
theorem startBand114688_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 114688 4096=(-92751174977:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 114688 2048 2048 (-52395061924:ℤ) (-40356113053:ℤ) startBand114688_2048 startBand116736_2048
theorem startBand112640_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 112640 6144=(-120185685794:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 112640 2048 4096 (-27434510817:ℤ) (-92751174977:ℤ) startBand112640_2048 startBand114688_4096
theorem startBand120832_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 120832 4096=(-100222054291:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 120832 2048 2048 (-65913656397:ℤ) (-34308397894:ℤ) startBand120832_2048 startBand122880_2048
theorem startBand118784_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 118784 6144=(-143888373715:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 118784 2048 4096 (-43666319424:ℤ) (-100222054291:ℤ) startBand118784_2048 startBand120832_4096
theorem startBand112640_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 112640 12288=(-264074059509:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 112640 6144 6144 (-120185685794:ℤ) (-143888373715:ℤ) startBand112640_6144 startBand118784_6144
theorem startBand100352_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 24576=(-548170964516:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 12288 12288 (-284096905007:ℤ) (-264074059509:ℤ) startBand100352_12288 startBand112640_12288
theorem startBand126976_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 126976 4096=(-85034947511:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 126976 2048 2048 (-49707894395:ℤ) (-35327053116:ℤ) startBand126976_2048 startBand129024_2048
theorem startBand124928_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 6144=(-121483729435:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 2048 4096 (-36448781924:ℤ) (-85034947511:ℤ) startBand124928_2048 startBand126976_4096
theorem startBand133120_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 133120 4096=(-90487267010:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 133120 2048 2048 (-21989670530:ℤ) (-68497596480:ℤ) startBand133120_2048 startBand135168_2048
theorem startBand131072_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 131072 6144=(-128771410282:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 131072 2048 4096 (-38284143272:ℤ) (-90487267010:ℤ) startBand131072_2048 startBand133120_4096
theorem startBand124928_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 12288=(-250255139717:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 6144 6144 (-121483729435:ℤ) (-128771410282:ℤ) startBand124928_6144 startBand131072_6144
theorem startBand139264_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 139264 4096=(-69879604679:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 139264 2048 2048 (-58312342449:ℤ) (-11567262230:ℤ) startBand139264_2048 startBand141312_2048
theorem startBand137216_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 137216 6144=(-84161672831:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 137216 2048 4096 (-14282068152:ℤ) (-69879604679:ℤ) startBand137216_2048 startBand139264_4096
theorem startBand145408_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 145408 4096=(-91014954888:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 145408 2048 2048 (-57004430434:ℤ) (-34010524454:ℤ) startBand145408_2048 startBand147456_2048
theorem startBand143360_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 143360 6144=(-95587136662:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 143360 2048 4096 (-4572181774:ℤ) (-91014954888:ℤ) startBand143360_2048 startBand145408_4096
theorem startBand137216_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 137216 12288=(-179748809493:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 137216 6144 6144 (-84161672831:ℤ) (-95587136662:ℤ) startBand137216_6144 startBand143360_6144
theorem startBand124928_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 24576=(-430003949210:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 124928 12288 12288 (-250255139717:ℤ) (-179748809493:ℤ) startBand124928_12288 startBand137216_12288
theorem startBand100352_49152 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 49152=(-978174913726:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 24576 24576 (-548170964516:ℤ) (-430003949210:ℤ) startBand100352_24576 startBand124928_24576
theorem startBand151552_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 151552 4096=(-59707084914:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 151552 2048 2048 (-35431760667:ℤ) (-24275324247:ℤ) startBand151552_2048 startBand153600_2048
theorem startBand149504_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 6144=(-99877177049:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 2048 4096 (-40170092135:ℤ) (-59707084914:ℤ) startBand149504_2048 startBand151552_4096
theorem startBand157696_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 157696 4096=(-46900780929:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 157696 2048 2048 (-11268855028:ℤ) (-35631925901:ℤ) startBand157696_2048 startBand159744_2048
theorem startBand155648_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 155648 6144=(-68808977241:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 155648 2048 4096 (-21908196312:ℤ) (-46900780929:ℤ) startBand155648_2048 startBand157696_4096
theorem startBand149504_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 12288=(-168686154290:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 6144 6144 (-99877177049:ℤ) (-68808977241:ℤ) startBand149504_6144 startBand155648_6144
theorem startBand163840_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 163840 4096=(-37444916763:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 163840 2048 2048 (-13939585264:ℤ) (-23505331499:ℤ) startBand163840_2048 startBand165888_2048
theorem startBand161792_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 161792 6144=(-55513076127:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 161792 2048 4096 (-18068159364:ℤ) (-37444916763:ℤ) startBand161792_2048 startBand163840_4096
theorem startBand169984_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 169984 4096=(-67481196700:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 169984 2048 2048 (-33465077513:ℤ) (-34016119187:ℤ) startBand169984_2048 startBand172032_2048
theorem startBand167936_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 167936 6144=(-69339512933:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 167936 2048 4096 (-1858316233:ℤ) (-67481196700:ℤ) startBand167936_2048 startBand169984_4096
theorem startBand161792_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 161792 12288=(-124852589060:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 161792 6144 6144 (-55513076127:ℤ) (-69339512933:ℤ) startBand161792_6144 startBand167936_6144
theorem startBand149504_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 24576=(-293538743350:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 12288 12288 (-168686154290:ℤ) (-124852589060:ℤ) startBand149504_12288 startBand161792_12288
theorem startBand176128_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 176128 4096=(-82542921331:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 176128 2048 2048 (-23204235160:ℤ) (-59338686171:ℤ) startBand176128_2048 startBand178176_2048
theorem startBand174080_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 6144=(-91866457820:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 2048 4096 (-9323536489:ℤ) (-82542921331:ℤ) startBand174080_2048 startBand176128_4096
theorem startBand182272_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 182272 4096=(-64638437401:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 182272 2048 2048 (-22348606460:ℤ) (-42289830941:ℤ) startBand182272_2048 startBand184320_2048
theorem startBand180224_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 180224 6144=(-63695892705:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 180224 2048 4096 (942544696:ℤ) (-64638437401:ℤ) startBand180224_2048 startBand182272_4096
theorem startBand174080_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 12288=(-155562350525:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 6144 6144 (-91866457820:ℤ) (-63695892705:ℤ) startBand174080_6144 startBand180224_6144
theorem startBand188416_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 188416 4096=(-43839570427:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 188416 2048 2048 (-19910507555:ℤ) (-23929062872:ℤ) startBand188416_2048 startBand190464_2048
theorem startBand186368_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 186368 6144=(-59575139043:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 186368 2048 4096 (-15735568616:ℤ) (-43839570427:ℤ) startBand186368_2048 startBand188416_4096
theorem startBand192512_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 192512 4096=(-34572910718:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 192512 2048 2048 (-15314603311:ℤ) (-19258307407:ℤ) startBand192512_2048 startBand194560_2048
theorem startBand196608_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 196608 4096=(-35476108577:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 196608 2048 2048 (-25634430282:ℤ) (-9841678295:ℤ) startBand196608_2048 startBand198656_2048
theorem startBand192512_8192 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 192512 8192=(-70049019295:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 192512 4096 4096 (-34572910718:ℤ) (-35476108577:ℤ) startBand192512_4096 startBand196608_4096
theorem startBand186368_14336 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 186368 14336=(-129624158338:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 186368 6144 8192 (-59575139043:ℤ) (-70049019295:ℤ) startBand186368_6144 startBand192512_8192
theorem startBand174080_26624 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 26624=(-285186508863:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 174080 12288 14336 (-155562350525:ℤ) (-129624158338:ℤ) startBand174080_12288 startBand186368_14336
theorem startBand149504_51200 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 51200=(-578725252213:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 149504 24576 26624 (-293538743350:ℤ) (-285186508863:ℤ) startBand149504_24576 startBand174080_26624
theorem startBand100352_100352 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 100352=(-1556900165939:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 100352 49152 51200 (-978174913726:ℤ) (-578725252213:ℤ) startBand100352_49152 startBand149504_51200
theorem startBand0_200704 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 200704=(3123277619810:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 100352 100352 (4680177785749:ℤ) (-1556900165939:ℤ) startBand0_100352 startBand100352_100352
theorem startBand202752_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 202752 4096=(-30271000658:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 202752 2048 2048 (-4840066110:ℤ) (-25430934548:ℤ) startBand202752_2048 startBand204800_2048
theorem startBand200704_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 6144=(-50544560059:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 2048 4096 (-20273559401:ℤ) (-30271000658:ℤ) startBand200704_2048 startBand202752_4096
theorem startBand208896_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 208896 4096=(-32009162868:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 208896 2048 2048 (-34275259546:ℤ) (2266096678:ℤ) startBand208896_2048 startBand210944_2048
theorem startBand206848_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 206848 6144=(-64277166771:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 206848 2048 4096 (-32268003903:ℤ) (-32009162868:ℤ) startBand206848_2048 startBand208896_4096
theorem startBand200704_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 12288=(-114821726830:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 6144 6144 (-50544560059:ℤ) (-64277166771:ℤ) startBand200704_6144 startBand206848_6144
theorem startBand215040_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 215040 4096=(-21659172633:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 215040 2048 2048 (2300543394:ℤ) (-23959716027:ℤ) startBand215040_2048 startBand217088_2048
theorem startBand212992_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 212992 6144=(-46906184301:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 212992 2048 4096 (-25247011668:ℤ) (-21659172633:ℤ) startBand212992_2048 startBand215040_4096
theorem startBand221184_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 221184 4096=(-33021122883:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 221184 2048 2048 (-18420197197:ℤ) (-14600925686:ℤ) startBand221184_2048 startBand223232_2048
theorem startBand219136_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 219136 6144=(-53812792812:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 219136 2048 4096 (-20791669929:ℤ) (-33021122883:ℤ) startBand219136_2048 startBand221184_4096
theorem startBand212992_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 212992 12288=(-100718977113:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 212992 6144 6144 (-46906184301:ℤ) (-53812792812:ℤ) startBand212992_6144 startBand219136_6144
theorem startBand200704_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 24576=(-215540703943:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 12288 12288 (-114821726830:ℤ) (-100718977113:ℤ) startBand200704_12288 startBand212992_12288
theorem startBand227328_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 227328 4096=(-59260023483:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 227328 2048 2048 (-30801829644:ℤ) (-28458193839:ℤ) startBand227328_2048 startBand229376_2048
theorem startBand225280_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 6144=(-70848243152:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 2048 4096 (-11588219669:ℤ) (-59260023483:ℤ) startBand225280_2048 startBand227328_4096
theorem startBand233472_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 233472 4096=(-714382089:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 233472 2048 2048 (-2088548231:ℤ) (1374166142:ℤ) startBand233472_2048 startBand235520_2048
theorem startBand231424_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 231424 6144=(-2128312113:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 231424 2048 4096 (-1413930024:ℤ) (-714382089:ℤ) startBand231424_2048 startBand233472_4096
theorem startBand225280_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 12288=(-72976555265:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 6144 6144 (-70848243152:ℤ) (-2128312113:ℤ) startBand225280_6144 startBand231424_6144
theorem startBand239616_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 239616 4096=(-38569965783:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 239616 2048 2048 (-21711029145:ℤ) (-16858936638:ℤ) startBand239616_2048 startBand241664_2048
theorem startBand237568_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 237568 6144=(-55028662005:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 237568 2048 4096 (-16458696222:ℤ) (-38569965783:ℤ) startBand237568_2048 startBand239616_4096
theorem startBand245760_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 245760 4096=(-39570858928:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 245760 2048 2048 (-13904757871:ℤ) (-25666101057:ℤ) startBand245760_2048 startBand247808_2048
theorem startBand243712_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 243712 6144=(-60265827867:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 243712 2048 4096 (-20694968939:ℤ) (-39570858928:ℤ) startBand243712_2048 startBand245760_4096
theorem startBand237568_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 237568 12288=(-115294489872:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 237568 6144 6144 (-55028662005:ℤ) (-60265827867:ℤ) startBand237568_6144 startBand243712_6144
theorem startBand225280_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 24576=(-188271045137:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 225280 12288 12288 (-72976555265:ℤ) (-115294489872:ℤ) startBand225280_12288 startBand237568_12288
theorem startBand200704_49152 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 49152=(-403811749080:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 24576 24576 (-215540703943:ℤ) (-188271045137:ℤ) startBand200704_24576 startBand225280_24576
theorem startBand251904_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 251904 4096=(-27623597424:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 251904 2048 2048 (-10333130336:ℤ) (-17290467088:ℤ) startBand251904_2048 startBand253952_2048
theorem startBand249856_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 6144=(-35431288335:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 2048 4096 (-7807690911:ℤ) (-27623597424:ℤ) startBand249856_2048 startBand251904_4096
theorem startBand258048_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 258048 4096=(-15179240089:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 258048 2048 2048 (-14545409501:ℤ) (-633830588:ℤ) startBand258048_2048 startBand260096_2048
theorem startBand256000_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 256000 6144=(-13263893508:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 256000 2048 4096 (1915346581:ℤ) (-15179240089:ℤ) startBand256000_2048 startBand258048_4096
theorem startBand249856_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 12288=(-48695181843:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 6144 6144 (-35431288335:ℤ) (-13263893508:ℤ) startBand249856_6144 startBand256000_6144
theorem startBand264192_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 264192 4096=(-40444151832:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 264192 2048 2048 (-14149301311:ℤ) (-26294850521:ℤ) startBand264192_2048 startBand266240_2048
theorem startBand262144_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 262144 6144=(-62805488954:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 262144 2048 4096 (-22361337122:ℤ) (-40444151832:ℤ) startBand262144_2048 startBand264192_4096
theorem startBand270336_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 270336 4096=(-10859283740:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 270336 2048 2048 (-15643588594:ℤ) (4784304854:ℤ) startBand270336_2048 startBand272384_2048
theorem startBand268288_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 268288 6144=(-20553201989:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 268288 2048 4096 (-9693918249:ℤ) (-10859283740:ℤ) startBand268288_2048 startBand270336_4096
theorem startBand262144_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 262144 12288=(-83358690943:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 262144 6144 6144 (-62805488954:ℤ) (-20553201989:ℤ) startBand262144_6144 startBand268288_6144
theorem startBand249856_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 24576=(-132053872786:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 12288 12288 (-48695181843:ℤ) (-83358690943:ℤ) startBand249856_12288 startBand262144_12288
theorem startBand276480_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 276480 4096=(-10588347501:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 276480 2048 2048 (-5312463720:ℤ) (-5275883781:ℤ) startBand276480_2048 startBand278528_2048
theorem startBand274432_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 6144=(-27792875596:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 2048 4096 (-17204528095:ℤ) (-10588347501:ℤ) startBand274432_2048 startBand276480_4096
theorem startBand282624_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 282624 4096=(-10903414007:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 282624 2048 2048 (-6883377071:ℤ) (-4020036936:ℤ) startBand282624_2048 startBand284672_2048
theorem startBand280576_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 280576 6144=(-39971952954:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 280576 2048 4096 (-29068538947:ℤ) (-10903414007:ℤ) startBand280576_2048 startBand282624_4096
theorem startBand274432_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 12288=(-67764828550:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 6144 6144 (-27792875596:ℤ) (-39971952954:ℤ) startBand274432_6144 startBand280576_6144
theorem startBand288768_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 288768 4096=(-29906690723:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 288768 2048 2048 (-26538075652:ℤ) (-3368615071:ℤ) startBand288768_2048 startBand290816_2048
theorem startBand286720_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 286720 6144=(-25917068665:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 286720 2048 4096 (3989622058:ℤ) (-29906690723:ℤ) startBand286720_2048 startBand288768_4096
theorem startBand292864_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 292864 4096=(-9870063464:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 292864 2048 2048 (5592103996:ℤ) (-15462167460:ℤ) startBand292864_2048 startBand294912_2048
theorem startBand296960_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 296960 4096=(-11992595383:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 296960 2048 2048 (-561199634:ℤ) (-11431395749:ℤ) startBand296960_2048 startBand299008_2048
theorem startBand292864_8192 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 292864 8192=(-21862658847:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 292864 4096 4096 (-9870063464:ℤ) (-11992595383:ℤ) startBand292864_4096 startBand296960_4096
theorem startBand286720_14336 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 286720 14336=(-47779727512:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 286720 6144 8192 (-25917068665:ℤ) (-21862658847:ℤ) startBand286720_6144 startBand292864_8192
theorem startBand274432_26624 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 26624=(-115544556062:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 274432 12288 14336 (-67764828550:ℤ) (-47779727512:ℤ) startBand274432_12288 startBand286720_14336
theorem startBand249856_51200 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 51200=(-247598428848:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 249856 24576 26624 (-132053872786:ℤ) (-115544556062:ℤ) startBand249856_24576 startBand274432_26624
theorem startBand200704_100352 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 100352=(-651410177928:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 49152 51200 (-403811749080:ℤ) (-247598428848:ℤ) startBand200704_49152 startBand249856_51200
theorem startBand303104_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 303104 4096=(-38066840374:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 303104 2048 2048 (-20425100339:ℤ) (-17641740035:ℤ) startBand303104_2048 startBand305152_2048
theorem startBand301056_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 6144=(-49423478742:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 2048 4096 (-11356638368:ℤ) (-38066840374:ℤ) startBand301056_2048 startBand303104_4096
theorem startBand309248_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 309248 4096=(-11551179429:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 309248 2048 2048 (-3710079211:ℤ) (-7841100218:ℤ) startBand309248_2048 startBand311296_2048
theorem startBand307200_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 307200 6144=(-10487887331:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 307200 2048 4096 (1063292098:ℤ) (-11551179429:ℤ) startBand307200_2048 startBand309248_4096
theorem startBand301056_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 12288=(-59911366073:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 6144 6144 (-49423478742:ℤ) (-10487887331:ℤ) startBand301056_6144 startBand307200_6144
theorem startBand315392_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 315392 4096=(-44303721365:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 315392 2048 2048 (-22736326892:ℤ) (-21567394473:ℤ) startBand315392_2048 startBand317440_2048
theorem startBand313344_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 313344 6144=(-58916542317:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 313344 2048 4096 (-14612820952:ℤ) (-44303721365:ℤ) startBand313344_2048 startBand315392_4096
theorem startBand321536_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 321536 4096=(-18673776352:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 321536 2048 2048 (-3563873717:ℤ) (-15109902635:ℤ) startBand321536_2048 startBand323584_2048
theorem startBand319488_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 319488 6144=(-27374150110:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 319488 2048 4096 (-8700373758:ℤ) (-18673776352:ℤ) startBand319488_2048 startBand321536_4096
theorem startBand313344_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 313344 12288=(-86290692427:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 313344 6144 6144 (-58916542317:ℤ) (-27374150110:ℤ) startBand313344_6144 startBand319488_6144
theorem startBand301056_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 24576=(-146202058500:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 12288 12288 (-59911366073:ℤ) (-86290692427:ℤ) startBand301056_12288 startBand313344_12288
theorem startBand327680_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 327680 4096=(-18349344625:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 327680 2048 2048 (-7961707301:ℤ) (-10387637324:ℤ) startBand327680_2048 startBand329728_2048
theorem startBand325632_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 6144=(-32356782156:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 2048 4096 (-14007437531:ℤ) (-18349344625:ℤ) startBand325632_2048 startBand327680_4096
theorem startBand333824_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 333824 4096=(-18931560281:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 333824 2048 2048 (-4376780661:ℤ) (-14554779620:ℤ) startBand333824_2048 startBand335872_2048
theorem startBand331776_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 331776 6144=(-29727257733:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 331776 2048 4096 (-10795697452:ℤ) (-18931560281:ℤ) startBand331776_2048 startBand333824_4096
theorem startBand325632_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 12288=(-62084039889:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 6144 6144 (-32356782156:ℤ) (-29727257733:ℤ) startBand325632_6144 startBand331776_6144
theorem startBand339968_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 339968 4096=(-22485215569:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 339968 2048 2048 (-11032054092:ℤ) (-11453161477:ℤ) startBand339968_2048 startBand342016_2048
theorem startBand337920_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 337920 6144=(-21535301018:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 337920 2048 4096 (949914551:ℤ) (-22485215569:ℤ) startBand337920_2048 startBand339968_4096
theorem startBand346112_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 346112 4096=(-19315768432:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 346112 2048 2048 (-15089874860:ℤ) (-4225893572:ℤ) startBand346112_2048 startBand348160_2048
theorem startBand344064_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 344064 6144=(-25963088720:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 344064 2048 4096 (-6647320288:ℤ) (-19315768432:ℤ) startBand344064_2048 startBand346112_4096
theorem startBand337920_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 337920 12288=(-47498389738:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 337920 6144 6144 (-21535301018:ℤ) (-25963088720:ℤ) startBand337920_6144 startBand344064_6144
theorem startBand325632_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 24576=(-109582429627:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 325632 12288 12288 (-62084039889:ℤ) (-47498389738:ℤ) startBand325632_12288 startBand337920_12288
theorem startBand301056_49152 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 49152=(-255784488127:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 24576 24576 (-146202058500:ℤ) (-109582429627:ℤ) startBand301056_24576 startBand325632_24576
theorem startBand352256_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 352256 4096=(-18528074336:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 352256 2048 2048 (-14361605781:ℤ) (-4166468555:ℤ) startBand352256_2048 startBand354304_2048
theorem startBand350208_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 6144=(-32495334192:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 2048 4096 (-13967259856:ℤ) (-18528074336:ℤ) startBand350208_2048 startBand352256_4096
theorem startBand358400_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 358400 4096=(-12267555968:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 358400 2048 2048 (-7313907442:ℤ) (-4953648526:ℤ) startBand358400_2048 startBand360448_2048
theorem startBand356352_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 356352 6144=(-9960431892:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 356352 2048 4096 (2307124076:ℤ) (-12267555968:ℤ) startBand356352_2048 startBand358400_4096
theorem startBand350208_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 12288=(-42455766084:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 6144 6144 (-32495334192:ℤ) (-9960431892:ℤ) startBand350208_6144 startBand356352_6144
theorem startBand364544_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 364544 4096=(-20097006655:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 364544 2048 2048 (-11638072245:ℤ) (-8458934410:ℤ) startBand364544_2048 startBand366592_2048
theorem startBand362496_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 362496 6144=(-25470721559:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 362496 2048 4096 (-5373714904:ℤ) (-20097006655:ℤ) startBand362496_2048 startBand364544_4096
theorem startBand370688_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 370688 4096=(-4820790240:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 370688 2048 2048 (-3941850732:ℤ) (-878939508:ℤ) startBand370688_2048 startBand372736_2048
theorem startBand368640_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 368640 6144=(2276487030:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 368640 2048 4096 (7097277270:ℤ) (-4820790240:ℤ) startBand368640_2048 startBand370688_4096
theorem startBand362496_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 362496 12288=(-23194234529:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 362496 6144 6144 (-25470721559:ℤ) (2276487030:ℤ) startBand362496_6144 startBand368640_6144
theorem startBand350208_24576 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 24576=(-65650000613:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 12288 12288 (-42455766084:ℤ) (-23194234529:ℤ) startBand350208_12288 startBand362496_12288
theorem startBand376832_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 376832 4096=(-8217039767:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 376832 2048 2048 (-3035579933:ℤ) (-5181459834:ℤ) startBand376832_2048 startBand378880_2048
theorem startBand374784_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 6144=(-25210820992:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 2048 4096 (-16993781225:ℤ) (-8217039767:ℤ) startBand374784_2048 startBand376832_4096
theorem startBand382976_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 382976 4096=(-21287240697:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 382976 2048 2048 (-12798167990:ℤ) (-8489072707:ℤ) startBand382976_2048 startBand385024_2048
theorem startBand380928_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 380928 6144=(-22141450373:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 380928 2048 4096 (-854209676:ℤ) (-21287240697:ℤ) startBand380928_2048 startBand382976_4096
theorem startBand374784_12288 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 12288=(-47352271365:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 6144 6144 (-25210820992:ℤ) (-22141450373:ℤ) startBand374784_6144 startBand380928_6144
theorem startBand389120_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 389120 4096=(-33014779581:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 389120 2048 2048 (-15086444030:ℤ) (-17928335551:ℤ) startBand389120_2048 startBand391168_2048
theorem startBand387072_6144 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 387072 6144=(-27946896060:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 387072 2048 4096 (5067883521:ℤ) (-33014779581:ℤ) startBand387072_2048 startBand389120_4096
theorem startBand393216_4096 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 393216 4096=(-7897964803:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 393216 2048 2048 (-11204034280:ℤ) (3306069477:ℤ) startBand393216_2048 startBand395264_2048
theorem startBand397312_2688 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 397312 2688=(-15581700928:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 397312 2048 640 (-11080324406:ℤ) (-4501376522:ℤ) startBand397312_2048 startBand399360_640
theorem startBand393216_6784 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 393216 6784=(-23479665731:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 393216 4096 2688 (-7897964803:ℤ) (-15581700928:ℤ) startBand393216_4096 startBand397312_2688
theorem startBand387072_12928 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 387072 12928=(-51426561791:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 387072 6144 6784 (-27946896060:ℤ) (-23479665731:ℤ) startBand387072_6144 startBand393216_6784
theorem startBand374784_25216 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 25216=(-98778833156:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 374784 12288 12928 (-47352271365:ℤ) (-51426561791:ℤ) startBand374784_12288 startBand387072_12928
theorem startBand350208_49792 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 49792=(-164428833769:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 350208 24576 25216 (-65650000613:ℤ) (-98778833156:ℤ) startBand350208_24576 startBand374784_25216
theorem startBand301056_98944 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 98944=(-420213321896:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 301056 49152 49792 (-255784488127:ℤ) (-164428833769:ℤ) startBand301056_49152 startBand350208_49792
theorem startBand200704_199296 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 199296=(-1071623499824:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 200704 100352 98944 (-651410177928:ℤ) (-420213321896:ℤ) startBand200704_100352 startBand301056_98944
theorem startBand0_400000 : weightedBand factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 400000=(2051654119986:ℤ) := band_join factors.least factors.sign (fun m=>(initialField23 (999999999999999/m):ℤ)) 23 0 200704 199296 (3123277619810:ℤ) (-1071623499824:ℤ) startBand0_200704 startBand200704_199296
theorem shifted_exact : layers 999999999999999 400000 16=(2051654119986:ℤ) :=
  shifted_start (p:=23) (by decide) factors factor_ok initialField23 initialFieldOk23 startBand0_400000
end FiroozCount.Lmo15
#print axioms FiroozCount.Lmo15.shifted_exact
