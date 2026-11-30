import Conjectures.CubePathCases00

import Conjectures.CubePathCases01

import Conjectures.CubePathCases02

import Conjectures.CubePathCases03

import Conjectures.CubePathCases04

import Conjectures.CubePathCases05

import Conjectures.CubePathCases06

import Conjectures.CubePathCases07

import Conjectures.CubePathCases08

import Conjectures.CubePathCases09

import Conjectures.CubePathCases10

import Conjectures.CubePathCases11

import Conjectures.CubePathClassification

import Conjectures.CubePathCombine

namespace Conjectures.CubePath


set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem everyChart : Covered charts := by
  intro i hi
  change i<368 at hi
  interval_cases i
  · exact certifiedChart000
  · exact certifiedChart001
  · exact certifiedChart002
  · exact certifiedChart003
  · exact certifiedChart004
  · exact certifiedChart005
  · exact certifiedChart006
  · exact certifiedChart007
  · exact certifiedChart008
  · exact certifiedChart009
  · exact certifiedChart010
  · exact certifiedChart011
  · exact certifiedChart012
  · exact certifiedChart013
  · exact certifiedChart014
  · exact certifiedChart015
  · exact certifiedChart016
  · exact certifiedChart017
  · exact certifiedChart018
  · exact certifiedChart019
  · exact certifiedChart020
  · exact certifiedChart021
  · exact certifiedChart022
  · exact certifiedChart023
  · exact certifiedChart024
  · exact certifiedChart025
  · exact certifiedChart026
  · exact certifiedChart027
  · exact certifiedChart028
  · exact certifiedChart029
  · exact certifiedChart030
  · exact certifiedChart031
  · exact certifiedChart032
  · exact certifiedChart033
  · exact certifiedChart034
  · exact certifiedChart035
  · exact certifiedChart036
  · exact certifiedChart037
  · exact certifiedChart038
  · exact certifiedChart039
  · exact certifiedChart040
  · exact certifiedChart041
  · exact certifiedChart042
  · exact certifiedChart043
  · exact certifiedChart044
  · exact certifiedChart045
  · exact certifiedChart046
  · exact certifiedChart047
  · exact certifiedChart048
  · exact certifiedChart049
  · exact certifiedChart050
  · exact certifiedChart051
  · exact certifiedChart052
  · exact certifiedChart053
  · exact certifiedChart054
  · exact certifiedChart055
  · exact certifiedChart056
  · exact certifiedChart057
  · exact certifiedChart058
  · exact certifiedChart059
  · exact certifiedChart060
  · exact certifiedChart061
  · exact certifiedChart062
  · exact certifiedChart063
  · exact certifiedChart064
  · exact certifiedChart065
  · exact certifiedChart066
  · exact certifiedChart067
  · exact certifiedChart068
  · exact certifiedChart069
  · exact certifiedChart070
  · exact certifiedChart071
  · exact certifiedChart072
  · exact certifiedChart073
  · exact certifiedChart074
  · exact certifiedChart075
  · exact certifiedChart076
  · exact certifiedChart077
  · exact certifiedChart078
  · exact certifiedChart079
  · exact certifiedChart080
  · exact certifiedChart081
  · exact certifiedChart082
  · exact certifiedChart083
  · exact certifiedChart084
  · exact certifiedChart085
  · exact certifiedChart086
  · exact certifiedChart087
  · exact certifiedChart088
  · exact certifiedChart089
  · exact certifiedChart090
  · exact certifiedChart091
  · exact certifiedChart092
  · exact certifiedChart093
  · exact certifiedChart094
  · exact certifiedChart095
  · exact certifiedChart096
  · exact certifiedChart097
  · exact certifiedChart098
  · exact certifiedChart099
  · exact certifiedChart100
  · exact certifiedChart101
  · exact certifiedChart102
  · exact certifiedChart103
  · exact certifiedChart104
  · exact certifiedChart105
  · exact certifiedChart106
  · exact certifiedChart107
  · exact certifiedChart108
  · exact certifiedChart109
  · exact certifiedChart110
  · exact certifiedChart111
  · exact certifiedChart112
  · exact certifiedChart113
  · exact certifiedChart114
  · exact certifiedChart115
  · exact certifiedChart116
  · exact certifiedChart117
  · exact certifiedChart118
  · exact certifiedChart119
  · exact certifiedChart120
  · exact certifiedChart121
  · exact certifiedChart122
  · exact certifiedChart123
  · exact certifiedChart124
  · exact certifiedChart125
  · exact certifiedChart126
  · exact certifiedChart127
  · exact certifiedChart128
  · exact certifiedChart129
  · exact certifiedChart130
  · exact certifiedChart131
  · exact certifiedChart132
  · exact certifiedChart133
  · exact certifiedChart134
  · exact certifiedChart135
  · exact certifiedChart136
  · exact certifiedChart137
  · exact certifiedChart138
  · exact certifiedChart139
  · exact certifiedChart140
  · exact certifiedChart141
  · exact certifiedChart142
  · exact certifiedChart143
  · exact certifiedChart144
  · exact certifiedChart145
  · exact certifiedChart146
  · exact certifiedChart147
  · exact certifiedChart148
  · exact certifiedChart149
  · exact certifiedChart150
  · exact certifiedChart151
  · exact certifiedChart152
  · exact certifiedChart153
  · exact certifiedChart154
  · exact certifiedChart155
  · exact certifiedChart156
  · exact certifiedChart157
  · exact certifiedChart158
  · exact certifiedChart159
  · exact certifiedChart160
  · exact certifiedChart161
  · exact certifiedChart162
  · exact certifiedChart163
  · exact certifiedChart164
  · exact certifiedChart165
  · exact certifiedChart166
  · exact certifiedChart167
  · exact certifiedChart168
  · exact certifiedChart169
  · exact certifiedChart170
  · exact certifiedChart171
  · exact certifiedChart172
  · exact certifiedChart173
  · exact certifiedChart174
  · exact certifiedChart175
  · exact certifiedChart176
  · exact certifiedChart177
  · exact certifiedChart178
  · exact certifiedChart179
  · exact certifiedChart180
  · exact certifiedChart181
  · exact certifiedChart182
  · exact certifiedChart183
  · exact certifiedChart184
  · exact certifiedChart185
  · exact certifiedChart186
  · exact certifiedChart187
  · exact certifiedChart188
  · exact certifiedChart189
  · exact certifiedChart190
  · exact certifiedChart191
  · exact certifiedChart192
  · exact certifiedChart193
  · exact certifiedChart194
  · exact certifiedChart195
  · exact certifiedChart196
  · exact certifiedChart197
  · exact certifiedChart198
  · exact certifiedChart199
  · exact certifiedChart200
  · exact certifiedChart201
  · exact certifiedChart202
  · exact certifiedChart203
  · exact certifiedChart204
  · exact certifiedChart205
  · exact certifiedChart206
  · exact certifiedChart207
  · exact certifiedChart208
  · exact certifiedChart209
  · exact certifiedChart210
  · exact certifiedChart211
  · exact certifiedChart212
  · exact certifiedChart213
  · exact certifiedChart214
  · exact certifiedChart215
  · exact certifiedChart216
  · exact certifiedChart217
  · exact certifiedChart218
  · exact certifiedChart219
  · exact certifiedChart220
  · exact certifiedChart221
  · exact certifiedChart222
  · exact certifiedChart223
  · exact certifiedChart224
  · exact certifiedChart225
  · exact certifiedChart226
  · exact certifiedChart227
  · exact certifiedChart228
  · exact certifiedChart229
  · exact certifiedChart230
  · exact certifiedChart231
  · exact certifiedChart232
  · exact certifiedChart233
  · exact certifiedChart234
  · exact certifiedChart235
  · exact certifiedChart236
  · exact certifiedChart237
  · exact certifiedChart238
  · exact certifiedChart239
  · exact certifiedChart240
  · exact certifiedChart241
  · exact certifiedChart242
  · exact certifiedChart243
  · exact certifiedChart244
  · exact certifiedChart245
  · exact certifiedChart246
  · exact certifiedChart247
  · exact certifiedChart248
  · exact certifiedChart249
  · exact certifiedChart250
  · exact certifiedChart251
  · exact certifiedChart252
  · exact certifiedChart253
  · exact certifiedChart254
  · exact certifiedChart255
  · exact certifiedChart256
  · exact certifiedChart257
  · exact certifiedChart258
  · exact certifiedChart259
  · exact certifiedChart260
  · exact certifiedChart261
  · exact certifiedChart262
  · exact certifiedChart263
  · exact certifiedChart264
  · exact certifiedChart265
  · exact certifiedChart266
  · exact certifiedChart267
  · exact certifiedChart268
  · exact certifiedChart269
  · exact certifiedChart270
  · exact certifiedChart271
  · exact certifiedChart272
  · exact certifiedChart273
  · exact certifiedChart274
  · exact certifiedChart275
  · exact certifiedChart276
  · exact certifiedChart277
  · exact certifiedChart278
  · exact certifiedChart279
  · exact certifiedChart280
  · exact certifiedChart281
  · exact certifiedChart282
  · exact certifiedChart283
  · exact certifiedChart284
  · exact certifiedChart285
  · exact certifiedChart286
  · exact certifiedChart287
  · exact certifiedChart288
  · exact certifiedChart289
  · exact certifiedChart290
  · exact certifiedChart291
  · exact certifiedChart292
  · exact certifiedChart293
  · exact certifiedChart294
  · exact certifiedChart295
  · exact certifiedChart296
  · exact certifiedChart297
  · exact certifiedChart298
  · exact certifiedChart299
  · exact certifiedChart300
  · exact certifiedChart301
  · exact certifiedChart302
  · exact certifiedChart303
  · exact certifiedChart304
  · exact certifiedChart305
  · exact certifiedChart306
  · exact certifiedChart307
  · exact certifiedChart308
  · exact certifiedChart309
  · exact certifiedChart310
  · exact certifiedChart311
  · exact certifiedChart312
  · exact certifiedChart313
  · exact certifiedChart314
  · exact certifiedChart315
  · exact certifiedChart316
  · exact certifiedChart317
  · exact certifiedChart318
  · exact certifiedChart319
  · exact certifiedChart320
  · exact certifiedChart321
  · exact certifiedChart322
  · exact certifiedChart323
  · exact certifiedChart324
  · exact certifiedChart325
  · exact certifiedChart326
  · exact certifiedChart327
  · exact certifiedChart328
  · exact certifiedChart329
  · exact certifiedChart330
  · exact certifiedChart331
  · exact certifiedChart332
  · exact certifiedChart333
  · exact certifiedChart334
  · exact certifiedChart335
  · exact certifiedChart336
  · exact certifiedChart337
  · exact certifiedChart338
  · exact certifiedChart339
  · exact certifiedChart340
  · exact certifiedChart341
  · exact certifiedChart342
  · exact certifiedChart343
  · exact certifiedChart344
  · exact certifiedChart345
  · exact certifiedChart346
  · exact certifiedChart347
  · exact certifiedChart348
  · exact certifiedChart349
  · exact certifiedChart350
  · exact certifiedChart351
  · exact certifiedChart352
  · exact certifiedChart353
  · exact certifiedChart354
  · exact certifiedChart355
  · exact certifiedChart356
  · exact certifiedChart357
  · exact certifiedChart358
  · exact certifiedChart359
  · exact certifiedChart360
  · exact certifiedChart361
  · exact certifiedChart362
  · exact certifiedChart363
  · exact certifiedChart364
  · exact certifiedChart365
  · exact certifiedChart366
  · exact certifiedChart367

/-- Every six-link polygonal chain visiting the eight unit cube vertices has length at least 11.105. -/
theorem six_link_length : Conjectures.CubePathPriorStatement.Claim :=
  full_from_certificates charts chartCodes everyChart checkedPrefixes

#print axioms six_link_length

end Conjectures.CubePath
