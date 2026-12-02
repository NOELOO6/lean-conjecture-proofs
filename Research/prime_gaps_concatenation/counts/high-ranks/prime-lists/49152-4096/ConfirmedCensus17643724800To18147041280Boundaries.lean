module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Bounds0
import ConfirmedCensus17643724800To18147041280Bounds1
import ConfirmedCensus17643724800To18147041280Bounds10
import ConfirmedCensus17643724800To18147041280Bounds11
import ConfirmedCensus17643724800To18147041280Bounds12
import ConfirmedCensus17643724800To18147041280Bounds13
import ConfirmedCensus17643724800To18147041280Bounds14
import ConfirmedCensus17643724800To18147041280Bounds15
import ConfirmedCensus17643724800To18147041280Bounds16
import ConfirmedCensus17643724800To18147041280Bounds17
import ConfirmedCensus17643724800To18147041280Bounds18
import ConfirmedCensus17643724800To18147041280Bounds19
import ConfirmedCensus17643724800To18147041280Bounds2
import ConfirmedCensus17643724800To18147041280Bounds20
import ConfirmedCensus17643724800To18147041280Bounds21
import ConfirmedCensus17643724800To18147041280Bounds22
import ConfirmedCensus17643724800To18147041280Bounds23
import ConfirmedCensus17643724800To18147041280Bounds24
import ConfirmedCensus17643724800To18147041280Bounds25
import ConfirmedCensus17643724800To18147041280Bounds26
import ConfirmedCensus17643724800To18147041280Bounds27
import ConfirmedCensus17643724800To18147041280Bounds28
import ConfirmedCensus17643724800To18147041280Bounds29
import ConfirmedCensus17643724800To18147041280Bounds3
import ConfirmedCensus17643724800To18147041280Bounds30
import ConfirmedCensus17643724800To18147041280Bounds31
import ConfirmedCensus17643724800To18147041280Bounds32
import ConfirmedCensus17643724800To18147041280Bounds33
import ConfirmedCensus17643724800To18147041280Bounds34
import ConfirmedCensus17643724800To18147041280Bounds35
import ConfirmedCensus17643724800To18147041280Bounds36
import ConfirmedCensus17643724800To18147041280Bounds37
import ConfirmedCensus17643724800To18147041280Bounds38
import ConfirmedCensus17643724800To18147041280Bounds39
import ConfirmedCensus17643724800To18147041280Bounds4
import ConfirmedCensus17643724800To18147041280Bounds40
import ConfirmedCensus17643724800To18147041280Bounds41
import ConfirmedCensus17643724800To18147041280Bounds42
import ConfirmedCensus17643724800To18147041280Bounds43
import ConfirmedCensus17643724800To18147041280Bounds44
import ConfirmedCensus17643724800To18147041280Bounds45
import ConfirmedCensus17643724800To18147041280Bounds46
import ConfirmedCensus17643724800To18147041280Bounds47
import ConfirmedCensus17643724800To18147041280Bounds48
import ConfirmedCensus17643724800To18147041280Bounds49
import ConfirmedCensus17643724800To18147041280Bounds5
import ConfirmedCensus17643724800To18147041280Bounds50
import ConfirmedCensus17643724800To18147041280Bounds51
import ConfirmedCensus17643724800To18147041280Bounds52
import ConfirmedCensus17643724800To18147041280Bounds53
import ConfirmedCensus17643724800To18147041280Bounds54
import ConfirmedCensus17643724800To18147041280Bounds55
import ConfirmedCensus17643724800To18147041280Bounds56
import ConfirmedCensus17643724800To18147041280Bounds57
import ConfirmedCensus17643724800To18147041280Bounds58
import ConfirmedCensus17643724800To18147041280Bounds59
import ConfirmedCensus17643724800To18147041280Bounds6
import ConfirmedCensus17643724800To18147041280Bounds60
import ConfirmedCensus17643724800To18147041280Bounds61
import ConfirmedCensus17643724800To18147041280Bounds62
import ConfirmedCensus17643724800To18147041280Bounds63
import ConfirmedCensus17643724800To18147041280Bounds64
import ConfirmedCensus17643724800To18147041280Bounds65
import ConfirmedCensus17643724800To18147041280Bounds66
import ConfirmedCensus17643724800To18147041280Bounds67
import ConfirmedCensus17643724800To18147041280Bounds68
import ConfirmedCensus17643724800To18147041280Bounds69
import ConfirmedCensus17643724800To18147041280Bounds7
import ConfirmedCensus17643724800To18147041280Bounds70
import ConfirmedCensus17643724800To18147041280Bounds71
import ConfirmedCensus17643724800To18147041280Bounds72
import ConfirmedCensus17643724800To18147041280Bounds73
import ConfirmedCensus17643724800To18147041280Bounds74
import ConfirmedCensus17643724800To18147041280Bounds75
import ConfirmedCensus17643724800To18147041280Bounds76
import ConfirmedCensus17643724800To18147041280Bounds77
import ConfirmedCensus17643724800To18147041280Bounds78
import ConfirmedCensus17643724800To18147041280Bounds79
import ConfirmedCensus17643724800To18147041280Bounds8
import ConfirmedCensus17643724800To18147041280Bounds80
import ConfirmedCensus17643724800To18147041280Bounds81
import ConfirmedCensus17643724800To18147041280Bounds82
import ConfirmedCensus17643724800To18147041280Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem b0_128 : Nat.count Nat.Prime 17643724800+495092 ≤ Nat.count Nat.Prime 17655398400 :=
  join_positive_delta (a:=17643724800) (b:=17649623040) (c:=17655398400) (u:=250080) (v:=245012) (w:=495092) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 17643724800+771305 ≤ Nat.count Nat.Prime 17661911040 :=
  join_positive_delta (a:=17643724800) (b:=17655398400) (c:=17661911040) (u:=495092) (v:=276213) (w:=771305) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 17661911040+524801 ≤ Nat.count Nat.Prime 17674308449 :=
  join_positive_delta (a:=17661911040) (b:=17667938170) (c:=17674308449) (u:=255234) (v:=269567) (w:=524801) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 17661911040+791095 ≤ Nat.count Nat.Prime 17680588800 :=
  join_positive_delta (a:=17661911040) (b:=17674308449) (c:=17680588800) (u:=524801) (v:=266294) (w:=791095) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 17643724800+1562400 ≤ Nat.count Nat.Prime 17680588800 :=
  join_positive_delta (a:=17643724800) (b:=17661911040) (c:=17680588800) (u:=771305) (v:=791095) (w:=1562400) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 17680588800+471035 ≤ Nat.count Nat.Prime 17691693927 :=
  join_positive_delta (a:=17680588800) (b:=17686118400) (c:=17691693927) (u:=234702) (v:=236333) (w:=471035) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 17680588800+734916 ≤ Nat.count Nat.Prime 17697914880 :=
  join_positive_delta (a:=17680588800) (b:=17691693927) (c:=17697914880) (u:=471035) (v:=263881) (w:=734916) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 17697914880+524833 ≤ Nat.count Nat.Prime 17710305450 :=
  join_positive_delta (a:=17697914880) (b:=17704058880) (c:=17710305450) (u:=260016) (v:=264817) (w:=524833) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 17680588800+1259749 ≤ Nat.count Nat.Prime 17710305450 :=
  join_positive_delta (a:=17680588800) (b:=17697914880) (c:=17710305450) (u:=734916) (v:=524833) (w:=1259749) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 17643724800+2822149 ≤ Nat.count Nat.Prime 17710305450 :=
  join_positive_delta (a:=17643724800) (b:=17680588800) (c:=17710305450) (u:=1562400) (v:=1259749) (w:=2822149) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 17710305450+511772 ≤ Nat.count Nat.Prime 17722368000 :=
  join_positive_delta (a:=17710305450) (b:=17716715520) (c:=17722368000) (u:=272009) (v:=239763) (w:=511772) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 17710305450+767014 ≤ Nat.count Nat.Prime 17728389120 :=
  join_positive_delta (a:=17710305450) (b:=17722368000) (c:=17728389120) (u:=511772) (v:=255242) (w:=767014) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 17728389120+530955 ≤ Nat.count Nat.Prime 17740922880 :=
  join_positive_delta (a:=17728389120) (b:=17734410240) (c:=17740922880) (u:=254670) (v:=276285) (w:=530955) b896_960 b960_1024 (by decide)
