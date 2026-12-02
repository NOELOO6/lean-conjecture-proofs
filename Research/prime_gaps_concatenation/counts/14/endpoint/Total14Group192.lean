import PairGroups
import Word14Q192
import Word14Q193
import Word14Q194
import Word14Q195
import Word14Q196
import Word14Q197
import Word14Q198
import Word14Q199
import Word14Q200
import Word14Q201
import Word14Q202
import Word14Q203
import Word14Q204
import Word14Q205
import Word14Q206
import Word14Q207
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal6384289_8192 := qv1537+qv1536
theorem okpairTotal6384289_8192 : querySum sel valAt 6384289 8192=pairTotal6384289_8192 := pair_interval_join sel valAt 6384289 4096 4096 qv1537 qv1536 qc1537 qc1536
def pairTotal6392481_8192 := qv1539+qv1538
theorem okpairTotal6392481_8192 : querySum sel valAt 6392481 8192=pairTotal6392481_8192 := pair_interval_join sel valAt 6392481 4096 4096 qv1539 qv1538 qc1539 qc1538
def pairTotal6384289_16384 := pairTotal6392481_8192+pairTotal6384289_8192
theorem okpairTotal6384289_16384 : querySum sel valAt 6384289 16384=pairTotal6384289_16384 := pair_interval_join sel valAt 6384289 8192 8192 pairTotal6392481_8192 pairTotal6384289_8192 okpairTotal6392481_8192 okpairTotal6384289_8192
def pairTotal6400673_8192 := qv1541+qv1540
theorem okpairTotal6400673_8192 : querySum sel valAt 6400673 8192=pairTotal6400673_8192 := pair_interval_join sel valAt 6400673 4096 4096 qv1541 qv1540 qc1541 qc1540
def pairTotal6408865_8192 := qv1543+qv1542
theorem okpairTotal6408865_8192 : querySum sel valAt 6408865 8192=pairTotal6408865_8192 := pair_interval_join sel valAt 6408865 4096 4096 qv1543 qv1542 qc1543 qc1542
def pairTotal6400673_16384 := pairTotal6408865_8192+pairTotal6400673_8192
theorem okpairTotal6400673_16384 : querySum sel valAt 6400673 16384=pairTotal6400673_16384 := pair_interval_join sel valAt 6400673 8192 8192 pairTotal6408865_8192 pairTotal6400673_8192 okpairTotal6408865_8192 okpairTotal6400673_8192
def pairTotal6384289_32768 := pairTotal6400673_16384+pairTotal6384289_16384
theorem okpairTotal6384289_32768 : querySum sel valAt 6384289 32768=pairTotal6384289_32768 := pair_interval_join sel valAt 6384289 16384 16384 pairTotal6400673_16384 pairTotal6384289_16384 okpairTotal6400673_16384 okpairTotal6384289_16384
def pairTotal6417057_8192 := qv1545+qv1544
theorem okpairTotal6417057_8192 : querySum sel valAt 6417057 8192=pairTotal6417057_8192 := pair_interval_join sel valAt 6417057 4096 4096 qv1545 qv1544 qc1545 qc1544
def pairTotal6425249_8192 := qv1547+qv1546
theorem okpairTotal6425249_8192 : querySum sel valAt 6425249 8192=pairTotal6425249_8192 := pair_interval_join sel valAt 6425249 4096 4096 qv1547 qv1546 qc1547 qc1546
def pairTotal6417057_16384 := pairTotal6425249_8192+pairTotal6417057_8192
theorem okpairTotal6417057_16384 : querySum sel valAt 6417057 16384=pairTotal6417057_16384 := pair_interval_join sel valAt 6417057 8192 8192 pairTotal6425249_8192 pairTotal6417057_8192 okpairTotal6425249_8192 okpairTotal6417057_8192
def pairTotal6433441_8192 := qv1549+qv1548
theorem okpairTotal6433441_8192 : querySum sel valAt 6433441 8192=pairTotal6433441_8192 := pair_interval_join sel valAt 6433441 4096 4096 qv1549 qv1548 qc1549 qc1548
def pairTotal6441633_8192 := qv1551+qv1550
theorem okpairTotal6441633_8192 : querySum sel valAt 6441633 8192=pairTotal6441633_8192 := pair_interval_join sel valAt 6441633 4096 4096 qv1551 qv1550 qc1551 qc1550
def pairTotal6433441_16384 := pairTotal6441633_8192+pairTotal6433441_8192
theorem okpairTotal6433441_16384 : querySum sel valAt 6433441 16384=pairTotal6433441_16384 := pair_interval_join sel valAt 6433441 8192 8192 pairTotal6441633_8192 pairTotal6433441_8192 okpairTotal6441633_8192 okpairTotal6433441_8192
def pairTotal6417057_32768 := pairTotal6433441_16384+pairTotal6417057_16384
theorem okpairTotal6417057_32768 : querySum sel valAt 6417057 32768=pairTotal6417057_32768 := pair_interval_join sel valAt 6417057 16384 16384 pairTotal6433441_16384 pairTotal6417057_16384 okpairTotal6433441_16384 okpairTotal6417057_16384
def pairTotal6384289_65536 := pairTotal6417057_32768+pairTotal6384289_32768
theorem okpairTotal6384289_65536 : querySum sel valAt 6384289 65536=pairTotal6384289_65536 := pair_interval_join sel valAt 6384289 32768 32768 pairTotal6417057_32768 pairTotal6384289_32768 okpairTotal6417057_32768 okpairTotal6384289_32768
def pairTotal6449825_8192 := qv1553+qv1552
theorem okpairTotal6449825_8192 : querySum sel valAt 6449825 8192=pairTotal6449825_8192 := pair_interval_join sel valAt 6449825 4096 4096 qv1553 qv1552 qc1553 qc1552
def pairTotal6458017_8192 := qv1555+qv1554
theorem okpairTotal6458017_8192 : querySum sel valAt 6458017 8192=pairTotal6458017_8192 := pair_interval_join sel valAt 6458017 4096 4096 qv1555 qv1554 qc1555 qc1554
def pairTotal6449825_16384 := pairTotal6458017_8192+pairTotal6449825_8192
theorem okpairTotal6449825_16384 : querySum sel valAt 6449825 16384=pairTotal6449825_16384 := pair_interval_join sel valAt 6449825 8192 8192 pairTotal6458017_8192 pairTotal6449825_8192 okpairTotal6458017_8192 okpairTotal6449825_8192
def pairTotal6466209_8192 := qv1557+qv1556
theorem okpairTotal6466209_8192 : querySum sel valAt 6466209 8192=pairTotal6466209_8192 := pair_interval_join sel valAt 6466209 4096 4096 qv1557 qv1556 qc1557 qc1556
def pairTotal6474401_8192 := qv1559+qv1558
theorem okpairTotal6474401_8192 : querySum sel valAt 6474401 8192=pairTotal6474401_8192 := pair_interval_join sel valAt 6474401 4096 4096 qv1559 qv1558 qc1559 qc1558
def pairTotal6466209_16384 := pairTotal6474401_8192+pairTotal6466209_8192
theorem okpairTotal6466209_16384 : querySum sel valAt 6466209 16384=pairTotal6466209_16384 := pair_interval_join sel valAt 6466209 8192 8192 pairTotal6474401_8192 pairTotal6466209_8192 okpairTotal6474401_8192 okpairTotal6466209_8192
def pairTotal6449825_32768 := pairTotal6466209_16384+pairTotal6449825_16384
theorem okpairTotal6449825_32768 : querySum sel valAt 6449825 32768=pairTotal6449825_32768 := pair_interval_join sel valAt 6449825 16384 16384 pairTotal6466209_16384 pairTotal6449825_16384 okpairTotal6466209_16384 okpairTotal6449825_16384
def pairTotal6482593_8192 := qv1561+qv1560
theorem okpairTotal6482593_8192 : querySum sel valAt 6482593 8192=pairTotal6482593_8192 := pair_interval_join sel valAt 6482593 4096 4096 qv1561 qv1560 qc1561 qc1560
def pairTotal6490785_8192 := qv1563+qv1562
theorem okpairTotal6490785_8192 : querySum sel valAt 6490785 8192=pairTotal6490785_8192 := pair_interval_join sel valAt 6490785 4096 4096 qv1563 qv1562 qc1563 qc1562
def pairTotal6482593_16384 := pairTotal6490785_8192+pairTotal6482593_8192
theorem okpairTotal6482593_16384 : querySum sel valAt 6482593 16384=pairTotal6482593_16384 := pair_interval_join sel valAt 6482593 8192 8192 pairTotal6490785_8192 pairTotal6482593_8192 okpairTotal6490785_8192 okpairTotal6482593_8192
def pairTotal6498977_8192 := qv1565+qv1564
theorem okpairTotal6498977_8192 : querySum sel valAt 6498977 8192=pairTotal6498977_8192 := pair_interval_join sel valAt 6498977 4096 4096 qv1565 qv1564 qc1565 qc1564
def pairTotal6507169_8192 := qv1567+qv1566
theorem okpairTotal6507169_8192 : querySum sel valAt 6507169 8192=pairTotal6507169_8192 := pair_interval_join sel valAt 6507169 4096 4096 qv1567 qv1566 qc1567 qc1566
def pairTotal6498977_16384 := pairTotal6507169_8192+pairTotal6498977_8192
theorem okpairTotal6498977_16384 : querySum sel valAt 6498977 16384=pairTotal6498977_16384 := pair_interval_join sel valAt 6498977 8192 8192 pairTotal6507169_8192 pairTotal6498977_8192 okpairTotal6507169_8192 okpairTotal6498977_8192
def pairTotal6482593_32768 := pairTotal6498977_16384+pairTotal6482593_16384
theorem okpairTotal6482593_32768 : querySum sel valAt 6482593 32768=pairTotal6482593_32768 := pair_interval_join sel valAt 6482593 16384 16384 pairTotal6498977_16384 pairTotal6482593_16384 okpairTotal6498977_16384 okpairTotal6482593_16384
def pairTotal6449825_65536 := pairTotal6482593_32768+pairTotal6449825_32768
theorem okpairTotal6449825_65536 : querySum sel valAt 6449825 65536=pairTotal6449825_65536 := pair_interval_join sel valAt 6449825 32768 32768 pairTotal6482593_32768 pairTotal6449825_32768 okpairTotal6482593_32768 okpairTotal6449825_32768
def pairTotal6384289_131072 := pairTotal6449825_65536+pairTotal6384289_65536
theorem okpairTotal6384289_131072 : querySum sel valAt 6384289 131072=pairTotal6384289_131072 := pair_interval_join sel valAt 6384289 65536 65536 pairTotal6449825_65536 pairTotal6384289_65536 okpairTotal6449825_65536 okpairTotal6384289_65536
def pairTotal6515361_8192 := qv1569+qv1568
theorem okpairTotal6515361_8192 : querySum sel valAt 6515361 8192=pairTotal6515361_8192 := pair_interval_join sel valAt 6515361 4096 4096 qv1569 qv1568 qc1569 qc1568
def pairTotal6523553_8192 := qv1571+qv1570
theorem okpairTotal6523553_8192 : querySum sel valAt 6523553 8192=pairTotal6523553_8192 := pair_interval_join sel valAt 6523553 4096 4096 qv1571 qv1570 qc1571 qc1570
def pairTotal6515361_16384 := pairTotal6523553_8192+pairTotal6515361_8192
theorem okpairTotal6515361_16384 : querySum sel valAt 6515361 16384=pairTotal6515361_16384 := pair_interval_join sel valAt 6515361 8192 8192 pairTotal6523553_8192 pairTotal6515361_8192 okpairTotal6523553_8192 okpairTotal6515361_8192
def pairTotal6531745_8192 := qv1573+qv1572
theorem okpairTotal6531745_8192 : querySum sel valAt 6531745 8192=pairTotal6531745_8192 := pair_interval_join sel valAt 6531745 4096 4096 qv1573 qv1572 qc1573 qc1572
def pairTotal6539937_8192 := qv1575+qv1574
theorem okpairTotal6539937_8192 : querySum sel valAt 6539937 8192=pairTotal6539937_8192 := pair_interval_join sel valAt 6539937 4096 4096 qv1575 qv1574 qc1575 qc1574
def pairTotal6531745_16384 := pairTotal6539937_8192+pairTotal6531745_8192
theorem okpairTotal6531745_16384 : querySum sel valAt 6531745 16384=pairTotal6531745_16384 := pair_interval_join sel valAt 6531745 8192 8192 pairTotal6539937_8192 pairTotal6531745_8192 okpairTotal6539937_8192 okpairTotal6531745_8192
def pairTotal6515361_32768 := pairTotal6531745_16384+pairTotal6515361_16384
theorem okpairTotal6515361_32768 : querySum sel valAt 6515361 32768=pairTotal6515361_32768 := pair_interval_join sel valAt 6515361 16384 16384 pairTotal6531745_16384 pairTotal6515361_16384 okpairTotal6531745_16384 okpairTotal6515361_16384
def pairTotal6548129_8192 := qv1577+qv1576
theorem okpairTotal6548129_8192 : querySum sel valAt 6548129 8192=pairTotal6548129_8192 := pair_interval_join sel valAt 6548129 4096 4096 qv1577 qv1576 qc1577 qc1576
def pairTotal6556321_8192 := qv1579+qv1578
theorem okpairTotal6556321_8192 : querySum sel valAt 6556321 8192=pairTotal6556321_8192 := pair_interval_join sel valAt 6556321 4096 4096 qv1579 qv1578 qc1579 qc1578
def pairTotal6548129_16384 := pairTotal6556321_8192+pairTotal6548129_8192
theorem okpairTotal6548129_16384 : querySum sel valAt 6548129 16384=pairTotal6548129_16384 := pair_interval_join sel valAt 6548129 8192 8192 pairTotal6556321_8192 pairTotal6548129_8192 okpairTotal6556321_8192 okpairTotal6548129_8192
def pairTotal6564513_8192 := qv1581+qv1580
theorem okpairTotal6564513_8192 : querySum sel valAt 6564513 8192=pairTotal6564513_8192 := pair_interval_join sel valAt 6564513 4096 4096 qv1581 qv1580 qc1581 qc1580
def pairTotal6572705_8192 := qv1583+qv1582
theorem okpairTotal6572705_8192 : querySum sel valAt 6572705 8192=pairTotal6572705_8192 := pair_interval_join sel valAt 6572705 4096 4096 qv1583 qv1582 qc1583 qc1582
def pairTotal6564513_16384 := pairTotal6572705_8192+pairTotal6564513_8192
theorem okpairTotal6564513_16384 : querySum sel valAt 6564513 16384=pairTotal6564513_16384 := pair_interval_join sel valAt 6564513 8192 8192 pairTotal6572705_8192 pairTotal6564513_8192 okpairTotal6572705_8192 okpairTotal6564513_8192
def pairTotal6548129_32768 := pairTotal6564513_16384+pairTotal6548129_16384
theorem okpairTotal6548129_32768 : querySum sel valAt 6548129 32768=pairTotal6548129_32768 := pair_interval_join sel valAt 6548129 16384 16384 pairTotal6564513_16384 pairTotal6548129_16384 okpairTotal6564513_16384 okpairTotal6548129_16384
def pairTotal6515361_65536 := pairTotal6548129_32768+pairTotal6515361_32768
theorem okpairTotal6515361_65536 : querySum sel valAt 6515361 65536=pairTotal6515361_65536 := pair_interval_join sel valAt 6515361 32768 32768 pairTotal6548129_32768 pairTotal6515361_32768 okpairTotal6548129_32768 okpairTotal6515361_32768
def pairTotal6580897_8192 := qv1585+qv1584
theorem okpairTotal6580897_8192 : querySum sel valAt 6580897 8192=pairTotal6580897_8192 := pair_interval_join sel valAt 6580897 4096 4096 qv1585 qv1584 qc1585 qc1584
def pairTotal6589089_8192 := qv1587+qv1586
theorem okpairTotal6589089_8192 : querySum sel valAt 6589089 8192=pairTotal6589089_8192 := pair_interval_join sel valAt 6589089 4096 4096 qv1587 qv1586 qc1587 qc1586
def pairTotal6580897_16384 := pairTotal6589089_8192+pairTotal6580897_8192
theorem okpairTotal6580897_16384 : querySum sel valAt 6580897 16384=pairTotal6580897_16384 := pair_interval_join sel valAt 6580897 8192 8192 pairTotal6589089_8192 pairTotal6580897_8192 okpairTotal6589089_8192 okpairTotal6580897_8192
def pairTotal6597281_8192 := qv1589+qv1588
theorem okpairTotal6597281_8192 : querySum sel valAt 6597281 8192=pairTotal6597281_8192 := pair_interval_join sel valAt 6597281 4096 4096 qv1589 qv1588 qc1589 qc1588
def pairTotal6605473_8192 := qv1591+qv1590
theorem okpairTotal6605473_8192 : querySum sel valAt 6605473 8192=pairTotal6605473_8192 := pair_interval_join sel valAt 6605473 4096 4096 qv1591 qv1590 qc1591 qc1590
def pairTotal6597281_16384 := pairTotal6605473_8192+pairTotal6597281_8192
theorem okpairTotal6597281_16384 : querySum sel valAt 6597281 16384=pairTotal6597281_16384 := pair_interval_join sel valAt 6597281 8192 8192 pairTotal6605473_8192 pairTotal6597281_8192 okpairTotal6605473_8192 okpairTotal6597281_8192
def pairTotal6580897_32768 := pairTotal6597281_16384+pairTotal6580897_16384
theorem okpairTotal6580897_32768 : querySum sel valAt 6580897 32768=pairTotal6580897_32768 := pair_interval_join sel valAt 6580897 16384 16384 pairTotal6597281_16384 pairTotal6580897_16384 okpairTotal6597281_16384 okpairTotal6580897_16384
def pairTotal6613665_8192 := qv1593+qv1592
theorem okpairTotal6613665_8192 : querySum sel valAt 6613665 8192=pairTotal6613665_8192 := pair_interval_join sel valAt 6613665 4096 4096 qv1593 qv1592 qc1593 qc1592
def pairTotal6621857_8192 := qv1595+qv1594
theorem okpairTotal6621857_8192 : querySum sel valAt 6621857 8192=pairTotal6621857_8192 := pair_interval_join sel valAt 6621857 4096 4096 qv1595 qv1594 qc1595 qc1594
def pairTotal6613665_16384 := pairTotal6621857_8192+pairTotal6613665_8192
theorem okpairTotal6613665_16384 : querySum sel valAt 6613665 16384=pairTotal6613665_16384 := pair_interval_join sel valAt 6613665 8192 8192 pairTotal6621857_8192 pairTotal6613665_8192 okpairTotal6621857_8192 okpairTotal6613665_8192
def pairTotal6630049_8192 := qv1597+qv1596
theorem okpairTotal6630049_8192 : querySum sel valAt 6630049 8192=pairTotal6630049_8192 := pair_interval_join sel valAt 6630049 4096 4096 qv1597 qv1596 qc1597 qc1596
def pairTotal6638241_8192 := qv1599+qv1598
theorem okpairTotal6638241_8192 : querySum sel valAt 6638241 8192=pairTotal6638241_8192 := pair_interval_join sel valAt 6638241 4096 4096 qv1599 qv1598 qc1599 qc1598
def pairTotal6630049_16384 := pairTotal6638241_8192+pairTotal6630049_8192
theorem okpairTotal6630049_16384 : querySum sel valAt 6630049 16384=pairTotal6630049_16384 := pair_interval_join sel valAt 6630049 8192 8192 pairTotal6638241_8192 pairTotal6630049_8192 okpairTotal6638241_8192 okpairTotal6630049_8192
def pairTotal6613665_32768 := pairTotal6630049_16384+pairTotal6613665_16384
theorem okpairTotal6613665_32768 : querySum sel valAt 6613665 32768=pairTotal6613665_32768 := pair_interval_join sel valAt 6613665 16384 16384 pairTotal6630049_16384 pairTotal6613665_16384 okpairTotal6630049_16384 okpairTotal6613665_16384
def pairTotal6580897_65536 := pairTotal6613665_32768+pairTotal6580897_32768
theorem okpairTotal6580897_65536 : querySum sel valAt 6580897 65536=pairTotal6580897_65536 := pair_interval_join sel valAt 6580897 32768 32768 pairTotal6613665_32768 pairTotal6580897_32768 okpairTotal6613665_32768 okpairTotal6580897_32768
def pairTotal6515361_131072 := pairTotal6580897_65536+pairTotal6515361_65536
theorem okpairTotal6515361_131072 : querySum sel valAt 6515361 131072=pairTotal6515361_131072 := pair_interval_join sel valAt 6515361 65536 65536 pairTotal6580897_65536 pairTotal6515361_65536 okpairTotal6580897_65536 okpairTotal6515361_65536
def pairTotal6384289_262144 := pairTotal6515361_131072+pairTotal6384289_131072
theorem okpairTotal6384289_262144 : querySum sel valAt 6384289 262144=pairTotal6384289_262144 := pair_interval_join sel valAt 6384289 131072 131072 pairTotal6515361_131072 pairTotal6384289_131072 okpairTotal6515361_131072 okpairTotal6384289_131072
def pairTotal6646433_8192 := qv1601+qv1600
theorem okpairTotal6646433_8192 : querySum sel valAt 6646433 8192=pairTotal6646433_8192 := pair_interval_join sel valAt 6646433 4096 4096 qv1601 qv1600 qc1601 qc1600
def pairTotal6654625_8192 := qv1603+qv1602
theorem okpairTotal6654625_8192 : querySum sel valAt 6654625 8192=pairTotal6654625_8192 := pair_interval_join sel valAt 6654625 4096 4096 qv1603 qv1602 qc1603 qc1602
def pairTotal6646433_16384 := pairTotal6654625_8192+pairTotal6646433_8192
theorem okpairTotal6646433_16384 : querySum sel valAt 6646433 16384=pairTotal6646433_16384 := pair_interval_join sel valAt 6646433 8192 8192 pairTotal6654625_8192 pairTotal6646433_8192 okpairTotal6654625_8192 okpairTotal6646433_8192
def pairTotal6662817_8192 := qv1605+qv1604
theorem okpairTotal6662817_8192 : querySum sel valAt 6662817 8192=pairTotal6662817_8192 := pair_interval_join sel valAt 6662817 4096 4096 qv1605 qv1604 qc1605 qc1604
def pairTotal6671009_8192 := qv1607+qv1606
theorem okpairTotal6671009_8192 : querySum sel valAt 6671009 8192=pairTotal6671009_8192 := pair_interval_join sel valAt 6671009 4096 4096 qv1607 qv1606 qc1607 qc1606
def pairTotal6662817_16384 := pairTotal6671009_8192+pairTotal6662817_8192
theorem okpairTotal6662817_16384 : querySum sel valAt 6662817 16384=pairTotal6662817_16384 := pair_interval_join sel valAt 6662817 8192 8192 pairTotal6671009_8192 pairTotal6662817_8192 okpairTotal6671009_8192 okpairTotal6662817_8192
def pairTotal6646433_32768 := pairTotal6662817_16384+pairTotal6646433_16384
theorem okpairTotal6646433_32768 : querySum sel valAt 6646433 32768=pairTotal6646433_32768 := pair_interval_join sel valAt 6646433 16384 16384 pairTotal6662817_16384 pairTotal6646433_16384 okpairTotal6662817_16384 okpairTotal6646433_16384
def pairTotal6679201_8192 := qv1609+qv1608
theorem okpairTotal6679201_8192 : querySum sel valAt 6679201 8192=pairTotal6679201_8192 := pair_interval_join sel valAt 6679201 4096 4096 qv1609 qv1608 qc1609 qc1608
def pairTotal6687393_8192 := qv1611+qv1610
theorem okpairTotal6687393_8192 : querySum sel valAt 6687393 8192=pairTotal6687393_8192 := pair_interval_join sel valAt 6687393 4096 4096 qv1611 qv1610 qc1611 qc1610
def pairTotal6679201_16384 := pairTotal6687393_8192+pairTotal6679201_8192
theorem okpairTotal6679201_16384 : querySum sel valAt 6679201 16384=pairTotal6679201_16384 := pair_interval_join sel valAt 6679201 8192 8192 pairTotal6687393_8192 pairTotal6679201_8192 okpairTotal6687393_8192 okpairTotal6679201_8192
def pairTotal6695585_8192 := qv1613+qv1612
theorem okpairTotal6695585_8192 : querySum sel valAt 6695585 8192=pairTotal6695585_8192 := pair_interval_join sel valAt 6695585 4096 4096 qv1613 qv1612 qc1613 qc1612
def pairTotal6703777_8192 := qv1615+qv1614
theorem okpairTotal6703777_8192 : querySum sel valAt 6703777 8192=pairTotal6703777_8192 := pair_interval_join sel valAt 6703777 4096 4096 qv1615 qv1614 qc1615 qc1614
def pairTotal6695585_16384 := pairTotal6703777_8192+pairTotal6695585_8192
theorem okpairTotal6695585_16384 : querySum sel valAt 6695585 16384=pairTotal6695585_16384 := pair_interval_join sel valAt 6695585 8192 8192 pairTotal6703777_8192 pairTotal6695585_8192 okpairTotal6703777_8192 okpairTotal6695585_8192
def pairTotal6679201_32768 := pairTotal6695585_16384+pairTotal6679201_16384
theorem okpairTotal6679201_32768 : querySum sel valAt 6679201 32768=pairTotal6679201_32768 := pair_interval_join sel valAt 6679201 16384 16384 pairTotal6695585_16384 pairTotal6679201_16384 okpairTotal6695585_16384 okpairTotal6679201_16384
def pairTotal6646433_65536 := pairTotal6679201_32768+pairTotal6646433_32768
theorem okpairTotal6646433_65536 : querySum sel valAt 6646433 65536=pairTotal6646433_65536 := pair_interval_join sel valAt 6646433 32768 32768 pairTotal6679201_32768 pairTotal6646433_32768 okpairTotal6679201_32768 okpairTotal6646433_32768
def pairTotal6711969_8192 := qv1617+qv1616
theorem okpairTotal6711969_8192 : querySum sel valAt 6711969 8192=pairTotal6711969_8192 := pair_interval_join sel valAt 6711969 4096 4096 qv1617 qv1616 qc1617 qc1616
def pairTotal6720161_8192 := qv1619+qv1618
theorem okpairTotal6720161_8192 : querySum sel valAt 6720161 8192=pairTotal6720161_8192 := pair_interval_join sel valAt 6720161 4096 4096 qv1619 qv1618 qc1619 qc1618
def pairTotal6711969_16384 := pairTotal6720161_8192+pairTotal6711969_8192
theorem okpairTotal6711969_16384 : querySum sel valAt 6711969 16384=pairTotal6711969_16384 := pair_interval_join sel valAt 6711969 8192 8192 pairTotal6720161_8192 pairTotal6711969_8192 okpairTotal6720161_8192 okpairTotal6711969_8192
def pairTotal6728353_8192 := qv1621+qv1620
theorem okpairTotal6728353_8192 : querySum sel valAt 6728353 8192=pairTotal6728353_8192 := pair_interval_join sel valAt 6728353 4096 4096 qv1621 qv1620 qc1621 qc1620
def pairTotal6736545_8192 := qv1623+qv1622
theorem okpairTotal6736545_8192 : querySum sel valAt 6736545 8192=pairTotal6736545_8192 := pair_interval_join sel valAt 6736545 4096 4096 qv1623 qv1622 qc1623 qc1622
def pairTotal6728353_16384 := pairTotal6736545_8192+pairTotal6728353_8192
theorem okpairTotal6728353_16384 : querySum sel valAt 6728353 16384=pairTotal6728353_16384 := pair_interval_join sel valAt 6728353 8192 8192 pairTotal6736545_8192 pairTotal6728353_8192 okpairTotal6736545_8192 okpairTotal6728353_8192
def pairTotal6711969_32768 := pairTotal6728353_16384+pairTotal6711969_16384
theorem okpairTotal6711969_32768 : querySum sel valAt 6711969 32768=pairTotal6711969_32768 := pair_interval_join sel valAt 6711969 16384 16384 pairTotal6728353_16384 pairTotal6711969_16384 okpairTotal6728353_16384 okpairTotal6711969_16384
def pairTotal6744737_8192 := qv1625+qv1624
theorem okpairTotal6744737_8192 : querySum sel valAt 6744737 8192=pairTotal6744737_8192 := pair_interval_join sel valAt 6744737 4096 4096 qv1625 qv1624 qc1625 qc1624
def pairTotal6752929_8192 := qv1627+qv1626
theorem okpairTotal6752929_8192 : querySum sel valAt 6752929 8192=pairTotal6752929_8192 := pair_interval_join sel valAt 6752929 4096 4096 qv1627 qv1626 qc1627 qc1626
def pairTotal6744737_16384 := pairTotal6752929_8192+pairTotal6744737_8192
theorem okpairTotal6744737_16384 : querySum sel valAt 6744737 16384=pairTotal6744737_16384 := pair_interval_join sel valAt 6744737 8192 8192 pairTotal6752929_8192 pairTotal6744737_8192 okpairTotal6752929_8192 okpairTotal6744737_8192
def pairTotal6761121_8192 := qv1629+qv1628
theorem okpairTotal6761121_8192 : querySum sel valAt 6761121 8192=pairTotal6761121_8192 := pair_interval_join sel valAt 6761121 4096 4096 qv1629 qv1628 qc1629 qc1628
def pairTotal6769313_8192 := qv1631+qv1630
theorem okpairTotal6769313_8192 : querySum sel valAt 6769313 8192=pairTotal6769313_8192 := pair_interval_join sel valAt 6769313 4096 4096 qv1631 qv1630 qc1631 qc1630
def pairTotal6761121_16384 := pairTotal6769313_8192+pairTotal6761121_8192
theorem okpairTotal6761121_16384 : querySum sel valAt 6761121 16384=pairTotal6761121_16384 := pair_interval_join sel valAt 6761121 8192 8192 pairTotal6769313_8192 pairTotal6761121_8192 okpairTotal6769313_8192 okpairTotal6761121_8192
def pairTotal6744737_32768 := pairTotal6761121_16384+pairTotal6744737_16384
theorem okpairTotal6744737_32768 : querySum sel valAt 6744737 32768=pairTotal6744737_32768 := pair_interval_join sel valAt 6744737 16384 16384 pairTotal6761121_16384 pairTotal6744737_16384 okpairTotal6761121_16384 okpairTotal6744737_16384
def pairTotal6711969_65536 := pairTotal6744737_32768+pairTotal6711969_32768
theorem okpairTotal6711969_65536 : querySum sel valAt 6711969 65536=pairTotal6711969_65536 := pair_interval_join sel valAt 6711969 32768 32768 pairTotal6744737_32768 pairTotal6711969_32768 okpairTotal6744737_32768 okpairTotal6711969_32768
def pairTotal6646433_131072 := pairTotal6711969_65536+pairTotal6646433_65536
theorem okpairTotal6646433_131072 : querySum sel valAt 6646433 131072=pairTotal6646433_131072 := pair_interval_join sel valAt 6646433 65536 65536 pairTotal6711969_65536 pairTotal6646433_65536 okpairTotal6711969_65536 okpairTotal6646433_65536
def pairTotal6777505_8192 := qv1633+qv1632
theorem okpairTotal6777505_8192 : querySum sel valAt 6777505 8192=pairTotal6777505_8192 := pair_interval_join sel valAt 6777505 4096 4096 qv1633 qv1632 qc1633 qc1632
def pairTotal6785697_8192 := qv1635+qv1634
theorem okpairTotal6785697_8192 : querySum sel valAt 6785697 8192=pairTotal6785697_8192 := pair_interval_join sel valAt 6785697 4096 4096 qv1635 qv1634 qc1635 qc1634
def pairTotal6777505_16384 := pairTotal6785697_8192+pairTotal6777505_8192
theorem okpairTotal6777505_16384 : querySum sel valAt 6777505 16384=pairTotal6777505_16384 := pair_interval_join sel valAt 6777505 8192 8192 pairTotal6785697_8192 pairTotal6777505_8192 okpairTotal6785697_8192 okpairTotal6777505_8192
def pairTotal6793889_8192 := qv1637+qv1636
theorem okpairTotal6793889_8192 : querySum sel valAt 6793889 8192=pairTotal6793889_8192 := pair_interval_join sel valAt 6793889 4096 4096 qv1637 qv1636 qc1637 qc1636
def pairTotal6802081_8192 := qv1639+qv1638
theorem okpairTotal6802081_8192 : querySum sel valAt 6802081 8192=pairTotal6802081_8192 := pair_interval_join sel valAt 6802081 4096 4096 qv1639 qv1638 qc1639 qc1638
def pairTotal6793889_16384 := pairTotal6802081_8192+pairTotal6793889_8192
theorem okpairTotal6793889_16384 : querySum sel valAt 6793889 16384=pairTotal6793889_16384 := pair_interval_join sel valAt 6793889 8192 8192 pairTotal6802081_8192 pairTotal6793889_8192 okpairTotal6802081_8192 okpairTotal6793889_8192
def pairTotal6777505_32768 := pairTotal6793889_16384+pairTotal6777505_16384
theorem okpairTotal6777505_32768 : querySum sel valAt 6777505 32768=pairTotal6777505_32768 := pair_interval_join sel valAt 6777505 16384 16384 pairTotal6793889_16384 pairTotal6777505_16384 okpairTotal6793889_16384 okpairTotal6777505_16384
def pairTotal6810273_8192 := qv1641+qv1640
theorem okpairTotal6810273_8192 : querySum sel valAt 6810273 8192=pairTotal6810273_8192 := pair_interval_join sel valAt 6810273 4096 4096 qv1641 qv1640 qc1641 qc1640
def pairTotal6818465_8192 := qv1643+qv1642
theorem okpairTotal6818465_8192 : querySum sel valAt 6818465 8192=pairTotal6818465_8192 := pair_interval_join sel valAt 6818465 4096 4096 qv1643 qv1642 qc1643 qc1642
def pairTotal6810273_16384 := pairTotal6818465_8192+pairTotal6810273_8192
theorem okpairTotal6810273_16384 : querySum sel valAt 6810273 16384=pairTotal6810273_16384 := pair_interval_join sel valAt 6810273 8192 8192 pairTotal6818465_8192 pairTotal6810273_8192 okpairTotal6818465_8192 okpairTotal6810273_8192
def pairTotal6826657_8192 := qv1645+qv1644
theorem okpairTotal6826657_8192 : querySum sel valAt 6826657 8192=pairTotal6826657_8192 := pair_interval_join sel valAt 6826657 4096 4096 qv1645 qv1644 qc1645 qc1644
def pairTotal6834849_8192 := qv1647+qv1646
theorem okpairTotal6834849_8192 : querySum sel valAt 6834849 8192=pairTotal6834849_8192 := pair_interval_join sel valAt 6834849 4096 4096 qv1647 qv1646 qc1647 qc1646
def pairTotal6826657_16384 := pairTotal6834849_8192+pairTotal6826657_8192
theorem okpairTotal6826657_16384 : querySum sel valAt 6826657 16384=pairTotal6826657_16384 := pair_interval_join sel valAt 6826657 8192 8192 pairTotal6834849_8192 pairTotal6826657_8192 okpairTotal6834849_8192 okpairTotal6826657_8192
def pairTotal6810273_32768 := pairTotal6826657_16384+pairTotal6810273_16384
theorem okpairTotal6810273_32768 : querySum sel valAt 6810273 32768=pairTotal6810273_32768 := pair_interval_join sel valAt 6810273 16384 16384 pairTotal6826657_16384 pairTotal6810273_16384 okpairTotal6826657_16384 okpairTotal6810273_16384
def pairTotal6777505_65536 := pairTotal6810273_32768+pairTotal6777505_32768
theorem okpairTotal6777505_65536 : querySum sel valAt 6777505 65536=pairTotal6777505_65536 := pair_interval_join sel valAt 6777505 32768 32768 pairTotal6810273_32768 pairTotal6777505_32768 okpairTotal6810273_32768 okpairTotal6777505_32768
def pairTotal6843041_8192 := qv1649+qv1648
theorem okpairTotal6843041_8192 : querySum sel valAt 6843041 8192=pairTotal6843041_8192 := pair_interval_join sel valAt 6843041 4096 4096 qv1649 qv1648 qc1649 qc1648
def pairTotal6851233_8192 := qv1651+qv1650
theorem okpairTotal6851233_8192 : querySum sel valAt 6851233 8192=pairTotal6851233_8192 := pair_interval_join sel valAt 6851233 4096 4096 qv1651 qv1650 qc1651 qc1650
def pairTotal6843041_16384 := pairTotal6851233_8192+pairTotal6843041_8192
theorem okpairTotal6843041_16384 : querySum sel valAt 6843041 16384=pairTotal6843041_16384 := pair_interval_join sel valAt 6843041 8192 8192 pairTotal6851233_8192 pairTotal6843041_8192 okpairTotal6851233_8192 okpairTotal6843041_8192
def pairTotal6859425_8192 := qv1653+qv1652
theorem okpairTotal6859425_8192 : querySum sel valAt 6859425 8192=pairTotal6859425_8192 := pair_interval_join sel valAt 6859425 4096 4096 qv1653 qv1652 qc1653 qc1652
def pairTotal6867617_8192 := qv1655+qv1654
theorem okpairTotal6867617_8192 : querySum sel valAt 6867617 8192=pairTotal6867617_8192 := pair_interval_join sel valAt 6867617 4096 4096 qv1655 qv1654 qc1655 qc1654
def pairTotal6859425_16384 := pairTotal6867617_8192+pairTotal6859425_8192
theorem okpairTotal6859425_16384 : querySum sel valAt 6859425 16384=pairTotal6859425_16384 := pair_interval_join sel valAt 6859425 8192 8192 pairTotal6867617_8192 pairTotal6859425_8192 okpairTotal6867617_8192 okpairTotal6859425_8192
def pairTotal6843041_32768 := pairTotal6859425_16384+pairTotal6843041_16384
theorem okpairTotal6843041_32768 : querySum sel valAt 6843041 32768=pairTotal6843041_32768 := pair_interval_join sel valAt 6843041 16384 16384 pairTotal6859425_16384 pairTotal6843041_16384 okpairTotal6859425_16384 okpairTotal6843041_16384
def pairTotal6875809_8192 := qv1657+qv1656
theorem okpairTotal6875809_8192 : querySum sel valAt 6875809 8192=pairTotal6875809_8192 := pair_interval_join sel valAt 6875809 4096 4096 qv1657 qv1656 qc1657 qc1656
def pairTotal6884001_8192 := qv1659+qv1658
theorem okpairTotal6884001_8192 : querySum sel valAt 6884001 8192=pairTotal6884001_8192 := pair_interval_join sel valAt 6884001 4096 4096 qv1659 qv1658 qc1659 qc1658
def pairTotal6875809_16384 := pairTotal6884001_8192+pairTotal6875809_8192
theorem okpairTotal6875809_16384 : querySum sel valAt 6875809 16384=pairTotal6875809_16384 := pair_interval_join sel valAt 6875809 8192 8192 pairTotal6884001_8192 pairTotal6875809_8192 okpairTotal6884001_8192 okpairTotal6875809_8192
def pairTotal6892193_8192 := qv1661+qv1660
theorem okpairTotal6892193_8192 : querySum sel valAt 6892193 8192=pairTotal6892193_8192 := pair_interval_join sel valAt 6892193 4096 4096 qv1661 qv1660 qc1661 qc1660
def pairTotal6900385_8192 := qv1663+qv1662
theorem okpairTotal6900385_8192 : querySum sel valAt 6900385 8192=pairTotal6900385_8192 := pair_interval_join sel valAt 6900385 4096 4096 qv1663 qv1662 qc1663 qc1662
def pairTotal6892193_16384 := pairTotal6900385_8192+pairTotal6892193_8192
theorem okpairTotal6892193_16384 : querySum sel valAt 6892193 16384=pairTotal6892193_16384 := pair_interval_join sel valAt 6892193 8192 8192 pairTotal6900385_8192 pairTotal6892193_8192 okpairTotal6900385_8192 okpairTotal6892193_8192
def pairTotal6875809_32768 := pairTotal6892193_16384+pairTotal6875809_16384
theorem okpairTotal6875809_32768 : querySum sel valAt 6875809 32768=pairTotal6875809_32768 := pair_interval_join sel valAt 6875809 16384 16384 pairTotal6892193_16384 pairTotal6875809_16384 okpairTotal6892193_16384 okpairTotal6875809_16384
def pairTotal6843041_65536 := pairTotal6875809_32768+pairTotal6843041_32768
theorem okpairTotal6843041_65536 : querySum sel valAt 6843041 65536=pairTotal6843041_65536 := pair_interval_join sel valAt 6843041 32768 32768 pairTotal6875809_32768 pairTotal6843041_32768 okpairTotal6875809_32768 okpairTotal6843041_32768
def pairTotal6777505_131072 := pairTotal6843041_65536+pairTotal6777505_65536
theorem okpairTotal6777505_131072 : querySum sel valAt 6777505 131072=pairTotal6777505_131072 := pair_interval_join sel valAt 6777505 65536 65536 pairTotal6843041_65536 pairTotal6777505_65536 okpairTotal6843041_65536 okpairTotal6777505_65536
def pairTotal6646433_262144 := pairTotal6777505_131072+pairTotal6646433_131072
theorem okpairTotal6646433_262144 : querySum sel valAt 6646433 262144=pairTotal6646433_262144 := pair_interval_join sel valAt 6646433 131072 131072 pairTotal6777505_131072 pairTotal6646433_131072 okpairTotal6777505_131072 okpairTotal6646433_131072
def pairTotal6384289_524288 := pairTotal6646433_262144+pairTotal6384289_262144
theorem okpairTotal6384289_524288 : querySum sel valAt 6384289 524288=pairTotal6384289_524288 := pair_interval_join sel valAt 6384289 262144 262144 pairTotal6646433_262144 pairTotal6384289_262144 okpairTotal6646433_262144 okpairTotal6384289_262144
end FiroozCount.WordCert14
