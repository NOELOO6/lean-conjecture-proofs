import PairGroups
import Word13Q16
import Word13Q17
import Word13Q18
import Word13Q19
import Word13Q20
import Word13Q21
import Word13Q22
import Word13Q23
import Word13Q24
import Word13Q25
import Word13Q26
import Word13Q27
import Word13Q28
import Word13Q29
import Word13Q30
import Word13Q31
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal567377_8192 := qv129+qv128
theorem okpairTotal567377_8192 : querySum sel valAt 567377 8192=pairTotal567377_8192 := pair_interval_join sel valAt 567377 4096 4096 qv129 qv128 qc129 qc128
def pairTotal575569_8192 := qv131+qv130
theorem okpairTotal575569_8192 : querySum sel valAt 575569 8192=pairTotal575569_8192 := pair_interval_join sel valAt 575569 4096 4096 qv131 qv130 qc131 qc130
def pairTotal567377_16384 := pairTotal575569_8192+pairTotal567377_8192
theorem okpairTotal567377_16384 : querySum sel valAt 567377 16384=pairTotal567377_16384 := pair_interval_join sel valAt 567377 8192 8192 pairTotal575569_8192 pairTotal567377_8192 okpairTotal575569_8192 okpairTotal567377_8192
def pairTotal583761_8192 := qv133+qv132
theorem okpairTotal583761_8192 : querySum sel valAt 583761 8192=pairTotal583761_8192 := pair_interval_join sel valAt 583761 4096 4096 qv133 qv132 qc133 qc132
def pairTotal591953_8192 := qv135+qv134
theorem okpairTotal591953_8192 : querySum sel valAt 591953 8192=pairTotal591953_8192 := pair_interval_join sel valAt 591953 4096 4096 qv135 qv134 qc135 qc134
def pairTotal583761_16384 := pairTotal591953_8192+pairTotal583761_8192
theorem okpairTotal583761_16384 : querySum sel valAt 583761 16384=pairTotal583761_16384 := pair_interval_join sel valAt 583761 8192 8192 pairTotal591953_8192 pairTotal583761_8192 okpairTotal591953_8192 okpairTotal583761_8192
def pairTotal567377_32768 := pairTotal583761_16384+pairTotal567377_16384
theorem okpairTotal567377_32768 : querySum sel valAt 567377 32768=pairTotal567377_32768 := pair_interval_join sel valAt 567377 16384 16384 pairTotal583761_16384 pairTotal567377_16384 okpairTotal583761_16384 okpairTotal567377_16384
def pairTotal600145_8192 := qv137+qv136
theorem okpairTotal600145_8192 : querySum sel valAt 600145 8192=pairTotal600145_8192 := pair_interval_join sel valAt 600145 4096 4096 qv137 qv136 qc137 qc136
def pairTotal608337_8192 := qv139+qv138
theorem okpairTotal608337_8192 : querySum sel valAt 608337 8192=pairTotal608337_8192 := pair_interval_join sel valAt 608337 4096 4096 qv139 qv138 qc139 qc138
def pairTotal600145_16384 := pairTotal608337_8192+pairTotal600145_8192
theorem okpairTotal600145_16384 : querySum sel valAt 600145 16384=pairTotal600145_16384 := pair_interval_join sel valAt 600145 8192 8192 pairTotal608337_8192 pairTotal600145_8192 okpairTotal608337_8192 okpairTotal600145_8192
def pairTotal616529_8192 := qv141+qv140
theorem okpairTotal616529_8192 : querySum sel valAt 616529 8192=pairTotal616529_8192 := pair_interval_join sel valAt 616529 4096 4096 qv141 qv140 qc141 qc140
def pairTotal624721_8192 := qv143+qv142
theorem okpairTotal624721_8192 : querySum sel valAt 624721 8192=pairTotal624721_8192 := pair_interval_join sel valAt 624721 4096 4096 qv143 qv142 qc143 qc142
def pairTotal616529_16384 := pairTotal624721_8192+pairTotal616529_8192
theorem okpairTotal616529_16384 : querySum sel valAt 616529 16384=pairTotal616529_16384 := pair_interval_join sel valAt 616529 8192 8192 pairTotal624721_8192 pairTotal616529_8192 okpairTotal624721_8192 okpairTotal616529_8192
def pairTotal600145_32768 := pairTotal616529_16384+pairTotal600145_16384
theorem okpairTotal600145_32768 : querySum sel valAt 600145 32768=pairTotal600145_32768 := pair_interval_join sel valAt 600145 16384 16384 pairTotal616529_16384 pairTotal600145_16384 okpairTotal616529_16384 okpairTotal600145_16384
def pairTotal567377_65536 := pairTotal600145_32768+pairTotal567377_32768
theorem okpairTotal567377_65536 : querySum sel valAt 567377 65536=pairTotal567377_65536 := pair_interval_join sel valAt 567377 32768 32768 pairTotal600145_32768 pairTotal567377_32768 okpairTotal600145_32768 okpairTotal567377_32768
def pairTotal632913_8192 := qv145+qv144
theorem okpairTotal632913_8192 : querySum sel valAt 632913 8192=pairTotal632913_8192 := pair_interval_join sel valAt 632913 4096 4096 qv145 qv144 qc145 qc144
def pairTotal641105_8192 := qv147+qv146
theorem okpairTotal641105_8192 : querySum sel valAt 641105 8192=pairTotal641105_8192 := pair_interval_join sel valAt 641105 4096 4096 qv147 qv146 qc147 qc146
def pairTotal632913_16384 := pairTotal641105_8192+pairTotal632913_8192
theorem okpairTotal632913_16384 : querySum sel valAt 632913 16384=pairTotal632913_16384 := pair_interval_join sel valAt 632913 8192 8192 pairTotal641105_8192 pairTotal632913_8192 okpairTotal641105_8192 okpairTotal632913_8192
def pairTotal649297_8192 := qv149+qv148
theorem okpairTotal649297_8192 : querySum sel valAt 649297 8192=pairTotal649297_8192 := pair_interval_join sel valAt 649297 4096 4096 qv149 qv148 qc149 qc148
def pairTotal657489_8192 := qv151+qv150
theorem okpairTotal657489_8192 : querySum sel valAt 657489 8192=pairTotal657489_8192 := pair_interval_join sel valAt 657489 4096 4096 qv151 qv150 qc151 qc150
def pairTotal649297_16384 := pairTotal657489_8192+pairTotal649297_8192
theorem okpairTotal649297_16384 : querySum sel valAt 649297 16384=pairTotal649297_16384 := pair_interval_join sel valAt 649297 8192 8192 pairTotal657489_8192 pairTotal649297_8192 okpairTotal657489_8192 okpairTotal649297_8192
def pairTotal632913_32768 := pairTotal649297_16384+pairTotal632913_16384
theorem okpairTotal632913_32768 : querySum sel valAt 632913 32768=pairTotal632913_32768 := pair_interval_join sel valAt 632913 16384 16384 pairTotal649297_16384 pairTotal632913_16384 okpairTotal649297_16384 okpairTotal632913_16384
def pairTotal665681_8192 := qv153+qv152
theorem okpairTotal665681_8192 : querySum sel valAt 665681 8192=pairTotal665681_8192 := pair_interval_join sel valAt 665681 4096 4096 qv153 qv152 qc153 qc152
def pairTotal673873_8192 := qv155+qv154
theorem okpairTotal673873_8192 : querySum sel valAt 673873 8192=pairTotal673873_8192 := pair_interval_join sel valAt 673873 4096 4096 qv155 qv154 qc155 qc154
def pairTotal665681_16384 := pairTotal673873_8192+pairTotal665681_8192
theorem okpairTotal665681_16384 : querySum sel valAt 665681 16384=pairTotal665681_16384 := pair_interval_join sel valAt 665681 8192 8192 pairTotal673873_8192 pairTotal665681_8192 okpairTotal673873_8192 okpairTotal665681_8192
def pairTotal682065_8192 := qv157+qv156
theorem okpairTotal682065_8192 : querySum sel valAt 682065 8192=pairTotal682065_8192 := pair_interval_join sel valAt 682065 4096 4096 qv157 qv156 qc157 qc156
def pairTotal690257_8192 := qv159+qv158
theorem okpairTotal690257_8192 : querySum sel valAt 690257 8192=pairTotal690257_8192 := pair_interval_join sel valAt 690257 4096 4096 qv159 qv158 qc159 qc158
def pairTotal682065_16384 := pairTotal690257_8192+pairTotal682065_8192
theorem okpairTotal682065_16384 : querySum sel valAt 682065 16384=pairTotal682065_16384 := pair_interval_join sel valAt 682065 8192 8192 pairTotal690257_8192 pairTotal682065_8192 okpairTotal690257_8192 okpairTotal682065_8192
def pairTotal665681_32768 := pairTotal682065_16384+pairTotal665681_16384
theorem okpairTotal665681_32768 : querySum sel valAt 665681 32768=pairTotal665681_32768 := pair_interval_join sel valAt 665681 16384 16384 pairTotal682065_16384 pairTotal665681_16384 okpairTotal682065_16384 okpairTotal665681_16384
def pairTotal632913_65536 := pairTotal665681_32768+pairTotal632913_32768
theorem okpairTotal632913_65536 : querySum sel valAt 632913 65536=pairTotal632913_65536 := pair_interval_join sel valAt 632913 32768 32768 pairTotal665681_32768 pairTotal632913_32768 okpairTotal665681_32768 okpairTotal632913_32768
def pairTotal567377_131072 := pairTotal632913_65536+pairTotal567377_65536
theorem okpairTotal567377_131072 : querySum sel valAt 567377 131072=pairTotal567377_131072 := pair_interval_join sel valAt 567377 65536 65536 pairTotal632913_65536 pairTotal567377_65536 okpairTotal632913_65536 okpairTotal567377_65536
def pairTotal698449_8192 := qv161+qv160
theorem okpairTotal698449_8192 : querySum sel valAt 698449 8192=pairTotal698449_8192 := pair_interval_join sel valAt 698449 4096 4096 qv161 qv160 qc161 qc160
def pairTotal706641_8192 := qv163+qv162
theorem okpairTotal706641_8192 : querySum sel valAt 706641 8192=pairTotal706641_8192 := pair_interval_join sel valAt 706641 4096 4096 qv163 qv162 qc163 qc162
def pairTotal698449_16384 := pairTotal706641_8192+pairTotal698449_8192
theorem okpairTotal698449_16384 : querySum sel valAt 698449 16384=pairTotal698449_16384 := pair_interval_join sel valAt 698449 8192 8192 pairTotal706641_8192 pairTotal698449_8192 okpairTotal706641_8192 okpairTotal698449_8192
def pairTotal714833_8192 := qv165+qv164
theorem okpairTotal714833_8192 : querySum sel valAt 714833 8192=pairTotal714833_8192 := pair_interval_join sel valAt 714833 4096 4096 qv165 qv164 qc165 qc164
def pairTotal723025_8192 := qv167+qv166
theorem okpairTotal723025_8192 : querySum sel valAt 723025 8192=pairTotal723025_8192 := pair_interval_join sel valAt 723025 4096 4096 qv167 qv166 qc167 qc166
def pairTotal714833_16384 := pairTotal723025_8192+pairTotal714833_8192
theorem okpairTotal714833_16384 : querySum sel valAt 714833 16384=pairTotal714833_16384 := pair_interval_join sel valAt 714833 8192 8192 pairTotal723025_8192 pairTotal714833_8192 okpairTotal723025_8192 okpairTotal714833_8192
def pairTotal698449_32768 := pairTotal714833_16384+pairTotal698449_16384
theorem okpairTotal698449_32768 : querySum sel valAt 698449 32768=pairTotal698449_32768 := pair_interval_join sel valAt 698449 16384 16384 pairTotal714833_16384 pairTotal698449_16384 okpairTotal714833_16384 okpairTotal698449_16384
def pairTotal731217_8192 := qv169+qv168
theorem okpairTotal731217_8192 : querySum sel valAt 731217 8192=pairTotal731217_8192 := pair_interval_join sel valAt 731217 4096 4096 qv169 qv168 qc169 qc168
def pairTotal739409_8192 := qv171+qv170
theorem okpairTotal739409_8192 : querySum sel valAt 739409 8192=pairTotal739409_8192 := pair_interval_join sel valAt 739409 4096 4096 qv171 qv170 qc171 qc170
def pairTotal731217_16384 := pairTotal739409_8192+pairTotal731217_8192
theorem okpairTotal731217_16384 : querySum sel valAt 731217 16384=pairTotal731217_16384 := pair_interval_join sel valAt 731217 8192 8192 pairTotal739409_8192 pairTotal731217_8192 okpairTotal739409_8192 okpairTotal731217_8192
def pairTotal747601_8192 := qv173+qv172
theorem okpairTotal747601_8192 : querySum sel valAt 747601 8192=pairTotal747601_8192 := pair_interval_join sel valAt 747601 4096 4096 qv173 qv172 qc173 qc172
def pairTotal755793_8192 := qv175+qv174
theorem okpairTotal755793_8192 : querySum sel valAt 755793 8192=pairTotal755793_8192 := pair_interval_join sel valAt 755793 4096 4096 qv175 qv174 qc175 qc174
def pairTotal747601_16384 := pairTotal755793_8192+pairTotal747601_8192
theorem okpairTotal747601_16384 : querySum sel valAt 747601 16384=pairTotal747601_16384 := pair_interval_join sel valAt 747601 8192 8192 pairTotal755793_8192 pairTotal747601_8192 okpairTotal755793_8192 okpairTotal747601_8192
def pairTotal731217_32768 := pairTotal747601_16384+pairTotal731217_16384
theorem okpairTotal731217_32768 : querySum sel valAt 731217 32768=pairTotal731217_32768 := pair_interval_join sel valAt 731217 16384 16384 pairTotal747601_16384 pairTotal731217_16384 okpairTotal747601_16384 okpairTotal731217_16384
def pairTotal698449_65536 := pairTotal731217_32768+pairTotal698449_32768
theorem okpairTotal698449_65536 : querySum sel valAt 698449 65536=pairTotal698449_65536 := pair_interval_join sel valAt 698449 32768 32768 pairTotal731217_32768 pairTotal698449_32768 okpairTotal731217_32768 okpairTotal698449_32768
def pairTotal763985_8192 := qv177+qv176
theorem okpairTotal763985_8192 : querySum sel valAt 763985 8192=pairTotal763985_8192 := pair_interval_join sel valAt 763985 4096 4096 qv177 qv176 qc177 qc176
def pairTotal772177_8192 := qv179+qv178
theorem okpairTotal772177_8192 : querySum sel valAt 772177 8192=pairTotal772177_8192 := pair_interval_join sel valAt 772177 4096 4096 qv179 qv178 qc179 qc178
def pairTotal763985_16384 := pairTotal772177_8192+pairTotal763985_8192
theorem okpairTotal763985_16384 : querySum sel valAt 763985 16384=pairTotal763985_16384 := pair_interval_join sel valAt 763985 8192 8192 pairTotal772177_8192 pairTotal763985_8192 okpairTotal772177_8192 okpairTotal763985_8192
def pairTotal780369_8192 := qv181+qv180
theorem okpairTotal780369_8192 : querySum sel valAt 780369 8192=pairTotal780369_8192 := pair_interval_join sel valAt 780369 4096 4096 qv181 qv180 qc181 qc180
def pairTotal788561_8192 := qv183+qv182
theorem okpairTotal788561_8192 : querySum sel valAt 788561 8192=pairTotal788561_8192 := pair_interval_join sel valAt 788561 4096 4096 qv183 qv182 qc183 qc182
def pairTotal780369_16384 := pairTotal788561_8192+pairTotal780369_8192
theorem okpairTotal780369_16384 : querySum sel valAt 780369 16384=pairTotal780369_16384 := pair_interval_join sel valAt 780369 8192 8192 pairTotal788561_8192 pairTotal780369_8192 okpairTotal788561_8192 okpairTotal780369_8192
def pairTotal763985_32768 := pairTotal780369_16384+pairTotal763985_16384
theorem okpairTotal763985_32768 : querySum sel valAt 763985 32768=pairTotal763985_32768 := pair_interval_join sel valAt 763985 16384 16384 pairTotal780369_16384 pairTotal763985_16384 okpairTotal780369_16384 okpairTotal763985_16384
def pairTotal796753_8192 := qv185+qv184
theorem okpairTotal796753_8192 : querySum sel valAt 796753 8192=pairTotal796753_8192 := pair_interval_join sel valAt 796753 4096 4096 qv185 qv184 qc185 qc184
def pairTotal804945_8192 := qv187+qv186
theorem okpairTotal804945_8192 : querySum sel valAt 804945 8192=pairTotal804945_8192 := pair_interval_join sel valAt 804945 4096 4096 qv187 qv186 qc187 qc186
def pairTotal796753_16384 := pairTotal804945_8192+pairTotal796753_8192
theorem okpairTotal796753_16384 : querySum sel valAt 796753 16384=pairTotal796753_16384 := pair_interval_join sel valAt 796753 8192 8192 pairTotal804945_8192 pairTotal796753_8192 okpairTotal804945_8192 okpairTotal796753_8192
def pairTotal813137_8192 := qv189+qv188
theorem okpairTotal813137_8192 : querySum sel valAt 813137 8192=pairTotal813137_8192 := pair_interval_join sel valAt 813137 4096 4096 qv189 qv188 qc189 qc188
def pairTotal821329_8192 := qv191+qv190
theorem okpairTotal821329_8192 : querySum sel valAt 821329 8192=pairTotal821329_8192 := pair_interval_join sel valAt 821329 4096 4096 qv191 qv190 qc191 qc190
def pairTotal813137_16384 := pairTotal821329_8192+pairTotal813137_8192
theorem okpairTotal813137_16384 : querySum sel valAt 813137 16384=pairTotal813137_16384 := pair_interval_join sel valAt 813137 8192 8192 pairTotal821329_8192 pairTotal813137_8192 okpairTotal821329_8192 okpairTotal813137_8192
def pairTotal796753_32768 := pairTotal813137_16384+pairTotal796753_16384
theorem okpairTotal796753_32768 : querySum sel valAt 796753 32768=pairTotal796753_32768 := pair_interval_join sel valAt 796753 16384 16384 pairTotal813137_16384 pairTotal796753_16384 okpairTotal813137_16384 okpairTotal796753_16384
def pairTotal763985_65536 := pairTotal796753_32768+pairTotal763985_32768
theorem okpairTotal763985_65536 : querySum sel valAt 763985 65536=pairTotal763985_65536 := pair_interval_join sel valAt 763985 32768 32768 pairTotal796753_32768 pairTotal763985_32768 okpairTotal796753_32768 okpairTotal763985_32768
def pairTotal698449_131072 := pairTotal763985_65536+pairTotal698449_65536
theorem okpairTotal698449_131072 : querySum sel valAt 698449 131072=pairTotal698449_131072 := pair_interval_join sel valAt 698449 65536 65536 pairTotal763985_65536 pairTotal698449_65536 okpairTotal763985_65536 okpairTotal698449_65536
def pairTotal567377_262144 := pairTotal698449_131072+pairTotal567377_131072
theorem okpairTotal567377_262144 : querySum sel valAt 567377 262144=pairTotal567377_262144 := pair_interval_join sel valAt 567377 131072 131072 pairTotal698449_131072 pairTotal567377_131072 okpairTotal698449_131072 okpairTotal567377_131072
def pairTotal829521_8192 := qv193+qv192
theorem okpairTotal829521_8192 : querySum sel valAt 829521 8192=pairTotal829521_8192 := pair_interval_join sel valAt 829521 4096 4096 qv193 qv192 qc193 qc192
def pairTotal837713_8192 := qv195+qv194
theorem okpairTotal837713_8192 : querySum sel valAt 837713 8192=pairTotal837713_8192 := pair_interval_join sel valAt 837713 4096 4096 qv195 qv194 qc195 qc194
def pairTotal829521_16384 := pairTotal837713_8192+pairTotal829521_8192
theorem okpairTotal829521_16384 : querySum sel valAt 829521 16384=pairTotal829521_16384 := pair_interval_join sel valAt 829521 8192 8192 pairTotal837713_8192 pairTotal829521_8192 okpairTotal837713_8192 okpairTotal829521_8192
def pairTotal845905_8192 := qv197+qv196
theorem okpairTotal845905_8192 : querySum sel valAt 845905 8192=pairTotal845905_8192 := pair_interval_join sel valAt 845905 4096 4096 qv197 qv196 qc197 qc196
def pairTotal854097_8192 := qv199+qv198
theorem okpairTotal854097_8192 : querySum sel valAt 854097 8192=pairTotal854097_8192 := pair_interval_join sel valAt 854097 4096 4096 qv199 qv198 qc199 qc198
def pairTotal845905_16384 := pairTotal854097_8192+pairTotal845905_8192
theorem okpairTotal845905_16384 : querySum sel valAt 845905 16384=pairTotal845905_16384 := pair_interval_join sel valAt 845905 8192 8192 pairTotal854097_8192 pairTotal845905_8192 okpairTotal854097_8192 okpairTotal845905_8192
def pairTotal829521_32768 := pairTotal845905_16384+pairTotal829521_16384
theorem okpairTotal829521_32768 : querySum sel valAt 829521 32768=pairTotal829521_32768 := pair_interval_join sel valAt 829521 16384 16384 pairTotal845905_16384 pairTotal829521_16384 okpairTotal845905_16384 okpairTotal829521_16384
def pairTotal862289_8192 := qv201+qv200
theorem okpairTotal862289_8192 : querySum sel valAt 862289 8192=pairTotal862289_8192 := pair_interval_join sel valAt 862289 4096 4096 qv201 qv200 qc201 qc200
def pairTotal870481_8192 := qv203+qv202
theorem okpairTotal870481_8192 : querySum sel valAt 870481 8192=pairTotal870481_8192 := pair_interval_join sel valAt 870481 4096 4096 qv203 qv202 qc203 qc202
def pairTotal862289_16384 := pairTotal870481_8192+pairTotal862289_8192
theorem okpairTotal862289_16384 : querySum sel valAt 862289 16384=pairTotal862289_16384 := pair_interval_join sel valAt 862289 8192 8192 pairTotal870481_8192 pairTotal862289_8192 okpairTotal870481_8192 okpairTotal862289_8192
def pairTotal878673_8192 := qv205+qv204
theorem okpairTotal878673_8192 : querySum sel valAt 878673 8192=pairTotal878673_8192 := pair_interval_join sel valAt 878673 4096 4096 qv205 qv204 qc205 qc204
def pairTotal886865_8192 := qv207+qv206
theorem okpairTotal886865_8192 : querySum sel valAt 886865 8192=pairTotal886865_8192 := pair_interval_join sel valAt 886865 4096 4096 qv207 qv206 qc207 qc206
def pairTotal878673_16384 := pairTotal886865_8192+pairTotal878673_8192
theorem okpairTotal878673_16384 : querySum sel valAt 878673 16384=pairTotal878673_16384 := pair_interval_join sel valAt 878673 8192 8192 pairTotal886865_8192 pairTotal878673_8192 okpairTotal886865_8192 okpairTotal878673_8192
def pairTotal862289_32768 := pairTotal878673_16384+pairTotal862289_16384
theorem okpairTotal862289_32768 : querySum sel valAt 862289 32768=pairTotal862289_32768 := pair_interval_join sel valAt 862289 16384 16384 pairTotal878673_16384 pairTotal862289_16384 okpairTotal878673_16384 okpairTotal862289_16384
def pairTotal829521_65536 := pairTotal862289_32768+pairTotal829521_32768
theorem okpairTotal829521_65536 : querySum sel valAt 829521 65536=pairTotal829521_65536 := pair_interval_join sel valAt 829521 32768 32768 pairTotal862289_32768 pairTotal829521_32768 okpairTotal862289_32768 okpairTotal829521_32768
def pairTotal895057_8192 := qv209+qv208
theorem okpairTotal895057_8192 : querySum sel valAt 895057 8192=pairTotal895057_8192 := pair_interval_join sel valAt 895057 4096 4096 qv209 qv208 qc209 qc208
def pairTotal903249_8192 := qv211+qv210
theorem okpairTotal903249_8192 : querySum sel valAt 903249 8192=pairTotal903249_8192 := pair_interval_join sel valAt 903249 4096 4096 qv211 qv210 qc211 qc210
def pairTotal895057_16384 := pairTotal903249_8192+pairTotal895057_8192
theorem okpairTotal895057_16384 : querySum sel valAt 895057 16384=pairTotal895057_16384 := pair_interval_join sel valAt 895057 8192 8192 pairTotal903249_8192 pairTotal895057_8192 okpairTotal903249_8192 okpairTotal895057_8192
def pairTotal911441_8192 := qv213+qv212
theorem okpairTotal911441_8192 : querySum sel valAt 911441 8192=pairTotal911441_8192 := pair_interval_join sel valAt 911441 4096 4096 qv213 qv212 qc213 qc212
def pairTotal919633_8192 := qv215+qv214
theorem okpairTotal919633_8192 : querySum sel valAt 919633 8192=pairTotal919633_8192 := pair_interval_join sel valAt 919633 4096 4096 qv215 qv214 qc215 qc214
def pairTotal911441_16384 := pairTotal919633_8192+pairTotal911441_8192
theorem okpairTotal911441_16384 : querySum sel valAt 911441 16384=pairTotal911441_16384 := pair_interval_join sel valAt 911441 8192 8192 pairTotal919633_8192 pairTotal911441_8192 okpairTotal919633_8192 okpairTotal911441_8192
def pairTotal895057_32768 := pairTotal911441_16384+pairTotal895057_16384
theorem okpairTotal895057_32768 : querySum sel valAt 895057 32768=pairTotal895057_32768 := pair_interval_join sel valAt 895057 16384 16384 pairTotal911441_16384 pairTotal895057_16384 okpairTotal911441_16384 okpairTotal895057_16384
def pairTotal927825_8192 := qv217+qv216
theorem okpairTotal927825_8192 : querySum sel valAt 927825 8192=pairTotal927825_8192 := pair_interval_join sel valAt 927825 4096 4096 qv217 qv216 qc217 qc216
def pairTotal936017_8192 := qv219+qv218
theorem okpairTotal936017_8192 : querySum sel valAt 936017 8192=pairTotal936017_8192 := pair_interval_join sel valAt 936017 4096 4096 qv219 qv218 qc219 qc218
def pairTotal927825_16384 := pairTotal936017_8192+pairTotal927825_8192
theorem okpairTotal927825_16384 : querySum sel valAt 927825 16384=pairTotal927825_16384 := pair_interval_join sel valAt 927825 8192 8192 pairTotal936017_8192 pairTotal927825_8192 okpairTotal936017_8192 okpairTotal927825_8192
def pairTotal944209_8192 := qv221+qv220
theorem okpairTotal944209_8192 : querySum sel valAt 944209 8192=pairTotal944209_8192 := pair_interval_join sel valAt 944209 4096 4096 qv221 qv220 qc221 qc220
def pairTotal952401_8192 := qv223+qv222
theorem okpairTotal952401_8192 : querySum sel valAt 952401 8192=pairTotal952401_8192 := pair_interval_join sel valAt 952401 4096 4096 qv223 qv222 qc223 qc222
def pairTotal944209_16384 := pairTotal952401_8192+pairTotal944209_8192
theorem okpairTotal944209_16384 : querySum sel valAt 944209 16384=pairTotal944209_16384 := pair_interval_join sel valAt 944209 8192 8192 pairTotal952401_8192 pairTotal944209_8192 okpairTotal952401_8192 okpairTotal944209_8192
def pairTotal927825_32768 := pairTotal944209_16384+pairTotal927825_16384
theorem okpairTotal927825_32768 : querySum sel valAt 927825 32768=pairTotal927825_32768 := pair_interval_join sel valAt 927825 16384 16384 pairTotal944209_16384 pairTotal927825_16384 okpairTotal944209_16384 okpairTotal927825_16384
def pairTotal895057_65536 := pairTotal927825_32768+pairTotal895057_32768
theorem okpairTotal895057_65536 : querySum sel valAt 895057 65536=pairTotal895057_65536 := pair_interval_join sel valAt 895057 32768 32768 pairTotal927825_32768 pairTotal895057_32768 okpairTotal927825_32768 okpairTotal895057_32768
def pairTotal829521_131072 := pairTotal895057_65536+pairTotal829521_65536
theorem okpairTotal829521_131072 : querySum sel valAt 829521 131072=pairTotal829521_131072 := pair_interval_join sel valAt 829521 65536 65536 pairTotal895057_65536 pairTotal829521_65536 okpairTotal895057_65536 okpairTotal829521_65536
def pairTotal960593_8192 := qv225+qv224
theorem okpairTotal960593_8192 : querySum sel valAt 960593 8192=pairTotal960593_8192 := pair_interval_join sel valAt 960593 4096 4096 qv225 qv224 qc225 qc224
def pairTotal968785_8192 := qv227+qv226
theorem okpairTotal968785_8192 : querySum sel valAt 968785 8192=pairTotal968785_8192 := pair_interval_join sel valAt 968785 4096 4096 qv227 qv226 qc227 qc226
def pairTotal960593_16384 := pairTotal968785_8192+pairTotal960593_8192
theorem okpairTotal960593_16384 : querySum sel valAt 960593 16384=pairTotal960593_16384 := pair_interval_join sel valAt 960593 8192 8192 pairTotal968785_8192 pairTotal960593_8192 okpairTotal968785_8192 okpairTotal960593_8192
def pairTotal976977_8192 := qv229+qv228
theorem okpairTotal976977_8192 : querySum sel valAt 976977 8192=pairTotal976977_8192 := pair_interval_join sel valAt 976977 4096 4096 qv229 qv228 qc229 qc228
def pairTotal985169_8192 := qv231+qv230
theorem okpairTotal985169_8192 : querySum sel valAt 985169 8192=pairTotal985169_8192 := pair_interval_join sel valAt 985169 4096 4096 qv231 qv230 qc231 qc230
def pairTotal976977_16384 := pairTotal985169_8192+pairTotal976977_8192
theorem okpairTotal976977_16384 : querySum sel valAt 976977 16384=pairTotal976977_16384 := pair_interval_join sel valAt 976977 8192 8192 pairTotal985169_8192 pairTotal976977_8192 okpairTotal985169_8192 okpairTotal976977_8192
def pairTotal960593_32768 := pairTotal976977_16384+pairTotal960593_16384
theorem okpairTotal960593_32768 : querySum sel valAt 960593 32768=pairTotal960593_32768 := pair_interval_join sel valAt 960593 16384 16384 pairTotal976977_16384 pairTotal960593_16384 okpairTotal976977_16384 okpairTotal960593_16384
def pairTotal993361_8192 := qv233+qv232
theorem okpairTotal993361_8192 : querySum sel valAt 993361 8192=pairTotal993361_8192 := pair_interval_join sel valAt 993361 4096 4096 qv233 qv232 qc233 qc232
def pairTotal1001553_8192 := qv235+qv234
theorem okpairTotal1001553_8192 : querySum sel valAt 1001553 8192=pairTotal1001553_8192 := pair_interval_join sel valAt 1001553 4096 4096 qv235 qv234 qc235 qc234
def pairTotal993361_16384 := pairTotal1001553_8192+pairTotal993361_8192
theorem okpairTotal993361_16384 : querySum sel valAt 993361 16384=pairTotal993361_16384 := pair_interval_join sel valAt 993361 8192 8192 pairTotal1001553_8192 pairTotal993361_8192 okpairTotal1001553_8192 okpairTotal993361_8192
def pairTotal1009745_8192 := qv237+qv236
theorem okpairTotal1009745_8192 : querySum sel valAt 1009745 8192=pairTotal1009745_8192 := pair_interval_join sel valAt 1009745 4096 4096 qv237 qv236 qc237 qc236
def pairTotal1017937_8192 := qv239+qv238
theorem okpairTotal1017937_8192 : querySum sel valAt 1017937 8192=pairTotal1017937_8192 := pair_interval_join sel valAt 1017937 4096 4096 qv239 qv238 qc239 qc238
def pairTotal1009745_16384 := pairTotal1017937_8192+pairTotal1009745_8192
theorem okpairTotal1009745_16384 : querySum sel valAt 1009745 16384=pairTotal1009745_16384 := pair_interval_join sel valAt 1009745 8192 8192 pairTotal1017937_8192 pairTotal1009745_8192 okpairTotal1017937_8192 okpairTotal1009745_8192
def pairTotal993361_32768 := pairTotal1009745_16384+pairTotal993361_16384
theorem okpairTotal993361_32768 : querySum sel valAt 993361 32768=pairTotal993361_32768 := pair_interval_join sel valAt 993361 16384 16384 pairTotal1009745_16384 pairTotal993361_16384 okpairTotal1009745_16384 okpairTotal993361_16384
def pairTotal960593_65536 := pairTotal993361_32768+pairTotal960593_32768
theorem okpairTotal960593_65536 : querySum sel valAt 960593 65536=pairTotal960593_65536 := pair_interval_join sel valAt 960593 32768 32768 pairTotal993361_32768 pairTotal960593_32768 okpairTotal993361_32768 okpairTotal960593_32768
def pairTotal1026129_8192 := qv241+qv240
theorem okpairTotal1026129_8192 : querySum sel valAt 1026129 8192=pairTotal1026129_8192 := pair_interval_join sel valAt 1026129 4096 4096 qv241 qv240 qc241 qc240
def pairTotal1034321_8192 := qv243+qv242
theorem okpairTotal1034321_8192 : querySum sel valAt 1034321 8192=pairTotal1034321_8192 := pair_interval_join sel valAt 1034321 4096 4096 qv243 qv242 qc243 qc242
def pairTotal1026129_16384 := pairTotal1034321_8192+pairTotal1026129_8192
theorem okpairTotal1026129_16384 : querySum sel valAt 1026129 16384=pairTotal1026129_16384 := pair_interval_join sel valAt 1026129 8192 8192 pairTotal1034321_8192 pairTotal1026129_8192 okpairTotal1034321_8192 okpairTotal1026129_8192
def pairTotal1042513_8192 := qv245+qv244
theorem okpairTotal1042513_8192 : querySum sel valAt 1042513 8192=pairTotal1042513_8192 := pair_interval_join sel valAt 1042513 4096 4096 qv245 qv244 qc245 qc244
def pairTotal1050705_8192 := qv247+qv246
theorem okpairTotal1050705_8192 : querySum sel valAt 1050705 8192=pairTotal1050705_8192 := pair_interval_join sel valAt 1050705 4096 4096 qv247 qv246 qc247 qc246
def pairTotal1042513_16384 := pairTotal1050705_8192+pairTotal1042513_8192
theorem okpairTotal1042513_16384 : querySum sel valAt 1042513 16384=pairTotal1042513_16384 := pair_interval_join sel valAt 1042513 8192 8192 pairTotal1050705_8192 pairTotal1042513_8192 okpairTotal1050705_8192 okpairTotal1042513_8192
def pairTotal1026129_32768 := pairTotal1042513_16384+pairTotal1026129_16384
theorem okpairTotal1026129_32768 : querySum sel valAt 1026129 32768=pairTotal1026129_32768 := pair_interval_join sel valAt 1026129 16384 16384 pairTotal1042513_16384 pairTotal1026129_16384 okpairTotal1042513_16384 okpairTotal1026129_16384
def pairTotal1058897_8192 := qv249+qv248
theorem okpairTotal1058897_8192 : querySum sel valAt 1058897 8192=pairTotal1058897_8192 := pair_interval_join sel valAt 1058897 4096 4096 qv249 qv248 qc249 qc248
def pairTotal1067089_8192 := qv251+qv250
theorem okpairTotal1067089_8192 : querySum sel valAt 1067089 8192=pairTotal1067089_8192 := pair_interval_join sel valAt 1067089 4096 4096 qv251 qv250 qc251 qc250
def pairTotal1058897_16384 := pairTotal1067089_8192+pairTotal1058897_8192
theorem okpairTotal1058897_16384 : querySum sel valAt 1058897 16384=pairTotal1058897_16384 := pair_interval_join sel valAt 1058897 8192 8192 pairTotal1067089_8192 pairTotal1058897_8192 okpairTotal1067089_8192 okpairTotal1058897_8192
def pairTotal1075281_8192 := qv253+qv252
theorem okpairTotal1075281_8192 : querySum sel valAt 1075281 8192=pairTotal1075281_8192 := pair_interval_join sel valAt 1075281 4096 4096 qv253 qv252 qc253 qc252
def pairTotal1083473_8192 := qv255+qv254
theorem okpairTotal1083473_8192 : querySum sel valAt 1083473 8192=pairTotal1083473_8192 := pair_interval_join sel valAt 1083473 4096 4096 qv255 qv254 qc255 qc254
def pairTotal1075281_16384 := pairTotal1083473_8192+pairTotal1075281_8192
theorem okpairTotal1075281_16384 : querySum sel valAt 1075281 16384=pairTotal1075281_16384 := pair_interval_join sel valAt 1075281 8192 8192 pairTotal1083473_8192 pairTotal1075281_8192 okpairTotal1083473_8192 okpairTotal1075281_8192
def pairTotal1058897_32768 := pairTotal1075281_16384+pairTotal1058897_16384
theorem okpairTotal1058897_32768 : querySum sel valAt 1058897 32768=pairTotal1058897_32768 := pair_interval_join sel valAt 1058897 16384 16384 pairTotal1075281_16384 pairTotal1058897_16384 okpairTotal1075281_16384 okpairTotal1058897_16384
def pairTotal1026129_65536 := pairTotal1058897_32768+pairTotal1026129_32768
theorem okpairTotal1026129_65536 : querySum sel valAt 1026129 65536=pairTotal1026129_65536 := pair_interval_join sel valAt 1026129 32768 32768 pairTotal1058897_32768 pairTotal1026129_32768 okpairTotal1058897_32768 okpairTotal1026129_32768
def pairTotal960593_131072 := pairTotal1026129_65536+pairTotal960593_65536
theorem okpairTotal960593_131072 : querySum sel valAt 960593 131072=pairTotal960593_131072 := pair_interval_join sel valAt 960593 65536 65536 pairTotal1026129_65536 pairTotal960593_65536 okpairTotal1026129_65536 okpairTotal960593_65536
def pairTotal829521_262144 := pairTotal960593_131072+pairTotal829521_131072
theorem okpairTotal829521_262144 : querySum sel valAt 829521 262144=pairTotal829521_262144 := pair_interval_join sel valAt 829521 131072 131072 pairTotal960593_131072 pairTotal829521_131072 okpairTotal960593_131072 okpairTotal829521_131072
def pairTotal567377_524288 := pairTotal829521_262144+pairTotal567377_262144
theorem okpairTotal567377_524288 : querySum sel valAt 567377 524288=pairTotal567377_524288 := pair_interval_join sel valAt 567377 262144 262144 pairTotal829521_262144 pairTotal567377_262144 okpairTotal829521_262144 okpairTotal567377_262144
end FiroozCount.WordCert13
