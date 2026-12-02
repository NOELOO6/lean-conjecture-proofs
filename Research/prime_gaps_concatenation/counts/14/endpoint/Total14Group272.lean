import PairGroups
import Word14Q272
import Word14Q273
import Word14Q274
import Word14Q275
import Word14Q276
import Word14Q277
import Word14Q278
import Word14Q279
import Word14Q280
import Word14Q281
import Word14Q282
import Word14Q283
import Word14Q284
import Word14Q285
import Word14Q286
import Word14Q287
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal9005729_8192 := qv2177+qv2176
theorem okpairTotal9005729_8192 : querySum sel valAt 9005729 8192=pairTotal9005729_8192 := pair_interval_join sel valAt 9005729 4096 4096 qv2177 qv2176 qc2177 qc2176
def pairTotal9013921_8192 := qv2179+qv2178
theorem okpairTotal9013921_8192 : querySum sel valAt 9013921 8192=pairTotal9013921_8192 := pair_interval_join sel valAt 9013921 4096 4096 qv2179 qv2178 qc2179 qc2178
def pairTotal9005729_16384 := pairTotal9013921_8192+pairTotal9005729_8192
theorem okpairTotal9005729_16384 : querySum sel valAt 9005729 16384=pairTotal9005729_16384 := pair_interval_join sel valAt 9005729 8192 8192 pairTotal9013921_8192 pairTotal9005729_8192 okpairTotal9013921_8192 okpairTotal9005729_8192
def pairTotal9022113_8192 := qv2181+qv2180
theorem okpairTotal9022113_8192 : querySum sel valAt 9022113 8192=pairTotal9022113_8192 := pair_interval_join sel valAt 9022113 4096 4096 qv2181 qv2180 qc2181 qc2180
def pairTotal9030305_8192 := qv2183+qv2182
theorem okpairTotal9030305_8192 : querySum sel valAt 9030305 8192=pairTotal9030305_8192 := pair_interval_join sel valAt 9030305 4096 4096 qv2183 qv2182 qc2183 qc2182
def pairTotal9022113_16384 := pairTotal9030305_8192+pairTotal9022113_8192
theorem okpairTotal9022113_16384 : querySum sel valAt 9022113 16384=pairTotal9022113_16384 := pair_interval_join sel valAt 9022113 8192 8192 pairTotal9030305_8192 pairTotal9022113_8192 okpairTotal9030305_8192 okpairTotal9022113_8192
def pairTotal9005729_32768 := pairTotal9022113_16384+pairTotal9005729_16384
theorem okpairTotal9005729_32768 : querySum sel valAt 9005729 32768=pairTotal9005729_32768 := pair_interval_join sel valAt 9005729 16384 16384 pairTotal9022113_16384 pairTotal9005729_16384 okpairTotal9022113_16384 okpairTotal9005729_16384
def pairTotal9038497_8192 := qv2185+qv2184
theorem okpairTotal9038497_8192 : querySum sel valAt 9038497 8192=pairTotal9038497_8192 := pair_interval_join sel valAt 9038497 4096 4096 qv2185 qv2184 qc2185 qc2184
def pairTotal9046689_8192 := qv2187+qv2186
theorem okpairTotal9046689_8192 : querySum sel valAt 9046689 8192=pairTotal9046689_8192 := pair_interval_join sel valAt 9046689 4096 4096 qv2187 qv2186 qc2187 qc2186
def pairTotal9038497_16384 := pairTotal9046689_8192+pairTotal9038497_8192
theorem okpairTotal9038497_16384 : querySum sel valAt 9038497 16384=pairTotal9038497_16384 := pair_interval_join sel valAt 9038497 8192 8192 pairTotal9046689_8192 pairTotal9038497_8192 okpairTotal9046689_8192 okpairTotal9038497_8192
def pairTotal9054881_8192 := qv2189+qv2188
theorem okpairTotal9054881_8192 : querySum sel valAt 9054881 8192=pairTotal9054881_8192 := pair_interval_join sel valAt 9054881 4096 4096 qv2189 qv2188 qc2189 qc2188
def pairTotal9063073_8192 := qv2191+qv2190
theorem okpairTotal9063073_8192 : querySum sel valAt 9063073 8192=pairTotal9063073_8192 := pair_interval_join sel valAt 9063073 4096 4096 qv2191 qv2190 qc2191 qc2190
def pairTotal9054881_16384 := pairTotal9063073_8192+pairTotal9054881_8192
theorem okpairTotal9054881_16384 : querySum sel valAt 9054881 16384=pairTotal9054881_16384 := pair_interval_join sel valAt 9054881 8192 8192 pairTotal9063073_8192 pairTotal9054881_8192 okpairTotal9063073_8192 okpairTotal9054881_8192
def pairTotal9038497_32768 := pairTotal9054881_16384+pairTotal9038497_16384
theorem okpairTotal9038497_32768 : querySum sel valAt 9038497 32768=pairTotal9038497_32768 := pair_interval_join sel valAt 9038497 16384 16384 pairTotal9054881_16384 pairTotal9038497_16384 okpairTotal9054881_16384 okpairTotal9038497_16384
def pairTotal9005729_65536 := pairTotal9038497_32768+pairTotal9005729_32768
theorem okpairTotal9005729_65536 : querySum sel valAt 9005729 65536=pairTotal9005729_65536 := pair_interval_join sel valAt 9005729 32768 32768 pairTotal9038497_32768 pairTotal9005729_32768 okpairTotal9038497_32768 okpairTotal9005729_32768
def pairTotal9071265_8192 := qv2193+qv2192
theorem okpairTotal9071265_8192 : querySum sel valAt 9071265 8192=pairTotal9071265_8192 := pair_interval_join sel valAt 9071265 4096 4096 qv2193 qv2192 qc2193 qc2192
def pairTotal9079457_8192 := qv2195+qv2194
theorem okpairTotal9079457_8192 : querySum sel valAt 9079457 8192=pairTotal9079457_8192 := pair_interval_join sel valAt 9079457 4096 4096 qv2195 qv2194 qc2195 qc2194
def pairTotal9071265_16384 := pairTotal9079457_8192+pairTotal9071265_8192
theorem okpairTotal9071265_16384 : querySum sel valAt 9071265 16384=pairTotal9071265_16384 := pair_interval_join sel valAt 9071265 8192 8192 pairTotal9079457_8192 pairTotal9071265_8192 okpairTotal9079457_8192 okpairTotal9071265_8192
def pairTotal9087649_8192 := qv2197+qv2196
theorem okpairTotal9087649_8192 : querySum sel valAt 9087649 8192=pairTotal9087649_8192 := pair_interval_join sel valAt 9087649 4096 4096 qv2197 qv2196 qc2197 qc2196
def pairTotal9095841_8192 := qv2199+qv2198
theorem okpairTotal9095841_8192 : querySum sel valAt 9095841 8192=pairTotal9095841_8192 := pair_interval_join sel valAt 9095841 4096 4096 qv2199 qv2198 qc2199 qc2198
def pairTotal9087649_16384 := pairTotal9095841_8192+pairTotal9087649_8192
theorem okpairTotal9087649_16384 : querySum sel valAt 9087649 16384=pairTotal9087649_16384 := pair_interval_join sel valAt 9087649 8192 8192 pairTotal9095841_8192 pairTotal9087649_8192 okpairTotal9095841_8192 okpairTotal9087649_8192
def pairTotal9071265_32768 := pairTotal9087649_16384+pairTotal9071265_16384
theorem okpairTotal9071265_32768 : querySum sel valAt 9071265 32768=pairTotal9071265_32768 := pair_interval_join sel valAt 9071265 16384 16384 pairTotal9087649_16384 pairTotal9071265_16384 okpairTotal9087649_16384 okpairTotal9071265_16384
def pairTotal9104033_8192 := qv2201+qv2200
theorem okpairTotal9104033_8192 : querySum sel valAt 9104033 8192=pairTotal9104033_8192 := pair_interval_join sel valAt 9104033 4096 4096 qv2201 qv2200 qc2201 qc2200
def pairTotal9112225_8192 := qv2203+qv2202
theorem okpairTotal9112225_8192 : querySum sel valAt 9112225 8192=pairTotal9112225_8192 := pair_interval_join sel valAt 9112225 4096 4096 qv2203 qv2202 qc2203 qc2202
def pairTotal9104033_16384 := pairTotal9112225_8192+pairTotal9104033_8192
theorem okpairTotal9104033_16384 : querySum sel valAt 9104033 16384=pairTotal9104033_16384 := pair_interval_join sel valAt 9104033 8192 8192 pairTotal9112225_8192 pairTotal9104033_8192 okpairTotal9112225_8192 okpairTotal9104033_8192
def pairTotal9120417_8192 := qv2205+qv2204
theorem okpairTotal9120417_8192 : querySum sel valAt 9120417 8192=pairTotal9120417_8192 := pair_interval_join sel valAt 9120417 4096 4096 qv2205 qv2204 qc2205 qc2204
def pairTotal9128609_8192 := qv2207+qv2206
theorem okpairTotal9128609_8192 : querySum sel valAt 9128609 8192=pairTotal9128609_8192 := pair_interval_join sel valAt 9128609 4096 4096 qv2207 qv2206 qc2207 qc2206
def pairTotal9120417_16384 := pairTotal9128609_8192+pairTotal9120417_8192
theorem okpairTotal9120417_16384 : querySum sel valAt 9120417 16384=pairTotal9120417_16384 := pair_interval_join sel valAt 9120417 8192 8192 pairTotal9128609_8192 pairTotal9120417_8192 okpairTotal9128609_8192 okpairTotal9120417_8192
def pairTotal9104033_32768 := pairTotal9120417_16384+pairTotal9104033_16384
theorem okpairTotal9104033_32768 : querySum sel valAt 9104033 32768=pairTotal9104033_32768 := pair_interval_join sel valAt 9104033 16384 16384 pairTotal9120417_16384 pairTotal9104033_16384 okpairTotal9120417_16384 okpairTotal9104033_16384
def pairTotal9071265_65536 := pairTotal9104033_32768+pairTotal9071265_32768
theorem okpairTotal9071265_65536 : querySum sel valAt 9071265 65536=pairTotal9071265_65536 := pair_interval_join sel valAt 9071265 32768 32768 pairTotal9104033_32768 pairTotal9071265_32768 okpairTotal9104033_32768 okpairTotal9071265_32768
def pairTotal9005729_131072 := pairTotal9071265_65536+pairTotal9005729_65536
theorem okpairTotal9005729_131072 : querySum sel valAt 9005729 131072=pairTotal9005729_131072 := pair_interval_join sel valAt 9005729 65536 65536 pairTotal9071265_65536 pairTotal9005729_65536 okpairTotal9071265_65536 okpairTotal9005729_65536
def pairTotal9136801_8192 := qv2209+qv2208
theorem okpairTotal9136801_8192 : querySum sel valAt 9136801 8192=pairTotal9136801_8192 := pair_interval_join sel valAt 9136801 4096 4096 qv2209 qv2208 qc2209 qc2208
def pairTotal9144993_8192 := qv2211+qv2210
theorem okpairTotal9144993_8192 : querySum sel valAt 9144993 8192=pairTotal9144993_8192 := pair_interval_join sel valAt 9144993 4096 4096 qv2211 qv2210 qc2211 qc2210
def pairTotal9136801_16384 := pairTotal9144993_8192+pairTotal9136801_8192
theorem okpairTotal9136801_16384 : querySum sel valAt 9136801 16384=pairTotal9136801_16384 := pair_interval_join sel valAt 9136801 8192 8192 pairTotal9144993_8192 pairTotal9136801_8192 okpairTotal9144993_8192 okpairTotal9136801_8192
def pairTotal9153185_8192 := qv2213+qv2212
theorem okpairTotal9153185_8192 : querySum sel valAt 9153185 8192=pairTotal9153185_8192 := pair_interval_join sel valAt 9153185 4096 4096 qv2213 qv2212 qc2213 qc2212
def pairTotal9161377_8192 := qv2215+qv2214
theorem okpairTotal9161377_8192 : querySum sel valAt 9161377 8192=pairTotal9161377_8192 := pair_interval_join sel valAt 9161377 4096 4096 qv2215 qv2214 qc2215 qc2214
def pairTotal9153185_16384 := pairTotal9161377_8192+pairTotal9153185_8192
theorem okpairTotal9153185_16384 : querySum sel valAt 9153185 16384=pairTotal9153185_16384 := pair_interval_join sel valAt 9153185 8192 8192 pairTotal9161377_8192 pairTotal9153185_8192 okpairTotal9161377_8192 okpairTotal9153185_8192
def pairTotal9136801_32768 := pairTotal9153185_16384+pairTotal9136801_16384
theorem okpairTotal9136801_32768 : querySum sel valAt 9136801 32768=pairTotal9136801_32768 := pair_interval_join sel valAt 9136801 16384 16384 pairTotal9153185_16384 pairTotal9136801_16384 okpairTotal9153185_16384 okpairTotal9136801_16384
def pairTotal9169569_8192 := qv2217+qv2216
theorem okpairTotal9169569_8192 : querySum sel valAt 9169569 8192=pairTotal9169569_8192 := pair_interval_join sel valAt 9169569 4096 4096 qv2217 qv2216 qc2217 qc2216
def pairTotal9177761_8192 := qv2219+qv2218
theorem okpairTotal9177761_8192 : querySum sel valAt 9177761 8192=pairTotal9177761_8192 := pair_interval_join sel valAt 9177761 4096 4096 qv2219 qv2218 qc2219 qc2218
def pairTotal9169569_16384 := pairTotal9177761_8192+pairTotal9169569_8192
theorem okpairTotal9169569_16384 : querySum sel valAt 9169569 16384=pairTotal9169569_16384 := pair_interval_join sel valAt 9169569 8192 8192 pairTotal9177761_8192 pairTotal9169569_8192 okpairTotal9177761_8192 okpairTotal9169569_8192
def pairTotal9185953_8192 := qv2221+qv2220
theorem okpairTotal9185953_8192 : querySum sel valAt 9185953 8192=pairTotal9185953_8192 := pair_interval_join sel valAt 9185953 4096 4096 qv2221 qv2220 qc2221 qc2220
def pairTotal9194145_8192 := qv2223+qv2222
theorem okpairTotal9194145_8192 : querySum sel valAt 9194145 8192=pairTotal9194145_8192 := pair_interval_join sel valAt 9194145 4096 4096 qv2223 qv2222 qc2223 qc2222
def pairTotal9185953_16384 := pairTotal9194145_8192+pairTotal9185953_8192
theorem okpairTotal9185953_16384 : querySum sel valAt 9185953 16384=pairTotal9185953_16384 := pair_interval_join sel valAt 9185953 8192 8192 pairTotal9194145_8192 pairTotal9185953_8192 okpairTotal9194145_8192 okpairTotal9185953_8192
def pairTotal9169569_32768 := pairTotal9185953_16384+pairTotal9169569_16384
theorem okpairTotal9169569_32768 : querySum sel valAt 9169569 32768=pairTotal9169569_32768 := pair_interval_join sel valAt 9169569 16384 16384 pairTotal9185953_16384 pairTotal9169569_16384 okpairTotal9185953_16384 okpairTotal9169569_16384
def pairTotal9136801_65536 := pairTotal9169569_32768+pairTotal9136801_32768
theorem okpairTotal9136801_65536 : querySum sel valAt 9136801 65536=pairTotal9136801_65536 := pair_interval_join sel valAt 9136801 32768 32768 pairTotal9169569_32768 pairTotal9136801_32768 okpairTotal9169569_32768 okpairTotal9136801_32768
def pairTotal9202337_8192 := qv2225+qv2224
theorem okpairTotal9202337_8192 : querySum sel valAt 9202337 8192=pairTotal9202337_8192 := pair_interval_join sel valAt 9202337 4096 4096 qv2225 qv2224 qc2225 qc2224
def pairTotal9210529_8192 := qv2227+qv2226
theorem okpairTotal9210529_8192 : querySum sel valAt 9210529 8192=pairTotal9210529_8192 := pair_interval_join sel valAt 9210529 4096 4096 qv2227 qv2226 qc2227 qc2226
def pairTotal9202337_16384 := pairTotal9210529_8192+pairTotal9202337_8192
theorem okpairTotal9202337_16384 : querySum sel valAt 9202337 16384=pairTotal9202337_16384 := pair_interval_join sel valAt 9202337 8192 8192 pairTotal9210529_8192 pairTotal9202337_8192 okpairTotal9210529_8192 okpairTotal9202337_8192
def pairTotal9218721_8192 := qv2229+qv2228
theorem okpairTotal9218721_8192 : querySum sel valAt 9218721 8192=pairTotal9218721_8192 := pair_interval_join sel valAt 9218721 4096 4096 qv2229 qv2228 qc2229 qc2228
def pairTotal9226913_8192 := qv2231+qv2230
theorem okpairTotal9226913_8192 : querySum sel valAt 9226913 8192=pairTotal9226913_8192 := pair_interval_join sel valAt 9226913 4096 4096 qv2231 qv2230 qc2231 qc2230
def pairTotal9218721_16384 := pairTotal9226913_8192+pairTotal9218721_8192
theorem okpairTotal9218721_16384 : querySum sel valAt 9218721 16384=pairTotal9218721_16384 := pair_interval_join sel valAt 9218721 8192 8192 pairTotal9226913_8192 pairTotal9218721_8192 okpairTotal9226913_8192 okpairTotal9218721_8192
def pairTotal9202337_32768 := pairTotal9218721_16384+pairTotal9202337_16384
theorem okpairTotal9202337_32768 : querySum sel valAt 9202337 32768=pairTotal9202337_32768 := pair_interval_join sel valAt 9202337 16384 16384 pairTotal9218721_16384 pairTotal9202337_16384 okpairTotal9218721_16384 okpairTotal9202337_16384
def pairTotal9235105_8192 := qv2233+qv2232
theorem okpairTotal9235105_8192 : querySum sel valAt 9235105 8192=pairTotal9235105_8192 := pair_interval_join sel valAt 9235105 4096 4096 qv2233 qv2232 qc2233 qc2232
def pairTotal9243297_8192 := qv2235+qv2234
theorem okpairTotal9243297_8192 : querySum sel valAt 9243297 8192=pairTotal9243297_8192 := pair_interval_join sel valAt 9243297 4096 4096 qv2235 qv2234 qc2235 qc2234
def pairTotal9235105_16384 := pairTotal9243297_8192+pairTotal9235105_8192
theorem okpairTotal9235105_16384 : querySum sel valAt 9235105 16384=pairTotal9235105_16384 := pair_interval_join sel valAt 9235105 8192 8192 pairTotal9243297_8192 pairTotal9235105_8192 okpairTotal9243297_8192 okpairTotal9235105_8192
def pairTotal9251489_8192 := qv2237+qv2236
theorem okpairTotal9251489_8192 : querySum sel valAt 9251489 8192=pairTotal9251489_8192 := pair_interval_join sel valAt 9251489 4096 4096 qv2237 qv2236 qc2237 qc2236
def pairTotal9259681_8192 := qv2239+qv2238
theorem okpairTotal9259681_8192 : querySum sel valAt 9259681 8192=pairTotal9259681_8192 := pair_interval_join sel valAt 9259681 4096 4096 qv2239 qv2238 qc2239 qc2238
def pairTotal9251489_16384 := pairTotal9259681_8192+pairTotal9251489_8192
theorem okpairTotal9251489_16384 : querySum sel valAt 9251489 16384=pairTotal9251489_16384 := pair_interval_join sel valAt 9251489 8192 8192 pairTotal9259681_8192 pairTotal9251489_8192 okpairTotal9259681_8192 okpairTotal9251489_8192
def pairTotal9235105_32768 := pairTotal9251489_16384+pairTotal9235105_16384
theorem okpairTotal9235105_32768 : querySum sel valAt 9235105 32768=pairTotal9235105_32768 := pair_interval_join sel valAt 9235105 16384 16384 pairTotal9251489_16384 pairTotal9235105_16384 okpairTotal9251489_16384 okpairTotal9235105_16384
def pairTotal9202337_65536 := pairTotal9235105_32768+pairTotal9202337_32768
theorem okpairTotal9202337_65536 : querySum sel valAt 9202337 65536=pairTotal9202337_65536 := pair_interval_join sel valAt 9202337 32768 32768 pairTotal9235105_32768 pairTotal9202337_32768 okpairTotal9235105_32768 okpairTotal9202337_32768
def pairTotal9136801_131072 := pairTotal9202337_65536+pairTotal9136801_65536
theorem okpairTotal9136801_131072 : querySum sel valAt 9136801 131072=pairTotal9136801_131072 := pair_interval_join sel valAt 9136801 65536 65536 pairTotal9202337_65536 pairTotal9136801_65536 okpairTotal9202337_65536 okpairTotal9136801_65536
def pairTotal9005729_262144 := pairTotal9136801_131072+pairTotal9005729_131072
theorem okpairTotal9005729_262144 : querySum sel valAt 9005729 262144=pairTotal9005729_262144 := pair_interval_join sel valAt 9005729 131072 131072 pairTotal9136801_131072 pairTotal9005729_131072 okpairTotal9136801_131072 okpairTotal9005729_131072
def pairTotal9267873_8192 := qv2241+qv2240
theorem okpairTotal9267873_8192 : querySum sel valAt 9267873 8192=pairTotal9267873_8192 := pair_interval_join sel valAt 9267873 4096 4096 qv2241 qv2240 qc2241 qc2240
def pairTotal9276065_8192 := qv2243+qv2242
theorem okpairTotal9276065_8192 : querySum sel valAt 9276065 8192=pairTotal9276065_8192 := pair_interval_join sel valAt 9276065 4096 4096 qv2243 qv2242 qc2243 qc2242
def pairTotal9267873_16384 := pairTotal9276065_8192+pairTotal9267873_8192
theorem okpairTotal9267873_16384 : querySum sel valAt 9267873 16384=pairTotal9267873_16384 := pair_interval_join sel valAt 9267873 8192 8192 pairTotal9276065_8192 pairTotal9267873_8192 okpairTotal9276065_8192 okpairTotal9267873_8192
def pairTotal9284257_8192 := qv2245+qv2244
theorem okpairTotal9284257_8192 : querySum sel valAt 9284257 8192=pairTotal9284257_8192 := pair_interval_join sel valAt 9284257 4096 4096 qv2245 qv2244 qc2245 qc2244
def pairTotal9292449_8192 := qv2247+qv2246
theorem okpairTotal9292449_8192 : querySum sel valAt 9292449 8192=pairTotal9292449_8192 := pair_interval_join sel valAt 9292449 4096 4096 qv2247 qv2246 qc2247 qc2246
def pairTotal9284257_16384 := pairTotal9292449_8192+pairTotal9284257_8192
theorem okpairTotal9284257_16384 : querySum sel valAt 9284257 16384=pairTotal9284257_16384 := pair_interval_join sel valAt 9284257 8192 8192 pairTotal9292449_8192 pairTotal9284257_8192 okpairTotal9292449_8192 okpairTotal9284257_8192
def pairTotal9267873_32768 := pairTotal9284257_16384+pairTotal9267873_16384
theorem okpairTotal9267873_32768 : querySum sel valAt 9267873 32768=pairTotal9267873_32768 := pair_interval_join sel valAt 9267873 16384 16384 pairTotal9284257_16384 pairTotal9267873_16384 okpairTotal9284257_16384 okpairTotal9267873_16384
def pairTotal9300641_8192 := qv2249+qv2248
theorem okpairTotal9300641_8192 : querySum sel valAt 9300641 8192=pairTotal9300641_8192 := pair_interval_join sel valAt 9300641 4096 4096 qv2249 qv2248 qc2249 qc2248
def pairTotal9308833_8192 := qv2251+qv2250
theorem okpairTotal9308833_8192 : querySum sel valAt 9308833 8192=pairTotal9308833_8192 := pair_interval_join sel valAt 9308833 4096 4096 qv2251 qv2250 qc2251 qc2250
def pairTotal9300641_16384 := pairTotal9308833_8192+pairTotal9300641_8192
theorem okpairTotal9300641_16384 : querySum sel valAt 9300641 16384=pairTotal9300641_16384 := pair_interval_join sel valAt 9300641 8192 8192 pairTotal9308833_8192 pairTotal9300641_8192 okpairTotal9308833_8192 okpairTotal9300641_8192
def pairTotal9317025_8192 := qv2253+qv2252
theorem okpairTotal9317025_8192 : querySum sel valAt 9317025 8192=pairTotal9317025_8192 := pair_interval_join sel valAt 9317025 4096 4096 qv2253 qv2252 qc2253 qc2252
def pairTotal9325217_8192 := qv2255+qv2254
theorem okpairTotal9325217_8192 : querySum sel valAt 9325217 8192=pairTotal9325217_8192 := pair_interval_join sel valAt 9325217 4096 4096 qv2255 qv2254 qc2255 qc2254
def pairTotal9317025_16384 := pairTotal9325217_8192+pairTotal9317025_8192
theorem okpairTotal9317025_16384 : querySum sel valAt 9317025 16384=pairTotal9317025_16384 := pair_interval_join sel valAt 9317025 8192 8192 pairTotal9325217_8192 pairTotal9317025_8192 okpairTotal9325217_8192 okpairTotal9317025_8192
def pairTotal9300641_32768 := pairTotal9317025_16384+pairTotal9300641_16384
theorem okpairTotal9300641_32768 : querySum sel valAt 9300641 32768=pairTotal9300641_32768 := pair_interval_join sel valAt 9300641 16384 16384 pairTotal9317025_16384 pairTotal9300641_16384 okpairTotal9317025_16384 okpairTotal9300641_16384
def pairTotal9267873_65536 := pairTotal9300641_32768+pairTotal9267873_32768
theorem okpairTotal9267873_65536 : querySum sel valAt 9267873 65536=pairTotal9267873_65536 := pair_interval_join sel valAt 9267873 32768 32768 pairTotal9300641_32768 pairTotal9267873_32768 okpairTotal9300641_32768 okpairTotal9267873_32768
def pairTotal9333409_8192 := qv2257+qv2256
theorem okpairTotal9333409_8192 : querySum sel valAt 9333409 8192=pairTotal9333409_8192 := pair_interval_join sel valAt 9333409 4096 4096 qv2257 qv2256 qc2257 qc2256
def pairTotal9341601_8192 := qv2259+qv2258
theorem okpairTotal9341601_8192 : querySum sel valAt 9341601 8192=pairTotal9341601_8192 := pair_interval_join sel valAt 9341601 4096 4096 qv2259 qv2258 qc2259 qc2258
def pairTotal9333409_16384 := pairTotal9341601_8192+pairTotal9333409_8192
theorem okpairTotal9333409_16384 : querySum sel valAt 9333409 16384=pairTotal9333409_16384 := pair_interval_join sel valAt 9333409 8192 8192 pairTotal9341601_8192 pairTotal9333409_8192 okpairTotal9341601_8192 okpairTotal9333409_8192
def pairTotal9349793_8192 := qv2261+qv2260
theorem okpairTotal9349793_8192 : querySum sel valAt 9349793 8192=pairTotal9349793_8192 := pair_interval_join sel valAt 9349793 4096 4096 qv2261 qv2260 qc2261 qc2260
def pairTotal9357985_8192 := qv2263+qv2262
theorem okpairTotal9357985_8192 : querySum sel valAt 9357985 8192=pairTotal9357985_8192 := pair_interval_join sel valAt 9357985 4096 4096 qv2263 qv2262 qc2263 qc2262
def pairTotal9349793_16384 := pairTotal9357985_8192+pairTotal9349793_8192
theorem okpairTotal9349793_16384 : querySum sel valAt 9349793 16384=pairTotal9349793_16384 := pair_interval_join sel valAt 9349793 8192 8192 pairTotal9357985_8192 pairTotal9349793_8192 okpairTotal9357985_8192 okpairTotal9349793_8192
def pairTotal9333409_32768 := pairTotal9349793_16384+pairTotal9333409_16384
theorem okpairTotal9333409_32768 : querySum sel valAt 9333409 32768=pairTotal9333409_32768 := pair_interval_join sel valAt 9333409 16384 16384 pairTotal9349793_16384 pairTotal9333409_16384 okpairTotal9349793_16384 okpairTotal9333409_16384
def pairTotal9366177_8192 := qv2265+qv2264
theorem okpairTotal9366177_8192 : querySum sel valAt 9366177 8192=pairTotal9366177_8192 := pair_interval_join sel valAt 9366177 4096 4096 qv2265 qv2264 qc2265 qc2264
def pairTotal9374369_8192 := qv2267+qv2266
theorem okpairTotal9374369_8192 : querySum sel valAt 9374369 8192=pairTotal9374369_8192 := pair_interval_join sel valAt 9374369 4096 4096 qv2267 qv2266 qc2267 qc2266
def pairTotal9366177_16384 := pairTotal9374369_8192+pairTotal9366177_8192
theorem okpairTotal9366177_16384 : querySum sel valAt 9366177 16384=pairTotal9366177_16384 := pair_interval_join sel valAt 9366177 8192 8192 pairTotal9374369_8192 pairTotal9366177_8192 okpairTotal9374369_8192 okpairTotal9366177_8192
def pairTotal9382561_8192 := qv2269+qv2268
theorem okpairTotal9382561_8192 : querySum sel valAt 9382561 8192=pairTotal9382561_8192 := pair_interval_join sel valAt 9382561 4096 4096 qv2269 qv2268 qc2269 qc2268
def pairTotal9390753_8192 := qv2271+qv2270
theorem okpairTotal9390753_8192 : querySum sel valAt 9390753 8192=pairTotal9390753_8192 := pair_interval_join sel valAt 9390753 4096 4096 qv2271 qv2270 qc2271 qc2270
def pairTotal9382561_16384 := pairTotal9390753_8192+pairTotal9382561_8192
theorem okpairTotal9382561_16384 : querySum sel valAt 9382561 16384=pairTotal9382561_16384 := pair_interval_join sel valAt 9382561 8192 8192 pairTotal9390753_8192 pairTotal9382561_8192 okpairTotal9390753_8192 okpairTotal9382561_8192
def pairTotal9366177_32768 := pairTotal9382561_16384+pairTotal9366177_16384
theorem okpairTotal9366177_32768 : querySum sel valAt 9366177 32768=pairTotal9366177_32768 := pair_interval_join sel valAt 9366177 16384 16384 pairTotal9382561_16384 pairTotal9366177_16384 okpairTotal9382561_16384 okpairTotal9366177_16384
def pairTotal9333409_65536 := pairTotal9366177_32768+pairTotal9333409_32768
theorem okpairTotal9333409_65536 : querySum sel valAt 9333409 65536=pairTotal9333409_65536 := pair_interval_join sel valAt 9333409 32768 32768 pairTotal9366177_32768 pairTotal9333409_32768 okpairTotal9366177_32768 okpairTotal9333409_32768
def pairTotal9267873_131072 := pairTotal9333409_65536+pairTotal9267873_65536
theorem okpairTotal9267873_131072 : querySum sel valAt 9267873 131072=pairTotal9267873_131072 := pair_interval_join sel valAt 9267873 65536 65536 pairTotal9333409_65536 pairTotal9267873_65536 okpairTotal9333409_65536 okpairTotal9267873_65536
def pairTotal9398945_8192 := qv2273+qv2272
theorem okpairTotal9398945_8192 : querySum sel valAt 9398945 8192=pairTotal9398945_8192 := pair_interval_join sel valAt 9398945 4096 4096 qv2273 qv2272 qc2273 qc2272
def pairTotal9407137_8192 := qv2275+qv2274
theorem okpairTotal9407137_8192 : querySum sel valAt 9407137 8192=pairTotal9407137_8192 := pair_interval_join sel valAt 9407137 4096 4096 qv2275 qv2274 qc2275 qc2274
def pairTotal9398945_16384 := pairTotal9407137_8192+pairTotal9398945_8192
theorem okpairTotal9398945_16384 : querySum sel valAt 9398945 16384=pairTotal9398945_16384 := pair_interval_join sel valAt 9398945 8192 8192 pairTotal9407137_8192 pairTotal9398945_8192 okpairTotal9407137_8192 okpairTotal9398945_8192
def pairTotal9415329_8192 := qv2277+qv2276
theorem okpairTotal9415329_8192 : querySum sel valAt 9415329 8192=pairTotal9415329_8192 := pair_interval_join sel valAt 9415329 4096 4096 qv2277 qv2276 qc2277 qc2276
def pairTotal9423521_8192 := qv2279+qv2278
theorem okpairTotal9423521_8192 : querySum sel valAt 9423521 8192=pairTotal9423521_8192 := pair_interval_join sel valAt 9423521 4096 4096 qv2279 qv2278 qc2279 qc2278
def pairTotal9415329_16384 := pairTotal9423521_8192+pairTotal9415329_8192
theorem okpairTotal9415329_16384 : querySum sel valAt 9415329 16384=pairTotal9415329_16384 := pair_interval_join sel valAt 9415329 8192 8192 pairTotal9423521_8192 pairTotal9415329_8192 okpairTotal9423521_8192 okpairTotal9415329_8192
def pairTotal9398945_32768 := pairTotal9415329_16384+pairTotal9398945_16384
theorem okpairTotal9398945_32768 : querySum sel valAt 9398945 32768=pairTotal9398945_32768 := pair_interval_join sel valAt 9398945 16384 16384 pairTotal9415329_16384 pairTotal9398945_16384 okpairTotal9415329_16384 okpairTotal9398945_16384
def pairTotal9431713_8192 := qv2281+qv2280
theorem okpairTotal9431713_8192 : querySum sel valAt 9431713 8192=pairTotal9431713_8192 := pair_interval_join sel valAt 9431713 4096 4096 qv2281 qv2280 qc2281 qc2280
def pairTotal9439905_8192 := qv2283+qv2282
theorem okpairTotal9439905_8192 : querySum sel valAt 9439905 8192=pairTotal9439905_8192 := pair_interval_join sel valAt 9439905 4096 4096 qv2283 qv2282 qc2283 qc2282
def pairTotal9431713_16384 := pairTotal9439905_8192+pairTotal9431713_8192
theorem okpairTotal9431713_16384 : querySum sel valAt 9431713 16384=pairTotal9431713_16384 := pair_interval_join sel valAt 9431713 8192 8192 pairTotal9439905_8192 pairTotal9431713_8192 okpairTotal9439905_8192 okpairTotal9431713_8192
def pairTotal9448097_8192 := qv2285+qv2284
theorem okpairTotal9448097_8192 : querySum sel valAt 9448097 8192=pairTotal9448097_8192 := pair_interval_join sel valAt 9448097 4096 4096 qv2285 qv2284 qc2285 qc2284
def pairTotal9456289_8192 := qv2287+qv2286
theorem okpairTotal9456289_8192 : querySum sel valAt 9456289 8192=pairTotal9456289_8192 := pair_interval_join sel valAt 9456289 4096 4096 qv2287 qv2286 qc2287 qc2286
def pairTotal9448097_16384 := pairTotal9456289_8192+pairTotal9448097_8192
theorem okpairTotal9448097_16384 : querySum sel valAt 9448097 16384=pairTotal9448097_16384 := pair_interval_join sel valAt 9448097 8192 8192 pairTotal9456289_8192 pairTotal9448097_8192 okpairTotal9456289_8192 okpairTotal9448097_8192
def pairTotal9431713_32768 := pairTotal9448097_16384+pairTotal9431713_16384
theorem okpairTotal9431713_32768 : querySum sel valAt 9431713 32768=pairTotal9431713_32768 := pair_interval_join sel valAt 9431713 16384 16384 pairTotal9448097_16384 pairTotal9431713_16384 okpairTotal9448097_16384 okpairTotal9431713_16384
def pairTotal9398945_65536 := pairTotal9431713_32768+pairTotal9398945_32768
theorem okpairTotal9398945_65536 : querySum sel valAt 9398945 65536=pairTotal9398945_65536 := pair_interval_join sel valAt 9398945 32768 32768 pairTotal9431713_32768 pairTotal9398945_32768 okpairTotal9431713_32768 okpairTotal9398945_32768
def pairTotal9464481_8192 := qv2289+qv2288
theorem okpairTotal9464481_8192 : querySum sel valAt 9464481 8192=pairTotal9464481_8192 := pair_interval_join sel valAt 9464481 4096 4096 qv2289 qv2288 qc2289 qc2288
def pairTotal9472673_8192 := qv2291+qv2290
theorem okpairTotal9472673_8192 : querySum sel valAt 9472673 8192=pairTotal9472673_8192 := pair_interval_join sel valAt 9472673 4096 4096 qv2291 qv2290 qc2291 qc2290
def pairTotal9464481_16384 := pairTotal9472673_8192+pairTotal9464481_8192
theorem okpairTotal9464481_16384 : querySum sel valAt 9464481 16384=pairTotal9464481_16384 := pair_interval_join sel valAt 9464481 8192 8192 pairTotal9472673_8192 pairTotal9464481_8192 okpairTotal9472673_8192 okpairTotal9464481_8192
def pairTotal9480865_8192 := qv2293+qv2292
theorem okpairTotal9480865_8192 : querySum sel valAt 9480865 8192=pairTotal9480865_8192 := pair_interval_join sel valAt 9480865 4096 4096 qv2293 qv2292 qc2293 qc2292
def pairTotal9489057_8192 := qv2295+qv2294
theorem okpairTotal9489057_8192 : querySum sel valAt 9489057 8192=pairTotal9489057_8192 := pair_interval_join sel valAt 9489057 4096 4096 qv2295 qv2294 qc2295 qc2294
def pairTotal9480865_16384 := pairTotal9489057_8192+pairTotal9480865_8192
theorem okpairTotal9480865_16384 : querySum sel valAt 9480865 16384=pairTotal9480865_16384 := pair_interval_join sel valAt 9480865 8192 8192 pairTotal9489057_8192 pairTotal9480865_8192 okpairTotal9489057_8192 okpairTotal9480865_8192
def pairTotal9464481_32768 := pairTotal9480865_16384+pairTotal9464481_16384
theorem okpairTotal9464481_32768 : querySum sel valAt 9464481 32768=pairTotal9464481_32768 := pair_interval_join sel valAt 9464481 16384 16384 pairTotal9480865_16384 pairTotal9464481_16384 okpairTotal9480865_16384 okpairTotal9464481_16384
def pairTotal9497249_8192 := qv2297+qv2296
theorem okpairTotal9497249_8192 : querySum sel valAt 9497249 8192=pairTotal9497249_8192 := pair_interval_join sel valAt 9497249 4096 4096 qv2297 qv2296 qc2297 qc2296
def pairTotal9505441_8192 := qv2299+qv2298
theorem okpairTotal9505441_8192 : querySum sel valAt 9505441 8192=pairTotal9505441_8192 := pair_interval_join sel valAt 9505441 4096 4096 qv2299 qv2298 qc2299 qc2298
def pairTotal9497249_16384 := pairTotal9505441_8192+pairTotal9497249_8192
theorem okpairTotal9497249_16384 : querySum sel valAt 9497249 16384=pairTotal9497249_16384 := pair_interval_join sel valAt 9497249 8192 8192 pairTotal9505441_8192 pairTotal9497249_8192 okpairTotal9505441_8192 okpairTotal9497249_8192
def pairTotal9513633_8192 := qv2301+qv2300
theorem okpairTotal9513633_8192 : querySum sel valAt 9513633 8192=pairTotal9513633_8192 := pair_interval_join sel valAt 9513633 4096 4096 qv2301 qv2300 qc2301 qc2300
def pairTotal9521825_8192 := qv2303+qv2302
theorem okpairTotal9521825_8192 : querySum sel valAt 9521825 8192=pairTotal9521825_8192 := pair_interval_join sel valAt 9521825 4096 4096 qv2303 qv2302 qc2303 qc2302
def pairTotal9513633_16384 := pairTotal9521825_8192+pairTotal9513633_8192
theorem okpairTotal9513633_16384 : querySum sel valAt 9513633 16384=pairTotal9513633_16384 := pair_interval_join sel valAt 9513633 8192 8192 pairTotal9521825_8192 pairTotal9513633_8192 okpairTotal9521825_8192 okpairTotal9513633_8192
def pairTotal9497249_32768 := pairTotal9513633_16384+pairTotal9497249_16384
theorem okpairTotal9497249_32768 : querySum sel valAt 9497249 32768=pairTotal9497249_32768 := pair_interval_join sel valAt 9497249 16384 16384 pairTotal9513633_16384 pairTotal9497249_16384 okpairTotal9513633_16384 okpairTotal9497249_16384
def pairTotal9464481_65536 := pairTotal9497249_32768+pairTotal9464481_32768
theorem okpairTotal9464481_65536 : querySum sel valAt 9464481 65536=pairTotal9464481_65536 := pair_interval_join sel valAt 9464481 32768 32768 pairTotal9497249_32768 pairTotal9464481_32768 okpairTotal9497249_32768 okpairTotal9464481_32768
def pairTotal9398945_131072 := pairTotal9464481_65536+pairTotal9398945_65536
theorem okpairTotal9398945_131072 : querySum sel valAt 9398945 131072=pairTotal9398945_131072 := pair_interval_join sel valAt 9398945 65536 65536 pairTotal9464481_65536 pairTotal9398945_65536 okpairTotal9464481_65536 okpairTotal9398945_65536
def pairTotal9267873_262144 := pairTotal9398945_131072+pairTotal9267873_131072
theorem okpairTotal9267873_262144 : querySum sel valAt 9267873 262144=pairTotal9267873_262144 := pair_interval_join sel valAt 9267873 131072 131072 pairTotal9398945_131072 pairTotal9267873_131072 okpairTotal9398945_131072 okpairTotal9267873_131072
def pairTotal9005729_524288 := pairTotal9267873_262144+pairTotal9005729_262144
theorem okpairTotal9005729_524288 : querySum sel valAt 9005729 524288=pairTotal9005729_524288 := pair_interval_join sel valAt 9005729 262144 262144 pairTotal9267873_262144 pairTotal9005729_262144 okpairTotal9267873_262144 okpairTotal9005729_262144
end FiroozCount.WordCert14
