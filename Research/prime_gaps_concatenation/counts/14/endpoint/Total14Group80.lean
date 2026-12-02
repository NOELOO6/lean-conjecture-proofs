import PairGroups
import Word14Q80
import Word14Q81
import Word14Q82
import Word14Q83
import Word14Q84
import Word14Q85
import Word14Q86
import Word14Q87
import Word14Q88
import Word14Q89
import Word14Q90
import Word14Q91
import Word14Q92
import Word14Q93
import Word14Q94
import Word14Q95
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal2714273_8192 := qv641+qv640
theorem okpairTotal2714273_8192 : querySum sel valAt 2714273 8192=pairTotal2714273_8192 := pair_interval_join sel valAt 2714273 4096 4096 qv641 qv640 qc641 qc640
def pairTotal2722465_8192 := qv643+qv642
theorem okpairTotal2722465_8192 : querySum sel valAt 2722465 8192=pairTotal2722465_8192 := pair_interval_join sel valAt 2722465 4096 4096 qv643 qv642 qc643 qc642
def pairTotal2714273_16384 := pairTotal2722465_8192+pairTotal2714273_8192
theorem okpairTotal2714273_16384 : querySum sel valAt 2714273 16384=pairTotal2714273_16384 := pair_interval_join sel valAt 2714273 8192 8192 pairTotal2722465_8192 pairTotal2714273_8192 okpairTotal2722465_8192 okpairTotal2714273_8192
def pairTotal2730657_8192 := qv645+qv644
theorem okpairTotal2730657_8192 : querySum sel valAt 2730657 8192=pairTotal2730657_8192 := pair_interval_join sel valAt 2730657 4096 4096 qv645 qv644 qc645 qc644
def pairTotal2738849_8192 := qv647+qv646
theorem okpairTotal2738849_8192 : querySum sel valAt 2738849 8192=pairTotal2738849_8192 := pair_interval_join sel valAt 2738849 4096 4096 qv647 qv646 qc647 qc646
def pairTotal2730657_16384 := pairTotal2738849_8192+pairTotal2730657_8192
theorem okpairTotal2730657_16384 : querySum sel valAt 2730657 16384=pairTotal2730657_16384 := pair_interval_join sel valAt 2730657 8192 8192 pairTotal2738849_8192 pairTotal2730657_8192 okpairTotal2738849_8192 okpairTotal2730657_8192
def pairTotal2714273_32768 := pairTotal2730657_16384+pairTotal2714273_16384
theorem okpairTotal2714273_32768 : querySum sel valAt 2714273 32768=pairTotal2714273_32768 := pair_interval_join sel valAt 2714273 16384 16384 pairTotal2730657_16384 pairTotal2714273_16384 okpairTotal2730657_16384 okpairTotal2714273_16384
def pairTotal2747041_8192 := qv649+qv648
theorem okpairTotal2747041_8192 : querySum sel valAt 2747041 8192=pairTotal2747041_8192 := pair_interval_join sel valAt 2747041 4096 4096 qv649 qv648 qc649 qc648
def pairTotal2755233_8192 := qv651+qv650
theorem okpairTotal2755233_8192 : querySum sel valAt 2755233 8192=pairTotal2755233_8192 := pair_interval_join sel valAt 2755233 4096 4096 qv651 qv650 qc651 qc650
def pairTotal2747041_16384 := pairTotal2755233_8192+pairTotal2747041_8192
theorem okpairTotal2747041_16384 : querySum sel valAt 2747041 16384=pairTotal2747041_16384 := pair_interval_join sel valAt 2747041 8192 8192 pairTotal2755233_8192 pairTotal2747041_8192 okpairTotal2755233_8192 okpairTotal2747041_8192
def pairTotal2763425_8192 := qv653+qv652
theorem okpairTotal2763425_8192 : querySum sel valAt 2763425 8192=pairTotal2763425_8192 := pair_interval_join sel valAt 2763425 4096 4096 qv653 qv652 qc653 qc652
def pairTotal2771617_8192 := qv655+qv654
theorem okpairTotal2771617_8192 : querySum sel valAt 2771617 8192=pairTotal2771617_8192 := pair_interval_join sel valAt 2771617 4096 4096 qv655 qv654 qc655 qc654
def pairTotal2763425_16384 := pairTotal2771617_8192+pairTotal2763425_8192
theorem okpairTotal2763425_16384 : querySum sel valAt 2763425 16384=pairTotal2763425_16384 := pair_interval_join sel valAt 2763425 8192 8192 pairTotal2771617_8192 pairTotal2763425_8192 okpairTotal2771617_8192 okpairTotal2763425_8192
def pairTotal2747041_32768 := pairTotal2763425_16384+pairTotal2747041_16384
theorem okpairTotal2747041_32768 : querySum sel valAt 2747041 32768=pairTotal2747041_32768 := pair_interval_join sel valAt 2747041 16384 16384 pairTotal2763425_16384 pairTotal2747041_16384 okpairTotal2763425_16384 okpairTotal2747041_16384
def pairTotal2714273_65536 := pairTotal2747041_32768+pairTotal2714273_32768
theorem okpairTotal2714273_65536 : querySum sel valAt 2714273 65536=pairTotal2714273_65536 := pair_interval_join sel valAt 2714273 32768 32768 pairTotal2747041_32768 pairTotal2714273_32768 okpairTotal2747041_32768 okpairTotal2714273_32768
def pairTotal2779809_8192 := qv657+qv656
theorem okpairTotal2779809_8192 : querySum sel valAt 2779809 8192=pairTotal2779809_8192 := pair_interval_join sel valAt 2779809 4096 4096 qv657 qv656 qc657 qc656
def pairTotal2788001_8192 := qv659+qv658
theorem okpairTotal2788001_8192 : querySum sel valAt 2788001 8192=pairTotal2788001_8192 := pair_interval_join sel valAt 2788001 4096 4096 qv659 qv658 qc659 qc658
def pairTotal2779809_16384 := pairTotal2788001_8192+pairTotal2779809_8192
theorem okpairTotal2779809_16384 : querySum sel valAt 2779809 16384=pairTotal2779809_16384 := pair_interval_join sel valAt 2779809 8192 8192 pairTotal2788001_8192 pairTotal2779809_8192 okpairTotal2788001_8192 okpairTotal2779809_8192
def pairTotal2796193_8192 := qv661+qv660
theorem okpairTotal2796193_8192 : querySum sel valAt 2796193 8192=pairTotal2796193_8192 := pair_interval_join sel valAt 2796193 4096 4096 qv661 qv660 qc661 qc660
def pairTotal2804385_8192 := qv663+qv662
theorem okpairTotal2804385_8192 : querySum sel valAt 2804385 8192=pairTotal2804385_8192 := pair_interval_join sel valAt 2804385 4096 4096 qv663 qv662 qc663 qc662
def pairTotal2796193_16384 := pairTotal2804385_8192+pairTotal2796193_8192
theorem okpairTotal2796193_16384 : querySum sel valAt 2796193 16384=pairTotal2796193_16384 := pair_interval_join sel valAt 2796193 8192 8192 pairTotal2804385_8192 pairTotal2796193_8192 okpairTotal2804385_8192 okpairTotal2796193_8192
def pairTotal2779809_32768 := pairTotal2796193_16384+pairTotal2779809_16384
theorem okpairTotal2779809_32768 : querySum sel valAt 2779809 32768=pairTotal2779809_32768 := pair_interval_join sel valAt 2779809 16384 16384 pairTotal2796193_16384 pairTotal2779809_16384 okpairTotal2796193_16384 okpairTotal2779809_16384
def pairTotal2812577_8192 := qv665+qv664
theorem okpairTotal2812577_8192 : querySum sel valAt 2812577 8192=pairTotal2812577_8192 := pair_interval_join sel valAt 2812577 4096 4096 qv665 qv664 qc665 qc664
def pairTotal2820769_8192 := qv667+qv666
theorem okpairTotal2820769_8192 : querySum sel valAt 2820769 8192=pairTotal2820769_8192 := pair_interval_join sel valAt 2820769 4096 4096 qv667 qv666 qc667 qc666
def pairTotal2812577_16384 := pairTotal2820769_8192+pairTotal2812577_8192
theorem okpairTotal2812577_16384 : querySum sel valAt 2812577 16384=pairTotal2812577_16384 := pair_interval_join sel valAt 2812577 8192 8192 pairTotal2820769_8192 pairTotal2812577_8192 okpairTotal2820769_8192 okpairTotal2812577_8192
def pairTotal2828961_8192 := qv669+qv668
theorem okpairTotal2828961_8192 : querySum sel valAt 2828961 8192=pairTotal2828961_8192 := pair_interval_join sel valAt 2828961 4096 4096 qv669 qv668 qc669 qc668
def pairTotal2837153_8192 := qv671+qv670
theorem okpairTotal2837153_8192 : querySum sel valAt 2837153 8192=pairTotal2837153_8192 := pair_interval_join sel valAt 2837153 4096 4096 qv671 qv670 qc671 qc670
def pairTotal2828961_16384 := pairTotal2837153_8192+pairTotal2828961_8192
theorem okpairTotal2828961_16384 : querySum sel valAt 2828961 16384=pairTotal2828961_16384 := pair_interval_join sel valAt 2828961 8192 8192 pairTotal2837153_8192 pairTotal2828961_8192 okpairTotal2837153_8192 okpairTotal2828961_8192
def pairTotal2812577_32768 := pairTotal2828961_16384+pairTotal2812577_16384
theorem okpairTotal2812577_32768 : querySum sel valAt 2812577 32768=pairTotal2812577_32768 := pair_interval_join sel valAt 2812577 16384 16384 pairTotal2828961_16384 pairTotal2812577_16384 okpairTotal2828961_16384 okpairTotal2812577_16384
def pairTotal2779809_65536 := pairTotal2812577_32768+pairTotal2779809_32768
theorem okpairTotal2779809_65536 : querySum sel valAt 2779809 65536=pairTotal2779809_65536 := pair_interval_join sel valAt 2779809 32768 32768 pairTotal2812577_32768 pairTotal2779809_32768 okpairTotal2812577_32768 okpairTotal2779809_32768
def pairTotal2714273_131072 := pairTotal2779809_65536+pairTotal2714273_65536
theorem okpairTotal2714273_131072 : querySum sel valAt 2714273 131072=pairTotal2714273_131072 := pair_interval_join sel valAt 2714273 65536 65536 pairTotal2779809_65536 pairTotal2714273_65536 okpairTotal2779809_65536 okpairTotal2714273_65536
def pairTotal2845345_8192 := qv673+qv672
theorem okpairTotal2845345_8192 : querySum sel valAt 2845345 8192=pairTotal2845345_8192 := pair_interval_join sel valAt 2845345 4096 4096 qv673 qv672 qc673 qc672
def pairTotal2853537_8192 := qv675+qv674
theorem okpairTotal2853537_8192 : querySum sel valAt 2853537 8192=pairTotal2853537_8192 := pair_interval_join sel valAt 2853537 4096 4096 qv675 qv674 qc675 qc674
def pairTotal2845345_16384 := pairTotal2853537_8192+pairTotal2845345_8192
theorem okpairTotal2845345_16384 : querySum sel valAt 2845345 16384=pairTotal2845345_16384 := pair_interval_join sel valAt 2845345 8192 8192 pairTotal2853537_8192 pairTotal2845345_8192 okpairTotal2853537_8192 okpairTotal2845345_8192
def pairTotal2861729_8192 := qv677+qv676
theorem okpairTotal2861729_8192 : querySum sel valAt 2861729 8192=pairTotal2861729_8192 := pair_interval_join sel valAt 2861729 4096 4096 qv677 qv676 qc677 qc676
def pairTotal2869921_8192 := qv679+qv678
theorem okpairTotal2869921_8192 : querySum sel valAt 2869921 8192=pairTotal2869921_8192 := pair_interval_join sel valAt 2869921 4096 4096 qv679 qv678 qc679 qc678
def pairTotal2861729_16384 := pairTotal2869921_8192+pairTotal2861729_8192
theorem okpairTotal2861729_16384 : querySum sel valAt 2861729 16384=pairTotal2861729_16384 := pair_interval_join sel valAt 2861729 8192 8192 pairTotal2869921_8192 pairTotal2861729_8192 okpairTotal2869921_8192 okpairTotal2861729_8192
def pairTotal2845345_32768 := pairTotal2861729_16384+pairTotal2845345_16384
theorem okpairTotal2845345_32768 : querySum sel valAt 2845345 32768=pairTotal2845345_32768 := pair_interval_join sel valAt 2845345 16384 16384 pairTotal2861729_16384 pairTotal2845345_16384 okpairTotal2861729_16384 okpairTotal2845345_16384
def pairTotal2878113_8192 := qv681+qv680
theorem okpairTotal2878113_8192 : querySum sel valAt 2878113 8192=pairTotal2878113_8192 := pair_interval_join sel valAt 2878113 4096 4096 qv681 qv680 qc681 qc680
def pairTotal2886305_8192 := qv683+qv682
theorem okpairTotal2886305_8192 : querySum sel valAt 2886305 8192=pairTotal2886305_8192 := pair_interval_join sel valAt 2886305 4096 4096 qv683 qv682 qc683 qc682
def pairTotal2878113_16384 := pairTotal2886305_8192+pairTotal2878113_8192
theorem okpairTotal2878113_16384 : querySum sel valAt 2878113 16384=pairTotal2878113_16384 := pair_interval_join sel valAt 2878113 8192 8192 pairTotal2886305_8192 pairTotal2878113_8192 okpairTotal2886305_8192 okpairTotal2878113_8192
def pairTotal2894497_8192 := qv685+qv684
theorem okpairTotal2894497_8192 : querySum sel valAt 2894497 8192=pairTotal2894497_8192 := pair_interval_join sel valAt 2894497 4096 4096 qv685 qv684 qc685 qc684
def pairTotal2902689_8192 := qv687+qv686
theorem okpairTotal2902689_8192 : querySum sel valAt 2902689 8192=pairTotal2902689_8192 := pair_interval_join sel valAt 2902689 4096 4096 qv687 qv686 qc687 qc686
def pairTotal2894497_16384 := pairTotal2902689_8192+pairTotal2894497_8192
theorem okpairTotal2894497_16384 : querySum sel valAt 2894497 16384=pairTotal2894497_16384 := pair_interval_join sel valAt 2894497 8192 8192 pairTotal2902689_8192 pairTotal2894497_8192 okpairTotal2902689_8192 okpairTotal2894497_8192
def pairTotal2878113_32768 := pairTotal2894497_16384+pairTotal2878113_16384
theorem okpairTotal2878113_32768 : querySum sel valAt 2878113 32768=pairTotal2878113_32768 := pair_interval_join sel valAt 2878113 16384 16384 pairTotal2894497_16384 pairTotal2878113_16384 okpairTotal2894497_16384 okpairTotal2878113_16384
def pairTotal2845345_65536 := pairTotal2878113_32768+pairTotal2845345_32768
theorem okpairTotal2845345_65536 : querySum sel valAt 2845345 65536=pairTotal2845345_65536 := pair_interval_join sel valAt 2845345 32768 32768 pairTotal2878113_32768 pairTotal2845345_32768 okpairTotal2878113_32768 okpairTotal2845345_32768
def pairTotal2910881_8192 := qv689+qv688
theorem okpairTotal2910881_8192 : querySum sel valAt 2910881 8192=pairTotal2910881_8192 := pair_interval_join sel valAt 2910881 4096 4096 qv689 qv688 qc689 qc688
def pairTotal2919073_8192 := qv691+qv690
theorem okpairTotal2919073_8192 : querySum sel valAt 2919073 8192=pairTotal2919073_8192 := pair_interval_join sel valAt 2919073 4096 4096 qv691 qv690 qc691 qc690
def pairTotal2910881_16384 := pairTotal2919073_8192+pairTotal2910881_8192
theorem okpairTotal2910881_16384 : querySum sel valAt 2910881 16384=pairTotal2910881_16384 := pair_interval_join sel valAt 2910881 8192 8192 pairTotal2919073_8192 pairTotal2910881_8192 okpairTotal2919073_8192 okpairTotal2910881_8192
def pairTotal2927265_8192 := qv693+qv692
theorem okpairTotal2927265_8192 : querySum sel valAt 2927265 8192=pairTotal2927265_8192 := pair_interval_join sel valAt 2927265 4096 4096 qv693 qv692 qc693 qc692
def pairTotal2935457_8192 := qv695+qv694
theorem okpairTotal2935457_8192 : querySum sel valAt 2935457 8192=pairTotal2935457_8192 := pair_interval_join sel valAt 2935457 4096 4096 qv695 qv694 qc695 qc694
def pairTotal2927265_16384 := pairTotal2935457_8192+pairTotal2927265_8192
theorem okpairTotal2927265_16384 : querySum sel valAt 2927265 16384=pairTotal2927265_16384 := pair_interval_join sel valAt 2927265 8192 8192 pairTotal2935457_8192 pairTotal2927265_8192 okpairTotal2935457_8192 okpairTotal2927265_8192
def pairTotal2910881_32768 := pairTotal2927265_16384+pairTotal2910881_16384
theorem okpairTotal2910881_32768 : querySum sel valAt 2910881 32768=pairTotal2910881_32768 := pair_interval_join sel valAt 2910881 16384 16384 pairTotal2927265_16384 pairTotal2910881_16384 okpairTotal2927265_16384 okpairTotal2910881_16384
def pairTotal2943649_8192 := qv697+qv696
theorem okpairTotal2943649_8192 : querySum sel valAt 2943649 8192=pairTotal2943649_8192 := pair_interval_join sel valAt 2943649 4096 4096 qv697 qv696 qc697 qc696
def pairTotal2951841_8192 := qv699+qv698
theorem okpairTotal2951841_8192 : querySum sel valAt 2951841 8192=pairTotal2951841_8192 := pair_interval_join sel valAt 2951841 4096 4096 qv699 qv698 qc699 qc698
def pairTotal2943649_16384 := pairTotal2951841_8192+pairTotal2943649_8192
theorem okpairTotal2943649_16384 : querySum sel valAt 2943649 16384=pairTotal2943649_16384 := pair_interval_join sel valAt 2943649 8192 8192 pairTotal2951841_8192 pairTotal2943649_8192 okpairTotal2951841_8192 okpairTotal2943649_8192
def pairTotal2960033_8192 := qv701+qv700
theorem okpairTotal2960033_8192 : querySum sel valAt 2960033 8192=pairTotal2960033_8192 := pair_interval_join sel valAt 2960033 4096 4096 qv701 qv700 qc701 qc700
def pairTotal2968225_8192 := qv703+qv702
theorem okpairTotal2968225_8192 : querySum sel valAt 2968225 8192=pairTotal2968225_8192 := pair_interval_join sel valAt 2968225 4096 4096 qv703 qv702 qc703 qc702
def pairTotal2960033_16384 := pairTotal2968225_8192+pairTotal2960033_8192
theorem okpairTotal2960033_16384 : querySum sel valAt 2960033 16384=pairTotal2960033_16384 := pair_interval_join sel valAt 2960033 8192 8192 pairTotal2968225_8192 pairTotal2960033_8192 okpairTotal2968225_8192 okpairTotal2960033_8192
def pairTotal2943649_32768 := pairTotal2960033_16384+pairTotal2943649_16384
theorem okpairTotal2943649_32768 : querySum sel valAt 2943649 32768=pairTotal2943649_32768 := pair_interval_join sel valAt 2943649 16384 16384 pairTotal2960033_16384 pairTotal2943649_16384 okpairTotal2960033_16384 okpairTotal2943649_16384
def pairTotal2910881_65536 := pairTotal2943649_32768+pairTotal2910881_32768
theorem okpairTotal2910881_65536 : querySum sel valAt 2910881 65536=pairTotal2910881_65536 := pair_interval_join sel valAt 2910881 32768 32768 pairTotal2943649_32768 pairTotal2910881_32768 okpairTotal2943649_32768 okpairTotal2910881_32768
def pairTotal2845345_131072 := pairTotal2910881_65536+pairTotal2845345_65536
theorem okpairTotal2845345_131072 : querySum sel valAt 2845345 131072=pairTotal2845345_131072 := pair_interval_join sel valAt 2845345 65536 65536 pairTotal2910881_65536 pairTotal2845345_65536 okpairTotal2910881_65536 okpairTotal2845345_65536
def pairTotal2714273_262144 := pairTotal2845345_131072+pairTotal2714273_131072
theorem okpairTotal2714273_262144 : querySum sel valAt 2714273 262144=pairTotal2714273_262144 := pair_interval_join sel valAt 2714273 131072 131072 pairTotal2845345_131072 pairTotal2714273_131072 okpairTotal2845345_131072 okpairTotal2714273_131072
def pairTotal2976417_8192 := qv705+qv704
theorem okpairTotal2976417_8192 : querySum sel valAt 2976417 8192=pairTotal2976417_8192 := pair_interval_join sel valAt 2976417 4096 4096 qv705 qv704 qc705 qc704
def pairTotal2984609_8192 := qv707+qv706
theorem okpairTotal2984609_8192 : querySum sel valAt 2984609 8192=pairTotal2984609_8192 := pair_interval_join sel valAt 2984609 4096 4096 qv707 qv706 qc707 qc706
def pairTotal2976417_16384 := pairTotal2984609_8192+pairTotal2976417_8192
theorem okpairTotal2976417_16384 : querySum sel valAt 2976417 16384=pairTotal2976417_16384 := pair_interval_join sel valAt 2976417 8192 8192 pairTotal2984609_8192 pairTotal2976417_8192 okpairTotal2984609_8192 okpairTotal2976417_8192
def pairTotal2992801_8192 := qv709+qv708
theorem okpairTotal2992801_8192 : querySum sel valAt 2992801 8192=pairTotal2992801_8192 := pair_interval_join sel valAt 2992801 4096 4096 qv709 qv708 qc709 qc708
def pairTotal3000993_8192 := qv711+qv710
theorem okpairTotal3000993_8192 : querySum sel valAt 3000993 8192=pairTotal3000993_8192 := pair_interval_join sel valAt 3000993 4096 4096 qv711 qv710 qc711 qc710
def pairTotal2992801_16384 := pairTotal3000993_8192+pairTotal2992801_8192
theorem okpairTotal2992801_16384 : querySum sel valAt 2992801 16384=pairTotal2992801_16384 := pair_interval_join sel valAt 2992801 8192 8192 pairTotal3000993_8192 pairTotal2992801_8192 okpairTotal3000993_8192 okpairTotal2992801_8192
def pairTotal2976417_32768 := pairTotal2992801_16384+pairTotal2976417_16384
theorem okpairTotal2976417_32768 : querySum sel valAt 2976417 32768=pairTotal2976417_32768 := pair_interval_join sel valAt 2976417 16384 16384 pairTotal2992801_16384 pairTotal2976417_16384 okpairTotal2992801_16384 okpairTotal2976417_16384
def pairTotal3009185_8192 := qv713+qv712
theorem okpairTotal3009185_8192 : querySum sel valAt 3009185 8192=pairTotal3009185_8192 := pair_interval_join sel valAt 3009185 4096 4096 qv713 qv712 qc713 qc712
def pairTotal3017377_8192 := qv715+qv714
theorem okpairTotal3017377_8192 : querySum sel valAt 3017377 8192=pairTotal3017377_8192 := pair_interval_join sel valAt 3017377 4096 4096 qv715 qv714 qc715 qc714
def pairTotal3009185_16384 := pairTotal3017377_8192+pairTotal3009185_8192
theorem okpairTotal3009185_16384 : querySum sel valAt 3009185 16384=pairTotal3009185_16384 := pair_interval_join sel valAt 3009185 8192 8192 pairTotal3017377_8192 pairTotal3009185_8192 okpairTotal3017377_8192 okpairTotal3009185_8192
def pairTotal3025569_8192 := qv717+qv716
theorem okpairTotal3025569_8192 : querySum sel valAt 3025569 8192=pairTotal3025569_8192 := pair_interval_join sel valAt 3025569 4096 4096 qv717 qv716 qc717 qc716
def pairTotal3033761_8192 := qv719+qv718
theorem okpairTotal3033761_8192 : querySum sel valAt 3033761 8192=pairTotal3033761_8192 := pair_interval_join sel valAt 3033761 4096 4096 qv719 qv718 qc719 qc718
def pairTotal3025569_16384 := pairTotal3033761_8192+pairTotal3025569_8192
theorem okpairTotal3025569_16384 : querySum sel valAt 3025569 16384=pairTotal3025569_16384 := pair_interval_join sel valAt 3025569 8192 8192 pairTotal3033761_8192 pairTotal3025569_8192 okpairTotal3033761_8192 okpairTotal3025569_8192
def pairTotal3009185_32768 := pairTotal3025569_16384+pairTotal3009185_16384
theorem okpairTotal3009185_32768 : querySum sel valAt 3009185 32768=pairTotal3009185_32768 := pair_interval_join sel valAt 3009185 16384 16384 pairTotal3025569_16384 pairTotal3009185_16384 okpairTotal3025569_16384 okpairTotal3009185_16384
def pairTotal2976417_65536 := pairTotal3009185_32768+pairTotal2976417_32768
theorem okpairTotal2976417_65536 : querySum sel valAt 2976417 65536=pairTotal2976417_65536 := pair_interval_join sel valAt 2976417 32768 32768 pairTotal3009185_32768 pairTotal2976417_32768 okpairTotal3009185_32768 okpairTotal2976417_32768
def pairTotal3041953_8192 := qv721+qv720
theorem okpairTotal3041953_8192 : querySum sel valAt 3041953 8192=pairTotal3041953_8192 := pair_interval_join sel valAt 3041953 4096 4096 qv721 qv720 qc721 qc720
def pairTotal3050145_8192 := qv723+qv722
theorem okpairTotal3050145_8192 : querySum sel valAt 3050145 8192=pairTotal3050145_8192 := pair_interval_join sel valAt 3050145 4096 4096 qv723 qv722 qc723 qc722
def pairTotal3041953_16384 := pairTotal3050145_8192+pairTotal3041953_8192
theorem okpairTotal3041953_16384 : querySum sel valAt 3041953 16384=pairTotal3041953_16384 := pair_interval_join sel valAt 3041953 8192 8192 pairTotal3050145_8192 pairTotal3041953_8192 okpairTotal3050145_8192 okpairTotal3041953_8192
def pairTotal3058337_8192 := qv725+qv724
theorem okpairTotal3058337_8192 : querySum sel valAt 3058337 8192=pairTotal3058337_8192 := pair_interval_join sel valAt 3058337 4096 4096 qv725 qv724 qc725 qc724
def pairTotal3066529_8192 := qv727+qv726
theorem okpairTotal3066529_8192 : querySum sel valAt 3066529 8192=pairTotal3066529_8192 := pair_interval_join sel valAt 3066529 4096 4096 qv727 qv726 qc727 qc726
def pairTotal3058337_16384 := pairTotal3066529_8192+pairTotal3058337_8192
theorem okpairTotal3058337_16384 : querySum sel valAt 3058337 16384=pairTotal3058337_16384 := pair_interval_join sel valAt 3058337 8192 8192 pairTotal3066529_8192 pairTotal3058337_8192 okpairTotal3066529_8192 okpairTotal3058337_8192
def pairTotal3041953_32768 := pairTotal3058337_16384+pairTotal3041953_16384
theorem okpairTotal3041953_32768 : querySum sel valAt 3041953 32768=pairTotal3041953_32768 := pair_interval_join sel valAt 3041953 16384 16384 pairTotal3058337_16384 pairTotal3041953_16384 okpairTotal3058337_16384 okpairTotal3041953_16384
def pairTotal3074721_8192 := qv729+qv728
theorem okpairTotal3074721_8192 : querySum sel valAt 3074721 8192=pairTotal3074721_8192 := pair_interval_join sel valAt 3074721 4096 4096 qv729 qv728 qc729 qc728
def pairTotal3082913_8192 := qv731+qv730
theorem okpairTotal3082913_8192 : querySum sel valAt 3082913 8192=pairTotal3082913_8192 := pair_interval_join sel valAt 3082913 4096 4096 qv731 qv730 qc731 qc730
def pairTotal3074721_16384 := pairTotal3082913_8192+pairTotal3074721_8192
theorem okpairTotal3074721_16384 : querySum sel valAt 3074721 16384=pairTotal3074721_16384 := pair_interval_join sel valAt 3074721 8192 8192 pairTotal3082913_8192 pairTotal3074721_8192 okpairTotal3082913_8192 okpairTotal3074721_8192
def pairTotal3091105_8192 := qv733+qv732
theorem okpairTotal3091105_8192 : querySum sel valAt 3091105 8192=pairTotal3091105_8192 := pair_interval_join sel valAt 3091105 4096 4096 qv733 qv732 qc733 qc732
def pairTotal3099297_8192 := qv735+qv734
theorem okpairTotal3099297_8192 : querySum sel valAt 3099297 8192=pairTotal3099297_8192 := pair_interval_join sel valAt 3099297 4096 4096 qv735 qv734 qc735 qc734
def pairTotal3091105_16384 := pairTotal3099297_8192+pairTotal3091105_8192
theorem okpairTotal3091105_16384 : querySum sel valAt 3091105 16384=pairTotal3091105_16384 := pair_interval_join sel valAt 3091105 8192 8192 pairTotal3099297_8192 pairTotal3091105_8192 okpairTotal3099297_8192 okpairTotal3091105_8192
def pairTotal3074721_32768 := pairTotal3091105_16384+pairTotal3074721_16384
theorem okpairTotal3074721_32768 : querySum sel valAt 3074721 32768=pairTotal3074721_32768 := pair_interval_join sel valAt 3074721 16384 16384 pairTotal3091105_16384 pairTotal3074721_16384 okpairTotal3091105_16384 okpairTotal3074721_16384
def pairTotal3041953_65536 := pairTotal3074721_32768+pairTotal3041953_32768
theorem okpairTotal3041953_65536 : querySum sel valAt 3041953 65536=pairTotal3041953_65536 := pair_interval_join sel valAt 3041953 32768 32768 pairTotal3074721_32768 pairTotal3041953_32768 okpairTotal3074721_32768 okpairTotal3041953_32768
def pairTotal2976417_131072 := pairTotal3041953_65536+pairTotal2976417_65536
theorem okpairTotal2976417_131072 : querySum sel valAt 2976417 131072=pairTotal2976417_131072 := pair_interval_join sel valAt 2976417 65536 65536 pairTotal3041953_65536 pairTotal2976417_65536 okpairTotal3041953_65536 okpairTotal2976417_65536
def pairTotal3107489_8192 := qv737+qv736
theorem okpairTotal3107489_8192 : querySum sel valAt 3107489 8192=pairTotal3107489_8192 := pair_interval_join sel valAt 3107489 4096 4096 qv737 qv736 qc737 qc736
def pairTotal3115681_8192 := qv739+qv738
theorem okpairTotal3115681_8192 : querySum sel valAt 3115681 8192=pairTotal3115681_8192 := pair_interval_join sel valAt 3115681 4096 4096 qv739 qv738 qc739 qc738
def pairTotal3107489_16384 := pairTotal3115681_8192+pairTotal3107489_8192
theorem okpairTotal3107489_16384 : querySum sel valAt 3107489 16384=pairTotal3107489_16384 := pair_interval_join sel valAt 3107489 8192 8192 pairTotal3115681_8192 pairTotal3107489_8192 okpairTotal3115681_8192 okpairTotal3107489_8192
def pairTotal3123873_8192 := qv741+qv740
theorem okpairTotal3123873_8192 : querySum sel valAt 3123873 8192=pairTotal3123873_8192 := pair_interval_join sel valAt 3123873 4096 4096 qv741 qv740 qc741 qc740
def pairTotal3132065_8192 := qv743+qv742
theorem okpairTotal3132065_8192 : querySum sel valAt 3132065 8192=pairTotal3132065_8192 := pair_interval_join sel valAt 3132065 4096 4096 qv743 qv742 qc743 qc742
def pairTotal3123873_16384 := pairTotal3132065_8192+pairTotal3123873_8192
theorem okpairTotal3123873_16384 : querySum sel valAt 3123873 16384=pairTotal3123873_16384 := pair_interval_join sel valAt 3123873 8192 8192 pairTotal3132065_8192 pairTotal3123873_8192 okpairTotal3132065_8192 okpairTotal3123873_8192
def pairTotal3107489_32768 := pairTotal3123873_16384+pairTotal3107489_16384
theorem okpairTotal3107489_32768 : querySum sel valAt 3107489 32768=pairTotal3107489_32768 := pair_interval_join sel valAt 3107489 16384 16384 pairTotal3123873_16384 pairTotal3107489_16384 okpairTotal3123873_16384 okpairTotal3107489_16384
def pairTotal3140257_8192 := qv745+qv744
theorem okpairTotal3140257_8192 : querySum sel valAt 3140257 8192=pairTotal3140257_8192 := pair_interval_join sel valAt 3140257 4096 4096 qv745 qv744 qc745 qc744
def pairTotal3148449_8192 := qv747+qv746
theorem okpairTotal3148449_8192 : querySum sel valAt 3148449 8192=pairTotal3148449_8192 := pair_interval_join sel valAt 3148449 4096 4096 qv747 qv746 qc747 qc746
def pairTotal3140257_16384 := pairTotal3148449_8192+pairTotal3140257_8192
theorem okpairTotal3140257_16384 : querySum sel valAt 3140257 16384=pairTotal3140257_16384 := pair_interval_join sel valAt 3140257 8192 8192 pairTotal3148449_8192 pairTotal3140257_8192 okpairTotal3148449_8192 okpairTotal3140257_8192
def pairTotal3156641_8192 := qv749+qv748
theorem okpairTotal3156641_8192 : querySum sel valAt 3156641 8192=pairTotal3156641_8192 := pair_interval_join sel valAt 3156641 4096 4096 qv749 qv748 qc749 qc748
def pairTotal3164833_8192 := qv751+qv750
theorem okpairTotal3164833_8192 : querySum sel valAt 3164833 8192=pairTotal3164833_8192 := pair_interval_join sel valAt 3164833 4096 4096 qv751 qv750 qc751 qc750
def pairTotal3156641_16384 := pairTotal3164833_8192+pairTotal3156641_8192
theorem okpairTotal3156641_16384 : querySum sel valAt 3156641 16384=pairTotal3156641_16384 := pair_interval_join sel valAt 3156641 8192 8192 pairTotal3164833_8192 pairTotal3156641_8192 okpairTotal3164833_8192 okpairTotal3156641_8192
def pairTotal3140257_32768 := pairTotal3156641_16384+pairTotal3140257_16384
theorem okpairTotal3140257_32768 : querySum sel valAt 3140257 32768=pairTotal3140257_32768 := pair_interval_join sel valAt 3140257 16384 16384 pairTotal3156641_16384 pairTotal3140257_16384 okpairTotal3156641_16384 okpairTotal3140257_16384
def pairTotal3107489_65536 := pairTotal3140257_32768+pairTotal3107489_32768
theorem okpairTotal3107489_65536 : querySum sel valAt 3107489 65536=pairTotal3107489_65536 := pair_interval_join sel valAt 3107489 32768 32768 pairTotal3140257_32768 pairTotal3107489_32768 okpairTotal3140257_32768 okpairTotal3107489_32768
def pairTotal3173025_8192 := qv753+qv752
theorem okpairTotal3173025_8192 : querySum sel valAt 3173025 8192=pairTotal3173025_8192 := pair_interval_join sel valAt 3173025 4096 4096 qv753 qv752 qc753 qc752
def pairTotal3181217_8192 := qv755+qv754
theorem okpairTotal3181217_8192 : querySum sel valAt 3181217 8192=pairTotal3181217_8192 := pair_interval_join sel valAt 3181217 4096 4096 qv755 qv754 qc755 qc754
def pairTotal3173025_16384 := pairTotal3181217_8192+pairTotal3173025_8192
theorem okpairTotal3173025_16384 : querySum sel valAt 3173025 16384=pairTotal3173025_16384 := pair_interval_join sel valAt 3173025 8192 8192 pairTotal3181217_8192 pairTotal3173025_8192 okpairTotal3181217_8192 okpairTotal3173025_8192
def pairTotal3189409_8192 := qv757+qv756
theorem okpairTotal3189409_8192 : querySum sel valAt 3189409 8192=pairTotal3189409_8192 := pair_interval_join sel valAt 3189409 4096 4096 qv757 qv756 qc757 qc756
def pairTotal3197601_8192 := qv759+qv758
theorem okpairTotal3197601_8192 : querySum sel valAt 3197601 8192=pairTotal3197601_8192 := pair_interval_join sel valAt 3197601 4096 4096 qv759 qv758 qc759 qc758
def pairTotal3189409_16384 := pairTotal3197601_8192+pairTotal3189409_8192
theorem okpairTotal3189409_16384 : querySum sel valAt 3189409 16384=pairTotal3189409_16384 := pair_interval_join sel valAt 3189409 8192 8192 pairTotal3197601_8192 pairTotal3189409_8192 okpairTotal3197601_8192 okpairTotal3189409_8192
def pairTotal3173025_32768 := pairTotal3189409_16384+pairTotal3173025_16384
theorem okpairTotal3173025_32768 : querySum sel valAt 3173025 32768=pairTotal3173025_32768 := pair_interval_join sel valAt 3173025 16384 16384 pairTotal3189409_16384 pairTotal3173025_16384 okpairTotal3189409_16384 okpairTotal3173025_16384
def pairTotal3205793_8192 := qv761+qv760
theorem okpairTotal3205793_8192 : querySum sel valAt 3205793 8192=pairTotal3205793_8192 := pair_interval_join sel valAt 3205793 4096 4096 qv761 qv760 qc761 qc760
def pairTotal3213985_8192 := qv763+qv762
theorem okpairTotal3213985_8192 : querySum sel valAt 3213985 8192=pairTotal3213985_8192 := pair_interval_join sel valAt 3213985 4096 4096 qv763 qv762 qc763 qc762
def pairTotal3205793_16384 := pairTotal3213985_8192+pairTotal3205793_8192
theorem okpairTotal3205793_16384 : querySum sel valAt 3205793 16384=pairTotal3205793_16384 := pair_interval_join sel valAt 3205793 8192 8192 pairTotal3213985_8192 pairTotal3205793_8192 okpairTotal3213985_8192 okpairTotal3205793_8192
def pairTotal3222177_8192 := qv765+qv764
theorem okpairTotal3222177_8192 : querySum sel valAt 3222177 8192=pairTotal3222177_8192 := pair_interval_join sel valAt 3222177 4096 4096 qv765 qv764 qc765 qc764
def pairTotal3230369_8192 := qv767+qv766
theorem okpairTotal3230369_8192 : querySum sel valAt 3230369 8192=pairTotal3230369_8192 := pair_interval_join sel valAt 3230369 4096 4096 qv767 qv766 qc767 qc766
def pairTotal3222177_16384 := pairTotal3230369_8192+pairTotal3222177_8192
theorem okpairTotal3222177_16384 : querySum sel valAt 3222177 16384=pairTotal3222177_16384 := pair_interval_join sel valAt 3222177 8192 8192 pairTotal3230369_8192 pairTotal3222177_8192 okpairTotal3230369_8192 okpairTotal3222177_8192
def pairTotal3205793_32768 := pairTotal3222177_16384+pairTotal3205793_16384
theorem okpairTotal3205793_32768 : querySum sel valAt 3205793 32768=pairTotal3205793_32768 := pair_interval_join sel valAt 3205793 16384 16384 pairTotal3222177_16384 pairTotal3205793_16384 okpairTotal3222177_16384 okpairTotal3205793_16384
def pairTotal3173025_65536 := pairTotal3205793_32768+pairTotal3173025_32768
theorem okpairTotal3173025_65536 : querySum sel valAt 3173025 65536=pairTotal3173025_65536 := pair_interval_join sel valAt 3173025 32768 32768 pairTotal3205793_32768 pairTotal3173025_32768 okpairTotal3205793_32768 okpairTotal3173025_32768
def pairTotal3107489_131072 := pairTotal3173025_65536+pairTotal3107489_65536
theorem okpairTotal3107489_131072 : querySum sel valAt 3107489 131072=pairTotal3107489_131072 := pair_interval_join sel valAt 3107489 65536 65536 pairTotal3173025_65536 pairTotal3107489_65536 okpairTotal3173025_65536 okpairTotal3107489_65536
def pairTotal2976417_262144 := pairTotal3107489_131072+pairTotal2976417_131072
theorem okpairTotal2976417_262144 : querySum sel valAt 2976417 262144=pairTotal2976417_262144 := pair_interval_join sel valAt 2976417 131072 131072 pairTotal3107489_131072 pairTotal2976417_131072 okpairTotal3107489_131072 okpairTotal2976417_131072
def pairTotal2714273_524288 := pairTotal2976417_262144+pairTotal2714273_262144
theorem okpairTotal2714273_524288 : querySum sel valAt 2714273 524288=pairTotal2714273_524288 := pair_interval_join sel valAt 2714273 262144 262144 pairTotal2976417_262144 pairTotal2714273_262144 okpairTotal2976417_262144 okpairTotal2714273_262144
end FiroozCount.WordCert14