theorem b704_1024 : Nat.count Nat.Prime 17710305450+1297969 ≤ Nat.count Nat.Prime 17740922880 :=
  join_positive_delta (a:=17710305450) (b:=17728389120) (c:=17740922880) (u:=767014) (v:=530955) (w:=1297969) b704_896 b896_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 17740922880+530557 ≤ Nat.count Nat.Prime 17753456640 :=
  join_positive_delta (a:=17740922880) (b:=17747268252) (c:=17753456640) (u:=268618) (v:=261939) (w:=530557) b1024_1088 b1088_1152 (by decide)
theorem b1024_1216 : Nat.count Nat.Prime 17740922880+790789 ≤ Nat.count Nat.Prime 17759600640 :=
  join_positive_delta (a:=17740922880) (b:=17753456640) (c:=17759600640) (u:=530557) (v:=260232) (w:=790789) b1024_1152 b1152_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 17759600640+499688 ≤ Nat.count Nat.Prime 17771397120 :=
  join_positive_delta (a:=17759600640) (b:=17765239467) (c:=17771397120) (u:=238638) (v:=261050) (w:=499688) b1216_1280 b1280_1344 (by decide)
theorem b1024_1344 : Nat.count Nat.Prime 17740922880+1290477 ≤ Nat.count Nat.Prime 17771397120 :=
  join_positive_delta (a:=17740922880) (b:=17759600640) (c:=17771397120) (u:=790789) (v:=499688) (w:=1290477) b1024_1216 b1216_1344 (by decide)
theorem b704_1344 : Nat.count Nat.Prime 17710305450+2588446 ≤ Nat.count Nat.Prime 17771397120 :=
  join_positive_delta (a:=17710305450) (b:=17740922880) (c:=17771397120) (u:=1297969) (v:=1290477) (w:=2588446) b704_1024 b1024_1344 (by decide)
theorem b0_1344 : Nat.count Nat.Prime 17643724800+5410595 ≤ Nat.count Nat.Prime 17771397120 :=
  join_positive_delta (a:=17643724800) (b:=17710305450) (c:=17771397120) (u:=2822149) (v:=2588446) (w:=5410595) b0_704 b704_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 17771397120+488677 ≤ Nat.count Nat.Prime 17782930876 :=
  join_positive_delta (a:=17771397120) (b:=17777172480) (c:=17782930876) (u:=244519) (v:=244158) (w:=488677) b1344_1408 b1408_1472 (by decide)
theorem b1344_1536 : Nat.count Nat.Prime 17771397120+739149 ≤ Nat.count Nat.Prime 17788846080 :=
  join_positive_delta (a:=17771397120) (b:=17782930876) (c:=17788846080) (u:=488677) (v:=250472) (w:=739149) b1344_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 17788846080+535847 ≤ Nat.count Nat.Prime 17801502720 :=
  join_positive_delta (a:=17788846080) (b:=17795235840) (c:=17801502720) (u:=270737) (v:=265110) (w:=535847) b1536_1600 b1600_1664 (by decide)
theorem b1536_1728 : Nat.count Nat.Prime 17788846080+822281 ≤ Nat.count Nat.Prime 17808261120 :=
  join_positive_delta (a:=17788846080) (b:=17801502720) (c:=17808261120) (u:=535847) (v:=286434) (w:=822281) b1536_1664 b1664_1728 (by decide)
