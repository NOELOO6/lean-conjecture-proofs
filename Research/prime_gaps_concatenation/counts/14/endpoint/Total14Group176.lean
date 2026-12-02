import PairGroups
import Word14Q176
import Word14Q177
import Word14Q178
import Word14Q179
import Word14Q180
import Word14Q181
import Word14Q182
import Word14Q183
import Word14Q184
import Word14Q185
import Word14Q186
import Word14Q187
import Word14Q188
import Word14Q189
import Word14Q190
import Word14Q191
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal5860001_8192 := qv1409+qv1408
theorem okpairTotal5860001_8192 : querySum sel valAt 5860001 8192=pairTotal5860001_8192 := pair_interval_join sel valAt 5860001 4096 4096 qv1409 qv1408 qc1409 qc1408
def pairTotal5868193_8192 := qv1411+qv1410
theorem okpairTotal5868193_8192 : querySum sel valAt 5868193 8192=pairTotal5868193_8192 := pair_interval_join sel valAt 5868193 4096 4096 qv1411 qv1410 qc1411 qc1410
def pairTotal5860001_16384 := pairTotal5868193_8192+pairTotal5860001_8192
theorem okpairTotal5860001_16384 : querySum sel valAt 5860001 16384=pairTotal5860001_16384 := pair_interval_join sel valAt 5860001 8192 8192 pairTotal5868193_8192 pairTotal5860001_8192 okpairTotal5868193_8192 okpairTotal5860001_8192
def pairTotal5876385_8192 := qv1413+qv1412
theorem okpairTotal5876385_8192 : querySum sel valAt 5876385 8192=pairTotal5876385_8192 := pair_interval_join sel valAt 5876385 4096 4096 qv1413 qv1412 qc1413 qc1412
def pairTotal5884577_8192 := qv1415+qv1414
theorem okpairTotal5884577_8192 : querySum sel valAt 5884577 8192=pairTotal5884577_8192 := pair_interval_join sel valAt 5884577 4096 4096 qv1415 qv1414 qc1415 qc1414
def pairTotal5876385_16384 := pairTotal5884577_8192+pairTotal5876385_8192
theorem okpairTotal5876385_16384 : querySum sel valAt 5876385 16384=pairTotal5876385_16384 := pair_interval_join sel valAt 5876385 8192 8192 pairTotal5884577_8192 pairTotal5876385_8192 okpairTotal5884577_8192 okpairTotal5876385_8192
def pairTotal5860001_32768 := pairTotal5876385_16384+pairTotal5860001_16384
theorem okpairTotal5860001_32768 : querySum sel valAt 5860001 32768=pairTotal5860001_32768 := pair_interval_join sel valAt 5860001 16384 16384 pairTotal5876385_16384 pairTotal5860001_16384 okpairTotal5876385_16384 okpairTotal5860001_16384
def pairTotal5892769_8192 := qv1417+qv1416
theorem okpairTotal5892769_8192 : querySum sel valAt 5892769 8192=pairTotal5892769_8192 := pair_interval_join sel valAt 5892769 4096 4096 qv1417 qv1416 qc1417 qc1416
def pairTotal5900961_8192 := qv1419+qv1418
theorem okpairTotal5900961_8192 : querySum sel valAt 5900961 8192=pairTotal5900961_8192 := pair_interval_join sel valAt 5900961 4096 4096 qv1419 qv1418 qc1419 qc1418
def pairTotal5892769_16384 := pairTotal5900961_8192+pairTotal5892769_8192
theorem okpairTotal5892769_16384 : querySum sel valAt 5892769 16384=pairTotal5892769_16384 := pair_interval_join sel valAt 5892769 8192 8192 pairTotal5900961_8192 pairTotal5892769_8192 okpairTotal5900961_8192 okpairTotal5892769_8192
def pairTotal5909153_8192 := qv1421+qv1420
theorem okpairTotal5909153_8192 : querySum sel valAt 5909153 8192=pairTotal5909153_8192 := pair_interval_join sel valAt 5909153 4096 4096 qv1421 qv1420 qc1421 qc1420
def pairTotal5917345_8192 := qv1423+qv1422
theorem okpairTotal5917345_8192 : querySum sel valAt 5917345 8192=pairTotal5917345_8192 := pair_interval_join sel valAt 5917345 4096 4096 qv1423 qv1422 qc1423 qc1422
def pairTotal5909153_16384 := pairTotal5917345_8192+pairTotal5909153_8192
theorem okpairTotal5909153_16384 : querySum sel valAt 5909153 16384=pairTotal5909153_16384 := pair_interval_join sel valAt 5909153 8192 8192 pairTotal5917345_8192 pairTotal5909153_8192 okpairTotal5917345_8192 okpairTotal5909153_8192
def pairTotal5892769_32768 := pairTotal5909153_16384+pairTotal5892769_16384
theorem okpairTotal5892769_32768 : querySum sel valAt 5892769 32768=pairTotal5892769_32768 := pair_interval_join sel valAt 5892769 16384 16384 pairTotal5909153_16384 pairTotal5892769_16384 okpairTotal5909153_16384 okpairTotal5892769_16384
def pairTotal5860001_65536 := pairTotal5892769_32768+pairTotal5860001_32768
theorem okpairTotal5860001_65536 : querySum sel valAt 5860001 65536=pairTotal5860001_65536 := pair_interval_join sel valAt 5860001 32768 32768 pairTotal5892769_32768 pairTotal5860001_32768 okpairTotal5892769_32768 okpairTotal5860001_32768
def pairTotal5925537_8192 := qv1425+qv1424
theorem okpairTotal5925537_8192 : querySum sel valAt 5925537 8192=pairTotal5925537_8192 := pair_interval_join sel valAt 5925537 4096 4096 qv1425 qv1424 qc1425 qc1424
def pairTotal5933729_8192 := qv1427+qv1426
theorem okpairTotal5933729_8192 : querySum sel valAt 5933729 8192=pairTotal5933729_8192 := pair_interval_join sel valAt 5933729 4096 4096 qv1427 qv1426 qc1427 qc1426
def pairTotal5925537_16384 := pairTotal5933729_8192+pairTotal5925537_8192
theorem okpairTotal5925537_16384 : querySum sel valAt 5925537 16384=pairTotal5925537_16384 := pair_interval_join sel valAt 5925537 8192 8192 pairTotal5933729_8192 pairTotal5925537_8192 okpairTotal5933729_8192 okpairTotal5925537_8192
def pairTotal5941921_8192 := qv1429+qv1428
theorem okpairTotal5941921_8192 : querySum sel valAt 5941921 8192=pairTotal5941921_8192 := pair_interval_join sel valAt 5941921 4096 4096 qv1429 qv1428 qc1429 qc1428
def pairTotal5950113_8192 := qv1431+qv1430
theorem okpairTotal5950113_8192 : querySum sel valAt 5950113 8192=pairTotal5950113_8192 := pair_interval_join sel valAt 5950113 4096 4096 qv1431 qv1430 qc1431 qc1430
def pairTotal5941921_16384 := pairTotal5950113_8192+pairTotal5941921_8192
theorem okpairTotal5941921_16384 : querySum sel valAt 5941921 16384=pairTotal5941921_16384 := pair_interval_join sel valAt 5941921 8192 8192 pairTotal5950113_8192 pairTotal5941921_8192 okpairTotal5950113_8192 okpairTotal5941921_8192
def pairTotal5925537_32768 := pairTotal5941921_16384+pairTotal5925537_16384
theorem okpairTotal5925537_32768 : querySum sel valAt 5925537 32768=pairTotal5925537_32768 := pair_interval_join sel valAt 5925537 16384 16384 pairTotal5941921_16384 pairTotal5925537_16384 okpairTotal5941921_16384 okpairTotal5925537_16384
def pairTotal5958305_8192 := qv1433+qv1432
theorem okpairTotal5958305_8192 : querySum sel valAt 5958305 8192=pairTotal5958305_8192 := pair_interval_join sel valAt 5958305 4096 4096 qv1433 qv1432 qc1433 qc1432
def pairTotal5966497_8192 := qv1435+qv1434
theorem okpairTotal5966497_8192 : querySum sel valAt 5966497 8192=pairTotal5966497_8192 := pair_interval_join sel valAt 5966497 4096 4096 qv1435 qv1434 qc1435 qc1434
def pairTotal5958305_16384 := pairTotal5966497_8192+pairTotal5958305_8192
theorem okpairTotal5958305_16384 : querySum sel valAt 5958305 16384=pairTotal5958305_16384 := pair_interval_join sel valAt 5958305 8192 8192 pairTotal5966497_8192 pairTotal5958305_8192 okpairTotal5966497_8192 okpairTotal5958305_8192
def pairTotal5974689_8192 := qv1437+qv1436
theorem okpairTotal5974689_8192 : querySum sel valAt 5974689 8192=pairTotal5974689_8192 := pair_interval_join sel valAt 5974689 4096 4096 qv1437 qv1436 qc1437 qc1436
def pairTotal5982881_8192 := qv1439+qv1438
theorem okpairTotal5982881_8192 : querySum sel valAt 5982881 8192=pairTotal5982881_8192 := pair_interval_join sel valAt 5982881 4096 4096 qv1439 qv1438 qc1439 qc1438
def pairTotal5974689_16384 := pairTotal5982881_8192+pairTotal5974689_8192
theorem okpairTotal5974689_16384 : querySum sel valAt 5974689 16384=pairTotal5974689_16384 := pair_interval_join sel valAt 5974689 8192 8192 pairTotal5982881_8192 pairTotal5974689_8192 okpairTotal5982881_8192 okpairTotal5974689_8192
def pairTotal5958305_32768 := pairTotal5974689_16384+pairTotal5958305_16384
theorem okpairTotal5958305_32768 : querySum sel valAt 5958305 32768=pairTotal5958305_32768 := pair_interval_join sel valAt 5958305 16384 16384 pairTotal5974689_16384 pairTotal5958305_16384 okpairTotal5974689_16384 okpairTotal5958305_16384
def pairTotal5925537_65536 := pairTotal5958305_32768+pairTotal5925537_32768
theorem okpairTotal5925537_65536 : querySum sel valAt 5925537 65536=pairTotal5925537_65536 := pair_interval_join sel valAt 5925537 32768 32768 pairTotal5958305_32768 pairTotal5925537_32768 okpairTotal5958305_32768 okpairTotal5925537_32768
def pairTotal5860001_131072 := pairTotal5925537_65536+pairTotal5860001_65536
theorem okpairTotal5860001_131072 : querySum sel valAt 5860001 131072=pairTotal5860001_131072 := pair_interval_join sel valAt 5860001 65536 65536 pairTotal5925537_65536 pairTotal5860001_65536 okpairTotal5925537_65536 okpairTotal5860001_65536
def pairTotal5991073_8192 := qv1441+qv1440
theorem okpairTotal5991073_8192 : querySum sel valAt 5991073 8192=pairTotal5991073_8192 := pair_interval_join sel valAt 5991073 4096 4096 qv1441 qv1440 qc1441 qc1440
def pairTotal5999265_8192 := qv1443+qv1442
theorem okpairTotal5999265_8192 : querySum sel valAt 5999265 8192=pairTotal5999265_8192 := pair_interval_join sel valAt 5999265 4096 4096 qv1443 qv1442 qc1443 qc1442
def pairTotal5991073_16384 := pairTotal5999265_8192+pairTotal5991073_8192
theorem okpairTotal5991073_16384 : querySum sel valAt 5991073 16384=pairTotal5991073_16384 := pair_interval_join sel valAt 5991073 8192 8192 pairTotal5999265_8192 pairTotal5991073_8192 okpairTotal5999265_8192 okpairTotal5991073_8192
def pairTotal6007457_8192 := qv1445+qv1444
theorem okpairTotal6007457_8192 : querySum sel valAt 6007457 8192=pairTotal6007457_8192 := pair_interval_join sel valAt 6007457 4096 4096 qv1445 qv1444 qc1445 qc1444
def pairTotal6015649_8192 := qv1447+qv1446
theorem okpairTotal6015649_8192 : querySum sel valAt 6015649 8192=pairTotal6015649_8192 := pair_interval_join sel valAt 6015649 4096 4096 qv1447 qv1446 qc1447 qc1446
def pairTotal6007457_16384 := pairTotal6015649_8192+pairTotal6007457_8192
theorem okpairTotal6007457_16384 : querySum sel valAt 6007457 16384=pairTotal6007457_16384 := pair_interval_join sel valAt 6007457 8192 8192 pairTotal6015649_8192 pairTotal6007457_8192 okpairTotal6015649_8192 okpairTotal6007457_8192
def pairTotal5991073_32768 := pairTotal6007457_16384+pairTotal5991073_16384
theorem okpairTotal5991073_32768 : querySum sel valAt 5991073 32768=pairTotal5991073_32768 := pair_interval_join sel valAt 5991073 16384 16384 pairTotal6007457_16384 pairTotal5991073_16384 okpairTotal6007457_16384 okpairTotal5991073_16384
def pairTotal6023841_8192 := qv1449+qv1448
theorem okpairTotal6023841_8192 : querySum sel valAt 6023841 8192=pairTotal6023841_8192 := pair_interval_join sel valAt 6023841 4096 4096 qv1449 qv1448 qc1449 qc1448
def pairTotal6032033_8192 := qv1451+qv1450
theorem okpairTotal6032033_8192 : querySum sel valAt 6032033 8192=pairTotal6032033_8192 := pair_interval_join sel valAt 6032033 4096 4096 qv1451 qv1450 qc1451 qc1450
def pairTotal6023841_16384 := pairTotal6032033_8192+pairTotal6023841_8192
theorem okpairTotal6023841_16384 : querySum sel valAt 6023841 16384=pairTotal6023841_16384 := pair_interval_join sel valAt 6023841 8192 8192 pairTotal6032033_8192 pairTotal6023841_8192 okpairTotal6032033_8192 okpairTotal6023841_8192
def pairTotal6040225_8192 := qv1453+qv1452
theorem okpairTotal6040225_8192 : querySum sel valAt 6040225 8192=pairTotal6040225_8192 := pair_interval_join sel valAt 6040225 4096 4096 qv1453 qv1452 qc1453 qc1452
def pairTotal6048417_8192 := qv1455+qv1454
theorem okpairTotal6048417_8192 : querySum sel valAt 6048417 8192=pairTotal6048417_8192 := pair_interval_join sel valAt 6048417 4096 4096 qv1455 qv1454 qc1455 qc1454
def pairTotal6040225_16384 := pairTotal6048417_8192+pairTotal6040225_8192
theorem okpairTotal6040225_16384 : querySum sel valAt 6040225 16384=pairTotal6040225_16384 := pair_interval_join sel valAt 6040225 8192 8192 pairTotal6048417_8192 pairTotal6040225_8192 okpairTotal6048417_8192 okpairTotal6040225_8192
def pairTotal6023841_32768 := pairTotal6040225_16384+pairTotal6023841_16384
theorem okpairTotal6023841_32768 : querySum sel valAt 6023841 32768=pairTotal6023841_32768 := pair_interval_join sel valAt 6023841 16384 16384 pairTotal6040225_16384 pairTotal6023841_16384 okpairTotal6040225_16384 okpairTotal6023841_16384
def pairTotal5991073_65536 := pairTotal6023841_32768+pairTotal5991073_32768
theorem okpairTotal5991073_65536 : querySum sel valAt 5991073 65536=pairTotal5991073_65536 := pair_interval_join sel valAt 5991073 32768 32768 pairTotal6023841_32768 pairTotal5991073_32768 okpairTotal6023841_32768 okpairTotal5991073_32768
def pairTotal6056609_8192 := qv1457+qv1456
theorem okpairTotal6056609_8192 : querySum sel valAt 6056609 8192=pairTotal6056609_8192 := pair_interval_join sel valAt 6056609 4096 4096 qv1457 qv1456 qc1457 qc1456
def pairTotal6064801_8192 := qv1459+qv1458
theorem okpairTotal6064801_8192 : querySum sel valAt 6064801 8192=pairTotal6064801_8192 := pair_interval_join sel valAt 6064801 4096 4096 qv1459 qv1458 qc1459 qc1458
def pairTotal6056609_16384 := pairTotal6064801_8192+pairTotal6056609_8192
theorem okpairTotal6056609_16384 : querySum sel valAt 6056609 16384=pairTotal6056609_16384 := pair_interval_join sel valAt 6056609 8192 8192 pairTotal6064801_8192 pairTotal6056609_8192 okpairTotal6064801_8192 okpairTotal6056609_8192
def pairTotal6072993_8192 := qv1461+qv1460
theorem okpairTotal6072993_8192 : querySum sel valAt 6072993 8192=pairTotal6072993_8192 := pair_interval_join sel valAt 6072993 4096 4096 qv1461 qv1460 qc1461 qc1460
def pairTotal6081185_8192 := qv1463+qv1462
theorem okpairTotal6081185_8192 : querySum sel valAt 6081185 8192=pairTotal6081185_8192 := pair_interval_join sel valAt 6081185 4096 4096 qv1463 qv1462 qc1463 qc1462
def pairTotal6072993_16384 := pairTotal6081185_8192+pairTotal6072993_8192
theorem okpairTotal6072993_16384 : querySum sel valAt 6072993 16384=pairTotal6072993_16384 := pair_interval_join sel valAt 6072993 8192 8192 pairTotal6081185_8192 pairTotal6072993_8192 okpairTotal6081185_8192 okpairTotal6072993_8192
def pairTotal6056609_32768 := pairTotal6072993_16384+pairTotal6056609_16384
theorem okpairTotal6056609_32768 : querySum sel valAt 6056609 32768=pairTotal6056609_32768 := pair_interval_join sel valAt 6056609 16384 16384 pairTotal6072993_16384 pairTotal6056609_16384 okpairTotal6072993_16384 okpairTotal6056609_16384
def pairTotal6089377_8192 := qv1465+qv1464
theorem okpairTotal6089377_8192 : querySum sel valAt 6089377 8192=pairTotal6089377_8192 := pair_interval_join sel valAt 6089377 4096 4096 qv1465 qv1464 qc1465 qc1464
def pairTotal6097569_8192 := qv1467+qv1466
theorem okpairTotal6097569_8192 : querySum sel valAt 6097569 8192=pairTotal6097569_8192 := pair_interval_join sel valAt 6097569 4096 4096 qv1467 qv1466 qc1467 qc1466
def pairTotal6089377_16384 := pairTotal6097569_8192+pairTotal6089377_8192
theorem okpairTotal6089377_16384 : querySum sel valAt 6089377 16384=pairTotal6089377_16384 := pair_interval_join sel valAt 6089377 8192 8192 pairTotal6097569_8192 pairTotal6089377_8192 okpairTotal6097569_8192 okpairTotal6089377_8192
def pairTotal6105761_8192 := qv1469+qv1468
theorem okpairTotal6105761_8192 : querySum sel valAt 6105761 8192=pairTotal6105761_8192 := pair_interval_join sel valAt 6105761 4096 4096 qv1469 qv1468 qc1469 qc1468
def pairTotal6113953_8192 := qv1471+qv1470
theorem okpairTotal6113953_8192 : querySum sel valAt 6113953 8192=pairTotal6113953_8192 := pair_interval_join sel valAt 6113953 4096 4096 qv1471 qv1470 qc1471 qc1470
def pairTotal6105761_16384 := pairTotal6113953_8192+pairTotal6105761_8192
theorem okpairTotal6105761_16384 : querySum sel valAt 6105761 16384=pairTotal6105761_16384 := pair_interval_join sel valAt 6105761 8192 8192 pairTotal6113953_8192 pairTotal6105761_8192 okpairTotal6113953_8192 okpairTotal6105761_8192
def pairTotal6089377_32768 := pairTotal6105761_16384+pairTotal6089377_16384
theorem okpairTotal6089377_32768 : querySum sel valAt 6089377 32768=pairTotal6089377_32768 := pair_interval_join sel valAt 6089377 16384 16384 pairTotal6105761_16384 pairTotal6089377_16384 okpairTotal6105761_16384 okpairTotal6089377_16384
def pairTotal6056609_65536 := pairTotal6089377_32768+pairTotal6056609_32768
theorem okpairTotal6056609_65536 : querySum sel valAt 6056609 65536=pairTotal6056609_65536 := pair_interval_join sel valAt 6056609 32768 32768 pairTotal6089377_32768 pairTotal6056609_32768 okpairTotal6089377_32768 okpairTotal6056609_32768
def pairTotal5991073_131072 := pairTotal6056609_65536+pairTotal5991073_65536
theorem okpairTotal5991073_131072 : querySum sel valAt 5991073 131072=pairTotal5991073_131072 := pair_interval_join sel valAt 5991073 65536 65536 pairTotal6056609_65536 pairTotal5991073_65536 okpairTotal6056609_65536 okpairTotal5991073_65536
def pairTotal5860001_262144 := pairTotal5991073_131072+pairTotal5860001_131072
theorem okpairTotal5860001_262144 : querySum sel valAt 5860001 262144=pairTotal5860001_262144 := pair_interval_join sel valAt 5860001 131072 131072 pairTotal5991073_131072 pairTotal5860001_131072 okpairTotal5991073_131072 okpairTotal5860001_131072
def pairTotal6122145_8192 := qv1473+qv1472
theorem okpairTotal6122145_8192 : querySum sel valAt 6122145 8192=pairTotal6122145_8192 := pair_interval_join sel valAt 6122145 4096 4096 qv1473 qv1472 qc1473 qc1472
def pairTotal6130337_8192 := qv1475+qv1474
theorem okpairTotal6130337_8192 : querySum sel valAt 6130337 8192=pairTotal6130337_8192 := pair_interval_join sel valAt 6130337 4096 4096 qv1475 qv1474 qc1475 qc1474
def pairTotal6122145_16384 := pairTotal6130337_8192+pairTotal6122145_8192
theorem okpairTotal6122145_16384 : querySum sel valAt 6122145 16384=pairTotal6122145_16384 := pair_interval_join sel valAt 6122145 8192 8192 pairTotal6130337_8192 pairTotal6122145_8192 okpairTotal6130337_8192 okpairTotal6122145_8192
def pairTotal6138529_8192 := qv1477+qv1476
theorem okpairTotal6138529_8192 : querySum sel valAt 6138529 8192=pairTotal6138529_8192 := pair_interval_join sel valAt 6138529 4096 4096 qv1477 qv1476 qc1477 qc1476
def pairTotal6146721_8192 := qv1479+qv1478
theorem okpairTotal6146721_8192 : querySum sel valAt 6146721 8192=pairTotal6146721_8192 := pair_interval_join sel valAt 6146721 4096 4096 qv1479 qv1478 qc1479 qc1478
def pairTotal6138529_16384 := pairTotal6146721_8192+pairTotal6138529_8192
theorem okpairTotal6138529_16384 : querySum sel valAt 6138529 16384=pairTotal6138529_16384 := pair_interval_join sel valAt 6138529 8192 8192 pairTotal6146721_8192 pairTotal6138529_8192 okpairTotal6146721_8192 okpairTotal6138529_8192
def pairTotal6122145_32768 := pairTotal6138529_16384+pairTotal6122145_16384
theorem okpairTotal6122145_32768 : querySum sel valAt 6122145 32768=pairTotal6122145_32768 := pair_interval_join sel valAt 6122145 16384 16384 pairTotal6138529_16384 pairTotal6122145_16384 okpairTotal6138529_16384 okpairTotal6122145_16384
def pairTotal6154913_8192 := qv1481+qv1480
theorem okpairTotal6154913_8192 : querySum sel valAt 6154913 8192=pairTotal6154913_8192 := pair_interval_join sel valAt 6154913 4096 4096 qv1481 qv1480 qc1481 qc1480
def pairTotal6163105_8192 := qv1483+qv1482
theorem okpairTotal6163105_8192 : querySum sel valAt 6163105 8192=pairTotal6163105_8192 := pair_interval_join sel valAt 6163105 4096 4096 qv1483 qv1482 qc1483 qc1482
def pairTotal6154913_16384 := pairTotal6163105_8192+pairTotal6154913_8192
theorem okpairTotal6154913_16384 : querySum sel valAt 6154913 16384=pairTotal6154913_16384 := pair_interval_join sel valAt 6154913 8192 8192 pairTotal6163105_8192 pairTotal6154913_8192 okpairTotal6163105_8192 okpairTotal6154913_8192
def pairTotal6171297_8192 := qv1485+qv1484
theorem okpairTotal6171297_8192 : querySum sel valAt 6171297 8192=pairTotal6171297_8192 := pair_interval_join sel valAt 6171297 4096 4096 qv1485 qv1484 qc1485 qc1484
def pairTotal6179489_8192 := qv1487+qv1486
theorem okpairTotal6179489_8192 : querySum sel valAt 6179489 8192=pairTotal6179489_8192 := pair_interval_join sel valAt 6179489 4096 4096 qv1487 qv1486 qc1487 qc1486
def pairTotal6171297_16384 := pairTotal6179489_8192+pairTotal6171297_8192
theorem okpairTotal6171297_16384 : querySum sel valAt 6171297 16384=pairTotal6171297_16384 := pair_interval_join sel valAt 6171297 8192 8192 pairTotal6179489_8192 pairTotal6171297_8192 okpairTotal6179489_8192 okpairTotal6171297_8192
def pairTotal6154913_32768 := pairTotal6171297_16384+pairTotal6154913_16384
theorem okpairTotal6154913_32768 : querySum sel valAt 6154913 32768=pairTotal6154913_32768 := pair_interval_join sel valAt 6154913 16384 16384 pairTotal6171297_16384 pairTotal6154913_16384 okpairTotal6171297_16384 okpairTotal6154913_16384
def pairTotal6122145_65536 := pairTotal6154913_32768+pairTotal6122145_32768
theorem okpairTotal6122145_65536 : querySum sel valAt 6122145 65536=pairTotal6122145_65536 := pair_interval_join sel valAt 6122145 32768 32768 pairTotal6154913_32768 pairTotal6122145_32768 okpairTotal6154913_32768 okpairTotal6122145_32768
def pairTotal6187681_8192 := qv1489+qv1488
theorem okpairTotal6187681_8192 : querySum sel valAt 6187681 8192=pairTotal6187681_8192 := pair_interval_join sel valAt 6187681 4096 4096 qv1489 qv1488 qc1489 qc1488
def pairTotal6195873_8192 := qv1491+qv1490
theorem okpairTotal6195873_8192 : querySum sel valAt 6195873 8192=pairTotal6195873_8192 := pair_interval_join sel valAt 6195873 4096 4096 qv1491 qv1490 qc1491 qc1490
def pairTotal6187681_16384 := pairTotal6195873_8192+pairTotal6187681_8192
theorem okpairTotal6187681_16384 : querySum sel valAt 6187681 16384=pairTotal6187681_16384 := pair_interval_join sel valAt 6187681 8192 8192 pairTotal6195873_8192 pairTotal6187681_8192 okpairTotal6195873_8192 okpairTotal6187681_8192
def pairTotal6204065_8192 := qv1493+qv1492
theorem okpairTotal6204065_8192 : querySum sel valAt 6204065 8192=pairTotal6204065_8192 := pair_interval_join sel valAt 6204065 4096 4096 qv1493 qv1492 qc1493 qc1492
def pairTotal6212257_8192 := qv1495+qv1494
theorem okpairTotal6212257_8192 : querySum sel valAt 6212257 8192=pairTotal6212257_8192 := pair_interval_join sel valAt 6212257 4096 4096 qv1495 qv1494 qc1495 qc1494
def pairTotal6204065_16384 := pairTotal6212257_8192+pairTotal6204065_8192
theorem okpairTotal6204065_16384 : querySum sel valAt 6204065 16384=pairTotal6204065_16384 := pair_interval_join sel valAt 6204065 8192 8192 pairTotal6212257_8192 pairTotal6204065_8192 okpairTotal6212257_8192 okpairTotal6204065_8192
def pairTotal6187681_32768 := pairTotal6204065_16384+pairTotal6187681_16384
theorem okpairTotal6187681_32768 : querySum sel valAt 6187681 32768=pairTotal6187681_32768 := pair_interval_join sel valAt 6187681 16384 16384 pairTotal6204065_16384 pairTotal6187681_16384 okpairTotal6204065_16384 okpairTotal6187681_16384
def pairTotal6220449_8192 := qv1497+qv1496
theorem okpairTotal6220449_8192 : querySum sel valAt 6220449 8192=pairTotal6220449_8192 := pair_interval_join sel valAt 6220449 4096 4096 qv1497 qv1496 qc1497 qc1496
def pairTotal6228641_8192 := qv1499+qv1498
theorem okpairTotal6228641_8192 : querySum sel valAt 6228641 8192=pairTotal6228641_8192 := pair_interval_join sel valAt 6228641 4096 4096 qv1499 qv1498 qc1499 qc1498
def pairTotal6220449_16384 := pairTotal6228641_8192+pairTotal6220449_8192
theorem okpairTotal6220449_16384 : querySum sel valAt 6220449 16384=pairTotal6220449_16384 := pair_interval_join sel valAt 6220449 8192 8192 pairTotal6228641_8192 pairTotal6220449_8192 okpairTotal6228641_8192 okpairTotal6220449_8192
def pairTotal6236833_8192 := qv1501+qv1500
theorem okpairTotal6236833_8192 : querySum sel valAt 6236833 8192=pairTotal6236833_8192 := pair_interval_join sel valAt 6236833 4096 4096 qv1501 qv1500 qc1501 qc1500
def pairTotal6245025_8192 := qv1503+qv1502
theorem okpairTotal6245025_8192 : querySum sel valAt 6245025 8192=pairTotal6245025_8192 := pair_interval_join sel valAt 6245025 4096 4096 qv1503 qv1502 qc1503 qc1502
def pairTotal6236833_16384 := pairTotal6245025_8192+pairTotal6236833_8192
theorem okpairTotal6236833_16384 : querySum sel valAt 6236833 16384=pairTotal6236833_16384 := pair_interval_join sel valAt 6236833 8192 8192 pairTotal6245025_8192 pairTotal6236833_8192 okpairTotal6245025_8192 okpairTotal6236833_8192
def pairTotal6220449_32768 := pairTotal6236833_16384+pairTotal6220449_16384
theorem okpairTotal6220449_32768 : querySum sel valAt 6220449 32768=pairTotal6220449_32768 := pair_interval_join sel valAt 6220449 16384 16384 pairTotal6236833_16384 pairTotal6220449_16384 okpairTotal6236833_16384 okpairTotal6220449_16384
def pairTotal6187681_65536 := pairTotal6220449_32768+pairTotal6187681_32768
theorem okpairTotal6187681_65536 : querySum sel valAt 6187681 65536=pairTotal6187681_65536 := pair_interval_join sel valAt 6187681 32768 32768 pairTotal6220449_32768 pairTotal6187681_32768 okpairTotal6220449_32768 okpairTotal6187681_32768
def pairTotal6122145_131072 := pairTotal6187681_65536+pairTotal6122145_65536
theorem okpairTotal6122145_131072 : querySum sel valAt 6122145 131072=pairTotal6122145_131072 := pair_interval_join sel valAt 6122145 65536 65536 pairTotal6187681_65536 pairTotal6122145_65536 okpairTotal6187681_65536 okpairTotal6122145_65536
def pairTotal6253217_8192 := qv1505+qv1504
theorem okpairTotal6253217_8192 : querySum sel valAt 6253217 8192=pairTotal6253217_8192 := pair_interval_join sel valAt 6253217 4096 4096 qv1505 qv1504 qc1505 qc1504
def pairTotal6261409_8192 := qv1507+qv1506
theorem okpairTotal6261409_8192 : querySum sel valAt 6261409 8192=pairTotal6261409_8192 := pair_interval_join sel valAt 6261409 4096 4096 qv1507 qv1506 qc1507 qc1506
def pairTotal6253217_16384 := pairTotal6261409_8192+pairTotal6253217_8192
theorem okpairTotal6253217_16384 : querySum sel valAt 6253217 16384=pairTotal6253217_16384 := pair_interval_join sel valAt 6253217 8192 8192 pairTotal6261409_8192 pairTotal6253217_8192 okpairTotal6261409_8192 okpairTotal6253217_8192
def pairTotal6269601_8192 := qv1509+qv1508
theorem okpairTotal6269601_8192 : querySum sel valAt 6269601 8192=pairTotal6269601_8192 := pair_interval_join sel valAt 6269601 4096 4096 qv1509 qv1508 qc1509 qc1508
def pairTotal6277793_8192 := qv1511+qv1510
theorem okpairTotal6277793_8192 : querySum sel valAt 6277793 8192=pairTotal6277793_8192 := pair_interval_join sel valAt 6277793 4096 4096 qv1511 qv1510 qc1511 qc1510
def pairTotal6269601_16384 := pairTotal6277793_8192+pairTotal6269601_8192
theorem okpairTotal6269601_16384 : querySum sel valAt 6269601 16384=pairTotal6269601_16384 := pair_interval_join sel valAt 6269601 8192 8192 pairTotal6277793_8192 pairTotal6269601_8192 okpairTotal6277793_8192 okpairTotal6269601_8192
def pairTotal6253217_32768 := pairTotal6269601_16384+pairTotal6253217_16384
theorem okpairTotal6253217_32768 : querySum sel valAt 6253217 32768=pairTotal6253217_32768 := pair_interval_join sel valAt 6253217 16384 16384 pairTotal6269601_16384 pairTotal6253217_16384 okpairTotal6269601_16384 okpairTotal6253217_16384
def pairTotal6285985_8192 := qv1513+qv1512
theorem okpairTotal6285985_8192 : querySum sel valAt 6285985 8192=pairTotal6285985_8192 := pair_interval_join sel valAt 6285985 4096 4096 qv1513 qv1512 qc1513 qc1512
def pairTotal6294177_8192 := qv1515+qv1514
theorem okpairTotal6294177_8192 : querySum sel valAt 6294177 8192=pairTotal6294177_8192 := pair_interval_join sel valAt 6294177 4096 4096 qv1515 qv1514 qc1515 qc1514
def pairTotal6285985_16384 := pairTotal6294177_8192+pairTotal6285985_8192
theorem okpairTotal6285985_16384 : querySum sel valAt 6285985 16384=pairTotal6285985_16384 := pair_interval_join sel valAt 6285985 8192 8192 pairTotal6294177_8192 pairTotal6285985_8192 okpairTotal6294177_8192 okpairTotal6285985_8192
def pairTotal6302369_8192 := qv1517+qv1516
theorem okpairTotal6302369_8192 : querySum sel valAt 6302369 8192=pairTotal6302369_8192 := pair_interval_join sel valAt 6302369 4096 4096 qv1517 qv1516 qc1517 qc1516
def pairTotal6310561_8192 := qv1519+qv1518
theorem okpairTotal6310561_8192 : querySum sel valAt 6310561 8192=pairTotal6310561_8192 := pair_interval_join sel valAt 6310561 4096 4096 qv1519 qv1518 qc1519 qc1518
def pairTotal6302369_16384 := pairTotal6310561_8192+pairTotal6302369_8192
theorem okpairTotal6302369_16384 : querySum sel valAt 6302369 16384=pairTotal6302369_16384 := pair_interval_join sel valAt 6302369 8192 8192 pairTotal6310561_8192 pairTotal6302369_8192 okpairTotal6310561_8192 okpairTotal6302369_8192
def pairTotal6285985_32768 := pairTotal6302369_16384+pairTotal6285985_16384
theorem okpairTotal6285985_32768 : querySum sel valAt 6285985 32768=pairTotal6285985_32768 := pair_interval_join sel valAt 6285985 16384 16384 pairTotal6302369_16384 pairTotal6285985_16384 okpairTotal6302369_16384 okpairTotal6285985_16384
def pairTotal6253217_65536 := pairTotal6285985_32768+pairTotal6253217_32768
theorem okpairTotal6253217_65536 : querySum sel valAt 6253217 65536=pairTotal6253217_65536 := pair_interval_join sel valAt 6253217 32768 32768 pairTotal6285985_32768 pairTotal6253217_32768 okpairTotal6285985_32768 okpairTotal6253217_32768
def pairTotal6318753_8192 := qv1521+qv1520
theorem okpairTotal6318753_8192 : querySum sel valAt 6318753 8192=pairTotal6318753_8192 := pair_interval_join sel valAt 6318753 4096 4096 qv1521 qv1520 qc1521 qc1520
def pairTotal6326945_8192 := qv1523+qv1522
theorem okpairTotal6326945_8192 : querySum sel valAt 6326945 8192=pairTotal6326945_8192 := pair_interval_join sel valAt 6326945 4096 4096 qv1523 qv1522 qc1523 qc1522
def pairTotal6318753_16384 := pairTotal6326945_8192+pairTotal6318753_8192
theorem okpairTotal6318753_16384 : querySum sel valAt 6318753 16384=pairTotal6318753_16384 := pair_interval_join sel valAt 6318753 8192 8192 pairTotal6326945_8192 pairTotal6318753_8192 okpairTotal6326945_8192 okpairTotal6318753_8192
def pairTotal6335137_8192 := qv1525+qv1524
theorem okpairTotal6335137_8192 : querySum sel valAt 6335137 8192=pairTotal6335137_8192 := pair_interval_join sel valAt 6335137 4096 4096 qv1525 qv1524 qc1525 qc1524
def pairTotal6343329_8192 := qv1527+qv1526
theorem okpairTotal6343329_8192 : querySum sel valAt 6343329 8192=pairTotal6343329_8192 := pair_interval_join sel valAt 6343329 4096 4096 qv1527 qv1526 qc1527 qc1526
def pairTotal6335137_16384 := pairTotal6343329_8192+pairTotal6335137_8192
theorem okpairTotal6335137_16384 : querySum sel valAt 6335137 16384=pairTotal6335137_16384 := pair_interval_join sel valAt 6335137 8192 8192 pairTotal6343329_8192 pairTotal6335137_8192 okpairTotal6343329_8192 okpairTotal6335137_8192
def pairTotal6318753_32768 := pairTotal6335137_16384+pairTotal6318753_16384
theorem okpairTotal6318753_32768 : querySum sel valAt 6318753 32768=pairTotal6318753_32768 := pair_interval_join sel valAt 6318753 16384 16384 pairTotal6335137_16384 pairTotal6318753_16384 okpairTotal6335137_16384 okpairTotal6318753_16384
def pairTotal6351521_8192 := qv1529+qv1528
theorem okpairTotal6351521_8192 : querySum sel valAt 6351521 8192=pairTotal6351521_8192 := pair_interval_join sel valAt 6351521 4096 4096 qv1529 qv1528 qc1529 qc1528
def pairTotal6359713_8192 := qv1531+qv1530
theorem okpairTotal6359713_8192 : querySum sel valAt 6359713 8192=pairTotal6359713_8192 := pair_interval_join sel valAt 6359713 4096 4096 qv1531 qv1530 qc1531 qc1530
def pairTotal6351521_16384 := pairTotal6359713_8192+pairTotal6351521_8192
theorem okpairTotal6351521_16384 : querySum sel valAt 6351521 16384=pairTotal6351521_16384 := pair_interval_join sel valAt 6351521 8192 8192 pairTotal6359713_8192 pairTotal6351521_8192 okpairTotal6359713_8192 okpairTotal6351521_8192
def pairTotal6367905_8192 := qv1533+qv1532
theorem okpairTotal6367905_8192 : querySum sel valAt 6367905 8192=pairTotal6367905_8192 := pair_interval_join sel valAt 6367905 4096 4096 qv1533 qv1532 qc1533 qc1532
def pairTotal6376097_8192 := qv1535+qv1534
theorem okpairTotal6376097_8192 : querySum sel valAt 6376097 8192=pairTotal6376097_8192 := pair_interval_join sel valAt 6376097 4096 4096 qv1535 qv1534 qc1535 qc1534
def pairTotal6367905_16384 := pairTotal6376097_8192+pairTotal6367905_8192
theorem okpairTotal6367905_16384 : querySum sel valAt 6367905 16384=pairTotal6367905_16384 := pair_interval_join sel valAt 6367905 8192 8192 pairTotal6376097_8192 pairTotal6367905_8192 okpairTotal6376097_8192 okpairTotal6367905_8192
def pairTotal6351521_32768 := pairTotal6367905_16384+pairTotal6351521_16384
theorem okpairTotal6351521_32768 : querySum sel valAt 6351521 32768=pairTotal6351521_32768 := pair_interval_join sel valAt 6351521 16384 16384 pairTotal6367905_16384 pairTotal6351521_16384 okpairTotal6367905_16384 okpairTotal6351521_16384
def pairTotal6318753_65536 := pairTotal6351521_32768+pairTotal6318753_32768
theorem okpairTotal6318753_65536 : querySum sel valAt 6318753 65536=pairTotal6318753_65536 := pair_interval_join sel valAt 6318753 32768 32768 pairTotal6351521_32768 pairTotal6318753_32768 okpairTotal6351521_32768 okpairTotal6318753_32768
def pairTotal6253217_131072 := pairTotal6318753_65536+pairTotal6253217_65536
theorem okpairTotal6253217_131072 : querySum sel valAt 6253217 131072=pairTotal6253217_131072 := pair_interval_join sel valAt 6253217 65536 65536 pairTotal6318753_65536 pairTotal6253217_65536 okpairTotal6318753_65536 okpairTotal6253217_65536
def pairTotal6122145_262144 := pairTotal6253217_131072+pairTotal6122145_131072
theorem okpairTotal6122145_262144 : querySum sel valAt 6122145 262144=pairTotal6122145_262144 := pair_interval_join sel valAt 6122145 131072 131072 pairTotal6253217_131072 pairTotal6122145_131072 okpairTotal6253217_131072 okpairTotal6122145_131072
def pairTotal5860001_524288 := pairTotal6122145_262144+pairTotal5860001_262144
theorem okpairTotal5860001_524288 : querySum sel valAt 5860001 524288=pairTotal5860001_524288 := pair_interval_join sel valAt 5860001 262144 262144 pairTotal6122145_262144 pairTotal5860001_262144 okpairTotal6122145_262144 okpairTotal5860001_262144
end FiroozCount.WordCert14
