import ParityLedger
import DivisorParity14Join0
import DivisorParity14Join1
import DivisorParity14Join2
import DivisorParity14Join3
import DivisorParity14Join4
import DivisorParity14Join5
import DivisorParity14Join6
import DivisorParity14Join7
import DivisorParity14Join8
import DivisorParity14Join9
import DivisorParity14Join10
import DivisorParity14Join11
import DivisorParity14Join12
import DivisorParity14Join13
import DivisorParity14Join14
import DivisorParity14Join15
import DivisorParity14Join16
import DivisorParity14Join17
import DivisorParity14Join18
import DivisorParity14Join19
import DivisorParity14Join20
import DivisorParity14Join21
import DivisorParity14Join22
import DivisorParity14Join23
import DivisorParity14Join24
import DivisorParity14Join25
import DivisorParity14Join26
import DivisorParity14Join27
import DivisorParity14Join28
import DivisorParity14Join29
import DivisorParity14Join30
import DivisorParity14Join31
import DivisorParity14Join32
import DivisorParity14Join33
import DivisorParity14Join34
import DivisorParity14Join35
import DivisorParity14Join36
import DivisorParity14Join37
import DivisorParity14Join38
import DivisorParity14Join39
import DivisorParity14Join40
import DivisorParity14Join41
import DivisorParity14Join42
import DivisorParity14Join43
import DivisorParity14Join44
import DivisorParity14Join45
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity14Sum
private theorem j1To72 : linearSum (contribution 99999999999999) 1 71%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=1) (b:=36) (m:=35) (n:=36) (total:=71) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join0.checked DivisorParity14Join1.checked (by decide)
private theorem j123To359 : linearSum (contribution 99999999999999) 123 236%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=123) (b:=202) (m:=79) (n:=157) (total:=236) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity14Join3.checked DivisorParity14Join4.checked (by decide)
private theorem j72To359 : linearSum (contribution 99999999999999) 72 287%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=72) (b:=123) (m:=51) (n:=236) (total:=287) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join2.checked j123To359 (by decide)
private theorem j1To359 : linearSum (contribution 99999999999999) 1 358%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=1) (b:=72) (m:=71) (n:=287) (total:=358) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j1To72 j72To359 (by decide)
private theorem j673To2561 : linearSum (contribution 99999999999999) 673 1888%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=673) (b:=1302) (m:=629) (n:=1259) (total:=1888) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join6.checked DivisorParity14Join7.checked (by decide)
private theorem j359To2561 : linearSum (contribution 99999999999999) 359 2202%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=359) (b:=673) (m:=314) (n:=1888) (total:=2202) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join5.checked j673To2561 (by decide)
private theorem j5023To11167 : linearSum (contribution 99999999999999) 5023 6144%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=5023) (b:=8095) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join9.checked DivisorParity14Join10.checked (by decide)
private theorem j2561To11167 : linearSum (contribution 99999999999999) 2561 8606%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=2561) (b:=5023) (m:=2462) (n:=6144) (total:=8606) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join8.checked j5023To11167 (by decide)
private theorem j359To11167 : linearSum (contribution 99999999999999) 359 10808%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=359) (b:=2561) (m:=2202) (n:=8606) (total:=10808) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j359To2561 j2561To11167 (by decide)
private theorem j1To11167 : linearSum (contribution 99999999999999) 1 11166%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=1) (b:=359) (m:=358) (n:=10808) (total:=11166) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j1To359 j359To11167 (by decide)
private theorem j14239To20383 : linearSum (contribution 99999999999999) 14239 6144%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=14239) (b:=17311) (m:=3072) (n:=3072) (total:=6144) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity14Join12.checked DivisorParity14Join13.checked (by decide)
private theorem j11167To20383 : linearSum (contribution 99999999999999) 11167 9216%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=11167) (b:=14239) (m:=3072) (n:=6144) (total:=9216) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join11.checked j14239To20383 (by decide)
private theorem j23455To29599 : linearSum (contribution 99999999999999) 23455 6144%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=23455) (b:=26527) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join15.checked DivisorParity14Join16.checked (by decide)
private theorem j20383To29599 : linearSum (contribution 99999999999999) 20383 9216%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=20383) (b:=23455) (m:=3072) (n:=6144) (total:=9216) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity14Join14.checked j23455To29599 (by decide)
private theorem j11167To29599 : linearSum (contribution 99999999999999) 11167 18432%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=11167) (b:=20383) (m:=9216) (n:=9216) (total:=18432) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j11167To20383 j20383To29599 (by decide)
private theorem j32671To38721 : linearSum (contribution 99999999999999) 32671 6050%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=32671) (b:=35649) (m:=2978) (n:=3072) (total:=6050) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join18.checked DivisorParity14Join19.checked (by decide)
private theorem j29599To38721 : linearSum (contribution 99999999999999) 29599 9122%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=29599) (b:=32671) (m:=3072) (n:=6050) (total:=9122) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join17.checked j32671To38721 (by decide)
private theorem j41793To47937 : linearSum (contribution 99999999999999) 41793 6144%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=41793) (b:=44865) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join21.checked DivisorParity14Join22.checked (by decide)
private theorem j38721To47937 : linearSum (contribution 99999999999999) 38721 9216%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=38721) (b:=41793) (m:=3072) (n:=6144) (total:=9216) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join20.checked j41793To47937 (by decide)
private theorem j29599To47937 : linearSum (contribution 99999999999999) 29599 18338%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=29599) (b:=38721) (m:=9122) (n:=9216) (total:=18338) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j29599To38721 j38721To47937 (by decide)
private theorem j11167To47937 : linearSum (contribution 99999999999999) 11167 36770%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=11167) (b:=29599) (m:=18432) (n:=18338) (total:=36770) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j11167To29599 j29599To47937 (by decide)
private theorem j1To47937 : linearSum (contribution 99999999999999) 1 47936%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=1) (b:=11167) (m:=11166) (n:=36770) (total:=47936) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j1To11167 j11167To47937 (by decide)
private theorem j47937To54081 : linearSum (contribution 99999999999999) 47937 6144%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=47937) (b:=51009) (m:=3072) (n:=3072) (total:=6144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join23.checked DivisorParity14Join24.checked (by decide)
private theorem j57153To63987 : linearSum (contribution 99999999999999) 57153 6834%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=57153) (b:=60307) (m:=3154) (n:=3680) (total:=6834) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join26.checked DivisorParity14Join27.checked (by decide)
private theorem j54081To63987 : linearSum (contribution 99999999999999) 54081 9906%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=54081) (b:=57153) (m:=3072) (n:=6834) (total:=9906) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join25.checked j57153To63987 (by decide)
private theorem j47937To63987 : linearSum (contribution 99999999999999) 47937 16050%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=47937) (b:=54081) (m:=6144) (n:=9906) (total:=16050) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j47937To54081 j54081To63987 (by decide)
private theorem j68418To81061 : linearSum (contribution 99999999999999) 68418 12643%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=68418) (b:=73941) (m:=5523) (n:=7120) (total:=12643) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join29.checked DivisorParity14Join30.checked (by decide)
private theorem j63987To81061 : linearSum (contribution 99999999999999) 63987 17074%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=63987) (b:=68418) (m:=4431) (n:=12643) (total:=17074) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join28.checked j68418To81061 (by decide)
private theorem j90734To128800 : linearSum (contribution 99999999999999) 90734 38066%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=90734) (b:=104829) (m:=14095) (n:=23971) (total:=38066) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join32.checked DivisorParity14Join33.checked (by decide)
private theorem j81061To128800 : linearSum (contribution 99999999999999) 81061 47739%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=81061) (b:=90734) (m:=9673) (n:=38066) (total:=47739) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join31.checked j90734To128800 (by decide)
private theorem j63987To128800 : linearSum (contribution 99999999999999) 63987 64813%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=63987) (b:=81061) (m:=17074) (n:=47739) (total:=64813) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j63987To81061 j81061To128800 (by decide)
private theorem j47937To128800 : linearSum (contribution 99999999999999) 47937 80863%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=47937) (b:=63987) (m:=16050) (n:=64813) (total:=80863) (u:=0) (v:=0) (z:=0) (by decide) (by decide) j47937To63987 j63987To128800 (by decide)
private theorem j180953To1540097 : linearSum (contribution 99999999999999) 180953 1359144%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=180953) (b:=491521) (m:=310568) (n:=1048576) (total:=1359144) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join35.checked DivisorParity14Join36.checked (by decide)
private theorem j128800To1540097 : linearSum (contribution 99999999999999) 128800 1411297%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=128800) (b:=180953) (m:=52153) (n:=1359144) (total:=1411297) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join34.checked j180953To1540097 (by decide)
private theorem j2588673To4685825 : linearSum (contribution 99999999999999) 2588673 2097152%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=2588673) (b:=3637249) (m:=1048576) (n:=1048576) (total:=2097152) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join38.checked DivisorParity14Join39.checked (by decide)
private theorem j1540097To4685825 : linearSum (contribution 99999999999999) 1540097 3145728%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=1540097) (b:=2588673) (m:=1048576) (n:=2097152) (total:=3145728) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join37.checked j2588673To4685825 (by decide)
private theorem j128800To4685825 : linearSum (contribution 99999999999999) 128800 4557025%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=128800) (b:=1540097) (m:=1411297) (n:=3145728) (total:=4557025) (u:=1) (v:=1) (z:=0) (by decide) (by decide) j128800To1540097 j1540097To4685825 (by decide)
private theorem j5734401To7831553 : linearSum (contribution 99999999999999) 5734401 2097152%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=5734401) (b:=6782977) (m:=1048576) (n:=1048576) (total:=2097152) (u:=1) (v:=0) (z:=1) (by decide) (by decide) DivisorParity14Join41.checked DivisorParity14Join42.checked (by decide)
private theorem j4685825To7831553 : linearSum (contribution 99999999999999) 4685825 3145728%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=4685825) (b:=5734401) (m:=1048576) (n:=2097152) (total:=3145728) (u:=0) (v:=1) (z:=1) (by decide) (by decide) DivisorParity14Join40.checked j5734401To7831553 (by decide)
private theorem j8880129To10000000 : linearSum (contribution 99999999999999) 8880129 1119871%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=8880129) (b:=9928705) (m:=1048576) (n:=71295) (total:=1119871) (u:=1) (v:=1) (z:=0) (by decide) (by decide) DivisorParity14Join44.checked DivisorParity14Join45.checked (by decide)
private theorem j7831553To10000000 : linearSum (contribution 99999999999999) 7831553 2168447%2=0 :=
  merge_at (f:=contribution 99999999999999) (a:=7831553) (b:=8880129) (m:=1048576) (n:=1119871) (total:=2168447) (u:=0) (v:=0) (z:=0) (by decide) (by decide) DivisorParity14Join43.checked j8880129To10000000 (by decide)