theorem b1344_1728 : Nat.count Nat.Prime 17771397120+1561430 ≤ Nat.count Nat.Prime 17808261120 :=
  join_positive_delta (a:=17771397120) (b:=17788846080) (c:=17808261120) (u:=739149) (v:=822281) (w:=1561430) b1344_1536 b1536_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 17808261120+546782 ≤ Nat.count Nat.Prime 17821163520 :=
  join_positive_delta (a:=17808261120) (b:=17814528000) (c:=17821163520) (u:=265845) (v:=280937) (w:=546782) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 17808261120+802152 ≤ Nat.count Nat.Prime 17827186817 :=
  join_positive_delta (a:=17808261120) (b:=17821163520) (c:=17827186817) (u:=546782) (v:=255370) (w:=802152) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 17827186817+509673 ≤ Nat.count Nat.Prime 17839226880 :=
  join_positive_delta (a:=17827186817) (b:=17832960000) (c:=17839226880) (u:=244118) (v:=265555) (w:=509673) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 17808261120+1311825 ≤ Nat.count Nat.Prime 17839226880 :=
  join_positive_delta (a:=17808261120) (b:=17827186817) (c:=17839226880) (u:=802152) (v:=509673) (w:=1311825) b1728_1920 b1920_2048 (by decide)
theorem b1344_2048 : Nat.count Nat.Prime 17771397120+2873255 ≤ Nat.count Nat.Prime 17839226880 :=
  join_positive_delta (a:=17771397120) (b:=17808261120) (c:=17839226880) (u:=1561430) (v:=1311825) (w:=2873255) b1344_1728 b1728_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 17839226880+495182 ≤ Nat.count Nat.Prime 17850900480 :=
  join_positive_delta (a:=17839226880) (b:=17845125120) (c:=17850900480) (u:=250419) (v:=244763) (w:=495182) b2048_2112 b2112_2176 (by decide)
theorem b2048_2240 : Nat.count Nat.Prime 17839226880+729855 ≤ Nat.count Nat.Prime 17856430080 :=
  join_positive_delta (a:=17839226880) (b:=17850900480) (c:=17856430080) (u:=495182) (v:=234673) (w:=729855) b2048_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 17856430080+517905 ≤ Nat.count Nat.Prime 17868661763 :=
  join_positive_delta (a:=17856430080) (b:=17862574080) (c:=17868661763) (u:=259833) (v:=258072) (w:=517905) b2240_2304 b2304_2368 (by decide)
theorem b2048_2368 : Nat.count Nat.Prime 17839226880+1247760 ≤ Nat.count Nat.Prime 17868661763 :=
  join_positive_delta (a:=17839226880) (b:=17856430080) (c:=17868661763) (u:=729855) (v:=517905) (w:=1247760) b2048_2240 b2240_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 17868661763+512091 ≤ Nat.count Nat.Prime 17880760320 :=
  join_positive_delta (a:=17868661763) (b:=17874370560) (c:=17880760320) (u:=241581) (v:=270510) (w:=512091) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 17868661763+762763 ≤ Nat.count Nat.Prime 17886658560 :=
  join_positive_delta (a:=17868661763) (b:=17880760320) (c:=17886658560) (u:=512091) (v:=250672) (w:=762763) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 17886658560+530294 ≤ Nat.count Nat.Prime 17899192320 :=
  join_positive_delta (a:=17886658560) (b:=17892925440) (c:=17899192320) (u:=264940) (v:=265354) (w:=530294) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 17868661763+1293057 ≤ Nat.count Nat.Prime 17899192320 :=
  join_positive_delta (a:=17868661763) (b:=17886658560) (c:=17899192320) (u:=762763) (v:=530294) (w:=1293057) b2368_2560 b2560_2688 (by decide)
theorem b2048_2688 : Nat.count Nat.Prime 17839226880+2540817 ≤ Nat.count Nat.Prime 17899192320 :=
  join_positive_delta (a:=17839226880) (b:=17868661763) (c:=17899192320) (u:=1247760) (v:=1293057) (w:=2540817) b2048_2368 b2368_2688 (by decide)
theorem b1344_2688 : Nat.count Nat.Prime 17771397120+5414072 ≤ Nat.count Nat.Prime 17899192320 :=
  join_positive_delta (a:=17771397120) (b:=17839226880) (c:=17899192320) (u:=2873255) (v:=2540817) (w:=5414072) b1344_2048 b2048_2688 (by decide)
theorem b0_2688 : Nat.count Nat.Prime 17643724800+10824667 ≤ Nat.count Nat.Prime 17899192320 :=
  join_positive_delta (a:=17643724800) (b:=17771397120) (c:=17899192320) (u:=5410595) (v:=5414072) (w:=10824667) b0_1344 b1344_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 17899192320+515514 ≤ Nat.count Nat.Prime 17911357440 :=
  join_positive_delta (a:=17899192320) (b:=17905199133) (c:=17911357440) (u:=254846) (v:=260668) (w:=515514) b2688_2752 b2752_2816 (by decide)
theorem b2688_2880 : Nat.count Nat.Prime 17899192320+776271 ≤ Nat.count Nat.Prime 17917501440 :=
  join_positive_delta (a:=17899192320) (b:=17911357440) (c:=17917501440) (u:=515514) (v:=260757) (w:=776271) b2688_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 17917501440+520664 ≤ Nat.count Nat.Prime 17929789440 :=
  join_positive_delta (a:=17917501440) (b:=17923891200) (c:=17929789440) (u:=270746) (v:=249918) (w:=520664) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 17917501440+784782 ≤ Nat.count Nat.Prime 17936029358 :=
  join_positive_delta (a:=17917501440) (b:=17929789440) (c:=17936029358) (u:=520664) (v:=264118) (w:=784782) b2880_3008 b3008_3072 (by decide)
theorem b2688_3072 : Nat.count Nat.Prime 17899192320+1561053 ≤ Nat.count Nat.Prime 17936029358 :=
  join_positive_delta (a:=17899192320) (b:=17917501440) (c:=17936029358) (u:=776271) (v:=784782) (w:=1561053) b2688_2880 b2880_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 17936029358+531723 ≤ Nat.count Nat.Prime 17948590080 :=
  join_positive_delta (a:=17936029358) (b:=17942323200) (c:=17948590080) (u:=266268) (v:=265455) (w:=531723) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 17936029358+790620 ≤ Nat.count Nat.Prime 17954707455 :=
  join_positive_delta (a:=17936029358) (b:=17948590080) (c:=17954707455) (u:=531723) (v:=258897) (w:=790620) b3072_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 17954707455+478206 ≤ Nat.count Nat.Prime 17965997554 :=
  join_positive_delta (a:=17954707455) (b:=17960382988) (c:=17965997554) (u:=240524) (v:=237682) (w:=478206) b3264_3328 b3328_3392 (by decide)
