module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c416 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272849190=1311315729 :=
  positive_midpoint (a:=30269399040) (b:=30272849190) (c:=30276515416) (lo:=1311172664) (mid:=1311315729) (hi:=1311467797) (u:=143065) (v:=152068) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271199678=1311247191 :=
  positive_midpoint (a:=30269399040) (b:=30271199678) (c:=30272849190) (lo:=1311172664) (mid:=1311247191) (hi:=1311315729) (u:=74527) (v:=68538) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270259200=1311208227 :=
  positive_midpoint (a:=30269399040) (b:=30270259200) (c:=30271199678) (lo:=1311172664) (mid:=1311208227) (hi:=1311247191) (u:=35563) (v:=38964) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30269890560=1311193009 :=
  positive_midpoint (a:=30269399040) (b:=30269890560) (c:=30270259200) (lo:=1311172664) (mid:=1311193009) (hi:=1311208227) (u:=20345) (v:=15218) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30269644800=1311182812 :=
  positive_midpoint (a:=30269399040) (b:=30269644800) (c:=30269890560) (lo:=1311172664) (mid:=1311182812) (hi:=1311193009) (u:=10148) (v:=10197) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30269521920=1311177745 :=
  positive_midpoint (a:=30269399040) (b:=30269521920) (c:=30269644800) (lo:=1311172664) (mid:=1311177745) (hi:=1311182812) (u:=5081) (v:=5067) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30269767680=1311187871 :=
  positive_midpoint (a:=30269644800) (b:=30269767680) (c:=30269890560) (lo:=1311182812) (mid:=1311187871) (hi:=1311193009) (u:=5059) (v:=5138) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270100104=1311201690 :=
  positive_midpoint (a:=30269890560) (b:=30270100104) (c:=30270259200) (lo:=1311193009) (mid:=1311201690) (hi:=1311208227) (u:=8681) (v:=6537) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270013440=1311198051 :=
  positive_midpoint (a:=30269890560) (b:=30270013440) (c:=30270100104) (lo:=1311193009) (mid:=1311198051) (hi:=1311201690) (u:=5042) (v:=3639) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270136320=1311203214 :=
  positive_midpoint (a:=30270100104) (b:=30270136320) (c:=30270259200) (lo:=1311201690) (mid:=1311203214) (hi:=1311208227) (u:=1524) (v:=5013) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270750720=1311228677 :=
  positive_midpoint (a:=30270259200) (b:=30270750720) (c:=30271199678) (lo:=1311208227) (mid:=1311228677) (hi:=1311247191) (u:=20450) (v:=18514) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270504960=1311218407 :=
  positive_midpoint (a:=30270259200) (b:=30270504960) (c:=30270750720) (lo:=1311208227) (mid:=1311218407) (hi:=1311228677) (u:=10180) (v:=10270) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270382080=1311213251 :=
  positive_midpoint (a:=30270259200) (b:=30270382080) (c:=30270504960) (lo:=1311208227) (mid:=1311213251) (hi:=1311218407) (u:=5024) (v:=5156) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270627840=1311223549 :=
  positive_midpoint (a:=30270504960) (b:=30270627840) (c:=30270750720) (lo:=1311218407) (mid:=1311223549) (hi:=1311228677) (u:=5142) (v:=5128) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270996480=1311238810 :=
  positive_midpoint (a:=30270750720) (b:=30270996480) (c:=30271199678) (lo:=1311228677) (mid:=1311238810) (hi:=1311247191) (u:=10133) (v:=8381) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30270873600=1311233733 :=
  positive_midpoint (a:=30270750720) (b:=30270873600) (c:=30270996480) (lo:=1311228677) (mid:=1311233733) (hi:=1311238810) (u:=5056) (v:=5077) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271119360=1311243879 :=
  positive_midpoint (a:=30270996480) (b:=30271119360) (c:=30271199678) (lo:=1311238810) (mid:=1311243879) (hi:=1311247191) (u:=5069) (v:=3312) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272102400=1311284746 :=
  positive_midpoint (a:=30271199678) (b:=30272102400) (c:=30272849190) (lo:=1311247191) (mid:=1311284746) (hi:=1311315729) (u:=37555) (v:=30983) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271610880=1311264324 :=
  positive_midpoint (a:=30271199678) (b:=30271610880) (c:=30272102400) (lo:=1311247191) (mid:=1311264324) (hi:=1311284746) (u:=17133) (v:=20422) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271365120=1311254136 :=
  positive_midpoint (a:=30271199678) (b:=30271365120) (c:=30271610880) (lo:=1311247191) (mid:=1311254136) (hi:=1311264324) (u:=6945) (v:=10188) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271242240=1311248953 :=
  positive_midpoint (a:=30271199678) (b:=30271242240) (c:=30271365120) (lo:=1311247191) (mid:=1311248953) (hi:=1311254136) (u:=1762) (v:=5183) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271488000=1311259303 :=
  positive_midpoint (a:=30271365120) (b:=30271488000) (c:=30271610880) (lo:=1311254136) (mid:=1311259303) (hi:=1311264324) (u:=5167) (v:=5021) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271856640=1311274543 :=
  positive_midpoint (a:=30271610880) (b:=30271856640) (c:=30272102400) (lo:=1311264324) (mid:=1311274543) (hi:=1311284746) (u:=10219) (v:=10203) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271733760=1311269394 :=
  positive_midpoint (a:=30271610880) (b:=30271733760) (c:=30271856640) (lo:=1311264324) (mid:=1311269394) (hi:=1311274543) (u:=5070) (v:=5149) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30271979520=1311279605 :=
  positive_midpoint (a:=30271856640) (b:=30271979520) (c:=30272102400) (lo:=1311274543) (mid:=1311279605) (hi:=1311284746) (u:=5062) (v:=5141) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272593920=1311305132 :=
  positive_midpoint (a:=30272102400) (b:=30272593920) (c:=30272849190) (lo:=1311284746) (mid:=1311305132) (hi:=1311315729) (u:=20386) (v:=10597) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272348160=1311294906 :=
  positive_midpoint (a:=30272102400) (b:=30272348160) (c:=30272593920) (lo:=1311284746) (mid:=1311294906) (hi:=1311305132) (u:=10160) (v:=10226) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272225280=1311289811 :=
  positive_midpoint (a:=30272102400) (b:=30272225280) (c:=30272348160) (lo:=1311284746) (mid:=1311289811) (hi:=1311294906) (u:=5065) (v:=5095) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272471040=1311300067 :=
  positive_midpoint (a:=30272348160) (b:=30272471040) (c:=30272593920) (lo:=1311294906) (mid:=1311300067) (hi:=1311305132) (u:=5161) (v:=5065) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272716800=1311310234 :=
  positive_midpoint (a:=30272593920) (b:=30272716800) (c:=30272849190) (lo:=1311305132) (mid:=1311310234) (hi:=1311315729) (u:=5102) (v:=5495) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272665902=1311308159 :=
  positive_midpoint (a:=30272593920) (b:=30272665902) (c:=30272716800) (lo:=1311305132) (mid:=1311308159) (hi:=1311310234) (u:=3027) (v:=2075) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272839680=1311315330 :=
  positive_midpoint (a:=30272716800) (b:=30272839680) (c:=30272849190) (lo:=1311310234) (mid:=1311315330) (hi:=1311315729) (u:=5096) (v:=399) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274560000=1311386786 :=
  positive_midpoint (a:=30272849190) (b:=30274560000) (c:=30276515416) (lo:=1311315729) (mid:=1311386786) (hi:=1311467797) (u:=71057) (v:=81011) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273822720=1311356060 :=
  positive_midpoint (a:=30272849190) (b:=30273822720) (c:=30274560000) (lo:=1311315729) (mid:=1311356060) (hi:=1311386786) (u:=40331) (v:=30726) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273331200=1311335730 :=
  positive_midpoint (a:=30272849190) (b:=30273331200) (c:=30273822720) (lo:=1311315729) (mid:=1311335730) (hi:=1311356060) (u:=20001) (v:=20330) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273085440=1311325521 :=
  positive_midpoint (a:=30272849190) (b:=30273085440) (c:=30273331200) (lo:=1311315729) (mid:=1311325521) (hi:=1311335730) (u:=9792) (v:=10209) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30272962560=1311320381 :=
  positive_midpoint (a:=30272849190) (b:=30272962560) (c:=30273085440) (lo:=1311315729) (mid:=1311320381) (hi:=1311325521) (u:=4652) (v:=5140) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273208320=1311330640 :=
  positive_midpoint (a:=30273085440) (b:=30273208320) (c:=30273331200) (lo:=1311325521) (mid:=1311330640) (hi:=1311335730) (u:=5119) (v:=5090) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273576960=1311345900 :=
  positive_midpoint (a:=30273331200) (b:=30273576960) (c:=30273822720) (lo:=1311335730) (mid:=1311345900) (hi:=1311356060) (u:=10170) (v:=10160) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273454080=1311340830 :=
  positive_midpoint (a:=30273331200) (b:=30273454080) (c:=30273576960) (lo:=1311335730) (mid:=1311340830) (hi:=1311345900) (u:=5100) (v:=5070) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273699840=1311350966 :=
  positive_midpoint (a:=30273576960) (b:=30273699840) (c:=30273822720) (lo:=1311345900) (mid:=1311350966) (hi:=1311356060) (u:=5066) (v:=5094) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274314240=1311376582 :=
  positive_midpoint (a:=30273822720) (b:=30274314240) (c:=30274560000) (lo:=1311356060) (mid:=1311376582) (hi:=1311386786) (u:=20522) (v:=10204) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274068480=1311366279 :=
  positive_midpoint (a:=30273822720) (b:=30274068480) (c:=30274314240) (lo:=1311356060) (mid:=1311366279) (hi:=1311376582) (u:=10219) (v:=10303) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30273945600=1311361166 :=
  positive_midpoint (a:=30273822720) (b:=30273945600) (c:=30274068480) (lo:=1311356060) (mid:=1311361166) (hi:=1311366279) (u:=5106) (v:=5113) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274191360=1311371454 :=
  positive_midpoint (a:=30274068480) (b:=30274191360) (c:=30274314240) (lo:=1311366279) (mid:=1311371454) (hi:=1311376582) (u:=5175) (v:=5128) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274437120=1311381714 :=
  positive_midpoint (a:=30274314240) (b:=30274437120) (c:=30274560000) (lo:=1311376582) (mid:=1311381714) (hi:=1311386786) (u:=5132) (v:=5072) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274315574=1311376633 :=
  positive_midpoint (a:=30274314240) (b:=30274315574) (c:=30274437120) (lo:=1311376582) (mid:=1311376633) (hi:=1311381714) (u:=51) (v:=5081) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274498882=1311384270 :=
  positive_midpoint (a:=30274437120) (b:=30274498882) (c:=30274560000) (lo:=1311381714) (mid:=1311384270) (hi:=1311386786) (u:=2556) (v:=2516) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275543040=1311427544 :=
  positive_midpoint (a:=30274560000) (b:=30275543040) (c:=30276515416) (lo:=1311386786) (mid:=1311427544) (hi:=1311467797) (u:=40758) (v:=40253) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275051520=1311407228 :=
  positive_midpoint (a:=30274560000) (b:=30275051520) (c:=30275543040) (lo:=1311386786) (mid:=1311407228) (hi:=1311427544) (u:=20442) (v:=20316) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274805760=1311397022 :=
  positive_midpoint (a:=30274560000) (b:=30274805760) (c:=30275051520) (lo:=1311386786) (mid:=1311397022) (hi:=1311407228) (u:=10236) (v:=10206) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274682880=1311391828 :=
  positive_midpoint (a:=30274560000) (b:=30274682880) (c:=30274805760) (lo:=1311386786) (mid:=1311391828) (hi:=1311397022) (u:=5042) (v:=5194) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30274928640=1311402078 :=
  positive_midpoint (a:=30274805760) (b:=30274928640) (c:=30275051520) (lo:=1311397022) (mid:=1311402078) (hi:=1311407228) (u:=5056) (v:=5150) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275297280=1311417442 :=
  positive_midpoint (a:=30275051520) (b:=30275297280) (c:=30275543040) (lo:=1311407228) (mid:=1311417442) (hi:=1311427544) (u:=10214) (v:=10102) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275174400=1311412340 :=
  positive_midpoint (a:=30275051520) (b:=30275174400) (c:=30275297280) (lo:=1311407228) (mid:=1311412340) (hi:=1311417442) (u:=5112) (v:=5102) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275420160=1311422461 :=
  positive_midpoint (a:=30275297280) (b:=30275420160) (c:=30275543040) (lo:=1311417442) (mid:=1311422461) (hi:=1311427544) (u:=5019) (v:=5083) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30276034560=1311447899 :=
  positive_midpoint (a:=30275543040) (b:=30276034560) (c:=30276515416) (lo:=1311427544) (mid:=1311447899) (hi:=1311467797) (u:=20355) (v:=19898) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275788800=1311437681 :=
  positive_midpoint (a:=30275543040) (b:=30275788800) (c:=30276034560) (lo:=1311427544) (mid:=1311437681) (hi:=1311447899) (u:=10137) (v:=10218) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275665920=1311432572 :=
  positive_midpoint (a:=30275543040) (b:=30275665920) (c:=30275788800) (lo:=1311427544) (mid:=1311432572) (hi:=1311437681) (u:=5028) (v:=5109) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30275911680=1311442757 :=
  positive_midpoint (a:=30275788800) (b:=30275911680) (c:=30276034560) (lo:=1311437681) (mid:=1311442757) (hi:=1311447899) (u:=5076) (v:=5142) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30276280320=1311458134 :=
  positive_midpoint (a:=30276034560) (b:=30276280320) (c:=30276515416) (lo:=1311447899) (mid:=1311458134) (hi:=1311467797) (u:=10235) (v:=9663) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30276157440=1311453012 :=
  positive_midpoint (a:=30276034560) (b:=30276157440) (c:=30276280320) (lo:=1311447899) (mid:=1311453012) (hi:=1311458134) (u:=5113) (v:=5122) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30276403200=1311463168 :=
  positive_midpoint (a:=30276280320) (b:=30276403200) (c:=30276515416) (lo:=1311458134) (mid:=1311463168) (hi:=1311467797) (u:=5034) (v:=4629) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank330359FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30270100103:ℕ).primeCounting=1311201690 := c390 h0 h1
theorem rank330347FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30271199677:ℕ).primeCounting=1311247191 := c400 h0 h1
theorem rank330331FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30272665901:ℕ).primeCounting=1311308159 := c413 h0 h1
theorem rank330329FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30272849189:ℕ).primeCounting=1311315729 := c416 h0 h1
theorem rank330313FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30274315573:ℕ).primeCounting=1311376633 := c429 h0 h1
theorem rank330311FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30274498881:ℕ).primeCounting=1311384270 := c431 h0 h1
end ConfirmedCensus30226636800To30729953280
