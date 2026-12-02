import PairGroups
import Word14Q160
import Word14Q161
import Word14Q162
import Word14Q163
import Word14Q164
import Word14Q165
import Word14Q166
import Word14Q167
import Word14Q168
import Word14Q169
import Word14Q170
import Word14Q171
import Word14Q172
import Word14Q173
import Word14Q174
import Word14Q175
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal5335713_8192 := qv1281+qv1280
theorem okpairTotal5335713_8192 : querySum sel valAt 5335713 8192=pairTotal5335713_8192 := pair_interval_join sel valAt 5335713 4096 4096 qv1281 qv1280 qc1281 qc1280
def pairTotal5343905_8192 := qv1283+qv1282
theorem okpairTotal5343905_8192 : querySum sel valAt 5343905 8192=pairTotal5343905_8192 := pair_interval_join sel valAt 5343905 4096 4096 qv1283 qv1282 qc1283 qc1282
def pairTotal5335713_16384 := pairTotal5343905_8192+pairTotal5335713_8192
theorem okpairTotal5335713_16384 : querySum sel valAt 5335713 16384=pairTotal5335713_16384 := pair_interval_join sel valAt 5335713 8192 8192 pairTotal5343905_8192 pairTotal5335713_8192 okpairTotal5343905_8192 okpairTotal5335713_8192
def pairTotal5352097_8192 := qv1285+qv1284
theorem okpairTotal5352097_8192 : querySum sel valAt 5352097 8192=pairTotal5352097_8192 := pair_interval_join sel valAt 5352097 4096 4096 qv1285 qv1284 qc1285 qc1284
def pairTotal5360289_8192 := qv1287+qv1286
theorem okpairTotal5360289_8192 : querySum sel valAt 5360289 8192=pairTotal5360289_8192 := pair_interval_join sel valAt 5360289 4096 4096 qv1287 qv1286 qc1287 qc1286
def pairTotal5352097_16384 := pairTotal5360289_8192+pairTotal5352097_8192
theorem okpairTotal5352097_16384 : querySum sel valAt 5352097 16384=pairTotal5352097_16384 := pair_interval_join sel valAt 5352097 8192 8192 pairTotal5360289_8192 pairTotal5352097_8192 okpairTotal5360289_8192 okpairTotal5352097_8192
def pairTotal5335713_32768 := pairTotal5352097_16384+pairTotal5335713_16384
theorem okpairTotal5335713_32768 : querySum sel valAt 5335713 32768=pairTotal5335713_32768 := pair_interval_join sel valAt 5335713 16384 16384 pairTotal5352097_16384 pairTotal5335713_16384 okpairTotal5352097_16384 okpairTotal5335713_16384
def pairTotal5368481_8192 := qv1289+qv1288
theorem okpairTotal5368481_8192 : querySum sel valAt 5368481 8192=pairTotal5368481_8192 := pair_interval_join sel valAt 5368481 4096 4096 qv1289 qv1288 qc1289 qc1288
def pairTotal5376673_8192 := qv1291+qv1290
theorem okpairTotal5376673_8192 : querySum sel valAt 5376673 8192=pairTotal5376673_8192 := pair_interval_join sel valAt 5376673 4096 4096 qv1291 qv1290 qc1291 qc1290
def pairTotal5368481_16384 := pairTotal5376673_8192+pairTotal5368481_8192
theorem okpairTotal5368481_16384 : querySum sel valAt 5368481 16384=pairTotal5368481_16384 := pair_interval_join sel valAt 5368481 8192 8192 pairTotal5376673_8192 pairTotal5368481_8192 okpairTotal5376673_8192 okpairTotal5368481_8192
def pairTotal5384865_8192 := qv1293+qv1292
theorem okpairTotal5384865_8192 : querySum sel valAt 5384865 8192=pairTotal5384865_8192 := pair_interval_join sel valAt 5384865 4096 4096 qv1293 qv1292 qc1293 qc1292
def pairTotal5393057_8192 := qv1295+qv1294
theorem okpairTotal5393057_8192 : querySum sel valAt 5393057 8192=pairTotal5393057_8192 := pair_interval_join sel valAt 5393057 4096 4096 qv1295 qv1294 qc1295 qc1294
def pairTotal5384865_16384 := pairTotal5393057_8192+pairTotal5384865_8192
theorem okpairTotal5384865_16384 : querySum sel valAt 5384865 16384=pairTotal5384865_16384 := pair_interval_join sel valAt 5384865 8192 8192 pairTotal5393057_8192 pairTotal5384865_8192 okpairTotal5393057_8192 okpairTotal5384865_8192
def pairTotal5368481_32768 := pairTotal5384865_16384+pairTotal5368481_16384
theorem okpairTotal5368481_32768 : querySum sel valAt 5368481 32768=pairTotal5368481_32768 := pair_interval_join sel valAt 5368481 16384 16384 pairTotal5384865_16384 pairTotal5368481_16384 okpairTotal5384865_16384 okpairTotal5368481_16384
def pairTotal5335713_65536 := pairTotal5368481_32768+pairTotal5335713_32768
theorem okpairTotal5335713_65536 : querySum sel valAt 5335713 65536=pairTotal5335713_65536 := pair_interval_join sel valAt 5335713 32768 32768 pairTotal5368481_32768 pairTotal5335713_32768 okpairTotal5368481_32768 okpairTotal5335713_32768
def pairTotal5401249_8192 := qv1297+qv1296
theorem okpairTotal5401249_8192 : querySum sel valAt 5401249 8192=pairTotal5401249_8192 := pair_interval_join sel valAt 5401249 4096 4096 qv1297 qv1296 qc1297 qc1296
def pairTotal5409441_8192 := qv1299+qv1298
theorem okpairTotal5409441_8192 : querySum sel valAt 5409441 8192=pairTotal5409441_8192 := pair_interval_join sel valAt 5409441 4096 4096 qv1299 qv1298 qc1299 qc1298
def pairTotal5401249_16384 := pairTotal5409441_8192+pairTotal5401249_8192
theorem okpairTotal5401249_16384 : querySum sel valAt 5401249 16384=pairTotal5401249_16384 := pair_interval_join sel valAt 5401249 8192 8192 pairTotal5409441_8192 pairTotal5401249_8192 okpairTotal5409441_8192 okpairTotal5401249_8192
def pairTotal5417633_8192 := qv1301+qv1300
theorem okpairTotal5417633_8192 : querySum sel valAt 5417633 8192=pairTotal5417633_8192 := pair_interval_join sel valAt 5417633 4096 4096 qv1301 qv1300 qc1301 qc1300
def pairTotal5425825_8192 := qv1303+qv1302
theorem okpairTotal5425825_8192 : querySum sel valAt 5425825 8192=pairTotal5425825_8192 := pair_interval_join sel valAt 5425825 4096 4096 qv1303 qv1302 qc1303 qc1302
def pairTotal5417633_16384 := pairTotal5425825_8192+pairTotal5417633_8192
theorem okpairTotal5417633_16384 : querySum sel valAt 5417633 16384=pairTotal5417633_16384 := pair_interval_join sel valAt 5417633 8192 8192 pairTotal5425825_8192 pairTotal5417633_8192 okpairTotal5425825_8192 okpairTotal5417633_8192
def pairTotal5401249_32768 := pairTotal5417633_16384+pairTotal5401249_16384
theorem okpairTotal5401249_32768 : querySum sel valAt 5401249 32768=pairTotal5401249_32768 := pair_interval_join sel valAt 5401249 16384 16384 pairTotal5417633_16384 pairTotal5401249_16384 okpairTotal5417633_16384 okpairTotal5401249_16384
def pairTotal5434017_8192 := qv1305+qv1304
theorem okpairTotal5434017_8192 : querySum sel valAt 5434017 8192=pairTotal5434017_8192 := pair_interval_join sel valAt 5434017 4096 4096 qv1305 qv1304 qc1305 qc1304
def pairTotal5442209_8192 := qv1307+qv1306
theorem okpairTotal5442209_8192 : querySum sel valAt 5442209 8192=pairTotal5442209_8192 := pair_interval_join sel valAt 5442209 4096 4096 qv1307 qv1306 qc1307 qc1306
def pairTotal5434017_16384 := pairTotal5442209_8192+pairTotal5434017_8192
theorem okpairTotal5434017_16384 : querySum sel valAt 5434017 16384=pairTotal5434017_16384 := pair_interval_join sel valAt 5434017 8192 8192 pairTotal5442209_8192 pairTotal5434017_8192 okpairTotal5442209_8192 okpairTotal5434017_8192
def pairTotal5450401_8192 := qv1309+qv1308
theorem okpairTotal5450401_8192 : querySum sel valAt 5450401 8192=pairTotal5450401_8192 := pair_interval_join sel valAt 5450401 4096 4096 qv1309 qv1308 qc1309 qc1308
def pairTotal5458593_8192 := qv1311+qv1310
theorem okpairTotal5458593_8192 : querySum sel valAt 5458593 8192=pairTotal5458593_8192 := pair_interval_join sel valAt 5458593 4096 4096 qv1311 qv1310 qc1311 qc1310
def pairTotal5450401_16384 := pairTotal5458593_8192+pairTotal5450401_8192
theorem okpairTotal5450401_16384 : querySum sel valAt 5450401 16384=pairTotal5450401_16384 := pair_interval_join sel valAt 5450401 8192 8192 pairTotal5458593_8192 pairTotal5450401_8192 okpairTotal5458593_8192 okpairTotal5450401_8192
def pairTotal5434017_32768 := pairTotal5450401_16384+pairTotal5434017_16384
theorem okpairTotal5434017_32768 : querySum sel valAt 5434017 32768=pairTotal5434017_32768 := pair_interval_join sel valAt 5434017 16384 16384 pairTotal5450401_16384 pairTotal5434017_16384 okpairTotal5450401_16384 okpairTotal5434017_16384
def pairTotal5401249_65536 := pairTotal5434017_32768+pairTotal5401249_32768
theorem okpairTotal5401249_65536 : querySum sel valAt 5401249 65536=pairTotal5401249_65536 := pair_interval_join sel valAt 5401249 32768 32768 pairTotal5434017_32768 pairTotal5401249_32768 okpairTotal5434017_32768 okpairTotal5401249_32768
def pairTotal5335713_131072 := pairTotal5401249_65536+pairTotal5335713_65536
theorem okpairTotal5335713_131072 : querySum sel valAt 5335713 131072=pairTotal5335713_131072 := pair_interval_join sel valAt 5335713 65536 65536 pairTotal5401249_65536 pairTotal5335713_65536 okpairTotal5401249_65536 okpairTotal5335713_65536
def pairTotal5466785_8192 := qv1313+qv1312
theorem okpairTotal5466785_8192 : querySum sel valAt 5466785 8192=pairTotal5466785_8192 := pair_interval_join sel valAt 5466785 4096 4096 qv1313 qv1312 qc1313 qc1312
def pairTotal5474977_8192 := qv1315+qv1314
theorem okpairTotal5474977_8192 : querySum sel valAt 5474977 8192=pairTotal5474977_8192 := pair_interval_join sel valAt 5474977 4096 4096 qv1315 qv1314 qc1315 qc1314
def pairTotal5466785_16384 := pairTotal5474977_8192+pairTotal5466785_8192
theorem okpairTotal5466785_16384 : querySum sel valAt 5466785 16384=pairTotal5466785_16384 := pair_interval_join sel valAt 5466785 8192 8192 pairTotal5474977_8192 pairTotal5466785_8192 okpairTotal5474977_8192 okpairTotal5466785_8192
def pairTotal5483169_8192 := qv1317+qv1316
theorem okpairTotal5483169_8192 : querySum sel valAt 5483169 8192=pairTotal5483169_8192 := pair_interval_join sel valAt 5483169 4096 4096 qv1317 qv1316 qc1317 qc1316
def pairTotal5491361_8192 := qv1319+qv1318
theorem okpairTotal5491361_8192 : querySum sel valAt 5491361 8192=pairTotal5491361_8192 := pair_interval_join sel valAt 5491361 4096 4096 qv1319 qv1318 qc1319 qc1318
def pairTotal5483169_16384 := pairTotal5491361_8192+pairTotal5483169_8192
theorem okpairTotal5483169_16384 : querySum sel valAt 5483169 16384=pairTotal5483169_16384 := pair_interval_join sel valAt 5483169 8192 8192 pairTotal5491361_8192 pairTotal5483169_8192 okpairTotal5491361_8192 okpairTotal5483169_8192
def pairTotal5466785_32768 := pairTotal5483169_16384+pairTotal5466785_16384
theorem okpairTotal5466785_32768 : querySum sel valAt 5466785 32768=pairTotal5466785_32768 := pair_interval_join sel valAt 5466785 16384 16384 pairTotal5483169_16384 pairTotal5466785_16384 okpairTotal5483169_16384 okpairTotal5466785_16384
def pairTotal5499553_8192 := qv1321+qv1320
theorem okpairTotal5499553_8192 : querySum sel valAt 5499553 8192=pairTotal5499553_8192 := pair_interval_join sel valAt 5499553 4096 4096 qv1321 qv1320 qc1321 qc1320
def pairTotal5507745_8192 := qv1323+qv1322
theorem okpairTotal5507745_8192 : querySum sel valAt 5507745 8192=pairTotal5507745_8192 := pair_interval_join sel valAt 5507745 4096 4096 qv1323 qv1322 qc1323 qc1322
def pairTotal5499553_16384 := pairTotal5507745_8192+pairTotal5499553_8192
theorem okpairTotal5499553_16384 : querySum sel valAt 5499553 16384=pairTotal5499553_16384 := pair_interval_join sel valAt 5499553 8192 8192 pairTotal5507745_8192 pairTotal5499553_8192 okpairTotal5507745_8192 okpairTotal5499553_8192
def pairTotal5515937_8192 := qv1325+qv1324
theorem okpairTotal5515937_8192 : querySum sel valAt 5515937 8192=pairTotal5515937_8192 := pair_interval_join sel valAt 5515937 4096 4096 qv1325 qv1324 qc1325 qc1324
def pairTotal5524129_8192 := qv1327+qv1326
theorem okpairTotal5524129_8192 : querySum sel valAt 5524129 8192=pairTotal5524129_8192 := pair_interval_join sel valAt 5524129 4096 4096 qv1327 qv1326 qc1327 qc1326
def pairTotal5515937_16384 := pairTotal5524129_8192+pairTotal5515937_8192
theorem okpairTotal5515937_16384 : querySum sel valAt 5515937 16384=pairTotal5515937_16384 := pair_interval_join sel valAt 5515937 8192 8192 pairTotal5524129_8192 pairTotal5515937_8192 okpairTotal5524129_8192 okpairTotal5515937_8192
def pairTotal5499553_32768 := pairTotal5515937_16384+pairTotal5499553_16384
theorem okpairTotal5499553_32768 : querySum sel valAt 5499553 32768=pairTotal5499553_32768 := pair_interval_join sel valAt 5499553 16384 16384 pairTotal5515937_16384 pairTotal5499553_16384 okpairTotal5515937_16384 okpairTotal5499553_16384
def pairTotal5466785_65536 := pairTotal5499553_32768+pairTotal5466785_32768
theorem okpairTotal5466785_65536 : querySum sel valAt 5466785 65536=pairTotal5466785_65536 := pair_interval_join sel valAt 5466785 32768 32768 pairTotal5499553_32768 pairTotal5466785_32768 okpairTotal5499553_32768 okpairTotal5466785_32768
def pairTotal5532321_8192 := qv1329+qv1328
theorem okpairTotal5532321_8192 : querySum sel valAt 5532321 8192=pairTotal5532321_8192 := pair_interval_join sel valAt 5532321 4096 4096 qv1329 qv1328 qc1329 qc1328
def pairTotal5540513_8192 := qv1331+qv1330
theorem okpairTotal5540513_8192 : querySum sel valAt 5540513 8192=pairTotal5540513_8192 := pair_interval_join sel valAt 5540513 4096 4096 qv1331 qv1330 qc1331 qc1330
def pairTotal5532321_16384 := pairTotal5540513_8192+pairTotal5532321_8192
theorem okpairTotal5532321_16384 : querySum sel valAt 5532321 16384=pairTotal5532321_16384 := pair_interval_join sel valAt 5532321 8192 8192 pairTotal5540513_8192 pairTotal5532321_8192 okpairTotal5540513_8192 okpairTotal5532321_8192
def pairTotal5548705_8192 := qv1333+qv1332
theorem okpairTotal5548705_8192 : querySum sel valAt 5548705 8192=pairTotal5548705_8192 := pair_interval_join sel valAt 5548705 4096 4096 qv1333 qv1332 qc1333 qc1332
def pairTotal5556897_8192 := qv1335+qv1334
theorem okpairTotal5556897_8192 : querySum sel valAt 5556897 8192=pairTotal5556897_8192 := pair_interval_join sel valAt 5556897 4096 4096 qv1335 qv1334 qc1335 qc1334
def pairTotal5548705_16384 := pairTotal5556897_8192+pairTotal5548705_8192
theorem okpairTotal5548705_16384 : querySum sel valAt 5548705 16384=pairTotal5548705_16384 := pair_interval_join sel valAt 5548705 8192 8192 pairTotal5556897_8192 pairTotal5548705_8192 okpairTotal5556897_8192 okpairTotal5548705_8192
def pairTotal5532321_32768 := pairTotal5548705_16384+pairTotal5532321_16384
theorem okpairTotal5532321_32768 : querySum sel valAt 5532321 32768=pairTotal5532321_32768 := pair_interval_join sel valAt 5532321 16384 16384 pairTotal5548705_16384 pairTotal5532321_16384 okpairTotal5548705_16384 okpairTotal5532321_16384
def pairTotal5565089_8192 := qv1337+qv1336
theorem okpairTotal5565089_8192 : querySum sel valAt 5565089 8192=pairTotal5565089_8192 := pair_interval_join sel valAt 5565089 4096 4096 qv1337 qv1336 qc1337 qc1336
def pairTotal5573281_8192 := qv1339+qv1338
theorem okpairTotal5573281_8192 : querySum sel valAt 5573281 8192=pairTotal5573281_8192 := pair_interval_join sel valAt 5573281 4096 4096 qv1339 qv1338 qc1339 qc1338
def pairTotal5565089_16384 := pairTotal5573281_8192+pairTotal5565089_8192
theorem okpairTotal5565089_16384 : querySum sel valAt 5565089 16384=pairTotal5565089_16384 := pair_interval_join sel valAt 5565089 8192 8192 pairTotal5573281_8192 pairTotal5565089_8192 okpairTotal5573281_8192 okpairTotal5565089_8192
def pairTotal5581473_8192 := qv1341+qv1340
theorem okpairTotal5581473_8192 : querySum sel valAt 5581473 8192=pairTotal5581473_8192 := pair_interval_join sel valAt 5581473 4096 4096 qv1341 qv1340 qc1341 qc1340
def pairTotal5589665_8192 := qv1343+qv1342
theorem okpairTotal5589665_8192 : querySum sel valAt 5589665 8192=pairTotal5589665_8192 := pair_interval_join sel valAt 5589665 4096 4096 qv1343 qv1342 qc1343 qc1342
def pairTotal5581473_16384 := pairTotal5589665_8192+pairTotal5581473_8192
theorem okpairTotal5581473_16384 : querySum sel valAt 5581473 16384=pairTotal5581473_16384 := pair_interval_join sel valAt 5581473 8192 8192 pairTotal5589665_8192 pairTotal5581473_8192 okpairTotal5589665_8192 okpairTotal5581473_8192
def pairTotal5565089_32768 := pairTotal5581473_16384+pairTotal5565089_16384
theorem okpairTotal5565089_32768 : querySum sel valAt 5565089 32768=pairTotal5565089_32768 := pair_interval_join sel valAt 5565089 16384 16384 pairTotal5581473_16384 pairTotal5565089_16384 okpairTotal5581473_16384 okpairTotal5565089_16384
def pairTotal5532321_65536 := pairTotal5565089_32768+pairTotal5532321_32768
theorem okpairTotal5532321_65536 : querySum sel valAt 5532321 65536=pairTotal5532321_65536 := pair_interval_join sel valAt 5532321 32768 32768 pairTotal5565089_32768 pairTotal5532321_32768 okpairTotal5565089_32768 okpairTotal5532321_32768
def pairTotal5466785_131072 := pairTotal5532321_65536+pairTotal5466785_65536
theorem okpairTotal5466785_131072 : querySum sel valAt 5466785 131072=pairTotal5466785_131072 := pair_interval_join sel valAt 5466785 65536 65536 pairTotal5532321_65536 pairTotal5466785_65536 okpairTotal5532321_65536 okpairTotal5466785_65536
def pairTotal5335713_262144 := pairTotal5466785_131072+pairTotal5335713_131072
theorem okpairTotal5335713_262144 : querySum sel valAt 5335713 262144=pairTotal5335713_262144 := pair_interval_join sel valAt 5335713 131072 131072 pairTotal5466785_131072 pairTotal5335713_131072 okpairTotal5466785_131072 okpairTotal5335713_131072
def pairTotal5597857_8192 := qv1345+qv1344
theorem okpairTotal5597857_8192 : querySum sel valAt 5597857 8192=pairTotal5597857_8192 := pair_interval_join sel valAt 5597857 4096 4096 qv1345 qv1344 qc1345 qc1344
def pairTotal5606049_8192 := qv1347+qv1346
theorem okpairTotal5606049_8192 : querySum sel valAt 5606049 8192=pairTotal5606049_8192 := pair_interval_join sel valAt 5606049 4096 4096 qv1347 qv1346 qc1347 qc1346
def pairTotal5597857_16384 := pairTotal5606049_8192+pairTotal5597857_8192
theorem okpairTotal5597857_16384 : querySum sel valAt 5597857 16384=pairTotal5597857_16384 := pair_interval_join sel valAt 5597857 8192 8192 pairTotal5606049_8192 pairTotal5597857_8192 okpairTotal5606049_8192 okpairTotal5597857_8192
def pairTotal5614241_8192 := qv1349+qv1348
theorem okpairTotal5614241_8192 : querySum sel valAt 5614241 8192=pairTotal5614241_8192 := pair_interval_join sel valAt 5614241 4096 4096 qv1349 qv1348 qc1349 qc1348
def pairTotal5622433_8192 := qv1351+qv1350
theorem okpairTotal5622433_8192 : querySum sel valAt 5622433 8192=pairTotal5622433_8192 := pair_interval_join sel valAt 5622433 4096 4096 qv1351 qv1350 qc1351 qc1350
def pairTotal5614241_16384 := pairTotal5622433_8192+pairTotal5614241_8192
theorem okpairTotal5614241_16384 : querySum sel valAt 5614241 16384=pairTotal5614241_16384 := pair_interval_join sel valAt 5614241 8192 8192 pairTotal5622433_8192 pairTotal5614241_8192 okpairTotal5622433_8192 okpairTotal5614241_8192
def pairTotal5597857_32768 := pairTotal5614241_16384+pairTotal5597857_16384
theorem okpairTotal5597857_32768 : querySum sel valAt 5597857 32768=pairTotal5597857_32768 := pair_interval_join sel valAt 5597857 16384 16384 pairTotal5614241_16384 pairTotal5597857_16384 okpairTotal5614241_16384 okpairTotal5597857_16384
def pairTotal5630625_8192 := qv1353+qv1352
theorem okpairTotal5630625_8192 : querySum sel valAt 5630625 8192=pairTotal5630625_8192 := pair_interval_join sel valAt 5630625 4096 4096 qv1353 qv1352 qc1353 qc1352
def pairTotal5638817_8192 := qv1355+qv1354
theorem okpairTotal5638817_8192 : querySum sel valAt 5638817 8192=pairTotal5638817_8192 := pair_interval_join sel valAt 5638817 4096 4096 qv1355 qv1354 qc1355 qc1354
def pairTotal5630625_16384 := pairTotal5638817_8192+pairTotal5630625_8192
theorem okpairTotal5630625_16384 : querySum sel valAt 5630625 16384=pairTotal5630625_16384 := pair_interval_join sel valAt 5630625 8192 8192 pairTotal5638817_8192 pairTotal5630625_8192 okpairTotal5638817_8192 okpairTotal5630625_8192
def pairTotal5647009_8192 := qv1357+qv1356
theorem okpairTotal5647009_8192 : querySum sel valAt 5647009 8192=pairTotal5647009_8192 := pair_interval_join sel valAt 5647009 4096 4096 qv1357 qv1356 qc1357 qc1356
def pairTotal5655201_8192 := qv1359+qv1358
theorem okpairTotal5655201_8192 : querySum sel valAt 5655201 8192=pairTotal5655201_8192 := pair_interval_join sel valAt 5655201 4096 4096 qv1359 qv1358 qc1359 qc1358
def pairTotal5647009_16384 := pairTotal5655201_8192+pairTotal5647009_8192
theorem okpairTotal5647009_16384 : querySum sel valAt 5647009 16384=pairTotal5647009_16384 := pair_interval_join sel valAt 5647009 8192 8192 pairTotal5655201_8192 pairTotal5647009_8192 okpairTotal5655201_8192 okpairTotal5647009_8192
def pairTotal5630625_32768 := pairTotal5647009_16384+pairTotal5630625_16384
theorem okpairTotal5630625_32768 : querySum sel valAt 5630625 32768=pairTotal5630625_32768 := pair_interval_join sel valAt 5630625 16384 16384 pairTotal5647009_16384 pairTotal5630625_16384 okpairTotal5647009_16384 okpairTotal5630625_16384
def pairTotal5597857_65536 := pairTotal5630625_32768+pairTotal5597857_32768
theorem okpairTotal5597857_65536 : querySum sel valAt 5597857 65536=pairTotal5597857_65536 := pair_interval_join sel valAt 5597857 32768 32768 pairTotal5630625_32768 pairTotal5597857_32768 okpairTotal5630625_32768 okpairTotal5597857_32768
def pairTotal5663393_8192 := qv1361+qv1360
theorem okpairTotal5663393_8192 : querySum sel valAt 5663393 8192=pairTotal5663393_8192 := pair_interval_join sel valAt 5663393 4096 4096 qv1361 qv1360 qc1361 qc1360
def pairTotal5671585_8192 := qv1363+qv1362
theorem okpairTotal5671585_8192 : querySum sel valAt 5671585 8192=pairTotal5671585_8192 := pair_interval_join sel valAt 5671585 4096 4096 qv1363 qv1362 qc1363 qc1362
def pairTotal5663393_16384 := pairTotal5671585_8192+pairTotal5663393_8192
theorem okpairTotal5663393_16384 : querySum sel valAt 5663393 16384=pairTotal5663393_16384 := pair_interval_join sel valAt 5663393 8192 8192 pairTotal5671585_8192 pairTotal5663393_8192 okpairTotal5671585_8192 okpairTotal5663393_8192
def pairTotal5679777_8192 := qv1365+qv1364
theorem okpairTotal5679777_8192 : querySum sel valAt 5679777 8192=pairTotal5679777_8192 := pair_interval_join sel valAt 5679777 4096 4096 qv1365 qv1364 qc1365 qc1364
def pairTotal5687969_8192 := qv1367+qv1366
theorem okpairTotal5687969_8192 : querySum sel valAt 5687969 8192=pairTotal5687969_8192 := pair_interval_join sel valAt 5687969 4096 4096 qv1367 qv1366 qc1367 qc1366
def pairTotal5679777_16384 := pairTotal5687969_8192+pairTotal5679777_8192
theorem okpairTotal5679777_16384 : querySum sel valAt 5679777 16384=pairTotal5679777_16384 := pair_interval_join sel valAt 5679777 8192 8192 pairTotal5687969_8192 pairTotal5679777_8192 okpairTotal5687969_8192 okpairTotal5679777_8192
def pairTotal5663393_32768 := pairTotal5679777_16384+pairTotal5663393_16384
theorem okpairTotal5663393_32768 : querySum sel valAt 5663393 32768=pairTotal5663393_32768 := pair_interval_join sel valAt 5663393 16384 16384 pairTotal5679777_16384 pairTotal5663393_16384 okpairTotal5679777_16384 okpairTotal5663393_16384
def pairTotal5696161_8192 := qv1369+qv1368
theorem okpairTotal5696161_8192 : querySum sel valAt 5696161 8192=pairTotal5696161_8192 := pair_interval_join sel valAt 5696161 4096 4096 qv1369 qv1368 qc1369 qc1368
def pairTotal5704353_8192 := qv1371+qv1370
theorem okpairTotal5704353_8192 : querySum sel valAt 5704353 8192=pairTotal5704353_8192 := pair_interval_join sel valAt 5704353 4096 4096 qv1371 qv1370 qc1371 qc1370
def pairTotal5696161_16384 := pairTotal5704353_8192+pairTotal5696161_8192
theorem okpairTotal5696161_16384 : querySum sel valAt 5696161 16384=pairTotal5696161_16384 := pair_interval_join sel valAt 5696161 8192 8192 pairTotal5704353_8192 pairTotal5696161_8192 okpairTotal5704353_8192 okpairTotal5696161_8192
def pairTotal5712545_8192 := qv1373+qv1372
theorem okpairTotal5712545_8192 : querySum sel valAt 5712545 8192=pairTotal5712545_8192 := pair_interval_join sel valAt 5712545 4096 4096 qv1373 qv1372 qc1373 qc1372
def pairTotal5720737_8192 := qv1375+qv1374
theorem okpairTotal5720737_8192 : querySum sel valAt 5720737 8192=pairTotal5720737_8192 := pair_interval_join sel valAt 5720737 4096 4096 qv1375 qv1374 qc1375 qc1374
def pairTotal5712545_16384 := pairTotal5720737_8192+pairTotal5712545_8192
theorem okpairTotal5712545_16384 : querySum sel valAt 5712545 16384=pairTotal5712545_16384 := pair_interval_join sel valAt 5712545 8192 8192 pairTotal5720737_8192 pairTotal5712545_8192 okpairTotal5720737_8192 okpairTotal5712545_8192
def pairTotal5696161_32768 := pairTotal5712545_16384+pairTotal5696161_16384
theorem okpairTotal5696161_32768 : querySum sel valAt 5696161 32768=pairTotal5696161_32768 := pair_interval_join sel valAt 5696161 16384 16384 pairTotal5712545_16384 pairTotal5696161_16384 okpairTotal5712545_16384 okpairTotal5696161_16384
def pairTotal5663393_65536 := pairTotal5696161_32768+pairTotal5663393_32768
theorem okpairTotal5663393_65536 : querySum sel valAt 5663393 65536=pairTotal5663393_65536 := pair_interval_join sel valAt 5663393 32768 32768 pairTotal5696161_32768 pairTotal5663393_32768 okpairTotal5696161_32768 okpairTotal5663393_32768
def pairTotal5597857_131072 := pairTotal5663393_65536+pairTotal5597857_65536
theorem okpairTotal5597857_131072 : querySum sel valAt 5597857 131072=pairTotal5597857_131072 := pair_interval_join sel valAt 5597857 65536 65536 pairTotal5663393_65536 pairTotal5597857_65536 okpairTotal5663393_65536 okpairTotal5597857_65536
def pairTotal5728929_8192 := qv1377+qv1376
theorem okpairTotal5728929_8192 : querySum sel valAt 5728929 8192=pairTotal5728929_8192 := pair_interval_join sel valAt 5728929 4096 4096 qv1377 qv1376 qc1377 qc1376
def pairTotal5737121_8192 := qv1379+qv1378
theorem okpairTotal5737121_8192 : querySum sel valAt 5737121 8192=pairTotal5737121_8192 := pair_interval_join sel valAt 5737121 4096 4096 qv1379 qv1378 qc1379 qc1378
def pairTotal5728929_16384 := pairTotal5737121_8192+pairTotal5728929_8192
theorem okpairTotal5728929_16384 : querySum sel valAt 5728929 16384=pairTotal5728929_16384 := pair_interval_join sel valAt 5728929 8192 8192 pairTotal5737121_8192 pairTotal5728929_8192 okpairTotal5737121_8192 okpairTotal5728929_8192
def pairTotal5745313_8192 := qv1381+qv1380
theorem okpairTotal5745313_8192 : querySum sel valAt 5745313 8192=pairTotal5745313_8192 := pair_interval_join sel valAt 5745313 4096 4096 qv1381 qv1380 qc1381 qc1380
def pairTotal5753505_8192 := qv1383+qv1382
theorem okpairTotal5753505_8192 : querySum sel valAt 5753505 8192=pairTotal5753505_8192 := pair_interval_join sel valAt 5753505 4096 4096 qv1383 qv1382 qc1383 qc1382
def pairTotal5745313_16384 := pairTotal5753505_8192+pairTotal5745313_8192
theorem okpairTotal5745313_16384 : querySum sel valAt 5745313 16384=pairTotal5745313_16384 := pair_interval_join sel valAt 5745313 8192 8192 pairTotal5753505_8192 pairTotal5745313_8192 okpairTotal5753505_8192 okpairTotal5745313_8192
def pairTotal5728929_32768 := pairTotal5745313_16384+pairTotal5728929_16384
theorem okpairTotal5728929_32768 : querySum sel valAt 5728929 32768=pairTotal5728929_32768 := pair_interval_join sel valAt 5728929 16384 16384 pairTotal5745313_16384 pairTotal5728929_16384 okpairTotal5745313_16384 okpairTotal5728929_16384
def pairTotal5761697_8192 := qv1385+qv1384
theorem okpairTotal5761697_8192 : querySum sel valAt 5761697 8192=pairTotal5761697_8192 := pair_interval_join sel valAt 5761697 4096 4096 qv1385 qv1384 qc1385 qc1384
def pairTotal5769889_8192 := qv1387+qv1386
theorem okpairTotal5769889_8192 : querySum sel valAt 5769889 8192=pairTotal5769889_8192 := pair_interval_join sel valAt 5769889 4096 4096 qv1387 qv1386 qc1387 qc1386
def pairTotal5761697_16384 := pairTotal5769889_8192+pairTotal5761697_8192
theorem okpairTotal5761697_16384 : querySum sel valAt 5761697 16384=pairTotal5761697_16384 := pair_interval_join sel valAt 5761697 8192 8192 pairTotal5769889_8192 pairTotal5761697_8192 okpairTotal5769889_8192 okpairTotal5761697_8192
def pairTotal5778081_8192 := qv1389+qv1388
theorem okpairTotal5778081_8192 : querySum sel valAt 5778081 8192=pairTotal5778081_8192 := pair_interval_join sel valAt 5778081 4096 4096 qv1389 qv1388 qc1389 qc1388
def pairTotal5786273_8192 := qv1391+qv1390
theorem okpairTotal5786273_8192 : querySum sel valAt 5786273 8192=pairTotal5786273_8192 := pair_interval_join sel valAt 5786273 4096 4096 qv1391 qv1390 qc1391 qc1390
def pairTotal5778081_16384 := pairTotal5786273_8192+pairTotal5778081_8192
theorem okpairTotal5778081_16384 : querySum sel valAt 5778081 16384=pairTotal5778081_16384 := pair_interval_join sel valAt 5778081 8192 8192 pairTotal5786273_8192 pairTotal5778081_8192 okpairTotal5786273_8192 okpairTotal5778081_8192
def pairTotal5761697_32768 := pairTotal5778081_16384+pairTotal5761697_16384
theorem okpairTotal5761697_32768 : querySum sel valAt 5761697 32768=pairTotal5761697_32768 := pair_interval_join sel valAt 5761697 16384 16384 pairTotal5778081_16384 pairTotal5761697_16384 okpairTotal5778081_16384 okpairTotal5761697_16384
def pairTotal5728929_65536 := pairTotal5761697_32768+pairTotal5728929_32768
theorem okpairTotal5728929_65536 : querySum sel valAt 5728929 65536=pairTotal5728929_65536 := pair_interval_join sel valAt 5728929 32768 32768 pairTotal5761697_32768 pairTotal5728929_32768 okpairTotal5761697_32768 okpairTotal5728929_32768
def pairTotal5794465_8192 := qv1393+qv1392
theorem okpairTotal5794465_8192 : querySum sel valAt 5794465 8192=pairTotal5794465_8192 := pair_interval_join sel valAt 5794465 4096 4096 qv1393 qv1392 qc1393 qc1392
def pairTotal5802657_8192 := qv1395+qv1394
theorem okpairTotal5802657_8192 : querySum sel valAt 5802657 8192=pairTotal5802657_8192 := pair_interval_join sel valAt 5802657 4096 4096 qv1395 qv1394 qc1395 qc1394
def pairTotal5794465_16384 := pairTotal5802657_8192+pairTotal5794465_8192
theorem okpairTotal5794465_16384 : querySum sel valAt 5794465 16384=pairTotal5794465_16384 := pair_interval_join sel valAt 5794465 8192 8192 pairTotal5802657_8192 pairTotal5794465_8192 okpairTotal5802657_8192 okpairTotal5794465_8192
def pairTotal5810849_8192 := qv1397+qv1396
theorem okpairTotal5810849_8192 : querySum sel valAt 5810849 8192=pairTotal5810849_8192 := pair_interval_join sel valAt 5810849 4096 4096 qv1397 qv1396 qc1397 qc1396
def pairTotal5819041_8192 := qv1399+qv1398
theorem okpairTotal5819041_8192 : querySum sel valAt 5819041 8192=pairTotal5819041_8192 := pair_interval_join sel valAt 5819041 4096 4096 qv1399 qv1398 qc1399 qc1398
def pairTotal5810849_16384 := pairTotal5819041_8192+pairTotal5810849_8192
theorem okpairTotal5810849_16384 : querySum sel valAt 5810849 16384=pairTotal5810849_16384 := pair_interval_join sel valAt 5810849 8192 8192 pairTotal5819041_8192 pairTotal5810849_8192 okpairTotal5819041_8192 okpairTotal5810849_8192
def pairTotal5794465_32768 := pairTotal5810849_16384+pairTotal5794465_16384
theorem okpairTotal5794465_32768 : querySum sel valAt 5794465 32768=pairTotal5794465_32768 := pair_interval_join sel valAt 5794465 16384 16384 pairTotal5810849_16384 pairTotal5794465_16384 okpairTotal5810849_16384 okpairTotal5794465_16384
def pairTotal5827233_8192 := qv1401+qv1400
theorem okpairTotal5827233_8192 : querySum sel valAt 5827233 8192=pairTotal5827233_8192 := pair_interval_join sel valAt 5827233 4096 4096 qv1401 qv1400 qc1401 qc1400
def pairTotal5835425_8192 := qv1403+qv1402
theorem okpairTotal5835425_8192 : querySum sel valAt 5835425 8192=pairTotal5835425_8192 := pair_interval_join sel valAt 5835425 4096 4096 qv1403 qv1402 qc1403 qc1402
def pairTotal5827233_16384 := pairTotal5835425_8192+pairTotal5827233_8192
theorem okpairTotal5827233_16384 : querySum sel valAt 5827233 16384=pairTotal5827233_16384 := pair_interval_join sel valAt 5827233 8192 8192 pairTotal5835425_8192 pairTotal5827233_8192 okpairTotal5835425_8192 okpairTotal5827233_8192
def pairTotal5843617_8192 := qv1405+qv1404
theorem okpairTotal5843617_8192 : querySum sel valAt 5843617 8192=pairTotal5843617_8192 := pair_interval_join sel valAt 5843617 4096 4096 qv1405 qv1404 qc1405 qc1404
def pairTotal5851809_8192 := qv1407+qv1406
theorem okpairTotal5851809_8192 : querySum sel valAt 5851809 8192=pairTotal5851809_8192 := pair_interval_join sel valAt 5851809 4096 4096 qv1407 qv1406 qc1407 qc1406
def pairTotal5843617_16384 := pairTotal5851809_8192+pairTotal5843617_8192
theorem okpairTotal5843617_16384 : querySum sel valAt 5843617 16384=pairTotal5843617_16384 := pair_interval_join sel valAt 5843617 8192 8192 pairTotal5851809_8192 pairTotal5843617_8192 okpairTotal5851809_8192 okpairTotal5843617_8192
def pairTotal5827233_32768 := pairTotal5843617_16384+pairTotal5827233_16384
theorem okpairTotal5827233_32768 : querySum sel valAt 5827233 32768=pairTotal5827233_32768 := pair_interval_join sel valAt 5827233 16384 16384 pairTotal5843617_16384 pairTotal5827233_16384 okpairTotal5843617_16384 okpairTotal5827233_16384
def pairTotal5794465_65536 := pairTotal5827233_32768+pairTotal5794465_32768
theorem okpairTotal5794465_65536 : querySum sel valAt 5794465 65536=pairTotal5794465_65536 := pair_interval_join sel valAt 5794465 32768 32768 pairTotal5827233_32768 pairTotal5794465_32768 okpairTotal5827233_32768 okpairTotal5794465_32768
def pairTotal5728929_131072 := pairTotal5794465_65536+pairTotal5728929_65536
theorem okpairTotal5728929_131072 : querySum sel valAt 5728929 131072=pairTotal5728929_131072 := pair_interval_join sel valAt 5728929 65536 65536 pairTotal5794465_65536 pairTotal5728929_65536 okpairTotal5794465_65536 okpairTotal5728929_65536
def pairTotal5597857_262144 := pairTotal5728929_131072+pairTotal5597857_131072
theorem okpairTotal5597857_262144 : querySum sel valAt 5597857 262144=pairTotal5597857_262144 := pair_interval_join sel valAt 5597857 131072 131072 pairTotal5728929_131072 pairTotal5597857_131072 okpairTotal5728929_131072 okpairTotal5597857_131072
def pairTotal5335713_524288 := pairTotal5597857_262144+pairTotal5335713_262144
theorem okpairTotal5335713_524288 : querySum sel valAt 5335713 524288=pairTotal5335713_524288 := pair_interval_join sel valAt 5335713 262144 262144 pairTotal5597857_262144 pairTotal5335713_262144 okpairTotal5597857_262144 okpairTotal5335713_262144
end FiroozCount.WordCert14