private theorem j4685825To10000000 : linearSum (contribution 99999999999999) 4685825 5314175%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=4685825) (b:=7831553) (m:=3145728) (n:=2168447) (total:=5314175) (u:=1) (v:=0) (z:=1) (by decide) (by decide) j4685825To7831553 j7831553To10000000 (by decide)
private theorem j128800To10000000 : linearSum (contribution 99999999999999) 128800 9871200%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=128800) (b:=4685825) (m:=4557025) (n:=5314175) (total:=9871200) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j128800To4685825 j4685825To10000000 (by decide)
private theorem j47937To10000000 : linearSum (contribution 99999999999999) 47937 9952063%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=47937) (b:=128800) (m:=80863) (n:=9871200) (total:=9952063) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j47937To128800 j128800To10000000 (by decide)
private theorem j1To10000000 : linearSum (contribution 99999999999999) 1 9999999%2=1 :=
  merge_at (f:=contribution 99999999999999) (a:=1) (b:=47937) (m:=47936) (n:=9952063) (total:=9999999) (u:=0) (v:=1) (z:=1) (by decide) (by decide) j1To47937 j47937To10000000 (by decide)
theorem checked : linearSum (contribution 99999999999999) 1 9999999%2=1 := j1To10000000
end DivisorParity14Sum
