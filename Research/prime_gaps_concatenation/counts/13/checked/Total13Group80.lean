import PairGroups
import Word13Q80
import Word13Q81
import Word13Q82
import Word13Q83
import Word13Q84
import Word13Q85
import Word13Q86
import Word13Q87
import Word13Q88
import Word13Q89
import Word13Q90
import Word13Q91
import Word13Q92
import Word13Q93
import Word13Q94
import Word13Q95
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal2668625_8192 := qv642+qv641
theorem okpairTotal2668625_8192 : querySum sel valAt 2668625 8192=pairTotal2668625_8192 := pair_interval_join sel valAt 2668625 4096 4096 qv642 qv641 qc642 qc641
def pairTotal2664529_12288 := pairTotal2668625_8192+qv640
theorem okpairTotal2664529_12288 : querySum sel valAt 2664529 12288=pairTotal2664529_12288 := pair_interval_join sel valAt 2664529 4096 8192 pairTotal2668625_8192 qv640 okpairTotal2668625_8192 qc640
def pairTotal2676817_8192 := qv644+qv643
theorem okpairTotal2676817_8192 : querySum sel valAt 2676817 8192=pairTotal2676817_8192 := pair_interval_join sel valAt 2676817 4096 4096 qv644 qv643 qc644 qc643
def pairTotal2685009_8192 := qv646+qv645
theorem okpairTotal2685009_8192 : querySum sel valAt 2685009 8192=pairTotal2685009_8192 := pair_interval_join sel valAt 2685009 4096 4096 qv646 qv645 qc646 qc645
def pairTotal2676817_16384 := pairTotal2685009_8192+pairTotal2676817_8192
theorem okpairTotal2676817_16384 : querySum sel valAt 2676817 16384=pairTotal2676817_16384 := pair_interval_join sel valAt 2676817 8192 8192 pairTotal2685009_8192 pairTotal2676817_8192 okpairTotal2685009_8192 okpairTotal2676817_8192
def pairTotal2664529_28672 := pairTotal2676817_16384+pairTotal2664529_12288
theorem okpairTotal2664529_28672 : querySum sel valAt 2664529 28672=pairTotal2664529_28672 := pair_interval_join sel valAt 2664529 12288 16384 pairTotal2676817_16384 pairTotal2664529_12288 okpairTotal2676817_16384 okpairTotal2664529_12288
def pairTotal2693201_8192 := qv648+qv647
theorem okpairTotal2693201_8192 : querySum sel valAt 2693201 8192=pairTotal2693201_8192 := pair_interval_join sel valAt 2693201 4096 4096 qv648 qv647 qc648 qc647
def pairTotal2701393_8192 := qv650+qv649
theorem okpairTotal2701393_8192 : querySum sel valAt 2701393 8192=pairTotal2701393_8192 := pair_interval_join sel valAt 2701393 4096 4096 qv650 qv649 qc650 qc649
def pairTotal2693201_16384 := pairTotal2701393_8192+pairTotal2693201_8192
theorem okpairTotal2693201_16384 : querySum sel valAt 2693201 16384=pairTotal2693201_16384 := pair_interval_join sel valAt 2693201 8192 8192 pairTotal2701393_8192 pairTotal2693201_8192 okpairTotal2701393_8192 okpairTotal2693201_8192
def pairTotal2709585_8192 := qv652+qv651
theorem okpairTotal2709585_8192 : querySum sel valAt 2709585 8192=pairTotal2709585_8192 := pair_interval_join sel valAt 2709585 4096 4096 qv652 qv651 qc652 qc651
def pairTotal2717777_8192 := qv654+qv653
theorem okpairTotal2717777_8192 : querySum sel valAt 2717777 8192=pairTotal2717777_8192 := pair_interval_join sel valAt 2717777 4096 4096 qv654 qv653 qc654 qc653
def pairTotal2709585_16384 := pairTotal2717777_8192+pairTotal2709585_8192
theorem okpairTotal2709585_16384 : querySum sel valAt 2709585 16384=pairTotal2709585_16384 := pair_interval_join sel valAt 2709585 8192 8192 pairTotal2717777_8192 pairTotal2709585_8192 okpairTotal2717777_8192 okpairTotal2709585_8192
def pairTotal2693201_32768 := pairTotal2709585_16384+pairTotal2693201_16384
theorem okpairTotal2693201_32768 : querySum sel valAt 2693201 32768=pairTotal2693201_32768 := pair_interval_join sel valAt 2693201 16384 16384 pairTotal2709585_16384 pairTotal2693201_16384 okpairTotal2709585_16384 okpairTotal2693201_16384
def pairTotal2664529_61440 := pairTotal2693201_32768+pairTotal2664529_28672
theorem okpairTotal2664529_61440 : querySum sel valAt 2664529 61440=pairTotal2664529_61440 := pair_interval_join sel valAt 2664529 28672 32768 pairTotal2693201_32768 pairTotal2664529_28672 okpairTotal2693201_32768 okpairTotal2664529_28672
def pairTotal2730065_8192 := qv657+qv656
theorem okpairTotal2730065_8192 : querySum sel valAt 2730065 8192=pairTotal2730065_8192 := pair_interval_join sel valAt 2730065 4096 4096 qv657 qv656 qc657 qc656
def pairTotal2725969_12288 := pairTotal2730065_8192+qv655
theorem okpairTotal2725969_12288 : querySum sel valAt 2725969 12288=pairTotal2725969_12288 := pair_interval_join sel valAt 2725969 4096 8192 pairTotal2730065_8192 qv655 okpairTotal2730065_8192 qc655
def pairTotal2738257_8192 := qv659+qv658
theorem okpairTotal2738257_8192 : querySum sel valAt 2738257 8192=pairTotal2738257_8192 := pair_interval_join sel valAt 2738257 4096 4096 qv659 qv658 qc659 qc658
def pairTotal2746449_8192 := qv661+qv660
theorem okpairTotal2746449_8192 : querySum sel valAt 2746449 8192=pairTotal2746449_8192 := pair_interval_join sel valAt 2746449 4096 4096 qv661 qv660 qc661 qc660
def pairTotal2738257_16384 := pairTotal2746449_8192+pairTotal2738257_8192
theorem okpairTotal2738257_16384 : querySum sel valAt 2738257 16384=pairTotal2738257_16384 := pair_interval_join sel valAt 2738257 8192 8192 pairTotal2746449_8192 pairTotal2738257_8192 okpairTotal2746449_8192 okpairTotal2738257_8192
def pairTotal2725969_28672 := pairTotal2738257_16384+pairTotal2725969_12288
theorem okpairTotal2725969_28672 : querySum sel valAt 2725969 28672=pairTotal2725969_28672 := pair_interval_join sel valAt 2725969 12288 16384 pairTotal2738257_16384 pairTotal2725969_12288 okpairTotal2738257_16384 okpairTotal2725969_12288
def pairTotal2754641_8192 := qv663+qv662
theorem okpairTotal2754641_8192 : querySum sel valAt 2754641 8192=pairTotal2754641_8192 := pair_interval_join sel valAt 2754641 4096 4096 qv663 qv662 qc663 qc662
def pairTotal2762833_8192 := qv665+qv664
theorem okpairTotal2762833_8192 : querySum sel valAt 2762833 8192=pairTotal2762833_8192 := pair_interval_join sel valAt 2762833 4096 4096 qv665 qv664 qc665 qc664
def pairTotal2754641_16384 := pairTotal2762833_8192+pairTotal2754641_8192
theorem okpairTotal2754641_16384 : querySum sel valAt 2754641 16384=pairTotal2754641_16384 := pair_interval_join sel valAt 2754641 8192 8192 pairTotal2762833_8192 pairTotal2754641_8192 okpairTotal2762833_8192 okpairTotal2754641_8192
def pairTotal2771025_8192 := qv667+qv666
theorem okpairTotal2771025_8192 : querySum sel valAt 2771025 8192=pairTotal2771025_8192 := pair_interval_join sel valAt 2771025 4096 4096 qv667 qv666 qc667 qc666
def pairTotal2779217_8192 := qv669+qv668
theorem okpairTotal2779217_8192 : querySum sel valAt 2779217 8192=pairTotal2779217_8192 := pair_interval_join sel valAt 2779217 4096 4096 qv669 qv668 qc669 qc668
def pairTotal2771025_16384 := pairTotal2779217_8192+pairTotal2771025_8192
theorem okpairTotal2771025_16384 : querySum sel valAt 2771025 16384=pairTotal2771025_16384 := pair_interval_join sel valAt 2771025 8192 8192 pairTotal2779217_8192 pairTotal2771025_8192 okpairTotal2779217_8192 okpairTotal2771025_8192
def pairTotal2754641_32768 := pairTotal2771025_16384+pairTotal2754641_16384
theorem okpairTotal2754641_32768 : querySum sel valAt 2754641 32768=pairTotal2754641_32768 := pair_interval_join sel valAt 2754641 16384 16384 pairTotal2771025_16384 pairTotal2754641_16384 okpairTotal2771025_16384 okpairTotal2754641_16384
def pairTotal2725969_61440 := pairTotal2754641_32768+pairTotal2725969_28672
theorem okpairTotal2725969_61440 : querySum sel valAt 2725969 61440=pairTotal2725969_61440 := pair_interval_join sel valAt 2725969 28672 32768 pairTotal2754641_32768 pairTotal2725969_28672 okpairTotal2754641_32768 okpairTotal2725969_28672
def pairTotal2664529_122880 := pairTotal2725969_61440+pairTotal2664529_61440
theorem okpairTotal2664529_122880 : querySum sel valAt 2664529 122880=pairTotal2664529_122880 := pair_interval_join sel valAt 2664529 61440 61440 pairTotal2725969_61440 pairTotal2664529_61440 okpairTotal2725969_61440 okpairTotal2664529_61440
def pairTotal2791505_8192 := qv672+qv671
theorem okpairTotal2791505_8192 : querySum sel valAt 2791505 8192=pairTotal2791505_8192 := pair_interval_join sel valAt 2791505 4096 4096 qv672 qv671 qc672 qc671
def pairTotal2787409_12288 := pairTotal2791505_8192+qv670
theorem okpairTotal2787409_12288 : querySum sel valAt 2787409 12288=pairTotal2787409_12288 := pair_interval_join sel valAt 2787409 4096 8192 pairTotal2791505_8192 qv670 okpairTotal2791505_8192 qc670
def pairTotal2799697_8192 := qv674+qv673
theorem okpairTotal2799697_8192 : querySum sel valAt 2799697 8192=pairTotal2799697_8192 := pair_interval_join sel valAt 2799697 4096 4096 qv674 qv673 qc674 qc673
def pairTotal2807889_8192 := qv676+qv675
theorem okpairTotal2807889_8192 : querySum sel valAt 2807889 8192=pairTotal2807889_8192 := pair_interval_join sel valAt 2807889 4096 4096 qv676 qv675 qc676 qc675
def pairTotal2799697_16384 := pairTotal2807889_8192+pairTotal2799697_8192
theorem okpairTotal2799697_16384 : querySum sel valAt 2799697 16384=pairTotal2799697_16384 := pair_interval_join sel valAt 2799697 8192 8192 pairTotal2807889_8192 pairTotal2799697_8192 okpairTotal2807889_8192 okpairTotal2799697_8192
def pairTotal2787409_28672 := pairTotal2799697_16384+pairTotal2787409_12288
theorem okpairTotal2787409_28672 : querySum sel valAt 2787409 28672=pairTotal2787409_28672 := pair_interval_join sel valAt 2787409 12288 16384 pairTotal2799697_16384 pairTotal2787409_12288 okpairTotal2799697_16384 okpairTotal2787409_12288
def pairTotal2816081_8192 := qv678+qv677
theorem okpairTotal2816081_8192 : querySum sel valAt 2816081 8192=pairTotal2816081_8192 := pair_interval_join sel valAt 2816081 4096 4096 qv678 qv677 qc678 qc677
def pairTotal2824273_8192 := qv680+qv679
theorem okpairTotal2824273_8192 : querySum sel valAt 2824273 8192=pairTotal2824273_8192 := pair_interval_join sel valAt 2824273 4096 4096 qv680 qv679 qc680 qc679
def pairTotal2816081_16384 := pairTotal2824273_8192+pairTotal2816081_8192
theorem okpairTotal2816081_16384 : querySum sel valAt 2816081 16384=pairTotal2816081_16384 := pair_interval_join sel valAt 2816081 8192 8192 pairTotal2824273_8192 pairTotal2816081_8192 okpairTotal2824273_8192 okpairTotal2816081_8192
def pairTotal2832465_8192 := qv682+qv681
theorem okpairTotal2832465_8192 : querySum sel valAt 2832465 8192=pairTotal2832465_8192 := pair_interval_join sel valAt 2832465 4096 4096 qv682 qv681 qc682 qc681
def pairTotal2840657_8192 := qv684+qv683
theorem okpairTotal2840657_8192 : querySum sel valAt 2840657 8192=pairTotal2840657_8192 := pair_interval_join sel valAt 2840657 4096 4096 qv684 qv683 qc684 qc683
def pairTotal2832465_16384 := pairTotal2840657_8192+pairTotal2832465_8192
theorem okpairTotal2832465_16384 : querySum sel valAt 2832465 16384=pairTotal2832465_16384 := pair_interval_join sel valAt 2832465 8192 8192 pairTotal2840657_8192 pairTotal2832465_8192 okpairTotal2840657_8192 okpairTotal2832465_8192
def pairTotal2816081_32768 := pairTotal2832465_16384+pairTotal2816081_16384
theorem okpairTotal2816081_32768 : querySum sel valAt 2816081 32768=pairTotal2816081_32768 := pair_interval_join sel valAt 2816081 16384 16384 pairTotal2832465_16384 pairTotal2816081_16384 okpairTotal2832465_16384 okpairTotal2816081_16384
def pairTotal2787409_61440 := pairTotal2816081_32768+pairTotal2787409_28672
theorem okpairTotal2787409_61440 : querySum sel valAt 2787409 61440=pairTotal2787409_61440 := pair_interval_join sel valAt 2787409 28672 32768 pairTotal2816081_32768 pairTotal2787409_28672 okpairTotal2816081_32768 okpairTotal2787409_28672
def pairTotal2848849_8192 := qv686+qv685
theorem okpairTotal2848849_8192 : querySum sel valAt 2848849 8192=pairTotal2848849_8192 := pair_interval_join sel valAt 2848849 4096 4096 qv686 qv685 qc686 qc685
def pairTotal2857041_8192 := qv688+qv687
theorem okpairTotal2857041_8192 : querySum sel valAt 2857041 8192=pairTotal2857041_8192 := pair_interval_join sel valAt 2857041 4096 4096 qv688 qv687 qc688 qc687
def pairTotal2848849_16384 := pairTotal2857041_8192+pairTotal2848849_8192
theorem okpairTotal2848849_16384 : querySum sel valAt 2848849 16384=pairTotal2848849_16384 := pair_interval_join sel valAt 2848849 8192 8192 pairTotal2857041_8192 pairTotal2848849_8192 okpairTotal2857041_8192 okpairTotal2848849_8192
def pairTotal2865233_8192 := qv690+qv689
theorem okpairTotal2865233_8192 : querySum sel valAt 2865233 8192=pairTotal2865233_8192 := pair_interval_join sel valAt 2865233 4096 4096 qv690 qv689 qc690 qc689
def pairTotal2873425_8192 := qv692+qv691
theorem okpairTotal2873425_8192 : querySum sel valAt 2873425 8192=pairTotal2873425_8192 := pair_interval_join sel valAt 2873425 4096 4096 qv692 qv691 qc692 qc691
def pairTotal2865233_16384 := pairTotal2873425_8192+pairTotal2865233_8192
theorem okpairTotal2865233_16384 : querySum sel valAt 2865233 16384=pairTotal2865233_16384 := pair_interval_join sel valAt 2865233 8192 8192 pairTotal2873425_8192 pairTotal2865233_8192 okpairTotal2873425_8192 okpairTotal2865233_8192
def pairTotal2848849_32768 := pairTotal2865233_16384+pairTotal2848849_16384
theorem okpairTotal2848849_32768 : querySum sel valAt 2848849 32768=pairTotal2848849_32768 := pair_interval_join sel valAt 2848849 16384 16384 pairTotal2865233_16384 pairTotal2848849_16384 okpairTotal2865233_16384 okpairTotal2848849_16384
def pairTotal2881617_8192 := qv694+qv693
theorem okpairTotal2881617_8192 : querySum sel valAt 2881617 8192=pairTotal2881617_8192 := pair_interval_join sel valAt 2881617 4096 4096 qv694 qv693 qc694 qc693
def pairTotal2889809_8192 := qv696+qv695
theorem okpairTotal2889809_8192 : querySum sel valAt 2889809 8192=pairTotal2889809_8192 := pair_interval_join sel valAt 2889809 4096 4096 qv696 qv695 qc696 qc695
def pairTotal2881617_16384 := pairTotal2889809_8192+pairTotal2881617_8192
theorem okpairTotal2881617_16384 : querySum sel valAt 2881617 16384=pairTotal2881617_16384 := pair_interval_join sel valAt 2881617 8192 8192 pairTotal2889809_8192 pairTotal2881617_8192 okpairTotal2889809_8192 okpairTotal2881617_8192
def pairTotal2898001_8192 := qv698+qv697
theorem okpairTotal2898001_8192 : querySum sel valAt 2898001 8192=pairTotal2898001_8192 := pair_interval_join sel valAt 2898001 4096 4096 qv698 qv697 qc698 qc697
def pairTotal2906193_8192 := qv700+qv699
theorem okpairTotal2906193_8192 : querySum sel valAt 2906193 8192=pairTotal2906193_8192 := pair_interval_join sel valAt 2906193 4096 4096 qv700 qv699 qc700 qc699
def pairTotal2898001_16384 := pairTotal2906193_8192+pairTotal2898001_8192
theorem okpairTotal2898001_16384 : querySum sel valAt 2898001 16384=pairTotal2898001_16384 := pair_interval_join sel valAt 2898001 8192 8192 pairTotal2906193_8192 pairTotal2898001_8192 okpairTotal2906193_8192 okpairTotal2898001_8192
def pairTotal2881617_32768 := pairTotal2898001_16384+pairTotal2881617_16384
theorem okpairTotal2881617_32768 : querySum sel valAt 2881617 32768=pairTotal2881617_32768 := pair_interval_join sel valAt 2881617 16384 16384 pairTotal2898001_16384 pairTotal2881617_16384 okpairTotal2898001_16384 okpairTotal2881617_16384
def pairTotal2848849_65536 := pairTotal2881617_32768+pairTotal2848849_32768
theorem okpairTotal2848849_65536 : querySum sel valAt 2848849 65536=pairTotal2848849_65536 := pair_interval_join sel valAt 2848849 32768 32768 pairTotal2881617_32768 pairTotal2848849_32768 okpairTotal2881617_32768 okpairTotal2848849_32768
def pairTotal2787409_126976 := pairTotal2848849_65536+pairTotal2787409_61440
theorem okpairTotal2787409_126976 : querySum sel valAt 2787409 126976=pairTotal2787409_126976 := pair_interval_join sel valAt 2787409 61440 65536 pairTotal2848849_65536 pairTotal2787409_61440 okpairTotal2848849_65536 okpairTotal2787409_61440
def pairTotal2664529_249856 := pairTotal2787409_126976+pairTotal2664529_122880
theorem okpairTotal2664529_249856 : querySum sel valAt 2664529 249856=pairTotal2664529_249856 := pair_interval_join sel valAt 2664529 122880 126976 pairTotal2787409_126976 pairTotal2664529_122880 okpairTotal2787409_126976 okpairTotal2664529_122880
def pairTotal2918481_8192 := qv703+qv702
theorem okpairTotal2918481_8192 : querySum sel valAt 2918481 8192=pairTotal2918481_8192 := pair_interval_join sel valAt 2918481 4096 4096 qv703 qv702 qc703 qc702
def pairTotal2914385_12288 := pairTotal2918481_8192+qv701
theorem okpairTotal2914385_12288 : querySum sel valAt 2914385 12288=pairTotal2914385_12288 := pair_interval_join sel valAt 2914385 4096 8192 pairTotal2918481_8192 qv701 okpairTotal2918481_8192 qc701
def pairTotal2926673_8192 := qv705+qv704
theorem okpairTotal2926673_8192 : querySum sel valAt 2926673 8192=pairTotal2926673_8192 := pair_interval_join sel valAt 2926673 4096 4096 qv705 qv704 qc705 qc704
def pairTotal2934865_8192 := qv707+qv706
theorem okpairTotal2934865_8192 : querySum sel valAt 2934865 8192=pairTotal2934865_8192 := pair_interval_join sel valAt 2934865 4096 4096 qv707 qv706 qc707 qc706
def pairTotal2926673_16384 := pairTotal2934865_8192+pairTotal2926673_8192
theorem okpairTotal2926673_16384 : querySum sel valAt 2926673 16384=pairTotal2926673_16384 := pair_interval_join sel valAt 2926673 8192 8192 pairTotal2934865_8192 pairTotal2926673_8192 okpairTotal2934865_8192 okpairTotal2926673_8192
def pairTotal2914385_28672 := pairTotal2926673_16384+pairTotal2914385_12288
theorem okpairTotal2914385_28672 : querySum sel valAt 2914385 28672=pairTotal2914385_28672 := pair_interval_join sel valAt 2914385 12288 16384 pairTotal2926673_16384 pairTotal2914385_12288 okpairTotal2926673_16384 okpairTotal2914385_12288
def pairTotal2943057_8192 := qv709+qv708
theorem okpairTotal2943057_8192 : querySum sel valAt 2943057 8192=pairTotal2943057_8192 := pair_interval_join sel valAt 2943057 4096 4096 qv709 qv708 qc709 qc708
def pairTotal2951249_8192 := qv711+qv710
theorem okpairTotal2951249_8192 : querySum sel valAt 2951249 8192=pairTotal2951249_8192 := pair_interval_join sel valAt 2951249 4096 4096 qv711 qv710 qc711 qc710
def pairTotal2943057_16384 := pairTotal2951249_8192+pairTotal2943057_8192
theorem okpairTotal2943057_16384 : querySum sel valAt 2943057 16384=pairTotal2943057_16384 := pair_interval_join sel valAt 2943057 8192 8192 pairTotal2951249_8192 pairTotal2943057_8192 okpairTotal2951249_8192 okpairTotal2943057_8192
def pairTotal2959441_8192 := qv713+qv712
theorem okpairTotal2959441_8192 : querySum sel valAt 2959441 8192=pairTotal2959441_8192 := pair_interval_join sel valAt 2959441 4096 4096 qv713 qv712 qc713 qc712
def pairTotal2967633_8192 := qv715+qv714
theorem okpairTotal2967633_8192 : querySum sel valAt 2967633 8192=pairTotal2967633_8192 := pair_interval_join sel valAt 2967633 4096 4096 qv715 qv714 qc715 qc714
def pairTotal2959441_16384 := pairTotal2967633_8192+pairTotal2959441_8192
theorem okpairTotal2959441_16384 : querySum sel valAt 2959441 16384=pairTotal2959441_16384 := pair_interval_join sel valAt 2959441 8192 8192 pairTotal2967633_8192 pairTotal2959441_8192 okpairTotal2967633_8192 okpairTotal2959441_8192
def pairTotal2943057_32768 := pairTotal2959441_16384+pairTotal2943057_16384
theorem okpairTotal2943057_32768 : querySum sel valAt 2943057 32768=pairTotal2943057_32768 := pair_interval_join sel valAt 2943057 16384 16384 pairTotal2959441_16384 pairTotal2943057_16384 okpairTotal2959441_16384 okpairTotal2943057_16384
def pairTotal2914385_61440 := pairTotal2943057_32768+pairTotal2914385_28672
theorem okpairTotal2914385_61440 : querySum sel valAt 2914385 61440=pairTotal2914385_61440 := pair_interval_join sel valAt 2914385 28672 32768 pairTotal2943057_32768 pairTotal2914385_28672 okpairTotal2943057_32768 okpairTotal2914385_28672
def pairTotal2979921_8192 := qv718+qv717
theorem okpairTotal2979921_8192 : querySum sel valAt 2979921 8192=pairTotal2979921_8192 := pair_interval_join sel valAt 2979921 4096 4096 qv718 qv717 qc718 qc717
def pairTotal2975825_12288 := pairTotal2979921_8192+qv716
theorem okpairTotal2975825_12288 : querySum sel valAt 2975825 12288=pairTotal2975825_12288 := pair_interval_join sel valAt 2975825 4096 8192 pairTotal2979921_8192 qv716 okpairTotal2979921_8192 qc716
def pairTotal2988113_8192 := qv720+qv719
theorem okpairTotal2988113_8192 : querySum sel valAt 2988113 8192=pairTotal2988113_8192 := pair_interval_join sel valAt 2988113 4096 4096 qv720 qv719 qc720 qc719
def pairTotal2996305_8192 := qv722+qv721
theorem okpairTotal2996305_8192 : querySum sel valAt 2996305 8192=pairTotal2996305_8192 := pair_interval_join sel valAt 2996305 4096 4096 qv722 qv721 qc722 qc721
def pairTotal2988113_16384 := pairTotal2996305_8192+pairTotal2988113_8192
theorem okpairTotal2988113_16384 : querySum sel valAt 2988113 16384=pairTotal2988113_16384 := pair_interval_join sel valAt 2988113 8192 8192 pairTotal2996305_8192 pairTotal2988113_8192 okpairTotal2996305_8192 okpairTotal2988113_8192
def pairTotal2975825_28672 := pairTotal2988113_16384+pairTotal2975825_12288
theorem okpairTotal2975825_28672 : querySum sel valAt 2975825 28672=pairTotal2975825_28672 := pair_interval_join sel valAt 2975825 12288 16384 pairTotal2988113_16384 pairTotal2975825_12288 okpairTotal2988113_16384 okpairTotal2975825_12288
def pairTotal3004497_8192 := qv724+qv723
theorem okpairTotal3004497_8192 : querySum sel valAt 3004497 8192=pairTotal3004497_8192 := pair_interval_join sel valAt 3004497 4096 4096 qv724 qv723 qc724 qc723
def pairTotal3012689_8192 := qv726+qv725
theorem okpairTotal3012689_8192 : querySum sel valAt 3012689 8192=pairTotal3012689_8192 := pair_interval_join sel valAt 3012689 4096 4096 qv726 qv725 qc726 qc725
def pairTotal3004497_16384 := pairTotal3012689_8192+pairTotal3004497_8192
theorem okpairTotal3004497_16384 : querySum sel valAt 3004497 16384=pairTotal3004497_16384 := pair_interval_join sel valAt 3004497 8192 8192 pairTotal3012689_8192 pairTotal3004497_8192 okpairTotal3012689_8192 okpairTotal3004497_8192
def pairTotal3020881_8192 := qv728+qv727
theorem okpairTotal3020881_8192 : querySum sel valAt 3020881 8192=pairTotal3020881_8192 := pair_interval_join sel valAt 3020881 4096 4096 qv728 qv727 qc728 qc727
def pairTotal3029073_8192 := qv730+qv729
theorem okpairTotal3029073_8192 : querySum sel valAt 3029073 8192=pairTotal3029073_8192 := pair_interval_join sel valAt 3029073 4096 4096 qv730 qv729 qc730 qc729
def pairTotal3020881_16384 := pairTotal3029073_8192+pairTotal3020881_8192
theorem okpairTotal3020881_16384 : querySum sel valAt 3020881 16384=pairTotal3020881_16384 := pair_interval_join sel valAt 3020881 8192 8192 pairTotal3029073_8192 pairTotal3020881_8192 okpairTotal3029073_8192 okpairTotal3020881_8192
def pairTotal3004497_32768 := pairTotal3020881_16384+pairTotal3004497_16384
theorem okpairTotal3004497_32768 : querySum sel valAt 3004497 32768=pairTotal3004497_32768 := pair_interval_join sel valAt 3004497 16384 16384 pairTotal3020881_16384 pairTotal3004497_16384 okpairTotal3020881_16384 okpairTotal3004497_16384
def pairTotal2975825_61440 := pairTotal3004497_32768+pairTotal2975825_28672
theorem okpairTotal2975825_61440 : querySum sel valAt 2975825 61440=pairTotal2975825_61440 := pair_interval_join sel valAt 2975825 28672 32768 pairTotal3004497_32768 pairTotal2975825_28672 okpairTotal3004497_32768 okpairTotal2975825_28672
def pairTotal2914385_122880 := pairTotal2975825_61440+pairTotal2914385_61440
theorem okpairTotal2914385_122880 : querySum sel valAt 2914385 122880=pairTotal2914385_122880 := pair_interval_join sel valAt 2914385 61440 61440 pairTotal2975825_61440 pairTotal2914385_61440 okpairTotal2975825_61440 okpairTotal2914385_61440
def pairTotal3041361_8192 := qv733+qv732
theorem okpairTotal3041361_8192 : querySum sel valAt 3041361 8192=pairTotal3041361_8192 := pair_interval_join sel valAt 3041361 4096 4096 qv733 qv732 qc733 qc732
def pairTotal3037265_12288 := pairTotal3041361_8192+qv731
theorem okpairTotal3037265_12288 : querySum sel valAt 3037265 12288=pairTotal3037265_12288 := pair_interval_join sel valAt 3037265 4096 8192 pairTotal3041361_8192 qv731 okpairTotal3041361_8192 qc731
def pairTotal3049553_8192 := qv735+qv734
theorem okpairTotal3049553_8192 : querySum sel valAt 3049553 8192=pairTotal3049553_8192 := pair_interval_join sel valAt 3049553 4096 4096 qv735 qv734 qc735 qc734
def pairTotal3057745_8192 := qv737+qv736
theorem okpairTotal3057745_8192 : querySum sel valAt 3057745 8192=pairTotal3057745_8192 := pair_interval_join sel valAt 3057745 4096 4096 qv737 qv736 qc737 qc736
def pairTotal3049553_16384 := pairTotal3057745_8192+pairTotal3049553_8192
theorem okpairTotal3049553_16384 : querySum sel valAt 3049553 16384=pairTotal3049553_16384 := pair_interval_join sel valAt 3049553 8192 8192 pairTotal3057745_8192 pairTotal3049553_8192 okpairTotal3057745_8192 okpairTotal3049553_8192
def pairTotal3037265_28672 := pairTotal3049553_16384+pairTotal3037265_12288
theorem okpairTotal3037265_28672 : querySum sel valAt 3037265 28672=pairTotal3037265_28672 := pair_interval_join sel valAt 3037265 12288 16384 pairTotal3049553_16384 pairTotal3037265_12288 okpairTotal3049553_16384 okpairTotal3037265_12288
def pairTotal3065937_8192 := qv739+qv738
theorem okpairTotal3065937_8192 : querySum sel valAt 3065937 8192=pairTotal3065937_8192 := pair_interval_join sel valAt 3065937 4096 4096 qv739 qv738 qc739 qc738
def pairTotal3074129_8192 := qv741+qv740
theorem okpairTotal3074129_8192 : querySum sel valAt 3074129 8192=pairTotal3074129_8192 := pair_interval_join sel valAt 3074129 4096 4096 qv741 qv740 qc741 qc740
def pairTotal3065937_16384 := pairTotal3074129_8192+pairTotal3065937_8192
theorem okpairTotal3065937_16384 : querySum sel valAt 3065937 16384=pairTotal3065937_16384 := pair_interval_join sel valAt 3065937 8192 8192 pairTotal3074129_8192 pairTotal3065937_8192 okpairTotal3074129_8192 okpairTotal3065937_8192
def pairTotal3082321_8192 := qv743+qv742
theorem okpairTotal3082321_8192 : querySum sel valAt 3082321 8192=pairTotal3082321_8192 := pair_interval_join sel valAt 3082321 4096 4096 qv743 qv742 qc743 qc742
def pairTotal3090513_8192 := qv745+qv744
theorem okpairTotal3090513_8192 : querySum sel valAt 3090513 8192=pairTotal3090513_8192 := pair_interval_join sel valAt 3090513 4096 4096 qv745 qv744 qc745 qc744
def pairTotal3082321_16384 := pairTotal3090513_8192+pairTotal3082321_8192
theorem okpairTotal3082321_16384 : querySum sel valAt 3082321 16384=pairTotal3082321_16384 := pair_interval_join sel valAt 3082321 8192 8192 pairTotal3090513_8192 pairTotal3082321_8192 okpairTotal3090513_8192 okpairTotal3082321_8192
def pairTotal3065937_32768 := pairTotal3082321_16384+pairTotal3065937_16384
theorem okpairTotal3065937_32768 : querySum sel valAt 3065937 32768=pairTotal3065937_32768 := pair_interval_join sel valAt 3065937 16384 16384 pairTotal3082321_16384 pairTotal3065937_16384 okpairTotal3082321_16384 okpairTotal3065937_16384
def pairTotal3037265_61440 := pairTotal3065937_32768+pairTotal3037265_28672
theorem okpairTotal3037265_61440 : querySum sel valAt 3037265 61440=pairTotal3037265_61440 := pair_interval_join sel valAt 3037265 28672 32768 pairTotal3065937_32768 pairTotal3037265_28672 okpairTotal3065937_32768 okpairTotal3037265_28672
def pairTotal3098705_8192 := qv747+qv746
theorem okpairTotal3098705_8192 : querySum sel valAt 3098705 8192=pairTotal3098705_8192 := pair_interval_join sel valAt 3098705 4096 4096 qv747 qv746 qc747 qc746
def pairTotal3106897_8192 := qv749+qv748
theorem okpairTotal3106897_8192 : querySum sel valAt 3106897 8192=pairTotal3106897_8192 := pair_interval_join sel valAt 3106897 4096 4096 qv749 qv748 qc749 qc748
def pairTotal3098705_16384 := pairTotal3106897_8192+pairTotal3098705_8192
theorem okpairTotal3098705_16384 : querySum sel valAt 3098705 16384=pairTotal3098705_16384 := pair_interval_join sel valAt 3098705 8192 8192 pairTotal3106897_8192 pairTotal3098705_8192 okpairTotal3106897_8192 okpairTotal3098705_8192
def pairTotal3115089_8192 := qv751+qv750
theorem okpairTotal3115089_8192 : querySum sel valAt 3115089 8192=pairTotal3115089_8192 := pair_interval_join sel valAt 3115089 4096 4096 qv751 qv750 qc751 qc750
def pairTotal3123281_8192 := qv753+qv752
theorem okpairTotal3123281_8192 : querySum sel valAt 3123281 8192=pairTotal3123281_8192 := pair_interval_join sel valAt 3123281 4096 4096 qv753 qv752 qc753 qc752
def pairTotal3115089_16384 := pairTotal3123281_8192+pairTotal3115089_8192
theorem okpairTotal3115089_16384 : querySum sel valAt 3115089 16384=pairTotal3115089_16384 := pair_interval_join sel valAt 3115089 8192 8192 pairTotal3123281_8192 pairTotal3115089_8192 okpairTotal3123281_8192 okpairTotal3115089_8192
def pairTotal3098705_32768 := pairTotal3115089_16384+pairTotal3098705_16384
theorem okpairTotal3098705_32768 : querySum sel valAt 3098705 32768=pairTotal3098705_32768 := pair_interval_join sel valAt 3098705 16384 16384 pairTotal3115089_16384 pairTotal3098705_16384 okpairTotal3115089_16384 okpairTotal3098705_16384
def pairTotal3131473_8192 := qv755+qv754
theorem okpairTotal3131473_8192 : querySum sel valAt 3131473 8192=pairTotal3131473_8192 := pair_interval_join sel valAt 3131473 4096 4096 qv755 qv754 qc755 qc754
def pairTotal3139665_8192 := qv757+qv756
theorem okpairTotal3139665_8192 : querySum sel valAt 3139665 8192=pairTotal3139665_8192 := pair_interval_join sel valAt 3139665 4096 4096 qv757 qv756 qc757 qc756
def pairTotal3131473_16384 := pairTotal3139665_8192+pairTotal3131473_8192
theorem okpairTotal3131473_16384 : querySum sel valAt 3131473 16384=pairTotal3131473_16384 := pair_interval_join sel valAt 3131473 8192 8192 pairTotal3139665_8192 pairTotal3131473_8192 okpairTotal3139665_8192 okpairTotal3131473_8192
def pairTotal3147857_8192 := qv759+qv758
theorem okpairTotal3147857_8192 : querySum sel valAt 3147857 8192=pairTotal3147857_8192 := pair_interval_join sel valAt 3147857 4096 4096 qv759 qv758 qc759 qc758
def pairTotal3156049_6229 := qv761+qv760
theorem okpairTotal3156049_6229 : querySum sel valAt 3156049 6229=pairTotal3156049_6229 := pair_interval_join sel valAt 3156049 4096 2133 qv761 qv760 qc761 qc760
def pairTotal3147857_14421 := pairTotal3156049_6229+pairTotal3147857_8192
theorem okpairTotal3147857_14421 : querySum sel valAt 3147857 14421=pairTotal3147857_14421 := pair_interval_join sel valAt 3147857 8192 6229 pairTotal3156049_6229 pairTotal3147857_8192 okpairTotal3156049_6229 okpairTotal3147857_8192
def pairTotal3131473_30805 := pairTotal3147857_14421+pairTotal3131473_16384
theorem okpairTotal3131473_30805 : querySum sel valAt 3131473 30805=pairTotal3131473_30805 := pair_interval_join sel valAt 3131473 16384 14421 pairTotal3147857_14421 pairTotal3131473_16384 okpairTotal3147857_14421 okpairTotal3131473_16384
def pairTotal3098705_63573 := pairTotal3131473_30805+pairTotal3098705_32768
theorem okpairTotal3098705_63573 : querySum sel valAt 3098705 63573=pairTotal3098705_63573 := pair_interval_join sel valAt 3098705 32768 30805 pairTotal3131473_30805 pairTotal3098705_32768 okpairTotal3131473_30805 okpairTotal3098705_32768
def pairTotal3037265_125013 := pairTotal3098705_63573+pairTotal3037265_61440
theorem okpairTotal3037265_125013 : querySum sel valAt 3037265 125013=pairTotal3037265_125013 := pair_interval_join sel valAt 3037265 61440 63573 pairTotal3098705_63573 pairTotal3037265_61440 okpairTotal3098705_63573 okpairTotal3037265_61440
def pairTotal2914385_247893 := pairTotal3037265_125013+pairTotal2914385_122880
theorem okpairTotal2914385_247893 : querySum sel valAt 2914385 247893=pairTotal2914385_247893 := pair_interval_join sel valAt 2914385 122880 125013 pairTotal3037265_125013 pairTotal2914385_122880 okpairTotal3037265_125013 okpairTotal2914385_122880
def pairTotal2664529_497749 := pairTotal2914385_247893+pairTotal2664529_249856
theorem okpairTotal2664529_497749 : querySum sel valAt 2664529 497749=pairTotal2664529_497749 := pair_interval_join sel valAt 2664529 249856 247893 pairTotal2914385_247893 pairTotal2664529_249856 okpairTotal2914385_247893 okpairTotal2664529_249856
end FiroozCount.WordCert13
