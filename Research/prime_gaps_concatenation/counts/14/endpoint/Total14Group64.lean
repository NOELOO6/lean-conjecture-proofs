import PairGroups
import Word14Q64
import Word14Q65
import Word14Q66
import Word14Q67
import Word14Q68
import Word14Q69
import Word14Q70
import Word14Q71
import Word14Q72
import Word14Q73
import Word14Q74
import Word14Q75
import Word14Q76
import Word14Q77
import Word14Q78
import Word14Q79
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal2189985_8192 := qv513+qv512
theorem okpairTotal2189985_8192 : querySum sel valAt 2189985 8192=pairTotal2189985_8192 := pair_interval_join sel valAt 2189985 4096 4096 qv513 qv512 qc513 qc512
def pairTotal2198177_8192 := qv515+qv514
theorem okpairTotal2198177_8192 : querySum sel valAt 2198177 8192=pairTotal2198177_8192 := pair_interval_join sel valAt 2198177 4096 4096 qv515 qv514 qc515 qc514
def pairTotal2189985_16384 := pairTotal2198177_8192+pairTotal2189985_8192
theorem okpairTotal2189985_16384 : querySum sel valAt 2189985 16384=pairTotal2189985_16384 := pair_interval_join sel valAt 2189985 8192 8192 pairTotal2198177_8192 pairTotal2189985_8192 okpairTotal2198177_8192 okpairTotal2189985_8192
def pairTotal2206369_8192 := qv517+qv516
theorem okpairTotal2206369_8192 : querySum sel valAt 2206369 8192=pairTotal2206369_8192 := pair_interval_join sel valAt 2206369 4096 4096 qv517 qv516 qc517 qc516
def pairTotal2214561_8192 := qv519+qv518
theorem okpairTotal2214561_8192 : querySum sel valAt 2214561 8192=pairTotal2214561_8192 := pair_interval_join sel valAt 2214561 4096 4096 qv519 qv518 qc519 qc518
def pairTotal2206369_16384 := pairTotal2214561_8192+pairTotal2206369_8192
theorem okpairTotal2206369_16384 : querySum sel valAt 2206369 16384=pairTotal2206369_16384 := pair_interval_join sel valAt 2206369 8192 8192 pairTotal2214561_8192 pairTotal2206369_8192 okpairTotal2214561_8192 okpairTotal2206369_8192
def pairTotal2189985_32768 := pairTotal2206369_16384+pairTotal2189985_16384
theorem okpairTotal2189985_32768 : querySum sel valAt 2189985 32768=pairTotal2189985_32768 := pair_interval_join sel valAt 2189985 16384 16384 pairTotal2206369_16384 pairTotal2189985_16384 okpairTotal2206369_16384 okpairTotal2189985_16384
def pairTotal2222753_8192 := qv521+qv520
theorem okpairTotal2222753_8192 : querySum sel valAt 2222753 8192=pairTotal2222753_8192 := pair_interval_join sel valAt 2222753 4096 4096 qv521 qv520 qc521 qc520
def pairTotal2230945_8192 := qv523+qv522
theorem okpairTotal2230945_8192 : querySum sel valAt 2230945 8192=pairTotal2230945_8192 := pair_interval_join sel valAt 2230945 4096 4096 qv523 qv522 qc523 qc522
def pairTotal2222753_16384 := pairTotal2230945_8192+pairTotal2222753_8192
theorem okpairTotal2222753_16384 : querySum sel valAt 2222753 16384=pairTotal2222753_16384 := pair_interval_join sel valAt 2222753 8192 8192 pairTotal2230945_8192 pairTotal2222753_8192 okpairTotal2230945_8192 okpairTotal2222753_8192
def pairTotal2239137_8192 := qv525+qv524
theorem okpairTotal2239137_8192 : querySum sel valAt 2239137 8192=pairTotal2239137_8192 := pair_interval_join sel valAt 2239137 4096 4096 qv525 qv524 qc525 qc524
def pairTotal2247329_8192 := qv527+qv526
theorem okpairTotal2247329_8192 : querySum sel valAt 2247329 8192=pairTotal2247329_8192 := pair_interval_join sel valAt 2247329 4096 4096 qv527 qv526 qc527 qc526
def pairTotal2239137_16384 := pairTotal2247329_8192+pairTotal2239137_8192
theorem okpairTotal2239137_16384 : querySum sel valAt 2239137 16384=pairTotal2239137_16384 := pair_interval_join sel valAt 2239137 8192 8192 pairTotal2247329_8192 pairTotal2239137_8192 okpairTotal2247329_8192 okpairTotal2239137_8192
def pairTotal2222753_32768 := pairTotal2239137_16384+pairTotal2222753_16384
theorem okpairTotal2222753_32768 : querySum sel valAt 2222753 32768=pairTotal2222753_32768 := pair_interval_join sel valAt 2222753 16384 16384 pairTotal2239137_16384 pairTotal2222753_16384 okpairTotal2239137_16384 okpairTotal2222753_16384
def pairTotal2189985_65536 := pairTotal2222753_32768+pairTotal2189985_32768
theorem okpairTotal2189985_65536 : querySum sel valAt 2189985 65536=pairTotal2189985_65536 := pair_interval_join sel valAt 2189985 32768 32768 pairTotal2222753_32768 pairTotal2189985_32768 okpairTotal2222753_32768 okpairTotal2189985_32768
def pairTotal2255521_8192 := qv529+qv528
theorem okpairTotal2255521_8192 : querySum sel valAt 2255521 8192=pairTotal2255521_8192 := pair_interval_join sel valAt 2255521 4096 4096 qv529 qv528 qc529 qc528
def pairTotal2263713_8192 := qv531+qv530
theorem okpairTotal2263713_8192 : querySum sel valAt 2263713 8192=pairTotal2263713_8192 := pair_interval_join sel valAt 2263713 4096 4096 qv531 qv530 qc531 qc530
def pairTotal2255521_16384 := pairTotal2263713_8192+pairTotal2255521_8192
theorem okpairTotal2255521_16384 : querySum sel valAt 2255521 16384=pairTotal2255521_16384 := pair_interval_join sel valAt 2255521 8192 8192 pairTotal2263713_8192 pairTotal2255521_8192 okpairTotal2263713_8192 okpairTotal2255521_8192
def pairTotal2271905_8192 := qv533+qv532
theorem okpairTotal2271905_8192 : querySum sel valAt 2271905 8192=pairTotal2271905_8192 := pair_interval_join sel valAt 2271905 4096 4096 qv533 qv532 qc533 qc532
def pairTotal2280097_8192 := qv535+qv534
theorem okpairTotal2280097_8192 : querySum sel valAt 2280097 8192=pairTotal2280097_8192 := pair_interval_join sel valAt 2280097 4096 4096 qv535 qv534 qc535 qc534
def pairTotal2271905_16384 := pairTotal2280097_8192+pairTotal2271905_8192
theorem okpairTotal2271905_16384 : querySum sel valAt 2271905 16384=pairTotal2271905_16384 := pair_interval_join sel valAt 2271905 8192 8192 pairTotal2280097_8192 pairTotal2271905_8192 okpairTotal2280097_8192 okpairTotal2271905_8192
def pairTotal2255521_32768 := pairTotal2271905_16384+pairTotal2255521_16384
theorem okpairTotal2255521_32768 : querySum sel valAt 2255521 32768=pairTotal2255521_32768 := pair_interval_join sel valAt 2255521 16384 16384 pairTotal2271905_16384 pairTotal2255521_16384 okpairTotal2271905_16384 okpairTotal2255521_16384
def pairTotal2288289_8192 := qv537+qv536
theorem okpairTotal2288289_8192 : querySum sel valAt 2288289 8192=pairTotal2288289_8192 := pair_interval_join sel valAt 2288289 4096 4096 qv537 qv536 qc537 qc536
def pairTotal2296481_8192 := qv539+qv538
theorem okpairTotal2296481_8192 : querySum sel valAt 2296481 8192=pairTotal2296481_8192 := pair_interval_join sel valAt 2296481 4096 4096 qv539 qv538 qc539 qc538
def pairTotal2288289_16384 := pairTotal2296481_8192+pairTotal2288289_8192
theorem okpairTotal2288289_16384 : querySum sel valAt 2288289 16384=pairTotal2288289_16384 := pair_interval_join sel valAt 2288289 8192 8192 pairTotal2296481_8192 pairTotal2288289_8192 okpairTotal2296481_8192 okpairTotal2288289_8192
def pairTotal2304673_8192 := qv541+qv540
theorem okpairTotal2304673_8192 : querySum sel valAt 2304673 8192=pairTotal2304673_8192 := pair_interval_join sel valAt 2304673 4096 4096 qv541 qv540 qc541 qc540
def pairTotal2312865_8192 := qv543+qv542
theorem okpairTotal2312865_8192 : querySum sel valAt 2312865 8192=pairTotal2312865_8192 := pair_interval_join sel valAt 2312865 4096 4096 qv543 qv542 qc543 qc542
def pairTotal2304673_16384 := pairTotal2312865_8192+pairTotal2304673_8192
theorem okpairTotal2304673_16384 : querySum sel valAt 2304673 16384=pairTotal2304673_16384 := pair_interval_join sel valAt 2304673 8192 8192 pairTotal2312865_8192 pairTotal2304673_8192 okpairTotal2312865_8192 okpairTotal2304673_8192
def pairTotal2288289_32768 := pairTotal2304673_16384+pairTotal2288289_16384
theorem okpairTotal2288289_32768 : querySum sel valAt 2288289 32768=pairTotal2288289_32768 := pair_interval_join sel valAt 2288289 16384 16384 pairTotal2304673_16384 pairTotal2288289_16384 okpairTotal2304673_16384 okpairTotal2288289_16384
def pairTotal2255521_65536 := pairTotal2288289_32768+pairTotal2255521_32768
theorem okpairTotal2255521_65536 : querySum sel valAt 2255521 65536=pairTotal2255521_65536 := pair_interval_join sel valAt 2255521 32768 32768 pairTotal2288289_32768 pairTotal2255521_32768 okpairTotal2288289_32768 okpairTotal2255521_32768
def pairTotal2189985_131072 := pairTotal2255521_65536+pairTotal2189985_65536
theorem okpairTotal2189985_131072 : querySum sel valAt 2189985 131072=pairTotal2189985_131072 := pair_interval_join sel valAt 2189985 65536 65536 pairTotal2255521_65536 pairTotal2189985_65536 okpairTotal2255521_65536 okpairTotal2189985_65536
def pairTotal2321057_8192 := qv545+qv544
theorem okpairTotal2321057_8192 : querySum sel valAt 2321057 8192=pairTotal2321057_8192 := pair_interval_join sel valAt 2321057 4096 4096 qv545 qv544 qc545 qc544
def pairTotal2329249_8192 := qv547+qv546
theorem okpairTotal2329249_8192 : querySum sel valAt 2329249 8192=pairTotal2329249_8192 := pair_interval_join sel valAt 2329249 4096 4096 qv547 qv546 qc547 qc546
def pairTotal2321057_16384 := pairTotal2329249_8192+pairTotal2321057_8192
theorem okpairTotal2321057_16384 : querySum sel valAt 2321057 16384=pairTotal2321057_16384 := pair_interval_join sel valAt 2321057 8192 8192 pairTotal2329249_8192 pairTotal2321057_8192 okpairTotal2329249_8192 okpairTotal2321057_8192
def pairTotal2337441_8192 := qv549+qv548
theorem okpairTotal2337441_8192 : querySum sel valAt 2337441 8192=pairTotal2337441_8192 := pair_interval_join sel valAt 2337441 4096 4096 qv549 qv548 qc549 qc548
def pairTotal2345633_8192 := qv551+qv550
theorem okpairTotal2345633_8192 : querySum sel valAt 2345633 8192=pairTotal2345633_8192 := pair_interval_join sel valAt 2345633 4096 4096 qv551 qv550 qc551 qc550
def pairTotal2337441_16384 := pairTotal2345633_8192+pairTotal2337441_8192
theorem okpairTotal2337441_16384 : querySum sel valAt 2337441 16384=pairTotal2337441_16384 := pair_interval_join sel valAt 2337441 8192 8192 pairTotal2345633_8192 pairTotal2337441_8192 okpairTotal2345633_8192 okpairTotal2337441_8192
def pairTotal2321057_32768 := pairTotal2337441_16384+pairTotal2321057_16384
theorem okpairTotal2321057_32768 : querySum sel valAt 2321057 32768=pairTotal2321057_32768 := pair_interval_join sel valAt 2321057 16384 16384 pairTotal2337441_16384 pairTotal2321057_16384 okpairTotal2337441_16384 okpairTotal2321057_16384
def pairTotal2353825_8192 := qv553+qv552
theorem okpairTotal2353825_8192 : querySum sel valAt 2353825 8192=pairTotal2353825_8192 := pair_interval_join sel valAt 2353825 4096 4096 qv553 qv552 qc553 qc552
def pairTotal2362017_8192 := qv555+qv554
theorem okpairTotal2362017_8192 : querySum sel valAt 2362017 8192=pairTotal2362017_8192 := pair_interval_join sel valAt 2362017 4096 4096 qv555 qv554 qc555 qc554
def pairTotal2353825_16384 := pairTotal2362017_8192+pairTotal2353825_8192
theorem okpairTotal2353825_16384 : querySum sel valAt 2353825 16384=pairTotal2353825_16384 := pair_interval_join sel valAt 2353825 8192 8192 pairTotal2362017_8192 pairTotal2353825_8192 okpairTotal2362017_8192 okpairTotal2353825_8192
def pairTotal2370209_8192 := qv557+qv556
theorem okpairTotal2370209_8192 : querySum sel valAt 2370209 8192=pairTotal2370209_8192 := pair_interval_join sel valAt 2370209 4096 4096 qv557 qv556 qc557 qc556
def pairTotal2378401_8192 := qv559+qv558
theorem okpairTotal2378401_8192 : querySum sel valAt 2378401 8192=pairTotal2378401_8192 := pair_interval_join sel valAt 2378401 4096 4096 qv559 qv558 qc559 qc558
def pairTotal2370209_16384 := pairTotal2378401_8192+pairTotal2370209_8192
theorem okpairTotal2370209_16384 : querySum sel valAt 2370209 16384=pairTotal2370209_16384 := pair_interval_join sel valAt 2370209 8192 8192 pairTotal2378401_8192 pairTotal2370209_8192 okpairTotal2378401_8192 okpairTotal2370209_8192
def pairTotal2353825_32768 := pairTotal2370209_16384+pairTotal2353825_16384
theorem okpairTotal2353825_32768 : querySum sel valAt 2353825 32768=pairTotal2353825_32768 := pair_interval_join sel valAt 2353825 16384 16384 pairTotal2370209_16384 pairTotal2353825_16384 okpairTotal2370209_16384 okpairTotal2353825_16384
def pairTotal2321057_65536 := pairTotal2353825_32768+pairTotal2321057_32768
theorem okpairTotal2321057_65536 : querySum sel valAt 2321057 65536=pairTotal2321057_65536 := pair_interval_join sel valAt 2321057 32768 32768 pairTotal2353825_32768 pairTotal2321057_32768 okpairTotal2353825_32768 okpairTotal2321057_32768
def pairTotal2386593_8192 := qv561+qv560
theorem okpairTotal2386593_8192 : querySum sel valAt 2386593 8192=pairTotal2386593_8192 := pair_interval_join sel valAt 2386593 4096 4096 qv561 qv560 qc561 qc560
def pairTotal2394785_8192 := qv563+qv562
theorem okpairTotal2394785_8192 : querySum sel valAt 2394785 8192=pairTotal2394785_8192 := pair_interval_join sel valAt 2394785 4096 4096 qv563 qv562 qc563 qc562
def pairTotal2386593_16384 := pairTotal2394785_8192+pairTotal2386593_8192
theorem okpairTotal2386593_16384 : querySum sel valAt 2386593 16384=pairTotal2386593_16384 := pair_interval_join sel valAt 2386593 8192 8192 pairTotal2394785_8192 pairTotal2386593_8192 okpairTotal2394785_8192 okpairTotal2386593_8192
def pairTotal2402977_8192 := qv565+qv564
theorem okpairTotal2402977_8192 : querySum sel valAt 2402977 8192=pairTotal2402977_8192 := pair_interval_join sel valAt 2402977 4096 4096 qv565 qv564 qc565 qc564
def pairTotal2411169_8192 := qv567+qv566
theorem okpairTotal2411169_8192 : querySum sel valAt 2411169 8192=pairTotal2411169_8192 := pair_interval_join sel valAt 2411169 4096 4096 qv567 qv566 qc567 qc566
def pairTotal2402977_16384 := pairTotal2411169_8192+pairTotal2402977_8192
theorem okpairTotal2402977_16384 : querySum sel valAt 2402977 16384=pairTotal2402977_16384 := pair_interval_join sel valAt 2402977 8192 8192 pairTotal2411169_8192 pairTotal2402977_8192 okpairTotal2411169_8192 okpairTotal2402977_8192
def pairTotal2386593_32768 := pairTotal2402977_16384+pairTotal2386593_16384
theorem okpairTotal2386593_32768 : querySum sel valAt 2386593 32768=pairTotal2386593_32768 := pair_interval_join sel valAt 2386593 16384 16384 pairTotal2402977_16384 pairTotal2386593_16384 okpairTotal2402977_16384 okpairTotal2386593_16384
def pairTotal2419361_8192 := qv569+qv568
theorem okpairTotal2419361_8192 : querySum sel valAt 2419361 8192=pairTotal2419361_8192 := pair_interval_join sel valAt 2419361 4096 4096 qv569 qv568 qc569 qc568
def pairTotal2427553_8192 := qv571+qv570
theorem okpairTotal2427553_8192 : querySum sel valAt 2427553 8192=pairTotal2427553_8192 := pair_interval_join sel valAt 2427553 4096 4096 qv571 qv570 qc571 qc570
def pairTotal2419361_16384 := pairTotal2427553_8192+pairTotal2419361_8192
theorem okpairTotal2419361_16384 : querySum sel valAt 2419361 16384=pairTotal2419361_16384 := pair_interval_join sel valAt 2419361 8192 8192 pairTotal2427553_8192 pairTotal2419361_8192 okpairTotal2427553_8192 okpairTotal2419361_8192
def pairTotal2435745_8192 := qv573+qv572
theorem okpairTotal2435745_8192 : querySum sel valAt 2435745 8192=pairTotal2435745_8192 := pair_interval_join sel valAt 2435745 4096 4096 qv573 qv572 qc573 qc572
def pairTotal2443937_8192 := qv575+qv574
theorem okpairTotal2443937_8192 : querySum sel valAt 2443937 8192=pairTotal2443937_8192 := pair_interval_join sel valAt 2443937 4096 4096 qv575 qv574 qc575 qc574
def pairTotal2435745_16384 := pairTotal2443937_8192+pairTotal2435745_8192
theorem okpairTotal2435745_16384 : querySum sel valAt 2435745 16384=pairTotal2435745_16384 := pair_interval_join sel valAt 2435745 8192 8192 pairTotal2443937_8192 pairTotal2435745_8192 okpairTotal2443937_8192 okpairTotal2435745_8192
def pairTotal2419361_32768 := pairTotal2435745_16384+pairTotal2419361_16384
theorem okpairTotal2419361_32768 : querySum sel valAt 2419361 32768=pairTotal2419361_32768 := pair_interval_join sel valAt 2419361 16384 16384 pairTotal2435745_16384 pairTotal2419361_16384 okpairTotal2435745_16384 okpairTotal2419361_16384
def pairTotal2386593_65536 := pairTotal2419361_32768+pairTotal2386593_32768
theorem okpairTotal2386593_65536 : querySum sel valAt 2386593 65536=pairTotal2386593_65536 := pair_interval_join sel valAt 2386593 32768 32768 pairTotal2419361_32768 pairTotal2386593_32768 okpairTotal2419361_32768 okpairTotal2386593_32768
def pairTotal2321057_131072 := pairTotal2386593_65536+pairTotal2321057_65536
theorem okpairTotal2321057_131072 : querySum sel valAt 2321057 131072=pairTotal2321057_131072 := pair_interval_join sel valAt 2321057 65536 65536 pairTotal2386593_65536 pairTotal2321057_65536 okpairTotal2386593_65536 okpairTotal2321057_65536
def pairTotal2189985_262144 := pairTotal2321057_131072+pairTotal2189985_131072
theorem okpairTotal2189985_262144 : querySum sel valAt 2189985 262144=pairTotal2189985_262144 := pair_interval_join sel valAt 2189985 131072 131072 pairTotal2321057_131072 pairTotal2189985_131072 okpairTotal2321057_131072 okpairTotal2189985_131072
def pairTotal2452129_8192 := qv577+qv576
theorem okpairTotal2452129_8192 : querySum sel valAt 2452129 8192=pairTotal2452129_8192 := pair_interval_join sel valAt 2452129 4096 4096 qv577 qv576 qc577 qc576
def pairTotal2460321_8192 := qv579+qv578
theorem okpairTotal2460321_8192 : querySum sel valAt 2460321 8192=pairTotal2460321_8192 := pair_interval_join sel valAt 2460321 4096 4096 qv579 qv578 qc579 qc578
def pairTotal2452129_16384 := pairTotal2460321_8192+pairTotal2452129_8192
theorem okpairTotal2452129_16384 : querySum sel valAt 2452129 16384=pairTotal2452129_16384 := pair_interval_join sel valAt 2452129 8192 8192 pairTotal2460321_8192 pairTotal2452129_8192 okpairTotal2460321_8192 okpairTotal2452129_8192
def pairTotal2468513_8192 := qv581+qv580
theorem okpairTotal2468513_8192 : querySum sel valAt 2468513 8192=pairTotal2468513_8192 := pair_interval_join sel valAt 2468513 4096 4096 qv581 qv580 qc581 qc580
def pairTotal2476705_8192 := qv583+qv582
theorem okpairTotal2476705_8192 : querySum sel valAt 2476705 8192=pairTotal2476705_8192 := pair_interval_join sel valAt 2476705 4096 4096 qv583 qv582 qc583 qc582
def pairTotal2468513_16384 := pairTotal2476705_8192+pairTotal2468513_8192
theorem okpairTotal2468513_16384 : querySum sel valAt 2468513 16384=pairTotal2468513_16384 := pair_interval_join sel valAt 2468513 8192 8192 pairTotal2476705_8192 pairTotal2468513_8192 okpairTotal2476705_8192 okpairTotal2468513_8192
def pairTotal2452129_32768 := pairTotal2468513_16384+pairTotal2452129_16384
theorem okpairTotal2452129_32768 : querySum sel valAt 2452129 32768=pairTotal2452129_32768 := pair_interval_join sel valAt 2452129 16384 16384 pairTotal2468513_16384 pairTotal2452129_16384 okpairTotal2468513_16384 okpairTotal2452129_16384
def pairTotal2484897_8192 := qv585+qv584
theorem okpairTotal2484897_8192 : querySum sel valAt 2484897 8192=pairTotal2484897_8192 := pair_interval_join sel valAt 2484897 4096 4096 qv585 qv584 qc585 qc584
def pairTotal2493089_8192 := qv587+qv586
theorem okpairTotal2493089_8192 : querySum sel valAt 2493089 8192=pairTotal2493089_8192 := pair_interval_join sel valAt 2493089 4096 4096 qv587 qv586 qc587 qc586
def pairTotal2484897_16384 := pairTotal2493089_8192+pairTotal2484897_8192
theorem okpairTotal2484897_16384 : querySum sel valAt 2484897 16384=pairTotal2484897_16384 := pair_interval_join sel valAt 2484897 8192 8192 pairTotal2493089_8192 pairTotal2484897_8192 okpairTotal2493089_8192 okpairTotal2484897_8192
def pairTotal2501281_8192 := qv589+qv588
theorem okpairTotal2501281_8192 : querySum sel valAt 2501281 8192=pairTotal2501281_8192 := pair_interval_join sel valAt 2501281 4096 4096 qv589 qv588 qc589 qc588
def pairTotal2509473_8192 := qv591+qv590
theorem okpairTotal2509473_8192 : querySum sel valAt 2509473 8192=pairTotal2509473_8192 := pair_interval_join sel valAt 2509473 4096 4096 qv591 qv590 qc591 qc590
def pairTotal2501281_16384 := pairTotal2509473_8192+pairTotal2501281_8192
theorem okpairTotal2501281_16384 : querySum sel valAt 2501281 16384=pairTotal2501281_16384 := pair_interval_join sel valAt 2501281 8192 8192 pairTotal2509473_8192 pairTotal2501281_8192 okpairTotal2509473_8192 okpairTotal2501281_8192
def pairTotal2484897_32768 := pairTotal2501281_16384+pairTotal2484897_16384
theorem okpairTotal2484897_32768 : querySum sel valAt 2484897 32768=pairTotal2484897_32768 := pair_interval_join sel valAt 2484897 16384 16384 pairTotal2501281_16384 pairTotal2484897_16384 okpairTotal2501281_16384 okpairTotal2484897_16384
def pairTotal2452129_65536 := pairTotal2484897_32768+pairTotal2452129_32768
theorem okpairTotal2452129_65536 : querySum sel valAt 2452129 65536=pairTotal2452129_65536 := pair_interval_join sel valAt 2452129 32768 32768 pairTotal2484897_32768 pairTotal2452129_32768 okpairTotal2484897_32768 okpairTotal2452129_32768
def pairTotal2517665_8192 := qv593+qv592
theorem okpairTotal2517665_8192 : querySum sel valAt 2517665 8192=pairTotal2517665_8192 := pair_interval_join sel valAt 2517665 4096 4096 qv593 qv592 qc593 qc592
def pairTotal2525857_8192 := qv595+qv594
theorem okpairTotal2525857_8192 : querySum sel valAt 2525857 8192=pairTotal2525857_8192 := pair_interval_join sel valAt 2525857 4096 4096 qv595 qv594 qc595 qc594
def pairTotal2517665_16384 := pairTotal2525857_8192+pairTotal2517665_8192
theorem okpairTotal2517665_16384 : querySum sel valAt 2517665 16384=pairTotal2517665_16384 := pair_interval_join sel valAt 2517665 8192 8192 pairTotal2525857_8192 pairTotal2517665_8192 okpairTotal2525857_8192 okpairTotal2517665_8192
def pairTotal2534049_8192 := qv597+qv596
theorem okpairTotal2534049_8192 : querySum sel valAt 2534049 8192=pairTotal2534049_8192 := pair_interval_join sel valAt 2534049 4096 4096 qv597 qv596 qc597 qc596
def pairTotal2542241_8192 := qv599+qv598
theorem okpairTotal2542241_8192 : querySum sel valAt 2542241 8192=pairTotal2542241_8192 := pair_interval_join sel valAt 2542241 4096 4096 qv599 qv598 qc599 qc598
def pairTotal2534049_16384 := pairTotal2542241_8192+pairTotal2534049_8192
theorem okpairTotal2534049_16384 : querySum sel valAt 2534049 16384=pairTotal2534049_16384 := pair_interval_join sel valAt 2534049 8192 8192 pairTotal2542241_8192 pairTotal2534049_8192 okpairTotal2542241_8192 okpairTotal2534049_8192
def pairTotal2517665_32768 := pairTotal2534049_16384+pairTotal2517665_16384
theorem okpairTotal2517665_32768 : querySum sel valAt 2517665 32768=pairTotal2517665_32768 := pair_interval_join sel valAt 2517665 16384 16384 pairTotal2534049_16384 pairTotal2517665_16384 okpairTotal2534049_16384 okpairTotal2517665_16384
def pairTotal2550433_8192 := qv601+qv600
theorem okpairTotal2550433_8192 : querySum sel valAt 2550433 8192=pairTotal2550433_8192 := pair_interval_join sel valAt 2550433 4096 4096 qv601 qv600 qc601 qc600
def pairTotal2558625_8192 := qv603+qv602
theorem okpairTotal2558625_8192 : querySum sel valAt 2558625 8192=pairTotal2558625_8192 := pair_interval_join sel valAt 2558625 4096 4096 qv603 qv602 qc603 qc602
def pairTotal2550433_16384 := pairTotal2558625_8192+pairTotal2550433_8192
theorem okpairTotal2550433_16384 : querySum sel valAt 2550433 16384=pairTotal2550433_16384 := pair_interval_join sel valAt 2550433 8192 8192 pairTotal2558625_8192 pairTotal2550433_8192 okpairTotal2558625_8192 okpairTotal2550433_8192
def pairTotal2566817_8192 := qv605+qv604
theorem okpairTotal2566817_8192 : querySum sel valAt 2566817 8192=pairTotal2566817_8192 := pair_interval_join sel valAt 2566817 4096 4096 qv605 qv604 qc605 qc604
def pairTotal2575009_8192 := qv607+qv606
theorem okpairTotal2575009_8192 : querySum sel valAt 2575009 8192=pairTotal2575009_8192 := pair_interval_join sel valAt 2575009 4096 4096 qv607 qv606 qc607 qc606
def pairTotal2566817_16384 := pairTotal2575009_8192+pairTotal2566817_8192
theorem okpairTotal2566817_16384 : querySum sel valAt 2566817 16384=pairTotal2566817_16384 := pair_interval_join sel valAt 2566817 8192 8192 pairTotal2575009_8192 pairTotal2566817_8192 okpairTotal2575009_8192 okpairTotal2566817_8192
def pairTotal2550433_32768 := pairTotal2566817_16384+pairTotal2550433_16384
theorem okpairTotal2550433_32768 : querySum sel valAt 2550433 32768=pairTotal2550433_32768 := pair_interval_join sel valAt 2550433 16384 16384 pairTotal2566817_16384 pairTotal2550433_16384 okpairTotal2566817_16384 okpairTotal2550433_16384
def pairTotal2517665_65536 := pairTotal2550433_32768+pairTotal2517665_32768
theorem okpairTotal2517665_65536 : querySum sel valAt 2517665 65536=pairTotal2517665_65536 := pair_interval_join sel valAt 2517665 32768 32768 pairTotal2550433_32768 pairTotal2517665_32768 okpairTotal2550433_32768 okpairTotal2517665_32768
def pairTotal2452129_131072 := pairTotal2517665_65536+pairTotal2452129_65536
theorem okpairTotal2452129_131072 : querySum sel valAt 2452129 131072=pairTotal2452129_131072 := pair_interval_join sel valAt 2452129 65536 65536 pairTotal2517665_65536 pairTotal2452129_65536 okpairTotal2517665_65536 okpairTotal2452129_65536
def pairTotal2583201_8192 := qv609+qv608
theorem okpairTotal2583201_8192 : querySum sel valAt 2583201 8192=pairTotal2583201_8192 := pair_interval_join sel valAt 2583201 4096 4096 qv609 qv608 qc609 qc608
def pairTotal2591393_8192 := qv611+qv610
theorem okpairTotal2591393_8192 : querySum sel valAt 2591393 8192=pairTotal2591393_8192 := pair_interval_join sel valAt 2591393 4096 4096 qv611 qv610 qc611 qc610
def pairTotal2583201_16384 := pairTotal2591393_8192+pairTotal2583201_8192
theorem okpairTotal2583201_16384 : querySum sel valAt 2583201 16384=pairTotal2583201_16384 := pair_interval_join sel valAt 2583201 8192 8192 pairTotal2591393_8192 pairTotal2583201_8192 okpairTotal2591393_8192 okpairTotal2583201_8192
def pairTotal2599585_8192 := qv613+qv612
theorem okpairTotal2599585_8192 : querySum sel valAt 2599585 8192=pairTotal2599585_8192 := pair_interval_join sel valAt 2599585 4096 4096 qv613 qv612 qc613 qc612
def pairTotal2607777_8192 := qv615+qv614
theorem okpairTotal2607777_8192 : querySum sel valAt 2607777 8192=pairTotal2607777_8192 := pair_interval_join sel valAt 2607777 4096 4096 qv615 qv614 qc615 qc614
def pairTotal2599585_16384 := pairTotal2607777_8192+pairTotal2599585_8192
theorem okpairTotal2599585_16384 : querySum sel valAt 2599585 16384=pairTotal2599585_16384 := pair_interval_join sel valAt 2599585 8192 8192 pairTotal2607777_8192 pairTotal2599585_8192 okpairTotal2607777_8192 okpairTotal2599585_8192
def pairTotal2583201_32768 := pairTotal2599585_16384+pairTotal2583201_16384
theorem okpairTotal2583201_32768 : querySum sel valAt 2583201 32768=pairTotal2583201_32768 := pair_interval_join sel valAt 2583201 16384 16384 pairTotal2599585_16384 pairTotal2583201_16384 okpairTotal2599585_16384 okpairTotal2583201_16384
def pairTotal2615969_8192 := qv617+qv616
theorem okpairTotal2615969_8192 : querySum sel valAt 2615969 8192=pairTotal2615969_8192 := pair_interval_join sel valAt 2615969 4096 4096 qv617 qv616 qc617 qc616
def pairTotal2624161_8192 := qv619+qv618
theorem okpairTotal2624161_8192 : querySum sel valAt 2624161 8192=pairTotal2624161_8192 := pair_interval_join sel valAt 2624161 4096 4096 qv619 qv618 qc619 qc618
def pairTotal2615969_16384 := pairTotal2624161_8192+pairTotal2615969_8192
theorem okpairTotal2615969_16384 : querySum sel valAt 2615969 16384=pairTotal2615969_16384 := pair_interval_join sel valAt 2615969 8192 8192 pairTotal2624161_8192 pairTotal2615969_8192 okpairTotal2624161_8192 okpairTotal2615969_8192
def pairTotal2632353_8192 := qv621+qv620
theorem okpairTotal2632353_8192 : querySum sel valAt 2632353 8192=pairTotal2632353_8192 := pair_interval_join sel valAt 2632353 4096 4096 qv621 qv620 qc621 qc620
def pairTotal2640545_8192 := qv623+qv622
theorem okpairTotal2640545_8192 : querySum sel valAt 2640545 8192=pairTotal2640545_8192 := pair_interval_join sel valAt 2640545 4096 4096 qv623 qv622 qc623 qc622
def pairTotal2632353_16384 := pairTotal2640545_8192+pairTotal2632353_8192
theorem okpairTotal2632353_16384 : querySum sel valAt 2632353 16384=pairTotal2632353_16384 := pair_interval_join sel valAt 2632353 8192 8192 pairTotal2640545_8192 pairTotal2632353_8192 okpairTotal2640545_8192 okpairTotal2632353_8192
def pairTotal2615969_32768 := pairTotal2632353_16384+pairTotal2615969_16384
theorem okpairTotal2615969_32768 : querySum sel valAt 2615969 32768=pairTotal2615969_32768 := pair_interval_join sel valAt 2615969 16384 16384 pairTotal2632353_16384 pairTotal2615969_16384 okpairTotal2632353_16384 okpairTotal2615969_16384
def pairTotal2583201_65536 := pairTotal2615969_32768+pairTotal2583201_32768
theorem okpairTotal2583201_65536 : querySum sel valAt 2583201 65536=pairTotal2583201_65536 := pair_interval_join sel valAt 2583201 32768 32768 pairTotal2615969_32768 pairTotal2583201_32768 okpairTotal2615969_32768 okpairTotal2583201_32768
def pairTotal2648737_8192 := qv625+qv624
theorem okpairTotal2648737_8192 : querySum sel valAt 2648737 8192=pairTotal2648737_8192 := pair_interval_join sel valAt 2648737 4096 4096 qv625 qv624 qc625 qc624
def pairTotal2656929_8192 := qv627+qv626
theorem okpairTotal2656929_8192 : querySum sel valAt 2656929 8192=pairTotal2656929_8192 := pair_interval_join sel valAt 2656929 4096 4096 qv627 qv626 qc627 qc626
def pairTotal2648737_16384 := pairTotal2656929_8192+pairTotal2648737_8192
theorem okpairTotal2648737_16384 : querySum sel valAt 2648737 16384=pairTotal2648737_16384 := pair_interval_join sel valAt 2648737 8192 8192 pairTotal2656929_8192 pairTotal2648737_8192 okpairTotal2656929_8192 okpairTotal2648737_8192
def pairTotal2665121_8192 := qv629+qv628
theorem okpairTotal2665121_8192 : querySum sel valAt 2665121 8192=pairTotal2665121_8192 := pair_interval_join sel valAt 2665121 4096 4096 qv629 qv628 qc629 qc628
def pairTotal2673313_8192 := qv631+qv630
theorem okpairTotal2673313_8192 : querySum sel valAt 2673313 8192=pairTotal2673313_8192 := pair_interval_join sel valAt 2673313 4096 4096 qv631 qv630 qc631 qc630
def pairTotal2665121_16384 := pairTotal2673313_8192+pairTotal2665121_8192
theorem okpairTotal2665121_16384 : querySum sel valAt 2665121 16384=pairTotal2665121_16384 := pair_interval_join sel valAt 2665121 8192 8192 pairTotal2673313_8192 pairTotal2665121_8192 okpairTotal2673313_8192 okpairTotal2665121_8192
def pairTotal2648737_32768 := pairTotal2665121_16384+pairTotal2648737_16384
theorem okpairTotal2648737_32768 : querySum sel valAt 2648737 32768=pairTotal2648737_32768 := pair_interval_join sel valAt 2648737 16384 16384 pairTotal2665121_16384 pairTotal2648737_16384 okpairTotal2665121_16384 okpairTotal2648737_16384
def pairTotal2681505_8192 := qv633+qv632
theorem okpairTotal2681505_8192 : querySum sel valAt 2681505 8192=pairTotal2681505_8192 := pair_interval_join sel valAt 2681505 4096 4096 qv633 qv632 qc633 qc632
def pairTotal2689697_8192 := qv635+qv634
theorem okpairTotal2689697_8192 : querySum sel valAt 2689697 8192=pairTotal2689697_8192 := pair_interval_join sel valAt 2689697 4096 4096 qv635 qv634 qc635 qc634
def pairTotal2681505_16384 := pairTotal2689697_8192+pairTotal2681505_8192
theorem okpairTotal2681505_16384 : querySum sel valAt 2681505 16384=pairTotal2681505_16384 := pair_interval_join sel valAt 2681505 8192 8192 pairTotal2689697_8192 pairTotal2681505_8192 okpairTotal2689697_8192 okpairTotal2681505_8192
def pairTotal2697889_8192 := qv637+qv636
theorem okpairTotal2697889_8192 : querySum sel valAt 2697889 8192=pairTotal2697889_8192 := pair_interval_join sel valAt 2697889 4096 4096 qv637 qv636 qc637 qc636
def pairTotal2706081_8192 := qv639+qv638
theorem okpairTotal2706081_8192 : querySum sel valAt 2706081 8192=pairTotal2706081_8192 := pair_interval_join sel valAt 2706081 4096 4096 qv639 qv638 qc639 qc638
def pairTotal2697889_16384 := pairTotal2706081_8192+pairTotal2697889_8192
theorem okpairTotal2697889_16384 : querySum sel valAt 2697889 16384=pairTotal2697889_16384 := pair_interval_join sel valAt 2697889 8192 8192 pairTotal2706081_8192 pairTotal2697889_8192 okpairTotal2706081_8192 okpairTotal2697889_8192
def pairTotal2681505_32768 := pairTotal2697889_16384+pairTotal2681505_16384
theorem okpairTotal2681505_32768 : querySum sel valAt 2681505 32768=pairTotal2681505_32768 := pair_interval_join sel valAt 2681505 16384 16384 pairTotal2697889_16384 pairTotal2681505_16384 okpairTotal2697889_16384 okpairTotal2681505_16384
def pairTotal2648737_65536 := pairTotal2681505_32768+pairTotal2648737_32768
theorem okpairTotal2648737_65536 : querySum sel valAt 2648737 65536=pairTotal2648737_65536 := pair_interval_join sel valAt 2648737 32768 32768 pairTotal2681505_32768 pairTotal2648737_32768 okpairTotal2681505_32768 okpairTotal2648737_32768
def pairTotal2583201_131072 := pairTotal2648737_65536+pairTotal2583201_65536
theorem okpairTotal2583201_131072 : querySum sel valAt 2583201 131072=pairTotal2583201_131072 := pair_interval_join sel valAt 2583201 65536 65536 pairTotal2648737_65536 pairTotal2583201_65536 okpairTotal2648737_65536 okpairTotal2583201_65536
def pairTotal2452129_262144 := pairTotal2583201_131072+pairTotal2452129_131072
theorem okpairTotal2452129_262144 : querySum sel valAt 2452129 262144=pairTotal2452129_262144 := pair_interval_join sel valAt 2452129 131072 131072 pairTotal2583201_131072 pairTotal2452129_131072 okpairTotal2583201_131072 okpairTotal2452129_131072
def pairTotal2189985_524288 := pairTotal2452129_262144+pairTotal2189985_262144
theorem okpairTotal2189985_524288 : querySum sel valAt 2189985 524288=pairTotal2189985_524288 := pair_interval_join sel valAt 2189985 262144 262144 pairTotal2452129_262144 pairTotal2189985_262144 okpairTotal2452129_262144 okpairTotal2189985_262144
end FiroozCount.WordCert14
