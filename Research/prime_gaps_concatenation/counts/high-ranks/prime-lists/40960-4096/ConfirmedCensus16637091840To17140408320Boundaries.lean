module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Bounds0
import ConfirmedCensus16637091840To17140408320Bounds1
import ConfirmedCensus16637091840To17140408320Bounds10
import ConfirmedCensus16637091840To17140408320Bounds11
import ConfirmedCensus16637091840To17140408320Bounds12
import ConfirmedCensus16637091840To17140408320Bounds13
import ConfirmedCensus16637091840To17140408320Bounds14
import ConfirmedCensus16637091840To17140408320Bounds15
import ConfirmedCensus16637091840To17140408320Bounds16
import ConfirmedCensus16637091840To17140408320Bounds17
import ConfirmedCensus16637091840To17140408320Bounds18
import ConfirmedCensus16637091840To17140408320Bounds19
import ConfirmedCensus16637091840To17140408320Bounds2
import ConfirmedCensus16637091840To17140408320Bounds20
import ConfirmedCensus16637091840To17140408320Bounds21
import ConfirmedCensus16637091840To17140408320Bounds22
import ConfirmedCensus16637091840To17140408320Bounds23
import ConfirmedCensus16637091840To17140408320Bounds24
import ConfirmedCensus16637091840To17140408320Bounds25
import ConfirmedCensus16637091840To17140408320Bounds26
import ConfirmedCensus16637091840To17140408320Bounds27
import ConfirmedCensus16637091840To17140408320Bounds28
import ConfirmedCensus16637091840To17140408320Bounds29
import ConfirmedCensus16637091840To17140408320Bounds3
import ConfirmedCensus16637091840To17140408320Bounds30
import ConfirmedCensus16637091840To17140408320Bounds31
import ConfirmedCensus16637091840To17140408320Bounds32
import ConfirmedCensus16637091840To17140408320Bounds33
import ConfirmedCensus16637091840To17140408320Bounds34
import ConfirmedCensus16637091840To17140408320Bounds35
import ConfirmedCensus16637091840To17140408320Bounds36
import ConfirmedCensus16637091840To17140408320Bounds37
import ConfirmedCensus16637091840To17140408320Bounds38
import ConfirmedCensus16637091840To17140408320Bounds39
import ConfirmedCensus16637091840To17140408320Bounds4
import ConfirmedCensus16637091840To17140408320Bounds40
import ConfirmedCensus16637091840To17140408320Bounds41
import ConfirmedCensus16637091840To17140408320Bounds42
import ConfirmedCensus16637091840To17140408320Bounds43
import ConfirmedCensus16637091840To17140408320Bounds44
import ConfirmedCensus16637091840To17140408320Bounds45
import ConfirmedCensus16637091840To17140408320Bounds46
import ConfirmedCensus16637091840To17140408320Bounds47
import ConfirmedCensus16637091840To17140408320Bounds48
import ConfirmedCensus16637091840To17140408320Bounds49
import ConfirmedCensus16637091840To17140408320Bounds5
import ConfirmedCensus16637091840To17140408320Bounds50
import ConfirmedCensus16637091840To17140408320Bounds51
import ConfirmedCensus16637091840To17140408320Bounds52
import ConfirmedCensus16637091840To17140408320Bounds53
import ConfirmedCensus16637091840To17140408320Bounds54
import ConfirmedCensus16637091840To17140408320Bounds55
import ConfirmedCensus16637091840To17140408320Bounds56
import ConfirmedCensus16637091840To17140408320Bounds57
import ConfirmedCensus16637091840To17140408320Bounds58
import ConfirmedCensus16637091840To17140408320Bounds59
import ConfirmedCensus16637091840To17140408320Bounds6
import ConfirmedCensus16637091840To17140408320Bounds60
import ConfirmedCensus16637091840To17140408320Bounds61
import ConfirmedCensus16637091840To17140408320Bounds62
import ConfirmedCensus16637091840To17140408320Bounds63
import ConfirmedCensus16637091840To17140408320Bounds64
import ConfirmedCensus16637091840To17140408320Bounds65
import ConfirmedCensus16637091840To17140408320Bounds66
import ConfirmedCensus16637091840To17140408320Bounds67
import ConfirmedCensus16637091840To17140408320Bounds68
import ConfirmedCensus16637091840To17140408320Bounds69
import ConfirmedCensus16637091840To17140408320Bounds7
import ConfirmedCensus16637091840To17140408320Bounds70
import ConfirmedCensus16637091840To17140408320Bounds71
import ConfirmedCensus16637091840To17140408320Bounds72
import ConfirmedCensus16637091840To17140408320Bounds73
import ConfirmedCensus16637091840To17140408320Bounds74
import ConfirmedCensus16637091840To17140408320Bounds75
import ConfirmedCensus16637091840To17140408320Bounds76
import ConfirmedCensus16637091840To17140408320Bounds77
import ConfirmedCensus16637091840To17140408320Bounds78
import ConfirmedCensus16637091840To17140408320Bounds79
import ConfirmedCensus16637091840To17140408320Bounds8
import ConfirmedCensus16637091840To17140408320Bounds80
import ConfirmedCensus16637091840To17140408320Bounds81
import ConfirmedCensus16637091840To17140408320Bounds82
import ConfirmedCensus16637091840To17140408320Bounds83
import ConfirmedCensus16637091840To17140408320Bounds84
import ConfirmedCensus16637091840To17140408320Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem b0_128 : Nat.count Nat.Prime 16637091840+496479 ≤ Nat.count Nat.Prime 16648765440 :=
  join_positive_delta (a:=16637091840) (b:=16642621440) (c:=16648765440) (u:=234898) (v:=261581) (w:=496479) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 16637091840+752645 ≤ Nat.count Nat.Prime 16654786560 :=
  join_positive_delta (a:=16637091840) (b:=16648765440) (c:=16654786560) (u:=496479) (v:=256166) (w:=752645) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 16654786560+491718 ≤ Nat.count Nat.Prime 16666361117 :=
  join_positive_delta (a:=16654786560) (b:=16660193280) (c:=16666361117) (u:=229268) (v:=262450) (w:=491718) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 16654786560+746466 ≤ Nat.count Nat.Prime 16672358400 :=
  join_positive_delta (a:=16654786560) (b:=16666361117) (c:=16672358400) (u:=491718) (v:=254748) (w:=746466) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 16637091840+1499111 ≤ Nat.count Nat.Prime 16672358400 :=
  join_positive_delta (a:=16637091840) (b:=16654786560) (c:=16672358400) (u:=752645) (v:=746466) (w:=1499111) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 16672358400+495841 ≤ Nat.count Nat.Prime 16684032000 :=
  join_positive_delta (a:=16672358400) (b:=16678035528) (c:=16684032000) (u:=241442) (v:=254399) (w:=495841) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 16672358400+756957 ≤ Nat.count Nat.Prime 16690176000 :=
  join_positive_delta (a:=16672358400) (b:=16684032000) (c:=16690176000) (u:=495841) (v:=261116) (w:=756957) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 16690176000+504362 ≤ Nat.count Nat.Prime 16702047170 :=
  join_positive_delta (a:=16690176000) (b:=16695951360) (c:=16702047170) (u:=245829) (v:=258533) (w:=504362) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 16672358400+1261319 ≤ Nat.count Nat.Prime 16702047170 :=
  join_positive_delta (a:=16672358400) (b:=16690176000) (c:=16702047170) (u:=756957) (v:=504362) (w:=1261319) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 16637091840+2760430 ≤ Nat.count Nat.Prime 16702047170 :=
  join_positive_delta (a:=16637091840) (b:=16672358400) (c:=16702047170) (u:=1499111) (v:=1261319) (w:=2760430) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 16702047170+503268 ≤ Nat.count Nat.Prime 16713891840 :=
  join_positive_delta (a:=16702047170) (b:=16707993600) (c:=16713891840) (u:=252522) (v:=250746) (w:=503268) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 16702047170+759100 ≤ Nat.count Nat.Prime 16719912960 :=
  join_positive_delta (a:=16702047170) (b:=16713891840) (c:=16719912960) (u:=503268) (v:=255832) (w:=759100) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 16719912960+510740 ≤ Nat.count Nat.Prime 16731949155 :=
  join_positive_delta (a:=16719912960) (b:=16726179840) (c:=16731949155) (u:=265853) (v:=244887) (w:=510740) b896_960 b960_1024 (by decide)
