import PairGroups
import Word14Q112
import Word14Q113
import Word14Q114
import Word14Q115
import Word14Q116
import Word14Q117
import Word14Q118
import Word14Q119
import Word14Q120
import Word14Q121
import Word14Q122
import Word14Q123
import Word14Q124
import Word14Q125
import Word14Q126
import Word14Q127
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal3762849_8192 := qv897+qv896
theorem okpairTotal3762849_8192 : querySum sel valAt 3762849 8192=pairTotal3762849_8192 := pair_interval_join sel valAt 3762849 4096 4096 qv897 qv896 qc897 qc896
def pairTotal3771041_8192 := qv899+qv898
theorem okpairTotal3771041_8192 : querySum sel valAt 3771041 8192=pairTotal3771041_8192 := pair_interval_join sel valAt 3771041 4096 4096 qv899 qv898 qc899 qc898
def pairTotal3762849_16384 := pairTotal3771041_8192+pairTotal3762849_8192
theorem okpairTotal3762849_16384 : querySum sel valAt 3762849 16384=pairTotal3762849_16384 := pair_interval_join sel valAt 3762849 8192 8192 pairTotal3771041_8192 pairTotal3762849_8192 okpairTotal3771041_8192 okpairTotal3762849_8192
def pairTotal3779233_8192 := qv901+qv900
theorem okpairTotal3779233_8192 : querySum sel valAt 3779233 8192=pairTotal3779233_8192 := pair_interval_join sel valAt 3779233 4096 4096 qv901 qv900 qc901 qc900
def pairTotal3787425_8192 := qv903+qv902
theorem okpairTotal3787425_8192 : querySum sel valAt 3787425 8192=pairTotal3787425_8192 := pair_interval_join sel valAt 3787425 4096 4096 qv903 qv902 qc903 qc902
def pairTotal3779233_16384 := pairTotal3787425_8192+pairTotal3779233_8192
theorem okpairTotal3779233_16384 : querySum sel valAt 3779233 16384=pairTotal3779233_16384 := pair_interval_join sel valAt 3779233 8192 8192 pairTotal3787425_8192 pairTotal3779233_8192 okpairTotal3787425_8192 okpairTotal3779233_8192
def pairTotal3762849_32768 := pairTotal3779233_16384+pairTotal3762849_16384
theorem okpairTotal3762849_32768 : querySum sel valAt 3762849 32768=pairTotal3762849_32768 := pair_interval_join sel valAt 3762849 16384 16384 pairTotal3779233_16384 pairTotal3762849_16384 okpairTotal3779233_16384 okpairTotal3762849_16384
def pairTotal3795617_8192 := qv905+qv904
theorem okpairTotal3795617_8192 : querySum sel valAt 3795617 8192=pairTotal3795617_8192 := pair_interval_join sel valAt 3795617 4096 4096 qv905 qv904 qc905 qc904
def pairTotal3803809_8192 := qv907+qv906
theorem okpairTotal3803809_8192 : querySum sel valAt 3803809 8192=pairTotal3803809_8192 := pair_interval_join sel valAt 3803809 4096 4096 qv907 qv906 qc907 qc906
def pairTotal3795617_16384 := pairTotal3803809_8192+pairTotal3795617_8192
theorem okpairTotal3795617_16384 : querySum sel valAt 3795617 16384=pairTotal3795617_16384 := pair_interval_join sel valAt 3795617 8192 8192 pairTotal3803809_8192 pairTotal3795617_8192 okpairTotal3803809_8192 okpairTotal3795617_8192
def pairTotal3812001_8192 := qv909+qv908
theorem okpairTotal3812001_8192 : querySum sel valAt 3812001 8192=pairTotal3812001_8192 := pair_interval_join sel valAt 3812001 4096 4096 qv909 qv908 qc909 qc908
def pairTotal3820193_8192 := qv911+qv910
theorem okpairTotal3820193_8192 : querySum sel valAt 3820193 8192=pairTotal3820193_8192 := pair_interval_join sel valAt 3820193 4096 4096 qv911 qv910 qc911 qc910
def pairTotal3812001_16384 := pairTotal3820193_8192+pairTotal3812001_8192
theorem okpairTotal3812001_16384 : querySum sel valAt 3812001 16384=pairTotal3812001_16384 := pair_interval_join sel valAt 3812001 8192 8192 pairTotal3820193_8192 pairTotal3812001_8192 okpairTotal3820193_8192 okpairTotal3812001_8192
def pairTotal3795617_32768 := pairTotal3812001_16384+pairTotal3795617_16384
theorem okpairTotal3795617_32768 : querySum sel valAt 3795617 32768=pairTotal3795617_32768 := pair_interval_join sel valAt 3795617 16384 16384 pairTotal3812001_16384 pairTotal3795617_16384 okpairTotal3812001_16384 okpairTotal3795617_16384
def pairTotal3762849_65536 := pairTotal3795617_32768+pairTotal3762849_32768
theorem okpairTotal3762849_65536 : querySum sel valAt 3762849 65536=pairTotal3762849_65536 := pair_interval_join sel valAt 3762849 32768 32768 pairTotal3795617_32768 pairTotal3762849_32768 okpairTotal3795617_32768 okpairTotal3762849_32768
def pairTotal3828385_8192 := qv913+qv912
theorem okpairTotal3828385_8192 : querySum sel valAt 3828385 8192=pairTotal3828385_8192 := pair_interval_join sel valAt 3828385 4096 4096 qv913 qv912 qc913 qc912
def pairTotal3836577_8192 := qv915+qv914
theorem okpairTotal3836577_8192 : querySum sel valAt 3836577 8192=pairTotal3836577_8192 := pair_interval_join sel valAt 3836577 4096 4096 qv915 qv914 qc915 qc914
def pairTotal3828385_16384 := pairTotal3836577_8192+pairTotal3828385_8192
theorem okpairTotal3828385_16384 : querySum sel valAt 3828385 16384=pairTotal3828385_16384 := pair_interval_join sel valAt 3828385 8192 8192 pairTotal3836577_8192 pairTotal3828385_8192 okpairTotal3836577_8192 okpairTotal3828385_8192
def pairTotal3844769_8192 := qv917+qv916
theorem okpairTotal3844769_8192 : querySum sel valAt 3844769 8192=pairTotal3844769_8192 := pair_interval_join sel valAt 3844769 4096 4096 qv917 qv916 qc917 qc916
def pairTotal3852961_8192 := qv919+qv918
theorem okpairTotal3852961_8192 : querySum sel valAt 3852961 8192=pairTotal3852961_8192 := pair_interval_join sel valAt 3852961 4096 4096 qv919 qv918 qc919 qc918
def pairTotal3844769_16384 := pairTotal3852961_8192+pairTotal3844769_8192
theorem okpairTotal3844769_16384 : querySum sel valAt 3844769 16384=pairTotal3844769_16384 := pair_interval_join sel valAt 3844769 8192 8192 pairTotal3852961_8192 pairTotal3844769_8192 okpairTotal3852961_8192 okpairTotal3844769_8192
def pairTotal3828385_32768 := pairTotal3844769_16384+pairTotal3828385_16384
theorem okpairTotal3828385_32768 : querySum sel valAt 3828385 32768=pairTotal3828385_32768 := pair_interval_join sel valAt 3828385 16384 16384 pairTotal3844769_16384 pairTotal3828385_16384 okpairTotal3844769_16384 okpairTotal3828385_16384
def pairTotal3861153_8192 := qv921+qv920
theorem okpairTotal3861153_8192 : querySum sel valAt 3861153 8192=pairTotal3861153_8192 := pair_interval_join sel valAt 3861153 4096 4096 qv921 qv920 qc921 qc920
def pairTotal3869345_8192 := qv923+qv922
theorem okpairTotal3869345_8192 : querySum sel valAt 3869345 8192=pairTotal3869345_8192 := pair_interval_join sel valAt 3869345 4096 4096 qv923 qv922 qc923 qc922
def pairTotal3861153_16384 := pairTotal3869345_8192+pairTotal3861153_8192
theorem okpairTotal3861153_16384 : querySum sel valAt 3861153 16384=pairTotal3861153_16384 := pair_interval_join sel valAt 3861153 8192 8192 pairTotal3869345_8192 pairTotal3861153_8192 okpairTotal3869345_8192 okpairTotal3861153_8192
def pairTotal3877537_8192 := qv925+qv924
theorem okpairTotal3877537_8192 : querySum sel valAt 3877537 8192=pairTotal3877537_8192 := pair_interval_join sel valAt 3877537 4096 4096 qv925 qv924 qc925 qc924
def pairTotal3885729_8192 := qv927+qv926
theorem okpairTotal3885729_8192 : querySum sel valAt 3885729 8192=pairTotal3885729_8192 := pair_interval_join sel valAt 3885729 4096 4096 qv927 qv926 qc927 qc926
def pairTotal3877537_16384 := pairTotal3885729_8192+pairTotal3877537_8192
theorem okpairTotal3877537_16384 : querySum sel valAt 3877537 16384=pairTotal3877537_16384 := pair_interval_join sel valAt 3877537 8192 8192 pairTotal3885729_8192 pairTotal3877537_8192 okpairTotal3885729_8192 okpairTotal3877537_8192
def pairTotal3861153_32768 := pairTotal3877537_16384+pairTotal3861153_16384
theorem okpairTotal3861153_32768 : querySum sel valAt 3861153 32768=pairTotal3861153_32768 := pair_interval_join sel valAt 3861153 16384 16384 pairTotal3877537_16384 pairTotal3861153_16384 okpairTotal3877537_16384 okpairTotal3861153_16384
def pairTotal3828385_65536 := pairTotal3861153_32768+pairTotal3828385_32768
theorem okpairTotal3828385_65536 : querySum sel valAt 3828385 65536=pairTotal3828385_65536 := pair_interval_join sel valAt 3828385 32768 32768 pairTotal3861153_32768 pairTotal3828385_32768 okpairTotal3861153_32768 okpairTotal3828385_32768
def pairTotal3762849_131072 := pairTotal3828385_65536+pairTotal3762849_65536
theorem okpairTotal3762849_131072 : querySum sel valAt 3762849 131072=pairTotal3762849_131072 := pair_interval_join sel valAt 3762849 65536 65536 pairTotal3828385_65536 pairTotal3762849_65536 okpairTotal3828385_65536 okpairTotal3762849_65536
def pairTotal3893921_8192 := qv929+qv928
theorem okpairTotal3893921_8192 : querySum sel valAt 3893921 8192=pairTotal3893921_8192 := pair_interval_join sel valAt 3893921 4096 4096 qv929 qv928 qc929 qc928
def pairTotal3902113_8192 := qv931+qv930
theorem okpairTotal3902113_8192 : querySum sel valAt 3902113 8192=pairTotal3902113_8192 := pair_interval_join sel valAt 3902113 4096 4096 qv931 qv930 qc931 qc930
def pairTotal3893921_16384 := pairTotal3902113_8192+pairTotal3893921_8192
theorem okpairTotal3893921_16384 : querySum sel valAt 3893921 16384=pairTotal3893921_16384 := pair_interval_join sel valAt 3893921 8192 8192 pairTotal3902113_8192 pairTotal3893921_8192 okpairTotal3902113_8192 okpairTotal3893921_8192
def pairTotal3910305_8192 := qv933+qv932
theorem okpairTotal3910305_8192 : querySum sel valAt 3910305 8192=pairTotal3910305_8192 := pair_interval_join sel valAt 3910305 4096 4096 qv933 qv932 qc933 qc932
def pairTotal3918497_8192 := qv935+qv934
theorem okpairTotal3918497_8192 : querySum sel valAt 3918497 8192=pairTotal3918497_8192 := pair_interval_join sel valAt 3918497 4096 4096 qv935 qv934 qc935 qc934
def pairTotal3910305_16384 := pairTotal3918497_8192+pairTotal3910305_8192
theorem okpairTotal3910305_16384 : querySum sel valAt 3910305 16384=pairTotal3910305_16384 := pair_interval_join sel valAt 3910305 8192 8192 pairTotal3918497_8192 pairTotal3910305_8192 okpairTotal3918497_8192 okpairTotal3910305_8192
def pairTotal3893921_32768 := pairTotal3910305_16384+pairTotal3893921_16384
theorem okpairTotal3893921_32768 : querySum sel valAt 3893921 32768=pairTotal3893921_32768 := pair_interval_join sel valAt 3893921 16384 16384 pairTotal3910305_16384 pairTotal3893921_16384 okpairTotal3910305_16384 okpairTotal3893921_16384
def pairTotal3926689_8192 := qv937+qv936
theorem okpairTotal3926689_8192 : querySum sel valAt 3926689 8192=pairTotal3926689_8192 := pair_interval_join sel valAt 3926689 4096 4096 qv937 qv936 qc937 qc936
def pairTotal3934881_8192 := qv939+qv938
theorem okpairTotal3934881_8192 : querySum sel valAt 3934881 8192=pairTotal3934881_8192 := pair_interval_join sel valAt 3934881 4096 4096 qv939 qv938 qc939 qc938
def pairTotal3926689_16384 := pairTotal3934881_8192+pairTotal3926689_8192
theorem okpairTotal3926689_16384 : querySum sel valAt 3926689 16384=pairTotal3926689_16384 := pair_interval_join sel valAt 3926689 8192 8192 pairTotal3934881_8192 pairTotal3926689_8192 okpairTotal3934881_8192 okpairTotal3926689_8192
def pairTotal3943073_8192 := qv941+qv940
theorem okpairTotal3943073_8192 : querySum sel valAt 3943073 8192=pairTotal3943073_8192 := pair_interval_join sel valAt 3943073 4096 4096 qv941 qv940 qc941 qc940
def pairTotal3951265_8192 := qv943+qv942
theorem okpairTotal3951265_8192 : querySum sel valAt 3951265 8192=pairTotal3951265_8192 := pair_interval_join sel valAt 3951265 4096 4096 qv943 qv942 qc943 qc942
def pairTotal3943073_16384 := pairTotal3951265_8192+pairTotal3943073_8192
theorem okpairTotal3943073_16384 : querySum sel valAt 3943073 16384=pairTotal3943073_16384 := pair_interval_join sel valAt 3943073 8192 8192 pairTotal3951265_8192 pairTotal3943073_8192 okpairTotal3951265_8192 okpairTotal3943073_8192
def pairTotal3926689_32768 := pairTotal3943073_16384+pairTotal3926689_16384
theorem okpairTotal3926689_32768 : querySum sel valAt 3926689 32768=pairTotal3926689_32768 := pair_interval_join sel valAt 3926689 16384 16384 pairTotal3943073_16384 pairTotal3926689_16384 okpairTotal3943073_16384 okpairTotal3926689_16384
def pairTotal3893921_65536 := pairTotal3926689_32768+pairTotal3893921_32768
theorem okpairTotal3893921_65536 : querySum sel valAt 3893921 65536=pairTotal3893921_65536 := pair_interval_join sel valAt 3893921 32768 32768 pairTotal3926689_32768 pairTotal3893921_32768 okpairTotal3926689_32768 okpairTotal3893921_32768
def pairTotal3959457_8192 := qv945+qv944
theorem okpairTotal3959457_8192 : querySum sel valAt 3959457 8192=pairTotal3959457_8192 := pair_interval_join sel valAt 3959457 4096 4096 qv945 qv944 qc945 qc944
def pairTotal3967649_8192 := qv947+qv946
theorem okpairTotal3967649_8192 : querySum sel valAt 3967649 8192=pairTotal3967649_8192 := pair_interval_join sel valAt 3967649 4096 4096 qv947 qv946 qc947 qc946
def pairTotal3959457_16384 := pairTotal3967649_8192+pairTotal3959457_8192
theorem okpairTotal3959457_16384 : querySum sel valAt 3959457 16384=pairTotal3959457_16384 := pair_interval_join sel valAt 3959457 8192 8192 pairTotal3967649_8192 pairTotal3959457_8192 okpairTotal3967649_8192 okpairTotal3959457_8192
def pairTotal3975841_8192 := qv949+qv948
theorem okpairTotal3975841_8192 : querySum sel valAt 3975841 8192=pairTotal3975841_8192 := pair_interval_join sel valAt 3975841 4096 4096 qv949 qv948 qc949 qc948
def pairTotal3984033_8192 := qv951+qv950
theorem okpairTotal3984033_8192 : querySum sel valAt 3984033 8192=pairTotal3984033_8192 := pair_interval_join sel valAt 3984033 4096 4096 qv951 qv950 qc951 qc950
def pairTotal3975841_16384 := pairTotal3984033_8192+pairTotal3975841_8192
theorem okpairTotal3975841_16384 : querySum sel valAt 3975841 16384=pairTotal3975841_16384 := pair_interval_join sel valAt 3975841 8192 8192 pairTotal3984033_8192 pairTotal3975841_8192 okpairTotal3984033_8192 okpairTotal3975841_8192
def pairTotal3959457_32768 := pairTotal3975841_16384+pairTotal3959457_16384
theorem okpairTotal3959457_32768 : querySum sel valAt 3959457 32768=pairTotal3959457_32768 := pair_interval_join sel valAt 3959457 16384 16384 pairTotal3975841_16384 pairTotal3959457_16384 okpairTotal3975841_16384 okpairTotal3959457_16384
def pairTotal3992225_8192 := qv953+qv952
theorem okpairTotal3992225_8192 : querySum sel valAt 3992225 8192=pairTotal3992225_8192 := pair_interval_join sel valAt 3992225 4096 4096 qv953 qv952 qc953 qc952
def pairTotal4000417_8192 := qv955+qv954
theorem okpairTotal4000417_8192 : querySum sel valAt 4000417 8192=pairTotal4000417_8192 := pair_interval_join sel valAt 4000417 4096 4096 qv955 qv954 qc955 qc954
def pairTotal3992225_16384 := pairTotal4000417_8192+pairTotal3992225_8192
theorem okpairTotal3992225_16384 : querySum sel valAt 3992225 16384=pairTotal3992225_16384 := pair_interval_join sel valAt 3992225 8192 8192 pairTotal4000417_8192 pairTotal3992225_8192 okpairTotal4000417_8192 okpairTotal3992225_8192
def pairTotal4008609_8192 := qv957+qv956
theorem okpairTotal4008609_8192 : querySum sel valAt 4008609 8192=pairTotal4008609_8192 := pair_interval_join sel valAt 4008609 4096 4096 qv957 qv956 qc957 qc956
def pairTotal4016801_8192 := qv959+qv958
theorem okpairTotal4016801_8192 : querySum sel valAt 4016801 8192=pairTotal4016801_8192 := pair_interval_join sel valAt 4016801 4096 4096 qv959 qv958 qc959 qc958
def pairTotal4008609_16384 := pairTotal4016801_8192+pairTotal4008609_8192
theorem okpairTotal4008609_16384 : querySum sel valAt 4008609 16384=pairTotal4008609_16384 := pair_interval_join sel valAt 4008609 8192 8192 pairTotal4016801_8192 pairTotal4008609_8192 okpairTotal4016801_8192 okpairTotal4008609_8192
def pairTotal3992225_32768 := pairTotal4008609_16384+pairTotal3992225_16384
theorem okpairTotal3992225_32768 : querySum sel valAt 3992225 32768=pairTotal3992225_32768 := pair_interval_join sel valAt 3992225 16384 16384 pairTotal4008609_16384 pairTotal3992225_16384 okpairTotal4008609_16384 okpairTotal3992225_16384
def pairTotal3959457_65536 := pairTotal3992225_32768+pairTotal3959457_32768
theorem okpairTotal3959457_65536 : querySum sel valAt 3959457 65536=pairTotal3959457_65536 := pair_interval_join sel valAt 3959457 32768 32768 pairTotal3992225_32768 pairTotal3959457_32768 okpairTotal3992225_32768 okpairTotal3959457_32768
def pairTotal3893921_131072 := pairTotal3959457_65536+pairTotal3893921_65536
theorem okpairTotal3893921_131072 : querySum sel valAt 3893921 131072=pairTotal3893921_131072 := pair_interval_join sel valAt 3893921 65536 65536 pairTotal3959457_65536 pairTotal3893921_65536 okpairTotal3959457_65536 okpairTotal3893921_65536
def pairTotal3762849_262144 := pairTotal3893921_131072+pairTotal3762849_131072
theorem okpairTotal3762849_262144 : querySum sel valAt 3762849 262144=pairTotal3762849_262144 := pair_interval_join sel valAt 3762849 131072 131072 pairTotal3893921_131072 pairTotal3762849_131072 okpairTotal3893921_131072 okpairTotal3762849_131072
def pairTotal4024993_8192 := qv961+qv960
theorem okpairTotal4024993_8192 : querySum sel valAt 4024993 8192=pairTotal4024993_8192 := pair_interval_join sel valAt 4024993 4096 4096 qv961 qv960 qc961 qc960
def pairTotal4033185_8192 := qv963+qv962
theorem okpairTotal4033185_8192 : querySum sel valAt 4033185 8192=pairTotal4033185_8192 := pair_interval_join sel valAt 4033185 4096 4096 qv963 qv962 qc963 qc962
def pairTotal4024993_16384 := pairTotal4033185_8192+pairTotal4024993_8192
theorem okpairTotal4024993_16384 : querySum sel valAt 4024993 16384=pairTotal4024993_16384 := pair_interval_join sel valAt 4024993 8192 8192 pairTotal4033185_8192 pairTotal4024993_8192 okpairTotal4033185_8192 okpairTotal4024993_8192
def pairTotal4041377_8192 := qv965+qv964
theorem okpairTotal4041377_8192 : querySum sel valAt 4041377 8192=pairTotal4041377_8192 := pair_interval_join sel valAt 4041377 4096 4096 qv965 qv964 qc965 qc964
def pairTotal4049569_8192 := qv967+qv966
theorem okpairTotal4049569_8192 : querySum sel valAt 4049569 8192=pairTotal4049569_8192 := pair_interval_join sel valAt 4049569 4096 4096 qv967 qv966 qc967 qc966
def pairTotal4041377_16384 := pairTotal4049569_8192+pairTotal4041377_8192
theorem okpairTotal4041377_16384 : querySum sel valAt 4041377 16384=pairTotal4041377_16384 := pair_interval_join sel valAt 4041377 8192 8192 pairTotal4049569_8192 pairTotal4041377_8192 okpairTotal4049569_8192 okpairTotal4041377_8192
def pairTotal4024993_32768 := pairTotal4041377_16384+pairTotal4024993_16384
theorem okpairTotal4024993_32768 : querySum sel valAt 4024993 32768=pairTotal4024993_32768 := pair_interval_join sel valAt 4024993 16384 16384 pairTotal4041377_16384 pairTotal4024993_16384 okpairTotal4041377_16384 okpairTotal4024993_16384
def pairTotal4057761_8192 := qv969+qv968
theorem okpairTotal4057761_8192 : querySum sel valAt 4057761 8192=pairTotal4057761_8192 := pair_interval_join sel valAt 4057761 4096 4096 qv969 qv968 qc969 qc968
def pairTotal4065953_8192 := qv971+qv970
theorem okpairTotal4065953_8192 : querySum sel valAt 4065953 8192=pairTotal4065953_8192 := pair_interval_join sel valAt 4065953 4096 4096 qv971 qv970 qc971 qc970
def pairTotal4057761_16384 := pairTotal4065953_8192+pairTotal4057761_8192
theorem okpairTotal4057761_16384 : querySum sel valAt 4057761 16384=pairTotal4057761_16384 := pair_interval_join sel valAt 4057761 8192 8192 pairTotal4065953_8192 pairTotal4057761_8192 okpairTotal4065953_8192 okpairTotal4057761_8192
def pairTotal4074145_8192 := qv973+qv972
theorem okpairTotal4074145_8192 : querySum sel valAt 4074145 8192=pairTotal4074145_8192 := pair_interval_join sel valAt 4074145 4096 4096 qv973 qv972 qc973 qc972
def pairTotal4082337_8192 := qv975+qv974
theorem okpairTotal4082337_8192 : querySum sel valAt 4082337 8192=pairTotal4082337_8192 := pair_interval_join sel valAt 4082337 4096 4096 qv975 qv974 qc975 qc974
def pairTotal4074145_16384 := pairTotal4082337_8192+pairTotal4074145_8192
theorem okpairTotal4074145_16384 : querySum sel valAt 4074145 16384=pairTotal4074145_16384 := pair_interval_join sel valAt 4074145 8192 8192 pairTotal4082337_8192 pairTotal4074145_8192 okpairTotal4082337_8192 okpairTotal4074145_8192
def pairTotal4057761_32768 := pairTotal4074145_16384+pairTotal4057761_16384
theorem okpairTotal4057761_32768 : querySum sel valAt 4057761 32768=pairTotal4057761_32768 := pair_interval_join sel valAt 4057761 16384 16384 pairTotal4074145_16384 pairTotal4057761_16384 okpairTotal4074145_16384 okpairTotal4057761_16384
def pairTotal4024993_65536 := pairTotal4057761_32768+pairTotal4024993_32768
theorem okpairTotal4024993_65536 : querySum sel valAt 4024993 65536=pairTotal4024993_65536 := pair_interval_join sel valAt 4024993 32768 32768 pairTotal4057761_32768 pairTotal4024993_32768 okpairTotal4057761_32768 okpairTotal4024993_32768
def pairTotal4090529_8192 := qv977+qv976
theorem okpairTotal4090529_8192 : querySum sel valAt 4090529 8192=pairTotal4090529_8192 := pair_interval_join sel valAt 4090529 4096 4096 qv977 qv976 qc977 qc976
def pairTotal4098721_8192 := qv979+qv978
theorem okpairTotal4098721_8192 : querySum sel valAt 4098721 8192=pairTotal4098721_8192 := pair_interval_join sel valAt 4098721 4096 4096 qv979 qv978 qc979 qc978
def pairTotal4090529_16384 := pairTotal4098721_8192+pairTotal4090529_8192
theorem okpairTotal4090529_16384 : querySum sel valAt 4090529 16384=pairTotal4090529_16384 := pair_interval_join sel valAt 4090529 8192 8192 pairTotal4098721_8192 pairTotal4090529_8192 okpairTotal4098721_8192 okpairTotal4090529_8192
def pairTotal4106913_8192 := qv981+qv980
theorem okpairTotal4106913_8192 : querySum sel valAt 4106913 8192=pairTotal4106913_8192 := pair_interval_join sel valAt 4106913 4096 4096 qv981 qv980 qc981 qc980
def pairTotal4115105_8192 := qv983+qv982
theorem okpairTotal4115105_8192 : querySum sel valAt 4115105 8192=pairTotal4115105_8192 := pair_interval_join sel valAt 4115105 4096 4096 qv983 qv982 qc983 qc982
def pairTotal4106913_16384 := pairTotal4115105_8192+pairTotal4106913_8192
theorem okpairTotal4106913_16384 : querySum sel valAt 4106913 16384=pairTotal4106913_16384 := pair_interval_join sel valAt 4106913 8192 8192 pairTotal4115105_8192 pairTotal4106913_8192 okpairTotal4115105_8192 okpairTotal4106913_8192
def pairTotal4090529_32768 := pairTotal4106913_16384+pairTotal4090529_16384
theorem okpairTotal4090529_32768 : querySum sel valAt 4090529 32768=pairTotal4090529_32768 := pair_interval_join sel valAt 4090529 16384 16384 pairTotal4106913_16384 pairTotal4090529_16384 okpairTotal4106913_16384 okpairTotal4090529_16384
def pairTotal4123297_8192 := qv985+qv984
theorem okpairTotal4123297_8192 : querySum sel valAt 4123297 8192=pairTotal4123297_8192 := pair_interval_join sel valAt 4123297 4096 4096 qv985 qv984 qc985 qc984
def pairTotal4131489_8192 := qv987+qv986
theorem okpairTotal4131489_8192 : querySum sel valAt 4131489 8192=pairTotal4131489_8192 := pair_interval_join sel valAt 4131489 4096 4096 qv987 qv986 qc987 qc986
def pairTotal4123297_16384 := pairTotal4131489_8192+pairTotal4123297_8192
theorem okpairTotal4123297_16384 : querySum sel valAt 4123297 16384=pairTotal4123297_16384 := pair_interval_join sel valAt 4123297 8192 8192 pairTotal4131489_8192 pairTotal4123297_8192 okpairTotal4131489_8192 okpairTotal4123297_8192
def pairTotal4139681_8192 := qv989+qv988
theorem okpairTotal4139681_8192 : querySum sel valAt 4139681 8192=pairTotal4139681_8192 := pair_interval_join sel valAt 4139681 4096 4096 qv989 qv988 qc989 qc988
def pairTotal4147873_8192 := qv991+qv990
theorem okpairTotal4147873_8192 : querySum sel valAt 4147873 8192=pairTotal4147873_8192 := pair_interval_join sel valAt 4147873 4096 4096 qv991 qv990 qc991 qc990
def pairTotal4139681_16384 := pairTotal4147873_8192+pairTotal4139681_8192
theorem okpairTotal4139681_16384 : querySum sel valAt 4139681 16384=pairTotal4139681_16384 := pair_interval_join sel valAt 4139681 8192 8192 pairTotal4147873_8192 pairTotal4139681_8192 okpairTotal4147873_8192 okpairTotal4139681_8192
def pairTotal4123297_32768 := pairTotal4139681_16384+pairTotal4123297_16384
theorem okpairTotal4123297_32768 : querySum sel valAt 4123297 32768=pairTotal4123297_32768 := pair_interval_join sel valAt 4123297 16384 16384 pairTotal4139681_16384 pairTotal4123297_16384 okpairTotal4139681_16384 okpairTotal4123297_16384
def pairTotal4090529_65536 := pairTotal4123297_32768+pairTotal4090529_32768
theorem okpairTotal4090529_65536 : querySum sel valAt 4090529 65536=pairTotal4090529_65536 := pair_interval_join sel valAt 4090529 32768 32768 pairTotal4123297_32768 pairTotal4090529_32768 okpairTotal4123297_32768 okpairTotal4090529_32768
def pairTotal4024993_131072 := pairTotal4090529_65536+pairTotal4024993_65536
theorem okpairTotal4024993_131072 : querySum sel valAt 4024993 131072=pairTotal4024993_131072 := pair_interval_join sel valAt 4024993 65536 65536 pairTotal4090529_65536 pairTotal4024993_65536 okpairTotal4090529_65536 okpairTotal4024993_65536
def pairTotal4156065_8192 := qv993+qv992
theorem okpairTotal4156065_8192 : querySum sel valAt 4156065 8192=pairTotal4156065_8192 := pair_interval_join sel valAt 4156065 4096 4096 qv993 qv992 qc993 qc992
def pairTotal4164257_8192 := qv995+qv994
theorem okpairTotal4164257_8192 : querySum sel valAt 4164257 8192=pairTotal4164257_8192 := pair_interval_join sel valAt 4164257 4096 4096 qv995 qv994 qc995 qc994
def pairTotal4156065_16384 := pairTotal4164257_8192+pairTotal4156065_8192
theorem okpairTotal4156065_16384 : querySum sel valAt 4156065 16384=pairTotal4156065_16384 := pair_interval_join sel valAt 4156065 8192 8192 pairTotal4164257_8192 pairTotal4156065_8192 okpairTotal4164257_8192 okpairTotal4156065_8192
def pairTotal4172449_8192 := qv997+qv996
theorem okpairTotal4172449_8192 : querySum sel valAt 4172449 8192=pairTotal4172449_8192 := pair_interval_join sel valAt 4172449 4096 4096 qv997 qv996 qc997 qc996
def pairTotal4180641_8192 := qv999+qv998
theorem okpairTotal4180641_8192 : querySum sel valAt 4180641 8192=pairTotal4180641_8192 := pair_interval_join sel valAt 4180641 4096 4096 qv999 qv998 qc999 qc998
def pairTotal4172449_16384 := pairTotal4180641_8192+pairTotal4172449_8192
theorem okpairTotal4172449_16384 : querySum sel valAt 4172449 16384=pairTotal4172449_16384 := pair_interval_join sel valAt 4172449 8192 8192 pairTotal4180641_8192 pairTotal4172449_8192 okpairTotal4180641_8192 okpairTotal4172449_8192
def pairTotal4156065_32768 := pairTotal4172449_16384+pairTotal4156065_16384
theorem okpairTotal4156065_32768 : querySum sel valAt 4156065 32768=pairTotal4156065_32768 := pair_interval_join sel valAt 4156065 16384 16384 pairTotal4172449_16384 pairTotal4156065_16384 okpairTotal4172449_16384 okpairTotal4156065_16384
def pairTotal4188833_8192 := qv1001+qv1000
theorem okpairTotal4188833_8192 : querySum sel valAt 4188833 8192=pairTotal4188833_8192 := pair_interval_join sel valAt 4188833 4096 4096 qv1001 qv1000 qc1001 qc1000
def pairTotal4197025_8192 := qv1003+qv1002
theorem okpairTotal4197025_8192 : querySum sel valAt 4197025 8192=pairTotal4197025_8192 := pair_interval_join sel valAt 4197025 4096 4096 qv1003 qv1002 qc1003 qc1002
def pairTotal4188833_16384 := pairTotal4197025_8192+pairTotal4188833_8192
theorem okpairTotal4188833_16384 : querySum sel valAt 4188833 16384=pairTotal4188833_16384 := pair_interval_join sel valAt 4188833 8192 8192 pairTotal4197025_8192 pairTotal4188833_8192 okpairTotal4197025_8192 okpairTotal4188833_8192
def pairTotal4205217_8192 := qv1005+qv1004
theorem okpairTotal4205217_8192 : querySum sel valAt 4205217 8192=pairTotal4205217_8192 := pair_interval_join sel valAt 4205217 4096 4096 qv1005 qv1004 qc1005 qc1004
def pairTotal4213409_8192 := qv1007+qv1006
theorem okpairTotal4213409_8192 : querySum sel valAt 4213409 8192=pairTotal4213409_8192 := pair_interval_join sel valAt 4213409 4096 4096 qv1007 qv1006 qc1007 qc1006
def pairTotal4205217_16384 := pairTotal4213409_8192+pairTotal4205217_8192
theorem okpairTotal4205217_16384 : querySum sel valAt 4205217 16384=pairTotal4205217_16384 := pair_interval_join sel valAt 4205217 8192 8192 pairTotal4213409_8192 pairTotal4205217_8192 okpairTotal4213409_8192 okpairTotal4205217_8192
def pairTotal4188833_32768 := pairTotal4205217_16384+pairTotal4188833_16384
theorem okpairTotal4188833_32768 : querySum sel valAt 4188833 32768=pairTotal4188833_32768 := pair_interval_join sel valAt 4188833 16384 16384 pairTotal4205217_16384 pairTotal4188833_16384 okpairTotal4205217_16384 okpairTotal4188833_16384
def pairTotal4156065_65536 := pairTotal4188833_32768+pairTotal4156065_32768
theorem okpairTotal4156065_65536 : querySum sel valAt 4156065 65536=pairTotal4156065_65536 := pair_interval_join sel valAt 4156065 32768 32768 pairTotal4188833_32768 pairTotal4156065_32768 okpairTotal4188833_32768 okpairTotal4156065_32768
def pairTotal4221601_8192 := qv1009+qv1008
theorem okpairTotal4221601_8192 : querySum sel valAt 4221601 8192=pairTotal4221601_8192 := pair_interval_join sel valAt 4221601 4096 4096 qv1009 qv1008 qc1009 qc1008
def pairTotal4229793_8192 := qv1011+qv1010
theorem okpairTotal4229793_8192 : querySum sel valAt 4229793 8192=pairTotal4229793_8192 := pair_interval_join sel valAt 4229793 4096 4096 qv1011 qv1010 qc1011 qc1010
def pairTotal4221601_16384 := pairTotal4229793_8192+pairTotal4221601_8192
theorem okpairTotal4221601_16384 : querySum sel valAt 4221601 16384=pairTotal4221601_16384 := pair_interval_join sel valAt 4221601 8192 8192 pairTotal4229793_8192 pairTotal4221601_8192 okpairTotal4229793_8192 okpairTotal4221601_8192
def pairTotal4237985_8192 := qv1013+qv1012
theorem okpairTotal4237985_8192 : querySum sel valAt 4237985 8192=pairTotal4237985_8192 := pair_interval_join sel valAt 4237985 4096 4096 qv1013 qv1012 qc1013 qc1012
def pairTotal4246177_8192 := qv1015+qv1014
theorem okpairTotal4246177_8192 : querySum sel valAt 4246177 8192=pairTotal4246177_8192 := pair_interval_join sel valAt 4246177 4096 4096 qv1015 qv1014 qc1015 qc1014
def pairTotal4237985_16384 := pairTotal4246177_8192+pairTotal4237985_8192
theorem okpairTotal4237985_16384 : querySum sel valAt 4237985 16384=pairTotal4237985_16384 := pair_interval_join sel valAt 4237985 8192 8192 pairTotal4246177_8192 pairTotal4237985_8192 okpairTotal4246177_8192 okpairTotal4237985_8192
def pairTotal4221601_32768 := pairTotal4237985_16384+pairTotal4221601_16384
theorem okpairTotal4221601_32768 : querySum sel valAt 4221601 32768=pairTotal4221601_32768 := pair_interval_join sel valAt 4221601 16384 16384 pairTotal4237985_16384 pairTotal4221601_16384 okpairTotal4237985_16384 okpairTotal4221601_16384
def pairTotal4254369_8192 := qv1017+qv1016
theorem okpairTotal4254369_8192 : querySum sel valAt 4254369 8192=pairTotal4254369_8192 := pair_interval_join sel valAt 4254369 4096 4096 qv1017 qv1016 qc1017 qc1016
def pairTotal4262561_8192 := qv1019+qv1018
theorem okpairTotal4262561_8192 : querySum sel valAt 4262561 8192=pairTotal4262561_8192 := pair_interval_join sel valAt 4262561 4096 4096 qv1019 qv1018 qc1019 qc1018
def pairTotal4254369_16384 := pairTotal4262561_8192+pairTotal4254369_8192
theorem okpairTotal4254369_16384 : querySum sel valAt 4254369 16384=pairTotal4254369_16384 := pair_interval_join sel valAt 4254369 8192 8192 pairTotal4262561_8192 pairTotal4254369_8192 okpairTotal4262561_8192 okpairTotal4254369_8192
def pairTotal4270753_8192 := qv1021+qv1020
theorem okpairTotal4270753_8192 : querySum sel valAt 4270753 8192=pairTotal4270753_8192 := pair_interval_join sel valAt 4270753 4096 4096 qv1021 qv1020 qc1021 qc1020
def pairTotal4278945_8192 := qv1023+qv1022
theorem okpairTotal4278945_8192 : querySum sel valAt 4278945 8192=pairTotal4278945_8192 := pair_interval_join sel valAt 4278945 4096 4096 qv1023 qv1022 qc1023 qc1022
def pairTotal4270753_16384 := pairTotal4278945_8192+pairTotal4270753_8192
theorem okpairTotal4270753_16384 : querySum sel valAt 4270753 16384=pairTotal4270753_16384 := pair_interval_join sel valAt 4270753 8192 8192 pairTotal4278945_8192 pairTotal4270753_8192 okpairTotal4278945_8192 okpairTotal4270753_8192
def pairTotal4254369_32768 := pairTotal4270753_16384+pairTotal4254369_16384
theorem okpairTotal4254369_32768 : querySum sel valAt 4254369 32768=pairTotal4254369_32768 := pair_interval_join sel valAt 4254369 16384 16384 pairTotal4270753_16384 pairTotal4254369_16384 okpairTotal4270753_16384 okpairTotal4254369_16384
def pairTotal4221601_65536 := pairTotal4254369_32768+pairTotal4221601_32768
theorem okpairTotal4221601_65536 : querySum sel valAt 4221601 65536=pairTotal4221601_65536 := pair_interval_join sel valAt 4221601 32768 32768 pairTotal4254369_32768 pairTotal4221601_32768 okpairTotal4254369_32768 okpairTotal4221601_32768
def pairTotal4156065_131072 := pairTotal4221601_65536+pairTotal4156065_65536
theorem okpairTotal4156065_131072 : querySum sel valAt 4156065 131072=pairTotal4156065_131072 := pair_interval_join sel valAt 4156065 65536 65536 pairTotal4221601_65536 pairTotal4156065_65536 okpairTotal4221601_65536 okpairTotal4156065_65536
def pairTotal4024993_262144 := pairTotal4156065_131072+pairTotal4024993_131072
theorem okpairTotal4024993_262144 : querySum sel valAt 4024993 262144=pairTotal4024993_262144 := pair_interval_join sel valAt 4024993 131072 131072 pairTotal4156065_131072 pairTotal4024993_131072 okpairTotal4156065_131072 okpairTotal4024993_131072
def pairTotal3762849_524288 := pairTotal4024993_262144+pairTotal3762849_262144
theorem okpairTotal3762849_524288 : querySum sel valAt 3762849 524288=pairTotal3762849_524288 := pair_interval_join sel valAt 3762849 262144 262144 pairTotal4024993_262144 pairTotal3762849_262144 okpairTotal4024993_262144 okpairTotal3762849_262144
end FiroozCount.WordCert14