theorem b3072_3392 : Nat.count Nat.Prime 17936029358+1268826 ≤ Nat.count Nat.Prime 17965997554 :=
  join_positive_delta (a:=17936029358) (b:=17954707455) (c:=17965997554) (u:=790620) (v:=478206) (w:=1268826) b3072_3264 b3264_3392 (by decide)
theorem b2688_3392 : Nat.count Nat.Prime 17899192320+2829879 ≤ Nat.count Nat.Prime 17965997554 :=
  join_positive_delta (a:=17899192320) (b:=17936029358) (c:=17965997554) (u:=1561053) (v:=1268826) (w:=2829879) b2688_3072 b3072_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 17965997554+506808 ≤ Nat.count Nat.Prime 17977958400 :=
  join_positive_delta (a:=17965997554) (b:=17972183040) (c:=17977958400) (u:=262205) (v:=244603) (w:=506808) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 17965997554+771852 ≤ Nat.count Nat.Prime 17984225280 :=
  join_positive_delta (a:=17965997554) (b:=17977958400) (c:=17984225280) (u:=506808) (v:=265044) (w:=771852) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 17984225280+535927 ≤ Nat.count Nat.Prime 17996881920 :=
  join_positive_delta (a:=17984225280) (b:=17990737920) (c:=17996881920) (u:=276024) (v:=259903) (w:=535927) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 17965997554+1307779 ≤ Nat.count Nat.Prime 17996881920 :=
  join_positive_delta (a:=17965997554) (b:=17984225280) (c:=17996881920) (u:=771852) (v:=535927) (w:=1307779) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 17996881920+546828 ≤ Nat.count Nat.Prime 18009784320 :=
  join_positive_delta (a:=17996881920) (b:=18003640320) (c:=18009784320) (u:=286375) (v:=260453) (w:=546828) b3712_3776 b3776_3840 (by decide)
theorem b3712_3904 : Nat.count Nat.Prime 17996881920+812096 ≤ Nat.count Nat.Prime 18016051200 :=
  join_positive_delta (a:=17996881920) (b:=18009784320) (c:=18016051200) (u:=546828) (v:=265268) (w:=812096) b3712_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 18016051200+496883 ≤ Nat.count Nat.Prime 18027795255 :=
  join_positive_delta (a:=18016051200) (b:=18022195200) (c:=18027795255) (u:=259821) (v:=237062) (w:=496883) b3904_3968 b3968_4032 (by decide)
theorem b3712_4032 : Nat.count Nat.Prime 17996881920+1308979 ≤ Nat.count Nat.Prime 18027795255 :=
  join_positive_delta (a:=17996881920) (b:=18016051200) (c:=18027795255) (u:=812096) (v:=496883) (w:=1308979) b3712_3904 b3904_4032 (by decide)
theorem b3392_4032 : Nat.count Nat.Prime 17965997554+2616758 ≤ Nat.count Nat.Prime 18027795255 :=
  join_positive_delta (a:=17965997554) (b:=17996881920) (c:=18027795255) (u:=1307779) (v:=1308979) (w:=2616758) b3392_3712 b3712_4032 (by decide)
theorem b2688_4032 : Nat.count Nat.Prime 17899192320+5446637 ≤ Nat.count Nat.Prime 18027795255 :=
  join_positive_delta (a:=17899192320) (b:=17965997554) (c:=18027795255) (u:=2829879) (v:=2616758) (w:=5446637) b2688_3392 b3392_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 18027795255+538630 ≤ Nat.count Nat.Prime 18040504320 :=
  join_positive_delta (a:=18027795255) (b:=18033991680) (c:=18040504320) (u:=262223) (v:=276407) (w:=538630) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 18027795255+793754 ≤ Nat.count Nat.Prime 18046525440 :=
  join_positive_delta (a:=18027795255) (b:=18040504320) (c:=18046525440) (u:=538630) (v:=255124) (w:=793754) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 18046525440+520053 ≤ Nat.count Nat.Prime 18058813440 :=
  join_positive_delta (a:=18046525440) (b:=18052724789) (c:=18058813440) (u:=262216) (v:=257837) (w:=520053) b4224_4288 b4288_4352 (by decide)
theorem b4032_4352 : Nat.count Nat.Prime 18027795255+1313807 ≤ Nat.count Nat.Prime 18058813440 :=
  join_positive_delta (a:=18027795255) (b:=18046525440) (c:=18058813440) (u:=793754) (v:=520053) (w:=1313807) b4032_4224 b4224_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 18058813440+499775 ≤ Nat.count Nat.Prime 18070609920 :=
  join_positive_delta (a:=18058813440) (b:=18064711680) (c:=18070609920) (u:=250025) (v:=249750) (w:=499775) b4352_4416 b4416_4480 (by decide)
theorem b4352_4544 : Nat.count Nat.Prime 18058813440+770628 ≤ Nat.count Nat.Prime 18076999680 :=
  join_positive_delta (a:=18058813440) (b:=18070609920) (c:=18076999680) (u:=499775) (v:=270853) (w:=770628) b4352_4480 b4480_4544 (by decide)
theorem b4544_4672 : Nat.count Nat.Prime 18076999680+509514 ≤ Nat.count Nat.Prime 18089041920 :=
  join_positive_delta (a:=18076999680) (b:=18082775040) (c:=18089041920) (u:=244239) (v:=265275) (w:=509514) b4544_4608 b4608_4672 (by decide)
theorem b4352_4672 : Nat.count Nat.Prime 18058813440+1280142 ≤ Nat.count Nat.Prime 18089041920 :=
  join_positive_delta (a:=18058813440) (b:=18076999680) (c:=18089041920) (u:=770628) (v:=509514) (w:=1280142) b4352_4544 b4544_4672 (by decide)