theorem b896_1088 : Nat.count Nat.Prime 16719912960+758315 ≤ Nat.count Nat.Prime 16737774312 :=
  join_positive_delta (a:=16719912960) (b:=16731949155) (c:=16737774312) (u:=510740) (v:=247575) (w:=758315) b896_1024 b1024_1088 (by decide)
theorem b704_1088 : Nat.count Nat.Prime 16702047170+1517415 ≤ Nat.count Nat.Prime 16737774312 :=
  join_positive_delta (a:=16702047170) (b:=16719912960) (c:=16737774312) (u:=759100) (v:=758315) (w:=1517415) b704_896 b896_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 16737774312+504284 ≤ Nat.count Nat.Prime 16749649920 :=
  join_positive_delta (a:=16737774312) (b:=16743383040) (c:=16749649920) (u:=238076) (v:=266208) (w:=504284) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 16737774312+750034 ≤ Nat.count Nat.Prime 16755425280 :=
  join_positive_delta (a:=16737774312) (b:=16749649920) (c:=16755425280) (u:=504284) (v:=245750) (w:=750034) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 16755425280+506558 ≤ Nat.count Nat.Prime 16767344640 :=
  join_positive_delta (a:=16755425280) (b:=16761323520) (c:=16767344640) (u:=250749) (v:=255809) (w:=506558) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 16737774312+1256592 ≤ Nat.count Nat.Prime 16767344640 :=
  join_positive_delta (a:=16737774312) (b:=16755425280) (c:=16767344640) (u:=750034) (v:=506558) (w:=1256592) b1088_1280 b1280_1408 (by decide)
theorem b704_1408 : Nat.count Nat.Prime 16702047170+2774007 ≤ Nat.count Nat.Prime 16767344640 :=
  join_positive_delta (a:=16702047170) (b:=16737774312) (c:=16767344640) (u:=1517415) (v:=1256592) (w:=2774007) b704_1088 b1088_1408 (by decide)
theorem b0_1408 : Nat.count Nat.Prime 16637091840+5534437 ≤ Nat.count Nat.Prime 16767344640 :=
  join_positive_delta (a:=16637091840) (b:=16702047170) (c:=16767344640) (u:=2760430) (v:=2774007) (w:=5534437) b0_704 b704_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 16767344640+501122 ≤ Nat.count Nat.Prime 16779141120 :=
  join_positive_delta (a:=16767344640) (b:=16773365760) (c:=16779141120) (u:=255664) (v:=245458) (w:=501122) b1408_1472 b1472_1536 (by decide)
theorem b1408_1600 : Nat.count Nat.Prime 16767344640+757395 ≤ Nat.count Nat.Prime 16785162240 :=
  join_positive_delta (a:=16767344640) (b:=16779141120) (c:=16785162240) (u:=501122) (v:=256273) (w:=757395) b1408_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 16785162240+521641 ≤ Nat.count Nat.Prime 16797450240 :=
  join_positive_delta (a:=16785162240) (b:=16791306240) (c:=16797450240) (u:=260870) (v:=260771) (w:=521641) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 16785162240+756582 ≤ Nat.count Nat.Prime 16802979840 :=
  join_positive_delta (a:=16785162240) (b:=16797450240) (c:=16802979840) (u:=521641) (v:=234941) (w:=756582) b1600_1728 b1728_1792 (by decide)
theorem b1408_1792 : Nat.count Nat.Prime 16767344640+1513977 ≤ Nat.count Nat.Prime 16802979840 :=
  join_positive_delta (a:=16767344640) (b:=16785162240) (c:=16802979840) (u:=757395) (v:=756582) (w:=1513977) b1408_1600 b1600_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 16802979840+485593 ≤ Nat.count Nat.Prime 16814407680 :=
  join_positive_delta (a:=16802979840) (b:=16808509440) (c:=16814407680) (u:=235137) (v:=250456) (w:=485593) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 16802979840+734178 ≤ Nat.count Nat.Prime 16820263709 :=
  join_positive_delta (a:=16802979840) (b:=16814407680) (c:=16820263709) (u:=485593) (v:=248585) (w:=734178) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 16820263709+487042 ≤ Nat.count Nat.Prime 16831733760 :=
  join_positive_delta (a:=16820263709) (b:=16826150531) (c:=16831733760) (u:=249678) (v:=237364) (w:=487042) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 16802979840+1221220 ≤ Nat.count Nat.Prime 16831733760 :=
  join_positive_delta (a:=16802979840) (b:=16820263709) (c:=16831733760) (u:=734178) (v:=487042) (w:=1221220) b1792_1984 b1984_2112 (by decide)
