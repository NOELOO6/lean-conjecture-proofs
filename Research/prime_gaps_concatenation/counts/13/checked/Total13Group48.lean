import PairGroups
import Word13Q48
import Word13Q49
import Word13Q50
import Word13Q51
import Word13Q52
import Word13Q53
import Word13Q54
import Word13Q55
import Word13Q56
import Word13Q57
import Word13Q58
import Word13Q59
import Word13Q60
import Word13Q61
import Word13Q62
import Word13Q63
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal1615953_8192 := qv385+qv384
theorem okpairTotal1615953_8192 : querySum sel valAt 1615953 8192=pairTotal1615953_8192 := pair_interval_join sel valAt 1615953 4096 4096 qv385 qv384 qc385 qc384
def pairTotal1624145_8192 := qv387+qv386
theorem okpairTotal1624145_8192 : querySum sel valAt 1624145 8192=pairTotal1624145_8192 := pair_interval_join sel valAt 1624145 4096 4096 qv387 qv386 qc387 qc386
def pairTotal1615953_16384 := pairTotal1624145_8192+pairTotal1615953_8192
theorem okpairTotal1615953_16384 : querySum sel valAt 1615953 16384=pairTotal1615953_16384 := pair_interval_join sel valAt 1615953 8192 8192 pairTotal1624145_8192 pairTotal1615953_8192 okpairTotal1624145_8192 okpairTotal1615953_8192
def pairTotal1632337_8192 := qv389+qv388
theorem okpairTotal1632337_8192 : querySum sel valAt 1632337 8192=pairTotal1632337_8192 := pair_interval_join sel valAt 1632337 4096 4096 qv389 qv388 qc389 qc388
def pairTotal1640529_8192 := qv391+qv390
theorem okpairTotal1640529_8192 : querySum sel valAt 1640529 8192=pairTotal1640529_8192 := pair_interval_join sel valAt 1640529 4096 4096 qv391 qv390 qc391 qc390
def pairTotal1632337_16384 := pairTotal1640529_8192+pairTotal1632337_8192
theorem okpairTotal1632337_16384 : querySum sel valAt 1632337 16384=pairTotal1632337_16384 := pair_interval_join sel valAt 1632337 8192 8192 pairTotal1640529_8192 pairTotal1632337_8192 okpairTotal1640529_8192 okpairTotal1632337_8192
def pairTotal1615953_32768 := pairTotal1632337_16384+pairTotal1615953_16384
theorem okpairTotal1615953_32768 : querySum sel valAt 1615953 32768=pairTotal1615953_32768 := pair_interval_join sel valAt 1615953 16384 16384 pairTotal1632337_16384 pairTotal1615953_16384 okpairTotal1632337_16384 okpairTotal1615953_16384
def pairTotal1648721_8192 := qv393+qv392
theorem okpairTotal1648721_8192 : querySum sel valAt 1648721 8192=pairTotal1648721_8192 := pair_interval_join sel valAt 1648721 4096 4096 qv393 qv392 qc393 qc392
def pairTotal1656913_8192 := qv395+qv394
theorem okpairTotal1656913_8192 : querySum sel valAt 1656913 8192=pairTotal1656913_8192 := pair_interval_join sel valAt 1656913 4096 4096 qv395 qv394 qc395 qc394
def pairTotal1648721_16384 := pairTotal1656913_8192+pairTotal1648721_8192
theorem okpairTotal1648721_16384 : querySum sel valAt 1648721 16384=pairTotal1648721_16384 := pair_interval_join sel valAt 1648721 8192 8192 pairTotal1656913_8192 pairTotal1648721_8192 okpairTotal1656913_8192 okpairTotal1648721_8192
def pairTotal1665105_8192 := qv397+qv396
theorem okpairTotal1665105_8192 : querySum sel valAt 1665105 8192=pairTotal1665105_8192 := pair_interval_join sel valAt 1665105 4096 4096 qv397 qv396 qc397 qc396
def pairTotal1673297_8192 := qv399+qv398
theorem okpairTotal1673297_8192 : querySum sel valAt 1673297 8192=pairTotal1673297_8192 := pair_interval_join sel valAt 1673297 4096 4096 qv399 qv398 qc399 qc398
def pairTotal1665105_16384 := pairTotal1673297_8192+pairTotal1665105_8192
theorem okpairTotal1665105_16384 : querySum sel valAt 1665105 16384=pairTotal1665105_16384 := pair_interval_join sel valAt 1665105 8192 8192 pairTotal1673297_8192 pairTotal1665105_8192 okpairTotal1673297_8192 okpairTotal1665105_8192
def pairTotal1648721_32768 := pairTotal1665105_16384+pairTotal1648721_16384
theorem okpairTotal1648721_32768 : querySum sel valAt 1648721 32768=pairTotal1648721_32768 := pair_interval_join sel valAt 1648721 16384 16384 pairTotal1665105_16384 pairTotal1648721_16384 okpairTotal1665105_16384 okpairTotal1648721_16384
def pairTotal1615953_65536 := pairTotal1648721_32768+pairTotal1615953_32768
theorem okpairTotal1615953_65536 : querySum sel valAt 1615953 65536=pairTotal1615953_65536 := pair_interval_join sel valAt 1615953 32768 32768 pairTotal1648721_32768 pairTotal1615953_32768 okpairTotal1648721_32768 okpairTotal1615953_32768
def pairTotal1681489_8192 := qv401+qv400
theorem okpairTotal1681489_8192 : querySum sel valAt 1681489 8192=pairTotal1681489_8192 := pair_interval_join sel valAt 1681489 4096 4096 qv401 qv400 qc401 qc400
def pairTotal1689681_8192 := qv403+qv402
theorem okpairTotal1689681_8192 : querySum sel valAt 1689681 8192=pairTotal1689681_8192 := pair_interval_join sel valAt 1689681 4096 4096 qv403 qv402 qc403 qc402
def pairTotal1681489_16384 := pairTotal1689681_8192+pairTotal1681489_8192
theorem okpairTotal1681489_16384 : querySum sel valAt 1681489 16384=pairTotal1681489_16384 := pair_interval_join sel valAt 1681489 8192 8192 pairTotal1689681_8192 pairTotal1681489_8192 okpairTotal1689681_8192 okpairTotal1681489_8192
def pairTotal1697873_8192 := qv405+qv404
theorem okpairTotal1697873_8192 : querySum sel valAt 1697873 8192=pairTotal1697873_8192 := pair_interval_join sel valAt 1697873 4096 4096 qv405 qv404 qc405 qc404
def pairTotal1706065_8192 := qv407+qv406
theorem okpairTotal1706065_8192 : querySum sel valAt 1706065 8192=pairTotal1706065_8192 := pair_interval_join sel valAt 1706065 4096 4096 qv407 qv406 qc407 qc406
def pairTotal1697873_16384 := pairTotal1706065_8192+pairTotal1697873_8192
theorem okpairTotal1697873_16384 : querySum sel valAt 1697873 16384=pairTotal1697873_16384 := pair_interval_join sel valAt 1697873 8192 8192 pairTotal1706065_8192 pairTotal1697873_8192 okpairTotal1706065_8192 okpairTotal1697873_8192
def pairTotal1681489_32768 := pairTotal1697873_16384+pairTotal1681489_16384
theorem okpairTotal1681489_32768 : querySum sel valAt 1681489 32768=pairTotal1681489_32768 := pair_interval_join sel valAt 1681489 16384 16384 pairTotal1697873_16384 pairTotal1681489_16384 okpairTotal1697873_16384 okpairTotal1681489_16384
def pairTotal1714257_8192 := qv409+qv408
theorem okpairTotal1714257_8192 : querySum sel valAt 1714257 8192=pairTotal1714257_8192 := pair_interval_join sel valAt 1714257 4096 4096 qv409 qv408 qc409 qc408
def pairTotal1722449_8192 := qv411+qv410
theorem okpairTotal1722449_8192 : querySum sel valAt 1722449 8192=pairTotal1722449_8192 := pair_interval_join sel valAt 1722449 4096 4096 qv411 qv410 qc411 qc410
def pairTotal1714257_16384 := pairTotal1722449_8192+pairTotal1714257_8192
theorem okpairTotal1714257_16384 : querySum sel valAt 1714257 16384=pairTotal1714257_16384 := pair_interval_join sel valAt 1714257 8192 8192 pairTotal1722449_8192 pairTotal1714257_8192 okpairTotal1722449_8192 okpairTotal1714257_8192
def pairTotal1730641_8192 := qv413+qv412
theorem okpairTotal1730641_8192 : querySum sel valAt 1730641 8192=pairTotal1730641_8192 := pair_interval_join sel valAt 1730641 4096 4096 qv413 qv412 qc413 qc412
def pairTotal1738833_8192 := qv415+qv414
theorem okpairTotal1738833_8192 : querySum sel valAt 1738833 8192=pairTotal1738833_8192 := pair_interval_join sel valAt 1738833 4096 4096 qv415 qv414 qc415 qc414
def pairTotal1730641_16384 := pairTotal1738833_8192+pairTotal1730641_8192
theorem okpairTotal1730641_16384 : querySum sel valAt 1730641 16384=pairTotal1730641_16384 := pair_interval_join sel valAt 1730641 8192 8192 pairTotal1738833_8192 pairTotal1730641_8192 okpairTotal1738833_8192 okpairTotal1730641_8192
def pairTotal1714257_32768 := pairTotal1730641_16384+pairTotal1714257_16384
theorem okpairTotal1714257_32768 : querySum sel valAt 1714257 32768=pairTotal1714257_32768 := pair_interval_join sel valAt 1714257 16384 16384 pairTotal1730641_16384 pairTotal1714257_16384 okpairTotal1730641_16384 okpairTotal1714257_16384
def pairTotal1681489_65536 := pairTotal1714257_32768+pairTotal1681489_32768
theorem okpairTotal1681489_65536 : querySum sel valAt 1681489 65536=pairTotal1681489_65536 := pair_interval_join sel valAt 1681489 32768 32768 pairTotal1714257_32768 pairTotal1681489_32768 okpairTotal1714257_32768 okpairTotal1681489_32768
def pairTotal1615953_131072 := pairTotal1681489_65536+pairTotal1615953_65536
theorem okpairTotal1615953_131072 : querySum sel valAt 1615953 131072=pairTotal1615953_131072 := pair_interval_join sel valAt 1615953 65536 65536 pairTotal1681489_65536 pairTotal1615953_65536 okpairTotal1681489_65536 okpairTotal1615953_65536
def pairTotal1747025_8192 := qv417+qv416
theorem okpairTotal1747025_8192 : querySum sel valAt 1747025 8192=pairTotal1747025_8192 := pair_interval_join sel valAt 1747025 4096 4096 qv417 qv416 qc417 qc416
def pairTotal1755217_8192 := qv419+qv418
theorem okpairTotal1755217_8192 : querySum sel valAt 1755217 8192=pairTotal1755217_8192 := pair_interval_join sel valAt 1755217 4096 4096 qv419 qv418 qc419 qc418
def pairTotal1747025_16384 := pairTotal1755217_8192+pairTotal1747025_8192
theorem okpairTotal1747025_16384 : querySum sel valAt 1747025 16384=pairTotal1747025_16384 := pair_interval_join sel valAt 1747025 8192 8192 pairTotal1755217_8192 pairTotal1747025_8192 okpairTotal1755217_8192 okpairTotal1747025_8192
def pairTotal1763409_8192 := qv421+qv420
theorem okpairTotal1763409_8192 : querySum sel valAt 1763409 8192=pairTotal1763409_8192 := pair_interval_join sel valAt 1763409 4096 4096 qv421 qv420 qc421 qc420
def pairTotal1771601_8192 := qv423+qv422
theorem okpairTotal1771601_8192 : querySum sel valAt 1771601 8192=pairTotal1771601_8192 := pair_interval_join sel valAt 1771601 4096 4096 qv423 qv422 qc423 qc422
def pairTotal1763409_16384 := pairTotal1771601_8192+pairTotal1763409_8192
theorem okpairTotal1763409_16384 : querySum sel valAt 1763409 16384=pairTotal1763409_16384 := pair_interval_join sel valAt 1763409 8192 8192 pairTotal1771601_8192 pairTotal1763409_8192 okpairTotal1771601_8192 okpairTotal1763409_8192
def pairTotal1747025_32768 := pairTotal1763409_16384+pairTotal1747025_16384
theorem okpairTotal1747025_32768 : querySum sel valAt 1747025 32768=pairTotal1747025_32768 := pair_interval_join sel valAt 1747025 16384 16384 pairTotal1763409_16384 pairTotal1747025_16384 okpairTotal1763409_16384 okpairTotal1747025_16384
def pairTotal1779793_8192 := qv425+qv424
theorem okpairTotal1779793_8192 : querySum sel valAt 1779793 8192=pairTotal1779793_8192 := pair_interval_join sel valAt 1779793 4096 4096 qv425 qv424 qc425 qc424
def pairTotal1787985_8192 := qv427+qv426
theorem okpairTotal1787985_8192 : querySum sel valAt 1787985 8192=pairTotal1787985_8192 := pair_interval_join sel valAt 1787985 4096 4096 qv427 qv426 qc427 qc426
def pairTotal1779793_16384 := pairTotal1787985_8192+pairTotal1779793_8192
theorem okpairTotal1779793_16384 : querySum sel valAt 1779793 16384=pairTotal1779793_16384 := pair_interval_join sel valAt 1779793 8192 8192 pairTotal1787985_8192 pairTotal1779793_8192 okpairTotal1787985_8192 okpairTotal1779793_8192
def pairTotal1796177_8192 := qv429+qv428
theorem okpairTotal1796177_8192 : querySum sel valAt 1796177 8192=pairTotal1796177_8192 := pair_interval_join sel valAt 1796177 4096 4096 qv429 qv428 qc429 qc428
def pairTotal1804369_8192 := qv431+qv430
theorem okpairTotal1804369_8192 : querySum sel valAt 1804369 8192=pairTotal1804369_8192 := pair_interval_join sel valAt 1804369 4096 4096 qv431 qv430 qc431 qc430
def pairTotal1796177_16384 := pairTotal1804369_8192+pairTotal1796177_8192
theorem okpairTotal1796177_16384 : querySum sel valAt 1796177 16384=pairTotal1796177_16384 := pair_interval_join sel valAt 1796177 8192 8192 pairTotal1804369_8192 pairTotal1796177_8192 okpairTotal1804369_8192 okpairTotal1796177_8192
def pairTotal1779793_32768 := pairTotal1796177_16384+pairTotal1779793_16384
theorem okpairTotal1779793_32768 : querySum sel valAt 1779793 32768=pairTotal1779793_32768 := pair_interval_join sel valAt 1779793 16384 16384 pairTotal1796177_16384 pairTotal1779793_16384 okpairTotal1796177_16384 okpairTotal1779793_16384
def pairTotal1747025_65536 := pairTotal1779793_32768+pairTotal1747025_32768
theorem okpairTotal1747025_65536 : querySum sel valAt 1747025 65536=pairTotal1747025_65536 := pair_interval_join sel valAt 1747025 32768 32768 pairTotal1779793_32768 pairTotal1747025_32768 okpairTotal1779793_32768 okpairTotal1747025_32768
def pairTotal1812561_8192 := qv433+qv432
theorem okpairTotal1812561_8192 : querySum sel valAt 1812561 8192=pairTotal1812561_8192 := pair_interval_join sel valAt 1812561 4096 4096 qv433 qv432 qc433 qc432
def pairTotal1820753_8192 := qv435+qv434
theorem okpairTotal1820753_8192 : querySum sel valAt 1820753 8192=pairTotal1820753_8192 := pair_interval_join sel valAt 1820753 4096 4096 qv435 qv434 qc435 qc434
def pairTotal1812561_16384 := pairTotal1820753_8192+pairTotal1812561_8192
theorem okpairTotal1812561_16384 : querySum sel valAt 1812561 16384=pairTotal1812561_16384 := pair_interval_join sel valAt 1812561 8192 8192 pairTotal1820753_8192 pairTotal1812561_8192 okpairTotal1820753_8192 okpairTotal1812561_8192
def pairTotal1828945_8192 := qv437+qv436
theorem okpairTotal1828945_8192 : querySum sel valAt 1828945 8192=pairTotal1828945_8192 := pair_interval_join sel valAt 1828945 4096 4096 qv437 qv436 qc437 qc436
def pairTotal1837137_8192 := qv439+qv438
theorem okpairTotal1837137_8192 : querySum sel valAt 1837137 8192=pairTotal1837137_8192 := pair_interval_join sel valAt 1837137 4096 4096 qv439 qv438 qc439 qc438
def pairTotal1828945_16384 := pairTotal1837137_8192+pairTotal1828945_8192
theorem okpairTotal1828945_16384 : querySum sel valAt 1828945 16384=pairTotal1828945_16384 := pair_interval_join sel valAt 1828945 8192 8192 pairTotal1837137_8192 pairTotal1828945_8192 okpairTotal1837137_8192 okpairTotal1828945_8192
def pairTotal1812561_32768 := pairTotal1828945_16384+pairTotal1812561_16384
theorem okpairTotal1812561_32768 : querySum sel valAt 1812561 32768=pairTotal1812561_32768 := pair_interval_join sel valAt 1812561 16384 16384 pairTotal1828945_16384 pairTotal1812561_16384 okpairTotal1828945_16384 okpairTotal1812561_16384
def pairTotal1845329_8192 := qv441+qv440
theorem okpairTotal1845329_8192 : querySum sel valAt 1845329 8192=pairTotal1845329_8192 := pair_interval_join sel valAt 1845329 4096 4096 qv441 qv440 qc441 qc440
def pairTotal1853521_8192 := qv443+qv442
theorem okpairTotal1853521_8192 : querySum sel valAt 1853521 8192=pairTotal1853521_8192 := pair_interval_join sel valAt 1853521 4096 4096 qv443 qv442 qc443 qc442
def pairTotal1845329_16384 := pairTotal1853521_8192+pairTotal1845329_8192
theorem okpairTotal1845329_16384 : querySum sel valAt 1845329 16384=pairTotal1845329_16384 := pair_interval_join sel valAt 1845329 8192 8192 pairTotal1853521_8192 pairTotal1845329_8192 okpairTotal1853521_8192 okpairTotal1845329_8192
def pairTotal1861713_8192 := qv445+qv444
theorem okpairTotal1861713_8192 : querySum sel valAt 1861713 8192=pairTotal1861713_8192 := pair_interval_join sel valAt 1861713 4096 4096 qv445 qv444 qc445 qc444
def pairTotal1869905_8192 := qv447+qv446
theorem okpairTotal1869905_8192 : querySum sel valAt 1869905 8192=pairTotal1869905_8192 := pair_interval_join sel valAt 1869905 4096 4096 qv447 qv446 qc447 qc446
def pairTotal1861713_16384 := pairTotal1869905_8192+pairTotal1861713_8192
theorem okpairTotal1861713_16384 : querySum sel valAt 1861713 16384=pairTotal1861713_16384 := pair_interval_join sel valAt 1861713 8192 8192 pairTotal1869905_8192 pairTotal1861713_8192 okpairTotal1869905_8192 okpairTotal1861713_8192
def pairTotal1845329_32768 := pairTotal1861713_16384+pairTotal1845329_16384
theorem okpairTotal1845329_32768 : querySum sel valAt 1845329 32768=pairTotal1845329_32768 := pair_interval_join sel valAt 1845329 16384 16384 pairTotal1861713_16384 pairTotal1845329_16384 okpairTotal1861713_16384 okpairTotal1845329_16384
def pairTotal1812561_65536 := pairTotal1845329_32768+pairTotal1812561_32768
theorem okpairTotal1812561_65536 : querySum sel valAt 1812561 65536=pairTotal1812561_65536 := pair_interval_join sel valAt 1812561 32768 32768 pairTotal1845329_32768 pairTotal1812561_32768 okpairTotal1845329_32768 okpairTotal1812561_32768
def pairTotal1747025_131072 := pairTotal1812561_65536+pairTotal1747025_65536
theorem okpairTotal1747025_131072 : querySum sel valAt 1747025 131072=pairTotal1747025_131072 := pair_interval_join sel valAt 1747025 65536 65536 pairTotal1812561_65536 pairTotal1747025_65536 okpairTotal1812561_65536 okpairTotal1747025_65536
def pairTotal1615953_262144 := pairTotal1747025_131072+pairTotal1615953_131072
theorem okpairTotal1615953_262144 : querySum sel valAt 1615953 262144=pairTotal1615953_262144 := pair_interval_join sel valAt 1615953 131072 131072 pairTotal1747025_131072 pairTotal1615953_131072 okpairTotal1747025_131072 okpairTotal1615953_131072
def pairTotal1878097_8192 := qv449+qv448
theorem okpairTotal1878097_8192 : querySum sel valAt 1878097 8192=pairTotal1878097_8192 := pair_interval_join sel valAt 1878097 4096 4096 qv449 qv448 qc449 qc448
def pairTotal1886289_8192 := qv451+qv450
theorem okpairTotal1886289_8192 : querySum sel valAt 1886289 8192=pairTotal1886289_8192 := pair_interval_join sel valAt 1886289 4096 4096 qv451 qv450 qc451 qc450
def pairTotal1878097_16384 := pairTotal1886289_8192+pairTotal1878097_8192
theorem okpairTotal1878097_16384 : querySum sel valAt 1878097 16384=pairTotal1878097_16384 := pair_interval_join sel valAt 1878097 8192 8192 pairTotal1886289_8192 pairTotal1878097_8192 okpairTotal1886289_8192 okpairTotal1878097_8192
def pairTotal1894481_8192 := qv453+qv452
theorem okpairTotal1894481_8192 : querySum sel valAt 1894481 8192=pairTotal1894481_8192 := pair_interval_join sel valAt 1894481 4096 4096 qv453 qv452 qc453 qc452
def pairTotal1902673_8192 := qv455+qv454
theorem okpairTotal1902673_8192 : querySum sel valAt 1902673 8192=pairTotal1902673_8192 := pair_interval_join sel valAt 1902673 4096 4096 qv455 qv454 qc455 qc454
def pairTotal1894481_16384 := pairTotal1902673_8192+pairTotal1894481_8192
theorem okpairTotal1894481_16384 : querySum sel valAt 1894481 16384=pairTotal1894481_16384 := pair_interval_join sel valAt 1894481 8192 8192 pairTotal1902673_8192 pairTotal1894481_8192 okpairTotal1902673_8192 okpairTotal1894481_8192
def pairTotal1878097_32768 := pairTotal1894481_16384+pairTotal1878097_16384
theorem okpairTotal1878097_32768 : querySum sel valAt 1878097 32768=pairTotal1878097_32768 := pair_interval_join sel valAt 1878097 16384 16384 pairTotal1894481_16384 pairTotal1878097_16384 okpairTotal1894481_16384 okpairTotal1878097_16384
def pairTotal1910865_8192 := qv457+qv456
theorem okpairTotal1910865_8192 : querySum sel valAt 1910865 8192=pairTotal1910865_8192 := pair_interval_join sel valAt 1910865 4096 4096 qv457 qv456 qc457 qc456
def pairTotal1919057_8192 := qv459+qv458
theorem okpairTotal1919057_8192 : querySum sel valAt 1919057 8192=pairTotal1919057_8192 := pair_interval_join sel valAt 1919057 4096 4096 qv459 qv458 qc459 qc458
def pairTotal1910865_16384 := pairTotal1919057_8192+pairTotal1910865_8192
theorem okpairTotal1910865_16384 : querySum sel valAt 1910865 16384=pairTotal1910865_16384 := pair_interval_join sel valAt 1910865 8192 8192 pairTotal1919057_8192 pairTotal1910865_8192 okpairTotal1919057_8192 okpairTotal1910865_8192
def pairTotal1927249_8192 := qv461+qv460
theorem okpairTotal1927249_8192 : querySum sel valAt 1927249 8192=pairTotal1927249_8192 := pair_interval_join sel valAt 1927249 4096 4096 qv461 qv460 qc461 qc460
def pairTotal1935441_8192 := qv463+qv462
theorem okpairTotal1935441_8192 : querySum sel valAt 1935441 8192=pairTotal1935441_8192 := pair_interval_join sel valAt 1935441 4096 4096 qv463 qv462 qc463 qc462
def pairTotal1927249_16384 := pairTotal1935441_8192+pairTotal1927249_8192
theorem okpairTotal1927249_16384 : querySum sel valAt 1927249 16384=pairTotal1927249_16384 := pair_interval_join sel valAt 1927249 8192 8192 pairTotal1935441_8192 pairTotal1927249_8192 okpairTotal1935441_8192 okpairTotal1927249_8192
def pairTotal1910865_32768 := pairTotal1927249_16384+pairTotal1910865_16384
theorem okpairTotal1910865_32768 : querySum sel valAt 1910865 32768=pairTotal1910865_32768 := pair_interval_join sel valAt 1910865 16384 16384 pairTotal1927249_16384 pairTotal1910865_16384 okpairTotal1927249_16384 okpairTotal1910865_16384
def pairTotal1878097_65536 := pairTotal1910865_32768+pairTotal1878097_32768
theorem okpairTotal1878097_65536 : querySum sel valAt 1878097 65536=pairTotal1878097_65536 := pair_interval_join sel valAt 1878097 32768 32768 pairTotal1910865_32768 pairTotal1878097_32768 okpairTotal1910865_32768 okpairTotal1878097_32768
def pairTotal1943633_8192 := qv465+qv464
theorem okpairTotal1943633_8192 : querySum sel valAt 1943633 8192=pairTotal1943633_8192 := pair_interval_join sel valAt 1943633 4096 4096 qv465 qv464 qc465 qc464
def pairTotal1951825_8192 := qv467+qv466
theorem okpairTotal1951825_8192 : querySum sel valAt 1951825 8192=pairTotal1951825_8192 := pair_interval_join sel valAt 1951825 4096 4096 qv467 qv466 qc467 qc466
def pairTotal1943633_16384 := pairTotal1951825_8192+pairTotal1943633_8192
theorem okpairTotal1943633_16384 : querySum sel valAt 1943633 16384=pairTotal1943633_16384 := pair_interval_join sel valAt 1943633 8192 8192 pairTotal1951825_8192 pairTotal1943633_8192 okpairTotal1951825_8192 okpairTotal1943633_8192
def pairTotal1960017_8192 := qv469+qv468
theorem okpairTotal1960017_8192 : querySum sel valAt 1960017 8192=pairTotal1960017_8192 := pair_interval_join sel valAt 1960017 4096 4096 qv469 qv468 qc469 qc468
def pairTotal1968209_8192 := qv471+qv470
theorem okpairTotal1968209_8192 : querySum sel valAt 1968209 8192=pairTotal1968209_8192 := pair_interval_join sel valAt 1968209 4096 4096 qv471 qv470 qc471 qc470
def pairTotal1960017_16384 := pairTotal1968209_8192+pairTotal1960017_8192
theorem okpairTotal1960017_16384 : querySum sel valAt 1960017 16384=pairTotal1960017_16384 := pair_interval_join sel valAt 1960017 8192 8192 pairTotal1968209_8192 pairTotal1960017_8192 okpairTotal1968209_8192 okpairTotal1960017_8192
def pairTotal1943633_32768 := pairTotal1960017_16384+pairTotal1943633_16384
theorem okpairTotal1943633_32768 : querySum sel valAt 1943633 32768=pairTotal1943633_32768 := pair_interval_join sel valAt 1943633 16384 16384 pairTotal1960017_16384 pairTotal1943633_16384 okpairTotal1960017_16384 okpairTotal1943633_16384
def pairTotal1976401_8192 := qv473+qv472
theorem okpairTotal1976401_8192 : querySum sel valAt 1976401 8192=pairTotal1976401_8192 := pair_interval_join sel valAt 1976401 4096 4096 qv473 qv472 qc473 qc472
def pairTotal1984593_8192 := qv475+qv474
theorem okpairTotal1984593_8192 : querySum sel valAt 1984593 8192=pairTotal1984593_8192 := pair_interval_join sel valAt 1984593 4096 4096 qv475 qv474 qc475 qc474
def pairTotal1976401_16384 := pairTotal1984593_8192+pairTotal1976401_8192
theorem okpairTotal1976401_16384 : querySum sel valAt 1976401 16384=pairTotal1976401_16384 := pair_interval_join sel valAt 1976401 8192 8192 pairTotal1984593_8192 pairTotal1976401_8192 okpairTotal1984593_8192 okpairTotal1976401_8192
def pairTotal1992785_8192 := qv477+qv476
theorem okpairTotal1992785_8192 : querySum sel valAt 1992785 8192=pairTotal1992785_8192 := pair_interval_join sel valAt 1992785 4096 4096 qv477 qv476 qc477 qc476
def pairTotal2000977_8192 := qv479+qv478
theorem okpairTotal2000977_8192 : querySum sel valAt 2000977 8192=pairTotal2000977_8192 := pair_interval_join sel valAt 2000977 4096 4096 qv479 qv478 qc479 qc478
def pairTotal1992785_16384 := pairTotal2000977_8192+pairTotal1992785_8192
theorem okpairTotal1992785_16384 : querySum sel valAt 1992785 16384=pairTotal1992785_16384 := pair_interval_join sel valAt 1992785 8192 8192 pairTotal2000977_8192 pairTotal1992785_8192 okpairTotal2000977_8192 okpairTotal1992785_8192
def pairTotal1976401_32768 := pairTotal1992785_16384+pairTotal1976401_16384
theorem okpairTotal1976401_32768 : querySum sel valAt 1976401 32768=pairTotal1976401_32768 := pair_interval_join sel valAt 1976401 16384 16384 pairTotal1992785_16384 pairTotal1976401_16384 okpairTotal1992785_16384 okpairTotal1976401_16384
def pairTotal1943633_65536 := pairTotal1976401_32768+pairTotal1943633_32768
theorem okpairTotal1943633_65536 : querySum sel valAt 1943633 65536=pairTotal1943633_65536 := pair_interval_join sel valAt 1943633 32768 32768 pairTotal1976401_32768 pairTotal1943633_32768 okpairTotal1976401_32768 okpairTotal1943633_32768
def pairTotal1878097_131072 := pairTotal1943633_65536+pairTotal1878097_65536
theorem okpairTotal1878097_131072 : querySum sel valAt 1878097 131072=pairTotal1878097_131072 := pair_interval_join sel valAt 1878097 65536 65536 pairTotal1943633_65536 pairTotal1878097_65536 okpairTotal1943633_65536 okpairTotal1878097_65536
def pairTotal2009169_8192 := qv481+qv480
theorem okpairTotal2009169_8192 : querySum sel valAt 2009169 8192=pairTotal2009169_8192 := pair_interval_join sel valAt 2009169 4096 4096 qv481 qv480 qc481 qc480
def pairTotal2017361_8192 := qv483+qv482
theorem okpairTotal2017361_8192 : querySum sel valAt 2017361 8192=pairTotal2017361_8192 := pair_interval_join sel valAt 2017361 4096 4096 qv483 qv482 qc483 qc482
def pairTotal2009169_16384 := pairTotal2017361_8192+pairTotal2009169_8192
theorem okpairTotal2009169_16384 : querySum sel valAt 2009169 16384=pairTotal2009169_16384 := pair_interval_join sel valAt 2009169 8192 8192 pairTotal2017361_8192 pairTotal2009169_8192 okpairTotal2017361_8192 okpairTotal2009169_8192
def pairTotal2025553_8192 := qv485+qv484
theorem okpairTotal2025553_8192 : querySum sel valAt 2025553 8192=pairTotal2025553_8192 := pair_interval_join sel valAt 2025553 4096 4096 qv485 qv484 qc485 qc484
def pairTotal2033745_8192 := qv487+qv486
theorem okpairTotal2033745_8192 : querySum sel valAt 2033745 8192=pairTotal2033745_8192 := pair_interval_join sel valAt 2033745 4096 4096 qv487 qv486 qc487 qc486
def pairTotal2025553_16384 := pairTotal2033745_8192+pairTotal2025553_8192
theorem okpairTotal2025553_16384 : querySum sel valAt 2025553 16384=pairTotal2025553_16384 := pair_interval_join sel valAt 2025553 8192 8192 pairTotal2033745_8192 pairTotal2025553_8192 okpairTotal2033745_8192 okpairTotal2025553_8192
def pairTotal2009169_32768 := pairTotal2025553_16384+pairTotal2009169_16384
theorem okpairTotal2009169_32768 : querySum sel valAt 2009169 32768=pairTotal2009169_32768 := pair_interval_join sel valAt 2009169 16384 16384 pairTotal2025553_16384 pairTotal2009169_16384 okpairTotal2025553_16384 okpairTotal2009169_16384
def pairTotal2041937_8192 := qv489+qv488
theorem okpairTotal2041937_8192 : querySum sel valAt 2041937 8192=pairTotal2041937_8192 := pair_interval_join sel valAt 2041937 4096 4096 qv489 qv488 qc489 qc488
def pairTotal2050129_8192 := qv491+qv490
theorem okpairTotal2050129_8192 : querySum sel valAt 2050129 8192=pairTotal2050129_8192 := pair_interval_join sel valAt 2050129 4096 4096 qv491 qv490 qc491 qc490
def pairTotal2041937_16384 := pairTotal2050129_8192+pairTotal2041937_8192
theorem okpairTotal2041937_16384 : querySum sel valAt 2041937 16384=pairTotal2041937_16384 := pair_interval_join sel valAt 2041937 8192 8192 pairTotal2050129_8192 pairTotal2041937_8192 okpairTotal2050129_8192 okpairTotal2041937_8192
def pairTotal2058321_8192 := qv493+qv492
theorem okpairTotal2058321_8192 : querySum sel valAt 2058321 8192=pairTotal2058321_8192 := pair_interval_join sel valAt 2058321 4096 4096 qv493 qv492 qc493 qc492
def pairTotal2066513_8192 := qv495+qv494
theorem okpairTotal2066513_8192 : querySum sel valAt 2066513 8192=pairTotal2066513_8192 := pair_interval_join sel valAt 2066513 4096 4096 qv495 qv494 qc495 qc494
def pairTotal2058321_16384 := pairTotal2066513_8192+pairTotal2058321_8192
theorem okpairTotal2058321_16384 : querySum sel valAt 2058321 16384=pairTotal2058321_16384 := pair_interval_join sel valAt 2058321 8192 8192 pairTotal2066513_8192 pairTotal2058321_8192 okpairTotal2066513_8192 okpairTotal2058321_8192
def pairTotal2041937_32768 := pairTotal2058321_16384+pairTotal2041937_16384
theorem okpairTotal2041937_32768 : querySum sel valAt 2041937 32768=pairTotal2041937_32768 := pair_interval_join sel valAt 2041937 16384 16384 pairTotal2058321_16384 pairTotal2041937_16384 okpairTotal2058321_16384 okpairTotal2041937_16384
def pairTotal2009169_65536 := pairTotal2041937_32768+pairTotal2009169_32768
theorem okpairTotal2009169_65536 : querySum sel valAt 2009169 65536=pairTotal2009169_65536 := pair_interval_join sel valAt 2009169 32768 32768 pairTotal2041937_32768 pairTotal2009169_32768 okpairTotal2041937_32768 okpairTotal2009169_32768
def pairTotal2074705_8192 := qv497+qv496
theorem okpairTotal2074705_8192 : querySum sel valAt 2074705 8192=pairTotal2074705_8192 := pair_interval_join sel valAt 2074705 4096 4096 qv497 qv496 qc497 qc496
def pairTotal2082897_8192 := qv499+qv498
theorem okpairTotal2082897_8192 : querySum sel valAt 2082897 8192=pairTotal2082897_8192 := pair_interval_join sel valAt 2082897 4096 4096 qv499 qv498 qc499 qc498
def pairTotal2074705_16384 := pairTotal2082897_8192+pairTotal2074705_8192
theorem okpairTotal2074705_16384 : querySum sel valAt 2074705 16384=pairTotal2074705_16384 := pair_interval_join sel valAt 2074705 8192 8192 pairTotal2082897_8192 pairTotal2074705_8192 okpairTotal2082897_8192 okpairTotal2074705_8192
def pairTotal2091089_8192 := qv501+qv500
theorem okpairTotal2091089_8192 : querySum sel valAt 2091089 8192=pairTotal2091089_8192 := pair_interval_join sel valAt 2091089 4096 4096 qv501 qv500 qc501 qc500
def pairTotal2099281_8192 := qv503+qv502
theorem okpairTotal2099281_8192 : querySum sel valAt 2099281 8192=pairTotal2099281_8192 := pair_interval_join sel valAt 2099281 4096 4096 qv503 qv502 qc503 qc502
def pairTotal2091089_16384 := pairTotal2099281_8192+pairTotal2091089_8192
theorem okpairTotal2091089_16384 : querySum sel valAt 2091089 16384=pairTotal2091089_16384 := pair_interval_join sel valAt 2091089 8192 8192 pairTotal2099281_8192 pairTotal2091089_8192 okpairTotal2099281_8192 okpairTotal2091089_8192
def pairTotal2074705_32768 := pairTotal2091089_16384+pairTotal2074705_16384
theorem okpairTotal2074705_32768 : querySum sel valAt 2074705 32768=pairTotal2074705_32768 := pair_interval_join sel valAt 2074705 16384 16384 pairTotal2091089_16384 pairTotal2074705_16384 okpairTotal2091089_16384 okpairTotal2074705_16384
def pairTotal2107473_8192 := qv505+qv504
theorem okpairTotal2107473_8192 : querySum sel valAt 2107473 8192=pairTotal2107473_8192 := pair_interval_join sel valAt 2107473 4096 4096 qv505 qv504 qc505 qc504
def pairTotal2115665_8192 := qv507+qv506
theorem okpairTotal2115665_8192 : querySum sel valAt 2115665 8192=pairTotal2115665_8192 := pair_interval_join sel valAt 2115665 4096 4096 qv507 qv506 qc507 qc506
def pairTotal2107473_16384 := pairTotal2115665_8192+pairTotal2107473_8192
theorem okpairTotal2107473_16384 : querySum sel valAt 2107473 16384=pairTotal2107473_16384 := pair_interval_join sel valAt 2107473 8192 8192 pairTotal2115665_8192 pairTotal2107473_8192 okpairTotal2115665_8192 okpairTotal2107473_8192
def pairTotal2123857_8192 := qv509+qv508
theorem okpairTotal2123857_8192 : querySum sel valAt 2123857 8192=pairTotal2123857_8192 := pair_interval_join sel valAt 2123857 4096 4096 qv509 qv508 qc509 qc508
def pairTotal2132049_8192 := qv511+qv510
theorem okpairTotal2132049_8192 : querySum sel valAt 2132049 8192=pairTotal2132049_8192 := pair_interval_join sel valAt 2132049 4096 4096 qv511 qv510 qc511 qc510
def pairTotal2123857_16384 := pairTotal2132049_8192+pairTotal2123857_8192
theorem okpairTotal2123857_16384 : querySum sel valAt 2123857 16384=pairTotal2123857_16384 := pair_interval_join sel valAt 2123857 8192 8192 pairTotal2132049_8192 pairTotal2123857_8192 okpairTotal2132049_8192 okpairTotal2123857_8192
def pairTotal2107473_32768 := pairTotal2123857_16384+pairTotal2107473_16384
theorem okpairTotal2107473_32768 : querySum sel valAt 2107473 32768=pairTotal2107473_32768 := pair_interval_join sel valAt 2107473 16384 16384 pairTotal2123857_16384 pairTotal2107473_16384 okpairTotal2123857_16384 okpairTotal2107473_16384
def pairTotal2074705_65536 := pairTotal2107473_32768+pairTotal2074705_32768
theorem okpairTotal2074705_65536 : querySum sel valAt 2074705 65536=pairTotal2074705_65536 := pair_interval_join sel valAt 2074705 32768 32768 pairTotal2107473_32768 pairTotal2074705_32768 okpairTotal2107473_32768 okpairTotal2074705_32768
def pairTotal2009169_131072 := pairTotal2074705_65536+pairTotal2009169_65536
theorem okpairTotal2009169_131072 : querySum sel valAt 2009169 131072=pairTotal2009169_131072 := pair_interval_join sel valAt 2009169 65536 65536 pairTotal2074705_65536 pairTotal2009169_65536 okpairTotal2074705_65536 okpairTotal2009169_65536
def pairTotal1878097_262144 := pairTotal2009169_131072+pairTotal1878097_131072
theorem okpairTotal1878097_262144 : querySum sel valAt 1878097 262144=pairTotal1878097_262144 := pair_interval_join sel valAt 1878097 131072 131072 pairTotal2009169_131072 pairTotal1878097_131072 okpairTotal2009169_131072 okpairTotal1878097_131072
def pairTotal1615953_524288 := pairTotal1878097_262144+pairTotal1615953_262144
theorem okpairTotal1615953_524288 : querySum sel valAt 1615953 524288=pairTotal1615953_524288 := pair_interval_join sel valAt 1615953 262144 262144 pairTotal1878097_262144 pairTotal1615953_262144 okpairTotal1878097_262144 okpairTotal1615953_262144
end FiroozCount.WordCert13
