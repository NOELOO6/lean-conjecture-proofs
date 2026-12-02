module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds37
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c2400 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399308800=899035328 :=
  positive_midpoint (a:=20396359680) (b:=20399308800) (c:=20402503680) (lo:=898911217) (mid:=899035328) (hi:=899169755) (u:=124111) (v:=134427) b2368_2400 b2400_2432 (c2368 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2384 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397797854=898971709 :=
  positive_midpoint (a:=20396359680) (b:=20397797854) (c:=20399308800) (lo:=898911217) (mid:=898971709) (hi:=899035328) (u:=60492) (v:=63619) b2368_2384 b2384_2400 (c2368 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2376 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396974080=898937162 :=
  positive_midpoint (a:=20396359680) (b:=20396974080) (c:=20397797854) (lo:=898911217) (mid:=898937162) (hi:=898971709) (u:=25945) (v:=34547) b2368_2376 b2376_2384 (c2368 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2372 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396632924=898922814 :=
  positive_midpoint (a:=20396359680) (b:=20396632924) (c:=20396974080) (lo:=898911217) (mid:=898922814) (hi:=898937162) (u:=11597) (v:=14348) b2368_2372 b2372_2376 (c2368 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2370 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396482560=898916424 :=
  positive_midpoint (a:=20396359680) (b:=20396482560) (c:=20396632924) (lo:=898911217) (mid:=898916424) (hi:=898922814) (u:=5207) (v:=6390) b2368_2370 b2370_2372 (c2368 h0 h1) (c2372 h0 h1) (by decide) (by decide)
theorem c2369 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396383314=898912208 :=
  positive_midpoint (a:=20396359680) (b:=20396383314) (c:=20396482560) (lo:=898911217) (mid:=898912208) (hi:=898916424) (u:=991) (v:=4216) delta2368 delta2369 (c2368 h0 h1) (c2370 h0 h1) (by decide) (by decide)
theorem c2371 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396605440=898921631 :=
  positive_midpoint (a:=20396482560) (b:=20396605440) (c:=20396632924) (lo:=898916424) (mid:=898921631) (hi:=898922814) (u:=5207) (v:=1183) delta2370 delta2371 (c2370 h0 h1) (c2372 h0 h1) (by decide) (by decide)
theorem c2374 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396851200=898931988 :=
  positive_midpoint (a:=20396632924) (b:=20396851200) (c:=20396974080) (lo:=898922814) (mid:=898931988) (hi:=898937162) (u:=9174) (v:=5174) b2372_2374 b2374_2376 (c2372 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2373 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396728320=898926811 :=
  positive_midpoint (a:=20396632924) (b:=20396728320) (c:=20396851200) (lo:=898922814) (mid:=898926811) (hi:=898931988) (u:=3997) (v:=5177) delta2372 delta2373 (c2372 h0 h1) (c2374 h0 h1) (by decide) (by decide)
theorem c2375 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396882541=898933301 :=
  positive_midpoint (a:=20396851200) (b:=20396882541) (c:=20396974080) (lo:=898931988) (mid:=898933301) (hi:=898937162) (u:=1313) (v:=3861) delta2374 delta2375 (c2374 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2380 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397342720=898952703 :=
  positive_midpoint (a:=20396974080) (b:=20397342720) (c:=20397797854) (lo:=898937162) (mid:=898952703) (hi:=898971709) (u:=15541) (v:=19006) b2376_2380 b2380_2384 (c2376 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2378 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397096960=898942398 :=
  positive_midpoint (a:=20396974080) (b:=20397096960) (c:=20397342720) (lo:=898937162) (mid:=898942398) (hi:=898952703) (u:=5236) (v:=10305) b2376_2378 b2378_2380 (c2376 h0 h1) (c2380 h0 h1) (by decide) (by decide)
theorem c2377 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397048955=898940342 :=
  positive_midpoint (a:=20396974080) (b:=20397048955) (c:=20397096960) (lo:=898937162) (mid:=898940342) (hi:=898942398) (u:=3180) (v:=2056) delta2376 delta2377 (c2376 h0 h1) (c2378 h0 h1) (by decide) (by decide)
theorem c2379 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397219840=898947565 :=
  positive_midpoint (a:=20397096960) (b:=20397219840) (c:=20397342720) (lo:=898942398) (mid:=898947565) (hi:=898952703) (u:=5167) (v:=5138) delta2378 delta2379 (c2378 h0 h1) (c2380 h0 h1) (by decide) (by decide)
theorem c2382 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397588480=898962995 :=
  positive_midpoint (a:=20397342720) (b:=20397588480) (c:=20397797854) (lo:=898952703) (mid:=898962995) (hi:=898971709) (u:=10292) (v:=8714) b2380_2382 b2382_2384 (c2380 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2381 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397465600=898957821 :=
  positive_midpoint (a:=20397342720) (b:=20397465600) (c:=20397588480) (lo:=898952703) (mid:=898957821) (hi:=898962995) (u:=5118) (v:=5174) delta2380 delta2381 (c2380 h0 h1) (c2382 h0 h1) (by decide) (by decide)
theorem c2383 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397711360=898968069 :=
  positive_midpoint (a:=20397588480) (b:=20397711360) (c:=20397797854) (lo:=898962995) (mid:=898968069) (hi:=898971709) (u:=5074) (v:=3640) delta2382 delta2383 (c2382 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2392 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398448640=898999138 :=
  positive_midpoint (a:=20397797854) (b:=20398448640) (c:=20399308800) (lo:=898971709) (mid:=898999138) (hi:=899035328) (u:=27429) (v:=36190) b2384_2392 b2392_2400 (c2384 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2388 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398080000=898983570 :=
  positive_midpoint (a:=20397797854) (b:=20398080000) (c:=20398448640) (lo:=898971709) (mid:=898983570) (hi:=898999138) (u:=11861) (v:=15568) b2384_2388 b2388_2392 (c2384 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2386 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397881069=898975183 :=
  positive_midpoint (a:=20397797854) (b:=20397881069) (c:=20398080000) (lo:=898971709) (mid:=898975183) (hi:=898983570) (u:=3474) (v:=8387) b2384_2386 b2386_2388 (c2384 h0 h1) (c2388 h0 h1) (by decide) (by decide)
theorem c2385 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397834240=898973234 :=
  positive_midpoint (a:=20397797854) (b:=20397834240) (c:=20397881069) (lo:=898971709) (mid:=898973234) (hi:=898975183) (u:=1525) (v:=1949) delta2384 delta2385 (c2384 h0 h1) (c2386 h0 h1) (by decide) (by decide)
theorem c2387 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20397957120=898978340 :=
  positive_midpoint (a:=20397881069) (b:=20397957120) (c:=20398080000) (lo:=898975183) (mid:=898978340) (hi:=898983570) (u:=3157) (v:=5230) delta2386 delta2387 (c2386 h0 h1) (c2388 h0 h1) (by decide) (by decide)
theorem c2390 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398202880=898988739 :=
  positive_midpoint (a:=20398080000) (b:=20398202880) (c:=20398448640) (lo:=898983570) (mid:=898988739) (hi:=898999138) (u:=5169) (v:=10399) b2388_2390 b2390_2392 (c2388 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2389 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398130716=898985649 :=
  positive_midpoint (a:=20398080000) (b:=20398130716) (c:=20398202880) (lo:=898983570) (mid:=898985649) (hi:=898988739) (u:=2079) (v:=3090) delta2388 delta2389 (c2388 h0 h1) (c2390 h0 h1) (by decide) (by decide)
theorem c2391 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398325760=898993912 :=
  positive_midpoint (a:=20398202880) (b:=20398325760) (c:=20398448640) (lo:=898988739) (mid:=898993912) (hi:=898999138) (u:=5173) (v:=5226) delta2390 delta2391 (c2390 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2396 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398879694=899017232 :=
  positive_midpoint (a:=20398448640) (b:=20398879694) (c:=20399308800) (lo:=898999138) (mid:=899017232) (hi:=899035328) (u:=18094) (v:=18096) b2392_2396 b2396_2400 (c2392 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2394 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398694400=899009456 :=
  positive_midpoint (a:=20398448640) (b:=20398694400) (c:=20398879694) (lo:=898999138) (mid:=899009456) (hi:=899017232) (u:=10318) (v:=7776) b2392_2394 b2394_2396 (c2392 h0 h1) (c2396 h0 h1) (by decide) (by decide)
theorem c2393 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398571520=899004279 :=
  positive_midpoint (a:=20398448640) (b:=20398571520) (c:=20398694400) (lo:=898999138) (mid:=899004279) (hi:=899009456) (u:=5141) (v:=5177) delta2392 delta2393 (c2392 h0 h1) (c2394 h0 h1) (by decide) (by decide)
theorem c2395 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398817280=899014613 :=
  positive_midpoint (a:=20398694400) (b:=20398817280) (c:=20398879694) (lo:=899009456) (mid:=899014613) (hi:=899017232) (u:=5157) (v:=2619) delta2394 delta2395 (c2394 h0 h1) (c2396 h0 h1) (by decide) (by decide)
theorem c2398 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399063040=899024954 :=
  positive_midpoint (a:=20398879694) (b:=20399063040) (c:=20399308800) (lo:=899017232) (mid:=899024954) (hi:=899035328) (u:=7722) (v:=10374) b2396_2398 b2398_2400 (c2396 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2397 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20398940160=899019816 :=
  positive_midpoint (a:=20398879694) (b:=20398940160) (c:=20399063040) (lo:=899017232) (mid:=899019816) (hi:=899024954) (u:=2584) (v:=5138) delta2396 delta2397 (c2396 h0 h1) (c2398 h0 h1) (by decide) (by decide)
theorem c2399 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399185920=899030123 :=
  positive_midpoint (a:=20399063040) (b:=20399185920) (c:=20399308800) (lo:=899024954) (mid:=899030123) (hi:=899035328) (u:=5169) (v:=5205) delta2398 delta2399 (c2398 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2416 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400906240=899102554 :=
  positive_midpoint (a:=20399308800) (b:=20400906240) (c:=20402503680) (lo:=899035328) (mid:=899102554) (hi:=899169755) (u:=67226) (v:=67201) b2400_2416 b2416_2432 (c2400 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2408 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400046080=899066395 :=
  positive_midpoint (a:=20399308800) (b:=20400046080) (c:=20400906240) (lo:=899035328) (mid:=899066395) (hi:=899102554) (u:=31067) (v:=36159) b2400_2408 b2408_2416 (c2400 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2404 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399677440=899050886 :=
  positive_midpoint (a:=20399308800) (b:=20399677440) (c:=20400046080) (lo:=899035328) (mid:=899050886) (hi:=899066395) (u:=15558) (v:=15509) b2400_2404 b2404_2408 (c2400 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2402 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399545499=899045298 :=
  positive_midpoint (a:=20399308800) (b:=20399545499) (c:=20399677440) (lo:=899035328) (mid:=899045298) (hi:=899050886) (u:=9970) (v:=5588) b2400_2402 b2402_2404 (c2400 h0 h1) (c2404 h0 h1) (by decide) (by decide)
theorem c2401 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399431680=899040510 :=
  positive_midpoint (a:=20399308800) (b:=20399431680) (c:=20399545499) (lo:=899035328) (mid:=899040510) (hi:=899045298) (u:=5182) (v:=4788) delta2400 delta2401 (c2400 h0 h1) (c2402 h0 h1) (by decide) (by decide)
theorem c2403 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399554560=899045701 :=
  positive_midpoint (a:=20399545499) (b:=20399554560) (c:=20399677440) (lo:=899045298) (mid:=899045701) (hi:=899050886) (u:=403) (v:=5185) delta2402 delta2403 (c2402 h0 h1) (c2404 h0 h1) (by decide) (by decide)
theorem c2406 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399800320=899055972 :=
  positive_midpoint (a:=20399677440) (b:=20399800320) (c:=20400046080) (lo:=899050886) (mid:=899055972) (hi:=899066395) (u:=5086) (v:=10423) b2404_2406 b2406_2408 (c2404 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2405 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399795187=899055772 :=
  positive_midpoint (a:=20399677440) (b:=20399795187) (c:=20399800320) (lo:=899050886) (mid:=899055772) (hi:=899055972) (u:=4886) (v:=200) delta2404 delta2405 (c2404 h0 h1) (c2406 h0 h1) (by decide) (by decide)
theorem c2407 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20399923200=899061169 :=
  positive_midpoint (a:=20399800320) (b:=20399923200) (c:=20400046080) (lo:=899055972) (mid:=899061169) (hi:=899066395) (u:=5197) (v:=5226) delta2406 delta2407 (c2406 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2412 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400537600=899087022 :=
  positive_midpoint (a:=20400046080) (b:=20400537600) (c:=20400906240) (lo:=899066395) (mid:=899087022) (hi:=899102554) (u:=20627) (v:=15532) b2408_2412 b2412_2416 (c2408 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2410 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400291840=899076664 :=
  positive_midpoint (a:=20400046080) (b:=20400291840) (c:=20400537600) (lo:=899066395) (mid:=899076664) (hi:=899087022) (u:=10269) (v:=10358) b2408_2410 b2410_2412 (c2408 h0 h1) (c2412 h0 h1) (by decide) (by decide)
theorem c2409 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400168960=899071547 :=
  positive_midpoint (a:=20400046080) (b:=20400168960) (c:=20400291840) (lo:=899066395) (mid:=899071547) (hi:=899076664) (u:=5152) (v:=5117) delta2408 delta2409 (c2408 h0 h1) (c2410 h0 h1) (by decide) (by decide)
theorem c2411 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400414720=899081815 :=
  positive_midpoint (a:=20400291840) (b:=20400414720) (c:=20400537600) (lo:=899076664) (mid:=899081815) (hi:=899087022) (u:=5151) (v:=5207) delta2410 delta2411 (c2410 h0 h1) (c2412 h0 h1) (by decide) (by decide)
theorem c2414 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400660480=899092208 :=
  positive_midpoint (a:=20400537600) (b:=20400660480) (c:=20400906240) (lo:=899087022) (mid:=899092208) (hi:=899102554) (u:=5186) (v:=10346) b2412_2414 b2414_2416 (c2412 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2413 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400544287=899087301 :=
  positive_midpoint (a:=20400537600) (b:=20400544287) (c:=20400660480) (lo:=899087022) (mid:=899087301) (hi:=899092208) (u:=279) (v:=4907) delta2412 delta2413 (c2412 h0 h1) (c2414 h0 h1) (by decide) (by decide)
theorem c2415 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20400783360=899097388 :=
  positive_midpoint (a:=20400660480) (b:=20400783360) (c:=20400906240) (lo:=899092208) (mid:=899097388) (hi:=899102554) (u:=5180) (v:=5166) delta2414 delta2415 (c2414 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2424 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401643520=899133648 :=
  positive_midpoint (a:=20400906240) (b:=20401643520) (c:=20402503680) (lo:=899102554) (mid:=899133648) (hi:=899169755) (u:=31094) (v:=36107) b2416_2424 b2424_2432 (c2416 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2420 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401274880=899118106 :=
  positive_midpoint (a:=20400906240) (b:=20401274880) (c:=20401643520) (lo:=899102554) (mid:=899118106) (hi:=899133648) (u:=15552) (v:=15542) b2416_2420 b2420_2424 (c2416 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2418 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401126959=899111784 :=
  positive_midpoint (a:=20400906240) (b:=20401126959) (c:=20401274880) (lo:=899102554) (mid:=899111784) (hi:=899118106) (u:=9230) (v:=6322) b2416_2418 b2418_2420 (c2416 h0 h1) (c2420 h0 h1) (by decide) (by decide)
theorem c2417 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401029120=899107763 :=
  positive_midpoint (a:=20400906240) (b:=20401029120) (c:=20401126959) (lo:=899102554) (mid:=899107763) (hi:=899111784) (u:=5209) (v:=4021) delta2416 delta2417 (c2416 h0 h1) (c2418 h0 h1) (by decide) (by decide)
theorem c2419 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401152000=899112868 :=
  positive_midpoint (a:=20401126959) (b:=20401152000) (c:=20401274880) (lo:=899111784) (mid:=899112868) (hi:=899118106) (u:=1084) (v:=5238) delta2418 delta2419 (c2418 h0 h1) (c2420 h0 h1) (by decide) (by decide)
theorem c2422 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401520640=899128398 :=
  positive_midpoint (a:=20401274880) (b:=20401520640) (c:=20401643520) (lo:=899118106) (mid:=899128398) (hi:=899133648) (u:=10292) (v:=5250) b2420_2422 b2422_2424 (c2420 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2421 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401397760=899123228 :=
  positive_midpoint (a:=20401274880) (b:=20401397760) (c:=20401520640) (lo:=899118106) (mid:=899123228) (hi:=899128398) (u:=5122) (v:=5170) delta2420 delta2421 (c2420 h0 h1) (c2422 h0 h1) (by decide) (by decide)
theorem c2423 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401543173=899129387 :=
  positive_midpoint (a:=20401520640) (b:=20401543173) (c:=20401643520) (lo:=899128398) (mid:=899129387) (hi:=899133648) (u:=989) (v:=4261) delta2422 delta2423 (c2422 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2428 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20402012160=899149161 :=
  positive_midpoint (a:=20401643520) (b:=20402012160) (c:=20402503680) (lo:=899133648) (mid:=899149161) (hi:=899169755) (u:=15513) (v:=20594) b2424_2428 b2428_2432 (c2424 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2426 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401876157=899143397 :=
  positive_midpoint (a:=20401643520) (b:=20401876157) (c:=20402012160) (lo:=899133648) (mid:=899143397) (hi:=899149161) (u:=9749) (v:=5764) b2424_2426 b2426_2428 (c2424 h0 h1) (c2428 h0 h1) (by decide) (by decide)
theorem c2425 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401766400=899138779 :=
  positive_midpoint (a:=20401643520) (b:=20401766400) (c:=20401876157) (lo:=899133648) (mid:=899138779) (hi:=899143397) (u:=5131) (v:=4618) delta2424 delta2425 (c2424 h0 h1) (c2426 h0 h1) (by decide) (by decide)
theorem c2427 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20401889280=899143952 :=
  positive_midpoint (a:=20401876157) (b:=20401889280) (c:=20402012160) (lo:=899143397) (mid:=899143952) (hi:=899149161) (u:=555) (v:=5209) delta2426 delta2427 (c2426 h0 h1) (c2428 h0 h1) (by decide) (by decide)
theorem c2430 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20402257920=899159502 :=
  positive_midpoint (a:=20402012160) (b:=20402257920) (c:=20402503680) (lo:=899149161) (mid:=899159502) (hi:=899169755) (u:=10341) (v:=10253) b2428_2430 b2430_2432 (c2428 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2429 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20402135040=899154331 :=
  positive_midpoint (a:=20402012160) (b:=20402135040) (c:=20402257920) (lo:=899149161) (mid:=899154331) (hi:=899159502) (u:=5170) (v:=5171) delta2428 delta2429 (c2428 h0 h1) (c2430 h0 h1) (by decide) (by decide)
theorem c2431 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20402380800=899164635 :=
  positive_midpoint (a:=20402257920) (b:=20402380800) (c:=20402503680) (lo:=899159502) (mid:=899164635) (hi:=899169755) (u:=5133) (v:=5120) delta2430 delta2431 (c2430 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem rank490283FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20396383313:ℕ).primeCounting=898912208 := c2369 h0 h1
theorem rank490277FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20396632923:ℕ).primeCounting=898922814 := c2372 h0 h1
theorem rank490271FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20396882540:ℕ).primeCounting=898933301 := c2375 h0 h1
theorem rank490267FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20397048954:ℕ).primeCounting=898940342 := c2377 h0 h1
theorem rank490249FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20397797853:ℕ).primeCounting=898971709 := c2384 h0 h1
theorem rank490247FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20397881068:ℕ).primeCounting=898975183 := c2386 h0 h1
theorem rank490241FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20398130715:ℕ).primeCounting=898985649 := c2389 h0 h1
theorem rank490223FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20398879693:ℕ).primeCounting=899017232 := c2396 h0 h1
theorem rank490207FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20399545498:ℕ).primeCounting=899045298 := c2402 h0 h1
theorem rank490201FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20399795186:ℕ).primeCounting=899055772 := c2405 h0 h1
theorem rank490183FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20400544286:ℕ).primeCounting=899087301 := c2413 h0 h1
theorem rank490169FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20401126958:ℕ).primeCounting=899111784 := c2418 h0 h1
theorem rank490159FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20401543172:ℕ).primeCounting=899129387 := c2423 h0 h1
theorem rank490151FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20401876156:ℕ).primeCounting=899143397 := c2426 h0 h1
end ConfirmedCensus20160307200To20663623680
