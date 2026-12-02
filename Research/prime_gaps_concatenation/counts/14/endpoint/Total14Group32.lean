import PairGroups
import Word14Q32
import Word14Q33
import Word14Q34
import Word14Q35
import Word14Q36
import Word14Q37
import Word14Q38
import Word14Q39
import Word14Q40
import Word14Q41
import Word14Q42
import Word14Q43
import Word14Q44
import Word14Q45
import Word14Q46
import Word14Q47
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal1141409_8192 := qv257+qv256
theorem okpairTotal1141409_8192 : querySum sel valAt 1141409 8192=pairTotal1141409_8192 := pair_interval_join sel valAt 1141409 4096 4096 qv257 qv256 qc257 qc256
def pairTotal1149601_8192 := qv259+qv258
theorem okpairTotal1149601_8192 : querySum sel valAt 1149601 8192=pairTotal1149601_8192 := pair_interval_join sel valAt 1149601 4096 4096 qv259 qv258 qc259 qc258
def pairTotal1141409_16384 := pairTotal1149601_8192+pairTotal1141409_8192
theorem okpairTotal1141409_16384 : querySum sel valAt 1141409 16384=pairTotal1141409_16384 := pair_interval_join sel valAt 1141409 8192 8192 pairTotal1149601_8192 pairTotal1141409_8192 okpairTotal1149601_8192 okpairTotal1141409_8192
def pairTotal1157793_8192 := qv261+qv260
theorem okpairTotal1157793_8192 : querySum sel valAt 1157793 8192=pairTotal1157793_8192 := pair_interval_join sel valAt 1157793 4096 4096 qv261 qv260 qc261 qc260
def pairTotal1165985_8192 := qv263+qv262
theorem okpairTotal1165985_8192 : querySum sel valAt 1165985 8192=pairTotal1165985_8192 := pair_interval_join sel valAt 1165985 4096 4096 qv263 qv262 qc263 qc262
def pairTotal1157793_16384 := pairTotal1165985_8192+pairTotal1157793_8192
theorem okpairTotal1157793_16384 : querySum sel valAt 1157793 16384=pairTotal1157793_16384 := pair_interval_join sel valAt 1157793 8192 8192 pairTotal1165985_8192 pairTotal1157793_8192 okpairTotal1165985_8192 okpairTotal1157793_8192
def pairTotal1141409_32768 := pairTotal1157793_16384+pairTotal1141409_16384
theorem okpairTotal1141409_32768 : querySum sel valAt 1141409 32768=pairTotal1141409_32768 := pair_interval_join sel valAt 1141409 16384 16384 pairTotal1157793_16384 pairTotal1141409_16384 okpairTotal1157793_16384 okpairTotal1141409_16384
def pairTotal1174177_8192 := qv265+qv264
theorem okpairTotal1174177_8192 : querySum sel valAt 1174177 8192=pairTotal1174177_8192 := pair_interval_join sel valAt 1174177 4096 4096 qv265 qv264 qc265 qc264
def pairTotal1182369_8192 := qv267+qv266
theorem okpairTotal1182369_8192 : querySum sel valAt 1182369 8192=pairTotal1182369_8192 := pair_interval_join sel valAt 1182369 4096 4096 qv267 qv266 qc267 qc266
def pairTotal1174177_16384 := pairTotal1182369_8192+pairTotal1174177_8192
theorem okpairTotal1174177_16384 : querySum sel valAt 1174177 16384=pairTotal1174177_16384 := pair_interval_join sel valAt 1174177 8192 8192 pairTotal1182369_8192 pairTotal1174177_8192 okpairTotal1182369_8192 okpairTotal1174177_8192
def pairTotal1190561_8192 := qv269+qv268
theorem okpairTotal1190561_8192 : querySum sel valAt 1190561 8192=pairTotal1190561_8192 := pair_interval_join sel valAt 1190561 4096 4096 qv269 qv268 qc269 qc268
def pairTotal1198753_8192 := qv271+qv270
theorem okpairTotal1198753_8192 : querySum sel valAt 1198753 8192=pairTotal1198753_8192 := pair_interval_join sel valAt 1198753 4096 4096 qv271 qv270 qc271 qc270
def pairTotal1190561_16384 := pairTotal1198753_8192+pairTotal1190561_8192
theorem okpairTotal1190561_16384 : querySum sel valAt 1190561 16384=pairTotal1190561_16384 := pair_interval_join sel valAt 1190561 8192 8192 pairTotal1198753_8192 pairTotal1190561_8192 okpairTotal1198753_8192 okpairTotal1190561_8192
def pairTotal1174177_32768 := pairTotal1190561_16384+pairTotal1174177_16384
theorem okpairTotal1174177_32768 : querySum sel valAt 1174177 32768=pairTotal1174177_32768 := pair_interval_join sel valAt 1174177 16384 16384 pairTotal1190561_16384 pairTotal1174177_16384 okpairTotal1190561_16384 okpairTotal1174177_16384
def pairTotal1141409_65536 := pairTotal1174177_32768+pairTotal1141409_32768
theorem okpairTotal1141409_65536 : querySum sel valAt 1141409 65536=pairTotal1141409_65536 := pair_interval_join sel valAt 1141409 32768 32768 pairTotal1174177_32768 pairTotal1141409_32768 okpairTotal1174177_32768 okpairTotal1141409_32768
def pairTotal1206945_8192 := qv273+qv272
theorem okpairTotal1206945_8192 : querySum sel valAt 1206945 8192=pairTotal1206945_8192 := pair_interval_join sel valAt 1206945 4096 4096 qv273 qv272 qc273 qc272
def pairTotal1215137_8192 := qv275+qv274
theorem okpairTotal1215137_8192 : querySum sel valAt 1215137 8192=pairTotal1215137_8192 := pair_interval_join sel valAt 1215137 4096 4096 qv275 qv274 qc275 qc274
def pairTotal1206945_16384 := pairTotal1215137_8192+pairTotal1206945_8192
theorem okpairTotal1206945_16384 : querySum sel valAt 1206945 16384=pairTotal1206945_16384 := pair_interval_join sel valAt 1206945 8192 8192 pairTotal1215137_8192 pairTotal1206945_8192 okpairTotal1215137_8192 okpairTotal1206945_8192
def pairTotal1223329_8192 := qv277+qv276
theorem okpairTotal1223329_8192 : querySum sel valAt 1223329 8192=pairTotal1223329_8192 := pair_interval_join sel valAt 1223329 4096 4096 qv277 qv276 qc277 qc276
def pairTotal1231521_8192 := qv279+qv278
theorem okpairTotal1231521_8192 : querySum sel valAt 1231521 8192=pairTotal1231521_8192 := pair_interval_join sel valAt 1231521 4096 4096 qv279 qv278 qc279 qc278
def pairTotal1223329_16384 := pairTotal1231521_8192+pairTotal1223329_8192
theorem okpairTotal1223329_16384 : querySum sel valAt 1223329 16384=pairTotal1223329_16384 := pair_interval_join sel valAt 1223329 8192 8192 pairTotal1231521_8192 pairTotal1223329_8192 okpairTotal1231521_8192 okpairTotal1223329_8192
def pairTotal1206945_32768 := pairTotal1223329_16384+pairTotal1206945_16384
theorem okpairTotal1206945_32768 : querySum sel valAt 1206945 32768=pairTotal1206945_32768 := pair_interval_join sel valAt 1206945 16384 16384 pairTotal1223329_16384 pairTotal1206945_16384 okpairTotal1223329_16384 okpairTotal1206945_16384
def pairTotal1239713_8192 := qv281+qv280
theorem okpairTotal1239713_8192 : querySum sel valAt 1239713 8192=pairTotal1239713_8192 := pair_interval_join sel valAt 1239713 4096 4096 qv281 qv280 qc281 qc280
def pairTotal1247905_8192 := qv283+qv282
theorem okpairTotal1247905_8192 : querySum sel valAt 1247905 8192=pairTotal1247905_8192 := pair_interval_join sel valAt 1247905 4096 4096 qv283 qv282 qc283 qc282
def pairTotal1239713_16384 := pairTotal1247905_8192+pairTotal1239713_8192
theorem okpairTotal1239713_16384 : querySum sel valAt 1239713 16384=pairTotal1239713_16384 := pair_interval_join sel valAt 1239713 8192 8192 pairTotal1247905_8192 pairTotal1239713_8192 okpairTotal1247905_8192 okpairTotal1239713_8192
def pairTotal1256097_8192 := qv285+qv284
theorem okpairTotal1256097_8192 : querySum sel valAt 1256097 8192=pairTotal1256097_8192 := pair_interval_join sel valAt 1256097 4096 4096 qv285 qv284 qc285 qc284
def pairTotal1264289_8192 := qv287+qv286
theorem okpairTotal1264289_8192 : querySum sel valAt 1264289 8192=pairTotal1264289_8192 := pair_interval_join sel valAt 1264289 4096 4096 qv287 qv286 qc287 qc286
def pairTotal1256097_16384 := pairTotal1264289_8192+pairTotal1256097_8192
theorem okpairTotal1256097_16384 : querySum sel valAt 1256097 16384=pairTotal1256097_16384 := pair_interval_join sel valAt 1256097 8192 8192 pairTotal1264289_8192 pairTotal1256097_8192 okpairTotal1264289_8192 okpairTotal1256097_8192
def pairTotal1239713_32768 := pairTotal1256097_16384+pairTotal1239713_16384
theorem okpairTotal1239713_32768 : querySum sel valAt 1239713 32768=pairTotal1239713_32768 := pair_interval_join sel valAt 1239713 16384 16384 pairTotal1256097_16384 pairTotal1239713_16384 okpairTotal1256097_16384 okpairTotal1239713_16384
def pairTotal1206945_65536 := pairTotal1239713_32768+pairTotal1206945_32768
theorem okpairTotal1206945_65536 : querySum sel valAt 1206945 65536=pairTotal1206945_65536 := pair_interval_join sel valAt 1206945 32768 32768 pairTotal1239713_32768 pairTotal1206945_32768 okpairTotal1239713_32768 okpairTotal1206945_32768
def pairTotal1141409_131072 := pairTotal1206945_65536+pairTotal1141409_65536
theorem okpairTotal1141409_131072 : querySum sel valAt 1141409 131072=pairTotal1141409_131072 := pair_interval_join sel valAt 1141409 65536 65536 pairTotal1206945_65536 pairTotal1141409_65536 okpairTotal1206945_65536 okpairTotal1141409_65536
def pairTotal1272481_8192 := qv289+qv288
theorem okpairTotal1272481_8192 : querySum sel valAt 1272481 8192=pairTotal1272481_8192 := pair_interval_join sel valAt 1272481 4096 4096 qv289 qv288 qc289 qc288
def pairTotal1280673_8192 := qv291+qv290
theorem okpairTotal1280673_8192 : querySum sel valAt 1280673 8192=pairTotal1280673_8192 := pair_interval_join sel valAt 1280673 4096 4096 qv291 qv290 qc291 qc290
def pairTotal1272481_16384 := pairTotal1280673_8192+pairTotal1272481_8192
theorem okpairTotal1272481_16384 : querySum sel valAt 1272481 16384=pairTotal1272481_16384 := pair_interval_join sel valAt 1272481 8192 8192 pairTotal1280673_8192 pairTotal1272481_8192 okpairTotal1280673_8192 okpairTotal1272481_8192
def pairTotal1288865_8192 := qv293+qv292
theorem okpairTotal1288865_8192 : querySum sel valAt 1288865 8192=pairTotal1288865_8192 := pair_interval_join sel valAt 1288865 4096 4096 qv293 qv292 qc293 qc292
def pairTotal1297057_8192 := qv295+qv294
theorem okpairTotal1297057_8192 : querySum sel valAt 1297057 8192=pairTotal1297057_8192 := pair_interval_join sel valAt 1297057 4096 4096 qv295 qv294 qc295 qc294
def pairTotal1288865_16384 := pairTotal1297057_8192+pairTotal1288865_8192
theorem okpairTotal1288865_16384 : querySum sel valAt 1288865 16384=pairTotal1288865_16384 := pair_interval_join sel valAt 1288865 8192 8192 pairTotal1297057_8192 pairTotal1288865_8192 okpairTotal1297057_8192 okpairTotal1288865_8192
def pairTotal1272481_32768 := pairTotal1288865_16384+pairTotal1272481_16384
theorem okpairTotal1272481_32768 : querySum sel valAt 1272481 32768=pairTotal1272481_32768 := pair_interval_join sel valAt 1272481 16384 16384 pairTotal1288865_16384 pairTotal1272481_16384 okpairTotal1288865_16384 okpairTotal1272481_16384
def pairTotal1305249_8192 := qv297+qv296
theorem okpairTotal1305249_8192 : querySum sel valAt 1305249 8192=pairTotal1305249_8192 := pair_interval_join sel valAt 1305249 4096 4096 qv297 qv296 qc297 qc296
def pairTotal1313441_8192 := qv299+qv298
theorem okpairTotal1313441_8192 : querySum sel valAt 1313441 8192=pairTotal1313441_8192 := pair_interval_join sel valAt 1313441 4096 4096 qv299 qv298 qc299 qc298
def pairTotal1305249_16384 := pairTotal1313441_8192+pairTotal1305249_8192
theorem okpairTotal1305249_16384 : querySum sel valAt 1305249 16384=pairTotal1305249_16384 := pair_interval_join sel valAt 1305249 8192 8192 pairTotal1313441_8192 pairTotal1305249_8192 okpairTotal1313441_8192 okpairTotal1305249_8192
def pairTotal1321633_8192 := qv301+qv300
theorem okpairTotal1321633_8192 : querySum sel valAt 1321633 8192=pairTotal1321633_8192 := pair_interval_join sel valAt 1321633 4096 4096 qv301 qv300 qc301 qc300
def pairTotal1329825_8192 := qv303+qv302
theorem okpairTotal1329825_8192 : querySum sel valAt 1329825 8192=pairTotal1329825_8192 := pair_interval_join sel valAt 1329825 4096 4096 qv303 qv302 qc303 qc302
def pairTotal1321633_16384 := pairTotal1329825_8192+pairTotal1321633_8192
theorem okpairTotal1321633_16384 : querySum sel valAt 1321633 16384=pairTotal1321633_16384 := pair_interval_join sel valAt 1321633 8192 8192 pairTotal1329825_8192 pairTotal1321633_8192 okpairTotal1329825_8192 okpairTotal1321633_8192
def pairTotal1305249_32768 := pairTotal1321633_16384+pairTotal1305249_16384
theorem okpairTotal1305249_32768 : querySum sel valAt 1305249 32768=pairTotal1305249_32768 := pair_interval_join sel valAt 1305249 16384 16384 pairTotal1321633_16384 pairTotal1305249_16384 okpairTotal1321633_16384 okpairTotal1305249_16384
def pairTotal1272481_65536 := pairTotal1305249_32768+pairTotal1272481_32768
theorem okpairTotal1272481_65536 : querySum sel valAt 1272481 65536=pairTotal1272481_65536 := pair_interval_join sel valAt 1272481 32768 32768 pairTotal1305249_32768 pairTotal1272481_32768 okpairTotal1305249_32768 okpairTotal1272481_32768
def pairTotal1338017_8192 := qv305+qv304
theorem okpairTotal1338017_8192 : querySum sel valAt 1338017 8192=pairTotal1338017_8192 := pair_interval_join sel valAt 1338017 4096 4096 qv305 qv304 qc305 qc304
def pairTotal1346209_8192 := qv307+qv306
theorem okpairTotal1346209_8192 : querySum sel valAt 1346209 8192=pairTotal1346209_8192 := pair_interval_join sel valAt 1346209 4096 4096 qv307 qv306 qc307 qc306
def pairTotal1338017_16384 := pairTotal1346209_8192+pairTotal1338017_8192
theorem okpairTotal1338017_16384 : querySum sel valAt 1338017 16384=pairTotal1338017_16384 := pair_interval_join sel valAt 1338017 8192 8192 pairTotal1346209_8192 pairTotal1338017_8192 okpairTotal1346209_8192 okpairTotal1338017_8192
def pairTotal1354401_8192 := qv309+qv308
theorem okpairTotal1354401_8192 : querySum sel valAt 1354401 8192=pairTotal1354401_8192 := pair_interval_join sel valAt 1354401 4096 4096 qv309 qv308 qc309 qc308
def pairTotal1362593_8192 := qv311+qv310
theorem okpairTotal1362593_8192 : querySum sel valAt 1362593 8192=pairTotal1362593_8192 := pair_interval_join sel valAt 1362593 4096 4096 qv311 qv310 qc311 qc310
def pairTotal1354401_16384 := pairTotal1362593_8192+pairTotal1354401_8192
theorem okpairTotal1354401_16384 : querySum sel valAt 1354401 16384=pairTotal1354401_16384 := pair_interval_join sel valAt 1354401 8192 8192 pairTotal1362593_8192 pairTotal1354401_8192 okpairTotal1362593_8192 okpairTotal1354401_8192
def pairTotal1338017_32768 := pairTotal1354401_16384+pairTotal1338017_16384
theorem okpairTotal1338017_32768 : querySum sel valAt 1338017 32768=pairTotal1338017_32768 := pair_interval_join sel valAt 1338017 16384 16384 pairTotal1354401_16384 pairTotal1338017_16384 okpairTotal1354401_16384 okpairTotal1338017_16384
def pairTotal1370785_8192 := qv313+qv312
theorem okpairTotal1370785_8192 : querySum sel valAt 1370785 8192=pairTotal1370785_8192 := pair_interval_join sel valAt 1370785 4096 4096 qv313 qv312 qc313 qc312
def pairTotal1378977_8192 := qv315+qv314
theorem okpairTotal1378977_8192 : querySum sel valAt 1378977 8192=pairTotal1378977_8192 := pair_interval_join sel valAt 1378977 4096 4096 qv315 qv314 qc315 qc314
def pairTotal1370785_16384 := pairTotal1378977_8192+pairTotal1370785_8192
theorem okpairTotal1370785_16384 : querySum sel valAt 1370785 16384=pairTotal1370785_16384 := pair_interval_join sel valAt 1370785 8192 8192 pairTotal1378977_8192 pairTotal1370785_8192 okpairTotal1378977_8192 okpairTotal1370785_8192
def pairTotal1387169_8192 := qv317+qv316
theorem okpairTotal1387169_8192 : querySum sel valAt 1387169 8192=pairTotal1387169_8192 := pair_interval_join sel valAt 1387169 4096 4096 qv317 qv316 qc317 qc316
def pairTotal1395361_8192 := qv319+qv318
theorem okpairTotal1395361_8192 : querySum sel valAt 1395361 8192=pairTotal1395361_8192 := pair_interval_join sel valAt 1395361 4096 4096 qv319 qv318 qc319 qc318
def pairTotal1387169_16384 := pairTotal1395361_8192+pairTotal1387169_8192
theorem okpairTotal1387169_16384 : querySum sel valAt 1387169 16384=pairTotal1387169_16384 := pair_interval_join sel valAt 1387169 8192 8192 pairTotal1395361_8192 pairTotal1387169_8192 okpairTotal1395361_8192 okpairTotal1387169_8192
def pairTotal1370785_32768 := pairTotal1387169_16384+pairTotal1370785_16384
theorem okpairTotal1370785_32768 : querySum sel valAt 1370785 32768=pairTotal1370785_32768 := pair_interval_join sel valAt 1370785 16384 16384 pairTotal1387169_16384 pairTotal1370785_16384 okpairTotal1387169_16384 okpairTotal1370785_16384
def pairTotal1338017_65536 := pairTotal1370785_32768+pairTotal1338017_32768
theorem okpairTotal1338017_65536 : querySum sel valAt 1338017 65536=pairTotal1338017_65536 := pair_interval_join sel valAt 1338017 32768 32768 pairTotal1370785_32768 pairTotal1338017_32768 okpairTotal1370785_32768 okpairTotal1338017_32768
def pairTotal1272481_131072 := pairTotal1338017_65536+pairTotal1272481_65536
theorem okpairTotal1272481_131072 : querySum sel valAt 1272481 131072=pairTotal1272481_131072 := pair_interval_join sel valAt 1272481 65536 65536 pairTotal1338017_65536 pairTotal1272481_65536 okpairTotal1338017_65536 okpairTotal1272481_65536
def pairTotal1141409_262144 := pairTotal1272481_131072+pairTotal1141409_131072
theorem okpairTotal1141409_262144 : querySum sel valAt 1141409 262144=pairTotal1141409_262144 := pair_interval_join sel valAt 1141409 131072 131072 pairTotal1272481_131072 pairTotal1141409_131072 okpairTotal1272481_131072 okpairTotal1141409_131072
def pairTotal1403553_8192 := qv321+qv320
theorem okpairTotal1403553_8192 : querySum sel valAt 1403553 8192=pairTotal1403553_8192 := pair_interval_join sel valAt 1403553 4096 4096 qv321 qv320 qc321 qc320
def pairTotal1411745_8192 := qv323+qv322
theorem okpairTotal1411745_8192 : querySum sel valAt 1411745 8192=pairTotal1411745_8192 := pair_interval_join sel valAt 1411745 4096 4096 qv323 qv322 qc323 qc322
def pairTotal1403553_16384 := pairTotal1411745_8192+pairTotal1403553_8192
theorem okpairTotal1403553_16384 : querySum sel valAt 1403553 16384=pairTotal1403553_16384 := pair_interval_join sel valAt 1403553 8192 8192 pairTotal1411745_8192 pairTotal1403553_8192 okpairTotal1411745_8192 okpairTotal1403553_8192
def pairTotal1419937_8192 := qv325+qv324
theorem okpairTotal1419937_8192 : querySum sel valAt 1419937 8192=pairTotal1419937_8192 := pair_interval_join sel valAt 1419937 4096 4096 qv325 qv324 qc325 qc324
def pairTotal1428129_8192 := qv327+qv326
theorem okpairTotal1428129_8192 : querySum sel valAt 1428129 8192=pairTotal1428129_8192 := pair_interval_join sel valAt 1428129 4096 4096 qv327 qv326 qc327 qc326
def pairTotal1419937_16384 := pairTotal1428129_8192+pairTotal1419937_8192
theorem okpairTotal1419937_16384 : querySum sel valAt 1419937 16384=pairTotal1419937_16384 := pair_interval_join sel valAt 1419937 8192 8192 pairTotal1428129_8192 pairTotal1419937_8192 okpairTotal1428129_8192 okpairTotal1419937_8192
def pairTotal1403553_32768 := pairTotal1419937_16384+pairTotal1403553_16384
theorem okpairTotal1403553_32768 : querySum sel valAt 1403553 32768=pairTotal1403553_32768 := pair_interval_join sel valAt 1403553 16384 16384 pairTotal1419937_16384 pairTotal1403553_16384 okpairTotal1419937_16384 okpairTotal1403553_16384
def pairTotal1436321_8192 := qv329+qv328
theorem okpairTotal1436321_8192 : querySum sel valAt 1436321 8192=pairTotal1436321_8192 := pair_interval_join sel valAt 1436321 4096 4096 qv329 qv328 qc329 qc328
def pairTotal1444513_8192 := qv331+qv330
theorem okpairTotal1444513_8192 : querySum sel valAt 1444513 8192=pairTotal1444513_8192 := pair_interval_join sel valAt 1444513 4096 4096 qv331 qv330 qc331 qc330
def pairTotal1436321_16384 := pairTotal1444513_8192+pairTotal1436321_8192
theorem okpairTotal1436321_16384 : querySum sel valAt 1436321 16384=pairTotal1436321_16384 := pair_interval_join sel valAt 1436321 8192 8192 pairTotal1444513_8192 pairTotal1436321_8192 okpairTotal1444513_8192 okpairTotal1436321_8192
def pairTotal1452705_8192 := qv333+qv332
theorem okpairTotal1452705_8192 : querySum sel valAt 1452705 8192=pairTotal1452705_8192 := pair_interval_join sel valAt 1452705 4096 4096 qv333 qv332 qc333 qc332
def pairTotal1460897_8192 := qv335+qv334
theorem okpairTotal1460897_8192 : querySum sel valAt 1460897 8192=pairTotal1460897_8192 := pair_interval_join sel valAt 1460897 4096 4096 qv335 qv334 qc335 qc334
def pairTotal1452705_16384 := pairTotal1460897_8192+pairTotal1452705_8192
theorem okpairTotal1452705_16384 : querySum sel valAt 1452705 16384=pairTotal1452705_16384 := pair_interval_join sel valAt 1452705 8192 8192 pairTotal1460897_8192 pairTotal1452705_8192 okpairTotal1460897_8192 okpairTotal1452705_8192
def pairTotal1436321_32768 := pairTotal1452705_16384+pairTotal1436321_16384
theorem okpairTotal1436321_32768 : querySum sel valAt 1436321 32768=pairTotal1436321_32768 := pair_interval_join sel valAt 1436321 16384 16384 pairTotal1452705_16384 pairTotal1436321_16384 okpairTotal1452705_16384 okpairTotal1436321_16384
def pairTotal1403553_65536 := pairTotal1436321_32768+pairTotal1403553_32768
theorem okpairTotal1403553_65536 : querySum sel valAt 1403553 65536=pairTotal1403553_65536 := pair_interval_join sel valAt 1403553 32768 32768 pairTotal1436321_32768 pairTotal1403553_32768 okpairTotal1436321_32768 okpairTotal1403553_32768
def pairTotal1469089_8192 := qv337+qv336
theorem okpairTotal1469089_8192 : querySum sel valAt 1469089 8192=pairTotal1469089_8192 := pair_interval_join sel valAt 1469089 4096 4096 qv337 qv336 qc337 qc336
def pairTotal1477281_8192 := qv339+qv338
theorem okpairTotal1477281_8192 : querySum sel valAt 1477281 8192=pairTotal1477281_8192 := pair_interval_join sel valAt 1477281 4096 4096 qv339 qv338 qc339 qc338
def pairTotal1469089_16384 := pairTotal1477281_8192+pairTotal1469089_8192
theorem okpairTotal1469089_16384 : querySum sel valAt 1469089 16384=pairTotal1469089_16384 := pair_interval_join sel valAt 1469089 8192 8192 pairTotal1477281_8192 pairTotal1469089_8192 okpairTotal1477281_8192 okpairTotal1469089_8192
def pairTotal1485473_8192 := qv341+qv340
theorem okpairTotal1485473_8192 : querySum sel valAt 1485473 8192=pairTotal1485473_8192 := pair_interval_join sel valAt 1485473 4096 4096 qv341 qv340 qc341 qc340
def pairTotal1493665_8192 := qv343+qv342
theorem okpairTotal1493665_8192 : querySum sel valAt 1493665 8192=pairTotal1493665_8192 := pair_interval_join sel valAt 1493665 4096 4096 qv343 qv342 qc343 qc342
def pairTotal1485473_16384 := pairTotal1493665_8192+pairTotal1485473_8192
theorem okpairTotal1485473_16384 : querySum sel valAt 1485473 16384=pairTotal1485473_16384 := pair_interval_join sel valAt 1485473 8192 8192 pairTotal1493665_8192 pairTotal1485473_8192 okpairTotal1493665_8192 okpairTotal1485473_8192
def pairTotal1469089_32768 := pairTotal1485473_16384+pairTotal1469089_16384
theorem okpairTotal1469089_32768 : querySum sel valAt 1469089 32768=pairTotal1469089_32768 := pair_interval_join sel valAt 1469089 16384 16384 pairTotal1485473_16384 pairTotal1469089_16384 okpairTotal1485473_16384 okpairTotal1469089_16384
def pairTotal1501857_8192 := qv345+qv344
theorem okpairTotal1501857_8192 : querySum sel valAt 1501857 8192=pairTotal1501857_8192 := pair_interval_join sel valAt 1501857 4096 4096 qv345 qv344 qc345 qc344
def pairTotal1510049_8192 := qv347+qv346
theorem okpairTotal1510049_8192 : querySum sel valAt 1510049 8192=pairTotal1510049_8192 := pair_interval_join sel valAt 1510049 4096 4096 qv347 qv346 qc347 qc346
def pairTotal1501857_16384 := pairTotal1510049_8192+pairTotal1501857_8192
theorem okpairTotal1501857_16384 : querySum sel valAt 1501857 16384=pairTotal1501857_16384 := pair_interval_join sel valAt 1501857 8192 8192 pairTotal1510049_8192 pairTotal1501857_8192 okpairTotal1510049_8192 okpairTotal1501857_8192
def pairTotal1518241_8192 := qv349+qv348
theorem okpairTotal1518241_8192 : querySum sel valAt 1518241 8192=pairTotal1518241_8192 := pair_interval_join sel valAt 1518241 4096 4096 qv349 qv348 qc349 qc348
def pairTotal1526433_8192 := qv351+qv350
theorem okpairTotal1526433_8192 : querySum sel valAt 1526433 8192=pairTotal1526433_8192 := pair_interval_join sel valAt 1526433 4096 4096 qv351 qv350 qc351 qc350
def pairTotal1518241_16384 := pairTotal1526433_8192+pairTotal1518241_8192
theorem okpairTotal1518241_16384 : querySum sel valAt 1518241 16384=pairTotal1518241_16384 := pair_interval_join sel valAt 1518241 8192 8192 pairTotal1526433_8192 pairTotal1518241_8192 okpairTotal1526433_8192 okpairTotal1518241_8192
def pairTotal1501857_32768 := pairTotal1518241_16384+pairTotal1501857_16384
theorem okpairTotal1501857_32768 : querySum sel valAt 1501857 32768=pairTotal1501857_32768 := pair_interval_join sel valAt 1501857 16384 16384 pairTotal1518241_16384 pairTotal1501857_16384 okpairTotal1518241_16384 okpairTotal1501857_16384
def pairTotal1469089_65536 := pairTotal1501857_32768+pairTotal1469089_32768
theorem okpairTotal1469089_65536 : querySum sel valAt 1469089 65536=pairTotal1469089_65536 := pair_interval_join sel valAt 1469089 32768 32768 pairTotal1501857_32768 pairTotal1469089_32768 okpairTotal1501857_32768 okpairTotal1469089_32768
def pairTotal1403553_131072 := pairTotal1469089_65536+pairTotal1403553_65536
theorem okpairTotal1403553_131072 : querySum sel valAt 1403553 131072=pairTotal1403553_131072 := pair_interval_join sel valAt 1403553 65536 65536 pairTotal1469089_65536 pairTotal1403553_65536 okpairTotal1469089_65536 okpairTotal1403553_65536
def pairTotal1534625_8192 := qv353+qv352
theorem okpairTotal1534625_8192 : querySum sel valAt 1534625 8192=pairTotal1534625_8192 := pair_interval_join sel valAt 1534625 4096 4096 qv353 qv352 qc353 qc352
def pairTotal1542817_8192 := qv355+qv354
theorem okpairTotal1542817_8192 : querySum sel valAt 1542817 8192=pairTotal1542817_8192 := pair_interval_join sel valAt 1542817 4096 4096 qv355 qv354 qc355 qc354
def pairTotal1534625_16384 := pairTotal1542817_8192+pairTotal1534625_8192
theorem okpairTotal1534625_16384 : querySum sel valAt 1534625 16384=pairTotal1534625_16384 := pair_interval_join sel valAt 1534625 8192 8192 pairTotal1542817_8192 pairTotal1534625_8192 okpairTotal1542817_8192 okpairTotal1534625_8192
def pairTotal1551009_8192 := qv357+qv356
theorem okpairTotal1551009_8192 : querySum sel valAt 1551009 8192=pairTotal1551009_8192 := pair_interval_join sel valAt 1551009 4096 4096 qv357 qv356 qc357 qc356
def pairTotal1559201_8192 := qv359+qv358
theorem okpairTotal1559201_8192 : querySum sel valAt 1559201 8192=pairTotal1559201_8192 := pair_interval_join sel valAt 1559201 4096 4096 qv359 qv358 qc359 qc358
def pairTotal1551009_16384 := pairTotal1559201_8192+pairTotal1551009_8192
theorem okpairTotal1551009_16384 : querySum sel valAt 1551009 16384=pairTotal1551009_16384 := pair_interval_join sel valAt 1551009 8192 8192 pairTotal1559201_8192 pairTotal1551009_8192 okpairTotal1559201_8192 okpairTotal1551009_8192
def pairTotal1534625_32768 := pairTotal1551009_16384+pairTotal1534625_16384
theorem okpairTotal1534625_32768 : querySum sel valAt 1534625 32768=pairTotal1534625_32768 := pair_interval_join sel valAt 1534625 16384 16384 pairTotal1551009_16384 pairTotal1534625_16384 okpairTotal1551009_16384 okpairTotal1534625_16384
def pairTotal1567393_8192 := qv361+qv360
theorem okpairTotal1567393_8192 : querySum sel valAt 1567393 8192=pairTotal1567393_8192 := pair_interval_join sel valAt 1567393 4096 4096 qv361 qv360 qc361 qc360
def pairTotal1575585_8192 := qv363+qv362
theorem okpairTotal1575585_8192 : querySum sel valAt 1575585 8192=pairTotal1575585_8192 := pair_interval_join sel valAt 1575585 4096 4096 qv363 qv362 qc363 qc362
def pairTotal1567393_16384 := pairTotal1575585_8192+pairTotal1567393_8192
theorem okpairTotal1567393_16384 : querySum sel valAt 1567393 16384=pairTotal1567393_16384 := pair_interval_join sel valAt 1567393 8192 8192 pairTotal1575585_8192 pairTotal1567393_8192 okpairTotal1575585_8192 okpairTotal1567393_8192
def pairTotal1583777_8192 := qv365+qv364
theorem okpairTotal1583777_8192 : querySum sel valAt 1583777 8192=pairTotal1583777_8192 := pair_interval_join sel valAt 1583777 4096 4096 qv365 qv364 qc365 qc364
def pairTotal1591969_8192 := qv367+qv366
theorem okpairTotal1591969_8192 : querySum sel valAt 1591969 8192=pairTotal1591969_8192 := pair_interval_join sel valAt 1591969 4096 4096 qv367 qv366 qc367 qc366
def pairTotal1583777_16384 := pairTotal1591969_8192+pairTotal1583777_8192
theorem okpairTotal1583777_16384 : querySum sel valAt 1583777 16384=pairTotal1583777_16384 := pair_interval_join sel valAt 1583777 8192 8192 pairTotal1591969_8192 pairTotal1583777_8192 okpairTotal1591969_8192 okpairTotal1583777_8192
def pairTotal1567393_32768 := pairTotal1583777_16384+pairTotal1567393_16384
theorem okpairTotal1567393_32768 : querySum sel valAt 1567393 32768=pairTotal1567393_32768 := pair_interval_join sel valAt 1567393 16384 16384 pairTotal1583777_16384 pairTotal1567393_16384 okpairTotal1583777_16384 okpairTotal1567393_16384
def pairTotal1534625_65536 := pairTotal1567393_32768+pairTotal1534625_32768
theorem okpairTotal1534625_65536 : querySum sel valAt 1534625 65536=pairTotal1534625_65536 := pair_interval_join sel valAt 1534625 32768 32768 pairTotal1567393_32768 pairTotal1534625_32768 okpairTotal1567393_32768 okpairTotal1534625_32768
def pairTotal1600161_8192 := qv369+qv368
theorem okpairTotal1600161_8192 : querySum sel valAt 1600161 8192=pairTotal1600161_8192 := pair_interval_join sel valAt 1600161 4096 4096 qv369 qv368 qc369 qc368
def pairTotal1608353_8192 := qv371+qv370
theorem okpairTotal1608353_8192 : querySum sel valAt 1608353 8192=pairTotal1608353_8192 := pair_interval_join sel valAt 1608353 4096 4096 qv371 qv370 qc371 qc370
def pairTotal1600161_16384 := pairTotal1608353_8192+pairTotal1600161_8192
theorem okpairTotal1600161_16384 : querySum sel valAt 1600161 16384=pairTotal1600161_16384 := pair_interval_join sel valAt 1600161 8192 8192 pairTotal1608353_8192 pairTotal1600161_8192 okpairTotal1608353_8192 okpairTotal1600161_8192
def pairTotal1616545_8192 := qv373+qv372
theorem okpairTotal1616545_8192 : querySum sel valAt 1616545 8192=pairTotal1616545_8192 := pair_interval_join sel valAt 1616545 4096 4096 qv373 qv372 qc373 qc372
def pairTotal1624737_8192 := qv375+qv374
theorem okpairTotal1624737_8192 : querySum sel valAt 1624737 8192=pairTotal1624737_8192 := pair_interval_join sel valAt 1624737 4096 4096 qv375 qv374 qc375 qc374
def pairTotal1616545_16384 := pairTotal1624737_8192+pairTotal1616545_8192
theorem okpairTotal1616545_16384 : querySum sel valAt 1616545 16384=pairTotal1616545_16384 := pair_interval_join sel valAt 1616545 8192 8192 pairTotal1624737_8192 pairTotal1616545_8192 okpairTotal1624737_8192 okpairTotal1616545_8192
def pairTotal1600161_32768 := pairTotal1616545_16384+pairTotal1600161_16384
theorem okpairTotal1600161_32768 : querySum sel valAt 1600161 32768=pairTotal1600161_32768 := pair_interval_join sel valAt 1600161 16384 16384 pairTotal1616545_16384 pairTotal1600161_16384 okpairTotal1616545_16384 okpairTotal1600161_16384
def pairTotal1632929_8192 := qv377+qv376
theorem okpairTotal1632929_8192 : querySum sel valAt 1632929 8192=pairTotal1632929_8192 := pair_interval_join sel valAt 1632929 4096 4096 qv377 qv376 qc377 qc376
def pairTotal1641121_8192 := qv379+qv378
theorem okpairTotal1641121_8192 : querySum sel valAt 1641121 8192=pairTotal1641121_8192 := pair_interval_join sel valAt 1641121 4096 4096 qv379 qv378 qc379 qc378
def pairTotal1632929_16384 := pairTotal1641121_8192+pairTotal1632929_8192
theorem okpairTotal1632929_16384 : querySum sel valAt 1632929 16384=pairTotal1632929_16384 := pair_interval_join sel valAt 1632929 8192 8192 pairTotal1641121_8192 pairTotal1632929_8192 okpairTotal1641121_8192 okpairTotal1632929_8192
def pairTotal1649313_8192 := qv381+qv380
theorem okpairTotal1649313_8192 : querySum sel valAt 1649313 8192=pairTotal1649313_8192 := pair_interval_join sel valAt 1649313 4096 4096 qv381 qv380 qc381 qc380
def pairTotal1657505_8192 := qv383+qv382
theorem okpairTotal1657505_8192 : querySum sel valAt 1657505 8192=pairTotal1657505_8192 := pair_interval_join sel valAt 1657505 4096 4096 qv383 qv382 qc383 qc382
def pairTotal1649313_16384 := pairTotal1657505_8192+pairTotal1649313_8192
theorem okpairTotal1649313_16384 : querySum sel valAt 1649313 16384=pairTotal1649313_16384 := pair_interval_join sel valAt 1649313 8192 8192 pairTotal1657505_8192 pairTotal1649313_8192 okpairTotal1657505_8192 okpairTotal1649313_8192
def pairTotal1632929_32768 := pairTotal1649313_16384+pairTotal1632929_16384
theorem okpairTotal1632929_32768 : querySum sel valAt 1632929 32768=pairTotal1632929_32768 := pair_interval_join sel valAt 1632929 16384 16384 pairTotal1649313_16384 pairTotal1632929_16384 okpairTotal1649313_16384 okpairTotal1632929_16384
def pairTotal1600161_65536 := pairTotal1632929_32768+pairTotal1600161_32768
theorem okpairTotal1600161_65536 : querySum sel valAt 1600161 65536=pairTotal1600161_65536 := pair_interval_join sel valAt 1600161 32768 32768 pairTotal1632929_32768 pairTotal1600161_32768 okpairTotal1632929_32768 okpairTotal1600161_32768
def pairTotal1534625_131072 := pairTotal1600161_65536+pairTotal1534625_65536
theorem okpairTotal1534625_131072 : querySum sel valAt 1534625 131072=pairTotal1534625_131072 := pair_interval_join sel valAt 1534625 65536 65536 pairTotal1600161_65536 pairTotal1534625_65536 okpairTotal1600161_65536 okpairTotal1534625_65536
def pairTotal1403553_262144 := pairTotal1534625_131072+pairTotal1403553_131072
theorem okpairTotal1403553_262144 : querySum sel valAt 1403553 262144=pairTotal1403553_262144 := pair_interval_join sel valAt 1403553 131072 131072 pairTotal1534625_131072 pairTotal1403553_131072 okpairTotal1534625_131072 okpairTotal1403553_131072
def pairTotal1141409_524288 := pairTotal1403553_262144+pairTotal1141409_262144
theorem okpairTotal1141409_524288 : querySum sel valAt 1141409 524288=pairTotal1141409_524288 := pair_interval_join sel valAt 1141409 262144 262144 pairTotal1403553_262144 pairTotal1141409_262144 okpairTotal1403553_262144 okpairTotal1141409_262144
end FiroozCount.WordCert14
