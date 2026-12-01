import ParityLedger
import DivisorParity15Join0
import DivisorParity15Join1
import DivisorParity15Join2
import DivisorParity15Join3
import DivisorParity15Join4
import DivisorParity15Join5
import DivisorParity15Join6
import DivisorParity15Join7
import DivisorParity15Join8
import DivisorParity15Join9
import DivisorParity15Join10
import DivisorParity15Join11
import DivisorParity15Join12
import DivisorParity15Join13
import DivisorParity15Join14
import DivisorParity15Join15
import DivisorParity15Join16
import DivisorParity15Join17
import DivisorParity15Join18
import DivisorParity15Join19
import DivisorParity15Join20
import DivisorParity15Join21
import DivisorParity15Join22
import DivisorParity15Join23
import DivisorParity15Join24
import DivisorParity15Join25
import DivisorParity15Join26
import DivisorParity15Join27
import DivisorParity15Join28
import DivisorParity15Join29
import DivisorParity15Join30
import DivisorParity15Join31
import DivisorParity15Join32
import DivisorParity15Join33
import DivisorParity15Join34
import DivisorParity15Join35
import DivisorParity15Join36
import DivisorParity15Join37
import DivisorParity15Join38
import DivisorParity15Join39
import DivisorParity15Join40
import DivisorParity15Join41
import DivisorParity15Join42
import DivisorParity15Join43
import DivisorParity15Join44
import DivisorParity15Join45
import DivisorParity15Join46
import DivisorParity15Join47
import DivisorParity15Join48
import DivisorParity15Join49
import DivisorParity15Join50
import DivisorParity15Join51
import DivisorParity15Join52
import DivisorParity15Join53
import DivisorParity15Join54
import DivisorParity15Join55
import DivisorParity15Join56
import DivisorParity15Join57
import DivisorParity15Join58
import DivisorParity15Join59
import DivisorParity15Join60
import DivisorParity15Join61
import DivisorParity15Join62
import DivisorParity15Join63
import DivisorParity15Join64
import DivisorParity15Join65
import DivisorParity15Join66
import DivisorParity15Join67
import DivisorParity15Join68
import DivisorParity15Join69
import DivisorParity15Join70
import DivisorParity15Join71
import DivisorParity15Join72
import DivisorParity15Join73
import DivisorParity15Join74
import DivisorParity15Join75
import DivisorParity15Join76
import DivisorParity15Join77
import DivisorParity15Join78
import DivisorParity15Join79
import DivisorParity15Join80
import DivisorParity15Join81
import DivisorParity15Join82
import DivisorParity15Join83
import DivisorParity15Join84
import DivisorParity15Join85
import DivisorParity15Join86
import DivisorParity15Join87
import DivisorParity15Join88
import DivisorParity15Join89
import DivisorParity15Join90
import DivisorParity15Join91
import DivisorParity15Join92
import DivisorParity15Join93
import DivisorParity15Join94
import DivisorParity15Join95
import DivisorParity15Join96
import DivisorParity15Join97
import DivisorParity15Join98
import DivisorParity15Join99
import DivisorParity15Join100
import DivisorParity15Join101
import DivisorParity15Join102
import DivisorParity15Join103
import DivisorParity15Join104
import DivisorParity15Join105
import DivisorParity15Join106
import DivisorParity15Join107
import DivisorParity15Join108
import DivisorParity15Join109
import DivisorParity15Join110
import DivisorParity15Join111
import DivisorParity15Join112
import DivisorParity15Join113
import DivisorParity15Join114
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity15Sum
private theorem j36To108 : linearSum (contribution 999999999999999) 36 72%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=36) (b:=72) (m:=36) (n:=36) (total:=72) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join1.checked DivisorParity15Join2.checked (by decide)
private theorem j1To108 : linearSum (contribution 999999999999999) 1 107%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=36) (m:=35) (n:=72) (total:=107) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join0.checked j36To108 (by decide)
private theorem j108To182 : linearSum (contribution 999999999999999) 108 74%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=108) (b:=145) (m:=37) (n:=37) (total:=74) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join3.checked DivisorParity15Join4.checked (by decide)
private theorem j182To257 : linearSum (contribution 999999999999999) 182 75%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=182) (b:=216) (m:=34) (n:=41) (total:=75) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join5.checked DivisorParity15Join6.checked (by decide)
private theorem j108To257 : linearSum (contribution 999999999999999) 108 149%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=108) (b:=182) (m:=74) (n:=75) (total:=149) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j108To182 j182To257 (by decide)
private theorem j1To257 : linearSum (contribution 999999999999999) 1 256%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=108) (m:=107) (n:=149) (total:=256) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j1To108 j108To257 (by decide)
private theorem j310To417 : linearSum (contribution 999999999999999) 310 107%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=310) (b:=366) (m:=56) (n:=51) (total:=107) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join8.checked DivisorParity15Join9.checked (by decide)
private theorem j257To417 : linearSum (contribution 999999999999999) 257 160%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=257) (b:=310) (m:=53) (n:=107) (total:=160) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join7.checked j310To417 (by decide)
private theorem j417To555 : linearSum (contribution 999999999999999) 417 138%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=417) (b:=466) (m:=49) (n:=89) (total:=138) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join10.checked DivisorParity15Join11.checked (by decide)
private theorem j555To786 : linearSum (contribution 999999999999999) 555 231%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=555) (b:=661) (m:=106) (n:=125) (total:=231) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join12.checked DivisorParity15Join13.checked (by decide)
private theorem j417To786 : linearSum (contribution 999999999999999) 417 369%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=417) (b:=555) (m:=138) (n:=231) (total:=369) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j417To555 j555To786 (by decide)
private theorem j257To786 : linearSum (contribution 999999999999999) 257 529%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=257) (b:=417) (m:=160) (n:=369) (total:=529) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j257To417 j417To786 (by decide)
private theorem j1To786 : linearSum (contribution 999999999999999) 1 785%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=257) (m:=256) (n:=529) (total:=785) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j1To257 j257To786 (by decide)
private theorem j943To1393 : linearSum (contribution 999999999999999) 943 450%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=943) (b:=1149) (m:=206) (n:=244) (total:=450) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join15.checked DivisorParity15Join16.checked (by decide)
private theorem j786To1393 : linearSum (contribution 999999999999999) 786 607%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=786) (b:=943) (m:=157) (n:=450) (total:=607) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join14.checked j943To1393 (by decide)
private theorem j1393To2094 : linearSum (contribution 999999999999999) 1393 701%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1393) (b:=1702) (m:=309) (n:=392) (total:=701) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join17.checked DivisorParity15Join18.checked (by decide)
private theorem j2094To3163 : linearSum (contribution 999999999999999) 2094 1069%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=2094) (b:=2571) (m:=477) (n:=592) (total:=1069) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join19.checked DivisorParity15Join20.checked (by decide)
private theorem j1393To3163 : linearSum (contribution 999999999999999) 1393 1770%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1393) (b:=2094) (m:=701) (n:=1069) (total:=1770) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j1393To2094 j2094To3163 (by decide)
private theorem j786To3163 : linearSum (contribution 999999999999999) 786 2377%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=786) (b:=1393) (m:=607) (n:=1770) (total:=2377) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j786To1393 j1393To3163 (by decide)
private theorem j3911To5989 : linearSum (contribution 999999999999999) 3911 2078%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=3911) (b:=4831) (m:=920) (n:=1158) (total:=2078) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join22.checked DivisorParity15Join23.checked (by decide)
private theorem j3163To5989 : linearSum (contribution 999999999999999) 3163 2826%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=3163) (b:=3911) (m:=748) (n:=2078) (total:=2826) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join21.checked j3911To5989 (by decide)
private theorem j5989To9186 : linearSum (contribution 999999999999999) 5989 3197%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=5989) (b:=7417) (m:=1428) (n:=1769) (total:=3197) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join24.checked DivisorParity15Join25.checked (by decide)
private theorem j9186To14159 : linearSum (contribution 999999999999999) 9186 4973%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=9186) (b:=11407) (m:=2221) (n:=2752) (total:=4973) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join26.checked DivisorParity15Join27.checked (by decide)
private theorem j5989To14159 : linearSum (contribution 999999999999999) 5989 8170%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=5989) (b:=9186) (m:=3197) (n:=4973) (total:=8170) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j5989To9186 j9186To14159 (by decide)
private theorem j3163To14159 : linearSum (contribution 999999999999999) 3163 10996%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=3163) (b:=5989) (m:=2826) (n:=8170) (total:=10996) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j3163To5989 j5989To14159 (by decide)
private theorem j786To14159 : linearSum (contribution 999999999999999) 786 13373%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=786) (b:=3163) (m:=2377) (n:=10996) (total:=13373) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j786To3163 j3163To14159 (by decide)
private theorem j1To14159 : linearSum (contribution 999999999999999) 1 14158%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=786) (m:=785) (n:=13373) (total:=14158) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j1To786 j786To14159 (by decide)
private theorem j17227To23371 : linearSum (contribution 999999999999999) 17227 6144%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=17227) (b:=20299) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join29.checked DivisorParity15Join30.checked (by decide)
private theorem j14159To23371 : linearSum (contribution 999999999999999) 14159 9212%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=14159) (b:=17227) (m:=3068) (n:=6144) (total:=9212) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join28.checked j17227To23371 (by decide)
private theorem j23371To29515 : linearSum (contribution 999999999999999) 23371 6144%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=23371) (b:=26443) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join31.checked DivisorParity15Join32.checked (by decide)
private theorem j29515To35649 : linearSum (contribution 999999999999999) 29515 6134%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=29515) (b:=32587) (m:=3072) (n:=3062) (total:=6134) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join33.checked DivisorParity15Join34.checked (by decide)
private theorem j23371To35649 : linearSum (contribution 999999999999999) 23371 12278%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=23371) (b:=29515) (m:=6144) (n:=6134) (total:=12278) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j23371To29515 j29515To35649 (by decide)
private theorem j14159To35649 : linearSum (contribution 999999999999999) 14159 21490%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=14159) (b:=23371) (m:=9212) (n:=12278) (total:=21490) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j14159To23371 j23371To35649 (by decide)
private theorem j38721To44865 : linearSum (contribution 999999999999999) 38721 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=38721) (b:=41793) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join36.checked DivisorParity15Join37.checked (by decide)
private theorem j35649To44865 : linearSum (contribution 999999999999999) 35649 9216%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=35649) (b:=38721) (m:=3072) (n:=6144) (total:=9216) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join35.checked j38721To44865 (by decide)
private theorem j44865To51009 : linearSum (contribution 999999999999999) 44865 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=44865) (b:=47937) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join38.checked DivisorParity15Join39.checked (by decide)
private theorem j51009To57153 : linearSum (contribution 999999999999999) 51009 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=51009) (b:=54081) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join40.checked DivisorParity15Join41.checked (by decide)
private theorem j44865To57153 : linearSum (contribution 999999999999999) 44865 12288%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=44865) (b:=51009) (m:=6144) (n:=6144) (total:=12288) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j44865To51009 j51009To57153 (by decide)
private theorem j35649To57153 : linearSum (contribution 999999999999999) 35649 21504%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=35649) (b:=44865) (m:=9216) (n:=12288) (total:=21504) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j35649To44865 j44865To57153 (by decide)
private theorem j14159To57153 : linearSum (contribution 999999999999999) 14159 42994%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=14159) (b:=35649) (m:=21490) (n:=21504) (total:=42994) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j14159To35649 j35649To57153 (by decide)
private theorem j60225To66305 : linearSum (contribution 999999999999999) 60225 6080%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=60225) (b:=63297) (m:=3072) (n:=3008) (total:=6080) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join43.checked DivisorParity15Join44.checked (by decide)
private theorem j57153To66305 : linearSum (contribution 999999999999999) 57153 9152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=57153) (b:=60225) (m:=3072) (n:=6080) (total:=9152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join42.checked j60225To66305 (by decide)
private theorem j66305To72449 : linearSum (contribution 999999999999999) 66305 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=66305) (b:=69377) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join45.checked DivisorParity15Join46.checked (by decide)
private theorem j72449To78593 : linearSum (contribution 999999999999999) 72449 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=72449) (b:=75521) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join47.checked DivisorParity15Join48.checked (by decide)
private theorem j66305To78593 : linearSum (contribution 999999999999999) 66305 12288%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=66305) (b:=72449) (m:=6144) (n:=6144) (total:=12288) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j66305To72449 j72449To78593 (by decide)
private theorem j57153To78593 : linearSum (contribution 999999999999999) 57153 21440%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=57153) (b:=66305) (m:=9152) (n:=12288) (total:=21440) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j57153To66305 j66305To78593 (by decide)
private theorem j78593To84737 : linearSum (contribution 999999999999999) 78593 6144%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=78593) (b:=81665) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join49.checked DivisorParity15Join50.checked (by decide)
private theorem j84737To90881 : linearSum (contribution 999999999999999) 84737 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=84737) (b:=87809) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join51.checked DivisorParity15Join52.checked (by decide)
private theorem j78593To90881 : linearSum (contribution 999999999999999) 78593 12288%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=78593) (b:=84737) (m:=6144) (n:=6144) (total:=12288) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j78593To84737 j84737To90881 (by decide)
private theorem j90881To97025 : linearSum (contribution 999999999999999) 90881 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=90881) (b:=93953) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join53.checked DivisorParity15Join54.checked (by decide)
private theorem j97025To103105 : linearSum (contribution 999999999999999) 97025 6080%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=97025) (b:=100033) (m:=3008) (n:=3072) (total:=6080) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join55.checked DivisorParity15Join56.checked (by decide)
private theorem j90881To103105 : linearSum (contribution 999999999999999) 90881 12224%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=90881) (b:=97025) (m:=6144) (n:=6080) (total:=12224) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j90881To97025 j97025To103105 (by decide)
private theorem j78593To103105 : linearSum (contribution 999999999999999) 78593 24512%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=78593) (b:=90881) (m:=12288) (n:=12224) (total:=24512) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j78593To90881 j90881To103105 (by decide)
private theorem j57153To103105 : linearSum (contribution 999999999999999) 57153 45952%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=57153) (b:=78593) (m:=21440) (n:=24512) (total:=45952) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j57153To78593 j78593To103105 (by decide)
private theorem j14159To103105 : linearSum (contribution 999999999999999) 14159 88946%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=14159) (b:=57153) (m:=42994) (n:=45952) (total:=88946) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j14159To57153 j57153To103105 (by decide)
private theorem j1To103105 : linearSum (contribution 999999999999999) 1 103104%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=14159) (m:=14158) (n:=88946) (total:=103104) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j1To14159 j14159To103105 (by decide)
private theorem j106177To112321 : linearSum (contribution 999999999999999) 106177 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=106177) (b:=109249) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join58.checked DivisorParity15Join59.checked (by decide)
private theorem j103105To112321 : linearSum (contribution 999999999999999) 103105 9216%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=103105) (b:=106177) (m:=3072) (n:=6144) (total:=9216) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join57.checked j106177To112321 (by decide)
private theorem j112321To118465 : linearSum (contribution 999999999999999) 112321 6144%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=112321) (b:=115393) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join60.checked DivisorParity15Join61.checked (by decide)
private theorem j118465To124609 : linearSum (contribution 999999999999999) 118465 6144%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=118465) (b:=121537) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join62.checked DivisorParity15Join63.checked (by decide)
private theorem j112321To124609 : linearSum (contribution 999999999999999) 112321 12288%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=112321) (b:=118465) (m:=6144) (n:=6144) (total:=12288) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j112321To118465 j118465To124609 (by decide)
private theorem j103105To124609 : linearSum (contribution 999999999999999) 103105 21504%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=103105) (b:=112321) (m:=9216) (n:=12288) (total:=21504) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j103105To112321 j112321To124609 (by decide)
private theorem j127715To134558 : linearSum (contribution 999999999999999) 127715 6843%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=127715) (b:=131041) (m:=3326) (n:=3517) (total:=6843) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join65.checked DivisorParity15Join66.checked (by decide)
private theorem j124609To134558 : linearSum (contribution 999999999999999) 124609 9949%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=124609) (b:=127715) (m:=3106) (n:=6843) (total:=9949) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join64.checked j127715To134558 (by decide)
private theorem j134558To142731 : linearSum (contribution 999999999999999) 134558 8173%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=134558) (b:=138464) (m:=3906) (n:=4267) (total:=8173) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join67.checked DivisorParity15Join68.checked (by decide)
private theorem j142731To152600 : linearSum (contribution 999999999999999) 142731 9869%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=142731) (b:=147418) (m:=4687) (n:=5182) (total:=9869) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join69.checked DivisorParity15Join70.checked (by decide)
private theorem j134558To152600 : linearSum (contribution 999999999999999) 134558 18042%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=134558) (b:=142731) (m:=8173) (n:=9869) (total:=18042) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j134558To142731 j142731To152600 (by decide)
private theorem j124609To152600 : linearSum (contribution 999999999999999) 124609 27991%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=124609) (b:=134558) (m:=9949) (n:=18042) (total:=27991) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j124609To134558 j134558To152600 (by decide)
private theorem j103105To152600 : linearSum (contribution 999999999999999) 103105 49495%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=103105) (b:=124609) (m:=21504) (n:=27991) (total:=49495) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j103105To124609 j124609To152600 (by decide)
private theorem j158370To172013 : linearSum (contribution 999999999999999) 158370 13643%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=158370) (b:=164691) (m:=6321) (n:=7322) (total:=13643) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join72.checked DivisorParity15Join73.checked (by decide)
private theorem j152600To172013 : linearSum (contribution 999999999999999) 152600 19413%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=152600) (b:=158370) (m:=5770) (n:=13643) (total:=19413) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join71.checked j158370To172013 (by decide)
private theorem j172013To190165 : linearSum (contribution 999999999999999) 172013 18152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=172013) (b:=180408) (m:=8395) (n:=9757) (total:=18152) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join74.checked DivisorParity15Join75.checked (by decide)
private theorem j190165To215416 : linearSum (contribution 999999999999999) 190165 25251%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=190165) (b:=201530) (m:=11365) (n:=13886) (total:=25251) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join76.checked DivisorParity15Join77.checked (by decide)
private theorem j172013To215416 : linearSum (contribution 999999999999999) 172013 43403%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=172013) (b:=190165) (m:=18152) (n:=25251) (total:=43403) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j172013To190165 j190165To215416 (by decide)
private theorem j152600To215416 : linearSum (contribution 999999999999999) 152600 62816%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=152600) (b:=172013) (m:=19413) (n:=43403) (total:=62816) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j152600To172013 j172013To215416 (by decide)
private theorem j215416To254370 : linearSum (contribution 999999999999999) 215416 38954%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=215416) (b:=232326) (m:=16910) (n:=22044) (total:=38954) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join78.checked DivisorParity15Join79.checked (by decide)
private theorem j254370To326408 : linearSum (contribution 999999999999999) 254370 72038%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=254370) (b:=283524) (m:=29154) (n:=42884) (total:=72038) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join80.checked DivisorParity15Join81.checked (by decide)
private theorem j215416To326408 : linearSum (contribution 999999999999999) 215416 110992%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=215416) (b:=254370) (m:=38954) (n:=72038) (total:=110992) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j215416To254370 j254370To326408 (by decide)
private theorem j326408To538695 : linearSum (contribution 999999999999999) 326408 212287%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=326408) (b:=396153) (m:=69745) (n:=142542) (total:=212287) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join82.checked DivisorParity15Join83.checked (by decide)
private theorem j538695To2031617 : linearSum (contribution 999999999999999) 538695 1492922%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=538695) (b:=983041) (m:=444346) (n:=1048576) (total:=1492922) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join84.checked DivisorParity15Join85.checked (by decide)
private theorem j326408To2031617 : linearSum (contribution 999999999999999) 326408 1705209%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=326408) (b:=538695) (m:=212287) (n:=1492922) (total:=1705209) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j326408To538695 j538695To2031617 (by decide)
private theorem j215416To2031617 : linearSum (contribution 999999999999999) 215416 1816201%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=215416) (b:=326408) (m:=110992) (n:=1705209) (total:=1816201) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j215416To326408 j326408To2031617 (by decide)
private theorem j152600To2031617 : linearSum (contribution 999999999999999) 152600 1879017%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=152600) (b:=215416) (m:=62816) (n:=1816201) (total:=1879017) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j152600To215416 j215416To2031617 (by decide)
private theorem j103105To2031617 : linearSum (contribution 999999999999999) 103105 1928512%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=103105) (b:=152600) (m:=49495) (n:=1879017) (total:=1928512) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j103105To152600 j152600To2031617 (by decide)
private theorem j3080193To5177345 : linearSum (contribution 999999999999999) 3080193 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=3080193) (b:=4128769) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join87.checked DivisorParity15Join88.checked (by decide)
private theorem j2031617To5177345 : linearSum (contribution 999999999999999) 2031617 3145728%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=2031617) (b:=3080193) (m:=1048576) (n:=2097152) (total:=3145728) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join86.checked j3080193To5177345 (by decide)
private theorem j5177345To7274497 : linearSum (contribution 999999999999999) 5177345 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=5177345) (b:=6225921) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join89.checked DivisorParity15Join90.checked (by decide)
private theorem j7274497To9371649 : linearSum (contribution 999999999999999) 7274497 2097152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=7274497) (b:=8323073) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join91.checked DivisorParity15Join92.checked (by decide)
private theorem j5177345To9371649 : linearSum (contribution 999999999999999) 5177345 4194304%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=5177345) (b:=7274497) (m:=2097152) (n:=2097152) (total:=4194304) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j5177345To7274497 j7274497To9371649 (by decide)
private theorem j2031617To9371649 : linearSum (contribution 999999999999999) 2031617 7340032%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=2031617) (b:=5177345) (m:=3145728) (n:=4194304) (total:=7340032) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j2031617To5177345 j5177345To9371649 (by decide)
private theorem j10420225To12517377 : linearSum (contribution 999999999999999) 10420225 2097152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=10420225) (b:=11468801) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity15Join94.checked DivisorParity15Join95.checked (by decide)
private theorem j9371649To12517377 : linearSum (contribution 999999999999999) 9371649 3145728%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=9371649) (b:=10420225) (m:=1048576) (n:=2097152) (total:=3145728) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join93.checked j10420225To12517377 (by decide)
private theorem j12517377To14614529 : linearSum (contribution 999999999999999) 12517377 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=12517377) (b:=13565953) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join96.checked DivisorParity15Join97.checked (by decide)
private theorem j14614529To16711681 : linearSum (contribution 999999999999999) 14614529 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=14614529) (b:=15663105) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join98.checked DivisorParity15Join99.checked (by decide)
private theorem j12517377To16711681 : linearSum (contribution 999999999999999) 12517377 4194304%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=12517377) (b:=14614529) (m:=2097152) (n:=2097152) (total:=4194304) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j12517377To14614529 j14614529To16711681 (by decide)
private theorem j9371649To16711681 : linearSum (contribution 999999999999999) 9371649 7340032%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=9371649) (b:=12517377) (m:=3145728) (n:=4194304) (total:=7340032) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j9371649To12517377 j12517377To16711681 (by decide)
private theorem j2031617To16711681 : linearSum (contribution 999999999999999) 2031617 14680064%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=2031617) (b:=9371649) (m:=7340032) (n:=7340032) (total:=14680064) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j2031617To9371649 j9371649To16711681 (by decide)
private theorem j17760257To19857409 : linearSum (contribution 999999999999999) 17760257 2097152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=17760257) (b:=18808833) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join101.checked DivisorParity15Join102.checked (by decide)
private theorem j16711681To19857409 : linearSum (contribution 999999999999999) 16711681 3145728%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=16711681) (b:=17760257) (m:=1048576) (n:=2097152) (total:=3145728) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join100.checked j17760257To19857409 (by decide)
private theorem j19857409To21954561 : linearSum (contribution 999999999999999) 19857409 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=19857409) (b:=20905985) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join103.checked DivisorParity15Join104.checked (by decide)
private theorem j21954561To24051713 : linearSum (contribution 999999999999999) 21954561 2097152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=21954561) (b:=23003137) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join105.checked DivisorParity15Join106.checked (by decide)
private theorem j19857409To24051713 : linearSum (contribution 999999999999999) 19857409 4194304%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=19857409) (b:=21954561) (m:=2097152) (n:=2097152) (total:=4194304) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j19857409To21954561 j21954561To24051713 (by decide)
private theorem j16711681To24051713 : linearSum (contribution 999999999999999) 16711681 7340032%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=16711681) (b:=19857409) (m:=3145728) (n:=4194304) (total:=7340032) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j16711681To19857409 j19857409To24051713 (by decide)
private theorem j24051713To26148865 : linearSum (contribution 999999999999999) 24051713 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=24051713) (b:=25100289) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join107.checked DivisorParity15Join108.checked (by decide)
private theorem j26148865To28246017 : linearSum (contribution 999999999999999) 26148865 2097152%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=26148865) (b:=27197441) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity15Join109.checked DivisorParity15Join110.checked (by decide)
private theorem j24051713To28246017 : linearSum (contribution 999999999999999) 24051713 4194304%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=24051713) (b:=26148865) (m:=2097152) (n:=2097152) (total:=4194304) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j24051713To26148865 j26148865To28246017 (by decide)
private theorem j28246017To30343169 : linearSum (contribution 999999999999999) 28246017 2097152%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=28246017) (b:=29294593) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity15Join111.checked DivisorParity15Join112.checked (by decide)
private theorem j30343169To31622777 : linearSum (contribution 999999999999999) 30343169 1279608%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=30343169) (b:=31391745) (m:=1048576) (n:=231032) (total:=1279608) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity15Join113.checked DivisorParity15Join114.checked (by decide)
private theorem j28246017To31622777 : linearSum (contribution 999999999999999) 28246017 3376760%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=28246017) (b:=30343169) (m:=2097152) (n:=1279608) (total:=3376760) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j28246017To30343169 j30343169To31622777 (by decide)
private theorem j24051713To31622777 : linearSum (contribution 999999999999999) 24051713 7571064%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=24051713) (b:=28246017) (m:=4194304) (n:=3376760) (total:=7571064) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j24051713To28246017 j28246017To31622777 (by decide)
private theorem j16711681To31622777 : linearSum (contribution 999999999999999) 16711681 14911096%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=16711681) (b:=24051713) (m:=7340032) (n:=7571064) (total:=14911096) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j16711681To24051713 j24051713To31622777 (by decide)
private theorem j2031617To31622777 : linearSum (contribution 999999999999999) 2031617 29591160%2=1 :=
  merge_at (f:=contribution 999999999999999) (a:=2031617) (b:=16711681) (m:=14680064) (n:=14911096) (total:=29591160) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j2031617To16711681 j16711681To31622777 (by decide)
private theorem j103105To31622777 : linearSum (contribution 999999999999999) 103105 31519672%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=103105) (b:=2031617) (m:=1928512) (n:=29591160) (total:=31519672) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j103105To2031617 j2031617To31622777 (by decide)
private theorem j1To31622777 : linearSum (contribution 999999999999999) 1 31622776%2=0 :=
  merge_at (f:=contribution 999999999999999) (a:=1) (b:=103105) (m:=103104) (n:=31519672) (total:=31622776) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j1To103105 j103105To31622777 (by decide)
theorem checked : linearSum (contribution 999999999999999) 1 31622776%2=0 := j1To31622777
end DivisorParity15Sum