theorem b4032_4672 : Nat.count Nat.Prime 18027795255+2593949 ≤ Nat.count Nat.Prime 18089041920 :=
  join_positive_delta (a:=18027795255) (b:=18058813440) (c:=18089041920) (u:=1313807) (v:=1280142) (w:=2593949) b4032_4352 b4352_4672 (by decide)
theorem b4672_4800 : Nat.count Nat.Prime 18089041920+525180 ≤ Nat.count Nat.Prime 18101452800 :=
  join_positive_delta (a:=18089041920) (b:=18095185920) (c:=18101452800) (u:=260186) (v:=264994) (w:=525180) b4672_4736 b4736_4800 (by decide)
theorem b4672_4864 : Nat.count Nat.Prime 18089041920+795658 ≤ Nat.count Nat.Prime 18107842560 :=
  join_positive_delta (a:=18089041920) (b:=18101452800) (c:=18107842560) (u:=525180) (v:=270478) (w:=795658) b4672_4800 b4800_4864 (by decide)
theorem b4864_4992 : Nat.count Nat.Prime 18107842560+520049 ≤ Nat.count Nat.Prime 18120130560 :=
  join_positive_delta (a:=18107842560) (b:=18114109440) (c:=18120130560) (u:=265717) (v:=254332) (w:=520049) b4864_4928 b4928_4992 (by decide)
theorem b4672_4992 : Nat.count Nat.Prime 18089041920+1315707 ≤ Nat.count Nat.Prime 18120130560 :=
  join_positive_delta (a:=18089041920) (b:=18107842560) (c:=18120130560) (u:=795658) (v:=520049) (w:=1315707) b4672_4864 b4864_4992 (by decide)
theorem b4992_5120 : Nat.count Nat.Prime 18120130560+509030 ≤ Nat.count Nat.Prime 18132172800 :=
  join_positive_delta (a:=18120130560) (b:=18126028800) (c:=18132172800) (u:=249082) (v:=259948) (w:=509030) b4992_5056 b5056_5120 (by decide)
theorem b4992_5184 : Nat.count Nat.Prime 18120130560+774304 ≤ Nat.count Nat.Prime 18138439680 :=
  join_positive_delta (a:=18120130560) (b:=18132172800) (c:=18138439680) (u:=509030) (v:=265274) (w:=774304) b4992_5120 b5120_5184 (by decide)
