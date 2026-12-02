import PairGroups
import Word14Q96
import Word14Q97
import Word14Q98
import Word14Q99
import Word14Q100
import Word14Q101
import Word14Q102
import Word14Q103
import Word14Q104
import Word14Q105
import Word14Q106
import Word14Q107
import Word14Q108
import Word14Q109
import Word14Q110
import Word14Q111
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal3238561_8192 := qv769+qv768
theorem okpairTotal3238561_8192 : querySum sel valAt 3238561 8192=pairTotal3238561_8192 := pair_interval_join sel valAt 3238561 4096 4096 qv769 qv768 qc769 qc768
def pairTotal3246753_8192 := qv771+qv770
theorem okpairTotal3246753_8192 : querySum sel valAt 3246753 8192=pairTotal3246753_8192 := pair_interval_join sel valAt 3246753 4096 4096 qv771 qv770 qc771 qc770
def pairTotal3238561_16384 := pairTotal3246753_8192+pairTotal3238561_8192
theorem okpairTotal3238561_16384 : querySum sel valAt 3238561 16384=pairTotal3238561_16384 := pair_interval_join sel valAt 3238561 8192 8192 pairTotal3246753_8192 pairTotal3238561_8192 okpairTotal3246753_8192 okpairTotal3238561_8192
def pairTotal3254945_8192 := qv773+qv772
theorem okpairTotal3254945_8192 : querySum sel valAt 3254945 8192=pairTotal3254945_8192 := pair_interval_join sel valAt 3254945 4096 4096 qv773 qv772 qc773 qc772
def pairTotal3263137_8192 := qv775+qv774
theorem okpairTotal3263137_8192 : querySum sel valAt 3263137 8192=pairTotal3263137_8192 := pair_interval_join sel valAt 3263137 4096 4096 qv775 qv774 qc775 qc774
def pairTotal3254945_16384 := pairTotal3263137_8192+pairTotal3254945_8192
theorem okpairTotal3254945_16384 : querySum sel valAt 3254945 16384=pairTotal3254945_16384 := pair_interval_join sel valAt 3254945 8192 8192 pairTotal3263137_8192 pairTotal3254945_8192 okpairTotal3263137_8192 okpairTotal3254945_8192
def pairTotal3238561_32768 := pairTotal3254945_16384+pairTotal3238561_16384
theorem okpairTotal3238561_32768 : querySum sel valAt 3238561 32768=pairTotal3238561_32768 := pair_interval_join sel valAt 3238561 16384 16384 pairTotal3254945_16384 pairTotal3238561_16384 okpairTotal3254945_16384 okpairTotal3238561_16384
def pairTotal3271329_8192 := qv777+qv776
theorem okpairTotal3271329_8192 : querySum sel valAt 3271329 8192=pairTotal3271329_8192 := pair_interval_join sel valAt 3271329 4096 4096 qv777 qv776 qc777 qc776
def pairTotal3279521_8192 := qv779+qv778
theorem okpairTotal3279521_8192 : querySum sel valAt 3279521 8192=pairTotal3279521_8192 := pair_interval_join sel valAt 3279521 4096 4096 qv779 qv778 qc779 qc778
def pairTotal3271329_16384 := pairTotal3279521_8192+pairTotal3271329_8192
theorem okpairTotal3271329_16384 : querySum sel valAt 3271329 16384=pairTotal3271329_16384 := pair_interval_join sel valAt 3271329 8192 8192 pairTotal3279521_8192 pairTotal3271329_8192 okpairTotal3279521_8192 okpairTotal3271329_8192
def pairTotal3287713_8192 := qv781+qv780
theorem okpairTotal3287713_8192 : querySum sel valAt 3287713 8192=pairTotal3287713_8192 := pair_interval_join sel valAt 3287713 4096 4096 qv781 qv780 qc781 qc780
def pairTotal3295905_8192 := qv783+qv782
theorem okpairTotal3295905_8192 : querySum sel valAt 3295905 8192=pairTotal3295905_8192 := pair_interval_join sel valAt 3295905 4096 4096 qv783 qv782 qc783 qc782
def pairTotal3287713_16384 := pairTotal3295905_8192+pairTotal3287713_8192
theorem okpairTotal3287713_16384 : querySum sel valAt 3287713 16384=pairTotal3287713_16384 := pair_interval_join sel valAt 3287713 8192 8192 pairTotal3295905_8192 pairTotal3287713_8192 okpairTotal3295905_8192 okpairTotal3287713_8192
def pairTotal3271329_32768 := pairTotal3287713_16384+pairTotal3271329_16384
theorem okpairTotal3271329_32768 : querySum sel valAt 3271329 32768=pairTotal3271329_32768 := pair_interval_join sel valAt 3271329 16384 16384 pairTotal3287713_16384 pairTotal3271329_16384 okpairTotal3287713_16384 okpairTotal3271329_16384
def pairTotal3238561_65536 := pairTotal3271329_32768+pairTotal3238561_32768
theorem okpairTotal3238561_65536 : querySum sel valAt 3238561 65536=pairTotal3238561_65536 := pair_interval_join sel valAt 3238561 32768 32768 pairTotal3271329_32768 pairTotal3238561_32768 okpairTotal3271329_32768 okpairTotal3238561_32768
def pairTotal3304097_8192 := qv785+qv784
theorem okpairTotal3304097_8192 : querySum sel valAt 3304097 8192=pairTotal3304097_8192 := pair_interval_join sel valAt 3304097 4096 4096 qv785 qv784 qc785 qc784
def pairTotal3312289_8192 := qv787+qv786
theorem okpairTotal3312289_8192 : querySum sel valAt 3312289 8192=pairTotal3312289_8192 := pair_interval_join sel valAt 3312289 4096 4096 qv787 qv786 qc787 qc786
def pairTotal3304097_16384 := pairTotal3312289_8192+pairTotal3304097_8192
theorem okpairTotal3304097_16384 : querySum sel valAt 3304097 16384=pairTotal3304097_16384 := pair_interval_join sel valAt 3304097 8192 8192 pairTotal3312289_8192 pairTotal3304097_8192 okpairTotal3312289_8192 okpairTotal3304097_8192
def pairTotal3320481_8192 := qv789+qv788
theorem okpairTotal3320481_8192 : querySum sel valAt 3320481 8192=pairTotal3320481_8192 := pair_interval_join sel valAt 3320481 4096 4096 qv789 qv788 qc789 qc788
def pairTotal3328673_8192 := qv791+qv790
theorem okpairTotal3328673_8192 : querySum sel valAt 3328673 8192=pairTotal3328673_8192 := pair_interval_join sel valAt 3328673 4096 4096 qv791 qv790 qc791 qc790
def pairTotal3320481_16384 := pairTotal3328673_8192+pairTotal3320481_8192
theorem okpairTotal3320481_16384 : querySum sel valAt 3320481 16384=pairTotal3320481_16384 := pair_interval_join sel valAt 3320481 8192 8192 pairTotal3328673_8192 pairTotal3320481_8192 okpairTotal3328673_8192 okpairTotal3320481_8192
def pairTotal3304097_32768 := pairTotal3320481_16384+pairTotal3304097_16384
theorem okpairTotal3304097_32768 : querySum sel valAt 3304097 32768=pairTotal3304097_32768 := pair_interval_join sel valAt 3304097 16384 16384 pairTotal3320481_16384 pairTotal3304097_16384 okpairTotal3320481_16384 okpairTotal3304097_16384
def pairTotal3336865_8192 := qv793+qv792
theorem okpairTotal3336865_8192 : querySum sel valAt 3336865 8192=pairTotal3336865_8192 := pair_interval_join sel valAt 3336865 4096 4096 qv793 qv792 qc793 qc792
def pairTotal3345057_8192 := qv795+qv794
theorem okpairTotal3345057_8192 : querySum sel valAt 3345057 8192=pairTotal3345057_8192 := pair_interval_join sel valAt 3345057 4096 4096 qv795 qv794 qc795 qc794
def pairTotal3336865_16384 := pairTotal3345057_8192+pairTotal3336865_8192
theorem okpairTotal3336865_16384 : querySum sel valAt 3336865 16384=pairTotal3336865_16384 := pair_interval_join sel valAt 3336865 8192 8192 pairTotal3345057_8192 pairTotal3336865_8192 okpairTotal3345057_8192 okpairTotal3336865_8192
def pairTotal3353249_8192 := qv797+qv796
theorem okpairTotal3353249_8192 : querySum sel valAt 3353249 8192=pairTotal3353249_8192 := pair_interval_join sel valAt 3353249 4096 4096 qv797 qv796 qc797 qc796
def pairTotal3361441_8192 := qv799+qv798
theorem okpairTotal3361441_8192 : querySum sel valAt 3361441 8192=pairTotal3361441_8192 := pair_interval_join sel valAt 3361441 4096 4096 qv799 qv798 qc799 qc798
def pairTotal3353249_16384 := pairTotal3361441_8192+pairTotal3353249_8192
theorem okpairTotal3353249_16384 : querySum sel valAt 3353249 16384=pairTotal3353249_16384 := pair_interval_join sel valAt 3353249 8192 8192 pairTotal3361441_8192 pairTotal3353249_8192 okpairTotal3361441_8192 okpairTotal3353249_8192
def pairTotal3336865_32768 := pairTotal3353249_16384+pairTotal3336865_16384
theorem okpairTotal3336865_32768 : querySum sel valAt 3336865 32768=pairTotal3336865_32768 := pair_interval_join sel valAt 3336865 16384 16384 pairTotal3353249_16384 pairTotal3336865_16384 okpairTotal3353249_16384 okpairTotal3336865_16384
def pairTotal3304097_65536 := pairTotal3336865_32768+pairTotal3304097_32768
theorem okpairTotal3304097_65536 : querySum sel valAt 3304097 65536=pairTotal3304097_65536 := pair_interval_join sel valAt 3304097 32768 32768 pairTotal3336865_32768 pairTotal3304097_32768 okpairTotal3336865_32768 okpairTotal3304097_32768
def pairTotal3238561_131072 := pairTotal3304097_65536+pairTotal3238561_65536
theorem okpairTotal3238561_131072 : querySum sel valAt 3238561 131072=pairTotal3238561_131072 := pair_interval_join sel valAt 3238561 65536 65536 pairTotal3304097_65536 pairTotal3238561_65536 okpairTotal3304097_65536 okpairTotal3238561_65536
def pairTotal3369633_8192 := qv801+qv800
theorem okpairTotal3369633_8192 : querySum sel valAt 3369633 8192=pairTotal3369633_8192 := pair_interval_join sel valAt 3369633 4096 4096 qv801 qv800 qc801 qc800
def pairTotal3377825_8192 := qv803+qv802
theorem okpairTotal3377825_8192 : querySum sel valAt 3377825 8192=pairTotal3377825_8192 := pair_interval_join sel valAt 3377825 4096 4096 qv803 qv802 qc803 qc802
def pairTotal3369633_16384 := pairTotal3377825_8192+pairTotal3369633_8192
theorem okpairTotal3369633_16384 : querySum sel valAt 3369633 16384=pairTotal3369633_16384 := pair_interval_join sel valAt 3369633 8192 8192 pairTotal3377825_8192 pairTotal3369633_8192 okpairTotal3377825_8192 okpairTotal3369633_8192
def pairTotal3386017_8192 := qv805+qv804
theorem okpairTotal3386017_8192 : querySum sel valAt 3386017 8192=pairTotal3386017_8192 := pair_interval_join sel valAt 3386017 4096 4096 qv805 qv804 qc805 qc804
def pairTotal3394209_8192 := qv807+qv806
theorem okpairTotal3394209_8192 : querySum sel valAt 3394209 8192=pairTotal3394209_8192 := pair_interval_join sel valAt 3394209 4096 4096 qv807 qv806 qc807 qc806
def pairTotal3386017_16384 := pairTotal3394209_8192+pairTotal3386017_8192
theorem okpairTotal3386017_16384 : querySum sel valAt 3386017 16384=pairTotal3386017_16384 := pair_interval_join sel valAt 3386017 8192 8192 pairTotal3394209_8192 pairTotal3386017_8192 okpairTotal3394209_8192 okpairTotal3386017_8192
def pairTotal3369633_32768 := pairTotal3386017_16384+pairTotal3369633_16384
theorem okpairTotal3369633_32768 : querySum sel valAt 3369633 32768=pairTotal3369633_32768 := pair_interval_join sel valAt 3369633 16384 16384 pairTotal3386017_16384 pairTotal3369633_16384 okpairTotal3386017_16384 okpairTotal3369633_16384
def pairTotal3402401_8192 := qv809+qv808
theorem okpairTotal3402401_8192 : querySum sel valAt 3402401 8192=pairTotal3402401_8192 := pair_interval_join sel valAt 3402401 4096 4096 qv809 qv808 qc809 qc808
def pairTotal3410593_8192 := qv811+qv810
theorem okpairTotal3410593_8192 : querySum sel valAt 3410593 8192=pairTotal3410593_8192 := pair_interval_join sel valAt 3410593 4096 4096 qv811 qv810 qc811 qc810
def pairTotal3402401_16384 := pairTotal3410593_8192+pairTotal3402401_8192
theorem okpairTotal3402401_16384 : querySum sel valAt 3402401 16384=pairTotal3402401_16384 := pair_interval_join sel valAt 3402401 8192 8192 pairTotal3410593_8192 pairTotal3402401_8192 okpairTotal3410593_8192 okpairTotal3402401_8192
def pairTotal3418785_8192 := qv813+qv812
theorem okpairTotal3418785_8192 : querySum sel valAt 3418785 8192=pairTotal3418785_8192 := pair_interval_join sel valAt 3418785 4096 4096 qv813 qv812 qc813 qc812
def pairTotal3426977_8192 := qv815+qv814
theorem okpairTotal3426977_8192 : querySum sel valAt 3426977 8192=pairTotal3426977_8192 := pair_interval_join sel valAt 3426977 4096 4096 qv815 qv814 qc815 qc814
def pairTotal3418785_16384 := pairTotal3426977_8192+pairTotal3418785_8192
theorem okpairTotal3418785_16384 : querySum sel valAt 3418785 16384=pairTotal3418785_16384 := pair_interval_join sel valAt 3418785 8192 8192 pairTotal3426977_8192 pairTotal3418785_8192 okpairTotal3426977_8192 okpairTotal3418785_8192
def pairTotal3402401_32768 := pairTotal3418785_16384+pairTotal3402401_16384
theorem okpairTotal3402401_32768 : querySum sel valAt 3402401 32768=pairTotal3402401_32768 := pair_interval_join sel valAt 3402401 16384 16384 pairTotal3418785_16384 pairTotal3402401_16384 okpairTotal3418785_16384 okpairTotal3402401_16384
def pairTotal3369633_65536 := pairTotal3402401_32768+pairTotal3369633_32768
theorem okpairTotal3369633_65536 : querySum sel valAt 3369633 65536=pairTotal3369633_65536 := pair_interval_join sel valAt 3369633 32768 32768 pairTotal3402401_32768 pairTotal3369633_32768 okpairTotal3402401_32768 okpairTotal3369633_32768
def pairTotal3435169_8192 := qv817+qv816
theorem okpairTotal3435169_8192 : querySum sel valAt 3435169 8192=pairTotal3435169_8192 := pair_interval_join sel valAt 3435169 4096 4096 qv817 qv816 qc817 qc816
def pairTotal3443361_8192 := qv819+qv818
theorem okpairTotal3443361_8192 : querySum sel valAt 3443361 8192=pairTotal3443361_8192 := pair_interval_join sel valAt 3443361 4096 4096 qv819 qv818 qc819 qc818
def pairTotal3435169_16384 := pairTotal3443361_8192+pairTotal3435169_8192
theorem okpairTotal3435169_16384 : querySum sel valAt 3435169 16384=pairTotal3435169_16384 := pair_interval_join sel valAt 3435169 8192 8192 pairTotal3443361_8192 pairTotal3435169_8192 okpairTotal3443361_8192 okpairTotal3435169_8192
def pairTotal3451553_8192 := qv821+qv820
theorem okpairTotal3451553_8192 : querySum sel valAt 3451553 8192=pairTotal3451553_8192 := pair_interval_join sel valAt 3451553 4096 4096 qv821 qv820 qc821 qc820
def pairTotal3459745_8192 := qv823+qv822
theorem okpairTotal3459745_8192 : querySum sel valAt 3459745 8192=pairTotal3459745_8192 := pair_interval_join sel valAt 3459745 4096 4096 qv823 qv822 qc823 qc822
def pairTotal3451553_16384 := pairTotal3459745_8192+pairTotal3451553_8192
theorem okpairTotal3451553_16384 : querySum sel valAt 3451553 16384=pairTotal3451553_16384 := pair_interval_join sel valAt 3451553 8192 8192 pairTotal3459745_8192 pairTotal3451553_8192 okpairTotal3459745_8192 okpairTotal3451553_8192
def pairTotal3435169_32768 := pairTotal3451553_16384+pairTotal3435169_16384
theorem okpairTotal3435169_32768 : querySum sel valAt 3435169 32768=pairTotal3435169_32768 := pair_interval_join sel valAt 3435169 16384 16384 pairTotal3451553_16384 pairTotal3435169_16384 okpairTotal3451553_16384 okpairTotal3435169_16384
def pairTotal3467937_8192 := qv825+qv824
theorem okpairTotal3467937_8192 : querySum sel valAt 3467937 8192=pairTotal3467937_8192 := pair_interval_join sel valAt 3467937 4096 4096 qv825 qv824 qc825 qc824
def pairTotal3476129_8192 := qv827+qv826
theorem okpairTotal3476129_8192 : querySum sel valAt 3476129 8192=pairTotal3476129_8192 := pair_interval_join sel valAt 3476129 4096 4096 qv827 qv826 qc827 qc826
def pairTotal3467937_16384 := pairTotal3476129_8192+pairTotal3467937_8192
theorem okpairTotal3467937_16384 : querySum sel valAt 3467937 16384=pairTotal3467937_16384 := pair_interval_join sel valAt 3467937 8192 8192 pairTotal3476129_8192 pairTotal3467937_8192 okpairTotal3476129_8192 okpairTotal3467937_8192
def pairTotal3484321_8192 := qv829+qv828
theorem okpairTotal3484321_8192 : querySum sel valAt 3484321 8192=pairTotal3484321_8192 := pair_interval_join sel valAt 3484321 4096 4096 qv829 qv828 qc829 qc828
def pairTotal3492513_8192 := qv831+qv830
theorem okpairTotal3492513_8192 : querySum sel valAt 3492513 8192=pairTotal3492513_8192 := pair_interval_join sel valAt 3492513 4096 4096 qv831 qv830 qc831 qc830
def pairTotal3484321_16384 := pairTotal3492513_8192+pairTotal3484321_8192
theorem okpairTotal3484321_16384 : querySum sel valAt 3484321 16384=pairTotal3484321_16384 := pair_interval_join sel valAt 3484321 8192 8192 pairTotal3492513_8192 pairTotal3484321_8192 okpairTotal3492513_8192 okpairTotal3484321_8192
def pairTotal3467937_32768 := pairTotal3484321_16384+pairTotal3467937_16384
theorem okpairTotal3467937_32768 : querySum sel valAt 3467937 32768=pairTotal3467937_32768 := pair_interval_join sel valAt 3467937 16384 16384 pairTotal3484321_16384 pairTotal3467937_16384 okpairTotal3484321_16384 okpairTotal3467937_16384
def pairTotal3435169_65536 := pairTotal3467937_32768+pairTotal3435169_32768
theorem okpairTotal3435169_65536 : querySum sel valAt 3435169 65536=pairTotal3435169_65536 := pair_interval_join sel valAt 3435169 32768 32768 pairTotal3467937_32768 pairTotal3435169_32768 okpairTotal3467937_32768 okpairTotal3435169_32768
def pairTotal3369633_131072 := pairTotal3435169_65536+pairTotal3369633_65536
theorem okpairTotal3369633_131072 : querySum sel valAt 3369633 131072=pairTotal3369633_131072 := pair_interval_join sel valAt 3369633 65536 65536 pairTotal3435169_65536 pairTotal3369633_65536 okpairTotal3435169_65536 okpairTotal3369633_65536
def pairTotal3238561_262144 := pairTotal3369633_131072+pairTotal3238561_131072
theorem okpairTotal3238561_262144 : querySum sel valAt 3238561 262144=pairTotal3238561_262144 := pair_interval_join sel valAt 3238561 131072 131072 pairTotal3369633_131072 pairTotal3238561_131072 okpairTotal3369633_131072 okpairTotal3238561_131072
def pairTotal3500705_8192 := qv833+qv832
theorem okpairTotal3500705_8192 : querySum sel valAt 3500705 8192=pairTotal3500705_8192 := pair_interval_join sel valAt 3500705 4096 4096 qv833 qv832 qc833 qc832
def pairTotal3508897_8192 := qv835+qv834
theorem okpairTotal3508897_8192 : querySum sel valAt 3508897 8192=pairTotal3508897_8192 := pair_interval_join sel valAt 3508897 4096 4096 qv835 qv834 qc835 qc834
def pairTotal3500705_16384 := pairTotal3508897_8192+pairTotal3500705_8192
theorem okpairTotal3500705_16384 : querySum sel valAt 3500705 16384=pairTotal3500705_16384 := pair_interval_join sel valAt 3500705 8192 8192 pairTotal3508897_8192 pairTotal3500705_8192 okpairTotal3508897_8192 okpairTotal3500705_8192
def pairTotal3517089_8192 := qv837+qv836
theorem okpairTotal3517089_8192 : querySum sel valAt 3517089 8192=pairTotal3517089_8192 := pair_interval_join sel valAt 3517089 4096 4096 qv837 qv836 qc837 qc836
def pairTotal3525281_8192 := qv839+qv838
theorem okpairTotal3525281_8192 : querySum sel valAt 3525281 8192=pairTotal3525281_8192 := pair_interval_join sel valAt 3525281 4096 4096 qv839 qv838 qc839 qc838
def pairTotal3517089_16384 := pairTotal3525281_8192+pairTotal3517089_8192
theorem okpairTotal3517089_16384 : querySum sel valAt 3517089 16384=pairTotal3517089_16384 := pair_interval_join sel valAt 3517089 8192 8192 pairTotal3525281_8192 pairTotal3517089_8192 okpairTotal3525281_8192 okpairTotal3517089_8192
def pairTotal3500705_32768 := pairTotal3517089_16384+pairTotal3500705_16384
theorem okpairTotal3500705_32768 : querySum sel valAt 3500705 32768=pairTotal3500705_32768 := pair_interval_join sel valAt 3500705 16384 16384 pairTotal3517089_16384 pairTotal3500705_16384 okpairTotal3517089_16384 okpairTotal3500705_16384
def pairTotal3533473_8192 := qv841+qv840
theorem okpairTotal3533473_8192 : querySum sel valAt 3533473 8192=pairTotal3533473_8192 := pair_interval_join sel valAt 3533473 4096 4096 qv841 qv840 qc841 qc840
def pairTotal3541665_8192 := qv843+qv842
theorem okpairTotal3541665_8192 : querySum sel valAt 3541665 8192=pairTotal3541665_8192 := pair_interval_join sel valAt 3541665 4096 4096 qv843 qv842 qc843 qc842
def pairTotal3533473_16384 := pairTotal3541665_8192+pairTotal3533473_8192
theorem okpairTotal3533473_16384 : querySum sel valAt 3533473 16384=pairTotal3533473_16384 := pair_interval_join sel valAt 3533473 8192 8192 pairTotal3541665_8192 pairTotal3533473_8192 okpairTotal3541665_8192 okpairTotal3533473_8192
def pairTotal3549857_8192 := qv845+qv844
theorem okpairTotal3549857_8192 : querySum sel valAt 3549857 8192=pairTotal3549857_8192 := pair_interval_join sel valAt 3549857 4096 4096 qv845 qv844 qc845 qc844
def pairTotal3558049_8192 := qv847+qv846
theorem okpairTotal3558049_8192 : querySum sel valAt 3558049 8192=pairTotal3558049_8192 := pair_interval_join sel valAt 3558049 4096 4096 qv847 qv846 qc847 qc846
def pairTotal3549857_16384 := pairTotal3558049_8192+pairTotal3549857_8192
theorem okpairTotal3549857_16384 : querySum sel valAt 3549857 16384=pairTotal3549857_16384 := pair_interval_join sel valAt 3549857 8192 8192 pairTotal3558049_8192 pairTotal3549857_8192 okpairTotal3558049_8192 okpairTotal3549857_8192
def pairTotal3533473_32768 := pairTotal3549857_16384+pairTotal3533473_16384
theorem okpairTotal3533473_32768 : querySum sel valAt 3533473 32768=pairTotal3533473_32768 := pair_interval_join sel valAt 3533473 16384 16384 pairTotal3549857_16384 pairTotal3533473_16384 okpairTotal3549857_16384 okpairTotal3533473_16384
def pairTotal3500705_65536 := pairTotal3533473_32768+pairTotal3500705_32768
theorem okpairTotal3500705_65536 : querySum sel valAt 3500705 65536=pairTotal3500705_65536 := pair_interval_join sel valAt 3500705 32768 32768 pairTotal3533473_32768 pairTotal3500705_32768 okpairTotal3533473_32768 okpairTotal3500705_32768
def pairTotal3566241_8192 := qv849+qv848
theorem okpairTotal3566241_8192 : querySum sel valAt 3566241 8192=pairTotal3566241_8192 := pair_interval_join sel valAt 3566241 4096 4096 qv849 qv848 qc849 qc848
def pairTotal3574433_8192 := qv851+qv850
theorem okpairTotal3574433_8192 : querySum sel valAt 3574433 8192=pairTotal3574433_8192 := pair_interval_join sel valAt 3574433 4096 4096 qv851 qv850 qc851 qc850
def pairTotal3566241_16384 := pairTotal3574433_8192+pairTotal3566241_8192
theorem okpairTotal3566241_16384 : querySum sel valAt 3566241 16384=pairTotal3566241_16384 := pair_interval_join sel valAt 3566241 8192 8192 pairTotal3574433_8192 pairTotal3566241_8192 okpairTotal3574433_8192 okpairTotal3566241_8192
def pairTotal3582625_8192 := qv853+qv852
theorem okpairTotal3582625_8192 : querySum sel valAt 3582625 8192=pairTotal3582625_8192 := pair_interval_join sel valAt 3582625 4096 4096 qv853 qv852 qc853 qc852
def pairTotal3590817_8192 := qv855+qv854
theorem okpairTotal3590817_8192 : querySum sel valAt 3590817 8192=pairTotal3590817_8192 := pair_interval_join sel valAt 3590817 4096 4096 qv855 qv854 qc855 qc854
def pairTotal3582625_16384 := pairTotal3590817_8192+pairTotal3582625_8192
theorem okpairTotal3582625_16384 : querySum sel valAt 3582625 16384=pairTotal3582625_16384 := pair_interval_join sel valAt 3582625 8192 8192 pairTotal3590817_8192 pairTotal3582625_8192 okpairTotal3590817_8192 okpairTotal3582625_8192
def pairTotal3566241_32768 := pairTotal3582625_16384+pairTotal3566241_16384
theorem okpairTotal3566241_32768 : querySum sel valAt 3566241 32768=pairTotal3566241_32768 := pair_interval_join sel valAt 3566241 16384 16384 pairTotal3582625_16384 pairTotal3566241_16384 okpairTotal3582625_16384 okpairTotal3566241_16384
def pairTotal3599009_8192 := qv857+qv856
theorem okpairTotal3599009_8192 : querySum sel valAt 3599009 8192=pairTotal3599009_8192 := pair_interval_join sel valAt 3599009 4096 4096 qv857 qv856 qc857 qc856
def pairTotal3607201_8192 := qv859+qv858
theorem okpairTotal3607201_8192 : querySum sel valAt 3607201 8192=pairTotal3607201_8192 := pair_interval_join sel valAt 3607201 4096 4096 qv859 qv858 qc859 qc858
def pairTotal3599009_16384 := pairTotal3607201_8192+pairTotal3599009_8192
theorem okpairTotal3599009_16384 : querySum sel valAt 3599009 16384=pairTotal3599009_16384 := pair_interval_join sel valAt 3599009 8192 8192 pairTotal3607201_8192 pairTotal3599009_8192 okpairTotal3607201_8192 okpairTotal3599009_8192
def pairTotal3615393_8192 := qv861+qv860
theorem okpairTotal3615393_8192 : querySum sel valAt 3615393 8192=pairTotal3615393_8192 := pair_interval_join sel valAt 3615393 4096 4096 qv861 qv860 qc861 qc860
def pairTotal3623585_8192 := qv863+qv862
theorem okpairTotal3623585_8192 : querySum sel valAt 3623585 8192=pairTotal3623585_8192 := pair_interval_join sel valAt 3623585 4096 4096 qv863 qv862 qc863 qc862
def pairTotal3615393_16384 := pairTotal3623585_8192+pairTotal3615393_8192
theorem okpairTotal3615393_16384 : querySum sel valAt 3615393 16384=pairTotal3615393_16384 := pair_interval_join sel valAt 3615393 8192 8192 pairTotal3623585_8192 pairTotal3615393_8192 okpairTotal3623585_8192 okpairTotal3615393_8192
def pairTotal3599009_32768 := pairTotal3615393_16384+pairTotal3599009_16384
theorem okpairTotal3599009_32768 : querySum sel valAt 3599009 32768=pairTotal3599009_32768 := pair_interval_join sel valAt 3599009 16384 16384 pairTotal3615393_16384 pairTotal3599009_16384 okpairTotal3615393_16384 okpairTotal3599009_16384
def pairTotal3566241_65536 := pairTotal3599009_32768+pairTotal3566241_32768
theorem okpairTotal3566241_65536 : querySum sel valAt 3566241 65536=pairTotal3566241_65536 := pair_interval_join sel valAt 3566241 32768 32768 pairTotal3599009_32768 pairTotal3566241_32768 okpairTotal3599009_32768 okpairTotal3566241_32768
def pairTotal3500705_131072 := pairTotal3566241_65536+pairTotal3500705_65536
theorem okpairTotal3500705_131072 : querySum sel valAt 3500705 131072=pairTotal3500705_131072 := pair_interval_join sel valAt 3500705 65536 65536 pairTotal3566241_65536 pairTotal3500705_65536 okpairTotal3566241_65536 okpairTotal3500705_65536
def pairTotal3631777_8192 := qv865+qv864
theorem okpairTotal3631777_8192 : querySum sel valAt 3631777 8192=pairTotal3631777_8192 := pair_interval_join sel valAt 3631777 4096 4096 qv865 qv864 qc865 qc864
def pairTotal3639969_8192 := qv867+qv866
theorem okpairTotal3639969_8192 : querySum sel valAt 3639969 8192=pairTotal3639969_8192 := pair_interval_join sel valAt 3639969 4096 4096 qv867 qv866 qc867 qc866
def pairTotal3631777_16384 := pairTotal3639969_8192+pairTotal3631777_8192
theorem okpairTotal3631777_16384 : querySum sel valAt 3631777 16384=pairTotal3631777_16384 := pair_interval_join sel valAt 3631777 8192 8192 pairTotal3639969_8192 pairTotal3631777_8192 okpairTotal3639969_8192 okpairTotal3631777_8192
def pairTotal3648161_8192 := qv869+qv868
theorem okpairTotal3648161_8192 : querySum sel valAt 3648161 8192=pairTotal3648161_8192 := pair_interval_join sel valAt 3648161 4096 4096 qv869 qv868 qc869 qc868
def pairTotal3656353_8192 := qv871+qv870
theorem okpairTotal3656353_8192 : querySum sel valAt 3656353 8192=pairTotal3656353_8192 := pair_interval_join sel valAt 3656353 4096 4096 qv871 qv870 qc871 qc870
def pairTotal3648161_16384 := pairTotal3656353_8192+pairTotal3648161_8192
theorem okpairTotal3648161_16384 : querySum sel valAt 3648161 16384=pairTotal3648161_16384 := pair_interval_join sel valAt 3648161 8192 8192 pairTotal3656353_8192 pairTotal3648161_8192 okpairTotal3656353_8192 okpairTotal3648161_8192
def pairTotal3631777_32768 := pairTotal3648161_16384+pairTotal3631777_16384
theorem okpairTotal3631777_32768 : querySum sel valAt 3631777 32768=pairTotal3631777_32768 := pair_interval_join sel valAt 3631777 16384 16384 pairTotal3648161_16384 pairTotal3631777_16384 okpairTotal3648161_16384 okpairTotal3631777_16384
def pairTotal3664545_8192 := qv873+qv872
theorem okpairTotal3664545_8192 : querySum sel valAt 3664545 8192=pairTotal3664545_8192 := pair_interval_join sel valAt 3664545 4096 4096 qv873 qv872 qc873 qc872
def pairTotal3672737_8192 := qv875+qv874
theorem okpairTotal3672737_8192 : querySum sel valAt 3672737 8192=pairTotal3672737_8192 := pair_interval_join sel valAt 3672737 4096 4096 qv875 qv874 qc875 qc874
def pairTotal3664545_16384 := pairTotal3672737_8192+pairTotal3664545_8192
theorem okpairTotal3664545_16384 : querySum sel valAt 3664545 16384=pairTotal3664545_16384 := pair_interval_join sel valAt 3664545 8192 8192 pairTotal3672737_8192 pairTotal3664545_8192 okpairTotal3672737_8192 okpairTotal3664545_8192
def pairTotal3680929_8192 := qv877+qv876
theorem okpairTotal3680929_8192 : querySum sel valAt 3680929 8192=pairTotal3680929_8192 := pair_interval_join sel valAt 3680929 4096 4096 qv877 qv876 qc877 qc876
def pairTotal3689121_8192 := qv879+qv878
theorem okpairTotal3689121_8192 : querySum sel valAt 3689121 8192=pairTotal3689121_8192 := pair_interval_join sel valAt 3689121 4096 4096 qv879 qv878 qc879 qc878
def pairTotal3680929_16384 := pairTotal3689121_8192+pairTotal3680929_8192
theorem okpairTotal3680929_16384 : querySum sel valAt 3680929 16384=pairTotal3680929_16384 := pair_interval_join sel valAt 3680929 8192 8192 pairTotal3689121_8192 pairTotal3680929_8192 okpairTotal3689121_8192 okpairTotal3680929_8192
def pairTotal3664545_32768 := pairTotal3680929_16384+pairTotal3664545_16384
theorem okpairTotal3664545_32768 : querySum sel valAt 3664545 32768=pairTotal3664545_32768 := pair_interval_join sel valAt 3664545 16384 16384 pairTotal3680929_16384 pairTotal3664545_16384 okpairTotal3680929_16384 okpairTotal3664545_16384
def pairTotal3631777_65536 := pairTotal3664545_32768+pairTotal3631777_32768
theorem okpairTotal3631777_65536 : querySum sel valAt 3631777 65536=pairTotal3631777_65536 := pair_interval_join sel valAt 3631777 32768 32768 pairTotal3664545_32768 pairTotal3631777_32768 okpairTotal3664545_32768 okpairTotal3631777_32768
def pairTotal3697313_8192 := qv881+qv880
theorem okpairTotal3697313_8192 : querySum sel valAt 3697313 8192=pairTotal3697313_8192 := pair_interval_join sel valAt 3697313 4096 4096 qv881 qv880 qc881 qc880
def pairTotal3705505_8192 := qv883+qv882
theorem okpairTotal3705505_8192 : querySum sel valAt 3705505 8192=pairTotal3705505_8192 := pair_interval_join sel valAt 3705505 4096 4096 qv883 qv882 qc883 qc882
def pairTotal3697313_16384 := pairTotal3705505_8192+pairTotal3697313_8192
theorem okpairTotal3697313_16384 : querySum sel valAt 3697313 16384=pairTotal3697313_16384 := pair_interval_join sel valAt 3697313 8192 8192 pairTotal3705505_8192 pairTotal3697313_8192 okpairTotal3705505_8192 okpairTotal3697313_8192
def pairTotal3713697_8192 := qv885+qv884
theorem okpairTotal3713697_8192 : querySum sel valAt 3713697 8192=pairTotal3713697_8192 := pair_interval_join sel valAt 3713697 4096 4096 qv885 qv884 qc885 qc884
def pairTotal3721889_8192 := qv887+qv886
theorem okpairTotal3721889_8192 : querySum sel valAt 3721889 8192=pairTotal3721889_8192 := pair_interval_join sel valAt 3721889 4096 4096 qv887 qv886 qc887 qc886
def pairTotal3713697_16384 := pairTotal3721889_8192+pairTotal3713697_8192
theorem okpairTotal3713697_16384 : querySum sel valAt 3713697 16384=pairTotal3713697_16384 := pair_interval_join sel valAt 3713697 8192 8192 pairTotal3721889_8192 pairTotal3713697_8192 okpairTotal3721889_8192 okpairTotal3713697_8192
def pairTotal3697313_32768 := pairTotal3713697_16384+pairTotal3697313_16384
theorem okpairTotal3697313_32768 : querySum sel valAt 3697313 32768=pairTotal3697313_32768 := pair_interval_join sel valAt 3697313 16384 16384 pairTotal3713697_16384 pairTotal3697313_16384 okpairTotal3713697_16384 okpairTotal3697313_16384
def pairTotal3730081_8192 := qv889+qv888
theorem okpairTotal3730081_8192 : querySum sel valAt 3730081 8192=pairTotal3730081_8192 := pair_interval_join sel valAt 3730081 4096 4096 qv889 qv888 qc889 qc888
def pairTotal3738273_8192 := qv891+qv890
theorem okpairTotal3738273_8192 : querySum sel valAt 3738273 8192=pairTotal3738273_8192 := pair_interval_join sel valAt 3738273 4096 4096 qv891 qv890 qc891 qc890
def pairTotal3730081_16384 := pairTotal3738273_8192+pairTotal3730081_8192
theorem okpairTotal3730081_16384 : querySum sel valAt 3730081 16384=pairTotal3730081_16384 := pair_interval_join sel valAt 3730081 8192 8192 pairTotal3738273_8192 pairTotal3730081_8192 okpairTotal3738273_8192 okpairTotal3730081_8192
def pairTotal3746465_8192 := qv893+qv892
theorem okpairTotal3746465_8192 : querySum sel valAt 3746465 8192=pairTotal3746465_8192 := pair_interval_join sel valAt 3746465 4096 4096 qv893 qv892 qc893 qc892
def pairTotal3754657_8192 := qv895+qv894
theorem okpairTotal3754657_8192 : querySum sel valAt 3754657 8192=pairTotal3754657_8192 := pair_interval_join sel valAt 3754657 4096 4096 qv895 qv894 qc895 qc894
def pairTotal3746465_16384 := pairTotal3754657_8192+pairTotal3746465_8192
theorem okpairTotal3746465_16384 : querySum sel valAt 3746465 16384=pairTotal3746465_16384 := pair_interval_join sel valAt 3746465 8192 8192 pairTotal3754657_8192 pairTotal3746465_8192 okpairTotal3754657_8192 okpairTotal3746465_8192
def pairTotal3730081_32768 := pairTotal3746465_16384+pairTotal3730081_16384
theorem okpairTotal3730081_32768 : querySum sel valAt 3730081 32768=pairTotal3730081_32768 := pair_interval_join sel valAt 3730081 16384 16384 pairTotal3746465_16384 pairTotal3730081_16384 okpairTotal3746465_16384 okpairTotal3730081_16384
def pairTotal3697313_65536 := pairTotal3730081_32768+pairTotal3697313_32768
theorem okpairTotal3697313_65536 : querySum sel valAt 3697313 65536=pairTotal3697313_65536 := pair_interval_join sel valAt 3697313 32768 32768 pairTotal3730081_32768 pairTotal3697313_32768 okpairTotal3730081_32768 okpairTotal3697313_32768
def pairTotal3631777_131072 := pairTotal3697313_65536+pairTotal3631777_65536
theorem okpairTotal3631777_131072 : querySum sel valAt 3631777 131072=pairTotal3631777_131072 := pair_interval_join sel valAt 3631777 65536 65536 pairTotal3697313_65536 pairTotal3631777_65536 okpairTotal3697313_65536 okpairTotal3631777_65536
def pairTotal3500705_262144 := pairTotal3631777_131072+pairTotal3500705_131072
theorem okpairTotal3500705_262144 : querySum sel valAt 3500705 262144=pairTotal3500705_262144 := pair_interval_join sel valAt 3500705 131072 131072 pairTotal3631777_131072 pairTotal3500705_131072 okpairTotal3631777_131072 okpairTotal3500705_131072
def pairTotal3238561_524288 := pairTotal3500705_262144+pairTotal3238561_262144
theorem okpairTotal3238561_524288 : querySum sel valAt 3238561 524288=pairTotal3238561_524288 := pair_interval_join sel valAt 3238561 262144 262144 pairTotal3500705_262144 pairTotal3238561_262144 okpairTotal3500705_262144 okpairTotal3238561_262144
end FiroozCount.WordCert14
