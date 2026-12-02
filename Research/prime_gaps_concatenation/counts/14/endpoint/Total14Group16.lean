import PairGroups
import Word14Q16
import Word14Q17
import Word14Q18
import Word14Q19
import Word14Q20
import Word14Q21
import Word14Q22
import Word14Q23
import Word14Q24
import Word14Q25
import Word14Q26
import Word14Q27
import Word14Q28
import Word14Q29
import Word14Q30
import Word14Q31
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal617121_8192 := qv129+qv128
theorem okpairTotal617121_8192 : querySum sel valAt 617121 8192=pairTotal617121_8192 := pair_interval_join sel valAt 617121 4096 4096 qv129 qv128 qc129 qc128
def pairTotal625313_8192 := qv131+qv130
theorem okpairTotal625313_8192 : querySum sel valAt 625313 8192=pairTotal625313_8192 := pair_interval_join sel valAt 625313 4096 4096 qv131 qv130 qc131 qc130
def pairTotal617121_16384 := pairTotal625313_8192+pairTotal617121_8192
theorem okpairTotal617121_16384 : querySum sel valAt 617121 16384=pairTotal617121_16384 := pair_interval_join sel valAt 617121 8192 8192 pairTotal625313_8192 pairTotal617121_8192 okpairTotal625313_8192 okpairTotal617121_8192
def pairTotal633505_8192 := qv133+qv132
theorem okpairTotal633505_8192 : querySum sel valAt 633505 8192=pairTotal633505_8192 := pair_interval_join sel valAt 633505 4096 4096 qv133 qv132 qc133 qc132
def pairTotal641697_8192 := qv135+qv134
theorem okpairTotal641697_8192 : querySum sel valAt 641697 8192=pairTotal641697_8192 := pair_interval_join sel valAt 641697 4096 4096 qv135 qv134 qc135 qc134
def pairTotal633505_16384 := pairTotal641697_8192+pairTotal633505_8192
theorem okpairTotal633505_16384 : querySum sel valAt 633505 16384=pairTotal633505_16384 := pair_interval_join sel valAt 633505 8192 8192 pairTotal641697_8192 pairTotal633505_8192 okpairTotal641697_8192 okpairTotal633505_8192
def pairTotal617121_32768 := pairTotal633505_16384+pairTotal617121_16384
theorem okpairTotal617121_32768 : querySum sel valAt 617121 32768=pairTotal617121_32768 := pair_interval_join sel valAt 617121 16384 16384 pairTotal633505_16384 pairTotal617121_16384 okpairTotal633505_16384 okpairTotal617121_16384
def pairTotal649889_8192 := qv137+qv136
theorem okpairTotal649889_8192 : querySum sel valAt 649889 8192=pairTotal649889_8192 := pair_interval_join sel valAt 649889 4096 4096 qv137 qv136 qc137 qc136
def pairTotal658081_8192 := qv139+qv138
theorem okpairTotal658081_8192 : querySum sel valAt 658081 8192=pairTotal658081_8192 := pair_interval_join sel valAt 658081 4096 4096 qv139 qv138 qc139 qc138
def pairTotal649889_16384 := pairTotal658081_8192+pairTotal649889_8192
theorem okpairTotal649889_16384 : querySum sel valAt 649889 16384=pairTotal649889_16384 := pair_interval_join sel valAt 649889 8192 8192 pairTotal658081_8192 pairTotal649889_8192 okpairTotal658081_8192 okpairTotal649889_8192
def pairTotal666273_8192 := qv141+qv140
theorem okpairTotal666273_8192 : querySum sel valAt 666273 8192=pairTotal666273_8192 := pair_interval_join sel valAt 666273 4096 4096 qv141 qv140 qc141 qc140
def pairTotal674465_8192 := qv143+qv142
theorem okpairTotal674465_8192 : querySum sel valAt 674465 8192=pairTotal674465_8192 := pair_interval_join sel valAt 674465 4096 4096 qv143 qv142 qc143 qc142
def pairTotal666273_16384 := pairTotal674465_8192+pairTotal666273_8192
theorem okpairTotal666273_16384 : querySum sel valAt 666273 16384=pairTotal666273_16384 := pair_interval_join sel valAt 666273 8192 8192 pairTotal674465_8192 pairTotal666273_8192 okpairTotal674465_8192 okpairTotal666273_8192
def pairTotal649889_32768 := pairTotal666273_16384+pairTotal649889_16384
theorem okpairTotal649889_32768 : querySum sel valAt 649889 32768=pairTotal649889_32768 := pair_interval_join sel valAt 649889 16384 16384 pairTotal666273_16384 pairTotal649889_16384 okpairTotal666273_16384 okpairTotal649889_16384
def pairTotal617121_65536 := pairTotal649889_32768+pairTotal617121_32768
theorem okpairTotal617121_65536 : querySum sel valAt 617121 65536=pairTotal617121_65536 := pair_interval_join sel valAt 617121 32768 32768 pairTotal649889_32768 pairTotal617121_32768 okpairTotal649889_32768 okpairTotal617121_32768
def pairTotal682657_8192 := qv145+qv144
theorem okpairTotal682657_8192 : querySum sel valAt 682657 8192=pairTotal682657_8192 := pair_interval_join sel valAt 682657 4096 4096 qv145 qv144 qc145 qc144
def pairTotal690849_8192 := qv147+qv146
theorem okpairTotal690849_8192 : querySum sel valAt 690849 8192=pairTotal690849_8192 := pair_interval_join sel valAt 690849 4096 4096 qv147 qv146 qc147 qc146
def pairTotal682657_16384 := pairTotal690849_8192+pairTotal682657_8192
theorem okpairTotal682657_16384 : querySum sel valAt 682657 16384=pairTotal682657_16384 := pair_interval_join sel valAt 682657 8192 8192 pairTotal690849_8192 pairTotal682657_8192 okpairTotal690849_8192 okpairTotal682657_8192
def pairTotal699041_8192 := qv149+qv148
theorem okpairTotal699041_8192 : querySum sel valAt 699041 8192=pairTotal699041_8192 := pair_interval_join sel valAt 699041 4096 4096 qv149 qv148 qc149 qc148
def pairTotal707233_8192 := qv151+qv150
theorem okpairTotal707233_8192 : querySum sel valAt 707233 8192=pairTotal707233_8192 := pair_interval_join sel valAt 707233 4096 4096 qv151 qv150 qc151 qc150
def pairTotal699041_16384 := pairTotal707233_8192+pairTotal699041_8192
theorem okpairTotal699041_16384 : querySum sel valAt 699041 16384=pairTotal699041_16384 := pair_interval_join sel valAt 699041 8192 8192 pairTotal707233_8192 pairTotal699041_8192 okpairTotal707233_8192 okpairTotal699041_8192
def pairTotal682657_32768 := pairTotal699041_16384+pairTotal682657_16384
theorem okpairTotal682657_32768 : querySum sel valAt 682657 32768=pairTotal682657_32768 := pair_interval_join sel valAt 682657 16384 16384 pairTotal699041_16384 pairTotal682657_16384 okpairTotal699041_16384 okpairTotal682657_16384
def pairTotal715425_8192 := qv153+qv152
theorem okpairTotal715425_8192 : querySum sel valAt 715425 8192=pairTotal715425_8192 := pair_interval_join sel valAt 715425 4096 4096 qv153 qv152 qc153 qc152
def pairTotal723617_8192 := qv155+qv154
theorem okpairTotal723617_8192 : querySum sel valAt 723617 8192=pairTotal723617_8192 := pair_interval_join sel valAt 723617 4096 4096 qv155 qv154 qc155 qc154
def pairTotal715425_16384 := pairTotal723617_8192+pairTotal715425_8192
theorem okpairTotal715425_16384 : querySum sel valAt 715425 16384=pairTotal715425_16384 := pair_interval_join sel valAt 715425 8192 8192 pairTotal723617_8192 pairTotal715425_8192 okpairTotal723617_8192 okpairTotal715425_8192
def pairTotal731809_8192 := qv157+qv156
theorem okpairTotal731809_8192 : querySum sel valAt 731809 8192=pairTotal731809_8192 := pair_interval_join sel valAt 731809 4096 4096 qv157 qv156 qc157 qc156
def pairTotal740001_8192 := qv159+qv158
theorem okpairTotal740001_8192 : querySum sel valAt 740001 8192=pairTotal740001_8192 := pair_interval_join sel valAt 740001 4096 4096 qv159 qv158 qc159 qc158
def pairTotal731809_16384 := pairTotal740001_8192+pairTotal731809_8192
theorem okpairTotal731809_16384 : querySum sel valAt 731809 16384=pairTotal731809_16384 := pair_interval_join sel valAt 731809 8192 8192 pairTotal740001_8192 pairTotal731809_8192 okpairTotal740001_8192 okpairTotal731809_8192
def pairTotal715425_32768 := pairTotal731809_16384+pairTotal715425_16384
theorem okpairTotal715425_32768 : querySum sel valAt 715425 32768=pairTotal715425_32768 := pair_interval_join sel valAt 715425 16384 16384 pairTotal731809_16384 pairTotal715425_16384 okpairTotal731809_16384 okpairTotal715425_16384
def pairTotal682657_65536 := pairTotal715425_32768+pairTotal682657_32768
theorem okpairTotal682657_65536 : querySum sel valAt 682657 65536=pairTotal682657_65536 := pair_interval_join sel valAt 682657 32768 32768 pairTotal715425_32768 pairTotal682657_32768 okpairTotal715425_32768 okpairTotal682657_32768
def pairTotal617121_131072 := pairTotal682657_65536+pairTotal617121_65536
theorem okpairTotal617121_131072 : querySum sel valAt 617121 131072=pairTotal617121_131072 := pair_interval_join sel valAt 617121 65536 65536 pairTotal682657_65536 pairTotal617121_65536 okpairTotal682657_65536 okpairTotal617121_65536
def pairTotal748193_8192 := qv161+qv160
theorem okpairTotal748193_8192 : querySum sel valAt 748193 8192=pairTotal748193_8192 := pair_interval_join sel valAt 748193 4096 4096 qv161 qv160 qc161 qc160
def pairTotal756385_8192 := qv163+qv162
theorem okpairTotal756385_8192 : querySum sel valAt 756385 8192=pairTotal756385_8192 := pair_interval_join sel valAt 756385 4096 4096 qv163 qv162 qc163 qc162
def pairTotal748193_16384 := pairTotal756385_8192+pairTotal748193_8192
theorem okpairTotal748193_16384 : querySum sel valAt 748193 16384=pairTotal748193_16384 := pair_interval_join sel valAt 748193 8192 8192 pairTotal756385_8192 pairTotal748193_8192 okpairTotal756385_8192 okpairTotal748193_8192
def pairTotal764577_8192 := qv165+qv164
theorem okpairTotal764577_8192 : querySum sel valAt 764577 8192=pairTotal764577_8192 := pair_interval_join sel valAt 764577 4096 4096 qv165 qv164 qc165 qc164
def pairTotal772769_8192 := qv167+qv166
theorem okpairTotal772769_8192 : querySum sel valAt 772769 8192=pairTotal772769_8192 := pair_interval_join sel valAt 772769 4096 4096 qv167 qv166 qc167 qc166
def pairTotal764577_16384 := pairTotal772769_8192+pairTotal764577_8192
theorem okpairTotal764577_16384 : querySum sel valAt 764577 16384=pairTotal764577_16384 := pair_interval_join sel valAt 764577 8192 8192 pairTotal772769_8192 pairTotal764577_8192 okpairTotal772769_8192 okpairTotal764577_8192
def pairTotal748193_32768 := pairTotal764577_16384+pairTotal748193_16384
theorem okpairTotal748193_32768 : querySum sel valAt 748193 32768=pairTotal748193_32768 := pair_interval_join sel valAt 748193 16384 16384 pairTotal764577_16384 pairTotal748193_16384 okpairTotal764577_16384 okpairTotal748193_16384
def pairTotal780961_8192 := qv169+qv168
theorem okpairTotal780961_8192 : querySum sel valAt 780961 8192=pairTotal780961_8192 := pair_interval_join sel valAt 780961 4096 4096 qv169 qv168 qc169 qc168
def pairTotal789153_8192 := qv171+qv170
theorem okpairTotal789153_8192 : querySum sel valAt 789153 8192=pairTotal789153_8192 := pair_interval_join sel valAt 789153 4096 4096 qv171 qv170 qc171 qc170
def pairTotal780961_16384 := pairTotal789153_8192+pairTotal780961_8192
theorem okpairTotal780961_16384 : querySum sel valAt 780961 16384=pairTotal780961_16384 := pair_interval_join sel valAt 780961 8192 8192 pairTotal789153_8192 pairTotal780961_8192 okpairTotal789153_8192 okpairTotal780961_8192
def pairTotal797345_8192 := qv173+qv172
theorem okpairTotal797345_8192 : querySum sel valAt 797345 8192=pairTotal797345_8192 := pair_interval_join sel valAt 797345 4096 4096 qv173 qv172 qc173 qc172
def pairTotal805537_8192 := qv175+qv174
theorem okpairTotal805537_8192 : querySum sel valAt 805537 8192=pairTotal805537_8192 := pair_interval_join sel valAt 805537 4096 4096 qv175 qv174 qc175 qc174
def pairTotal797345_16384 := pairTotal805537_8192+pairTotal797345_8192
theorem okpairTotal797345_16384 : querySum sel valAt 797345 16384=pairTotal797345_16384 := pair_interval_join sel valAt 797345 8192 8192 pairTotal805537_8192 pairTotal797345_8192 okpairTotal805537_8192 okpairTotal797345_8192
def pairTotal780961_32768 := pairTotal797345_16384+pairTotal780961_16384
theorem okpairTotal780961_32768 : querySum sel valAt 780961 32768=pairTotal780961_32768 := pair_interval_join sel valAt 780961 16384 16384 pairTotal797345_16384 pairTotal780961_16384 okpairTotal797345_16384 okpairTotal780961_16384
def pairTotal748193_65536 := pairTotal780961_32768+pairTotal748193_32768
theorem okpairTotal748193_65536 : querySum sel valAt 748193 65536=pairTotal748193_65536 := pair_interval_join sel valAt 748193 32768 32768 pairTotal780961_32768 pairTotal748193_32768 okpairTotal780961_32768 okpairTotal748193_32768
def pairTotal813729_8192 := qv177+qv176
theorem okpairTotal813729_8192 : querySum sel valAt 813729 8192=pairTotal813729_8192 := pair_interval_join sel valAt 813729 4096 4096 qv177 qv176 qc177 qc176
def pairTotal821921_8192 := qv179+qv178
theorem okpairTotal821921_8192 : querySum sel valAt 821921 8192=pairTotal821921_8192 := pair_interval_join sel valAt 821921 4096 4096 qv179 qv178 qc179 qc178
def pairTotal813729_16384 := pairTotal821921_8192+pairTotal813729_8192
theorem okpairTotal813729_16384 : querySum sel valAt 813729 16384=pairTotal813729_16384 := pair_interval_join sel valAt 813729 8192 8192 pairTotal821921_8192 pairTotal813729_8192 okpairTotal821921_8192 okpairTotal813729_8192
def pairTotal830113_8192 := qv181+qv180
theorem okpairTotal830113_8192 : querySum sel valAt 830113 8192=pairTotal830113_8192 := pair_interval_join sel valAt 830113 4096 4096 qv181 qv180 qc181 qc180
def pairTotal838305_8192 := qv183+qv182
theorem okpairTotal838305_8192 : querySum sel valAt 838305 8192=pairTotal838305_8192 := pair_interval_join sel valAt 838305 4096 4096 qv183 qv182 qc183 qc182
def pairTotal830113_16384 := pairTotal838305_8192+pairTotal830113_8192
theorem okpairTotal830113_16384 : querySum sel valAt 830113 16384=pairTotal830113_16384 := pair_interval_join sel valAt 830113 8192 8192 pairTotal838305_8192 pairTotal830113_8192 okpairTotal838305_8192 okpairTotal830113_8192
def pairTotal813729_32768 := pairTotal830113_16384+pairTotal813729_16384
theorem okpairTotal813729_32768 : querySum sel valAt 813729 32768=pairTotal813729_32768 := pair_interval_join sel valAt 813729 16384 16384 pairTotal830113_16384 pairTotal813729_16384 okpairTotal830113_16384 okpairTotal813729_16384
def pairTotal846497_8192 := qv185+qv184
theorem okpairTotal846497_8192 : querySum sel valAt 846497 8192=pairTotal846497_8192 := pair_interval_join sel valAt 846497 4096 4096 qv185 qv184 qc185 qc184
def pairTotal854689_8192 := qv187+qv186
theorem okpairTotal854689_8192 : querySum sel valAt 854689 8192=pairTotal854689_8192 := pair_interval_join sel valAt 854689 4096 4096 qv187 qv186 qc187 qc186
def pairTotal846497_16384 := pairTotal854689_8192+pairTotal846497_8192
theorem okpairTotal846497_16384 : querySum sel valAt 846497 16384=pairTotal846497_16384 := pair_interval_join sel valAt 846497 8192 8192 pairTotal854689_8192 pairTotal846497_8192 okpairTotal854689_8192 okpairTotal846497_8192
def pairTotal862881_8192 := qv189+qv188
theorem okpairTotal862881_8192 : querySum sel valAt 862881 8192=pairTotal862881_8192 := pair_interval_join sel valAt 862881 4096 4096 qv189 qv188 qc189 qc188
def pairTotal871073_8192 := qv191+qv190
theorem okpairTotal871073_8192 : querySum sel valAt 871073 8192=pairTotal871073_8192 := pair_interval_join sel valAt 871073 4096 4096 qv191 qv190 qc191 qc190
def pairTotal862881_16384 := pairTotal871073_8192+pairTotal862881_8192
theorem okpairTotal862881_16384 : querySum sel valAt 862881 16384=pairTotal862881_16384 := pair_interval_join sel valAt 862881 8192 8192 pairTotal871073_8192 pairTotal862881_8192 okpairTotal871073_8192 okpairTotal862881_8192
def pairTotal846497_32768 := pairTotal862881_16384+pairTotal846497_16384
theorem okpairTotal846497_32768 : querySum sel valAt 846497 32768=pairTotal846497_32768 := pair_interval_join sel valAt 846497 16384 16384 pairTotal862881_16384 pairTotal846497_16384 okpairTotal862881_16384 okpairTotal846497_16384
def pairTotal813729_65536 := pairTotal846497_32768+pairTotal813729_32768
theorem okpairTotal813729_65536 : querySum sel valAt 813729 65536=pairTotal813729_65536 := pair_interval_join sel valAt 813729 32768 32768 pairTotal846497_32768 pairTotal813729_32768 okpairTotal846497_32768 okpairTotal813729_32768
def pairTotal748193_131072 := pairTotal813729_65536+pairTotal748193_65536
theorem okpairTotal748193_131072 : querySum sel valAt 748193 131072=pairTotal748193_131072 := pair_interval_join sel valAt 748193 65536 65536 pairTotal813729_65536 pairTotal748193_65536 okpairTotal813729_65536 okpairTotal748193_65536
def pairTotal617121_262144 := pairTotal748193_131072+pairTotal617121_131072
theorem okpairTotal617121_262144 : querySum sel valAt 617121 262144=pairTotal617121_262144 := pair_interval_join sel valAt 617121 131072 131072 pairTotal748193_131072 pairTotal617121_131072 okpairTotal748193_131072 okpairTotal617121_131072
def pairTotal879265_8192 := qv193+qv192
theorem okpairTotal879265_8192 : querySum sel valAt 879265 8192=pairTotal879265_8192 := pair_interval_join sel valAt 879265 4096 4096 qv193 qv192 qc193 qc192
def pairTotal887457_8192 := qv195+qv194
theorem okpairTotal887457_8192 : querySum sel valAt 887457 8192=pairTotal887457_8192 := pair_interval_join sel valAt 887457 4096 4096 qv195 qv194 qc195 qc194
def pairTotal879265_16384 := pairTotal887457_8192+pairTotal879265_8192
theorem okpairTotal879265_16384 : querySum sel valAt 879265 16384=pairTotal879265_16384 := pair_interval_join sel valAt 879265 8192 8192 pairTotal887457_8192 pairTotal879265_8192 okpairTotal887457_8192 okpairTotal879265_8192
def pairTotal895649_8192 := qv197+qv196
theorem okpairTotal895649_8192 : querySum sel valAt 895649 8192=pairTotal895649_8192 := pair_interval_join sel valAt 895649 4096 4096 qv197 qv196 qc197 qc196
def pairTotal903841_8192 := qv199+qv198
theorem okpairTotal903841_8192 : querySum sel valAt 903841 8192=pairTotal903841_8192 := pair_interval_join sel valAt 903841 4096 4096 qv199 qv198 qc199 qc198
def pairTotal895649_16384 := pairTotal903841_8192+pairTotal895649_8192
theorem okpairTotal895649_16384 : querySum sel valAt 895649 16384=pairTotal895649_16384 := pair_interval_join sel valAt 895649 8192 8192 pairTotal903841_8192 pairTotal895649_8192 okpairTotal903841_8192 okpairTotal895649_8192
def pairTotal879265_32768 := pairTotal895649_16384+pairTotal879265_16384
theorem okpairTotal879265_32768 : querySum sel valAt 879265 32768=pairTotal879265_32768 := pair_interval_join sel valAt 879265 16384 16384 pairTotal895649_16384 pairTotal879265_16384 okpairTotal895649_16384 okpairTotal879265_16384
def pairTotal912033_8192 := qv201+qv200
theorem okpairTotal912033_8192 : querySum sel valAt 912033 8192=pairTotal912033_8192 := pair_interval_join sel valAt 912033 4096 4096 qv201 qv200 qc201 qc200
def pairTotal920225_8192 := qv203+qv202
theorem okpairTotal920225_8192 : querySum sel valAt 920225 8192=pairTotal920225_8192 := pair_interval_join sel valAt 920225 4096 4096 qv203 qv202 qc203 qc202
def pairTotal912033_16384 := pairTotal920225_8192+pairTotal912033_8192
theorem okpairTotal912033_16384 : querySum sel valAt 912033 16384=pairTotal912033_16384 := pair_interval_join sel valAt 912033 8192 8192 pairTotal920225_8192 pairTotal912033_8192 okpairTotal920225_8192 okpairTotal912033_8192
def pairTotal928417_8192 := qv205+qv204
theorem okpairTotal928417_8192 : querySum sel valAt 928417 8192=pairTotal928417_8192 := pair_interval_join sel valAt 928417 4096 4096 qv205 qv204 qc205 qc204
def pairTotal936609_8192 := qv207+qv206
theorem okpairTotal936609_8192 : querySum sel valAt 936609 8192=pairTotal936609_8192 := pair_interval_join sel valAt 936609 4096 4096 qv207 qv206 qc207 qc206
def pairTotal928417_16384 := pairTotal936609_8192+pairTotal928417_8192
theorem okpairTotal928417_16384 : querySum sel valAt 928417 16384=pairTotal928417_16384 := pair_interval_join sel valAt 928417 8192 8192 pairTotal936609_8192 pairTotal928417_8192 okpairTotal936609_8192 okpairTotal928417_8192
def pairTotal912033_32768 := pairTotal928417_16384+pairTotal912033_16384
theorem okpairTotal912033_32768 : querySum sel valAt 912033 32768=pairTotal912033_32768 := pair_interval_join sel valAt 912033 16384 16384 pairTotal928417_16384 pairTotal912033_16384 okpairTotal928417_16384 okpairTotal912033_16384
def pairTotal879265_65536 := pairTotal912033_32768+pairTotal879265_32768
theorem okpairTotal879265_65536 : querySum sel valAt 879265 65536=pairTotal879265_65536 := pair_interval_join sel valAt 879265 32768 32768 pairTotal912033_32768 pairTotal879265_32768 okpairTotal912033_32768 okpairTotal879265_32768
def pairTotal944801_8192 := qv209+qv208
theorem okpairTotal944801_8192 : querySum sel valAt 944801 8192=pairTotal944801_8192 := pair_interval_join sel valAt 944801 4096 4096 qv209 qv208 qc209 qc208
def pairTotal952993_8192 := qv211+qv210
theorem okpairTotal952993_8192 : querySum sel valAt 952993 8192=pairTotal952993_8192 := pair_interval_join sel valAt 952993 4096 4096 qv211 qv210 qc211 qc210
def pairTotal944801_16384 := pairTotal952993_8192+pairTotal944801_8192
theorem okpairTotal944801_16384 : querySum sel valAt 944801 16384=pairTotal944801_16384 := pair_interval_join sel valAt 944801 8192 8192 pairTotal952993_8192 pairTotal944801_8192 okpairTotal952993_8192 okpairTotal944801_8192
def pairTotal961185_8192 := qv213+qv212
theorem okpairTotal961185_8192 : querySum sel valAt 961185 8192=pairTotal961185_8192 := pair_interval_join sel valAt 961185 4096 4096 qv213 qv212 qc213 qc212
def pairTotal969377_8192 := qv215+qv214
theorem okpairTotal969377_8192 : querySum sel valAt 969377 8192=pairTotal969377_8192 := pair_interval_join sel valAt 969377 4096 4096 qv215 qv214 qc215 qc214
def pairTotal961185_16384 := pairTotal969377_8192+pairTotal961185_8192
theorem okpairTotal961185_16384 : querySum sel valAt 961185 16384=pairTotal961185_16384 := pair_interval_join sel valAt 961185 8192 8192 pairTotal969377_8192 pairTotal961185_8192 okpairTotal969377_8192 okpairTotal961185_8192
def pairTotal944801_32768 := pairTotal961185_16384+pairTotal944801_16384
theorem okpairTotal944801_32768 : querySum sel valAt 944801 32768=pairTotal944801_32768 := pair_interval_join sel valAt 944801 16384 16384 pairTotal961185_16384 pairTotal944801_16384 okpairTotal961185_16384 okpairTotal944801_16384
def pairTotal977569_8192 := qv217+qv216
theorem okpairTotal977569_8192 : querySum sel valAt 977569 8192=pairTotal977569_8192 := pair_interval_join sel valAt 977569 4096 4096 qv217 qv216 qc217 qc216
def pairTotal985761_8192 := qv219+qv218
theorem okpairTotal985761_8192 : querySum sel valAt 985761 8192=pairTotal985761_8192 := pair_interval_join sel valAt 985761 4096 4096 qv219 qv218 qc219 qc218
def pairTotal977569_16384 := pairTotal985761_8192+pairTotal977569_8192
theorem okpairTotal977569_16384 : querySum sel valAt 977569 16384=pairTotal977569_16384 := pair_interval_join sel valAt 977569 8192 8192 pairTotal985761_8192 pairTotal977569_8192 okpairTotal985761_8192 okpairTotal977569_8192
def pairTotal993953_8192 := qv221+qv220
theorem okpairTotal993953_8192 : querySum sel valAt 993953 8192=pairTotal993953_8192 := pair_interval_join sel valAt 993953 4096 4096 qv221 qv220 qc221 qc220
def pairTotal1002145_8192 := qv223+qv222
theorem okpairTotal1002145_8192 : querySum sel valAt 1002145 8192=pairTotal1002145_8192 := pair_interval_join sel valAt 1002145 4096 4096 qv223 qv222 qc223 qc222
def pairTotal993953_16384 := pairTotal1002145_8192+pairTotal993953_8192
theorem okpairTotal993953_16384 : querySum sel valAt 993953 16384=pairTotal993953_16384 := pair_interval_join sel valAt 993953 8192 8192 pairTotal1002145_8192 pairTotal993953_8192 okpairTotal1002145_8192 okpairTotal993953_8192
def pairTotal977569_32768 := pairTotal993953_16384+pairTotal977569_16384
theorem okpairTotal977569_32768 : querySum sel valAt 977569 32768=pairTotal977569_32768 := pair_interval_join sel valAt 977569 16384 16384 pairTotal993953_16384 pairTotal977569_16384 okpairTotal993953_16384 okpairTotal977569_16384
def pairTotal944801_65536 := pairTotal977569_32768+pairTotal944801_32768
theorem okpairTotal944801_65536 : querySum sel valAt 944801 65536=pairTotal944801_65536 := pair_interval_join sel valAt 944801 32768 32768 pairTotal977569_32768 pairTotal944801_32768 okpairTotal977569_32768 okpairTotal944801_32768
def pairTotal879265_131072 := pairTotal944801_65536+pairTotal879265_65536
theorem okpairTotal879265_131072 : querySum sel valAt 879265 131072=pairTotal879265_131072 := pair_interval_join sel valAt 879265 65536 65536 pairTotal944801_65536 pairTotal879265_65536 okpairTotal944801_65536 okpairTotal879265_65536
def pairTotal1010337_8192 := qv225+qv224
theorem okpairTotal1010337_8192 : querySum sel valAt 1010337 8192=pairTotal1010337_8192 := pair_interval_join sel valAt 1010337 4096 4096 qv225 qv224 qc225 qc224
def pairTotal1018529_8192 := qv227+qv226
theorem okpairTotal1018529_8192 : querySum sel valAt 1018529 8192=pairTotal1018529_8192 := pair_interval_join sel valAt 1018529 4096 4096 qv227 qv226 qc227 qc226
def pairTotal1010337_16384 := pairTotal1018529_8192+pairTotal1010337_8192
theorem okpairTotal1010337_16384 : querySum sel valAt 1010337 16384=pairTotal1010337_16384 := pair_interval_join sel valAt 1010337 8192 8192 pairTotal1018529_8192 pairTotal1010337_8192 okpairTotal1018529_8192 okpairTotal1010337_8192
def pairTotal1026721_8192 := qv229+qv228
theorem okpairTotal1026721_8192 : querySum sel valAt 1026721 8192=pairTotal1026721_8192 := pair_interval_join sel valAt 1026721 4096 4096 qv229 qv228 qc229 qc228
def pairTotal1034913_8192 := qv231+qv230
theorem okpairTotal1034913_8192 : querySum sel valAt 1034913 8192=pairTotal1034913_8192 := pair_interval_join sel valAt 1034913 4096 4096 qv231 qv230 qc231 qc230
def pairTotal1026721_16384 := pairTotal1034913_8192+pairTotal1026721_8192
theorem okpairTotal1026721_16384 : querySum sel valAt 1026721 16384=pairTotal1026721_16384 := pair_interval_join sel valAt 1026721 8192 8192 pairTotal1034913_8192 pairTotal1026721_8192 okpairTotal1034913_8192 okpairTotal1026721_8192
def pairTotal1010337_32768 := pairTotal1026721_16384+pairTotal1010337_16384
theorem okpairTotal1010337_32768 : querySum sel valAt 1010337 32768=pairTotal1010337_32768 := pair_interval_join sel valAt 1010337 16384 16384 pairTotal1026721_16384 pairTotal1010337_16384 okpairTotal1026721_16384 okpairTotal1010337_16384
def pairTotal1043105_8192 := qv233+qv232
theorem okpairTotal1043105_8192 : querySum sel valAt 1043105 8192=pairTotal1043105_8192 := pair_interval_join sel valAt 1043105 4096 4096 qv233 qv232 qc233 qc232
def pairTotal1051297_8192 := qv235+qv234
theorem okpairTotal1051297_8192 : querySum sel valAt 1051297 8192=pairTotal1051297_8192 := pair_interval_join sel valAt 1051297 4096 4096 qv235 qv234 qc235 qc234
def pairTotal1043105_16384 := pairTotal1051297_8192+pairTotal1043105_8192
theorem okpairTotal1043105_16384 : querySum sel valAt 1043105 16384=pairTotal1043105_16384 := pair_interval_join sel valAt 1043105 8192 8192 pairTotal1051297_8192 pairTotal1043105_8192 okpairTotal1051297_8192 okpairTotal1043105_8192
def pairTotal1059489_8192 := qv237+qv236
theorem okpairTotal1059489_8192 : querySum sel valAt 1059489 8192=pairTotal1059489_8192 := pair_interval_join sel valAt 1059489 4096 4096 qv237 qv236 qc237 qc236
def pairTotal1067681_8192 := qv239+qv238
theorem okpairTotal1067681_8192 : querySum sel valAt 1067681 8192=pairTotal1067681_8192 := pair_interval_join sel valAt 1067681 4096 4096 qv239 qv238 qc239 qc238
def pairTotal1059489_16384 := pairTotal1067681_8192+pairTotal1059489_8192
theorem okpairTotal1059489_16384 : querySum sel valAt 1059489 16384=pairTotal1059489_16384 := pair_interval_join sel valAt 1059489 8192 8192 pairTotal1067681_8192 pairTotal1059489_8192 okpairTotal1067681_8192 okpairTotal1059489_8192
def pairTotal1043105_32768 := pairTotal1059489_16384+pairTotal1043105_16384
theorem okpairTotal1043105_32768 : querySum sel valAt 1043105 32768=pairTotal1043105_32768 := pair_interval_join sel valAt 1043105 16384 16384 pairTotal1059489_16384 pairTotal1043105_16384 okpairTotal1059489_16384 okpairTotal1043105_16384
def pairTotal1010337_65536 := pairTotal1043105_32768+pairTotal1010337_32768
theorem okpairTotal1010337_65536 : querySum sel valAt 1010337 65536=pairTotal1010337_65536 := pair_interval_join sel valAt 1010337 32768 32768 pairTotal1043105_32768 pairTotal1010337_32768 okpairTotal1043105_32768 okpairTotal1010337_32768
def pairTotal1075873_8192 := qv241+qv240
theorem okpairTotal1075873_8192 : querySum sel valAt 1075873 8192=pairTotal1075873_8192 := pair_interval_join sel valAt 1075873 4096 4096 qv241 qv240 qc241 qc240
def pairTotal1084065_8192 := qv243+qv242
theorem okpairTotal1084065_8192 : querySum sel valAt 1084065 8192=pairTotal1084065_8192 := pair_interval_join sel valAt 1084065 4096 4096 qv243 qv242 qc243 qc242
def pairTotal1075873_16384 := pairTotal1084065_8192+pairTotal1075873_8192
theorem okpairTotal1075873_16384 : querySum sel valAt 1075873 16384=pairTotal1075873_16384 := pair_interval_join sel valAt 1075873 8192 8192 pairTotal1084065_8192 pairTotal1075873_8192 okpairTotal1084065_8192 okpairTotal1075873_8192
def pairTotal1092257_8192 := qv245+qv244
theorem okpairTotal1092257_8192 : querySum sel valAt 1092257 8192=pairTotal1092257_8192 := pair_interval_join sel valAt 1092257 4096 4096 qv245 qv244 qc245 qc244
def pairTotal1100449_8192 := qv247+qv246
theorem okpairTotal1100449_8192 : querySum sel valAt 1100449 8192=pairTotal1100449_8192 := pair_interval_join sel valAt 1100449 4096 4096 qv247 qv246 qc247 qc246
def pairTotal1092257_16384 := pairTotal1100449_8192+pairTotal1092257_8192
theorem okpairTotal1092257_16384 : querySum sel valAt 1092257 16384=pairTotal1092257_16384 := pair_interval_join sel valAt 1092257 8192 8192 pairTotal1100449_8192 pairTotal1092257_8192 okpairTotal1100449_8192 okpairTotal1092257_8192
def pairTotal1075873_32768 := pairTotal1092257_16384+pairTotal1075873_16384
theorem okpairTotal1075873_32768 : querySum sel valAt 1075873 32768=pairTotal1075873_32768 := pair_interval_join sel valAt 1075873 16384 16384 pairTotal1092257_16384 pairTotal1075873_16384 okpairTotal1092257_16384 okpairTotal1075873_16384
def pairTotal1108641_8192 := qv249+qv248
theorem okpairTotal1108641_8192 : querySum sel valAt 1108641 8192=pairTotal1108641_8192 := pair_interval_join sel valAt 1108641 4096 4096 qv249 qv248 qc249 qc248
def pairTotal1116833_8192 := qv251+qv250
theorem okpairTotal1116833_8192 : querySum sel valAt 1116833 8192=pairTotal1116833_8192 := pair_interval_join sel valAt 1116833 4096 4096 qv251 qv250 qc251 qc250
def pairTotal1108641_16384 := pairTotal1116833_8192+pairTotal1108641_8192
theorem okpairTotal1108641_16384 : querySum sel valAt 1108641 16384=pairTotal1108641_16384 := pair_interval_join sel valAt 1108641 8192 8192 pairTotal1116833_8192 pairTotal1108641_8192 okpairTotal1116833_8192 okpairTotal1108641_8192
def pairTotal1125025_8192 := qv253+qv252
theorem okpairTotal1125025_8192 : querySum sel valAt 1125025 8192=pairTotal1125025_8192 := pair_interval_join sel valAt 1125025 4096 4096 qv253 qv252 qc253 qc252
def pairTotal1133217_8192 := qv255+qv254
theorem okpairTotal1133217_8192 : querySum sel valAt 1133217 8192=pairTotal1133217_8192 := pair_interval_join sel valAt 1133217 4096 4096 qv255 qv254 qc255 qc254
def pairTotal1125025_16384 := pairTotal1133217_8192+pairTotal1125025_8192
theorem okpairTotal1125025_16384 : querySum sel valAt 1125025 16384=pairTotal1125025_16384 := pair_interval_join sel valAt 1125025 8192 8192 pairTotal1133217_8192 pairTotal1125025_8192 okpairTotal1133217_8192 okpairTotal1125025_8192
def pairTotal1108641_32768 := pairTotal1125025_16384+pairTotal1108641_16384
theorem okpairTotal1108641_32768 : querySum sel valAt 1108641 32768=pairTotal1108641_32768 := pair_interval_join sel valAt 1108641 16384 16384 pairTotal1125025_16384 pairTotal1108641_16384 okpairTotal1125025_16384 okpairTotal1108641_16384
def pairTotal1075873_65536 := pairTotal1108641_32768+pairTotal1075873_32768
theorem okpairTotal1075873_65536 : querySum sel valAt 1075873 65536=pairTotal1075873_65536 := pair_interval_join sel valAt 1075873 32768 32768 pairTotal1108641_32768 pairTotal1075873_32768 okpairTotal1108641_32768 okpairTotal1075873_32768
def pairTotal1010337_131072 := pairTotal1075873_65536+pairTotal1010337_65536
theorem okpairTotal1010337_131072 : querySum sel valAt 1010337 131072=pairTotal1010337_131072 := pair_interval_join sel valAt 1010337 65536 65536 pairTotal1075873_65536 pairTotal1010337_65536 okpairTotal1075873_65536 okpairTotal1010337_65536
def pairTotal879265_262144 := pairTotal1010337_131072+pairTotal879265_131072
theorem okpairTotal879265_262144 : querySum sel valAt 879265 262144=pairTotal879265_262144 := pair_interval_join sel valAt 879265 131072 131072 pairTotal1010337_131072 pairTotal879265_131072 okpairTotal1010337_131072 okpairTotal879265_131072
def pairTotal617121_524288 := pairTotal879265_262144+pairTotal617121_262144
theorem okpairTotal617121_524288 : querySum sel valAt 617121 524288=pairTotal617121_524288 := pair_interval_join sel valAt 617121 262144 262144 pairTotal879265_262144 pairTotal617121_262144 okpairTotal879265_262144 okpairTotal617121_262144
end FiroozCount.WordCert14
