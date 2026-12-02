import PairGroups
import Word14Q128
import Word14Q129
import Word14Q130
import Word14Q131
import Word14Q132
import Word14Q133
import Word14Q134
import Word14Q135
import Word14Q136
import Word14Q137
import Word14Q138
import Word14Q139
import Word14Q140
import Word14Q141
import Word14Q142
import Word14Q143
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal4287137_8192 := qv1025+qv1024
theorem okpairTotal4287137_8192 : querySum sel valAt 4287137 8192=pairTotal4287137_8192 := pair_interval_join sel valAt 4287137 4096 4096 qv1025 qv1024 qc1025 qc1024
def pairTotal4295329_8192 := qv1027+qv1026
theorem okpairTotal4295329_8192 : querySum sel valAt 4295329 8192=pairTotal4295329_8192 := pair_interval_join sel valAt 4295329 4096 4096 qv1027 qv1026 qc1027 qc1026
def pairTotal4287137_16384 := pairTotal4295329_8192+pairTotal4287137_8192
theorem okpairTotal4287137_16384 : querySum sel valAt 4287137 16384=pairTotal4287137_16384 := pair_interval_join sel valAt 4287137 8192 8192 pairTotal4295329_8192 pairTotal4287137_8192 okpairTotal4295329_8192 okpairTotal4287137_8192
def pairTotal4303521_8192 := qv1029+qv1028
theorem okpairTotal4303521_8192 : querySum sel valAt 4303521 8192=pairTotal4303521_8192 := pair_interval_join sel valAt 4303521 4096 4096 qv1029 qv1028 qc1029 qc1028
def pairTotal4311713_8192 := qv1031+qv1030
theorem okpairTotal4311713_8192 : querySum sel valAt 4311713 8192=pairTotal4311713_8192 := pair_interval_join sel valAt 4311713 4096 4096 qv1031 qv1030 qc1031 qc1030
def pairTotal4303521_16384 := pairTotal4311713_8192+pairTotal4303521_8192
theorem okpairTotal4303521_16384 : querySum sel valAt 4303521 16384=pairTotal4303521_16384 := pair_interval_join sel valAt 4303521 8192 8192 pairTotal4311713_8192 pairTotal4303521_8192 okpairTotal4311713_8192 okpairTotal4303521_8192
def pairTotal4287137_32768 := pairTotal4303521_16384+pairTotal4287137_16384
theorem okpairTotal4287137_32768 : querySum sel valAt 4287137 32768=pairTotal4287137_32768 := pair_interval_join sel valAt 4287137 16384 16384 pairTotal4303521_16384 pairTotal4287137_16384 okpairTotal4303521_16384 okpairTotal4287137_16384
def pairTotal4319905_8192 := qv1033+qv1032
theorem okpairTotal4319905_8192 : querySum sel valAt 4319905 8192=pairTotal4319905_8192 := pair_interval_join sel valAt 4319905 4096 4096 qv1033 qv1032 qc1033 qc1032
def pairTotal4328097_8192 := qv1035+qv1034
theorem okpairTotal4328097_8192 : querySum sel valAt 4328097 8192=pairTotal4328097_8192 := pair_interval_join sel valAt 4328097 4096 4096 qv1035 qv1034 qc1035 qc1034
def pairTotal4319905_16384 := pairTotal4328097_8192+pairTotal4319905_8192
theorem okpairTotal4319905_16384 : querySum sel valAt 4319905 16384=pairTotal4319905_16384 := pair_interval_join sel valAt 4319905 8192 8192 pairTotal4328097_8192 pairTotal4319905_8192 okpairTotal4328097_8192 okpairTotal4319905_8192
def pairTotal4336289_8192 := qv1037+qv1036
theorem okpairTotal4336289_8192 : querySum sel valAt 4336289 8192=pairTotal4336289_8192 := pair_interval_join sel valAt 4336289 4096 4096 qv1037 qv1036 qc1037 qc1036
def pairTotal4344481_8192 := qv1039+qv1038
theorem okpairTotal4344481_8192 : querySum sel valAt 4344481 8192=pairTotal4344481_8192 := pair_interval_join sel valAt 4344481 4096 4096 qv1039 qv1038 qc1039 qc1038
def pairTotal4336289_16384 := pairTotal4344481_8192+pairTotal4336289_8192
theorem okpairTotal4336289_16384 : querySum sel valAt 4336289 16384=pairTotal4336289_16384 := pair_interval_join sel valAt 4336289 8192 8192 pairTotal4344481_8192 pairTotal4336289_8192 okpairTotal4344481_8192 okpairTotal4336289_8192
def pairTotal4319905_32768 := pairTotal4336289_16384+pairTotal4319905_16384
theorem okpairTotal4319905_32768 : querySum sel valAt 4319905 32768=pairTotal4319905_32768 := pair_interval_join sel valAt 4319905 16384 16384 pairTotal4336289_16384 pairTotal4319905_16384 okpairTotal4336289_16384 okpairTotal4319905_16384
def pairTotal4287137_65536 := pairTotal4319905_32768+pairTotal4287137_32768
theorem okpairTotal4287137_65536 : querySum sel valAt 4287137 65536=pairTotal4287137_65536 := pair_interval_join sel valAt 4287137 32768 32768 pairTotal4319905_32768 pairTotal4287137_32768 okpairTotal4319905_32768 okpairTotal4287137_32768
def pairTotal4352673_8192 := qv1041+qv1040
theorem okpairTotal4352673_8192 : querySum sel valAt 4352673 8192=pairTotal4352673_8192 := pair_interval_join sel valAt 4352673 4096 4096 qv1041 qv1040 qc1041 qc1040
def pairTotal4360865_8192 := qv1043+qv1042
theorem okpairTotal4360865_8192 : querySum sel valAt 4360865 8192=pairTotal4360865_8192 := pair_interval_join sel valAt 4360865 4096 4096 qv1043 qv1042 qc1043 qc1042
def pairTotal4352673_16384 := pairTotal4360865_8192+pairTotal4352673_8192
theorem okpairTotal4352673_16384 : querySum sel valAt 4352673 16384=pairTotal4352673_16384 := pair_interval_join sel valAt 4352673 8192 8192 pairTotal4360865_8192 pairTotal4352673_8192 okpairTotal4360865_8192 okpairTotal4352673_8192
def pairTotal4369057_8192 := qv1045+qv1044
theorem okpairTotal4369057_8192 : querySum sel valAt 4369057 8192=pairTotal4369057_8192 := pair_interval_join sel valAt 4369057 4096 4096 qv1045 qv1044 qc1045 qc1044
def pairTotal4377249_8192 := qv1047+qv1046
theorem okpairTotal4377249_8192 : querySum sel valAt 4377249 8192=pairTotal4377249_8192 := pair_interval_join sel valAt 4377249 4096 4096 qv1047 qv1046 qc1047 qc1046
def pairTotal4369057_16384 := pairTotal4377249_8192+pairTotal4369057_8192
theorem okpairTotal4369057_16384 : querySum sel valAt 4369057 16384=pairTotal4369057_16384 := pair_interval_join sel valAt 4369057 8192 8192 pairTotal4377249_8192 pairTotal4369057_8192 okpairTotal4377249_8192 okpairTotal4369057_8192
def pairTotal4352673_32768 := pairTotal4369057_16384+pairTotal4352673_16384
theorem okpairTotal4352673_32768 : querySum sel valAt 4352673 32768=pairTotal4352673_32768 := pair_interval_join sel valAt 4352673 16384 16384 pairTotal4369057_16384 pairTotal4352673_16384 okpairTotal4369057_16384 okpairTotal4352673_16384
def pairTotal4385441_8192 := qv1049+qv1048
theorem okpairTotal4385441_8192 : querySum sel valAt 4385441 8192=pairTotal4385441_8192 := pair_interval_join sel valAt 4385441 4096 4096 qv1049 qv1048 qc1049 qc1048
def pairTotal4393633_8192 := qv1051+qv1050
theorem okpairTotal4393633_8192 : querySum sel valAt 4393633 8192=pairTotal4393633_8192 := pair_interval_join sel valAt 4393633 4096 4096 qv1051 qv1050 qc1051 qc1050
def pairTotal4385441_16384 := pairTotal4393633_8192+pairTotal4385441_8192
theorem okpairTotal4385441_16384 : querySum sel valAt 4385441 16384=pairTotal4385441_16384 := pair_interval_join sel valAt 4385441 8192 8192 pairTotal4393633_8192 pairTotal4385441_8192 okpairTotal4393633_8192 okpairTotal4385441_8192
def pairTotal4401825_8192 := qv1053+qv1052
theorem okpairTotal4401825_8192 : querySum sel valAt 4401825 8192=pairTotal4401825_8192 := pair_interval_join sel valAt 4401825 4096 4096 qv1053 qv1052 qc1053 qc1052
def pairTotal4410017_8192 := qv1055+qv1054
theorem okpairTotal4410017_8192 : querySum sel valAt 4410017 8192=pairTotal4410017_8192 := pair_interval_join sel valAt 4410017 4096 4096 qv1055 qv1054 qc1055 qc1054
def pairTotal4401825_16384 := pairTotal4410017_8192+pairTotal4401825_8192
theorem okpairTotal4401825_16384 : querySum sel valAt 4401825 16384=pairTotal4401825_16384 := pair_interval_join sel valAt 4401825 8192 8192 pairTotal4410017_8192 pairTotal4401825_8192 okpairTotal4410017_8192 okpairTotal4401825_8192
def pairTotal4385441_32768 := pairTotal4401825_16384+pairTotal4385441_16384
theorem okpairTotal4385441_32768 : querySum sel valAt 4385441 32768=pairTotal4385441_32768 := pair_interval_join sel valAt 4385441 16384 16384 pairTotal4401825_16384 pairTotal4385441_16384 okpairTotal4401825_16384 okpairTotal4385441_16384
def pairTotal4352673_65536 := pairTotal4385441_32768+pairTotal4352673_32768
theorem okpairTotal4352673_65536 : querySum sel valAt 4352673 65536=pairTotal4352673_65536 := pair_interval_join sel valAt 4352673 32768 32768 pairTotal4385441_32768 pairTotal4352673_32768 okpairTotal4385441_32768 okpairTotal4352673_32768
def pairTotal4287137_131072 := pairTotal4352673_65536+pairTotal4287137_65536
theorem okpairTotal4287137_131072 : querySum sel valAt 4287137 131072=pairTotal4287137_131072 := pair_interval_join sel valAt 4287137 65536 65536 pairTotal4352673_65536 pairTotal4287137_65536 okpairTotal4352673_65536 okpairTotal4287137_65536
def pairTotal4418209_8192 := qv1057+qv1056
theorem okpairTotal4418209_8192 : querySum sel valAt 4418209 8192=pairTotal4418209_8192 := pair_interval_join sel valAt 4418209 4096 4096 qv1057 qv1056 qc1057 qc1056
def pairTotal4426401_8192 := qv1059+qv1058
theorem okpairTotal4426401_8192 : querySum sel valAt 4426401 8192=pairTotal4426401_8192 := pair_interval_join sel valAt 4426401 4096 4096 qv1059 qv1058 qc1059 qc1058
def pairTotal4418209_16384 := pairTotal4426401_8192+pairTotal4418209_8192
theorem okpairTotal4418209_16384 : querySum sel valAt 4418209 16384=pairTotal4418209_16384 := pair_interval_join sel valAt 4418209 8192 8192 pairTotal4426401_8192 pairTotal4418209_8192 okpairTotal4426401_8192 okpairTotal4418209_8192
def pairTotal4434593_8192 := qv1061+qv1060
theorem okpairTotal4434593_8192 : querySum sel valAt 4434593 8192=pairTotal4434593_8192 := pair_interval_join sel valAt 4434593 4096 4096 qv1061 qv1060 qc1061 qc1060
def pairTotal4442785_8192 := qv1063+qv1062
theorem okpairTotal4442785_8192 : querySum sel valAt 4442785 8192=pairTotal4442785_8192 := pair_interval_join sel valAt 4442785 4096 4096 qv1063 qv1062 qc1063 qc1062
def pairTotal4434593_16384 := pairTotal4442785_8192+pairTotal4434593_8192
theorem okpairTotal4434593_16384 : querySum sel valAt 4434593 16384=pairTotal4434593_16384 := pair_interval_join sel valAt 4434593 8192 8192 pairTotal4442785_8192 pairTotal4434593_8192 okpairTotal4442785_8192 okpairTotal4434593_8192
def pairTotal4418209_32768 := pairTotal4434593_16384+pairTotal4418209_16384
theorem okpairTotal4418209_32768 : querySum sel valAt 4418209 32768=pairTotal4418209_32768 := pair_interval_join sel valAt 4418209 16384 16384 pairTotal4434593_16384 pairTotal4418209_16384 okpairTotal4434593_16384 okpairTotal4418209_16384
def pairTotal4450977_8192 := qv1065+qv1064
theorem okpairTotal4450977_8192 : querySum sel valAt 4450977 8192=pairTotal4450977_8192 := pair_interval_join sel valAt 4450977 4096 4096 qv1065 qv1064 qc1065 qc1064
def pairTotal4459169_8192 := qv1067+qv1066
theorem okpairTotal4459169_8192 : querySum sel valAt 4459169 8192=pairTotal4459169_8192 := pair_interval_join sel valAt 4459169 4096 4096 qv1067 qv1066 qc1067 qc1066
def pairTotal4450977_16384 := pairTotal4459169_8192+pairTotal4450977_8192
theorem okpairTotal4450977_16384 : querySum sel valAt 4450977 16384=pairTotal4450977_16384 := pair_interval_join sel valAt 4450977 8192 8192 pairTotal4459169_8192 pairTotal4450977_8192 okpairTotal4459169_8192 okpairTotal4450977_8192
def pairTotal4467361_8192 := qv1069+qv1068
theorem okpairTotal4467361_8192 : querySum sel valAt 4467361 8192=pairTotal4467361_8192 := pair_interval_join sel valAt 4467361 4096 4096 qv1069 qv1068 qc1069 qc1068
def pairTotal4475553_8192 := qv1071+qv1070
theorem okpairTotal4475553_8192 : querySum sel valAt 4475553 8192=pairTotal4475553_8192 := pair_interval_join sel valAt 4475553 4096 4096 qv1071 qv1070 qc1071 qc1070
def pairTotal4467361_16384 := pairTotal4475553_8192+pairTotal4467361_8192
theorem okpairTotal4467361_16384 : querySum sel valAt 4467361 16384=pairTotal4467361_16384 := pair_interval_join sel valAt 4467361 8192 8192 pairTotal4475553_8192 pairTotal4467361_8192 okpairTotal4475553_8192 okpairTotal4467361_8192
def pairTotal4450977_32768 := pairTotal4467361_16384+pairTotal4450977_16384
theorem okpairTotal4450977_32768 : querySum sel valAt 4450977 32768=pairTotal4450977_32768 := pair_interval_join sel valAt 4450977 16384 16384 pairTotal4467361_16384 pairTotal4450977_16384 okpairTotal4467361_16384 okpairTotal4450977_16384
def pairTotal4418209_65536 := pairTotal4450977_32768+pairTotal4418209_32768
theorem okpairTotal4418209_65536 : querySum sel valAt 4418209 65536=pairTotal4418209_65536 := pair_interval_join sel valAt 4418209 32768 32768 pairTotal4450977_32768 pairTotal4418209_32768 okpairTotal4450977_32768 okpairTotal4418209_32768
def pairTotal4483745_8192 := qv1073+qv1072
theorem okpairTotal4483745_8192 : querySum sel valAt 4483745 8192=pairTotal4483745_8192 := pair_interval_join sel valAt 4483745 4096 4096 qv1073 qv1072 qc1073 qc1072
def pairTotal4491937_8192 := qv1075+qv1074
theorem okpairTotal4491937_8192 : querySum sel valAt 4491937 8192=pairTotal4491937_8192 := pair_interval_join sel valAt 4491937 4096 4096 qv1075 qv1074 qc1075 qc1074
def pairTotal4483745_16384 := pairTotal4491937_8192+pairTotal4483745_8192
theorem okpairTotal4483745_16384 : querySum sel valAt 4483745 16384=pairTotal4483745_16384 := pair_interval_join sel valAt 4483745 8192 8192 pairTotal4491937_8192 pairTotal4483745_8192 okpairTotal4491937_8192 okpairTotal4483745_8192
def pairTotal4500129_8192 := qv1077+qv1076
theorem okpairTotal4500129_8192 : querySum sel valAt 4500129 8192=pairTotal4500129_8192 := pair_interval_join sel valAt 4500129 4096 4096 qv1077 qv1076 qc1077 qc1076
def pairTotal4508321_8192 := qv1079+qv1078
theorem okpairTotal4508321_8192 : querySum sel valAt 4508321 8192=pairTotal4508321_8192 := pair_interval_join sel valAt 4508321 4096 4096 qv1079 qv1078 qc1079 qc1078
def pairTotal4500129_16384 := pairTotal4508321_8192+pairTotal4500129_8192
theorem okpairTotal4500129_16384 : querySum sel valAt 4500129 16384=pairTotal4500129_16384 := pair_interval_join sel valAt 4500129 8192 8192 pairTotal4508321_8192 pairTotal4500129_8192 okpairTotal4508321_8192 okpairTotal4500129_8192
def pairTotal4483745_32768 := pairTotal4500129_16384+pairTotal4483745_16384
theorem okpairTotal4483745_32768 : querySum sel valAt 4483745 32768=pairTotal4483745_32768 := pair_interval_join sel valAt 4483745 16384 16384 pairTotal4500129_16384 pairTotal4483745_16384 okpairTotal4500129_16384 okpairTotal4483745_16384
def pairTotal4516513_8192 := qv1081+qv1080
theorem okpairTotal4516513_8192 : querySum sel valAt 4516513 8192=pairTotal4516513_8192 := pair_interval_join sel valAt 4516513 4096 4096 qv1081 qv1080 qc1081 qc1080
def pairTotal4524705_8192 := qv1083+qv1082
theorem okpairTotal4524705_8192 : querySum sel valAt 4524705 8192=pairTotal4524705_8192 := pair_interval_join sel valAt 4524705 4096 4096 qv1083 qv1082 qc1083 qc1082
def pairTotal4516513_16384 := pairTotal4524705_8192+pairTotal4516513_8192
theorem okpairTotal4516513_16384 : querySum sel valAt 4516513 16384=pairTotal4516513_16384 := pair_interval_join sel valAt 4516513 8192 8192 pairTotal4524705_8192 pairTotal4516513_8192 okpairTotal4524705_8192 okpairTotal4516513_8192
def pairTotal4532897_8192 := qv1085+qv1084
theorem okpairTotal4532897_8192 : querySum sel valAt 4532897 8192=pairTotal4532897_8192 := pair_interval_join sel valAt 4532897 4096 4096 qv1085 qv1084 qc1085 qc1084
def pairTotal4541089_8192 := qv1087+qv1086
theorem okpairTotal4541089_8192 : querySum sel valAt 4541089 8192=pairTotal4541089_8192 := pair_interval_join sel valAt 4541089 4096 4096 qv1087 qv1086 qc1087 qc1086
def pairTotal4532897_16384 := pairTotal4541089_8192+pairTotal4532897_8192
theorem okpairTotal4532897_16384 : querySum sel valAt 4532897 16384=pairTotal4532897_16384 := pair_interval_join sel valAt 4532897 8192 8192 pairTotal4541089_8192 pairTotal4532897_8192 okpairTotal4541089_8192 okpairTotal4532897_8192
def pairTotal4516513_32768 := pairTotal4532897_16384+pairTotal4516513_16384
theorem okpairTotal4516513_32768 : querySum sel valAt 4516513 32768=pairTotal4516513_32768 := pair_interval_join sel valAt 4516513 16384 16384 pairTotal4532897_16384 pairTotal4516513_16384 okpairTotal4532897_16384 okpairTotal4516513_16384
def pairTotal4483745_65536 := pairTotal4516513_32768+pairTotal4483745_32768
theorem okpairTotal4483745_65536 : querySum sel valAt 4483745 65536=pairTotal4483745_65536 := pair_interval_join sel valAt 4483745 32768 32768 pairTotal4516513_32768 pairTotal4483745_32768 okpairTotal4516513_32768 okpairTotal4483745_32768
def pairTotal4418209_131072 := pairTotal4483745_65536+pairTotal4418209_65536
theorem okpairTotal4418209_131072 : querySum sel valAt 4418209 131072=pairTotal4418209_131072 := pair_interval_join sel valAt 4418209 65536 65536 pairTotal4483745_65536 pairTotal4418209_65536 okpairTotal4483745_65536 okpairTotal4418209_65536
def pairTotal4287137_262144 := pairTotal4418209_131072+pairTotal4287137_131072
theorem okpairTotal4287137_262144 : querySum sel valAt 4287137 262144=pairTotal4287137_262144 := pair_interval_join sel valAt 4287137 131072 131072 pairTotal4418209_131072 pairTotal4287137_131072 okpairTotal4418209_131072 okpairTotal4287137_131072
def pairTotal4549281_8192 := qv1089+qv1088
theorem okpairTotal4549281_8192 : querySum sel valAt 4549281 8192=pairTotal4549281_8192 := pair_interval_join sel valAt 4549281 4096 4096 qv1089 qv1088 qc1089 qc1088
def pairTotal4557473_8192 := qv1091+qv1090
theorem okpairTotal4557473_8192 : querySum sel valAt 4557473 8192=pairTotal4557473_8192 := pair_interval_join sel valAt 4557473 4096 4096 qv1091 qv1090 qc1091 qc1090
def pairTotal4549281_16384 := pairTotal4557473_8192+pairTotal4549281_8192
theorem okpairTotal4549281_16384 : querySum sel valAt 4549281 16384=pairTotal4549281_16384 := pair_interval_join sel valAt 4549281 8192 8192 pairTotal4557473_8192 pairTotal4549281_8192 okpairTotal4557473_8192 okpairTotal4549281_8192
def pairTotal4565665_8192 := qv1093+qv1092
theorem okpairTotal4565665_8192 : querySum sel valAt 4565665 8192=pairTotal4565665_8192 := pair_interval_join sel valAt 4565665 4096 4096 qv1093 qv1092 qc1093 qc1092
def pairTotal4573857_8192 := qv1095+qv1094
theorem okpairTotal4573857_8192 : querySum sel valAt 4573857 8192=pairTotal4573857_8192 := pair_interval_join sel valAt 4573857 4096 4096 qv1095 qv1094 qc1095 qc1094
def pairTotal4565665_16384 := pairTotal4573857_8192+pairTotal4565665_8192
theorem okpairTotal4565665_16384 : querySum sel valAt 4565665 16384=pairTotal4565665_16384 := pair_interval_join sel valAt 4565665 8192 8192 pairTotal4573857_8192 pairTotal4565665_8192 okpairTotal4573857_8192 okpairTotal4565665_8192
def pairTotal4549281_32768 := pairTotal4565665_16384+pairTotal4549281_16384
theorem okpairTotal4549281_32768 : querySum sel valAt 4549281 32768=pairTotal4549281_32768 := pair_interval_join sel valAt 4549281 16384 16384 pairTotal4565665_16384 pairTotal4549281_16384 okpairTotal4565665_16384 okpairTotal4549281_16384
def pairTotal4582049_8192 := qv1097+qv1096
theorem okpairTotal4582049_8192 : querySum sel valAt 4582049 8192=pairTotal4582049_8192 := pair_interval_join sel valAt 4582049 4096 4096 qv1097 qv1096 qc1097 qc1096
def pairTotal4590241_8192 := qv1099+qv1098
theorem okpairTotal4590241_8192 : querySum sel valAt 4590241 8192=pairTotal4590241_8192 := pair_interval_join sel valAt 4590241 4096 4096 qv1099 qv1098 qc1099 qc1098
def pairTotal4582049_16384 := pairTotal4590241_8192+pairTotal4582049_8192
theorem okpairTotal4582049_16384 : querySum sel valAt 4582049 16384=pairTotal4582049_16384 := pair_interval_join sel valAt 4582049 8192 8192 pairTotal4590241_8192 pairTotal4582049_8192 okpairTotal4590241_8192 okpairTotal4582049_8192
def pairTotal4598433_8192 := qv1101+qv1100
theorem okpairTotal4598433_8192 : querySum sel valAt 4598433 8192=pairTotal4598433_8192 := pair_interval_join sel valAt 4598433 4096 4096 qv1101 qv1100 qc1101 qc1100
def pairTotal4606625_8192 := qv1103+qv1102
theorem okpairTotal4606625_8192 : querySum sel valAt 4606625 8192=pairTotal4606625_8192 := pair_interval_join sel valAt 4606625 4096 4096 qv1103 qv1102 qc1103 qc1102
def pairTotal4598433_16384 := pairTotal4606625_8192+pairTotal4598433_8192
theorem okpairTotal4598433_16384 : querySum sel valAt 4598433 16384=pairTotal4598433_16384 := pair_interval_join sel valAt 4598433 8192 8192 pairTotal4606625_8192 pairTotal4598433_8192 okpairTotal4606625_8192 okpairTotal4598433_8192
def pairTotal4582049_32768 := pairTotal4598433_16384+pairTotal4582049_16384
theorem okpairTotal4582049_32768 : querySum sel valAt 4582049 32768=pairTotal4582049_32768 := pair_interval_join sel valAt 4582049 16384 16384 pairTotal4598433_16384 pairTotal4582049_16384 okpairTotal4598433_16384 okpairTotal4582049_16384
def pairTotal4549281_65536 := pairTotal4582049_32768+pairTotal4549281_32768
theorem okpairTotal4549281_65536 : querySum sel valAt 4549281 65536=pairTotal4549281_65536 := pair_interval_join sel valAt 4549281 32768 32768 pairTotal4582049_32768 pairTotal4549281_32768 okpairTotal4582049_32768 okpairTotal4549281_32768
def pairTotal4614817_8192 := qv1105+qv1104
theorem okpairTotal4614817_8192 : querySum sel valAt 4614817 8192=pairTotal4614817_8192 := pair_interval_join sel valAt 4614817 4096 4096 qv1105 qv1104 qc1105 qc1104
def pairTotal4623009_8192 := qv1107+qv1106
theorem okpairTotal4623009_8192 : querySum sel valAt 4623009 8192=pairTotal4623009_8192 := pair_interval_join sel valAt 4623009 4096 4096 qv1107 qv1106 qc1107 qc1106
def pairTotal4614817_16384 := pairTotal4623009_8192+pairTotal4614817_8192
theorem okpairTotal4614817_16384 : querySum sel valAt 4614817 16384=pairTotal4614817_16384 := pair_interval_join sel valAt 4614817 8192 8192 pairTotal4623009_8192 pairTotal4614817_8192 okpairTotal4623009_8192 okpairTotal4614817_8192
def pairTotal4631201_8192 := qv1109+qv1108
theorem okpairTotal4631201_8192 : querySum sel valAt 4631201 8192=pairTotal4631201_8192 := pair_interval_join sel valAt 4631201 4096 4096 qv1109 qv1108 qc1109 qc1108
def pairTotal4639393_8192 := qv1111+qv1110
theorem okpairTotal4639393_8192 : querySum sel valAt 4639393 8192=pairTotal4639393_8192 := pair_interval_join sel valAt 4639393 4096 4096 qv1111 qv1110 qc1111 qc1110
def pairTotal4631201_16384 := pairTotal4639393_8192+pairTotal4631201_8192
theorem okpairTotal4631201_16384 : querySum sel valAt 4631201 16384=pairTotal4631201_16384 := pair_interval_join sel valAt 4631201 8192 8192 pairTotal4639393_8192 pairTotal4631201_8192 okpairTotal4639393_8192 okpairTotal4631201_8192
def pairTotal4614817_32768 := pairTotal4631201_16384+pairTotal4614817_16384
theorem okpairTotal4614817_32768 : querySum sel valAt 4614817 32768=pairTotal4614817_32768 := pair_interval_join sel valAt 4614817 16384 16384 pairTotal4631201_16384 pairTotal4614817_16384 okpairTotal4631201_16384 okpairTotal4614817_16384
def pairTotal4647585_8192 := qv1113+qv1112
theorem okpairTotal4647585_8192 : querySum sel valAt 4647585 8192=pairTotal4647585_8192 := pair_interval_join sel valAt 4647585 4096 4096 qv1113 qv1112 qc1113 qc1112
def pairTotal4655777_8192 := qv1115+qv1114
theorem okpairTotal4655777_8192 : querySum sel valAt 4655777 8192=pairTotal4655777_8192 := pair_interval_join sel valAt 4655777 4096 4096 qv1115 qv1114 qc1115 qc1114
def pairTotal4647585_16384 := pairTotal4655777_8192+pairTotal4647585_8192
theorem okpairTotal4647585_16384 : querySum sel valAt 4647585 16384=pairTotal4647585_16384 := pair_interval_join sel valAt 4647585 8192 8192 pairTotal4655777_8192 pairTotal4647585_8192 okpairTotal4655777_8192 okpairTotal4647585_8192
def pairTotal4663969_8192 := qv1117+qv1116
theorem okpairTotal4663969_8192 : querySum sel valAt 4663969 8192=pairTotal4663969_8192 := pair_interval_join sel valAt 4663969 4096 4096 qv1117 qv1116 qc1117 qc1116
def pairTotal4672161_8192 := qv1119+qv1118
theorem okpairTotal4672161_8192 : querySum sel valAt 4672161 8192=pairTotal4672161_8192 := pair_interval_join sel valAt 4672161 4096 4096 qv1119 qv1118 qc1119 qc1118
def pairTotal4663969_16384 := pairTotal4672161_8192+pairTotal4663969_8192
theorem okpairTotal4663969_16384 : querySum sel valAt 4663969 16384=pairTotal4663969_16384 := pair_interval_join sel valAt 4663969 8192 8192 pairTotal4672161_8192 pairTotal4663969_8192 okpairTotal4672161_8192 okpairTotal4663969_8192
def pairTotal4647585_32768 := pairTotal4663969_16384+pairTotal4647585_16384
theorem okpairTotal4647585_32768 : querySum sel valAt 4647585 32768=pairTotal4647585_32768 := pair_interval_join sel valAt 4647585 16384 16384 pairTotal4663969_16384 pairTotal4647585_16384 okpairTotal4663969_16384 okpairTotal4647585_16384
def pairTotal4614817_65536 := pairTotal4647585_32768+pairTotal4614817_32768
theorem okpairTotal4614817_65536 : querySum sel valAt 4614817 65536=pairTotal4614817_65536 := pair_interval_join sel valAt 4614817 32768 32768 pairTotal4647585_32768 pairTotal4614817_32768 okpairTotal4647585_32768 okpairTotal4614817_32768
def pairTotal4549281_131072 := pairTotal4614817_65536+pairTotal4549281_65536
theorem okpairTotal4549281_131072 : querySum sel valAt 4549281 131072=pairTotal4549281_131072 := pair_interval_join sel valAt 4549281 65536 65536 pairTotal4614817_65536 pairTotal4549281_65536 okpairTotal4614817_65536 okpairTotal4549281_65536
def pairTotal4680353_8192 := qv1121+qv1120
theorem okpairTotal4680353_8192 : querySum sel valAt 4680353 8192=pairTotal4680353_8192 := pair_interval_join sel valAt 4680353 4096 4096 qv1121 qv1120 qc1121 qc1120
def pairTotal4688545_8192 := qv1123+qv1122
theorem okpairTotal4688545_8192 : querySum sel valAt 4688545 8192=pairTotal4688545_8192 := pair_interval_join sel valAt 4688545 4096 4096 qv1123 qv1122 qc1123 qc1122
def pairTotal4680353_16384 := pairTotal4688545_8192+pairTotal4680353_8192
theorem okpairTotal4680353_16384 : querySum sel valAt 4680353 16384=pairTotal4680353_16384 := pair_interval_join sel valAt 4680353 8192 8192 pairTotal4688545_8192 pairTotal4680353_8192 okpairTotal4688545_8192 okpairTotal4680353_8192
def pairTotal4696737_8192 := qv1125+qv1124
theorem okpairTotal4696737_8192 : querySum sel valAt 4696737 8192=pairTotal4696737_8192 := pair_interval_join sel valAt 4696737 4096 4096 qv1125 qv1124 qc1125 qc1124
def pairTotal4704929_8192 := qv1127+qv1126
theorem okpairTotal4704929_8192 : querySum sel valAt 4704929 8192=pairTotal4704929_8192 := pair_interval_join sel valAt 4704929 4096 4096 qv1127 qv1126 qc1127 qc1126
def pairTotal4696737_16384 := pairTotal4704929_8192+pairTotal4696737_8192
theorem okpairTotal4696737_16384 : querySum sel valAt 4696737 16384=pairTotal4696737_16384 := pair_interval_join sel valAt 4696737 8192 8192 pairTotal4704929_8192 pairTotal4696737_8192 okpairTotal4704929_8192 okpairTotal4696737_8192
def pairTotal4680353_32768 := pairTotal4696737_16384+pairTotal4680353_16384
theorem okpairTotal4680353_32768 : querySum sel valAt 4680353 32768=pairTotal4680353_32768 := pair_interval_join sel valAt 4680353 16384 16384 pairTotal4696737_16384 pairTotal4680353_16384 okpairTotal4696737_16384 okpairTotal4680353_16384
def pairTotal4713121_8192 := qv1129+qv1128
theorem okpairTotal4713121_8192 : querySum sel valAt 4713121 8192=pairTotal4713121_8192 := pair_interval_join sel valAt 4713121 4096 4096 qv1129 qv1128 qc1129 qc1128
def pairTotal4721313_8192 := qv1131+qv1130
theorem okpairTotal4721313_8192 : querySum sel valAt 4721313 8192=pairTotal4721313_8192 := pair_interval_join sel valAt 4721313 4096 4096 qv1131 qv1130 qc1131 qc1130
def pairTotal4713121_16384 := pairTotal4721313_8192+pairTotal4713121_8192
theorem okpairTotal4713121_16384 : querySum sel valAt 4713121 16384=pairTotal4713121_16384 := pair_interval_join sel valAt 4713121 8192 8192 pairTotal4721313_8192 pairTotal4713121_8192 okpairTotal4721313_8192 okpairTotal4713121_8192
def pairTotal4729505_8192 := qv1133+qv1132
theorem okpairTotal4729505_8192 : querySum sel valAt 4729505 8192=pairTotal4729505_8192 := pair_interval_join sel valAt 4729505 4096 4096 qv1133 qv1132 qc1133 qc1132
def pairTotal4737697_8192 := qv1135+qv1134
theorem okpairTotal4737697_8192 : querySum sel valAt 4737697 8192=pairTotal4737697_8192 := pair_interval_join sel valAt 4737697 4096 4096 qv1135 qv1134 qc1135 qc1134
def pairTotal4729505_16384 := pairTotal4737697_8192+pairTotal4729505_8192
theorem okpairTotal4729505_16384 : querySum sel valAt 4729505 16384=pairTotal4729505_16384 := pair_interval_join sel valAt 4729505 8192 8192 pairTotal4737697_8192 pairTotal4729505_8192 okpairTotal4737697_8192 okpairTotal4729505_8192
def pairTotal4713121_32768 := pairTotal4729505_16384+pairTotal4713121_16384
theorem okpairTotal4713121_32768 : querySum sel valAt 4713121 32768=pairTotal4713121_32768 := pair_interval_join sel valAt 4713121 16384 16384 pairTotal4729505_16384 pairTotal4713121_16384 okpairTotal4729505_16384 okpairTotal4713121_16384
def pairTotal4680353_65536 := pairTotal4713121_32768+pairTotal4680353_32768
theorem okpairTotal4680353_65536 : querySum sel valAt 4680353 65536=pairTotal4680353_65536 := pair_interval_join sel valAt 4680353 32768 32768 pairTotal4713121_32768 pairTotal4680353_32768 okpairTotal4713121_32768 okpairTotal4680353_32768
def pairTotal4745889_8192 := qv1137+qv1136
theorem okpairTotal4745889_8192 : querySum sel valAt 4745889 8192=pairTotal4745889_8192 := pair_interval_join sel valAt 4745889 4096 4096 qv1137 qv1136 qc1137 qc1136
def pairTotal4754081_8192 := qv1139+qv1138
theorem okpairTotal4754081_8192 : querySum sel valAt 4754081 8192=pairTotal4754081_8192 := pair_interval_join sel valAt 4754081 4096 4096 qv1139 qv1138 qc1139 qc1138
def pairTotal4745889_16384 := pairTotal4754081_8192+pairTotal4745889_8192
theorem okpairTotal4745889_16384 : querySum sel valAt 4745889 16384=pairTotal4745889_16384 := pair_interval_join sel valAt 4745889 8192 8192 pairTotal4754081_8192 pairTotal4745889_8192 okpairTotal4754081_8192 okpairTotal4745889_8192
def pairTotal4762273_8192 := qv1141+qv1140
theorem okpairTotal4762273_8192 : querySum sel valAt 4762273 8192=pairTotal4762273_8192 := pair_interval_join sel valAt 4762273 4096 4096 qv1141 qv1140 qc1141 qc1140
def pairTotal4770465_8192 := qv1143+qv1142
theorem okpairTotal4770465_8192 : querySum sel valAt 4770465 8192=pairTotal4770465_8192 := pair_interval_join sel valAt 4770465 4096 4096 qv1143 qv1142 qc1143 qc1142
def pairTotal4762273_16384 := pairTotal4770465_8192+pairTotal4762273_8192
theorem okpairTotal4762273_16384 : querySum sel valAt 4762273 16384=pairTotal4762273_16384 := pair_interval_join sel valAt 4762273 8192 8192 pairTotal4770465_8192 pairTotal4762273_8192 okpairTotal4770465_8192 okpairTotal4762273_8192
def pairTotal4745889_32768 := pairTotal4762273_16384+pairTotal4745889_16384
theorem okpairTotal4745889_32768 : querySum sel valAt 4745889 32768=pairTotal4745889_32768 := pair_interval_join sel valAt 4745889 16384 16384 pairTotal4762273_16384 pairTotal4745889_16384 okpairTotal4762273_16384 okpairTotal4745889_16384
def pairTotal4778657_8192 := qv1145+qv1144
theorem okpairTotal4778657_8192 : querySum sel valAt 4778657 8192=pairTotal4778657_8192 := pair_interval_join sel valAt 4778657 4096 4096 qv1145 qv1144 qc1145 qc1144
def pairTotal4786849_8192 := qv1147+qv1146
theorem okpairTotal4786849_8192 : querySum sel valAt 4786849 8192=pairTotal4786849_8192 := pair_interval_join sel valAt 4786849 4096 4096 qv1147 qv1146 qc1147 qc1146
def pairTotal4778657_16384 := pairTotal4786849_8192+pairTotal4778657_8192
theorem okpairTotal4778657_16384 : querySum sel valAt 4778657 16384=pairTotal4778657_16384 := pair_interval_join sel valAt 4778657 8192 8192 pairTotal4786849_8192 pairTotal4778657_8192 okpairTotal4786849_8192 okpairTotal4778657_8192
def pairTotal4795041_8192 := qv1149+qv1148
theorem okpairTotal4795041_8192 : querySum sel valAt 4795041 8192=pairTotal4795041_8192 := pair_interval_join sel valAt 4795041 4096 4096 qv1149 qv1148 qc1149 qc1148
def pairTotal4803233_8192 := qv1151+qv1150
theorem okpairTotal4803233_8192 : querySum sel valAt 4803233 8192=pairTotal4803233_8192 := pair_interval_join sel valAt 4803233 4096 4096 qv1151 qv1150 qc1151 qc1150
def pairTotal4795041_16384 := pairTotal4803233_8192+pairTotal4795041_8192
theorem okpairTotal4795041_16384 : querySum sel valAt 4795041 16384=pairTotal4795041_16384 := pair_interval_join sel valAt 4795041 8192 8192 pairTotal4803233_8192 pairTotal4795041_8192 okpairTotal4803233_8192 okpairTotal4795041_8192
def pairTotal4778657_32768 := pairTotal4795041_16384+pairTotal4778657_16384
theorem okpairTotal4778657_32768 : querySum sel valAt 4778657 32768=pairTotal4778657_32768 := pair_interval_join sel valAt 4778657 16384 16384 pairTotal4795041_16384 pairTotal4778657_16384 okpairTotal4795041_16384 okpairTotal4778657_16384
def pairTotal4745889_65536 := pairTotal4778657_32768+pairTotal4745889_32768
theorem okpairTotal4745889_65536 : querySum sel valAt 4745889 65536=pairTotal4745889_65536 := pair_interval_join sel valAt 4745889 32768 32768 pairTotal4778657_32768 pairTotal4745889_32768 okpairTotal4778657_32768 okpairTotal4745889_32768
def pairTotal4680353_131072 := pairTotal4745889_65536+pairTotal4680353_65536
theorem okpairTotal4680353_131072 : querySum sel valAt 4680353 131072=pairTotal4680353_131072 := pair_interval_join sel valAt 4680353 65536 65536 pairTotal4745889_65536 pairTotal4680353_65536 okpairTotal4745889_65536 okpairTotal4680353_65536
def pairTotal4549281_262144 := pairTotal4680353_131072+pairTotal4549281_131072
theorem okpairTotal4549281_262144 : querySum sel valAt 4549281 262144=pairTotal4549281_262144 := pair_interval_join sel valAt 4549281 131072 131072 pairTotal4680353_131072 pairTotal4549281_131072 okpairTotal4680353_131072 okpairTotal4549281_131072
def pairTotal4287137_524288 := pairTotal4549281_262144+pairTotal4287137_262144
theorem okpairTotal4287137_524288 : querySum sel valAt 4287137 524288=pairTotal4287137_524288 := pair_interval_join sel valAt 4287137 262144 262144 pairTotal4549281_262144 pairTotal4287137_262144 okpairTotal4549281_262144 okpairTotal4287137_262144
end FiroozCount.WordCert14
