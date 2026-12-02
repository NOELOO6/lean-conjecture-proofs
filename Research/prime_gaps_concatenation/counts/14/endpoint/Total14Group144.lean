import PairGroups
import Word14Q144
import Word14Q145
import Word14Q146
import Word14Q147
import Word14Q148
import Word14Q149
import Word14Q150
import Word14Q151
import Word14Q152
import Word14Q153
import Word14Q154
import Word14Q155
import Word14Q156
import Word14Q157
import Word14Q158
import Word14Q159
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal4811425_8192 := qv1153+qv1152
theorem okpairTotal4811425_8192 : querySum sel valAt 4811425 8192=pairTotal4811425_8192 := pair_interval_join sel valAt 4811425 4096 4096 qv1153 qv1152 qc1153 qc1152
def pairTotal4819617_8192 := qv1155+qv1154
theorem okpairTotal4819617_8192 : querySum sel valAt 4819617 8192=pairTotal4819617_8192 := pair_interval_join sel valAt 4819617 4096 4096 qv1155 qv1154 qc1155 qc1154
def pairTotal4811425_16384 := pairTotal4819617_8192+pairTotal4811425_8192
theorem okpairTotal4811425_16384 : querySum sel valAt 4811425 16384=pairTotal4811425_16384 := pair_interval_join sel valAt 4811425 8192 8192 pairTotal4819617_8192 pairTotal4811425_8192 okpairTotal4819617_8192 okpairTotal4811425_8192
def pairTotal4827809_8192 := qv1157+qv1156
theorem okpairTotal4827809_8192 : querySum sel valAt 4827809 8192=pairTotal4827809_8192 := pair_interval_join sel valAt 4827809 4096 4096 qv1157 qv1156 qc1157 qc1156
def pairTotal4836001_8192 := qv1159+qv1158
theorem okpairTotal4836001_8192 : querySum sel valAt 4836001 8192=pairTotal4836001_8192 := pair_interval_join sel valAt 4836001 4096 4096 qv1159 qv1158 qc1159 qc1158
def pairTotal4827809_16384 := pairTotal4836001_8192+pairTotal4827809_8192
theorem okpairTotal4827809_16384 : querySum sel valAt 4827809 16384=pairTotal4827809_16384 := pair_interval_join sel valAt 4827809 8192 8192 pairTotal4836001_8192 pairTotal4827809_8192 okpairTotal4836001_8192 okpairTotal4827809_8192
def pairTotal4811425_32768 := pairTotal4827809_16384+pairTotal4811425_16384
theorem okpairTotal4811425_32768 : querySum sel valAt 4811425 32768=pairTotal4811425_32768 := pair_interval_join sel valAt 4811425 16384 16384 pairTotal4827809_16384 pairTotal4811425_16384 okpairTotal4827809_16384 okpairTotal4811425_16384
def pairTotal4844193_8192 := qv1161+qv1160
theorem okpairTotal4844193_8192 : querySum sel valAt 4844193 8192=pairTotal4844193_8192 := pair_interval_join sel valAt 4844193 4096 4096 qv1161 qv1160 qc1161 qc1160
def pairTotal4852385_8192 := qv1163+qv1162
theorem okpairTotal4852385_8192 : querySum sel valAt 4852385 8192=pairTotal4852385_8192 := pair_interval_join sel valAt 4852385 4096 4096 qv1163 qv1162 qc1163 qc1162
def pairTotal4844193_16384 := pairTotal4852385_8192+pairTotal4844193_8192
theorem okpairTotal4844193_16384 : querySum sel valAt 4844193 16384=pairTotal4844193_16384 := pair_interval_join sel valAt 4844193 8192 8192 pairTotal4852385_8192 pairTotal4844193_8192 okpairTotal4852385_8192 okpairTotal4844193_8192
def pairTotal4860577_8192 := qv1165+qv1164
theorem okpairTotal4860577_8192 : querySum sel valAt 4860577 8192=pairTotal4860577_8192 := pair_interval_join sel valAt 4860577 4096 4096 qv1165 qv1164 qc1165 qc1164
def pairTotal4868769_8192 := qv1167+qv1166
theorem okpairTotal4868769_8192 : querySum sel valAt 4868769 8192=pairTotal4868769_8192 := pair_interval_join sel valAt 4868769 4096 4096 qv1167 qv1166 qc1167 qc1166
def pairTotal4860577_16384 := pairTotal4868769_8192+pairTotal4860577_8192
theorem okpairTotal4860577_16384 : querySum sel valAt 4860577 16384=pairTotal4860577_16384 := pair_interval_join sel valAt 4860577 8192 8192 pairTotal4868769_8192 pairTotal4860577_8192 okpairTotal4868769_8192 okpairTotal4860577_8192
def pairTotal4844193_32768 := pairTotal4860577_16384+pairTotal4844193_16384
theorem okpairTotal4844193_32768 : querySum sel valAt 4844193 32768=pairTotal4844193_32768 := pair_interval_join sel valAt 4844193 16384 16384 pairTotal4860577_16384 pairTotal4844193_16384 okpairTotal4860577_16384 okpairTotal4844193_16384
def pairTotal4811425_65536 := pairTotal4844193_32768+pairTotal4811425_32768
theorem okpairTotal4811425_65536 : querySum sel valAt 4811425 65536=pairTotal4811425_65536 := pair_interval_join sel valAt 4811425 32768 32768 pairTotal4844193_32768 pairTotal4811425_32768 okpairTotal4844193_32768 okpairTotal4811425_32768
def pairTotal4876961_8192 := qv1169+qv1168
theorem okpairTotal4876961_8192 : querySum sel valAt 4876961 8192=pairTotal4876961_8192 := pair_interval_join sel valAt 4876961 4096 4096 qv1169 qv1168 qc1169 qc1168
def pairTotal4885153_8192 := qv1171+qv1170
theorem okpairTotal4885153_8192 : querySum sel valAt 4885153 8192=pairTotal4885153_8192 := pair_interval_join sel valAt 4885153 4096 4096 qv1171 qv1170 qc1171 qc1170
def pairTotal4876961_16384 := pairTotal4885153_8192+pairTotal4876961_8192
theorem okpairTotal4876961_16384 : querySum sel valAt 4876961 16384=pairTotal4876961_16384 := pair_interval_join sel valAt 4876961 8192 8192 pairTotal4885153_8192 pairTotal4876961_8192 okpairTotal4885153_8192 okpairTotal4876961_8192
def pairTotal4893345_8192 := qv1173+qv1172
theorem okpairTotal4893345_8192 : querySum sel valAt 4893345 8192=pairTotal4893345_8192 := pair_interval_join sel valAt 4893345 4096 4096 qv1173 qv1172 qc1173 qc1172
def pairTotal4901537_8192 := qv1175+qv1174
theorem okpairTotal4901537_8192 : querySum sel valAt 4901537 8192=pairTotal4901537_8192 := pair_interval_join sel valAt 4901537 4096 4096 qv1175 qv1174 qc1175 qc1174
def pairTotal4893345_16384 := pairTotal4901537_8192+pairTotal4893345_8192
theorem okpairTotal4893345_16384 : querySum sel valAt 4893345 16384=pairTotal4893345_16384 := pair_interval_join sel valAt 4893345 8192 8192 pairTotal4901537_8192 pairTotal4893345_8192 okpairTotal4901537_8192 okpairTotal4893345_8192
def pairTotal4876961_32768 := pairTotal4893345_16384+pairTotal4876961_16384
theorem okpairTotal4876961_32768 : querySum sel valAt 4876961 32768=pairTotal4876961_32768 := pair_interval_join sel valAt 4876961 16384 16384 pairTotal4893345_16384 pairTotal4876961_16384 okpairTotal4893345_16384 okpairTotal4876961_16384
def pairTotal4909729_8192 := qv1177+qv1176
theorem okpairTotal4909729_8192 : querySum sel valAt 4909729 8192=pairTotal4909729_8192 := pair_interval_join sel valAt 4909729 4096 4096 qv1177 qv1176 qc1177 qc1176
def pairTotal4917921_8192 := qv1179+qv1178
theorem okpairTotal4917921_8192 : querySum sel valAt 4917921 8192=pairTotal4917921_8192 := pair_interval_join sel valAt 4917921 4096 4096 qv1179 qv1178 qc1179 qc1178
def pairTotal4909729_16384 := pairTotal4917921_8192+pairTotal4909729_8192
theorem okpairTotal4909729_16384 : querySum sel valAt 4909729 16384=pairTotal4909729_16384 := pair_interval_join sel valAt 4909729 8192 8192 pairTotal4917921_8192 pairTotal4909729_8192 okpairTotal4917921_8192 okpairTotal4909729_8192
def pairTotal4926113_8192 := qv1181+qv1180
theorem okpairTotal4926113_8192 : querySum sel valAt 4926113 8192=pairTotal4926113_8192 := pair_interval_join sel valAt 4926113 4096 4096 qv1181 qv1180 qc1181 qc1180
def pairTotal4934305_8192 := qv1183+qv1182
theorem okpairTotal4934305_8192 : querySum sel valAt 4934305 8192=pairTotal4934305_8192 := pair_interval_join sel valAt 4934305 4096 4096 qv1183 qv1182 qc1183 qc1182
def pairTotal4926113_16384 := pairTotal4934305_8192+pairTotal4926113_8192
theorem okpairTotal4926113_16384 : querySum sel valAt 4926113 16384=pairTotal4926113_16384 := pair_interval_join sel valAt 4926113 8192 8192 pairTotal4934305_8192 pairTotal4926113_8192 okpairTotal4934305_8192 okpairTotal4926113_8192
def pairTotal4909729_32768 := pairTotal4926113_16384+pairTotal4909729_16384
theorem okpairTotal4909729_32768 : querySum sel valAt 4909729 32768=pairTotal4909729_32768 := pair_interval_join sel valAt 4909729 16384 16384 pairTotal4926113_16384 pairTotal4909729_16384 okpairTotal4926113_16384 okpairTotal4909729_16384
def pairTotal4876961_65536 := pairTotal4909729_32768+pairTotal4876961_32768
theorem okpairTotal4876961_65536 : querySum sel valAt 4876961 65536=pairTotal4876961_65536 := pair_interval_join sel valAt 4876961 32768 32768 pairTotal4909729_32768 pairTotal4876961_32768 okpairTotal4909729_32768 okpairTotal4876961_32768
def pairTotal4811425_131072 := pairTotal4876961_65536+pairTotal4811425_65536
theorem okpairTotal4811425_131072 : querySum sel valAt 4811425 131072=pairTotal4811425_131072 := pair_interval_join sel valAt 4811425 65536 65536 pairTotal4876961_65536 pairTotal4811425_65536 okpairTotal4876961_65536 okpairTotal4811425_65536
def pairTotal4942497_8192 := qv1185+qv1184
theorem okpairTotal4942497_8192 : querySum sel valAt 4942497 8192=pairTotal4942497_8192 := pair_interval_join sel valAt 4942497 4096 4096 qv1185 qv1184 qc1185 qc1184
def pairTotal4950689_8192 := qv1187+qv1186
theorem okpairTotal4950689_8192 : querySum sel valAt 4950689 8192=pairTotal4950689_8192 := pair_interval_join sel valAt 4950689 4096 4096 qv1187 qv1186 qc1187 qc1186
def pairTotal4942497_16384 := pairTotal4950689_8192+pairTotal4942497_8192
theorem okpairTotal4942497_16384 : querySum sel valAt 4942497 16384=pairTotal4942497_16384 := pair_interval_join sel valAt 4942497 8192 8192 pairTotal4950689_8192 pairTotal4942497_8192 okpairTotal4950689_8192 okpairTotal4942497_8192
def pairTotal4958881_8192 := qv1189+qv1188
theorem okpairTotal4958881_8192 : querySum sel valAt 4958881 8192=pairTotal4958881_8192 := pair_interval_join sel valAt 4958881 4096 4096 qv1189 qv1188 qc1189 qc1188
def pairTotal4967073_8192 := qv1191+qv1190
theorem okpairTotal4967073_8192 : querySum sel valAt 4967073 8192=pairTotal4967073_8192 := pair_interval_join sel valAt 4967073 4096 4096 qv1191 qv1190 qc1191 qc1190
def pairTotal4958881_16384 := pairTotal4967073_8192+pairTotal4958881_8192
theorem okpairTotal4958881_16384 : querySum sel valAt 4958881 16384=pairTotal4958881_16384 := pair_interval_join sel valAt 4958881 8192 8192 pairTotal4967073_8192 pairTotal4958881_8192 okpairTotal4967073_8192 okpairTotal4958881_8192
def pairTotal4942497_32768 := pairTotal4958881_16384+pairTotal4942497_16384
theorem okpairTotal4942497_32768 : querySum sel valAt 4942497 32768=pairTotal4942497_32768 := pair_interval_join sel valAt 4942497 16384 16384 pairTotal4958881_16384 pairTotal4942497_16384 okpairTotal4958881_16384 okpairTotal4942497_16384
def pairTotal4975265_8192 := qv1193+qv1192
theorem okpairTotal4975265_8192 : querySum sel valAt 4975265 8192=pairTotal4975265_8192 := pair_interval_join sel valAt 4975265 4096 4096 qv1193 qv1192 qc1193 qc1192
def pairTotal4983457_8192 := qv1195+qv1194
theorem okpairTotal4983457_8192 : querySum sel valAt 4983457 8192=pairTotal4983457_8192 := pair_interval_join sel valAt 4983457 4096 4096 qv1195 qv1194 qc1195 qc1194
def pairTotal4975265_16384 := pairTotal4983457_8192+pairTotal4975265_8192
theorem okpairTotal4975265_16384 : querySum sel valAt 4975265 16384=pairTotal4975265_16384 := pair_interval_join sel valAt 4975265 8192 8192 pairTotal4983457_8192 pairTotal4975265_8192 okpairTotal4983457_8192 okpairTotal4975265_8192
def pairTotal4991649_8192 := qv1197+qv1196
theorem okpairTotal4991649_8192 : querySum sel valAt 4991649 8192=pairTotal4991649_8192 := pair_interval_join sel valAt 4991649 4096 4096 qv1197 qv1196 qc1197 qc1196
def pairTotal4999841_8192 := qv1199+qv1198
theorem okpairTotal4999841_8192 : querySum sel valAt 4999841 8192=pairTotal4999841_8192 := pair_interval_join sel valAt 4999841 4096 4096 qv1199 qv1198 qc1199 qc1198
def pairTotal4991649_16384 := pairTotal4999841_8192+pairTotal4991649_8192
theorem okpairTotal4991649_16384 : querySum sel valAt 4991649 16384=pairTotal4991649_16384 := pair_interval_join sel valAt 4991649 8192 8192 pairTotal4999841_8192 pairTotal4991649_8192 okpairTotal4999841_8192 okpairTotal4991649_8192
def pairTotal4975265_32768 := pairTotal4991649_16384+pairTotal4975265_16384
theorem okpairTotal4975265_32768 : querySum sel valAt 4975265 32768=pairTotal4975265_32768 := pair_interval_join sel valAt 4975265 16384 16384 pairTotal4991649_16384 pairTotal4975265_16384 okpairTotal4991649_16384 okpairTotal4975265_16384
def pairTotal4942497_65536 := pairTotal4975265_32768+pairTotal4942497_32768
theorem okpairTotal4942497_65536 : querySum sel valAt 4942497 65536=pairTotal4942497_65536 := pair_interval_join sel valAt 4942497 32768 32768 pairTotal4975265_32768 pairTotal4942497_32768 okpairTotal4975265_32768 okpairTotal4942497_32768
def pairTotal5008033_8192 := qv1201+qv1200
theorem okpairTotal5008033_8192 : querySum sel valAt 5008033 8192=pairTotal5008033_8192 := pair_interval_join sel valAt 5008033 4096 4096 qv1201 qv1200 qc1201 qc1200
def pairTotal5016225_8192 := qv1203+qv1202
theorem okpairTotal5016225_8192 : querySum sel valAt 5016225 8192=pairTotal5016225_8192 := pair_interval_join sel valAt 5016225 4096 4096 qv1203 qv1202 qc1203 qc1202
def pairTotal5008033_16384 := pairTotal5016225_8192+pairTotal5008033_8192
theorem okpairTotal5008033_16384 : querySum sel valAt 5008033 16384=pairTotal5008033_16384 := pair_interval_join sel valAt 5008033 8192 8192 pairTotal5016225_8192 pairTotal5008033_8192 okpairTotal5016225_8192 okpairTotal5008033_8192
def pairTotal5024417_8192 := qv1205+qv1204
theorem okpairTotal5024417_8192 : querySum sel valAt 5024417 8192=pairTotal5024417_8192 := pair_interval_join sel valAt 5024417 4096 4096 qv1205 qv1204 qc1205 qc1204
def pairTotal5032609_8192 := qv1207+qv1206
theorem okpairTotal5032609_8192 : querySum sel valAt 5032609 8192=pairTotal5032609_8192 := pair_interval_join sel valAt 5032609 4096 4096 qv1207 qv1206 qc1207 qc1206
def pairTotal5024417_16384 := pairTotal5032609_8192+pairTotal5024417_8192
theorem okpairTotal5024417_16384 : querySum sel valAt 5024417 16384=pairTotal5024417_16384 := pair_interval_join sel valAt 5024417 8192 8192 pairTotal5032609_8192 pairTotal5024417_8192 okpairTotal5032609_8192 okpairTotal5024417_8192
def pairTotal5008033_32768 := pairTotal5024417_16384+pairTotal5008033_16384
theorem okpairTotal5008033_32768 : querySum sel valAt 5008033 32768=pairTotal5008033_32768 := pair_interval_join sel valAt 5008033 16384 16384 pairTotal5024417_16384 pairTotal5008033_16384 okpairTotal5024417_16384 okpairTotal5008033_16384
def pairTotal5040801_8192 := qv1209+qv1208
theorem okpairTotal5040801_8192 : querySum sel valAt 5040801 8192=pairTotal5040801_8192 := pair_interval_join sel valAt 5040801 4096 4096 qv1209 qv1208 qc1209 qc1208
def pairTotal5048993_8192 := qv1211+qv1210
theorem okpairTotal5048993_8192 : querySum sel valAt 5048993 8192=pairTotal5048993_8192 := pair_interval_join sel valAt 5048993 4096 4096 qv1211 qv1210 qc1211 qc1210
def pairTotal5040801_16384 := pairTotal5048993_8192+pairTotal5040801_8192
theorem okpairTotal5040801_16384 : querySum sel valAt 5040801 16384=pairTotal5040801_16384 := pair_interval_join sel valAt 5040801 8192 8192 pairTotal5048993_8192 pairTotal5040801_8192 okpairTotal5048993_8192 okpairTotal5040801_8192
def pairTotal5057185_8192 := qv1213+qv1212
theorem okpairTotal5057185_8192 : querySum sel valAt 5057185 8192=pairTotal5057185_8192 := pair_interval_join sel valAt 5057185 4096 4096 qv1213 qv1212 qc1213 qc1212
def pairTotal5065377_8192 := qv1215+qv1214
theorem okpairTotal5065377_8192 : querySum sel valAt 5065377 8192=pairTotal5065377_8192 := pair_interval_join sel valAt 5065377 4096 4096 qv1215 qv1214 qc1215 qc1214
def pairTotal5057185_16384 := pairTotal5065377_8192+pairTotal5057185_8192
theorem okpairTotal5057185_16384 : querySum sel valAt 5057185 16384=pairTotal5057185_16384 := pair_interval_join sel valAt 5057185 8192 8192 pairTotal5065377_8192 pairTotal5057185_8192 okpairTotal5065377_8192 okpairTotal5057185_8192
def pairTotal5040801_32768 := pairTotal5057185_16384+pairTotal5040801_16384
theorem okpairTotal5040801_32768 : querySum sel valAt 5040801 32768=pairTotal5040801_32768 := pair_interval_join sel valAt 5040801 16384 16384 pairTotal5057185_16384 pairTotal5040801_16384 okpairTotal5057185_16384 okpairTotal5040801_16384
def pairTotal5008033_65536 := pairTotal5040801_32768+pairTotal5008033_32768
theorem okpairTotal5008033_65536 : querySum sel valAt 5008033 65536=pairTotal5008033_65536 := pair_interval_join sel valAt 5008033 32768 32768 pairTotal5040801_32768 pairTotal5008033_32768 okpairTotal5040801_32768 okpairTotal5008033_32768
def pairTotal4942497_131072 := pairTotal5008033_65536+pairTotal4942497_65536
theorem okpairTotal4942497_131072 : querySum sel valAt 4942497 131072=pairTotal4942497_131072 := pair_interval_join sel valAt 4942497 65536 65536 pairTotal5008033_65536 pairTotal4942497_65536 okpairTotal5008033_65536 okpairTotal4942497_65536
def pairTotal4811425_262144 := pairTotal4942497_131072+pairTotal4811425_131072
theorem okpairTotal4811425_262144 : querySum sel valAt 4811425 262144=pairTotal4811425_262144 := pair_interval_join sel valAt 4811425 131072 131072 pairTotal4942497_131072 pairTotal4811425_131072 okpairTotal4942497_131072 okpairTotal4811425_131072
def pairTotal5073569_8192 := qv1217+qv1216
theorem okpairTotal5073569_8192 : querySum sel valAt 5073569 8192=pairTotal5073569_8192 := pair_interval_join sel valAt 5073569 4096 4096 qv1217 qv1216 qc1217 qc1216
def pairTotal5081761_8192 := qv1219+qv1218
theorem okpairTotal5081761_8192 : querySum sel valAt 5081761 8192=pairTotal5081761_8192 := pair_interval_join sel valAt 5081761 4096 4096 qv1219 qv1218 qc1219 qc1218
def pairTotal5073569_16384 := pairTotal5081761_8192+pairTotal5073569_8192
theorem okpairTotal5073569_16384 : querySum sel valAt 5073569 16384=pairTotal5073569_16384 := pair_interval_join sel valAt 5073569 8192 8192 pairTotal5081761_8192 pairTotal5073569_8192 okpairTotal5081761_8192 okpairTotal5073569_8192
def pairTotal5089953_8192 := qv1221+qv1220
theorem okpairTotal5089953_8192 : querySum sel valAt 5089953 8192=pairTotal5089953_8192 := pair_interval_join sel valAt 5089953 4096 4096 qv1221 qv1220 qc1221 qc1220
def pairTotal5098145_8192 := qv1223+qv1222
theorem okpairTotal5098145_8192 : querySum sel valAt 5098145 8192=pairTotal5098145_8192 := pair_interval_join sel valAt 5098145 4096 4096 qv1223 qv1222 qc1223 qc1222
def pairTotal5089953_16384 := pairTotal5098145_8192+pairTotal5089953_8192
theorem okpairTotal5089953_16384 : querySum sel valAt 5089953 16384=pairTotal5089953_16384 := pair_interval_join sel valAt 5089953 8192 8192 pairTotal5098145_8192 pairTotal5089953_8192 okpairTotal5098145_8192 okpairTotal5089953_8192
def pairTotal5073569_32768 := pairTotal5089953_16384+pairTotal5073569_16384
theorem okpairTotal5073569_32768 : querySum sel valAt 5073569 32768=pairTotal5073569_32768 := pair_interval_join sel valAt 5073569 16384 16384 pairTotal5089953_16384 pairTotal5073569_16384 okpairTotal5089953_16384 okpairTotal5073569_16384
def pairTotal5106337_8192 := qv1225+qv1224
theorem okpairTotal5106337_8192 : querySum sel valAt 5106337 8192=pairTotal5106337_8192 := pair_interval_join sel valAt 5106337 4096 4096 qv1225 qv1224 qc1225 qc1224
def pairTotal5114529_8192 := qv1227+qv1226
theorem okpairTotal5114529_8192 : querySum sel valAt 5114529 8192=pairTotal5114529_8192 := pair_interval_join sel valAt 5114529 4096 4096 qv1227 qv1226 qc1227 qc1226
def pairTotal5106337_16384 := pairTotal5114529_8192+pairTotal5106337_8192
theorem okpairTotal5106337_16384 : querySum sel valAt 5106337 16384=pairTotal5106337_16384 := pair_interval_join sel valAt 5106337 8192 8192 pairTotal5114529_8192 pairTotal5106337_8192 okpairTotal5114529_8192 okpairTotal5106337_8192
def pairTotal5122721_8192 := qv1229+qv1228
theorem okpairTotal5122721_8192 : querySum sel valAt 5122721 8192=pairTotal5122721_8192 := pair_interval_join sel valAt 5122721 4096 4096 qv1229 qv1228 qc1229 qc1228
def pairTotal5130913_8192 := qv1231+qv1230
theorem okpairTotal5130913_8192 : querySum sel valAt 5130913 8192=pairTotal5130913_8192 := pair_interval_join sel valAt 5130913 4096 4096 qv1231 qv1230 qc1231 qc1230
def pairTotal5122721_16384 := pairTotal5130913_8192+pairTotal5122721_8192
theorem okpairTotal5122721_16384 : querySum sel valAt 5122721 16384=pairTotal5122721_16384 := pair_interval_join sel valAt 5122721 8192 8192 pairTotal5130913_8192 pairTotal5122721_8192 okpairTotal5130913_8192 okpairTotal5122721_8192
def pairTotal5106337_32768 := pairTotal5122721_16384+pairTotal5106337_16384
theorem okpairTotal5106337_32768 : querySum sel valAt 5106337 32768=pairTotal5106337_32768 := pair_interval_join sel valAt 5106337 16384 16384 pairTotal5122721_16384 pairTotal5106337_16384 okpairTotal5122721_16384 okpairTotal5106337_16384
def pairTotal5073569_65536 := pairTotal5106337_32768+pairTotal5073569_32768
theorem okpairTotal5073569_65536 : querySum sel valAt 5073569 65536=pairTotal5073569_65536 := pair_interval_join sel valAt 5073569 32768 32768 pairTotal5106337_32768 pairTotal5073569_32768 okpairTotal5106337_32768 okpairTotal5073569_32768
def pairTotal5139105_8192 := qv1233+qv1232
theorem okpairTotal5139105_8192 : querySum sel valAt 5139105 8192=pairTotal5139105_8192 := pair_interval_join sel valAt 5139105 4096 4096 qv1233 qv1232 qc1233 qc1232
def pairTotal5147297_8192 := qv1235+qv1234
theorem okpairTotal5147297_8192 : querySum sel valAt 5147297 8192=pairTotal5147297_8192 := pair_interval_join sel valAt 5147297 4096 4096 qv1235 qv1234 qc1235 qc1234
def pairTotal5139105_16384 := pairTotal5147297_8192+pairTotal5139105_8192
theorem okpairTotal5139105_16384 : querySum sel valAt 5139105 16384=pairTotal5139105_16384 := pair_interval_join sel valAt 5139105 8192 8192 pairTotal5147297_8192 pairTotal5139105_8192 okpairTotal5147297_8192 okpairTotal5139105_8192
def pairTotal5155489_8192 := qv1237+qv1236
theorem okpairTotal5155489_8192 : querySum sel valAt 5155489 8192=pairTotal5155489_8192 := pair_interval_join sel valAt 5155489 4096 4096 qv1237 qv1236 qc1237 qc1236
def pairTotal5163681_8192 := qv1239+qv1238
theorem okpairTotal5163681_8192 : querySum sel valAt 5163681 8192=pairTotal5163681_8192 := pair_interval_join sel valAt 5163681 4096 4096 qv1239 qv1238 qc1239 qc1238
def pairTotal5155489_16384 := pairTotal5163681_8192+pairTotal5155489_8192
theorem okpairTotal5155489_16384 : querySum sel valAt 5155489 16384=pairTotal5155489_16384 := pair_interval_join sel valAt 5155489 8192 8192 pairTotal5163681_8192 pairTotal5155489_8192 okpairTotal5163681_8192 okpairTotal5155489_8192
def pairTotal5139105_32768 := pairTotal5155489_16384+pairTotal5139105_16384
theorem okpairTotal5139105_32768 : querySum sel valAt 5139105 32768=pairTotal5139105_32768 := pair_interval_join sel valAt 5139105 16384 16384 pairTotal5155489_16384 pairTotal5139105_16384 okpairTotal5155489_16384 okpairTotal5139105_16384
def pairTotal5171873_8192 := qv1241+qv1240
theorem okpairTotal5171873_8192 : querySum sel valAt 5171873 8192=pairTotal5171873_8192 := pair_interval_join sel valAt 5171873 4096 4096 qv1241 qv1240 qc1241 qc1240
def pairTotal5180065_8192 := qv1243+qv1242
theorem okpairTotal5180065_8192 : querySum sel valAt 5180065 8192=pairTotal5180065_8192 := pair_interval_join sel valAt 5180065 4096 4096 qv1243 qv1242 qc1243 qc1242
def pairTotal5171873_16384 := pairTotal5180065_8192+pairTotal5171873_8192
theorem okpairTotal5171873_16384 : querySum sel valAt 5171873 16384=pairTotal5171873_16384 := pair_interval_join sel valAt 5171873 8192 8192 pairTotal5180065_8192 pairTotal5171873_8192 okpairTotal5180065_8192 okpairTotal5171873_8192
def pairTotal5188257_8192 := qv1245+qv1244
theorem okpairTotal5188257_8192 : querySum sel valAt 5188257 8192=pairTotal5188257_8192 := pair_interval_join sel valAt 5188257 4096 4096 qv1245 qv1244 qc1245 qc1244
def pairTotal5196449_8192 := qv1247+qv1246
theorem okpairTotal5196449_8192 : querySum sel valAt 5196449 8192=pairTotal5196449_8192 := pair_interval_join sel valAt 5196449 4096 4096 qv1247 qv1246 qc1247 qc1246
def pairTotal5188257_16384 := pairTotal5196449_8192+pairTotal5188257_8192
theorem okpairTotal5188257_16384 : querySum sel valAt 5188257 16384=pairTotal5188257_16384 := pair_interval_join sel valAt 5188257 8192 8192 pairTotal5196449_8192 pairTotal5188257_8192 okpairTotal5196449_8192 okpairTotal5188257_8192
def pairTotal5171873_32768 := pairTotal5188257_16384+pairTotal5171873_16384
theorem okpairTotal5171873_32768 : querySum sel valAt 5171873 32768=pairTotal5171873_32768 := pair_interval_join sel valAt 5171873 16384 16384 pairTotal5188257_16384 pairTotal5171873_16384 okpairTotal5188257_16384 okpairTotal5171873_16384
def pairTotal5139105_65536 := pairTotal5171873_32768+pairTotal5139105_32768
theorem okpairTotal5139105_65536 : querySum sel valAt 5139105 65536=pairTotal5139105_65536 := pair_interval_join sel valAt 5139105 32768 32768 pairTotal5171873_32768 pairTotal5139105_32768 okpairTotal5171873_32768 okpairTotal5139105_32768
def pairTotal5073569_131072 := pairTotal5139105_65536+pairTotal5073569_65536
theorem okpairTotal5073569_131072 : querySum sel valAt 5073569 131072=pairTotal5073569_131072 := pair_interval_join sel valAt 5073569 65536 65536 pairTotal5139105_65536 pairTotal5073569_65536 okpairTotal5139105_65536 okpairTotal5073569_65536
def pairTotal5204641_8192 := qv1249+qv1248
theorem okpairTotal5204641_8192 : querySum sel valAt 5204641 8192=pairTotal5204641_8192 := pair_interval_join sel valAt 5204641 4096 4096 qv1249 qv1248 qc1249 qc1248
def pairTotal5212833_8192 := qv1251+qv1250
theorem okpairTotal5212833_8192 : querySum sel valAt 5212833 8192=pairTotal5212833_8192 := pair_interval_join sel valAt 5212833 4096 4096 qv1251 qv1250 qc1251 qc1250
def pairTotal5204641_16384 := pairTotal5212833_8192+pairTotal5204641_8192
theorem okpairTotal5204641_16384 : querySum sel valAt 5204641 16384=pairTotal5204641_16384 := pair_interval_join sel valAt 5204641 8192 8192 pairTotal5212833_8192 pairTotal5204641_8192 okpairTotal5212833_8192 okpairTotal5204641_8192
def pairTotal5221025_8192 := qv1253+qv1252
theorem okpairTotal5221025_8192 : querySum sel valAt 5221025 8192=pairTotal5221025_8192 := pair_interval_join sel valAt 5221025 4096 4096 qv1253 qv1252 qc1253 qc1252
def pairTotal5229217_8192 := qv1255+qv1254
theorem okpairTotal5229217_8192 : querySum sel valAt 5229217 8192=pairTotal5229217_8192 := pair_interval_join sel valAt 5229217 4096 4096 qv1255 qv1254 qc1255 qc1254
def pairTotal5221025_16384 := pairTotal5229217_8192+pairTotal5221025_8192
theorem okpairTotal5221025_16384 : querySum sel valAt 5221025 16384=pairTotal5221025_16384 := pair_interval_join sel valAt 5221025 8192 8192 pairTotal5229217_8192 pairTotal5221025_8192 okpairTotal5229217_8192 okpairTotal5221025_8192
def pairTotal5204641_32768 := pairTotal5221025_16384+pairTotal5204641_16384
theorem okpairTotal5204641_32768 : querySum sel valAt 5204641 32768=pairTotal5204641_32768 := pair_interval_join sel valAt 5204641 16384 16384 pairTotal5221025_16384 pairTotal5204641_16384 okpairTotal5221025_16384 okpairTotal5204641_16384
def pairTotal5237409_8192 := qv1257+qv1256
theorem okpairTotal5237409_8192 : querySum sel valAt 5237409 8192=pairTotal5237409_8192 := pair_interval_join sel valAt 5237409 4096 4096 qv1257 qv1256 qc1257 qc1256
def pairTotal5245601_8192 := qv1259+qv1258
theorem okpairTotal5245601_8192 : querySum sel valAt 5245601 8192=pairTotal5245601_8192 := pair_interval_join sel valAt 5245601 4096 4096 qv1259 qv1258 qc1259 qc1258
def pairTotal5237409_16384 := pairTotal5245601_8192+pairTotal5237409_8192
theorem okpairTotal5237409_16384 : querySum sel valAt 5237409 16384=pairTotal5237409_16384 := pair_interval_join sel valAt 5237409 8192 8192 pairTotal5245601_8192 pairTotal5237409_8192 okpairTotal5245601_8192 okpairTotal5237409_8192
def pairTotal5253793_8192 := qv1261+qv1260
theorem okpairTotal5253793_8192 : querySum sel valAt 5253793 8192=pairTotal5253793_8192 := pair_interval_join sel valAt 5253793 4096 4096 qv1261 qv1260 qc1261 qc1260
def pairTotal5261985_8192 := qv1263+qv1262
theorem okpairTotal5261985_8192 : querySum sel valAt 5261985 8192=pairTotal5261985_8192 := pair_interval_join sel valAt 5261985 4096 4096 qv1263 qv1262 qc1263 qc1262
def pairTotal5253793_16384 := pairTotal5261985_8192+pairTotal5253793_8192
theorem okpairTotal5253793_16384 : querySum sel valAt 5253793 16384=pairTotal5253793_16384 := pair_interval_join sel valAt 5253793 8192 8192 pairTotal5261985_8192 pairTotal5253793_8192 okpairTotal5261985_8192 okpairTotal5253793_8192
def pairTotal5237409_32768 := pairTotal5253793_16384+pairTotal5237409_16384
theorem okpairTotal5237409_32768 : querySum sel valAt 5237409 32768=pairTotal5237409_32768 := pair_interval_join sel valAt 5237409 16384 16384 pairTotal5253793_16384 pairTotal5237409_16384 okpairTotal5253793_16384 okpairTotal5237409_16384
def pairTotal5204641_65536 := pairTotal5237409_32768+pairTotal5204641_32768
theorem okpairTotal5204641_65536 : querySum sel valAt 5204641 65536=pairTotal5204641_65536 := pair_interval_join sel valAt 5204641 32768 32768 pairTotal5237409_32768 pairTotal5204641_32768 okpairTotal5237409_32768 okpairTotal5204641_32768
def pairTotal5270177_8192 := qv1265+qv1264
theorem okpairTotal5270177_8192 : querySum sel valAt 5270177 8192=pairTotal5270177_8192 := pair_interval_join sel valAt 5270177 4096 4096 qv1265 qv1264 qc1265 qc1264
def pairTotal5278369_8192 := qv1267+qv1266
theorem okpairTotal5278369_8192 : querySum sel valAt 5278369 8192=pairTotal5278369_8192 := pair_interval_join sel valAt 5278369 4096 4096 qv1267 qv1266 qc1267 qc1266
def pairTotal5270177_16384 := pairTotal5278369_8192+pairTotal5270177_8192
theorem okpairTotal5270177_16384 : querySum sel valAt 5270177 16384=pairTotal5270177_16384 := pair_interval_join sel valAt 5270177 8192 8192 pairTotal5278369_8192 pairTotal5270177_8192 okpairTotal5278369_8192 okpairTotal5270177_8192
def pairTotal5286561_8192 := qv1269+qv1268
theorem okpairTotal5286561_8192 : querySum sel valAt 5286561 8192=pairTotal5286561_8192 := pair_interval_join sel valAt 5286561 4096 4096 qv1269 qv1268 qc1269 qc1268
def pairTotal5294753_8192 := qv1271+qv1270
theorem okpairTotal5294753_8192 : querySum sel valAt 5294753 8192=pairTotal5294753_8192 := pair_interval_join sel valAt 5294753 4096 4096 qv1271 qv1270 qc1271 qc1270
def pairTotal5286561_16384 := pairTotal5294753_8192+pairTotal5286561_8192
theorem okpairTotal5286561_16384 : querySum sel valAt 5286561 16384=pairTotal5286561_16384 := pair_interval_join sel valAt 5286561 8192 8192 pairTotal5294753_8192 pairTotal5286561_8192 okpairTotal5294753_8192 okpairTotal5286561_8192
def pairTotal5270177_32768 := pairTotal5286561_16384+pairTotal5270177_16384
theorem okpairTotal5270177_32768 : querySum sel valAt 5270177 32768=pairTotal5270177_32768 := pair_interval_join sel valAt 5270177 16384 16384 pairTotal5286561_16384 pairTotal5270177_16384 okpairTotal5286561_16384 okpairTotal5270177_16384
def pairTotal5302945_8192 := qv1273+qv1272
theorem okpairTotal5302945_8192 : querySum sel valAt 5302945 8192=pairTotal5302945_8192 := pair_interval_join sel valAt 5302945 4096 4096 qv1273 qv1272 qc1273 qc1272
def pairTotal5311137_8192 := qv1275+qv1274
theorem okpairTotal5311137_8192 : querySum sel valAt 5311137 8192=pairTotal5311137_8192 := pair_interval_join sel valAt 5311137 4096 4096 qv1275 qv1274 qc1275 qc1274
def pairTotal5302945_16384 := pairTotal5311137_8192+pairTotal5302945_8192
theorem okpairTotal5302945_16384 : querySum sel valAt 5302945 16384=pairTotal5302945_16384 := pair_interval_join sel valAt 5302945 8192 8192 pairTotal5311137_8192 pairTotal5302945_8192 okpairTotal5311137_8192 okpairTotal5302945_8192
def pairTotal5319329_8192 := qv1277+qv1276
theorem okpairTotal5319329_8192 : querySum sel valAt 5319329 8192=pairTotal5319329_8192 := pair_interval_join sel valAt 5319329 4096 4096 qv1277 qv1276 qc1277 qc1276
def pairTotal5327521_8192 := qv1279+qv1278
theorem okpairTotal5327521_8192 : querySum sel valAt 5327521 8192=pairTotal5327521_8192 := pair_interval_join sel valAt 5327521 4096 4096 qv1279 qv1278 qc1279 qc1278
def pairTotal5319329_16384 := pairTotal5327521_8192+pairTotal5319329_8192
theorem okpairTotal5319329_16384 : querySum sel valAt 5319329 16384=pairTotal5319329_16384 := pair_interval_join sel valAt 5319329 8192 8192 pairTotal5327521_8192 pairTotal5319329_8192 okpairTotal5327521_8192 okpairTotal5319329_8192
def pairTotal5302945_32768 := pairTotal5319329_16384+pairTotal5302945_16384
theorem okpairTotal5302945_32768 : querySum sel valAt 5302945 32768=pairTotal5302945_32768 := pair_interval_join sel valAt 5302945 16384 16384 pairTotal5319329_16384 pairTotal5302945_16384 okpairTotal5319329_16384 okpairTotal5302945_16384
def pairTotal5270177_65536 := pairTotal5302945_32768+pairTotal5270177_32768
theorem okpairTotal5270177_65536 : querySum sel valAt 5270177 65536=pairTotal5270177_65536 := pair_interval_join sel valAt 5270177 32768 32768 pairTotal5302945_32768 pairTotal5270177_32768 okpairTotal5302945_32768 okpairTotal5270177_32768
def pairTotal5204641_131072 := pairTotal5270177_65536+pairTotal5204641_65536
theorem okpairTotal5204641_131072 : querySum sel valAt 5204641 131072=pairTotal5204641_131072 := pair_interval_join sel valAt 5204641 65536 65536 pairTotal5270177_65536 pairTotal5204641_65536 okpairTotal5270177_65536 okpairTotal5204641_65536
def pairTotal5073569_262144 := pairTotal5204641_131072+pairTotal5073569_131072
theorem okpairTotal5073569_262144 : querySum sel valAt 5073569 262144=pairTotal5073569_262144 := pair_interval_join sel valAt 5073569 131072 131072 pairTotal5204641_131072 pairTotal5073569_131072 okpairTotal5204641_131072 okpairTotal5073569_131072
def pairTotal4811425_524288 := pairTotal5073569_262144+pairTotal4811425_262144
theorem okpairTotal4811425_524288 : querySum sel valAt 4811425 524288=pairTotal4811425_524288 := pair_interval_join sel valAt 4811425 262144 262144 pairTotal5073569_262144 pairTotal4811425_262144 okpairTotal5073569_262144 okpairTotal4811425_262144
end FiroozCount.WordCert14