theorem b1408_2112 : Nat.count Nat.Prime 16767344640+2735197 ≤ Nat.count Nat.Prime 16831733760 :=
  join_positive_delta (a:=16767344640) (b:=16802979840) (c:=16831733760) (u:=1513977) (v:=1221220) (w:=2735197) b1408_1792 b1792_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 16831733760+542568 ≤ Nat.count Nat.Prime 16844513280 :=
  join_positive_delta (a:=16831733760) (b:=16837879842) (c:=16844513280) (u:=260634) (v:=281934) (w:=542568) b2112_2176 b2176_2240 (by decide)
theorem b2112_2304 : Nat.count Nat.Prime 16831733760+774050 ≤ Nat.count Nat.Prime 16849966216 :=
  join_positive_delta (a:=16831733760) (b:=16844513280) (c:=16849966216) (u:=542568) (v:=231482) (w:=774050) b2112_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 16849966216+488994 ≤ Nat.count Nat.Prime 16861470720 :=
  join_positive_delta (a:=16849966216) (b:=16855941120) (c:=16861470720) (u:=253853) (v:=235141) (w:=488994) b2304_2368 b2368_2432 (by decide)
theorem b2112_2432 : Nat.count Nat.Prime 16831733760+1263044 ≤ Nat.count Nat.Prime 16861470720 :=
  join_positive_delta (a:=16831733760) (b:=16849966216) (c:=16861470720) (u:=774050) (v:=488994) (w:=1263044) b2112_2304 b2304_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 16861470720+506328 ≤ Nat.count Nat.Prime 16873390080 :=
  join_positive_delta (a:=16861470720) (b:=16867360141) (c:=16873390080) (u:=249896) (v:=256432) (w:=506328) b2432_2496 b2496_2560 (by decide)
theorem b2432_2624 : Nat.count Nat.Prime 16861470720+743446 ≤ Nat.count Nat.Prime 16878976054 :=
  join_positive_delta (a:=16861470720) (b:=16873390080) (c:=16878976054) (u:=506328) (v:=237118) (w:=743446) b2432_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 16878976054+493220 ≤ Nat.count Nat.Prime 16890593280 :=
  join_positive_delta (a:=16878976054) (b:=16884695040) (c:=16890593280) (u:=243110) (v:=250110) (w:=493220) b2624_2688 b2688_2752 (by decide)
theorem b2432_2752 : Nat.count Nat.Prime 16861470720+1236666 ≤ Nat.count Nat.Prime 16890593280 :=
  join_positive_delta (a:=16861470720) (b:=16878976054) (c:=16890593280) (u:=743446) (v:=493220) (w:=1236666) b2432_2624 b2624_2752 (by decide)
theorem b2112_2752 : Nat.count Nat.Prime 16831733760+2499710 ≤ Nat.count Nat.Prime 16890593280 :=
  join_positive_delta (a:=16831733760) (b:=16861470720) (c:=16890593280) (u:=1263044) (v:=1236666) (w:=2499710) b2112_2432 b2432_2752 (by decide)
theorem b1408_2752 : Nat.count Nat.Prime 16767344640+5234907 ≤ Nat.count Nat.Prime 16890593280 :=
  join_positive_delta (a:=16767344640) (b:=16831733760) (c:=16890593280) (u:=2735197) (v:=2499710) (w:=5234907) b1408_2112 b2112_2752 (by decide)
theorem b0_2752 : Nat.count Nat.Prime 16637091840+10769344 ≤ Nat.count Nat.Prime 16890593280 :=
  join_positive_delta (a:=16637091840) (b:=16767344640) (c:=16890593280) (u:=5534437) (v:=5234907) (w:=10769344) b0_1408 b1408_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 16890593280+527025 ≤ Nat.count Nat.Prime 16902998762 :=
  join_positive_delta (a:=16890593280) (b:=16896860160) (c:=16902998762) (u:=266108) (v:=260917) (w:=527025) b2752_2816 b2816_2880 (by decide)
theorem b2752_2944 : Nat.count Nat.Prime 16890593280+779466 ≤ Nat.count Nat.Prime 16908943648 :=
  join_positive_delta (a:=16890593280) (b:=16902998762) (c:=16908943648) (u:=527025) (v:=252441) (w:=779466) b2752_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 16908943648+519929 ≤ Nat.count Nat.Prime 16921190400 :=
  join_positive_delta (a:=16908943648) (b:=16915292160) (c:=16921190400) (u:=269721) (v:=250208) (w:=519929) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 16908943648+781420 ≤ Nat.count Nat.Prime 16927334400 :=
  join_positive_delta (a:=16908943648) (b:=16921190400) (c:=16927334400) (u:=519929) (v:=261491) (w:=781420) b2944_3072 b3072_3136 (by decide)
theorem b2752_3136 : Nat.count Nat.Prime 16890593280+1560886 ≤ Nat.count Nat.Prime 16927334400 :=
  join_positive_delta (a:=16890593280) (b:=16908943648) (c:=16927334400) (u:=779466) (v:=781420) (w:=1560886) b2752_2944 b2944_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 16927334400+521270 ≤ Nat.count Nat.Prime 16939622400 :=
  join_positive_delta (a:=16927334400) (b:=16933232640) (c:=16939622400) (u:=249738) (v:=271532) (w:=521270) b3136_3200 b3200_3264 (by decide)
theorem b3136_3328 : Nat.count Nat.Prime 16927334400+766600 ≤ Nat.count Nat.Prime 16945397760 :=
  join_positive_delta (a:=16927334400) (b:=16939622400) (c:=16945397760) (u:=521270) (v:=245330) (w:=766600) b3136_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 16945397760+511372 ≤ Nat.count Nat.Prime 16957440000 :=
  join_positive_delta (a:=16945397760) (b:=16951541760) (c:=16957440000) (u:=260919) (v:=250453) (w:=511372) b3328_3392 b3392_3456 (by decide)
