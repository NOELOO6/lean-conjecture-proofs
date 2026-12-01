import PairGroups
import Word13Q32
import Word13Q33
import Word13Q34
import Word13Q35
import Word13Q36
import Word13Q37
import Word13Q38
import Word13Q39
import Word13Q40
import Word13Q41
import Word13Q42
import Word13Q43
import Word13Q44
import Word13Q45
import Word13Q46
import Word13Q47
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal1091665_8192 := qv257+qv256
theorem okpairTotal1091665_8192 : querySum sel valAt 1091665 8192=pairTotal1091665_8192 := pair_interval_join sel valAt 1091665 4096 4096 qv257 qv256 qc257 qc256
def pairTotal1099857_8192 := qv259+qv258
theorem okpairTotal1099857_8192 : querySum sel valAt 1099857 8192=pairTotal1099857_8192 := pair_interval_join sel valAt 1099857 4096 4096 qv259 qv258 qc259 qc258
def pairTotal1091665_16384 := pairTotal1099857_8192+pairTotal1091665_8192
theorem okpairTotal1091665_16384 : querySum sel valAt 1091665 16384=pairTotal1091665_16384 := pair_interval_join sel valAt 1091665 8192 8192 pairTotal1099857_8192 pairTotal1091665_8192 okpairTotal1099857_8192 okpairTotal1091665_8192
def pairTotal1108049_8192 := qv261+qv260
theorem okpairTotal1108049_8192 : querySum sel valAt 1108049 8192=pairTotal1108049_8192 := pair_interval_join sel valAt 1108049 4096 4096 qv261 qv260 qc261 qc260
def pairTotal1116241_8192 := qv263+qv262
theorem okpairTotal1116241_8192 : querySum sel valAt 1116241 8192=pairTotal1116241_8192 := pair_interval_join sel valAt 1116241 4096 4096 qv263 qv262 qc263 qc262
def pairTotal1108049_16384 := pairTotal1116241_8192+pairTotal1108049_8192
theorem okpairTotal1108049_16384 : querySum sel valAt 1108049 16384=pairTotal1108049_16384 := pair_interval_join sel valAt 1108049 8192 8192 pairTotal1116241_8192 pairTotal1108049_8192 okpairTotal1116241_8192 okpairTotal1108049_8192
def pairTotal1091665_32768 := pairTotal1108049_16384+pairTotal1091665_16384
theorem okpairTotal1091665_32768 : querySum sel valAt 1091665 32768=pairTotal1091665_32768 := pair_interval_join sel valAt 1091665 16384 16384 pairTotal1108049_16384 pairTotal1091665_16384 okpairTotal1108049_16384 okpairTotal1091665_16384
def pairTotal1124433_8192 := qv265+qv264
theorem okpairTotal1124433_8192 : querySum sel valAt 1124433 8192=pairTotal1124433_8192 := pair_interval_join sel valAt 1124433 4096 4096 qv265 qv264 qc265 qc264
def pairTotal1132625_8192 := qv267+qv266
theorem okpairTotal1132625_8192 : querySum sel valAt 1132625 8192=pairTotal1132625_8192 := pair_interval_join sel valAt 1132625 4096 4096 qv267 qv266 qc267 qc266
def pairTotal1124433_16384 := pairTotal1132625_8192+pairTotal1124433_8192
theorem okpairTotal1124433_16384 : querySum sel valAt 1124433 16384=pairTotal1124433_16384 := pair_interval_join sel valAt 1124433 8192 8192 pairTotal1132625_8192 pairTotal1124433_8192 okpairTotal1132625_8192 okpairTotal1124433_8192
def pairTotal1140817_8192 := qv269+qv268
theorem okpairTotal1140817_8192 : querySum sel valAt 1140817 8192=pairTotal1140817_8192 := pair_interval_join sel valAt 1140817 4096 4096 qv269 qv268 qc269 qc268
def pairTotal1149009_8192 := qv271+qv270
theorem okpairTotal1149009_8192 : querySum sel valAt 1149009 8192=pairTotal1149009_8192 := pair_interval_join sel valAt 1149009 4096 4096 qv271 qv270 qc271 qc270
def pairTotal1140817_16384 := pairTotal1149009_8192+pairTotal1140817_8192
theorem okpairTotal1140817_16384 : querySum sel valAt 1140817 16384=pairTotal1140817_16384 := pair_interval_join sel valAt 1140817 8192 8192 pairTotal1149009_8192 pairTotal1140817_8192 okpairTotal1149009_8192 okpairTotal1140817_8192
def pairTotal1124433_32768 := pairTotal1140817_16384+pairTotal1124433_16384
theorem okpairTotal1124433_32768 : querySum sel valAt 1124433 32768=pairTotal1124433_32768 := pair_interval_join sel valAt 1124433 16384 16384 pairTotal1140817_16384 pairTotal1124433_16384 okpairTotal1140817_16384 okpairTotal1124433_16384
def pairTotal1091665_65536 := pairTotal1124433_32768+pairTotal1091665_32768
theorem okpairTotal1091665_65536 : querySum sel valAt 1091665 65536=pairTotal1091665_65536 := pair_interval_join sel valAt 1091665 32768 32768 pairTotal1124433_32768 pairTotal1091665_32768 okpairTotal1124433_32768 okpairTotal1091665_32768
def pairTotal1157201_8192 := qv273+qv272
theorem okpairTotal1157201_8192 : querySum sel valAt 1157201 8192=pairTotal1157201_8192 := pair_interval_join sel valAt 1157201 4096 4096 qv273 qv272 qc273 qc272
def pairTotal1165393_8192 := qv275+qv274
theorem okpairTotal1165393_8192 : querySum sel valAt 1165393 8192=pairTotal1165393_8192 := pair_interval_join sel valAt 1165393 4096 4096 qv275 qv274 qc275 qc274
def pairTotal1157201_16384 := pairTotal1165393_8192+pairTotal1157201_8192
theorem okpairTotal1157201_16384 : querySum sel valAt 1157201 16384=pairTotal1157201_16384 := pair_interval_join sel valAt 1157201 8192 8192 pairTotal1165393_8192 pairTotal1157201_8192 okpairTotal1165393_8192 okpairTotal1157201_8192
def pairTotal1173585_8192 := qv277+qv276
theorem okpairTotal1173585_8192 : querySum sel valAt 1173585 8192=pairTotal1173585_8192 := pair_interval_join sel valAt 1173585 4096 4096 qv277 qv276 qc277 qc276
def pairTotal1181777_8192 := qv279+qv278
theorem okpairTotal1181777_8192 : querySum sel valAt 1181777 8192=pairTotal1181777_8192 := pair_interval_join sel valAt 1181777 4096 4096 qv279 qv278 qc279 qc278
def pairTotal1173585_16384 := pairTotal1181777_8192+pairTotal1173585_8192
theorem okpairTotal1173585_16384 : querySum sel valAt 1173585 16384=pairTotal1173585_16384 := pair_interval_join sel valAt 1173585 8192 8192 pairTotal1181777_8192 pairTotal1173585_8192 okpairTotal1181777_8192 okpairTotal1173585_8192
def pairTotal1157201_32768 := pairTotal1173585_16384+pairTotal1157201_16384
theorem okpairTotal1157201_32768 : querySum sel valAt 1157201 32768=pairTotal1157201_32768 := pair_interval_join sel valAt 1157201 16384 16384 pairTotal1173585_16384 pairTotal1157201_16384 okpairTotal1173585_16384 okpairTotal1157201_16384
def pairTotal1189969_8192 := qv281+qv280
theorem okpairTotal1189969_8192 : querySum sel valAt 1189969 8192=pairTotal1189969_8192 := pair_interval_join sel valAt 1189969 4096 4096 qv281 qv280 qc281 qc280
def pairTotal1198161_8192 := qv283+qv282
theorem okpairTotal1198161_8192 : querySum sel valAt 1198161 8192=pairTotal1198161_8192 := pair_interval_join sel valAt 1198161 4096 4096 qv283 qv282 qc283 qc282
def pairTotal1189969_16384 := pairTotal1198161_8192+pairTotal1189969_8192
theorem okpairTotal1189969_16384 : querySum sel valAt 1189969 16384=pairTotal1189969_16384 := pair_interval_join sel valAt 1189969 8192 8192 pairTotal1198161_8192 pairTotal1189969_8192 okpairTotal1198161_8192 okpairTotal1189969_8192
def pairTotal1206353_8192 := qv285+qv284
theorem okpairTotal1206353_8192 : querySum sel valAt 1206353 8192=pairTotal1206353_8192 := pair_interval_join sel valAt 1206353 4096 4096 qv285 qv284 qc285 qc284
def pairTotal1214545_8192 := qv287+qv286
theorem okpairTotal1214545_8192 : querySum sel valAt 1214545 8192=pairTotal1214545_8192 := pair_interval_join sel valAt 1214545 4096 4096 qv287 qv286 qc287 qc286
def pairTotal1206353_16384 := pairTotal1214545_8192+pairTotal1206353_8192
theorem okpairTotal1206353_16384 : querySum sel valAt 1206353 16384=pairTotal1206353_16384 := pair_interval_join sel valAt 1206353 8192 8192 pairTotal1214545_8192 pairTotal1206353_8192 okpairTotal1214545_8192 okpairTotal1206353_8192
def pairTotal1189969_32768 := pairTotal1206353_16384+pairTotal1189969_16384
theorem okpairTotal1189969_32768 : querySum sel valAt 1189969 32768=pairTotal1189969_32768 := pair_interval_join sel valAt 1189969 16384 16384 pairTotal1206353_16384 pairTotal1189969_16384 okpairTotal1206353_16384 okpairTotal1189969_16384
def pairTotal1157201_65536 := pairTotal1189969_32768+pairTotal1157201_32768
theorem okpairTotal1157201_65536 : querySum sel valAt 1157201 65536=pairTotal1157201_65536 := pair_interval_join sel valAt 1157201 32768 32768 pairTotal1189969_32768 pairTotal1157201_32768 okpairTotal1189969_32768 okpairTotal1157201_32768
def pairTotal1091665_131072 := pairTotal1157201_65536+pairTotal1091665_65536
theorem okpairTotal1091665_131072 : querySum sel valAt 1091665 131072=pairTotal1091665_131072 := pair_interval_join sel valAt 1091665 65536 65536 pairTotal1157201_65536 pairTotal1091665_65536 okpairTotal1157201_65536 okpairTotal1091665_65536
def pairTotal1222737_8192 := qv289+qv288
theorem okpairTotal1222737_8192 : querySum sel valAt 1222737 8192=pairTotal1222737_8192 := pair_interval_join sel valAt 1222737 4096 4096 qv289 qv288 qc289 qc288
def pairTotal1230929_8192 := qv291+qv290
theorem okpairTotal1230929_8192 : querySum sel valAt 1230929 8192=pairTotal1230929_8192 := pair_interval_join sel valAt 1230929 4096 4096 qv291 qv290 qc291 qc290
def pairTotal1222737_16384 := pairTotal1230929_8192+pairTotal1222737_8192
theorem okpairTotal1222737_16384 : querySum sel valAt 1222737 16384=pairTotal1222737_16384 := pair_interval_join sel valAt 1222737 8192 8192 pairTotal1230929_8192 pairTotal1222737_8192 okpairTotal1230929_8192 okpairTotal1222737_8192
def pairTotal1239121_8192 := qv293+qv292
theorem okpairTotal1239121_8192 : querySum sel valAt 1239121 8192=pairTotal1239121_8192 := pair_interval_join sel valAt 1239121 4096 4096 qv293 qv292 qc293 qc292
def pairTotal1247313_8192 := qv295+qv294
theorem okpairTotal1247313_8192 : querySum sel valAt 1247313 8192=pairTotal1247313_8192 := pair_interval_join sel valAt 1247313 4096 4096 qv295 qv294 qc295 qc294
def pairTotal1239121_16384 := pairTotal1247313_8192+pairTotal1239121_8192
theorem okpairTotal1239121_16384 : querySum sel valAt 1239121 16384=pairTotal1239121_16384 := pair_interval_join sel valAt 1239121 8192 8192 pairTotal1247313_8192 pairTotal1239121_8192 okpairTotal1247313_8192 okpairTotal1239121_8192
def pairTotal1222737_32768 := pairTotal1239121_16384+pairTotal1222737_16384
theorem okpairTotal1222737_32768 : querySum sel valAt 1222737 32768=pairTotal1222737_32768 := pair_interval_join sel valAt 1222737 16384 16384 pairTotal1239121_16384 pairTotal1222737_16384 okpairTotal1239121_16384 okpairTotal1222737_16384
def pairTotal1255505_8192 := qv297+qv296
theorem okpairTotal1255505_8192 : querySum sel valAt 1255505 8192=pairTotal1255505_8192 := pair_interval_join sel valAt 1255505 4096 4096 qv297 qv296 qc297 qc296
def pairTotal1263697_8192 := qv299+qv298
theorem okpairTotal1263697_8192 : querySum sel valAt 1263697 8192=pairTotal1263697_8192 := pair_interval_join sel valAt 1263697 4096 4096 qv299 qv298 qc299 qc298
def pairTotal1255505_16384 := pairTotal1263697_8192+pairTotal1255505_8192
theorem okpairTotal1255505_16384 : querySum sel valAt 1255505 16384=pairTotal1255505_16384 := pair_interval_join sel valAt 1255505 8192 8192 pairTotal1263697_8192 pairTotal1255505_8192 okpairTotal1263697_8192 okpairTotal1255505_8192
def pairTotal1271889_8192 := qv301+qv300
theorem okpairTotal1271889_8192 : querySum sel valAt 1271889 8192=pairTotal1271889_8192 := pair_interval_join sel valAt 1271889 4096 4096 qv301 qv300 qc301 qc300
def pairTotal1280081_8192 := qv303+qv302
theorem okpairTotal1280081_8192 : querySum sel valAt 1280081 8192=pairTotal1280081_8192 := pair_interval_join sel valAt 1280081 4096 4096 qv303 qv302 qc303 qc302
def pairTotal1271889_16384 := pairTotal1280081_8192+pairTotal1271889_8192
theorem okpairTotal1271889_16384 : querySum sel valAt 1271889 16384=pairTotal1271889_16384 := pair_interval_join sel valAt 1271889 8192 8192 pairTotal1280081_8192 pairTotal1271889_8192 okpairTotal1280081_8192 okpairTotal1271889_8192
def pairTotal1255505_32768 := pairTotal1271889_16384+pairTotal1255505_16384
theorem okpairTotal1255505_32768 : querySum sel valAt 1255505 32768=pairTotal1255505_32768 := pair_interval_join sel valAt 1255505 16384 16384 pairTotal1271889_16384 pairTotal1255505_16384 okpairTotal1271889_16384 okpairTotal1255505_16384
def pairTotal1222737_65536 := pairTotal1255505_32768+pairTotal1222737_32768
theorem okpairTotal1222737_65536 : querySum sel valAt 1222737 65536=pairTotal1222737_65536 := pair_interval_join sel valAt 1222737 32768 32768 pairTotal1255505_32768 pairTotal1222737_32768 okpairTotal1255505_32768 okpairTotal1222737_32768
def pairTotal1288273_8192 := qv305+qv304
theorem okpairTotal1288273_8192 : querySum sel valAt 1288273 8192=pairTotal1288273_8192 := pair_interval_join sel valAt 1288273 4096 4096 qv305 qv304 qc305 qc304
def pairTotal1296465_8192 := qv307+qv306
theorem okpairTotal1296465_8192 : querySum sel valAt 1296465 8192=pairTotal1296465_8192 := pair_interval_join sel valAt 1296465 4096 4096 qv307 qv306 qc307 qc306
def pairTotal1288273_16384 := pairTotal1296465_8192+pairTotal1288273_8192
theorem okpairTotal1288273_16384 : querySum sel valAt 1288273 16384=pairTotal1288273_16384 := pair_interval_join sel valAt 1288273 8192 8192 pairTotal1296465_8192 pairTotal1288273_8192 okpairTotal1296465_8192 okpairTotal1288273_8192
def pairTotal1304657_8192 := qv309+qv308
theorem okpairTotal1304657_8192 : querySum sel valAt 1304657 8192=pairTotal1304657_8192 := pair_interval_join sel valAt 1304657 4096 4096 qv309 qv308 qc309 qc308
def pairTotal1312849_8192 := qv311+qv310
theorem okpairTotal1312849_8192 : querySum sel valAt 1312849 8192=pairTotal1312849_8192 := pair_interval_join sel valAt 1312849 4096 4096 qv311 qv310 qc311 qc310
def pairTotal1304657_16384 := pairTotal1312849_8192+pairTotal1304657_8192
theorem okpairTotal1304657_16384 : querySum sel valAt 1304657 16384=pairTotal1304657_16384 := pair_interval_join sel valAt 1304657 8192 8192 pairTotal1312849_8192 pairTotal1304657_8192 okpairTotal1312849_8192 okpairTotal1304657_8192
def pairTotal1288273_32768 := pairTotal1304657_16384+pairTotal1288273_16384
theorem okpairTotal1288273_32768 : querySum sel valAt 1288273 32768=pairTotal1288273_32768 := pair_interval_join sel valAt 1288273 16384 16384 pairTotal1304657_16384 pairTotal1288273_16384 okpairTotal1304657_16384 okpairTotal1288273_16384
def pairTotal1321041_8192 := qv313+qv312
theorem okpairTotal1321041_8192 : querySum sel valAt 1321041 8192=pairTotal1321041_8192 := pair_interval_join sel valAt 1321041 4096 4096 qv313 qv312 qc313 qc312
def pairTotal1329233_8192 := qv315+qv314
theorem okpairTotal1329233_8192 : querySum sel valAt 1329233 8192=pairTotal1329233_8192 := pair_interval_join sel valAt 1329233 4096 4096 qv315 qv314 qc315 qc314
def pairTotal1321041_16384 := pairTotal1329233_8192+pairTotal1321041_8192
theorem okpairTotal1321041_16384 : querySum sel valAt 1321041 16384=pairTotal1321041_16384 := pair_interval_join sel valAt 1321041 8192 8192 pairTotal1329233_8192 pairTotal1321041_8192 okpairTotal1329233_8192 okpairTotal1321041_8192
def pairTotal1337425_8192 := qv317+qv316
theorem okpairTotal1337425_8192 : querySum sel valAt 1337425 8192=pairTotal1337425_8192 := pair_interval_join sel valAt 1337425 4096 4096 qv317 qv316 qc317 qc316
def pairTotal1345617_8192 := qv319+qv318
theorem okpairTotal1345617_8192 : querySum sel valAt 1345617 8192=pairTotal1345617_8192 := pair_interval_join sel valAt 1345617 4096 4096 qv319 qv318 qc319 qc318
def pairTotal1337425_16384 := pairTotal1345617_8192+pairTotal1337425_8192
theorem okpairTotal1337425_16384 : querySum sel valAt 1337425 16384=pairTotal1337425_16384 := pair_interval_join sel valAt 1337425 8192 8192 pairTotal1345617_8192 pairTotal1337425_8192 okpairTotal1345617_8192 okpairTotal1337425_8192
def pairTotal1321041_32768 := pairTotal1337425_16384+pairTotal1321041_16384
theorem okpairTotal1321041_32768 : querySum sel valAt 1321041 32768=pairTotal1321041_32768 := pair_interval_join sel valAt 1321041 16384 16384 pairTotal1337425_16384 pairTotal1321041_16384 okpairTotal1337425_16384 okpairTotal1321041_16384
def pairTotal1288273_65536 := pairTotal1321041_32768+pairTotal1288273_32768
theorem okpairTotal1288273_65536 : querySum sel valAt 1288273 65536=pairTotal1288273_65536 := pair_interval_join sel valAt 1288273 32768 32768 pairTotal1321041_32768 pairTotal1288273_32768 okpairTotal1321041_32768 okpairTotal1288273_32768
def pairTotal1222737_131072 := pairTotal1288273_65536+pairTotal1222737_65536
theorem okpairTotal1222737_131072 : querySum sel valAt 1222737 131072=pairTotal1222737_131072 := pair_interval_join sel valAt 1222737 65536 65536 pairTotal1288273_65536 pairTotal1222737_65536 okpairTotal1288273_65536 okpairTotal1222737_65536
def pairTotal1091665_262144 := pairTotal1222737_131072+pairTotal1091665_131072
theorem okpairTotal1091665_262144 : querySum sel valAt 1091665 262144=pairTotal1091665_262144 := pair_interval_join sel valAt 1091665 131072 131072 pairTotal1222737_131072 pairTotal1091665_131072 okpairTotal1222737_131072 okpairTotal1091665_131072
def pairTotal1353809_8192 := qv321+qv320
theorem okpairTotal1353809_8192 : querySum sel valAt 1353809 8192=pairTotal1353809_8192 := pair_interval_join sel valAt 1353809 4096 4096 qv321 qv320 qc321 qc320
def pairTotal1362001_8192 := qv323+qv322
theorem okpairTotal1362001_8192 : querySum sel valAt 1362001 8192=pairTotal1362001_8192 := pair_interval_join sel valAt 1362001 4096 4096 qv323 qv322 qc323 qc322
def pairTotal1353809_16384 := pairTotal1362001_8192+pairTotal1353809_8192
theorem okpairTotal1353809_16384 : querySum sel valAt 1353809 16384=pairTotal1353809_16384 := pair_interval_join sel valAt 1353809 8192 8192 pairTotal1362001_8192 pairTotal1353809_8192 okpairTotal1362001_8192 okpairTotal1353809_8192
def pairTotal1370193_8192 := qv325+qv324
theorem okpairTotal1370193_8192 : querySum sel valAt 1370193 8192=pairTotal1370193_8192 := pair_interval_join sel valAt 1370193 4096 4096 qv325 qv324 qc325 qc324
def pairTotal1378385_8192 := qv327+qv326
theorem okpairTotal1378385_8192 : querySum sel valAt 1378385 8192=pairTotal1378385_8192 := pair_interval_join sel valAt 1378385 4096 4096 qv327 qv326 qc327 qc326
def pairTotal1370193_16384 := pairTotal1378385_8192+pairTotal1370193_8192
theorem okpairTotal1370193_16384 : querySum sel valAt 1370193 16384=pairTotal1370193_16384 := pair_interval_join sel valAt 1370193 8192 8192 pairTotal1378385_8192 pairTotal1370193_8192 okpairTotal1378385_8192 okpairTotal1370193_8192
def pairTotal1353809_32768 := pairTotal1370193_16384+pairTotal1353809_16384
theorem okpairTotal1353809_32768 : querySum sel valAt 1353809 32768=pairTotal1353809_32768 := pair_interval_join sel valAt 1353809 16384 16384 pairTotal1370193_16384 pairTotal1353809_16384 okpairTotal1370193_16384 okpairTotal1353809_16384
def pairTotal1386577_8192 := qv329+qv328
theorem okpairTotal1386577_8192 : querySum sel valAt 1386577 8192=pairTotal1386577_8192 := pair_interval_join sel valAt 1386577 4096 4096 qv329 qv328 qc329 qc328
def pairTotal1394769_8192 := qv331+qv330
theorem okpairTotal1394769_8192 : querySum sel valAt 1394769 8192=pairTotal1394769_8192 := pair_interval_join sel valAt 1394769 4096 4096 qv331 qv330 qc331 qc330
def pairTotal1386577_16384 := pairTotal1394769_8192+pairTotal1386577_8192
theorem okpairTotal1386577_16384 : querySum sel valAt 1386577 16384=pairTotal1386577_16384 := pair_interval_join sel valAt 1386577 8192 8192 pairTotal1394769_8192 pairTotal1386577_8192 okpairTotal1394769_8192 okpairTotal1386577_8192
def pairTotal1402961_8192 := qv333+qv332
theorem okpairTotal1402961_8192 : querySum sel valAt 1402961 8192=pairTotal1402961_8192 := pair_interval_join sel valAt 1402961 4096 4096 qv333 qv332 qc333 qc332
def pairTotal1411153_8192 := qv335+qv334
theorem okpairTotal1411153_8192 : querySum sel valAt 1411153 8192=pairTotal1411153_8192 := pair_interval_join sel valAt 1411153 4096 4096 qv335 qv334 qc335 qc334
def pairTotal1402961_16384 := pairTotal1411153_8192+pairTotal1402961_8192
theorem okpairTotal1402961_16384 : querySum sel valAt 1402961 16384=pairTotal1402961_16384 := pair_interval_join sel valAt 1402961 8192 8192 pairTotal1411153_8192 pairTotal1402961_8192 okpairTotal1411153_8192 okpairTotal1402961_8192
def pairTotal1386577_32768 := pairTotal1402961_16384+pairTotal1386577_16384
theorem okpairTotal1386577_32768 : querySum sel valAt 1386577 32768=pairTotal1386577_32768 := pair_interval_join sel valAt 1386577 16384 16384 pairTotal1402961_16384 pairTotal1386577_16384 okpairTotal1402961_16384 okpairTotal1386577_16384
def pairTotal1353809_65536 := pairTotal1386577_32768+pairTotal1353809_32768
theorem okpairTotal1353809_65536 : querySum sel valAt 1353809 65536=pairTotal1353809_65536 := pair_interval_join sel valAt 1353809 32768 32768 pairTotal1386577_32768 pairTotal1353809_32768 okpairTotal1386577_32768 okpairTotal1353809_32768
def pairTotal1419345_8192 := qv337+qv336
theorem okpairTotal1419345_8192 : querySum sel valAt 1419345 8192=pairTotal1419345_8192 := pair_interval_join sel valAt 1419345 4096 4096 qv337 qv336 qc337 qc336
def pairTotal1427537_8192 := qv339+qv338
theorem okpairTotal1427537_8192 : querySum sel valAt 1427537 8192=pairTotal1427537_8192 := pair_interval_join sel valAt 1427537 4096 4096 qv339 qv338 qc339 qc338
def pairTotal1419345_16384 := pairTotal1427537_8192+pairTotal1419345_8192
theorem okpairTotal1419345_16384 : querySum sel valAt 1419345 16384=pairTotal1419345_16384 := pair_interval_join sel valAt 1419345 8192 8192 pairTotal1427537_8192 pairTotal1419345_8192 okpairTotal1427537_8192 okpairTotal1419345_8192
def pairTotal1435729_8192 := qv341+qv340
theorem okpairTotal1435729_8192 : querySum sel valAt 1435729 8192=pairTotal1435729_8192 := pair_interval_join sel valAt 1435729 4096 4096 qv341 qv340 qc341 qc340
def pairTotal1443921_8192 := qv343+qv342
theorem okpairTotal1443921_8192 : querySum sel valAt 1443921 8192=pairTotal1443921_8192 := pair_interval_join sel valAt 1443921 4096 4096 qv343 qv342 qc343 qc342
def pairTotal1435729_16384 := pairTotal1443921_8192+pairTotal1435729_8192
theorem okpairTotal1435729_16384 : querySum sel valAt 1435729 16384=pairTotal1435729_16384 := pair_interval_join sel valAt 1435729 8192 8192 pairTotal1443921_8192 pairTotal1435729_8192 okpairTotal1443921_8192 okpairTotal1435729_8192
def pairTotal1419345_32768 := pairTotal1435729_16384+pairTotal1419345_16384
theorem okpairTotal1419345_32768 : querySum sel valAt 1419345 32768=pairTotal1419345_32768 := pair_interval_join sel valAt 1419345 16384 16384 pairTotal1435729_16384 pairTotal1419345_16384 okpairTotal1435729_16384 okpairTotal1419345_16384
def pairTotal1452113_8192 := qv345+qv344
theorem okpairTotal1452113_8192 : querySum sel valAt 1452113 8192=pairTotal1452113_8192 := pair_interval_join sel valAt 1452113 4096 4096 qv345 qv344 qc345 qc344
def pairTotal1460305_8192 := qv347+qv346
theorem okpairTotal1460305_8192 : querySum sel valAt 1460305 8192=pairTotal1460305_8192 := pair_interval_join sel valAt 1460305 4096 4096 qv347 qv346 qc347 qc346
def pairTotal1452113_16384 := pairTotal1460305_8192+pairTotal1452113_8192
theorem okpairTotal1452113_16384 : querySum sel valAt 1452113 16384=pairTotal1452113_16384 := pair_interval_join sel valAt 1452113 8192 8192 pairTotal1460305_8192 pairTotal1452113_8192 okpairTotal1460305_8192 okpairTotal1452113_8192
def pairTotal1468497_8192 := qv349+qv348
theorem okpairTotal1468497_8192 : querySum sel valAt 1468497 8192=pairTotal1468497_8192 := pair_interval_join sel valAt 1468497 4096 4096 qv349 qv348 qc349 qc348
def pairTotal1476689_8192 := qv351+qv350
theorem okpairTotal1476689_8192 : querySum sel valAt 1476689 8192=pairTotal1476689_8192 := pair_interval_join sel valAt 1476689 4096 4096 qv351 qv350 qc351 qc350
def pairTotal1468497_16384 := pairTotal1476689_8192+pairTotal1468497_8192
theorem okpairTotal1468497_16384 : querySum sel valAt 1468497 16384=pairTotal1468497_16384 := pair_interval_join sel valAt 1468497 8192 8192 pairTotal1476689_8192 pairTotal1468497_8192 okpairTotal1476689_8192 okpairTotal1468497_8192
def pairTotal1452113_32768 := pairTotal1468497_16384+pairTotal1452113_16384
theorem okpairTotal1452113_32768 : querySum sel valAt 1452113 32768=pairTotal1452113_32768 := pair_interval_join sel valAt 1452113 16384 16384 pairTotal1468497_16384 pairTotal1452113_16384 okpairTotal1468497_16384 okpairTotal1452113_16384
def pairTotal1419345_65536 := pairTotal1452113_32768+pairTotal1419345_32768
theorem okpairTotal1419345_65536 : querySum sel valAt 1419345 65536=pairTotal1419345_65536 := pair_interval_join sel valAt 1419345 32768 32768 pairTotal1452113_32768 pairTotal1419345_32768 okpairTotal1452113_32768 okpairTotal1419345_32768
def pairTotal1353809_131072 := pairTotal1419345_65536+pairTotal1353809_65536
theorem okpairTotal1353809_131072 : querySum sel valAt 1353809 131072=pairTotal1353809_131072 := pair_interval_join sel valAt 1353809 65536 65536 pairTotal1419345_65536 pairTotal1353809_65536 okpairTotal1419345_65536 okpairTotal1353809_65536
def pairTotal1484881_8192 := qv353+qv352
theorem okpairTotal1484881_8192 : querySum sel valAt 1484881 8192=pairTotal1484881_8192 := pair_interval_join sel valAt 1484881 4096 4096 qv353 qv352 qc353 qc352
def pairTotal1493073_8192 := qv355+qv354
theorem okpairTotal1493073_8192 : querySum sel valAt 1493073 8192=pairTotal1493073_8192 := pair_interval_join sel valAt 1493073 4096 4096 qv355 qv354 qc355 qc354
def pairTotal1484881_16384 := pairTotal1493073_8192+pairTotal1484881_8192
theorem okpairTotal1484881_16384 : querySum sel valAt 1484881 16384=pairTotal1484881_16384 := pair_interval_join sel valAt 1484881 8192 8192 pairTotal1493073_8192 pairTotal1484881_8192 okpairTotal1493073_8192 okpairTotal1484881_8192
def pairTotal1501265_8192 := qv357+qv356
theorem okpairTotal1501265_8192 : querySum sel valAt 1501265 8192=pairTotal1501265_8192 := pair_interval_join sel valAt 1501265 4096 4096 qv357 qv356 qc357 qc356
def pairTotal1509457_8192 := qv359+qv358
theorem okpairTotal1509457_8192 : querySum sel valAt 1509457 8192=pairTotal1509457_8192 := pair_interval_join sel valAt 1509457 4096 4096 qv359 qv358 qc359 qc358
def pairTotal1501265_16384 := pairTotal1509457_8192+pairTotal1501265_8192
theorem okpairTotal1501265_16384 : querySum sel valAt 1501265 16384=pairTotal1501265_16384 := pair_interval_join sel valAt 1501265 8192 8192 pairTotal1509457_8192 pairTotal1501265_8192 okpairTotal1509457_8192 okpairTotal1501265_8192
def pairTotal1484881_32768 := pairTotal1501265_16384+pairTotal1484881_16384
theorem okpairTotal1484881_32768 : querySum sel valAt 1484881 32768=pairTotal1484881_32768 := pair_interval_join sel valAt 1484881 16384 16384 pairTotal1501265_16384 pairTotal1484881_16384 okpairTotal1501265_16384 okpairTotal1484881_16384
def pairTotal1517649_8192 := qv361+qv360
theorem okpairTotal1517649_8192 : querySum sel valAt 1517649 8192=pairTotal1517649_8192 := pair_interval_join sel valAt 1517649 4096 4096 qv361 qv360 qc361 qc360
def pairTotal1525841_8192 := qv363+qv362
theorem okpairTotal1525841_8192 : querySum sel valAt 1525841 8192=pairTotal1525841_8192 := pair_interval_join sel valAt 1525841 4096 4096 qv363 qv362 qc363 qc362
def pairTotal1517649_16384 := pairTotal1525841_8192+pairTotal1517649_8192
theorem okpairTotal1517649_16384 : querySum sel valAt 1517649 16384=pairTotal1517649_16384 := pair_interval_join sel valAt 1517649 8192 8192 pairTotal1525841_8192 pairTotal1517649_8192 okpairTotal1525841_8192 okpairTotal1517649_8192
def pairTotal1534033_8192 := qv365+qv364
theorem okpairTotal1534033_8192 : querySum sel valAt 1534033 8192=pairTotal1534033_8192 := pair_interval_join sel valAt 1534033 4096 4096 qv365 qv364 qc365 qc364
def pairTotal1542225_8192 := qv367+qv366
theorem okpairTotal1542225_8192 : querySum sel valAt 1542225 8192=pairTotal1542225_8192 := pair_interval_join sel valAt 1542225 4096 4096 qv367 qv366 qc367 qc366
def pairTotal1534033_16384 := pairTotal1542225_8192+pairTotal1534033_8192
theorem okpairTotal1534033_16384 : querySum sel valAt 1534033 16384=pairTotal1534033_16384 := pair_interval_join sel valAt 1534033 8192 8192 pairTotal1542225_8192 pairTotal1534033_8192 okpairTotal1542225_8192 okpairTotal1534033_8192
def pairTotal1517649_32768 := pairTotal1534033_16384+pairTotal1517649_16384
theorem okpairTotal1517649_32768 : querySum sel valAt 1517649 32768=pairTotal1517649_32768 := pair_interval_join sel valAt 1517649 16384 16384 pairTotal1534033_16384 pairTotal1517649_16384 okpairTotal1534033_16384 okpairTotal1517649_16384
def pairTotal1484881_65536 := pairTotal1517649_32768+pairTotal1484881_32768
theorem okpairTotal1484881_65536 : querySum sel valAt 1484881 65536=pairTotal1484881_65536 := pair_interval_join sel valAt 1484881 32768 32768 pairTotal1517649_32768 pairTotal1484881_32768 okpairTotal1517649_32768 okpairTotal1484881_32768
def pairTotal1550417_8192 := qv369+qv368
theorem okpairTotal1550417_8192 : querySum sel valAt 1550417 8192=pairTotal1550417_8192 := pair_interval_join sel valAt 1550417 4096 4096 qv369 qv368 qc369 qc368
def pairTotal1558609_8192 := qv371+qv370
theorem okpairTotal1558609_8192 : querySum sel valAt 1558609 8192=pairTotal1558609_8192 := pair_interval_join sel valAt 1558609 4096 4096 qv371 qv370 qc371 qc370
def pairTotal1550417_16384 := pairTotal1558609_8192+pairTotal1550417_8192
theorem okpairTotal1550417_16384 : querySum sel valAt 1550417 16384=pairTotal1550417_16384 := pair_interval_join sel valAt 1550417 8192 8192 pairTotal1558609_8192 pairTotal1550417_8192 okpairTotal1558609_8192 okpairTotal1550417_8192
def pairTotal1566801_8192 := qv373+qv372
theorem okpairTotal1566801_8192 : querySum sel valAt 1566801 8192=pairTotal1566801_8192 := pair_interval_join sel valAt 1566801 4096 4096 qv373 qv372 qc373 qc372
def pairTotal1574993_8192 := qv375+qv374
theorem okpairTotal1574993_8192 : querySum sel valAt 1574993 8192=pairTotal1574993_8192 := pair_interval_join sel valAt 1574993 4096 4096 qv375 qv374 qc375 qc374
def pairTotal1566801_16384 := pairTotal1574993_8192+pairTotal1566801_8192
theorem okpairTotal1566801_16384 : querySum sel valAt 1566801 16384=pairTotal1566801_16384 := pair_interval_join sel valAt 1566801 8192 8192 pairTotal1574993_8192 pairTotal1566801_8192 okpairTotal1574993_8192 okpairTotal1566801_8192
def pairTotal1550417_32768 := pairTotal1566801_16384+pairTotal1550417_16384
theorem okpairTotal1550417_32768 : querySum sel valAt 1550417 32768=pairTotal1550417_32768 := pair_interval_join sel valAt 1550417 16384 16384 pairTotal1566801_16384 pairTotal1550417_16384 okpairTotal1566801_16384 okpairTotal1550417_16384
def pairTotal1583185_8192 := qv377+qv376
theorem okpairTotal1583185_8192 : querySum sel valAt 1583185 8192=pairTotal1583185_8192 := pair_interval_join sel valAt 1583185 4096 4096 qv377 qv376 qc377 qc376
def pairTotal1591377_8192 := qv379+qv378
theorem okpairTotal1591377_8192 : querySum sel valAt 1591377 8192=pairTotal1591377_8192 := pair_interval_join sel valAt 1591377 4096 4096 qv379 qv378 qc379 qc378
def pairTotal1583185_16384 := pairTotal1591377_8192+pairTotal1583185_8192
theorem okpairTotal1583185_16384 : querySum sel valAt 1583185 16384=pairTotal1583185_16384 := pair_interval_join sel valAt 1583185 8192 8192 pairTotal1591377_8192 pairTotal1583185_8192 okpairTotal1591377_8192 okpairTotal1583185_8192
def pairTotal1599569_8192 := qv381+qv380
theorem okpairTotal1599569_8192 : querySum sel valAt 1599569 8192=pairTotal1599569_8192 := pair_interval_join sel valAt 1599569 4096 4096 qv381 qv380 qc381 qc380
def pairTotal1607761_8192 := qv383+qv382
theorem okpairTotal1607761_8192 : querySum sel valAt 1607761 8192=pairTotal1607761_8192 := pair_interval_join sel valAt 1607761 4096 4096 qv383 qv382 qc383 qc382
def pairTotal1599569_16384 := pairTotal1607761_8192+pairTotal1599569_8192
theorem okpairTotal1599569_16384 : querySum sel valAt 1599569 16384=pairTotal1599569_16384 := pair_interval_join sel valAt 1599569 8192 8192 pairTotal1607761_8192 pairTotal1599569_8192 okpairTotal1607761_8192 okpairTotal1599569_8192
def pairTotal1583185_32768 := pairTotal1599569_16384+pairTotal1583185_16384
theorem okpairTotal1583185_32768 : querySum sel valAt 1583185 32768=pairTotal1583185_32768 := pair_interval_join sel valAt 1583185 16384 16384 pairTotal1599569_16384 pairTotal1583185_16384 okpairTotal1599569_16384 okpairTotal1583185_16384
def pairTotal1550417_65536 := pairTotal1583185_32768+pairTotal1550417_32768
theorem okpairTotal1550417_65536 : querySum sel valAt 1550417 65536=pairTotal1550417_65536 := pair_interval_join sel valAt 1550417 32768 32768 pairTotal1583185_32768 pairTotal1550417_32768 okpairTotal1583185_32768 okpairTotal1550417_32768
def pairTotal1484881_131072 := pairTotal1550417_65536+pairTotal1484881_65536
theorem okpairTotal1484881_131072 : querySum sel valAt 1484881 131072=pairTotal1484881_131072 := pair_interval_join sel valAt 1484881 65536 65536 pairTotal1550417_65536 pairTotal1484881_65536 okpairTotal1550417_65536 okpairTotal1484881_65536
def pairTotal1353809_262144 := pairTotal1484881_131072+pairTotal1353809_131072
theorem okpairTotal1353809_262144 : querySum sel valAt 1353809 262144=pairTotal1353809_262144 := pair_interval_join sel valAt 1353809 131072 131072 pairTotal1484881_131072 pairTotal1353809_131072 okpairTotal1484881_131072 okpairTotal1353809_131072
def pairTotal1091665_524288 := pairTotal1353809_262144+pairTotal1091665_262144
theorem okpairTotal1091665_524288 : querySum sel valAt 1091665 524288=pairTotal1091665_524288 := pair_interval_join sel valAt 1091665 262144 262144 pairTotal1353809_262144 pairTotal1091665_262144 okpairTotal1353809_262144 okpairTotal1091665_262144
end FiroozCount.WordCert13
