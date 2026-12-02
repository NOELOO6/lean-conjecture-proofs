import PairGroups
import Word14Q48
import Word14Q49
import Word14Q50
import Word14Q51
import Word14Q52
import Word14Q53
import Word14Q54
import Word14Q55
import Word14Q56
import Word14Q57
import Word14Q58
import Word14Q59
import Word14Q60
import Word14Q61
import Word14Q62
import Word14Q63
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal1665697_8192 := qv385+qv384
theorem okpairTotal1665697_8192 : querySum sel valAt 1665697 8192=pairTotal1665697_8192 := pair_interval_join sel valAt 1665697 4096 4096 qv385 qv384 qc385 qc384
def pairTotal1673889_8192 := qv387+qv386
theorem okpairTotal1673889_8192 : querySum sel valAt 1673889 8192=pairTotal1673889_8192 := pair_interval_join sel valAt 1673889 4096 4096 qv387 qv386 qc387 qc386
def pairTotal1665697_16384 := pairTotal1673889_8192+pairTotal1665697_8192
theorem okpairTotal1665697_16384 : querySum sel valAt 1665697 16384=pairTotal1665697_16384 := pair_interval_join sel valAt 1665697 8192 8192 pairTotal1673889_8192 pairTotal1665697_8192 okpairTotal1673889_8192 okpairTotal1665697_8192
def pairTotal1682081_8192 := qv389+qv388
theorem okpairTotal1682081_8192 : querySum sel valAt 1682081 8192=pairTotal1682081_8192 := pair_interval_join sel valAt 1682081 4096 4096 qv389 qv388 qc389 qc388
def pairTotal1690273_8192 := qv391+qv390
theorem okpairTotal1690273_8192 : querySum sel valAt 1690273 8192=pairTotal1690273_8192 := pair_interval_join sel valAt 1690273 4096 4096 qv391 qv390 qc391 qc390
def pairTotal1682081_16384 := pairTotal1690273_8192+pairTotal1682081_8192
theorem okpairTotal1682081_16384 : querySum sel valAt 1682081 16384=pairTotal1682081_16384 := pair_interval_join sel valAt 1682081 8192 8192 pairTotal1690273_8192 pairTotal1682081_8192 okpairTotal1690273_8192 okpairTotal1682081_8192
def pairTotal1665697_32768 := pairTotal1682081_16384+pairTotal1665697_16384
theorem okpairTotal1665697_32768 : querySum sel valAt 1665697 32768=pairTotal1665697_32768 := pair_interval_join sel valAt 1665697 16384 16384 pairTotal1682081_16384 pairTotal1665697_16384 okpairTotal1682081_16384 okpairTotal1665697_16384
def pairTotal1698465_8192 := qv393+qv392
theorem okpairTotal1698465_8192 : querySum sel valAt 1698465 8192=pairTotal1698465_8192 := pair_interval_join sel valAt 1698465 4096 4096 qv393 qv392 qc393 qc392
def pairTotal1706657_8192 := qv395+qv394
theorem okpairTotal1706657_8192 : querySum sel valAt 1706657 8192=pairTotal1706657_8192 := pair_interval_join sel valAt 1706657 4096 4096 qv395 qv394 qc395 qc394
def pairTotal1698465_16384 := pairTotal1706657_8192+pairTotal1698465_8192
theorem okpairTotal1698465_16384 : querySum sel valAt 1698465 16384=pairTotal1698465_16384 := pair_interval_join sel valAt 1698465 8192 8192 pairTotal1706657_8192 pairTotal1698465_8192 okpairTotal1706657_8192 okpairTotal1698465_8192
def pairTotal1714849_8192 := qv397+qv396
theorem okpairTotal1714849_8192 : querySum sel valAt 1714849 8192=pairTotal1714849_8192 := pair_interval_join sel valAt 1714849 4096 4096 qv397 qv396 qc397 qc396
def pairTotal1723041_8192 := qv399+qv398
theorem okpairTotal1723041_8192 : querySum sel valAt 1723041 8192=pairTotal1723041_8192 := pair_interval_join sel valAt 1723041 4096 4096 qv399 qv398 qc399 qc398
def pairTotal1714849_16384 := pairTotal1723041_8192+pairTotal1714849_8192
theorem okpairTotal1714849_16384 : querySum sel valAt 1714849 16384=pairTotal1714849_16384 := pair_interval_join sel valAt 1714849 8192 8192 pairTotal1723041_8192 pairTotal1714849_8192 okpairTotal1723041_8192 okpairTotal1714849_8192
def pairTotal1698465_32768 := pairTotal1714849_16384+pairTotal1698465_16384
theorem okpairTotal1698465_32768 : querySum sel valAt 1698465 32768=pairTotal1698465_32768 := pair_interval_join sel valAt 1698465 16384 16384 pairTotal1714849_16384 pairTotal1698465_16384 okpairTotal1714849_16384 okpairTotal1698465_16384
def pairTotal1665697_65536 := pairTotal1698465_32768+pairTotal1665697_32768
theorem okpairTotal1665697_65536 : querySum sel valAt 1665697 65536=pairTotal1665697_65536 := pair_interval_join sel valAt 1665697 32768 32768 pairTotal1698465_32768 pairTotal1665697_32768 okpairTotal1698465_32768 okpairTotal1665697_32768
def pairTotal1731233_8192 := qv401+qv400
theorem okpairTotal1731233_8192 : querySum sel valAt 1731233 8192=pairTotal1731233_8192 := pair_interval_join sel valAt 1731233 4096 4096 qv401 qv400 qc401 qc400
def pairTotal1739425_8192 := qv403+qv402
theorem okpairTotal1739425_8192 : querySum sel valAt 1739425 8192=pairTotal1739425_8192 := pair_interval_join sel valAt 1739425 4096 4096 qv403 qv402 qc403 qc402
def pairTotal1731233_16384 := pairTotal1739425_8192+pairTotal1731233_8192
theorem okpairTotal1731233_16384 : querySum sel valAt 1731233 16384=pairTotal1731233_16384 := pair_interval_join sel valAt 1731233 8192 8192 pairTotal1739425_8192 pairTotal1731233_8192 okpairTotal1739425_8192 okpairTotal1731233_8192
def pairTotal1747617_8192 := qv405+qv404
theorem okpairTotal1747617_8192 : querySum sel valAt 1747617 8192=pairTotal1747617_8192 := pair_interval_join sel valAt 1747617 4096 4096 qv405 qv404 qc405 qc404
def pairTotal1755809_8192 := qv407+qv406
theorem okpairTotal1755809_8192 : querySum sel valAt 1755809 8192=pairTotal1755809_8192 := pair_interval_join sel valAt 1755809 4096 4096 qv407 qv406 qc407 qc406
def pairTotal1747617_16384 := pairTotal1755809_8192+pairTotal1747617_8192
theorem okpairTotal1747617_16384 : querySum sel valAt 1747617 16384=pairTotal1747617_16384 := pair_interval_join sel valAt 1747617 8192 8192 pairTotal1755809_8192 pairTotal1747617_8192 okpairTotal1755809_8192 okpairTotal1747617_8192
def pairTotal1731233_32768 := pairTotal1747617_16384+pairTotal1731233_16384
theorem okpairTotal1731233_32768 : querySum sel valAt 1731233 32768=pairTotal1731233_32768 := pair_interval_join sel valAt 1731233 16384 16384 pairTotal1747617_16384 pairTotal1731233_16384 okpairTotal1747617_16384 okpairTotal1731233_16384
def pairTotal1764001_8192 := qv409+qv408
theorem okpairTotal1764001_8192 : querySum sel valAt 1764001 8192=pairTotal1764001_8192 := pair_interval_join sel valAt 1764001 4096 4096 qv409 qv408 qc409 qc408
def pairTotal1772193_8192 := qv411+qv410
theorem okpairTotal1772193_8192 : querySum sel valAt 1772193 8192=pairTotal1772193_8192 := pair_interval_join sel valAt 1772193 4096 4096 qv411 qv410 qc411 qc410
def pairTotal1764001_16384 := pairTotal1772193_8192+pairTotal1764001_8192
theorem okpairTotal1764001_16384 : querySum sel valAt 1764001 16384=pairTotal1764001_16384 := pair_interval_join sel valAt 1764001 8192 8192 pairTotal1772193_8192 pairTotal1764001_8192 okpairTotal1772193_8192 okpairTotal1764001_8192
def pairTotal1780385_8192 := qv413+qv412
theorem okpairTotal1780385_8192 : querySum sel valAt 1780385 8192=pairTotal1780385_8192 := pair_interval_join sel valAt 1780385 4096 4096 qv413 qv412 qc413 qc412
def pairTotal1788577_8192 := qv415+qv414
theorem okpairTotal1788577_8192 : querySum sel valAt 1788577 8192=pairTotal1788577_8192 := pair_interval_join sel valAt 1788577 4096 4096 qv415 qv414 qc415 qc414
def pairTotal1780385_16384 := pairTotal1788577_8192+pairTotal1780385_8192
theorem okpairTotal1780385_16384 : querySum sel valAt 1780385 16384=pairTotal1780385_16384 := pair_interval_join sel valAt 1780385 8192 8192 pairTotal1788577_8192 pairTotal1780385_8192 okpairTotal1788577_8192 okpairTotal1780385_8192
def pairTotal1764001_32768 := pairTotal1780385_16384+pairTotal1764001_16384
theorem okpairTotal1764001_32768 : querySum sel valAt 1764001 32768=pairTotal1764001_32768 := pair_interval_join sel valAt 1764001 16384 16384 pairTotal1780385_16384 pairTotal1764001_16384 okpairTotal1780385_16384 okpairTotal1764001_16384
def pairTotal1731233_65536 := pairTotal1764001_32768+pairTotal1731233_32768
theorem okpairTotal1731233_65536 : querySum sel valAt 1731233 65536=pairTotal1731233_65536 := pair_interval_join sel valAt 1731233 32768 32768 pairTotal1764001_32768 pairTotal1731233_32768 okpairTotal1764001_32768 okpairTotal1731233_32768
def pairTotal1665697_131072 := pairTotal1731233_65536+pairTotal1665697_65536
theorem okpairTotal1665697_131072 : querySum sel valAt 1665697 131072=pairTotal1665697_131072 := pair_interval_join sel valAt 1665697 65536 65536 pairTotal1731233_65536 pairTotal1665697_65536 okpairTotal1731233_65536 okpairTotal1665697_65536
def pairTotal1796769_8192 := qv417+qv416
theorem okpairTotal1796769_8192 : querySum sel valAt 1796769 8192=pairTotal1796769_8192 := pair_interval_join sel valAt 1796769 4096 4096 qv417 qv416 qc417 qc416
def pairTotal1804961_8192 := qv419+qv418
theorem okpairTotal1804961_8192 : querySum sel valAt 1804961 8192=pairTotal1804961_8192 := pair_interval_join sel valAt 1804961 4096 4096 qv419 qv418 qc419 qc418
def pairTotal1796769_16384 := pairTotal1804961_8192+pairTotal1796769_8192
theorem okpairTotal1796769_16384 : querySum sel valAt 1796769 16384=pairTotal1796769_16384 := pair_interval_join sel valAt 1796769 8192 8192 pairTotal1804961_8192 pairTotal1796769_8192 okpairTotal1804961_8192 okpairTotal1796769_8192
def pairTotal1813153_8192 := qv421+qv420
theorem okpairTotal1813153_8192 : querySum sel valAt 1813153 8192=pairTotal1813153_8192 := pair_interval_join sel valAt 1813153 4096 4096 qv421 qv420 qc421 qc420
def pairTotal1821345_8192 := qv423+qv422
theorem okpairTotal1821345_8192 : querySum sel valAt 1821345 8192=pairTotal1821345_8192 := pair_interval_join sel valAt 1821345 4096 4096 qv423 qv422 qc423 qc422
def pairTotal1813153_16384 := pairTotal1821345_8192+pairTotal1813153_8192
theorem okpairTotal1813153_16384 : querySum sel valAt 1813153 16384=pairTotal1813153_16384 := pair_interval_join sel valAt 1813153 8192 8192 pairTotal1821345_8192 pairTotal1813153_8192 okpairTotal1821345_8192 okpairTotal1813153_8192
def pairTotal1796769_32768 := pairTotal1813153_16384+pairTotal1796769_16384
theorem okpairTotal1796769_32768 : querySum sel valAt 1796769 32768=pairTotal1796769_32768 := pair_interval_join sel valAt 1796769 16384 16384 pairTotal1813153_16384 pairTotal1796769_16384 okpairTotal1813153_16384 okpairTotal1796769_16384
def pairTotal1829537_8192 := qv425+qv424
theorem okpairTotal1829537_8192 : querySum sel valAt 1829537 8192=pairTotal1829537_8192 := pair_interval_join sel valAt 1829537 4096 4096 qv425 qv424 qc425 qc424
def pairTotal1837729_8192 := qv427+qv426
theorem okpairTotal1837729_8192 : querySum sel valAt 1837729 8192=pairTotal1837729_8192 := pair_interval_join sel valAt 1837729 4096 4096 qv427 qv426 qc427 qc426
def pairTotal1829537_16384 := pairTotal1837729_8192+pairTotal1829537_8192
theorem okpairTotal1829537_16384 : querySum sel valAt 1829537 16384=pairTotal1829537_16384 := pair_interval_join sel valAt 1829537 8192 8192 pairTotal1837729_8192 pairTotal1829537_8192 okpairTotal1837729_8192 okpairTotal1829537_8192
def pairTotal1845921_8192 := qv429+qv428
theorem okpairTotal1845921_8192 : querySum sel valAt 1845921 8192=pairTotal1845921_8192 := pair_interval_join sel valAt 1845921 4096 4096 qv429 qv428 qc429 qc428
def pairTotal1854113_8192 := qv431+qv430
theorem okpairTotal1854113_8192 : querySum sel valAt 1854113 8192=pairTotal1854113_8192 := pair_interval_join sel valAt 1854113 4096 4096 qv431 qv430 qc431 qc430
def pairTotal1845921_16384 := pairTotal1854113_8192+pairTotal1845921_8192
theorem okpairTotal1845921_16384 : querySum sel valAt 1845921 16384=pairTotal1845921_16384 := pair_interval_join sel valAt 1845921 8192 8192 pairTotal1854113_8192 pairTotal1845921_8192 okpairTotal1854113_8192 okpairTotal1845921_8192
def pairTotal1829537_32768 := pairTotal1845921_16384+pairTotal1829537_16384
theorem okpairTotal1829537_32768 : querySum sel valAt 1829537 32768=pairTotal1829537_32768 := pair_interval_join sel valAt 1829537 16384 16384 pairTotal1845921_16384 pairTotal1829537_16384 okpairTotal1845921_16384 okpairTotal1829537_16384
def pairTotal1796769_65536 := pairTotal1829537_32768+pairTotal1796769_32768
theorem okpairTotal1796769_65536 : querySum sel valAt 1796769 65536=pairTotal1796769_65536 := pair_interval_join sel valAt 1796769 32768 32768 pairTotal1829537_32768 pairTotal1796769_32768 okpairTotal1829537_32768 okpairTotal1796769_32768
def pairTotal1862305_8192 := qv433+qv432
theorem okpairTotal1862305_8192 : querySum sel valAt 1862305 8192=pairTotal1862305_8192 := pair_interval_join sel valAt 1862305 4096 4096 qv433 qv432 qc433 qc432
def pairTotal1870497_8192 := qv435+qv434
theorem okpairTotal1870497_8192 : querySum sel valAt 1870497 8192=pairTotal1870497_8192 := pair_interval_join sel valAt 1870497 4096 4096 qv435 qv434 qc435 qc434
def pairTotal1862305_16384 := pairTotal1870497_8192+pairTotal1862305_8192
theorem okpairTotal1862305_16384 : querySum sel valAt 1862305 16384=pairTotal1862305_16384 := pair_interval_join sel valAt 1862305 8192 8192 pairTotal1870497_8192 pairTotal1862305_8192 okpairTotal1870497_8192 okpairTotal1862305_8192
def pairTotal1878689_8192 := qv437+qv436
theorem okpairTotal1878689_8192 : querySum sel valAt 1878689 8192=pairTotal1878689_8192 := pair_interval_join sel valAt 1878689 4096 4096 qv437 qv436 qc437 qc436
def pairTotal1886881_8192 := qv439+qv438
theorem okpairTotal1886881_8192 : querySum sel valAt 1886881 8192=pairTotal1886881_8192 := pair_interval_join sel valAt 1886881 4096 4096 qv439 qv438 qc439 qc438
def pairTotal1878689_16384 := pairTotal1886881_8192+pairTotal1878689_8192
theorem okpairTotal1878689_16384 : querySum sel valAt 1878689 16384=pairTotal1878689_16384 := pair_interval_join sel valAt 1878689 8192 8192 pairTotal1886881_8192 pairTotal1878689_8192 okpairTotal1886881_8192 okpairTotal1878689_8192
def pairTotal1862305_32768 := pairTotal1878689_16384+pairTotal1862305_16384
theorem okpairTotal1862305_32768 : querySum sel valAt 1862305 32768=pairTotal1862305_32768 := pair_interval_join sel valAt 1862305 16384 16384 pairTotal1878689_16384 pairTotal1862305_16384 okpairTotal1878689_16384 okpairTotal1862305_16384
def pairTotal1895073_8192 := qv441+qv440
theorem okpairTotal1895073_8192 : querySum sel valAt 1895073 8192=pairTotal1895073_8192 := pair_interval_join sel valAt 1895073 4096 4096 qv441 qv440 qc441 qc440
def pairTotal1903265_8192 := qv443+qv442
theorem okpairTotal1903265_8192 : querySum sel valAt 1903265 8192=pairTotal1903265_8192 := pair_interval_join sel valAt 1903265 4096 4096 qv443 qv442 qc443 qc442
def pairTotal1895073_16384 := pairTotal1903265_8192+pairTotal1895073_8192
theorem okpairTotal1895073_16384 : querySum sel valAt 1895073 16384=pairTotal1895073_16384 := pair_interval_join sel valAt 1895073 8192 8192 pairTotal1903265_8192 pairTotal1895073_8192 okpairTotal1903265_8192 okpairTotal1895073_8192
def pairTotal1911457_8192 := qv445+qv444
theorem okpairTotal1911457_8192 : querySum sel valAt 1911457 8192=pairTotal1911457_8192 := pair_interval_join sel valAt 1911457 4096 4096 qv445 qv444 qc445 qc444
def pairTotal1919649_8192 := qv447+qv446
theorem okpairTotal1919649_8192 : querySum sel valAt 1919649 8192=pairTotal1919649_8192 := pair_interval_join sel valAt 1919649 4096 4096 qv447 qv446 qc447 qc446
def pairTotal1911457_16384 := pairTotal1919649_8192+pairTotal1911457_8192
theorem okpairTotal1911457_16384 : querySum sel valAt 1911457 16384=pairTotal1911457_16384 := pair_interval_join sel valAt 1911457 8192 8192 pairTotal1919649_8192 pairTotal1911457_8192 okpairTotal1919649_8192 okpairTotal1911457_8192
def pairTotal1895073_32768 := pairTotal1911457_16384+pairTotal1895073_16384
theorem okpairTotal1895073_32768 : querySum sel valAt 1895073 32768=pairTotal1895073_32768 := pair_interval_join sel valAt 1895073 16384 16384 pairTotal1911457_16384 pairTotal1895073_16384 okpairTotal1911457_16384 okpairTotal1895073_16384
def pairTotal1862305_65536 := pairTotal1895073_32768+pairTotal1862305_32768
theorem okpairTotal1862305_65536 : querySum sel valAt 1862305 65536=pairTotal1862305_65536 := pair_interval_join sel valAt 1862305 32768 32768 pairTotal1895073_32768 pairTotal1862305_32768 okpairTotal1895073_32768 okpairTotal1862305_32768
def pairTotal1796769_131072 := pairTotal1862305_65536+pairTotal1796769_65536
theorem okpairTotal1796769_131072 : querySum sel valAt 1796769 131072=pairTotal1796769_131072 := pair_interval_join sel valAt 1796769 65536 65536 pairTotal1862305_65536 pairTotal1796769_65536 okpairTotal1862305_65536 okpairTotal1796769_65536
def pairTotal1665697_262144 := pairTotal1796769_131072+pairTotal1665697_131072
theorem okpairTotal1665697_262144 : querySum sel valAt 1665697 262144=pairTotal1665697_262144 := pair_interval_join sel valAt 1665697 131072 131072 pairTotal1796769_131072 pairTotal1665697_131072 okpairTotal1796769_131072 okpairTotal1665697_131072
def pairTotal1927841_8192 := qv449+qv448
theorem okpairTotal1927841_8192 : querySum sel valAt 1927841 8192=pairTotal1927841_8192 := pair_interval_join sel valAt 1927841 4096 4096 qv449 qv448 qc449 qc448
def pairTotal1936033_8192 := qv451+qv450
theorem okpairTotal1936033_8192 : querySum sel valAt 1936033 8192=pairTotal1936033_8192 := pair_interval_join sel valAt 1936033 4096 4096 qv451 qv450 qc451 qc450
def pairTotal1927841_16384 := pairTotal1936033_8192+pairTotal1927841_8192
theorem okpairTotal1927841_16384 : querySum sel valAt 1927841 16384=pairTotal1927841_16384 := pair_interval_join sel valAt 1927841 8192 8192 pairTotal1936033_8192 pairTotal1927841_8192 okpairTotal1936033_8192 okpairTotal1927841_8192
def pairTotal1944225_8192 := qv453+qv452
theorem okpairTotal1944225_8192 : querySum sel valAt 1944225 8192=pairTotal1944225_8192 := pair_interval_join sel valAt 1944225 4096 4096 qv453 qv452 qc453 qc452
def pairTotal1952417_8192 := qv455+qv454
theorem okpairTotal1952417_8192 : querySum sel valAt 1952417 8192=pairTotal1952417_8192 := pair_interval_join sel valAt 1952417 4096 4096 qv455 qv454 qc455 qc454
def pairTotal1944225_16384 := pairTotal1952417_8192+pairTotal1944225_8192
theorem okpairTotal1944225_16384 : querySum sel valAt 1944225 16384=pairTotal1944225_16384 := pair_interval_join sel valAt 1944225 8192 8192 pairTotal1952417_8192 pairTotal1944225_8192 okpairTotal1952417_8192 okpairTotal1944225_8192
def pairTotal1927841_32768 := pairTotal1944225_16384+pairTotal1927841_16384
theorem okpairTotal1927841_32768 : querySum sel valAt 1927841 32768=pairTotal1927841_32768 := pair_interval_join sel valAt 1927841 16384 16384 pairTotal1944225_16384 pairTotal1927841_16384 okpairTotal1944225_16384 okpairTotal1927841_16384
def pairTotal1960609_8192 := qv457+qv456
theorem okpairTotal1960609_8192 : querySum sel valAt 1960609 8192=pairTotal1960609_8192 := pair_interval_join sel valAt 1960609 4096 4096 qv457 qv456 qc457 qc456
def pairTotal1968801_8192 := qv459+qv458
theorem okpairTotal1968801_8192 : querySum sel valAt 1968801 8192=pairTotal1968801_8192 := pair_interval_join sel valAt 1968801 4096 4096 qv459 qv458 qc459 qc458
def pairTotal1960609_16384 := pairTotal1968801_8192+pairTotal1960609_8192
theorem okpairTotal1960609_16384 : querySum sel valAt 1960609 16384=pairTotal1960609_16384 := pair_interval_join sel valAt 1960609 8192 8192 pairTotal1968801_8192 pairTotal1960609_8192 okpairTotal1968801_8192 okpairTotal1960609_8192
def pairTotal1976993_8192 := qv461+qv460
theorem okpairTotal1976993_8192 : querySum sel valAt 1976993 8192=pairTotal1976993_8192 := pair_interval_join sel valAt 1976993 4096 4096 qv461 qv460 qc461 qc460
def pairTotal1985185_8192 := qv463+qv462
theorem okpairTotal1985185_8192 : querySum sel valAt 1985185 8192=pairTotal1985185_8192 := pair_interval_join sel valAt 1985185 4096 4096 qv463 qv462 qc463 qc462
def pairTotal1976993_16384 := pairTotal1985185_8192+pairTotal1976993_8192
theorem okpairTotal1976993_16384 : querySum sel valAt 1976993 16384=pairTotal1976993_16384 := pair_interval_join sel valAt 1976993 8192 8192 pairTotal1985185_8192 pairTotal1976993_8192 okpairTotal1985185_8192 okpairTotal1976993_8192
def pairTotal1960609_32768 := pairTotal1976993_16384+pairTotal1960609_16384
theorem okpairTotal1960609_32768 : querySum sel valAt 1960609 32768=pairTotal1960609_32768 := pair_interval_join sel valAt 1960609 16384 16384 pairTotal1976993_16384 pairTotal1960609_16384 okpairTotal1976993_16384 okpairTotal1960609_16384
def pairTotal1927841_65536 := pairTotal1960609_32768+pairTotal1927841_32768
theorem okpairTotal1927841_65536 : querySum sel valAt 1927841 65536=pairTotal1927841_65536 := pair_interval_join sel valAt 1927841 32768 32768 pairTotal1960609_32768 pairTotal1927841_32768 okpairTotal1960609_32768 okpairTotal1927841_32768
def pairTotal1993377_8192 := qv465+qv464
theorem okpairTotal1993377_8192 : querySum sel valAt 1993377 8192=pairTotal1993377_8192 := pair_interval_join sel valAt 1993377 4096 4096 qv465 qv464 qc465 qc464
def pairTotal2001569_8192 := qv467+qv466
theorem okpairTotal2001569_8192 : querySum sel valAt 2001569 8192=pairTotal2001569_8192 := pair_interval_join sel valAt 2001569 4096 4096 qv467 qv466 qc467 qc466
def pairTotal1993377_16384 := pairTotal2001569_8192+pairTotal1993377_8192
theorem okpairTotal1993377_16384 : querySum sel valAt 1993377 16384=pairTotal1993377_16384 := pair_interval_join sel valAt 1993377 8192 8192 pairTotal2001569_8192 pairTotal1993377_8192 okpairTotal2001569_8192 okpairTotal1993377_8192
def pairTotal2009761_8192 := qv469+qv468
theorem okpairTotal2009761_8192 : querySum sel valAt 2009761 8192=pairTotal2009761_8192 := pair_interval_join sel valAt 2009761 4096 4096 qv469 qv468 qc469 qc468
def pairTotal2017953_8192 := qv471+qv470
theorem okpairTotal2017953_8192 : querySum sel valAt 2017953 8192=pairTotal2017953_8192 := pair_interval_join sel valAt 2017953 4096 4096 qv471 qv470 qc471 qc470
def pairTotal2009761_16384 := pairTotal2017953_8192+pairTotal2009761_8192
theorem okpairTotal2009761_16384 : querySum sel valAt 2009761 16384=pairTotal2009761_16384 := pair_interval_join sel valAt 2009761 8192 8192 pairTotal2017953_8192 pairTotal2009761_8192 okpairTotal2017953_8192 okpairTotal2009761_8192
def pairTotal1993377_32768 := pairTotal2009761_16384+pairTotal1993377_16384
theorem okpairTotal1993377_32768 : querySum sel valAt 1993377 32768=pairTotal1993377_32768 := pair_interval_join sel valAt 1993377 16384 16384 pairTotal2009761_16384 pairTotal1993377_16384 okpairTotal2009761_16384 okpairTotal1993377_16384
def pairTotal2026145_8192 := qv473+qv472
theorem okpairTotal2026145_8192 : querySum sel valAt 2026145 8192=pairTotal2026145_8192 := pair_interval_join sel valAt 2026145 4096 4096 qv473 qv472 qc473 qc472
def pairTotal2034337_8192 := qv475+qv474
theorem okpairTotal2034337_8192 : querySum sel valAt 2034337 8192=pairTotal2034337_8192 := pair_interval_join sel valAt 2034337 4096 4096 qv475 qv474 qc475 qc474
def pairTotal2026145_16384 := pairTotal2034337_8192+pairTotal2026145_8192
theorem okpairTotal2026145_16384 : querySum sel valAt 2026145 16384=pairTotal2026145_16384 := pair_interval_join sel valAt 2026145 8192 8192 pairTotal2034337_8192 pairTotal2026145_8192 okpairTotal2034337_8192 okpairTotal2026145_8192
def pairTotal2042529_8192 := qv477+qv476
theorem okpairTotal2042529_8192 : querySum sel valAt 2042529 8192=pairTotal2042529_8192 := pair_interval_join sel valAt 2042529 4096 4096 qv477 qv476 qc477 qc476
def pairTotal2050721_8192 := qv479+qv478
theorem okpairTotal2050721_8192 : querySum sel valAt 2050721 8192=pairTotal2050721_8192 := pair_interval_join sel valAt 2050721 4096 4096 qv479 qv478 qc479 qc478
def pairTotal2042529_16384 := pairTotal2050721_8192+pairTotal2042529_8192
theorem okpairTotal2042529_16384 : querySum sel valAt 2042529 16384=pairTotal2042529_16384 := pair_interval_join sel valAt 2042529 8192 8192 pairTotal2050721_8192 pairTotal2042529_8192 okpairTotal2050721_8192 okpairTotal2042529_8192
def pairTotal2026145_32768 := pairTotal2042529_16384+pairTotal2026145_16384
theorem okpairTotal2026145_32768 : querySum sel valAt 2026145 32768=pairTotal2026145_32768 := pair_interval_join sel valAt 2026145 16384 16384 pairTotal2042529_16384 pairTotal2026145_16384 okpairTotal2042529_16384 okpairTotal2026145_16384
def pairTotal1993377_65536 := pairTotal2026145_32768+pairTotal1993377_32768
theorem okpairTotal1993377_65536 : querySum sel valAt 1993377 65536=pairTotal1993377_65536 := pair_interval_join sel valAt 1993377 32768 32768 pairTotal2026145_32768 pairTotal1993377_32768 okpairTotal2026145_32768 okpairTotal1993377_32768
def pairTotal1927841_131072 := pairTotal1993377_65536+pairTotal1927841_65536
theorem okpairTotal1927841_131072 : querySum sel valAt 1927841 131072=pairTotal1927841_131072 := pair_interval_join sel valAt 1927841 65536 65536 pairTotal1993377_65536 pairTotal1927841_65536 okpairTotal1993377_65536 okpairTotal1927841_65536
def pairTotal2058913_8192 := qv481+qv480
theorem okpairTotal2058913_8192 : querySum sel valAt 2058913 8192=pairTotal2058913_8192 := pair_interval_join sel valAt 2058913 4096 4096 qv481 qv480 qc481 qc480
def pairTotal2067105_8192 := qv483+qv482
theorem okpairTotal2067105_8192 : querySum sel valAt 2067105 8192=pairTotal2067105_8192 := pair_interval_join sel valAt 2067105 4096 4096 qv483 qv482 qc483 qc482
def pairTotal2058913_16384 := pairTotal2067105_8192+pairTotal2058913_8192
theorem okpairTotal2058913_16384 : querySum sel valAt 2058913 16384=pairTotal2058913_16384 := pair_interval_join sel valAt 2058913 8192 8192 pairTotal2067105_8192 pairTotal2058913_8192 okpairTotal2067105_8192 okpairTotal2058913_8192
def pairTotal2075297_8192 := qv485+qv484
theorem okpairTotal2075297_8192 : querySum sel valAt 2075297 8192=pairTotal2075297_8192 := pair_interval_join sel valAt 2075297 4096 4096 qv485 qv484 qc485 qc484
def pairTotal2083489_8192 := qv487+qv486
theorem okpairTotal2083489_8192 : querySum sel valAt 2083489 8192=pairTotal2083489_8192 := pair_interval_join sel valAt 2083489 4096 4096 qv487 qv486 qc487 qc486
def pairTotal2075297_16384 := pairTotal2083489_8192+pairTotal2075297_8192
theorem okpairTotal2075297_16384 : querySum sel valAt 2075297 16384=pairTotal2075297_16384 := pair_interval_join sel valAt 2075297 8192 8192 pairTotal2083489_8192 pairTotal2075297_8192 okpairTotal2083489_8192 okpairTotal2075297_8192
def pairTotal2058913_32768 := pairTotal2075297_16384+pairTotal2058913_16384
theorem okpairTotal2058913_32768 : querySum sel valAt 2058913 32768=pairTotal2058913_32768 := pair_interval_join sel valAt 2058913 16384 16384 pairTotal2075297_16384 pairTotal2058913_16384 okpairTotal2075297_16384 okpairTotal2058913_16384
def pairTotal2091681_8192 := qv489+qv488
theorem okpairTotal2091681_8192 : querySum sel valAt 2091681 8192=pairTotal2091681_8192 := pair_interval_join sel valAt 2091681 4096 4096 qv489 qv488 qc489 qc488
def pairTotal2099873_8192 := qv491+qv490
theorem okpairTotal2099873_8192 : querySum sel valAt 2099873 8192=pairTotal2099873_8192 := pair_interval_join sel valAt 2099873 4096 4096 qv491 qv490 qc491 qc490
def pairTotal2091681_16384 := pairTotal2099873_8192+pairTotal2091681_8192
theorem okpairTotal2091681_16384 : querySum sel valAt 2091681 16384=pairTotal2091681_16384 := pair_interval_join sel valAt 2091681 8192 8192 pairTotal2099873_8192 pairTotal2091681_8192 okpairTotal2099873_8192 okpairTotal2091681_8192
def pairTotal2108065_8192 := qv493+qv492
theorem okpairTotal2108065_8192 : querySum sel valAt 2108065 8192=pairTotal2108065_8192 := pair_interval_join sel valAt 2108065 4096 4096 qv493 qv492 qc493 qc492
def pairTotal2116257_8192 := qv495+qv494
theorem okpairTotal2116257_8192 : querySum sel valAt 2116257 8192=pairTotal2116257_8192 := pair_interval_join sel valAt 2116257 4096 4096 qv495 qv494 qc495 qc494
def pairTotal2108065_16384 := pairTotal2116257_8192+pairTotal2108065_8192
theorem okpairTotal2108065_16384 : querySum sel valAt 2108065 16384=pairTotal2108065_16384 := pair_interval_join sel valAt 2108065 8192 8192 pairTotal2116257_8192 pairTotal2108065_8192 okpairTotal2116257_8192 okpairTotal2108065_8192
def pairTotal2091681_32768 := pairTotal2108065_16384+pairTotal2091681_16384
theorem okpairTotal2091681_32768 : querySum sel valAt 2091681 32768=pairTotal2091681_32768 := pair_interval_join sel valAt 2091681 16384 16384 pairTotal2108065_16384 pairTotal2091681_16384 okpairTotal2108065_16384 okpairTotal2091681_16384
def pairTotal2058913_65536 := pairTotal2091681_32768+pairTotal2058913_32768
theorem okpairTotal2058913_65536 : querySum sel valAt 2058913 65536=pairTotal2058913_65536 := pair_interval_join sel valAt 2058913 32768 32768 pairTotal2091681_32768 pairTotal2058913_32768 okpairTotal2091681_32768 okpairTotal2058913_32768
def pairTotal2124449_8192 := qv497+qv496
theorem okpairTotal2124449_8192 : querySum sel valAt 2124449 8192=pairTotal2124449_8192 := pair_interval_join sel valAt 2124449 4096 4096 qv497 qv496 qc497 qc496
def pairTotal2132641_8192 := qv499+qv498
theorem okpairTotal2132641_8192 : querySum sel valAt 2132641 8192=pairTotal2132641_8192 := pair_interval_join sel valAt 2132641 4096 4096 qv499 qv498 qc499 qc498
def pairTotal2124449_16384 := pairTotal2132641_8192+pairTotal2124449_8192
theorem okpairTotal2124449_16384 : querySum sel valAt 2124449 16384=pairTotal2124449_16384 := pair_interval_join sel valAt 2124449 8192 8192 pairTotal2132641_8192 pairTotal2124449_8192 okpairTotal2132641_8192 okpairTotal2124449_8192
def pairTotal2140833_8192 := qv501+qv500
theorem okpairTotal2140833_8192 : querySum sel valAt 2140833 8192=pairTotal2140833_8192 := pair_interval_join sel valAt 2140833 4096 4096 qv501 qv500 qc501 qc500
def pairTotal2149025_8192 := qv503+qv502
theorem okpairTotal2149025_8192 : querySum sel valAt 2149025 8192=pairTotal2149025_8192 := pair_interval_join sel valAt 2149025 4096 4096 qv503 qv502 qc503 qc502
def pairTotal2140833_16384 := pairTotal2149025_8192+pairTotal2140833_8192
theorem okpairTotal2140833_16384 : querySum sel valAt 2140833 16384=pairTotal2140833_16384 := pair_interval_join sel valAt 2140833 8192 8192 pairTotal2149025_8192 pairTotal2140833_8192 okpairTotal2149025_8192 okpairTotal2140833_8192
def pairTotal2124449_32768 := pairTotal2140833_16384+pairTotal2124449_16384
theorem okpairTotal2124449_32768 : querySum sel valAt 2124449 32768=pairTotal2124449_32768 := pair_interval_join sel valAt 2124449 16384 16384 pairTotal2140833_16384 pairTotal2124449_16384 okpairTotal2140833_16384 okpairTotal2124449_16384
def pairTotal2157217_8192 := qv505+qv504
theorem okpairTotal2157217_8192 : querySum sel valAt 2157217 8192=pairTotal2157217_8192 := pair_interval_join sel valAt 2157217 4096 4096 qv505 qv504 qc505 qc504
def pairTotal2165409_8192 := qv507+qv506
theorem okpairTotal2165409_8192 : querySum sel valAt 2165409 8192=pairTotal2165409_8192 := pair_interval_join sel valAt 2165409 4096 4096 qv507 qv506 qc507 qc506
def pairTotal2157217_16384 := pairTotal2165409_8192+pairTotal2157217_8192
theorem okpairTotal2157217_16384 : querySum sel valAt 2157217 16384=pairTotal2157217_16384 := pair_interval_join sel valAt 2157217 8192 8192 pairTotal2165409_8192 pairTotal2157217_8192 okpairTotal2165409_8192 okpairTotal2157217_8192
def pairTotal2173601_8192 := qv509+qv508
theorem okpairTotal2173601_8192 : querySum sel valAt 2173601 8192=pairTotal2173601_8192 := pair_interval_join sel valAt 2173601 4096 4096 qv509 qv508 qc509 qc508
def pairTotal2181793_8192 := qv511+qv510
theorem okpairTotal2181793_8192 : querySum sel valAt 2181793 8192=pairTotal2181793_8192 := pair_interval_join sel valAt 2181793 4096 4096 qv511 qv510 qc511 qc510
def pairTotal2173601_16384 := pairTotal2181793_8192+pairTotal2173601_8192
theorem okpairTotal2173601_16384 : querySum sel valAt 2173601 16384=pairTotal2173601_16384 := pair_interval_join sel valAt 2173601 8192 8192 pairTotal2181793_8192 pairTotal2173601_8192 okpairTotal2181793_8192 okpairTotal2173601_8192
def pairTotal2157217_32768 := pairTotal2173601_16384+pairTotal2157217_16384
theorem okpairTotal2157217_32768 : querySum sel valAt 2157217 32768=pairTotal2157217_32768 := pair_interval_join sel valAt 2157217 16384 16384 pairTotal2173601_16384 pairTotal2157217_16384 okpairTotal2173601_16384 okpairTotal2157217_16384
def pairTotal2124449_65536 := pairTotal2157217_32768+pairTotal2124449_32768
theorem okpairTotal2124449_65536 : querySum sel valAt 2124449 65536=pairTotal2124449_65536 := pair_interval_join sel valAt 2124449 32768 32768 pairTotal2157217_32768 pairTotal2124449_32768 okpairTotal2157217_32768 okpairTotal2124449_32768
def pairTotal2058913_131072 := pairTotal2124449_65536+pairTotal2058913_65536
theorem okpairTotal2058913_131072 : querySum sel valAt 2058913 131072=pairTotal2058913_131072 := pair_interval_join sel valAt 2058913 65536 65536 pairTotal2124449_65536 pairTotal2058913_65536 okpairTotal2124449_65536 okpairTotal2058913_65536
def pairTotal1927841_262144 := pairTotal2058913_131072+pairTotal1927841_131072
theorem okpairTotal1927841_262144 : querySum sel valAt 1927841 262144=pairTotal1927841_262144 := pair_interval_join sel valAt 1927841 131072 131072 pairTotal2058913_131072 pairTotal1927841_131072 okpairTotal2058913_131072 okpairTotal1927841_131072
def pairTotal1665697_524288 := pairTotal1927841_262144+pairTotal1665697_262144
theorem okpairTotal1665697_524288 : querySum sel valAt 1665697 524288=pairTotal1665697_524288 := pair_interval_join sel valAt 1665697 262144 262144 pairTotal1927841_262144 pairTotal1665697_262144 okpairTotal1927841_262144 okpairTotal1665697_262144
end FiroozCount.WordCert14
