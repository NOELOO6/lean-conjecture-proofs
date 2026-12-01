import PairGroups
import Word13Q64
import Word13Q65
import Word13Q66
import Word13Q67
import Word13Q68
import Word13Q69
import Word13Q70
import Word13Q71
import Word13Q72
import Word13Q73
import Word13Q74
import Word13Q75
import Word13Q76
import Word13Q77
import Word13Q78
import Word13Q79
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal2140241_8192 := qv513+qv512
theorem okpairTotal2140241_8192 : querySum sel valAt 2140241 8192=pairTotal2140241_8192 := pair_interval_join sel valAt 2140241 4096 4096 qv513 qv512 qc513 qc512
def pairTotal2148433_8192 := qv515+qv514
theorem okpairTotal2148433_8192 : querySum sel valAt 2148433 8192=pairTotal2148433_8192 := pair_interval_join sel valAt 2148433 4096 4096 qv515 qv514 qc515 qc514
def pairTotal2140241_16384 := pairTotal2148433_8192+pairTotal2140241_8192
theorem okpairTotal2140241_16384 : querySum sel valAt 2140241 16384=pairTotal2140241_16384 := pair_interval_join sel valAt 2140241 8192 8192 pairTotal2148433_8192 pairTotal2140241_8192 okpairTotal2148433_8192 okpairTotal2140241_8192
def pairTotal2156625_8192 := qv517+qv516
theorem okpairTotal2156625_8192 : querySum sel valAt 2156625 8192=pairTotal2156625_8192 := pair_interval_join sel valAt 2156625 4096 4096 qv517 qv516 qc517 qc516
def pairTotal2164817_8192 := qv519+qv518
theorem okpairTotal2164817_8192 : querySum sel valAt 2164817 8192=pairTotal2164817_8192 := pair_interval_join sel valAt 2164817 4096 4096 qv519 qv518 qc519 qc518
def pairTotal2156625_16384 := pairTotal2164817_8192+pairTotal2156625_8192
theorem okpairTotal2156625_16384 : querySum sel valAt 2156625 16384=pairTotal2156625_16384 := pair_interval_join sel valAt 2156625 8192 8192 pairTotal2164817_8192 pairTotal2156625_8192 okpairTotal2164817_8192 okpairTotal2156625_8192
def pairTotal2140241_32768 := pairTotal2156625_16384+pairTotal2140241_16384
theorem okpairTotal2140241_32768 : querySum sel valAt 2140241 32768=pairTotal2140241_32768 := pair_interval_join sel valAt 2140241 16384 16384 pairTotal2156625_16384 pairTotal2140241_16384 okpairTotal2156625_16384 okpairTotal2140241_16384
def pairTotal2173009_8192 := qv521+qv520
theorem okpairTotal2173009_8192 : querySum sel valAt 2173009 8192=pairTotal2173009_8192 := pair_interval_join sel valAt 2173009 4096 4096 qv521 qv520 qc521 qc520
def pairTotal2181201_8192 := qv523+qv522
theorem okpairTotal2181201_8192 : querySum sel valAt 2181201 8192=pairTotal2181201_8192 := pair_interval_join sel valAt 2181201 4096 4096 qv523 qv522 qc523 qc522
def pairTotal2173009_16384 := pairTotal2181201_8192+pairTotal2173009_8192
theorem okpairTotal2173009_16384 : querySum sel valAt 2173009 16384=pairTotal2173009_16384 := pair_interval_join sel valAt 2173009 8192 8192 pairTotal2181201_8192 pairTotal2173009_8192 okpairTotal2181201_8192 okpairTotal2173009_8192
def pairTotal2189393_8192 := qv525+qv524
theorem okpairTotal2189393_8192 : querySum sel valAt 2189393 8192=pairTotal2189393_8192 := pair_interval_join sel valAt 2189393 4096 4096 qv525 qv524 qc525 qc524
def pairTotal2197585_8192 := qv527+qv526
theorem okpairTotal2197585_8192 : querySum sel valAt 2197585 8192=pairTotal2197585_8192 := pair_interval_join sel valAt 2197585 4096 4096 qv527 qv526 qc527 qc526
def pairTotal2189393_16384 := pairTotal2197585_8192+pairTotal2189393_8192
theorem okpairTotal2189393_16384 : querySum sel valAt 2189393 16384=pairTotal2189393_16384 := pair_interval_join sel valAt 2189393 8192 8192 pairTotal2197585_8192 pairTotal2189393_8192 okpairTotal2197585_8192 okpairTotal2189393_8192
def pairTotal2173009_32768 := pairTotal2189393_16384+pairTotal2173009_16384
theorem okpairTotal2173009_32768 : querySum sel valAt 2173009 32768=pairTotal2173009_32768 := pair_interval_join sel valAt 2173009 16384 16384 pairTotal2189393_16384 pairTotal2173009_16384 okpairTotal2189393_16384 okpairTotal2173009_16384
def pairTotal2140241_65536 := pairTotal2173009_32768+pairTotal2140241_32768
theorem okpairTotal2140241_65536 : querySum sel valAt 2140241 65536=pairTotal2140241_65536 := pair_interval_join sel valAt 2140241 32768 32768 pairTotal2173009_32768 pairTotal2140241_32768 okpairTotal2173009_32768 okpairTotal2140241_32768
def pairTotal2205777_8192 := qv529+qv528
theorem okpairTotal2205777_8192 : querySum sel valAt 2205777 8192=pairTotal2205777_8192 := pair_interval_join sel valAt 2205777 4096 4096 qv529 qv528 qc529 qc528
def pairTotal2213969_8192 := qv531+qv530
theorem okpairTotal2213969_8192 : querySum sel valAt 2213969 8192=pairTotal2213969_8192 := pair_interval_join sel valAt 2213969 4096 4096 qv531 qv530 qc531 qc530
def pairTotal2205777_16384 := pairTotal2213969_8192+pairTotal2205777_8192
theorem okpairTotal2205777_16384 : querySum sel valAt 2205777 16384=pairTotal2205777_16384 := pair_interval_join sel valAt 2205777 8192 8192 pairTotal2213969_8192 pairTotal2205777_8192 okpairTotal2213969_8192 okpairTotal2205777_8192
def pairTotal2222161_8192 := qv533+qv532
theorem okpairTotal2222161_8192 : querySum sel valAt 2222161 8192=pairTotal2222161_8192 := pair_interval_join sel valAt 2222161 4096 4096 qv533 qv532 qc533 qc532
def pairTotal2230353_8192 := qv535+qv534
theorem okpairTotal2230353_8192 : querySum sel valAt 2230353 8192=pairTotal2230353_8192 := pair_interval_join sel valAt 2230353 4096 4096 qv535 qv534 qc535 qc534
def pairTotal2222161_16384 := pairTotal2230353_8192+pairTotal2222161_8192
theorem okpairTotal2222161_16384 : querySum sel valAt 2222161 16384=pairTotal2222161_16384 := pair_interval_join sel valAt 2222161 8192 8192 pairTotal2230353_8192 pairTotal2222161_8192 okpairTotal2230353_8192 okpairTotal2222161_8192
def pairTotal2205777_32768 := pairTotal2222161_16384+pairTotal2205777_16384
theorem okpairTotal2205777_32768 : querySum sel valAt 2205777 32768=pairTotal2205777_32768 := pair_interval_join sel valAt 2205777 16384 16384 pairTotal2222161_16384 pairTotal2205777_16384 okpairTotal2222161_16384 okpairTotal2205777_16384
def pairTotal2238545_8192 := qv537+qv536
theorem okpairTotal2238545_8192 : querySum sel valAt 2238545 8192=pairTotal2238545_8192 := pair_interval_join sel valAt 2238545 4096 4096 qv537 qv536 qc537 qc536
def pairTotal2246737_8192 := qv539+qv538
theorem okpairTotal2246737_8192 : querySum sel valAt 2246737 8192=pairTotal2246737_8192 := pair_interval_join sel valAt 2246737 4096 4096 qv539 qv538 qc539 qc538
def pairTotal2238545_16384 := pairTotal2246737_8192+pairTotal2238545_8192
theorem okpairTotal2238545_16384 : querySum sel valAt 2238545 16384=pairTotal2238545_16384 := pair_interval_join sel valAt 2238545 8192 8192 pairTotal2246737_8192 pairTotal2238545_8192 okpairTotal2246737_8192 okpairTotal2238545_8192
def pairTotal2254929_8192 := qv541+qv540
theorem okpairTotal2254929_8192 : querySum sel valAt 2254929 8192=pairTotal2254929_8192 := pair_interval_join sel valAt 2254929 4096 4096 qv541 qv540 qc541 qc540
def pairTotal2263121_8192 := qv543+qv542
theorem okpairTotal2263121_8192 : querySum sel valAt 2263121 8192=pairTotal2263121_8192 := pair_interval_join sel valAt 2263121 4096 4096 qv543 qv542 qc543 qc542
def pairTotal2254929_16384 := pairTotal2263121_8192+pairTotal2254929_8192
theorem okpairTotal2254929_16384 : querySum sel valAt 2254929 16384=pairTotal2254929_16384 := pair_interval_join sel valAt 2254929 8192 8192 pairTotal2263121_8192 pairTotal2254929_8192 okpairTotal2263121_8192 okpairTotal2254929_8192
def pairTotal2238545_32768 := pairTotal2254929_16384+pairTotal2238545_16384
theorem okpairTotal2238545_32768 : querySum sel valAt 2238545 32768=pairTotal2238545_32768 := pair_interval_join sel valAt 2238545 16384 16384 pairTotal2254929_16384 pairTotal2238545_16384 okpairTotal2254929_16384 okpairTotal2238545_16384
def pairTotal2205777_65536 := pairTotal2238545_32768+pairTotal2205777_32768
theorem okpairTotal2205777_65536 : querySum sel valAt 2205777 65536=pairTotal2205777_65536 := pair_interval_join sel valAt 2205777 32768 32768 pairTotal2238545_32768 pairTotal2205777_32768 okpairTotal2238545_32768 okpairTotal2205777_32768
def pairTotal2140241_131072 := pairTotal2205777_65536+pairTotal2140241_65536
theorem okpairTotal2140241_131072 : querySum sel valAt 2140241 131072=pairTotal2140241_131072 := pair_interval_join sel valAt 2140241 65536 65536 pairTotal2205777_65536 pairTotal2140241_65536 okpairTotal2205777_65536 okpairTotal2140241_65536
def pairTotal2271313_8192 := qv545+qv544
theorem okpairTotal2271313_8192 : querySum sel valAt 2271313 8192=pairTotal2271313_8192 := pair_interval_join sel valAt 2271313 4096 4096 qv545 qv544 qc545 qc544
def pairTotal2279505_8192 := qv547+qv546
theorem okpairTotal2279505_8192 : querySum sel valAt 2279505 8192=pairTotal2279505_8192 := pair_interval_join sel valAt 2279505 4096 4096 qv547 qv546 qc547 qc546
def pairTotal2271313_16384 := pairTotal2279505_8192+pairTotal2271313_8192
theorem okpairTotal2271313_16384 : querySum sel valAt 2271313 16384=pairTotal2271313_16384 := pair_interval_join sel valAt 2271313 8192 8192 pairTotal2279505_8192 pairTotal2271313_8192 okpairTotal2279505_8192 okpairTotal2271313_8192
def pairTotal2287697_8192 := qv549+qv548
theorem okpairTotal2287697_8192 : querySum sel valAt 2287697 8192=pairTotal2287697_8192 := pair_interval_join sel valAt 2287697 4096 4096 qv549 qv548 qc549 qc548
def pairTotal2295889_8192 := qv551+qv550
theorem okpairTotal2295889_8192 : querySum sel valAt 2295889 8192=pairTotal2295889_8192 := pair_interval_join sel valAt 2295889 4096 4096 qv551 qv550 qc551 qc550
def pairTotal2287697_16384 := pairTotal2295889_8192+pairTotal2287697_8192
theorem okpairTotal2287697_16384 : querySum sel valAt 2287697 16384=pairTotal2287697_16384 := pair_interval_join sel valAt 2287697 8192 8192 pairTotal2295889_8192 pairTotal2287697_8192 okpairTotal2295889_8192 okpairTotal2287697_8192
def pairTotal2271313_32768 := pairTotal2287697_16384+pairTotal2271313_16384
theorem okpairTotal2271313_32768 : querySum sel valAt 2271313 32768=pairTotal2271313_32768 := pair_interval_join sel valAt 2271313 16384 16384 pairTotal2287697_16384 pairTotal2271313_16384 okpairTotal2287697_16384 okpairTotal2271313_16384
def pairTotal2304081_8192 := qv553+qv552
theorem okpairTotal2304081_8192 : querySum sel valAt 2304081 8192=pairTotal2304081_8192 := pair_interval_join sel valAt 2304081 4096 4096 qv553 qv552 qc553 qc552
def pairTotal2312273_8192 := qv555+qv554
theorem okpairTotal2312273_8192 : querySum sel valAt 2312273 8192=pairTotal2312273_8192 := pair_interval_join sel valAt 2312273 4096 4096 qv555 qv554 qc555 qc554
def pairTotal2304081_16384 := pairTotal2312273_8192+pairTotal2304081_8192
theorem okpairTotal2304081_16384 : querySum sel valAt 2304081 16384=pairTotal2304081_16384 := pair_interval_join sel valAt 2304081 8192 8192 pairTotal2312273_8192 pairTotal2304081_8192 okpairTotal2312273_8192 okpairTotal2304081_8192
def pairTotal2320465_8192 := qv557+qv556
theorem okpairTotal2320465_8192 : querySum sel valAt 2320465 8192=pairTotal2320465_8192 := pair_interval_join sel valAt 2320465 4096 4096 qv557 qv556 qc557 qc556
def pairTotal2328657_8192 := qv559+qv558
theorem okpairTotal2328657_8192 : querySum sel valAt 2328657 8192=pairTotal2328657_8192 := pair_interval_join sel valAt 2328657 4096 4096 qv559 qv558 qc559 qc558
def pairTotal2320465_16384 := pairTotal2328657_8192+pairTotal2320465_8192
theorem okpairTotal2320465_16384 : querySum sel valAt 2320465 16384=pairTotal2320465_16384 := pair_interval_join sel valAt 2320465 8192 8192 pairTotal2328657_8192 pairTotal2320465_8192 okpairTotal2328657_8192 okpairTotal2320465_8192
def pairTotal2304081_32768 := pairTotal2320465_16384+pairTotal2304081_16384
theorem okpairTotal2304081_32768 : querySum sel valAt 2304081 32768=pairTotal2304081_32768 := pair_interval_join sel valAt 2304081 16384 16384 pairTotal2320465_16384 pairTotal2304081_16384 okpairTotal2320465_16384 okpairTotal2304081_16384
def pairTotal2271313_65536 := pairTotal2304081_32768+pairTotal2271313_32768
theorem okpairTotal2271313_65536 : querySum sel valAt 2271313 65536=pairTotal2271313_65536 := pair_interval_join sel valAt 2271313 32768 32768 pairTotal2304081_32768 pairTotal2271313_32768 okpairTotal2304081_32768 okpairTotal2271313_32768
def pairTotal2336849_8192 := qv561+qv560
theorem okpairTotal2336849_8192 : querySum sel valAt 2336849 8192=pairTotal2336849_8192 := pair_interval_join sel valAt 2336849 4096 4096 qv561 qv560 qc561 qc560
def pairTotal2345041_8192 := qv563+qv562
theorem okpairTotal2345041_8192 : querySum sel valAt 2345041 8192=pairTotal2345041_8192 := pair_interval_join sel valAt 2345041 4096 4096 qv563 qv562 qc563 qc562
def pairTotal2336849_16384 := pairTotal2345041_8192+pairTotal2336849_8192
theorem okpairTotal2336849_16384 : querySum sel valAt 2336849 16384=pairTotal2336849_16384 := pair_interval_join sel valAt 2336849 8192 8192 pairTotal2345041_8192 pairTotal2336849_8192 okpairTotal2345041_8192 okpairTotal2336849_8192
def pairTotal2353233_8192 := qv565+qv564
theorem okpairTotal2353233_8192 : querySum sel valAt 2353233 8192=pairTotal2353233_8192 := pair_interval_join sel valAt 2353233 4096 4096 qv565 qv564 qc565 qc564
def pairTotal2361425_8192 := qv567+qv566
theorem okpairTotal2361425_8192 : querySum sel valAt 2361425 8192=pairTotal2361425_8192 := pair_interval_join sel valAt 2361425 4096 4096 qv567 qv566 qc567 qc566
def pairTotal2353233_16384 := pairTotal2361425_8192+pairTotal2353233_8192
theorem okpairTotal2353233_16384 : querySum sel valAt 2353233 16384=pairTotal2353233_16384 := pair_interval_join sel valAt 2353233 8192 8192 pairTotal2361425_8192 pairTotal2353233_8192 okpairTotal2361425_8192 okpairTotal2353233_8192
def pairTotal2336849_32768 := pairTotal2353233_16384+pairTotal2336849_16384
theorem okpairTotal2336849_32768 : querySum sel valAt 2336849 32768=pairTotal2336849_32768 := pair_interval_join sel valAt 2336849 16384 16384 pairTotal2353233_16384 pairTotal2336849_16384 okpairTotal2353233_16384 okpairTotal2336849_16384
def pairTotal2369617_8192 := qv569+qv568
theorem okpairTotal2369617_8192 : querySum sel valAt 2369617 8192=pairTotal2369617_8192 := pair_interval_join sel valAt 2369617 4096 4096 qv569 qv568 qc569 qc568
def pairTotal2377809_8192 := qv571+qv570
theorem okpairTotal2377809_8192 : querySum sel valAt 2377809 8192=pairTotal2377809_8192 := pair_interval_join sel valAt 2377809 4096 4096 qv571 qv570 qc571 qc570
def pairTotal2369617_16384 := pairTotal2377809_8192+pairTotal2369617_8192
theorem okpairTotal2369617_16384 : querySum sel valAt 2369617 16384=pairTotal2369617_16384 := pair_interval_join sel valAt 2369617 8192 8192 pairTotal2377809_8192 pairTotal2369617_8192 okpairTotal2377809_8192 okpairTotal2369617_8192
def pairTotal2386001_8192 := qv573+qv572
theorem okpairTotal2386001_8192 : querySum sel valAt 2386001 8192=pairTotal2386001_8192 := pair_interval_join sel valAt 2386001 4096 4096 qv573 qv572 qc573 qc572
def pairTotal2394193_8192 := qv575+qv574
theorem okpairTotal2394193_8192 : querySum sel valAt 2394193 8192=pairTotal2394193_8192 := pair_interval_join sel valAt 2394193 4096 4096 qv575 qv574 qc575 qc574
def pairTotal2386001_16384 := pairTotal2394193_8192+pairTotal2386001_8192
theorem okpairTotal2386001_16384 : querySum sel valAt 2386001 16384=pairTotal2386001_16384 := pair_interval_join sel valAt 2386001 8192 8192 pairTotal2394193_8192 pairTotal2386001_8192 okpairTotal2394193_8192 okpairTotal2386001_8192
def pairTotal2369617_32768 := pairTotal2386001_16384+pairTotal2369617_16384
theorem okpairTotal2369617_32768 : querySum sel valAt 2369617 32768=pairTotal2369617_32768 := pair_interval_join sel valAt 2369617 16384 16384 pairTotal2386001_16384 pairTotal2369617_16384 okpairTotal2386001_16384 okpairTotal2369617_16384
def pairTotal2336849_65536 := pairTotal2369617_32768+pairTotal2336849_32768
theorem okpairTotal2336849_65536 : querySum sel valAt 2336849 65536=pairTotal2336849_65536 := pair_interval_join sel valAt 2336849 32768 32768 pairTotal2369617_32768 pairTotal2336849_32768 okpairTotal2369617_32768 okpairTotal2336849_32768
def pairTotal2271313_131072 := pairTotal2336849_65536+pairTotal2271313_65536
theorem okpairTotal2271313_131072 : querySum sel valAt 2271313 131072=pairTotal2271313_131072 := pair_interval_join sel valAt 2271313 65536 65536 pairTotal2336849_65536 pairTotal2271313_65536 okpairTotal2336849_65536 okpairTotal2271313_65536
def pairTotal2140241_262144 := pairTotal2271313_131072+pairTotal2140241_131072
theorem okpairTotal2140241_262144 : querySum sel valAt 2140241 262144=pairTotal2140241_262144 := pair_interval_join sel valAt 2140241 131072 131072 pairTotal2271313_131072 pairTotal2140241_131072 okpairTotal2271313_131072 okpairTotal2140241_131072
def pairTotal2402385_8192 := qv577+qv576
theorem okpairTotal2402385_8192 : querySum sel valAt 2402385 8192=pairTotal2402385_8192 := pair_interval_join sel valAt 2402385 4096 4096 qv577 qv576 qc577 qc576
def pairTotal2410577_8192 := qv579+qv578
theorem okpairTotal2410577_8192 : querySum sel valAt 2410577 8192=pairTotal2410577_8192 := pair_interval_join sel valAt 2410577 4096 4096 qv579 qv578 qc579 qc578
def pairTotal2402385_16384 := pairTotal2410577_8192+pairTotal2402385_8192
theorem okpairTotal2402385_16384 : querySum sel valAt 2402385 16384=pairTotal2402385_16384 := pair_interval_join sel valAt 2402385 8192 8192 pairTotal2410577_8192 pairTotal2402385_8192 okpairTotal2410577_8192 okpairTotal2402385_8192
def pairTotal2418769_8192 := qv581+qv580
theorem okpairTotal2418769_8192 : querySum sel valAt 2418769 8192=pairTotal2418769_8192 := pair_interval_join sel valAt 2418769 4096 4096 qv581 qv580 qc581 qc580
def pairTotal2426961_8192 := qv583+qv582
theorem okpairTotal2426961_8192 : querySum sel valAt 2426961 8192=pairTotal2426961_8192 := pair_interval_join sel valAt 2426961 4096 4096 qv583 qv582 qc583 qc582
def pairTotal2418769_16384 := pairTotal2426961_8192+pairTotal2418769_8192
theorem okpairTotal2418769_16384 : querySum sel valAt 2418769 16384=pairTotal2418769_16384 := pair_interval_join sel valAt 2418769 8192 8192 pairTotal2426961_8192 pairTotal2418769_8192 okpairTotal2426961_8192 okpairTotal2418769_8192
def pairTotal2402385_32768 := pairTotal2418769_16384+pairTotal2402385_16384
theorem okpairTotal2402385_32768 : querySum sel valAt 2402385 32768=pairTotal2402385_32768 := pair_interval_join sel valAt 2402385 16384 16384 pairTotal2418769_16384 pairTotal2402385_16384 okpairTotal2418769_16384 okpairTotal2402385_16384
def pairTotal2435153_8192 := qv585+qv584
theorem okpairTotal2435153_8192 : querySum sel valAt 2435153 8192=pairTotal2435153_8192 := pair_interval_join sel valAt 2435153 4096 4096 qv585 qv584 qc585 qc584
def pairTotal2443345_8192 := qv587+qv586
theorem okpairTotal2443345_8192 : querySum sel valAt 2443345 8192=pairTotal2443345_8192 := pair_interval_join sel valAt 2443345 4096 4096 qv587 qv586 qc587 qc586
def pairTotal2435153_16384 := pairTotal2443345_8192+pairTotal2435153_8192
theorem okpairTotal2435153_16384 : querySum sel valAt 2435153 16384=pairTotal2435153_16384 := pair_interval_join sel valAt 2435153 8192 8192 pairTotal2443345_8192 pairTotal2435153_8192 okpairTotal2443345_8192 okpairTotal2435153_8192
def pairTotal2451537_8192 := qv589+qv588
theorem okpairTotal2451537_8192 : querySum sel valAt 2451537 8192=pairTotal2451537_8192 := pair_interval_join sel valAt 2451537 4096 4096 qv589 qv588 qc589 qc588
def pairTotal2459729_8192 := qv591+qv590
theorem okpairTotal2459729_8192 : querySum sel valAt 2459729 8192=pairTotal2459729_8192 := pair_interval_join sel valAt 2459729 4096 4096 qv591 qv590 qc591 qc590
def pairTotal2451537_16384 := pairTotal2459729_8192+pairTotal2451537_8192
theorem okpairTotal2451537_16384 : querySum sel valAt 2451537 16384=pairTotal2451537_16384 := pair_interval_join sel valAt 2451537 8192 8192 pairTotal2459729_8192 pairTotal2451537_8192 okpairTotal2459729_8192 okpairTotal2451537_8192
def pairTotal2435153_32768 := pairTotal2451537_16384+pairTotal2435153_16384
theorem okpairTotal2435153_32768 : querySum sel valAt 2435153 32768=pairTotal2435153_32768 := pair_interval_join sel valAt 2435153 16384 16384 pairTotal2451537_16384 pairTotal2435153_16384 okpairTotal2451537_16384 okpairTotal2435153_16384
def pairTotal2402385_65536 := pairTotal2435153_32768+pairTotal2402385_32768
theorem okpairTotal2402385_65536 : querySum sel valAt 2402385 65536=pairTotal2402385_65536 := pair_interval_join sel valAt 2402385 32768 32768 pairTotal2435153_32768 pairTotal2402385_32768 okpairTotal2435153_32768 okpairTotal2402385_32768
def pairTotal2467921_8192 := qv593+qv592
theorem okpairTotal2467921_8192 : querySum sel valAt 2467921 8192=pairTotal2467921_8192 := pair_interval_join sel valAt 2467921 4096 4096 qv593 qv592 qc593 qc592
def pairTotal2476113_8192 := qv595+qv594
theorem okpairTotal2476113_8192 : querySum sel valAt 2476113 8192=pairTotal2476113_8192 := pair_interval_join sel valAt 2476113 4096 4096 qv595 qv594 qc595 qc594
def pairTotal2467921_16384 := pairTotal2476113_8192+pairTotal2467921_8192
theorem okpairTotal2467921_16384 : querySum sel valAt 2467921 16384=pairTotal2467921_16384 := pair_interval_join sel valAt 2467921 8192 8192 pairTotal2476113_8192 pairTotal2467921_8192 okpairTotal2476113_8192 okpairTotal2467921_8192
def pairTotal2484305_8192 := qv597+qv596
theorem okpairTotal2484305_8192 : querySum sel valAt 2484305 8192=pairTotal2484305_8192 := pair_interval_join sel valAt 2484305 4096 4096 qv597 qv596 qc597 qc596
def pairTotal2492497_8192 := qv599+qv598
theorem okpairTotal2492497_8192 : querySum sel valAt 2492497 8192=pairTotal2492497_8192 := pair_interval_join sel valAt 2492497 4096 4096 qv599 qv598 qc599 qc598
def pairTotal2484305_16384 := pairTotal2492497_8192+pairTotal2484305_8192
theorem okpairTotal2484305_16384 : querySum sel valAt 2484305 16384=pairTotal2484305_16384 := pair_interval_join sel valAt 2484305 8192 8192 pairTotal2492497_8192 pairTotal2484305_8192 okpairTotal2492497_8192 okpairTotal2484305_8192
def pairTotal2467921_32768 := pairTotal2484305_16384+pairTotal2467921_16384
theorem okpairTotal2467921_32768 : querySum sel valAt 2467921 32768=pairTotal2467921_32768 := pair_interval_join sel valAt 2467921 16384 16384 pairTotal2484305_16384 pairTotal2467921_16384 okpairTotal2484305_16384 okpairTotal2467921_16384
def pairTotal2500689_8192 := qv601+qv600
theorem okpairTotal2500689_8192 : querySum sel valAt 2500689 8192=pairTotal2500689_8192 := pair_interval_join sel valAt 2500689 4096 4096 qv601 qv600 qc601 qc600
def pairTotal2508881_8192 := qv603+qv602
theorem okpairTotal2508881_8192 : querySum sel valAt 2508881 8192=pairTotal2508881_8192 := pair_interval_join sel valAt 2508881 4096 4096 qv603 qv602 qc603 qc602
def pairTotal2500689_16384 := pairTotal2508881_8192+pairTotal2500689_8192
theorem okpairTotal2500689_16384 : querySum sel valAt 2500689 16384=pairTotal2500689_16384 := pair_interval_join sel valAt 2500689 8192 8192 pairTotal2508881_8192 pairTotal2500689_8192 okpairTotal2508881_8192 okpairTotal2500689_8192
def pairTotal2517073_8192 := qv605+qv604
theorem okpairTotal2517073_8192 : querySum sel valAt 2517073 8192=pairTotal2517073_8192 := pair_interval_join sel valAt 2517073 4096 4096 qv605 qv604 qc605 qc604
def pairTotal2525265_8192 := qv607+qv606
theorem okpairTotal2525265_8192 : querySum sel valAt 2525265 8192=pairTotal2525265_8192 := pair_interval_join sel valAt 2525265 4096 4096 qv607 qv606 qc607 qc606
def pairTotal2517073_16384 := pairTotal2525265_8192+pairTotal2517073_8192
theorem okpairTotal2517073_16384 : querySum sel valAt 2517073 16384=pairTotal2517073_16384 := pair_interval_join sel valAt 2517073 8192 8192 pairTotal2525265_8192 pairTotal2517073_8192 okpairTotal2525265_8192 okpairTotal2517073_8192
def pairTotal2500689_32768 := pairTotal2517073_16384+pairTotal2500689_16384
theorem okpairTotal2500689_32768 : querySum sel valAt 2500689 32768=pairTotal2500689_32768 := pair_interval_join sel valAt 2500689 16384 16384 pairTotal2517073_16384 pairTotal2500689_16384 okpairTotal2517073_16384 okpairTotal2500689_16384
def pairTotal2467921_65536 := pairTotal2500689_32768+pairTotal2467921_32768
theorem okpairTotal2467921_65536 : querySum sel valAt 2467921 65536=pairTotal2467921_65536 := pair_interval_join sel valAt 2467921 32768 32768 pairTotal2500689_32768 pairTotal2467921_32768 okpairTotal2500689_32768 okpairTotal2467921_32768
def pairTotal2402385_131072 := pairTotal2467921_65536+pairTotal2402385_65536
theorem okpairTotal2402385_131072 : querySum sel valAt 2402385 131072=pairTotal2402385_131072 := pair_interval_join sel valAt 2402385 65536 65536 pairTotal2467921_65536 pairTotal2402385_65536 okpairTotal2467921_65536 okpairTotal2402385_65536
def pairTotal2533457_8192 := qv609+qv608
theorem okpairTotal2533457_8192 : querySum sel valAt 2533457 8192=pairTotal2533457_8192 := pair_interval_join sel valAt 2533457 4096 4096 qv609 qv608 qc609 qc608
def pairTotal2541649_8192 := qv611+qv610
theorem okpairTotal2541649_8192 : querySum sel valAt 2541649 8192=pairTotal2541649_8192 := pair_interval_join sel valAt 2541649 4096 4096 qv611 qv610 qc611 qc610
def pairTotal2533457_16384 := pairTotal2541649_8192+pairTotal2533457_8192
theorem okpairTotal2533457_16384 : querySum sel valAt 2533457 16384=pairTotal2533457_16384 := pair_interval_join sel valAt 2533457 8192 8192 pairTotal2541649_8192 pairTotal2533457_8192 okpairTotal2541649_8192 okpairTotal2533457_8192
def pairTotal2549841_8192 := qv613+qv612
theorem okpairTotal2549841_8192 : querySum sel valAt 2549841 8192=pairTotal2549841_8192 := pair_interval_join sel valAt 2549841 4096 4096 qv613 qv612 qc613 qc612
def pairTotal2558033_8192 := qv615+qv614
theorem okpairTotal2558033_8192 : querySum sel valAt 2558033 8192=pairTotal2558033_8192 := pair_interval_join sel valAt 2558033 4096 4096 qv615 qv614 qc615 qc614
def pairTotal2549841_16384 := pairTotal2558033_8192+pairTotal2549841_8192
theorem okpairTotal2549841_16384 : querySum sel valAt 2549841 16384=pairTotal2549841_16384 := pair_interval_join sel valAt 2549841 8192 8192 pairTotal2558033_8192 pairTotal2549841_8192 okpairTotal2558033_8192 okpairTotal2549841_8192
def pairTotal2533457_32768 := pairTotal2549841_16384+pairTotal2533457_16384
theorem okpairTotal2533457_32768 : querySum sel valAt 2533457 32768=pairTotal2533457_32768 := pair_interval_join sel valAt 2533457 16384 16384 pairTotal2549841_16384 pairTotal2533457_16384 okpairTotal2549841_16384 okpairTotal2533457_16384
def pairTotal2566225_8192 := qv617+qv616
theorem okpairTotal2566225_8192 : querySum sel valAt 2566225 8192=pairTotal2566225_8192 := pair_interval_join sel valAt 2566225 4096 4096 qv617 qv616 qc617 qc616
def pairTotal2574417_8192 := qv619+qv618
theorem okpairTotal2574417_8192 : querySum sel valAt 2574417 8192=pairTotal2574417_8192 := pair_interval_join sel valAt 2574417 4096 4096 qv619 qv618 qc619 qc618
def pairTotal2566225_16384 := pairTotal2574417_8192+pairTotal2566225_8192
theorem okpairTotal2566225_16384 : querySum sel valAt 2566225 16384=pairTotal2566225_16384 := pair_interval_join sel valAt 2566225 8192 8192 pairTotal2574417_8192 pairTotal2566225_8192 okpairTotal2574417_8192 okpairTotal2566225_8192
def pairTotal2582609_8192 := qv621+qv620
theorem okpairTotal2582609_8192 : querySum sel valAt 2582609 8192=pairTotal2582609_8192 := pair_interval_join sel valAt 2582609 4096 4096 qv621 qv620 qc621 qc620
def pairTotal2590801_8192 := qv623+qv622
theorem okpairTotal2590801_8192 : querySum sel valAt 2590801 8192=pairTotal2590801_8192 := pair_interval_join sel valAt 2590801 4096 4096 qv623 qv622 qc623 qc622
def pairTotal2582609_16384 := pairTotal2590801_8192+pairTotal2582609_8192
theorem okpairTotal2582609_16384 : querySum sel valAt 2582609 16384=pairTotal2582609_16384 := pair_interval_join sel valAt 2582609 8192 8192 pairTotal2590801_8192 pairTotal2582609_8192 okpairTotal2590801_8192 okpairTotal2582609_8192
def pairTotal2566225_32768 := pairTotal2582609_16384+pairTotal2566225_16384
theorem okpairTotal2566225_32768 : querySum sel valAt 2566225 32768=pairTotal2566225_32768 := pair_interval_join sel valAt 2566225 16384 16384 pairTotal2582609_16384 pairTotal2566225_16384 okpairTotal2582609_16384 okpairTotal2566225_16384
def pairTotal2533457_65536 := pairTotal2566225_32768+pairTotal2533457_32768
theorem okpairTotal2533457_65536 : querySum sel valAt 2533457 65536=pairTotal2533457_65536 := pair_interval_join sel valAt 2533457 32768 32768 pairTotal2566225_32768 pairTotal2533457_32768 okpairTotal2566225_32768 okpairTotal2533457_32768
def pairTotal2598993_8192 := qv625+qv624
theorem okpairTotal2598993_8192 : querySum sel valAt 2598993 8192=pairTotal2598993_8192 := pair_interval_join sel valAt 2598993 4096 4096 qv625 qv624 qc625 qc624
def pairTotal2607185_8192 := qv627+qv626
theorem okpairTotal2607185_8192 : querySum sel valAt 2607185 8192=pairTotal2607185_8192 := pair_interval_join sel valAt 2607185 4096 4096 qv627 qv626 qc627 qc626
def pairTotal2598993_16384 := pairTotal2607185_8192+pairTotal2598993_8192
theorem okpairTotal2598993_16384 : querySum sel valAt 2598993 16384=pairTotal2598993_16384 := pair_interval_join sel valAt 2598993 8192 8192 pairTotal2607185_8192 pairTotal2598993_8192 okpairTotal2607185_8192 okpairTotal2598993_8192
def pairTotal2615377_8192 := qv629+qv628
theorem okpairTotal2615377_8192 : querySum sel valAt 2615377 8192=pairTotal2615377_8192 := pair_interval_join sel valAt 2615377 4096 4096 qv629 qv628 qc629 qc628
def pairTotal2623569_8192 := qv631+qv630
theorem okpairTotal2623569_8192 : querySum sel valAt 2623569 8192=pairTotal2623569_8192 := pair_interval_join sel valAt 2623569 4096 4096 qv631 qv630 qc631 qc630
def pairTotal2615377_16384 := pairTotal2623569_8192+pairTotal2615377_8192
theorem okpairTotal2615377_16384 : querySum sel valAt 2615377 16384=pairTotal2615377_16384 := pair_interval_join sel valAt 2615377 8192 8192 pairTotal2623569_8192 pairTotal2615377_8192 okpairTotal2623569_8192 okpairTotal2615377_8192
def pairTotal2598993_32768 := pairTotal2615377_16384+pairTotal2598993_16384
theorem okpairTotal2598993_32768 : querySum sel valAt 2598993 32768=pairTotal2598993_32768 := pair_interval_join sel valAt 2598993 16384 16384 pairTotal2615377_16384 pairTotal2598993_16384 okpairTotal2615377_16384 okpairTotal2598993_16384
def pairTotal2631761_8192 := qv633+qv632
theorem okpairTotal2631761_8192 : querySum sel valAt 2631761 8192=pairTotal2631761_8192 := pair_interval_join sel valAt 2631761 4096 4096 qv633 qv632 qc633 qc632
def pairTotal2639953_8192 := qv635+qv634
theorem okpairTotal2639953_8192 : querySum sel valAt 2639953 8192=pairTotal2639953_8192 := pair_interval_join sel valAt 2639953 4096 4096 qv635 qv634 qc635 qc634
def pairTotal2631761_16384 := pairTotal2639953_8192+pairTotal2631761_8192
theorem okpairTotal2631761_16384 : querySum sel valAt 2631761 16384=pairTotal2631761_16384 := pair_interval_join sel valAt 2631761 8192 8192 pairTotal2639953_8192 pairTotal2631761_8192 okpairTotal2639953_8192 okpairTotal2631761_8192
def pairTotal2648145_8192 := qv637+qv636
theorem okpairTotal2648145_8192 : querySum sel valAt 2648145 8192=pairTotal2648145_8192 := pair_interval_join sel valAt 2648145 4096 4096 qv637 qv636 qc637 qc636
def pairTotal2656337_8192 := qv639+qv638
theorem okpairTotal2656337_8192 : querySum sel valAt 2656337 8192=pairTotal2656337_8192 := pair_interval_join sel valAt 2656337 4096 4096 qv639 qv638 qc639 qc638
def pairTotal2648145_16384 := pairTotal2656337_8192+pairTotal2648145_8192
theorem okpairTotal2648145_16384 : querySum sel valAt 2648145 16384=pairTotal2648145_16384 := pair_interval_join sel valAt 2648145 8192 8192 pairTotal2656337_8192 pairTotal2648145_8192 okpairTotal2656337_8192 okpairTotal2648145_8192
def pairTotal2631761_32768 := pairTotal2648145_16384+pairTotal2631761_16384
theorem okpairTotal2631761_32768 : querySum sel valAt 2631761 32768=pairTotal2631761_32768 := pair_interval_join sel valAt 2631761 16384 16384 pairTotal2648145_16384 pairTotal2631761_16384 okpairTotal2648145_16384 okpairTotal2631761_16384
def pairTotal2598993_65536 := pairTotal2631761_32768+pairTotal2598993_32768
theorem okpairTotal2598993_65536 : querySum sel valAt 2598993 65536=pairTotal2598993_65536 := pair_interval_join sel valAt 2598993 32768 32768 pairTotal2631761_32768 pairTotal2598993_32768 okpairTotal2631761_32768 okpairTotal2598993_32768
def pairTotal2533457_131072 := pairTotal2598993_65536+pairTotal2533457_65536
theorem okpairTotal2533457_131072 : querySum sel valAt 2533457 131072=pairTotal2533457_131072 := pair_interval_join sel valAt 2533457 65536 65536 pairTotal2598993_65536 pairTotal2533457_65536 okpairTotal2598993_65536 okpairTotal2533457_65536
def pairTotal2402385_262144 := pairTotal2533457_131072+pairTotal2402385_131072
theorem okpairTotal2402385_262144 : querySum sel valAt 2402385 262144=pairTotal2402385_262144 := pair_interval_join sel valAt 2402385 131072 131072 pairTotal2533457_131072 pairTotal2402385_131072 okpairTotal2533457_131072 okpairTotal2402385_131072
def pairTotal2140241_524288 := pairTotal2402385_262144+pairTotal2140241_262144
theorem okpairTotal2140241_524288 : querySum sel valAt 2140241 524288=pairTotal2140241_524288 := pair_interval_join sel valAt 2140241 262144 262144 pairTotal2402385_262144 pairTotal2140241_262144 okpairTotal2402385_262144 okpairTotal2140241_262144
end FiroozCount.WordCert13