theorem b3136_3456 : Nat.count Nat.Prime 16927334400+1277972 ≤ Nat.count Nat.Prime 16957440000 :=
  join_positive_delta (a:=16927334400) (b:=16945397760) (c:=16957440000) (u:=766600) (v:=511372) (w:=1277972) b3136_3328 b3328_3456 (by decide)
theorem b2752_3456 : Nat.count Nat.Prime 16890593280+2838858 ≤ Nat.count Nat.Prime 16957440000 :=
  join_positive_delta (a:=16890593280) (b:=16927334400) (c:=16957440000) (u:=1560886) (v:=1277972) (w:=2838858) b2752_3136 b3136_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 16957440000+521475 ≤ Nat.count Nat.Prime 16969728000 :=
  join_positive_delta (a:=16957440000) (b:=16963706880) (c:=16969728000) (u:=266039) (v:=255436) (w:=521475) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 16957440000+771792 ≤ Nat.count Nat.Prime 16975626240 :=
  join_positive_delta (a:=16957440000) (b:=16969728000) (c:=16975626240) (u:=521475) (v:=250317) (w:=771792) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 16975626240+521614 ≤ Nat.count Nat.Prime 16987914240 :=
  join_positive_delta (a:=16975626240) (b:=16981647934) (c:=16987914240) (u:=255354) (v:=266260) (w:=521614) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 16957440000+1293406 ≤ Nat.count Nat.Prime 16987914240 :=
  join_positive_delta (a:=16957440000) (b:=16975626240) (c:=16987914240) (u:=771792) (v:=521614) (w:=1293406) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 16987914240+511120 ≤ Nat.count Nat.Prime 16999956480 :=
  join_positive_delta (a:=16987914240) (b:=16993935360) (c:=16999956480) (u:=255550) (v:=255570) (w:=511120) b3776_3840 b3840_3904 (by decide)
theorem b3776_3968 : Nat.count Nat.Prime 16987914240+756374 ≤ Nat.count Nat.Prime 17005732633 :=
  join_positive_delta (a:=16987914240) (b:=16999956480) (c:=17005732633) (u:=511120) (v:=245254) (w:=756374) b3776_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 17005732633+495309 ≤ Nat.count Nat.Prime 17017405440 :=
  join_positive_delta (a:=17005732633) (b:=17011630080) (c:=17017405440) (u:=250260) (v:=245049) (w:=495309) b3968_4032 b4032_4096 (by decide)
theorem b3776_4096 : Nat.count Nat.Prime 16987914240+1251683 ≤ Nat.count Nat.Prime 17017405440 :=
  join_positive_delta (a:=16987914240) (b:=17005732633) (c:=17017405440) (u:=756374) (v:=495309) (w:=1251683) b3776_3968 b3968_4096 (by decide)
theorem b3456_4096 : Nat.count Nat.Prime 16957440000+2545089 ≤ Nat.count Nat.Prime 17017405440 :=
  join_positive_delta (a:=16957440000) (b:=16987914240) (c:=17017405440) (u:=1293406) (v:=1251683) (w:=2545089) b3456_3776 b3776_4096 (by decide)
theorem b2752_4096 : Nat.count Nat.Prime 16890593280+5383947 ≤ Nat.count Nat.Prime 17017405440 :=
  join_positive_delta (a:=16890593280) (b:=16957440000) (c:=17017405440) (u:=2838858) (v:=2545089) (w:=5383947) b2752_3456 b3456_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 17017405440+485282 ≤ Nat.count Nat.Prime 17028833280 :=
  join_positive_delta (a:=17017405440) (b:=17022935040) (c:=17028833280) (u:=235019) (v:=250263) (w:=485282) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 17017405440+725039 ≤ Nat.count Nat.Prime 17034485760 :=
  join_positive_delta (a:=17017405440) (b:=17028833280) (c:=17034485760) (u:=485282) (v:=239757) (w:=725039) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 17034485760+500593 ≤ Nat.count Nat.Prime 17046282240 :=
  join_positive_delta (a:=17034485760) (b:=17040261120) (c:=17046282240) (u:=245265) (v:=255328) (w:=500593) b4288_4352 b4352_4416 (by decide)
theorem b4288_4480 : Nat.count Nat.Prime 17034485760+735548 ≤ Nat.count Nat.Prime 17051811840 :=
  join_positive_delta (a:=17034485760) (b:=17046282240) (c:=17051811840) (u:=500593) (v:=234955) (w:=735548) b4288_4416 b4416_4480 (by decide)
theorem b4096_4480 : Nat.count Nat.Prime 17017405440+1460587 ≤ Nat.count Nat.Prime 17051811840 :=
  join_positive_delta (a:=17017405440) (b:=17034485760) (c:=17051811840) (u:=725039) (v:=735548) (w:=1460587) b4096_4288 b4288_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 17051811840+511653 ≤ Nat.count Nat.Prime 17063854080 :=
  join_positive_delta (a:=17051811840) (b:=17057947554) (c:=17063854080) (u:=260866) (v:=250787) (w:=511653) b4480_4544 b4544_4608 (by decide)
theorem b4480_4672 : Nat.count Nat.Prime 17051811840+751594 ≤ Nat.count Nat.Prime 17069506560 :=
  join_positive_delta (a:=17051811840) (b:=17063854080) (c:=17069506560) (u:=511653) (v:=239941) (w:=751594) b4480_4608 b4608_4672 (by decide)
theorem b4672_4800 : Nat.count Nat.Prime 17069506560+500034 ≤ Nat.count Nat.Prime 17081303040 :=
  join_positive_delta (a:=17069506560) (b:=17075404800) (c:=17081303040) (u:=250280) (v:=249754) (w:=500034) b4672_4736 b4736_4800 (by decide)
theorem b4480_4800 : Nat.count Nat.Prime 17051811840+1251628 ≤ Nat.count Nat.Prime 17081303040 :=
  join_positive_delta (a:=17051811840) (b:=17069506560) (c:=17081303040) (u:=751594) (v:=500034) (w:=1251628) b4480_4672 b4672_4800 (by decide)