theorem b5184_5273 : Nat.count Nat.Prime 18138439680+363660 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18138439680) (b:=18144829440) (c:=18147041280) (u:=270297) (v:=93363) (w:=363660) b5184_5248 b5248_5273 (by decide)
theorem b4992_5273 : Nat.count Nat.Prime 18120130560+1137964 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18120130560) (b:=18138439680) (c:=18147041280) (u:=774304) (v:=363660) (w:=1137964) b4992_5184 b5184_5273 (by decide)
theorem b4672_5273 : Nat.count Nat.Prime 18089041920+2453671 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18089041920) (b:=18120130560) (c:=18147041280) (u:=1315707) (v:=1137964) (w:=2453671) b4672_4992 b4992_5273 (by decide)
theorem b4032_5273 : Nat.count Nat.Prime 18027795255+5047620 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18027795255) (b:=18089041920) (c:=18147041280) (u:=2593949) (v:=2453671) (w:=5047620) b4032_4672 b4672_5273 (by decide)
theorem b2688_5273 : Nat.count Nat.Prime 17899192320+10494257 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=17899192320) (b:=18027795255) (c:=18147041280) (u:=5446637) (v:=5047620) (w:=10494257) b2688_4032 b4032_5273 (by decide)
theorem b0_5273 : Nat.count Nat.Prime 17643724800+21318924 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=17643724800) (b:=17899192320) (c:=18147041280) (u:=10824667) (v:=10494257) (w:=21318924) b0_2688 b2688_5273 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17643724800=782608710 := h0
theorem c5273 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18147041280=803927634 := h1
theorem c2688 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17899192320=793433377 :=
  positive_midpoint (a:=17643724800) (b:=17899192320) (c:=18147041280) (lo:=782608710) (mid:=793433377) (hi:=803927634) (u:=10824667) (v:=10494257) b0_2688 b2688_5273 (c0 h0 h1) (c5273 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17771397120=788019305 :=
  positive_midpoint (a:=17643724800) (b:=17771397120) (c:=17899192320) (lo:=782608710) (mid:=788019305) (hi:=793433377) (u:=5410595) (v:=5414072) b0_1344 b1344_2688 (c0 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17710305450=785430859 :=
  positive_midpoint (a:=17643724800) (b:=17710305450) (c:=17771397120) (lo:=782608710) (mid:=785430859) (hi:=788019305) (u:=2822149) (v:=2588446) b0_704 b704_1344 (c0 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680588800=784171110 :=
  positive_midpoint (a:=17643724800) (b:=17680588800) (c:=17710305450) (lo:=782608710) (mid:=784171110) (hi:=785430859) (u:=1562400) (v:=1259749) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661911040=783380015 :=
  positive_midpoint (a:=17643724800) (b:=17661911040) (c:=17680588800) (lo:=782608710) (mid:=783380015) (hi:=784171110) (u:=771305) (v:=791095) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655398400=783103802 :=
  positive_midpoint (a:=17643724800) (b:=17655398400) (c:=17661911040) (lo:=782608710) (mid:=783103802) (hi:=783380015) (u:=495092) (v:=276213) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649623040=782858790 :=
  positive_midpoint (a:=17643724800) (b:=17649623040) (c:=17655398400) (lo:=782608710) (mid:=782858790) (hi:=783103802) (u:=250080) (v:=245012) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17674308449=783904816 :=
  positive_midpoint (a:=17661911040) (b:=17674308449) (c:=17680588800) (lo:=783380015) (mid:=783904816) (hi:=784171110) (u:=524801) (v:=266294) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667938170=783635249 :=
  positive_midpoint (a:=17661911040) (b:=17667938170) (c:=17674308449) (lo:=783380015) (mid:=783635249) (hi:=783904816) (u:=255234) (v:=269567) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697914880=784906026 :=
  positive_midpoint (a:=17680588800) (b:=17697914880) (c:=17710305450) (lo:=784171110) (mid:=784906026) (hi:=785430859) (u:=734916) (v:=524833) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691693927=784642145 :=
  positive_midpoint (a:=17680588800) (b:=17691693927) (c:=17697914880) (lo:=784171110) (mid:=784642145) (hi:=784906026) (u:=471035) (v:=263881) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686118400=784405812 :=
  positive_midpoint (a:=17680588800) (b:=17686118400) (c:=17691693927) (lo:=784171110) (mid:=784405812) (hi:=784642145) (u:=234702) (v:=236333) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17704058880=785166042 :=
  positive_midpoint (a:=17697914880) (b:=17704058880) (c:=17710305450) (lo:=784906026) (mid:=785166042) (hi:=785430859) (u:=260016) (v:=264817) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740922880=786728828 :=
  positive_midpoint (a:=17710305450) (b:=17740922880) (c:=17771397120) (lo:=785430859) (mid:=786728828) (hi:=788019305) (u:=1297969) (v:=1290477) b704_1024 b1024_1344 (c704 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17728389120=786197873 :=
  positive_midpoint (a:=17710305450) (b:=17728389120) (c:=17740922880) (lo:=785430859) (mid:=786197873) (hi:=786728828) (u:=767014) (v:=530955) b704_896 b896_1024 (c704 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17722368000=785942631 :=
  positive_midpoint (a:=17710305450) (b:=17722368000) (c:=17728389120) (lo:=785430859) (mid:=785942631) (hi:=786197873) (u:=511772) (v:=255242) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17716715520=785702868 :=
  positive_midpoint (a:=17710305450) (b:=17716715520) (c:=17722368000) (lo:=785430859) (mid:=785702868) (hi:=785942631) (u:=272009) (v:=239763) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734410240=786452543 :=
  positive_midpoint (a:=17728389120) (b:=17734410240) (c:=17740922880) (lo:=786197873) (mid:=786452543) (hi:=786728828) (u:=254670) (v:=276285) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17759600640=787519617 :=
  positive_midpoint (a:=17740922880) (b:=17759600640) (c:=17771397120) (lo:=786728828) (mid:=787519617) (hi:=788019305) (u:=790789) (v:=499688) b1024_1216 b1216_1344 (c1024 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17753456640=787259385 :=
  positive_midpoint (a:=17740922880) (b:=17753456640) (c:=17759600640) (lo:=786728828) (mid:=787259385) (hi:=787519617) (u:=530557) (v:=260232) b1024_1152 b1152_1216 (c1024 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17747268252=786997446 :=
  positive_midpoint (a:=17740922880) (b:=17747268252) (c:=17753456640) (lo:=786728828) (mid:=786997446) (hi:=787259385) (u:=268618) (v:=261939) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17765239467=787758255 :=
  positive_midpoint (a:=17759600640) (b:=17765239467) (c:=17771397120) (lo:=787519617) (mid:=787758255) (hi:=788019305) (u:=238638) (v:=261050) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839226880=790892560 :=
  positive_midpoint (a:=17771397120) (b:=17839226880) (c:=17899192320) (lo:=788019305) (mid:=790892560) (hi:=793433377) (u:=2873255) (v:=2540817) b1344_2048 b2048_2688 (c1344 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17808261120=789580735 :=
  positive_midpoint (a:=17771397120) (b:=17808261120) (c:=17839226880) (lo:=788019305) (mid:=789580735) (hi:=790892560) (u:=1561430) (v:=1311825) b1344_1728 b1728_2048 (c1344 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17788846080=788758454 :=
  positive_midpoint (a:=17771397120) (b:=17788846080) (c:=17808261120) (lo:=788019305) (mid:=788758454) (hi:=789580735) (u:=739149) (v:=822281) b1344_1536 b1536_1728 (c1344 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17782930876=788507982 :=
  positive_midpoint (a:=17771397120) (b:=17782930876) (c:=17788846080) (lo:=788019305) (mid:=788507982) (hi:=788758454) (u:=488677) (v:=250472) b1344_1472 b1472_1536 (c1344 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17777172480=788263824 :=
  positive_midpoint (a:=17771397120) (b:=17777172480) (c:=17782930876) (lo:=788019305) (mid:=788263824) (hi:=788507982) (u:=244519) (v:=244158) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17801502720=789294301 :=
  positive_midpoint (a:=17788846080) (b:=17801502720) (c:=17808261120) (lo:=788758454) (mid:=789294301) (hi:=789580735) (u:=535847) (v:=286434) b1536_1664 b1664_1728 (c1536 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17795235840=789029191 :=
  positive_midpoint (a:=17788846080) (b:=17795235840) (c:=17801502720) (lo:=788758454) (mid:=789029191) (hi:=789294301) (u:=270737) (v:=265110) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17827186817=790382887 :=
  positive_midpoint (a:=17808261120) (b:=17827186817) (c:=17839226880) (lo:=789580735) (mid:=790382887) (hi:=790892560) (u:=802152) (v:=509673) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17821163520=790127517 :=
  positive_midpoint (a:=17808261120) (b:=17821163520) (c:=17827186817) (lo:=789580735) (mid:=790127517) (hi:=790382887) (u:=546782) (v:=255370) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17814528000=789846580 :=
  positive_midpoint (a:=17808261120) (b:=17814528000) (c:=17821163520) (lo:=789580735) (mid:=789846580) (hi:=790127517) (u:=265845) (v:=280937) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17832960000=790627005 :=
  positive_midpoint (a:=17827186817) (b:=17832960000) (c:=17839226880) (lo:=790382887) (mid:=790627005) (hi:=790892560) (u:=244118) (v:=265555) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17868661763=792140320 :=
  positive_midpoint (a:=17839226880) (b:=17868661763) (c:=17899192320) (lo:=790892560) (mid:=792140320) (hi:=793433377) (u:=1247760) (v:=1293057) b2048_2368 b2368_2688 (c2048 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17856430080=791622415 :=
  positive_midpoint (a:=17839226880) (b:=17856430080) (c:=17868661763) (lo:=790892560) (mid:=791622415) (hi:=792140320) (u:=729855) (v:=517905) b2048_2240 b2240_2368 (c2048 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17850900480=791387742 :=
  positive_midpoint (a:=17839226880) (b:=17850900480) (c:=17856430080) (lo:=790892560) (mid:=791387742) (hi:=791622415) (u:=495182) (v:=234673) b2048_2176 b2176_2240 (c2048 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17845125120=791142979 :=
  positive_midpoint (a:=17839226880) (b:=17845125120) (c:=17850900480) (lo:=790892560) (mid:=791142979) (hi:=791387742) (u:=250419) (v:=244763) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17862574080=791882248 :=
  positive_midpoint (a:=17856430080) (b:=17862574080) (c:=17868661763) (lo:=791622415) (mid:=791882248) (hi:=792140320) (u:=259833) (v:=258072) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17886658560=792903083 :=
  positive_midpoint (a:=17868661763) (b:=17886658560) (c:=17899192320) (lo:=792140320) (mid:=792903083) (hi:=793433377) (u:=762763) (v:=530294) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17880760320=792652411 :=
  positive_midpoint (a:=17868661763) (b:=17880760320) (c:=17886658560) (lo:=792140320) (mid:=792652411) (hi:=792903083) (u:=512091) (v:=250672) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17874370560=792381901 :=
  positive_midpoint (a:=17868661763) (b:=17874370560) (c:=17880760320) (lo:=792140320) (mid:=792381901) (hi:=792652411) (u:=241581) (v:=270510) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17892925440=793168023 :=
  positive_midpoint (a:=17886658560) (b:=17892925440) (c:=17899192320) (lo:=792903083) (mid:=793168023) (hi:=793433377) (u:=264940) (v:=265354) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18027795255=798880014 :=
  positive_midpoint (a:=17899192320) (b:=18027795255) (c:=18147041280) (lo:=793433377) (mid:=798880014) (hi:=803927634) (u:=5446637) (v:=5047620) b2688_4032 b4032_5273 (c2688 h0 h1) (c5273 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17965997554=796263256 :=
  positive_midpoint (a:=17899192320) (b:=17965997554) (c:=18027795255) (lo:=793433377) (mid:=796263256) (hi:=798880014) (u:=2829879) (v:=2616758) b2688_3392 b3392_4032 (c2688 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17936029358=794994430 :=
  positive_midpoint (a:=17899192320) (b:=17936029358) (c:=17965997554) (lo:=793433377) (mid:=794994430) (hi:=796263256) (u:=1561053) (v:=1268826) b2688_3072 b3072_3392 (c2688 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17917501440=794209648 :=
  positive_midpoint (a:=17899192320) (b:=17917501440) (c:=17936029358) (lo:=793433377) (mid:=794209648) (hi:=794994430) (u:=776271) (v:=784782) b2688_2880 b2880_3072 (c2688 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17911357440=793948891 :=
  positive_midpoint (a:=17899192320) (b:=17911357440) (c:=17917501440) (lo:=793433377) (mid:=793948891) (hi:=794209648) (u:=515514) (v:=260757) b2688_2816 b2816_2880 (c2688 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17905199133=793688223 :=
  positive_midpoint (a:=17899192320) (b:=17905199133) (c:=17911357440) (lo:=793433377) (mid:=793688223) (hi:=793948891) (u:=254846) (v:=260668) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17929789440=794730312 :=
  positive_midpoint (a:=17917501440) (b:=17929789440) (c:=17936029358) (lo:=794209648) (mid:=794730312) (hi:=794994430) (u:=520664) (v:=264118) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17923891200=794480394 :=
  positive_midpoint (a:=17917501440) (b:=17923891200) (c:=17929789440) (lo:=794209648) (mid:=794480394) (hi:=794730312) (u:=270746) (v:=249918) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17954707455=795785050 :=
  positive_midpoint (a:=17936029358) (b:=17954707455) (c:=17965997554) (lo:=794994430) (mid:=795785050) (hi:=796263256) (u:=790620) (v:=478206) b3072_3264 b3264_3392 (c3072 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17948590080=795526153 :=
  positive_midpoint (a:=17936029358) (b:=17948590080) (c:=17954707455) (lo:=794994430) (mid:=795526153) (hi:=795785050) (u:=531723) (v:=258897) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17942323200=795260698 :=
  positive_midpoint (a:=17936029358) (b:=17942323200) (c:=17948590080) (lo:=794994430) (mid:=795260698) (hi:=795526153) (u:=266268) (v:=265455) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17960382988=796025574 :=
  positive_midpoint (a:=17954707455) (b:=17960382988) (c:=17965997554) (lo:=795785050) (mid:=796025574) (hi:=796263256) (u:=240524) (v:=237682) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17996881920=797571035 :=
  positive_midpoint (a:=17965997554) (b:=17996881920) (c:=18027795255) (lo:=796263256) (mid:=797571035) (hi:=798880014) (u:=1307779) (v:=1308979) b3392_3712 b3712_4032 (c3392 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17984225280=797035108 :=
  positive_midpoint (a:=17965997554) (b:=17984225280) (c:=17996881920) (lo:=796263256) (mid:=797035108) (hi:=797571035) (u:=771852) (v:=535927) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17977958400=796770064 :=
  positive_midpoint (a:=17965997554) (b:=17977958400) (c:=17984225280) (lo:=796263256) (mid:=796770064) (hi:=797035108) (u:=506808) (v:=265044) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17972183040=796525461 :=
  positive_midpoint (a:=17965997554) (b:=17972183040) (c:=17977958400) (lo:=796263256) (mid:=796525461) (hi:=796770064) (u:=262205) (v:=244603) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17990737920=797311132 :=
  positive_midpoint (a:=17984225280) (b:=17990737920) (c:=17996881920) (lo:=797035108) (mid:=797311132) (hi:=797571035) (u:=276024) (v:=259903) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18016051200=798383131 :=
  positive_midpoint (a:=17996881920) (b:=18016051200) (c:=18027795255) (lo:=797571035) (mid:=798383131) (hi:=798880014) (u:=812096) (v:=496883) b3712_3904 b3904_4032 (c3712 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18009784320=798117863 :=
  positive_midpoint (a:=17996881920) (b:=18009784320) (c:=18016051200) (lo:=797571035) (mid:=798117863) (hi:=798383131) (u:=546828) (v:=265268) b3712_3840 b3840_3904 (c3712 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18003640320=797857410 :=
  positive_midpoint (a:=17996881920) (b:=18003640320) (c:=18009784320) (lo:=797571035) (mid:=797857410) (hi:=798117863) (u:=286375) (v:=260453) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18022195200=798642952 :=
  positive_midpoint (a:=18016051200) (b:=18022195200) (c:=18027795255) (lo:=798383131) (mid:=798642952) (hi:=798880014) (u:=259821) (v:=237062) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18089041920=801473963 :=
  positive_midpoint (a:=18027795255) (b:=18089041920) (c:=18147041280) (lo:=798880014) (mid:=801473963) (hi:=803927634) (u:=2593949) (v:=2453671) b4032_4672 b4672_5273 (c4032 h0 h1) (c5273 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18058813440=800193821 :=
  positive_midpoint (a:=18027795255) (b:=18058813440) (c:=18089041920) (lo:=798880014) (mid:=800193821) (hi:=801473963) (u:=1313807) (v:=1280142) b4032_4352 b4352_4672 (c4032 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18046525440=799673768 :=
  positive_midpoint (a:=18027795255) (b:=18046525440) (c:=18058813440) (lo:=798880014) (mid:=799673768) (hi:=800193821) (u:=793754) (v:=520053) b4032_4224 b4224_4352 (c4032 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040504320=799418644 :=
  positive_midpoint (a:=18027795255) (b:=18040504320) (c:=18046525440) (lo:=798880014) (mid:=799418644) (hi:=799673768) (u:=538630) (v:=255124) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18033991680=799142237 :=
  positive_midpoint (a:=18027795255) (b:=18033991680) (c:=18040504320) (lo:=798880014) (mid:=799142237) (hi:=799418644) (u:=262223) (v:=276407) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18052724789=799935984 :=
  positive_midpoint (a:=18046525440) (b:=18052724789) (c:=18058813440) (lo:=799673768) (mid:=799935984) (hi:=800193821) (u:=262216) (v:=257837) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18076999680=800964449 :=
  positive_midpoint (a:=18058813440) (b:=18076999680) (c:=18089041920) (lo:=800193821) (mid:=800964449) (hi:=801473963) (u:=770628) (v:=509514) b4352_4544 b4544_4672 (c4352 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18070609920=800693596 :=
  positive_midpoint (a:=18058813440) (b:=18070609920) (c:=18076999680) (lo:=800193821) (mid:=800693596) (hi:=800964449) (u:=499775) (v:=270853) b4352_4480 b4480_4544 (c4352 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18064711680=800443846 :=
  positive_midpoint (a:=18058813440) (b:=18064711680) (c:=18070609920) (lo:=800193821) (mid:=800443846) (hi:=800693596) (u:=250025) (v:=249750) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18082775040=801208688 :=
  positive_midpoint (a:=18076999680) (b:=18082775040) (c:=18089041920) (lo:=800964449) (mid:=801208688) (hi:=801473963) (u:=244239) (v:=265275) b4544_4608 b4608_4672 (c4544 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18120130560=802789670 :=
  positive_midpoint (a:=18089041920) (b:=18120130560) (c:=18147041280) (lo:=801473963) (mid:=802789670) (hi:=803927634) (u:=1315707) (v:=1137964) b4672_4992 b4992_5273 (c4672 h0 h1) (c5273 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18107842560=802269621 :=
  positive_midpoint (a:=18089041920) (b:=18107842560) (c:=18120130560) (lo:=801473963) (mid:=802269621) (hi:=802789670) (u:=795658) (v:=520049) b4672_4864 b4864_4992 (c4672 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18101452800=801999143 :=
  positive_midpoint (a:=18089041920) (b:=18101452800) (c:=18107842560) (lo:=801473963) (mid:=801999143) (hi:=802269621) (u:=525180) (v:=270478) b4672_4800 b4800_4864 (c4672 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18095185920=801734149 :=
  positive_midpoint (a:=18089041920) (b:=18095185920) (c:=18101452800) (lo:=801473963) (mid:=801734149) (hi:=801999143) (u:=260186) (v:=264994) b4672_4736 b4736_4800 (c4672 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18114109440=802535338 :=
  positive_midpoint (a:=18107842560) (b:=18114109440) (c:=18120130560) (lo:=802269621) (mid:=802535338) (hi:=802789670) (u:=265717) (v:=254332) b4864_4928 b4928_4992 (c4864 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18138439680=803563974 :=
  positive_midpoint (a:=18120130560) (b:=18138439680) (c:=18147041280) (lo:=802789670) (mid:=803563974) (hi:=803927634) (u:=774304) (v:=363660) b4992_5184 b5184_5273 (c4992 h0 h1) (c5273 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18132172800=803298700 :=
  positive_midpoint (a:=18120130560) (b:=18132172800) (c:=18138439680) (lo:=802789670) (mid:=803298700) (hi:=803563974) (u:=509030) (v:=265274) b4992_5120 b5120_5184 (c4992 h0 h1) (c5184 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18126028800=803038752 :=
  positive_midpoint (a:=18120130560) (b:=18126028800) (c:=18132172800) (lo:=802789670) (mid:=803038752) (hi:=803298700) (u:=249082) (v:=259948) b4992_5056 b5056_5120 (c4992 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18144829440=803834271 :=
  positive_midpoint (a:=18138439680) (b:=18144829440) (c:=18147041280) (lo:=803563974) (mid:=803834271) (hi:=803927634) (u:=270297) (v:=93363) b5184_5248 b5248_5273 (c5184 h0 h1) (c5273 h0 h1) (by decide) (by decide)
end ConfirmedCensus17643724800To18147041280