theorem b4096_4800 : Nat.count Nat.Prime 17017405440+2712215 ≤ Nat.count Nat.Prime 17081303040 :=
  join_positive_delta (a:=17017405440) (b:=17051811840) (c:=17081303040) (u:=1460587) (v:=1251628) (w:=2712215) b4096_4480 b4480_4800 (by decide)
theorem b4800_4928 : Nat.count Nat.Prime 17081303040+510863 ≤ Nat.count Nat.Prime 17093345048 :=
  join_positive_delta (a:=17081303040) (b:=17087569920) (c:=17093345048) (u:=265498) (v:=245365) (w:=510863) b4800_4864 b4864_4928 (by decide)
theorem b4800_4992 : Nat.count Nat.Prime 17081303040+756112 ≤ Nat.count Nat.Prime 17099120640 :=
  join_positive_delta (a:=17081303040) (b:=17093345048) (c:=17099120640) (u:=510863) (v:=245249) (w:=756112) b4800_4928 b4928_4992 (by decide)
theorem b4992_5120 : Nat.count Nat.Prime 17099120640+507153 ≤ Nat.count Nat.Prime 17111069665 :=
  join_positive_delta (a:=17099120640) (b:=17105018880) (c:=17111069665) (u:=250477) (v:=256676) (w:=507153) b4992_5056 b5056_5120 (by decide)
theorem b4800_5120 : Nat.count Nat.Prime 17081303040+1263265 ≤ Nat.count Nat.Prime 17111069665 :=
  join_positive_delta (a:=17081303040) (b:=17099120640) (c:=17111069665) (u:=756112) (v:=507153) (w:=1263265) b4800_4992 b4992_5120 (by decide)
theorem b5120_5248 : Nat.count Nat.Prime 17111069665+524635 ≤ Nat.count Nat.Prime 17123450880 :=
  join_positive_delta (a:=17111069665) (b:=17117306880) (c:=17123450880) (u:=264354) (v:=260281) (w:=524635) b5120_5184 b5184_5248 (by decide)
theorem b5120_5312 : Nat.count Nat.Prime 17111069665+785283 ≤ Nat.count Nat.Prime 17129594880 :=
  join_positive_delta (a:=17111069665) (b:=17123450880) (c:=17129594880) (u:=524635) (v:=260648) (w:=785283) b5120_5248 b5248_5312 (by decide)
theorem b5312_5430 : Nat.count Nat.Prime 17129594880+458894 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=17129594880) (b:=17135493120) (c:=17140408320) (u:=250263) (v:=208631) (w:=458894) b5312_5376 b5376_5430 (by decide)
theorem b5120_5430 : Nat.count Nat.Prime 17111069665+1244177 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=17111069665) (b:=17129594880) (c:=17140408320) (u:=785283) (v:=458894) (w:=1244177) b5120_5312 b5312_5430 (by decide)
theorem b4800_5430 : Nat.count Nat.Prime 17081303040+2507442 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=17081303040) (b:=17111069665) (c:=17140408320) (u:=1263265) (v:=1244177) (w:=2507442) b4800_5120 b5120_5430 (by decide)
theorem b4096_5430 : Nat.count Nat.Prime 17017405440+5219657 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=17017405440) (b:=17081303040) (c:=17140408320) (u:=2712215) (v:=2507442) (w:=5219657) b4096_4800 b4800_5430 (by decide)
theorem b2752_5430 : Nat.count Nat.Prime 16890593280+10603604 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=16890593280) (b:=17017405440) (c:=17140408320) (u:=5383947) (v:=5219657) (w:=10603604) b2752_4096 b4096_5430 (by decide)
theorem b0_5430 : Nat.count Nat.Prime 16637091840+21372948 ≤ Nat.count Nat.Prime 17140408320 :=
  join_positive_delta (a:=16637091840) (b:=16890593280) (c:=17140408320) (u:=10769344) (v:=10603604) (w:=21372948) b0_2752 b2752_5430 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637091840=739891358 := h0
theorem c5430 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17140408320=761264306 := h1
theorem c2752 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16890593280=750660702 :=
  positive_midpoint (a:=16637091840) (b:=16890593280) (c:=17140408320) (lo:=739891358) (mid:=750660702) (hi:=761264306) (u:=10769344) (v:=10603604) b0_2752 b2752_5430 (c0 h0 h1) (c5430 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16767344640=745425795 :=
  positive_midpoint (a:=16637091840) (b:=16767344640) (c:=16890593280) (lo:=739891358) (mid:=745425795) (hi:=750660702) (u:=5534437) (v:=5234907) b0_1408 b1408_2752 (c0 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16702047170=742651788 :=
  positive_midpoint (a:=16637091840) (b:=16702047170) (c:=16767344640) (lo:=739891358) (mid:=742651788) (hi:=745425795) (u:=2760430) (v:=2774007) b0_704 b704_1408 (c0 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672358400=741390469 :=
  positive_midpoint (a:=16637091840) (b:=16672358400) (c:=16702047170) (lo:=739891358) (mid:=741390469) (hi:=742651788) (u:=1499111) (v:=1261319) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654786560=740644003 :=
  positive_midpoint (a:=16637091840) (b:=16654786560) (c:=16672358400) (lo:=739891358) (mid:=740644003) (hi:=741390469) (u:=752645) (v:=746466) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648765440=740387837 :=
  positive_midpoint (a:=16637091840) (b:=16648765440) (c:=16654786560) (lo:=739891358) (mid:=740387837) (hi:=740644003) (u:=496479) (v:=256166) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642621440=740126256 :=
  positive_midpoint (a:=16637091840) (b:=16642621440) (c:=16648765440) (lo:=739891358) (mid:=740126256) (hi:=740387837) (u:=234898) (v:=261581) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16666361117=741135721 :=
  positive_midpoint (a:=16654786560) (b:=16666361117) (c:=16672358400) (lo:=740644003) (mid:=741135721) (hi:=741390469) (u:=491718) (v:=254748) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660193280=740873271 :=
  positive_midpoint (a:=16654786560) (b:=16660193280) (c:=16666361117) (lo:=740644003) (mid:=740873271) (hi:=741135721) (u:=229268) (v:=262450) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16690176000=742147426 :=
  positive_midpoint (a:=16672358400) (b:=16690176000) (c:=16702047170) (lo:=741390469) (mid:=742147426) (hi:=742651788) (u:=756957) (v:=504362) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16684032000=741886310 :=
  positive_midpoint (a:=16672358400) (b:=16684032000) (c:=16690176000) (lo:=741390469) (mid:=741886310) (hi:=742147426) (u:=495841) (v:=261116) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678035528=741631911 :=
  positive_midpoint (a:=16672358400) (b:=16678035528) (c:=16684032000) (lo:=741390469) (mid:=741631911) (hi:=741886310) (u:=241442) (v:=254399) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16695951360=742393255 :=
  positive_midpoint (a:=16690176000) (b:=16695951360) (c:=16702047170) (lo:=742147426) (mid:=742393255) (hi:=742651788) (u:=245829) (v:=258533) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16737774312=744169203 :=
  positive_midpoint (a:=16702047170) (b:=16737774312) (c:=16767344640) (lo:=742651788) (mid:=744169203) (hi:=745425795) (u:=1517415) (v:=1256592) b704_1088 b1088_1408 (c704 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16719912960=743410888 :=
  positive_midpoint (a:=16702047170) (b:=16719912960) (c:=16737774312) (lo:=742651788) (mid:=743410888) (hi:=744169203) (u:=759100) (v:=758315) b704_896 b896_1088 (c704 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16713891840=743155056 :=
  positive_midpoint (a:=16702047170) (b:=16713891840) (c:=16719912960) (lo:=742651788) (mid:=743155056) (hi:=743410888) (u:=503268) (v:=255832) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16707993600=742904310 :=
  positive_midpoint (a:=16702047170) (b:=16707993600) (c:=16713891840) (lo:=742651788) (mid:=742904310) (hi:=743155056) (u:=252522) (v:=250746) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16731949155=743921628 :=
  positive_midpoint (a:=16719912960) (b:=16731949155) (c:=16737774312) (lo:=743410888) (mid:=743921628) (hi:=744169203) (u:=510740) (v:=247575) b896_1024 b1024_1088 (c896 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16726179840=743676741 :=
  positive_midpoint (a:=16719912960) (b:=16726179840) (c:=16731949155) (lo:=743410888) (mid:=743676741) (hi:=743921628) (u:=265853) (v:=244887) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16755425280=744919237 :=
  positive_midpoint (a:=16737774312) (b:=16755425280) (c:=16767344640) (lo:=744169203) (mid:=744919237) (hi:=745425795) (u:=750034) (v:=506558) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16749649920=744673487 :=
  positive_midpoint (a:=16737774312) (b:=16749649920) (c:=16755425280) (lo:=744169203) (mid:=744673487) (hi:=744919237) (u:=504284) (v:=245750) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16743383040=744407279 :=
  positive_midpoint (a:=16737774312) (b:=16743383040) (c:=16749649920) (lo:=744169203) (mid:=744407279) (hi:=744673487) (u:=238076) (v:=266208) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16761323520=745169986 :=
  positive_midpoint (a:=16755425280) (b:=16761323520) (c:=16767344640) (lo:=744919237) (mid:=745169986) (hi:=745425795) (u:=250749) (v:=255809) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831733760=748160992 :=
  positive_midpoint (a:=16767344640) (b:=16831733760) (c:=16890593280) (lo:=745425795) (mid:=748160992) (hi:=750660702) (u:=2735197) (v:=2499710) b1408_2112 b2112_2752 (c1408 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16802979840=746939772 :=
  positive_midpoint (a:=16767344640) (b:=16802979840) (c:=16831733760) (lo:=745425795) (mid:=746939772) (hi:=748160992) (u:=1513977) (v:=1221220) b1408_1792 b1792_2112 (c1408 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16785162240=746183190 :=
  positive_midpoint (a:=16767344640) (b:=16785162240) (c:=16802979840) (lo:=745425795) (mid:=746183190) (hi:=746939772) (u:=757395) (v:=756582) b1408_1600 b1600_1792 (c1408 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16779141120=745926917 :=
  positive_midpoint (a:=16767344640) (b:=16779141120) (c:=16785162240) (lo:=745425795) (mid:=745926917) (hi:=746183190) (u:=501122) (v:=256273) b1408_1536 b1536_1600 (c1408 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16773365760=745681459 :=
  positive_midpoint (a:=16767344640) (b:=16773365760) (c:=16779141120) (lo:=745425795) (mid:=745681459) (hi:=745926917) (u:=255664) (v:=245458) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16797450240=746704831 :=
  positive_midpoint (a:=16785162240) (b:=16797450240) (c:=16802979840) (lo:=746183190) (mid:=746704831) (hi:=746939772) (u:=521641) (v:=234941) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16791306240=746444060 :=
  positive_midpoint (a:=16785162240) (b:=16791306240) (c:=16797450240) (lo:=746183190) (mid:=746444060) (hi:=746704831) (u:=260870) (v:=260771) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16820263709=747673950 :=
  positive_midpoint (a:=16802979840) (b:=16820263709) (c:=16831733760) (lo:=746939772) (mid:=747673950) (hi:=748160992) (u:=734178) (v:=487042) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16814407680=747425365 :=
  positive_midpoint (a:=16802979840) (b:=16814407680) (c:=16820263709) (lo:=746939772) (mid:=747425365) (hi:=747673950) (u:=485593) (v:=248585) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16808509440=747174909 :=
  positive_midpoint (a:=16802979840) (b:=16808509440) (c:=16814407680) (lo:=746939772) (mid:=747174909) (hi:=747425365) (u:=235137) (v:=250456) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826150531=747923628 :=
  positive_midpoint (a:=16820263709) (b:=16826150531) (c:=16831733760) (lo:=747673950) (mid:=747923628) (hi:=748160992) (u:=249678) (v:=237364) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16861470720=749424036 :=
  positive_midpoint (a:=16831733760) (b:=16861470720) (c:=16890593280) (lo:=748160992) (mid:=749424036) (hi:=750660702) (u:=1263044) (v:=1236666) b2112_2432 b2432_2752 (c2112 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16849966216=748935042 :=
  positive_midpoint (a:=16831733760) (b:=16849966216) (c:=16861470720) (lo:=748160992) (mid:=748935042) (hi:=749424036) (u:=774050) (v:=488994) b2112_2304 b2304_2432 (c2112 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16844513280=748703560 :=
  positive_midpoint (a:=16831733760) (b:=16844513280) (c:=16849966216) (lo:=748160992) (mid:=748703560) (hi:=748935042) (u:=542568) (v:=231482) b2112_2240 b2240_2304 (c2112 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16837879842=748421626 :=
  positive_midpoint (a:=16831733760) (b:=16837879842) (c:=16844513280) (lo:=748160992) (mid:=748421626) (hi:=748703560) (u:=260634) (v:=281934) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16855941120=749188895 :=
  positive_midpoint (a:=16849966216) (b:=16855941120) (c:=16861470720) (lo:=748935042) (mid:=749188895) (hi:=749424036) (u:=253853) (v:=235141) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16878976054=750167482 :=
  positive_midpoint (a:=16861470720) (b:=16878976054) (c:=16890593280) (lo:=749424036) (mid:=750167482) (hi:=750660702) (u:=743446) (v:=493220) b2432_2624 b2624_2752 (c2432 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16873390080=749930364 :=
  positive_midpoint (a:=16861470720) (b:=16873390080) (c:=16878976054) (lo:=749424036) (mid:=749930364) (hi:=750167482) (u:=506328) (v:=237118) b2432_2560 b2560_2624 (c2432 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16867360141=749673932 :=
  positive_midpoint (a:=16861470720) (b:=16867360141) (c:=16873390080) (lo:=749424036) (mid:=749673932) (hi:=749930364) (u:=249896) (v:=256432) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16884695040=750410592 :=
  positive_midpoint (a:=16878976054) (b:=16884695040) (c:=16890593280) (lo:=750167482) (mid:=750410592) (hi:=750660702) (u:=243110) (v:=250110) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17017405440=756044649 :=
  positive_midpoint (a:=16890593280) (b:=17017405440) (c:=17140408320) (lo:=750660702) (mid:=756044649) (hi:=761264306) (u:=5383947) (v:=5219657) b2752_4096 b4096_5430 (c2752 h0 h1) (c5430 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16957440000=753499560 :=
  positive_midpoint (a:=16890593280) (b:=16957440000) (c:=17017405440) (lo:=750660702) (mid:=753499560) (hi:=756044649) (u:=2838858) (v:=2545089) b2752_3456 b3456_4096 (c2752 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16927334400=752221588 :=
  positive_midpoint (a:=16890593280) (b:=16927334400) (c:=16957440000) (lo:=750660702) (mid:=752221588) (hi:=753499560) (u:=1560886) (v:=1277972) b2752_3136 b3136_3456 (c2752 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16908943648=751440168 :=
  positive_midpoint (a:=16890593280) (b:=16908943648) (c:=16927334400) (lo:=750660702) (mid:=751440168) (hi:=752221588) (u:=779466) (v:=781420) b2752_2944 b2944_3136 (c2752 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16902998762=751187727 :=
  positive_midpoint (a:=16890593280) (b:=16902998762) (c:=16908943648) (lo:=750660702) (mid:=751187727) (hi:=751440168) (u:=527025) (v:=252441) b2752_2880 b2880_2944 (c2752 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16896860160=750926810 :=
  positive_midpoint (a:=16890593280) (b:=16896860160) (c:=16902998762) (lo:=750660702) (mid:=750926810) (hi:=751187727) (u:=266108) (v:=260917) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16921190400=751960097 :=
  positive_midpoint (a:=16908943648) (b:=16921190400) (c:=16927334400) (lo:=751440168) (mid:=751960097) (hi:=752221588) (u:=519929) (v:=261491) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16915292160=751709889 :=
  positive_midpoint (a:=16908943648) (b:=16915292160) (c:=16921190400) (lo:=751440168) (mid:=751709889) (hi:=751960097) (u:=269721) (v:=250208) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16945397760=752988188 :=
  positive_midpoint (a:=16927334400) (b:=16945397760) (c:=16957440000) (lo:=752221588) (mid:=752988188) (hi:=753499560) (u:=766600) (v:=511372) b3136_3328 b3328_3456 (c3136 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16939622400=752742858 :=
  positive_midpoint (a:=16927334400) (b:=16939622400) (c:=16945397760) (lo:=752221588) (mid:=752742858) (hi:=752988188) (u:=521270) (v:=245330) b3136_3264 b3264_3328 (c3136 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16933232640=752471326 :=
  positive_midpoint (a:=16927334400) (b:=16933232640) (c:=16939622400) (lo:=752221588) (mid:=752471326) (hi:=752742858) (u:=249738) (v:=271532) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16951541760=753249107 :=
  positive_midpoint (a:=16945397760) (b:=16951541760) (c:=16957440000) (lo:=752988188) (mid:=753249107) (hi:=753499560) (u:=260919) (v:=250453) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16987914240=754792966 :=
  positive_midpoint (a:=16957440000) (b:=16987914240) (c:=17017405440) (lo:=753499560) (mid:=754792966) (hi:=756044649) (u:=1293406) (v:=1251683) b3456_3776 b3776_4096 (c3456 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16975626240=754271352 :=
  positive_midpoint (a:=16957440000) (b:=16975626240) (c:=16987914240) (lo:=753499560) (mid:=754271352) (hi:=754792966) (u:=771792) (v:=521614) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16969728000=754021035 :=
  positive_midpoint (a:=16957440000) (b:=16969728000) (c:=16975626240) (lo:=753499560) (mid:=754021035) (hi:=754271352) (u:=521475) (v:=250317) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16963706880=753765599 :=
  positive_midpoint (a:=16957440000) (b:=16963706880) (c:=16969728000) (lo:=753499560) (mid:=753765599) (hi:=754021035) (u:=266039) (v:=255436) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16981647934=754526706 :=
  positive_midpoint (a:=16975626240) (b:=16981647934) (c:=16987914240) (lo:=754271352) (mid:=754526706) (hi:=754792966) (u:=255354) (v:=266260) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17005732633=755549340 :=
  positive_midpoint (a:=16987914240) (b:=17005732633) (c:=17017405440) (lo:=754792966) (mid:=755549340) (hi:=756044649) (u:=756374) (v:=495309) b3776_3968 b3968_4096 (c3776 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16999956480=755304086 :=
  positive_midpoint (a:=16987914240) (b:=16999956480) (c:=17005732633) (lo:=754792966) (mid:=755304086) (hi:=755549340) (u:=511120) (v:=245254) b3776_3904 b3904_3968 (c3776 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16993935360=755048516 :=
  positive_midpoint (a:=16987914240) (b:=16993935360) (c:=16999956480) (lo:=754792966) (mid:=755048516) (hi:=755304086) (u:=255550) (v:=255570) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17011630080=755799600 :=
  positive_midpoint (a:=17005732633) (b:=17011630080) (c:=17017405440) (lo:=755549340) (mid:=755799600) (hi:=756044649) (u:=250260) (v:=245049) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17081303040=758756864 :=
  positive_midpoint (a:=17017405440) (b:=17081303040) (c:=17140408320) (lo:=756044649) (mid:=758756864) (hi:=761264306) (u:=2712215) (v:=2507442) b4096_4800 b4800_5430 (c4096 h0 h1) (c5430 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17051811840=757505236 :=
  positive_midpoint (a:=17017405440) (b:=17051811840) (c:=17081303040) (lo:=756044649) (mid:=757505236) (hi:=758756864) (u:=1460587) (v:=1251628) b4096_4480 b4480_4800 (c4096 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17034485760=756769688 :=
  positive_midpoint (a:=17017405440) (b:=17034485760) (c:=17051811840) (lo:=756044649) (mid:=756769688) (hi:=757505236) (u:=725039) (v:=735548) b4096_4288 b4288_4480 (c4096 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17028833280=756529931 :=
  positive_midpoint (a:=17017405440) (b:=17028833280) (c:=17034485760) (lo:=756044649) (mid:=756529931) (hi:=756769688) (u:=485282) (v:=239757) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17022935040=756279668 :=
  positive_midpoint (a:=17017405440) (b:=17022935040) (c:=17028833280) (lo:=756044649) (mid:=756279668) (hi:=756529931) (u:=235019) (v:=250263) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17046282240=757270281 :=
  positive_midpoint (a:=17034485760) (b:=17046282240) (c:=17051811840) (lo:=756769688) (mid:=757270281) (hi:=757505236) (u:=500593) (v:=234955) b4288_4416 b4416_4480 (c4288 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17040261120=757014953 :=
  positive_midpoint (a:=17034485760) (b:=17040261120) (c:=17046282240) (lo:=756769688) (mid:=757014953) (hi:=757270281) (u:=245265) (v:=255328) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17069506560=758256830 :=
  positive_midpoint (a:=17051811840) (b:=17069506560) (c:=17081303040) (lo:=757505236) (mid:=758256830) (hi:=758756864) (u:=751594) (v:=500034) b4480_4672 b4672_4800 (c4480 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17063854080=758016889 :=
  positive_midpoint (a:=17051811840) (b:=17063854080) (c:=17069506560) (lo:=757505236) (mid:=758016889) (hi:=758256830) (u:=511653) (v:=239941) b4480_4608 b4608_4672 (c4480 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17057947554=757766102 :=
  positive_midpoint (a:=17051811840) (b:=17057947554) (c:=17063854080) (lo:=757505236) (mid:=757766102) (hi:=758016889) (u:=260866) (v:=250787) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17075404800=758507110 :=
  positive_midpoint (a:=17069506560) (b:=17075404800) (c:=17081303040) (lo:=758256830) (mid:=758507110) (hi:=758756864) (u:=250280) (v:=249754) b4672_4736 b4736_4800 (c4672 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17111069665=760020129 :=
  positive_midpoint (a:=17081303040) (b:=17111069665) (c:=17140408320) (lo:=758756864) (mid:=760020129) (hi:=761264306) (u:=1263265) (v:=1244177) b4800_5120 b5120_5430 (c4800 h0 h1) (c5430 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17099120640=759512976 :=
  positive_midpoint (a:=17081303040) (b:=17099120640) (c:=17111069665) (lo:=758756864) (mid:=759512976) (hi:=760020129) (u:=756112) (v:=507153) b4800_4992 b4992_5120 (c4800 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17093345048=759267727 :=
  positive_midpoint (a:=17081303040) (b:=17093345048) (c:=17099120640) (lo:=758756864) (mid:=759267727) (hi:=759512976) (u:=510863) (v:=245249) b4800_4928 b4928_4992 (c4800 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17087569920=759022362 :=
  positive_midpoint (a:=17081303040) (b:=17087569920) (c:=17093345048) (lo:=758756864) (mid:=759022362) (hi:=759267727) (u:=265498) (v:=245365) b4800_4864 b4864_4928 (c4800 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17105018880=759763453 :=
  positive_midpoint (a:=17099120640) (b:=17105018880) (c:=17111069665) (lo:=759512976) (mid:=759763453) (hi:=760020129) (u:=250477) (v:=256676) b4992_5056 b5056_5120 (c4992 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c5312 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17129594880=760805412 :=
  positive_midpoint (a:=17111069665) (b:=17129594880) (c:=17140408320) (lo:=760020129) (mid:=760805412) (hi:=761264306) (u:=785283) (v:=458894) b5120_5312 b5312_5430 (c5120 h0 h1) (c5430 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17123450880=760544764 :=
  positive_midpoint (a:=17111069665) (b:=17123450880) (c:=17129594880) (lo:=760020129) (mid:=760544764) (hi:=760805412) (u:=524635) (v:=260648) b5120_5248 b5248_5312 (c5120 h0 h1) (c5312 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17117306880=760284483 :=
  positive_midpoint (a:=17111069665) (b:=17117306880) (c:=17123450880) (lo:=760020129) (mid:=760284483) (hi:=760544764) (u:=264354) (v:=260281) b5120_5184 b5184_5248 (c5120 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5376 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 17135493120=761055675 :=
  positive_midpoint (a:=17129594880) (b:=17135493120) (c:=17140408320) (lo:=760805412) (mid:=761055675) (hi:=761264306) (u:=250263) (v:=208631) b5312_5376 b5376_5430 (c5312 h0 h1) (c5430 h0 h1) (by decide) (by decide)
end ConfirmedCensus16637091840To17140408320
