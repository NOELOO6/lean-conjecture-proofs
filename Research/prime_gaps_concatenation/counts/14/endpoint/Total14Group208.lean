import PairGroups
import Word14Q208
import Word14Q209
import Word14Q210
import Word14Q211
import Word14Q212
import Word14Q213
import Word14Q214
import Word14Q215
import Word14Q216
import Word14Q217
import Word14Q218
import Word14Q219
import Word14Q220
import Word14Q221
import Word14Q222
import Word14Q223
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal6908577_8192 := qv1665+qv1664
theorem okpairTotal6908577_8192 : querySum sel valAt 6908577 8192=pairTotal6908577_8192 := pair_interval_join sel valAt 6908577 4096 4096 qv1665 qv1664 qc1665 qc1664
def pairTotal6916769_8192 := qv1667+qv1666
theorem okpairTotal6916769_8192 : querySum sel valAt 6916769 8192=pairTotal6916769_8192 := pair_interval_join sel valAt 6916769 4096 4096 qv1667 qv1666 qc1667 qc1666
def pairTotal6908577_16384 := pairTotal6916769_8192+pairTotal6908577_8192
theorem okpairTotal6908577_16384 : querySum sel valAt 6908577 16384=pairTotal6908577_16384 := pair_interval_join sel valAt 6908577 8192 8192 pairTotal6916769_8192 pairTotal6908577_8192 okpairTotal6916769_8192 okpairTotal6908577_8192
def pairTotal6924961_8192 := qv1669+qv1668
theorem okpairTotal6924961_8192 : querySum sel valAt 6924961 8192=pairTotal6924961_8192 := pair_interval_join sel valAt 6924961 4096 4096 qv1669 qv1668 qc1669 qc1668
def pairTotal6933153_8192 := qv1671+qv1670
theorem okpairTotal6933153_8192 : querySum sel valAt 6933153 8192=pairTotal6933153_8192 := pair_interval_join sel valAt 6933153 4096 4096 qv1671 qv1670 qc1671 qc1670
def pairTotal6924961_16384 := pairTotal6933153_8192+pairTotal6924961_8192
theorem okpairTotal6924961_16384 : querySum sel valAt 6924961 16384=pairTotal6924961_16384 := pair_interval_join sel valAt 6924961 8192 8192 pairTotal6933153_8192 pairTotal6924961_8192 okpairTotal6933153_8192 okpairTotal6924961_8192
def pairTotal6908577_32768 := pairTotal6924961_16384+pairTotal6908577_16384
theorem okpairTotal6908577_32768 : querySum sel valAt 6908577 32768=pairTotal6908577_32768 := pair_interval_join sel valAt 6908577 16384 16384 pairTotal6924961_16384 pairTotal6908577_16384 okpairTotal6924961_16384 okpairTotal6908577_16384
def pairTotal6941345_8192 := qv1673+qv1672
theorem okpairTotal6941345_8192 : querySum sel valAt 6941345 8192=pairTotal6941345_8192 := pair_interval_join sel valAt 6941345 4096 4096 qv1673 qv1672 qc1673 qc1672
def pairTotal6949537_8192 := qv1675+qv1674
theorem okpairTotal6949537_8192 : querySum sel valAt 6949537 8192=pairTotal6949537_8192 := pair_interval_join sel valAt 6949537 4096 4096 qv1675 qv1674 qc1675 qc1674
def pairTotal6941345_16384 := pairTotal6949537_8192+pairTotal6941345_8192
theorem okpairTotal6941345_16384 : querySum sel valAt 6941345 16384=pairTotal6941345_16384 := pair_interval_join sel valAt 6941345 8192 8192 pairTotal6949537_8192 pairTotal6941345_8192 okpairTotal6949537_8192 okpairTotal6941345_8192
def pairTotal6957729_8192 := qv1677+qv1676
theorem okpairTotal6957729_8192 : querySum sel valAt 6957729 8192=pairTotal6957729_8192 := pair_interval_join sel valAt 6957729 4096 4096 qv1677 qv1676 qc1677 qc1676
def pairTotal6965921_8192 := qv1679+qv1678
theorem okpairTotal6965921_8192 : querySum sel valAt 6965921 8192=pairTotal6965921_8192 := pair_interval_join sel valAt 6965921 4096 4096 qv1679 qv1678 qc1679 qc1678
def pairTotal6957729_16384 := pairTotal6965921_8192+pairTotal6957729_8192
theorem okpairTotal6957729_16384 : querySum sel valAt 6957729 16384=pairTotal6957729_16384 := pair_interval_join sel valAt 6957729 8192 8192 pairTotal6965921_8192 pairTotal6957729_8192 okpairTotal6965921_8192 okpairTotal6957729_8192
def pairTotal6941345_32768 := pairTotal6957729_16384+pairTotal6941345_16384
theorem okpairTotal6941345_32768 : querySum sel valAt 6941345 32768=pairTotal6941345_32768 := pair_interval_join sel valAt 6941345 16384 16384 pairTotal6957729_16384 pairTotal6941345_16384 okpairTotal6957729_16384 okpairTotal6941345_16384
def pairTotal6908577_65536 := pairTotal6941345_32768+pairTotal6908577_32768
theorem okpairTotal6908577_65536 : querySum sel valAt 6908577 65536=pairTotal6908577_65536 := pair_interval_join sel valAt 6908577 32768 32768 pairTotal6941345_32768 pairTotal6908577_32768 okpairTotal6941345_32768 okpairTotal6908577_32768
def pairTotal6974113_8192 := qv1681+qv1680
theorem okpairTotal6974113_8192 : querySum sel valAt 6974113 8192=pairTotal6974113_8192 := pair_interval_join sel valAt 6974113 4096 4096 qv1681 qv1680 qc1681 qc1680
def pairTotal6982305_8192 := qv1683+qv1682
theorem okpairTotal6982305_8192 : querySum sel valAt 6982305 8192=pairTotal6982305_8192 := pair_interval_join sel valAt 6982305 4096 4096 qv1683 qv1682 qc1683 qc1682
def pairTotal6974113_16384 := pairTotal6982305_8192+pairTotal6974113_8192
theorem okpairTotal6974113_16384 : querySum sel valAt 6974113 16384=pairTotal6974113_16384 := pair_interval_join sel valAt 6974113 8192 8192 pairTotal6982305_8192 pairTotal6974113_8192 okpairTotal6982305_8192 okpairTotal6974113_8192
def pairTotal6990497_8192 := qv1685+qv1684
theorem okpairTotal6990497_8192 : querySum sel valAt 6990497 8192=pairTotal6990497_8192 := pair_interval_join sel valAt 6990497 4096 4096 qv1685 qv1684 qc1685 qc1684
def pairTotal6998689_8192 := qv1687+qv1686
theorem okpairTotal6998689_8192 : querySum sel valAt 6998689 8192=pairTotal6998689_8192 := pair_interval_join sel valAt 6998689 4096 4096 qv1687 qv1686 qc1687 qc1686
def pairTotal6990497_16384 := pairTotal6998689_8192+pairTotal6990497_8192
theorem okpairTotal6990497_16384 : querySum sel valAt 6990497 16384=pairTotal6990497_16384 := pair_interval_join sel valAt 6990497 8192 8192 pairTotal6998689_8192 pairTotal6990497_8192 okpairTotal6998689_8192 okpairTotal6990497_8192
def pairTotal6974113_32768 := pairTotal6990497_16384+pairTotal6974113_16384
theorem okpairTotal6974113_32768 : querySum sel valAt 6974113 32768=pairTotal6974113_32768 := pair_interval_join sel valAt 6974113 16384 16384 pairTotal6990497_16384 pairTotal6974113_16384 okpairTotal6990497_16384 okpairTotal6974113_16384
def pairTotal7006881_8192 := qv1689+qv1688
theorem okpairTotal7006881_8192 : querySum sel valAt 7006881 8192=pairTotal7006881_8192 := pair_interval_join sel valAt 7006881 4096 4096 qv1689 qv1688 qc1689 qc1688
def pairTotal7015073_8192 := qv1691+qv1690
theorem okpairTotal7015073_8192 : querySum sel valAt 7015073 8192=pairTotal7015073_8192 := pair_interval_join sel valAt 7015073 4096 4096 qv1691 qv1690 qc1691 qc1690
def pairTotal7006881_16384 := pairTotal7015073_8192+pairTotal7006881_8192
theorem okpairTotal7006881_16384 : querySum sel valAt 7006881 16384=pairTotal7006881_16384 := pair_interval_join sel valAt 7006881 8192 8192 pairTotal7015073_8192 pairTotal7006881_8192 okpairTotal7015073_8192 okpairTotal7006881_8192
def pairTotal7023265_8192 := qv1693+qv1692
theorem okpairTotal7023265_8192 : querySum sel valAt 7023265 8192=pairTotal7023265_8192 := pair_interval_join sel valAt 7023265 4096 4096 qv1693 qv1692 qc1693 qc1692
def pairTotal7031457_8192 := qv1695+qv1694
theorem okpairTotal7031457_8192 : querySum sel valAt 7031457 8192=pairTotal7031457_8192 := pair_interval_join sel valAt 7031457 4096 4096 qv1695 qv1694 qc1695 qc1694
def pairTotal7023265_16384 := pairTotal7031457_8192+pairTotal7023265_8192
theorem okpairTotal7023265_16384 : querySum sel valAt 7023265 16384=pairTotal7023265_16384 := pair_interval_join sel valAt 7023265 8192 8192 pairTotal7031457_8192 pairTotal7023265_8192 okpairTotal7031457_8192 okpairTotal7023265_8192
def pairTotal7006881_32768 := pairTotal7023265_16384+pairTotal7006881_16384
theorem okpairTotal7006881_32768 : querySum sel valAt 7006881 32768=pairTotal7006881_32768 := pair_interval_join sel valAt 7006881 16384 16384 pairTotal7023265_16384 pairTotal7006881_16384 okpairTotal7023265_16384 okpairTotal7006881_16384
def pairTotal6974113_65536 := pairTotal7006881_32768+pairTotal6974113_32768
theorem okpairTotal6974113_65536 : querySum sel valAt 6974113 65536=pairTotal6974113_65536 := pair_interval_join sel valAt 6974113 32768 32768 pairTotal7006881_32768 pairTotal6974113_32768 okpairTotal7006881_32768 okpairTotal6974113_32768
def pairTotal6908577_131072 := pairTotal6974113_65536+pairTotal6908577_65536
theorem okpairTotal6908577_131072 : querySum sel valAt 6908577 131072=pairTotal6908577_131072 := pair_interval_join sel valAt 6908577 65536 65536 pairTotal6974113_65536 pairTotal6908577_65536 okpairTotal6974113_65536 okpairTotal6908577_65536
def pairTotal7039649_8192 := qv1697+qv1696
theorem okpairTotal7039649_8192 : querySum sel valAt 7039649 8192=pairTotal7039649_8192 := pair_interval_join sel valAt 7039649 4096 4096 qv1697 qv1696 qc1697 qc1696
def pairTotal7047841_8192 := qv1699+qv1698
theorem okpairTotal7047841_8192 : querySum sel valAt 7047841 8192=pairTotal7047841_8192 := pair_interval_join sel valAt 7047841 4096 4096 qv1699 qv1698 qc1699 qc1698
def pairTotal7039649_16384 := pairTotal7047841_8192+pairTotal7039649_8192
theorem okpairTotal7039649_16384 : querySum sel valAt 7039649 16384=pairTotal7039649_16384 := pair_interval_join sel valAt 7039649 8192 8192 pairTotal7047841_8192 pairTotal7039649_8192 okpairTotal7047841_8192 okpairTotal7039649_8192
def pairTotal7056033_8192 := qv1701+qv1700
theorem okpairTotal7056033_8192 : querySum sel valAt 7056033 8192=pairTotal7056033_8192 := pair_interval_join sel valAt 7056033 4096 4096 qv1701 qv1700 qc1701 qc1700
def pairTotal7064225_8192 := qv1703+qv1702
theorem okpairTotal7064225_8192 : querySum sel valAt 7064225 8192=pairTotal7064225_8192 := pair_interval_join sel valAt 7064225 4096 4096 qv1703 qv1702 qc1703 qc1702
def pairTotal7056033_16384 := pairTotal7064225_8192+pairTotal7056033_8192
theorem okpairTotal7056033_16384 : querySum sel valAt 7056033 16384=pairTotal7056033_16384 := pair_interval_join sel valAt 7056033 8192 8192 pairTotal7064225_8192 pairTotal7056033_8192 okpairTotal7064225_8192 okpairTotal7056033_8192
def pairTotal7039649_32768 := pairTotal7056033_16384+pairTotal7039649_16384
theorem okpairTotal7039649_32768 : querySum sel valAt 7039649 32768=pairTotal7039649_32768 := pair_interval_join sel valAt 7039649 16384 16384 pairTotal7056033_16384 pairTotal7039649_16384 okpairTotal7056033_16384 okpairTotal7039649_16384
def pairTotal7072417_8192 := qv1705+qv1704
theorem okpairTotal7072417_8192 : querySum sel valAt 7072417 8192=pairTotal7072417_8192 := pair_interval_join sel valAt 7072417 4096 4096 qv1705 qv1704 qc1705 qc1704
def pairTotal7080609_8192 := qv1707+qv1706
theorem okpairTotal7080609_8192 : querySum sel valAt 7080609 8192=pairTotal7080609_8192 := pair_interval_join sel valAt 7080609 4096 4096 qv1707 qv1706 qc1707 qc1706
def pairTotal7072417_16384 := pairTotal7080609_8192+pairTotal7072417_8192
theorem okpairTotal7072417_16384 : querySum sel valAt 7072417 16384=pairTotal7072417_16384 := pair_interval_join sel valAt 7072417 8192 8192 pairTotal7080609_8192 pairTotal7072417_8192 okpairTotal7080609_8192 okpairTotal7072417_8192
def pairTotal7088801_8192 := qv1709+qv1708
theorem okpairTotal7088801_8192 : querySum sel valAt 7088801 8192=pairTotal7088801_8192 := pair_interval_join sel valAt 7088801 4096 4096 qv1709 qv1708 qc1709 qc1708
def pairTotal7096993_8192 := qv1711+qv1710
theorem okpairTotal7096993_8192 : querySum sel valAt 7096993 8192=pairTotal7096993_8192 := pair_interval_join sel valAt 7096993 4096 4096 qv1711 qv1710 qc1711 qc1710
def pairTotal7088801_16384 := pairTotal7096993_8192+pairTotal7088801_8192
theorem okpairTotal7088801_16384 : querySum sel valAt 7088801 16384=pairTotal7088801_16384 := pair_interval_join sel valAt 7088801 8192 8192 pairTotal7096993_8192 pairTotal7088801_8192 okpairTotal7096993_8192 okpairTotal7088801_8192
def pairTotal7072417_32768 := pairTotal7088801_16384+pairTotal7072417_16384
theorem okpairTotal7072417_32768 : querySum sel valAt 7072417 32768=pairTotal7072417_32768 := pair_interval_join sel valAt 7072417 16384 16384 pairTotal7088801_16384 pairTotal7072417_16384 okpairTotal7088801_16384 okpairTotal7072417_16384
def pairTotal7039649_65536 := pairTotal7072417_32768+pairTotal7039649_32768
theorem okpairTotal7039649_65536 : querySum sel valAt 7039649 65536=pairTotal7039649_65536 := pair_interval_join sel valAt 7039649 32768 32768 pairTotal7072417_32768 pairTotal7039649_32768 okpairTotal7072417_32768 okpairTotal7039649_32768
def pairTotal7105185_8192 := qv1713+qv1712
theorem okpairTotal7105185_8192 : querySum sel valAt 7105185 8192=pairTotal7105185_8192 := pair_interval_join sel valAt 7105185 4096 4096 qv1713 qv1712 qc1713 qc1712
def pairTotal7113377_8192 := qv1715+qv1714
theorem okpairTotal7113377_8192 : querySum sel valAt 7113377 8192=pairTotal7113377_8192 := pair_interval_join sel valAt 7113377 4096 4096 qv1715 qv1714 qc1715 qc1714
def pairTotal7105185_16384 := pairTotal7113377_8192+pairTotal7105185_8192
theorem okpairTotal7105185_16384 : querySum sel valAt 7105185 16384=pairTotal7105185_16384 := pair_interval_join sel valAt 7105185 8192 8192 pairTotal7113377_8192 pairTotal7105185_8192 okpairTotal7113377_8192 okpairTotal7105185_8192
def pairTotal7121569_8192 := qv1717+qv1716
theorem okpairTotal7121569_8192 : querySum sel valAt 7121569 8192=pairTotal7121569_8192 := pair_interval_join sel valAt 7121569 4096 4096 qv1717 qv1716 qc1717 qc1716
def pairTotal7129761_8192 := qv1719+qv1718
theorem okpairTotal7129761_8192 : querySum sel valAt 7129761 8192=pairTotal7129761_8192 := pair_interval_join sel valAt 7129761 4096 4096 qv1719 qv1718 qc1719 qc1718
def pairTotal7121569_16384 := pairTotal7129761_8192+pairTotal7121569_8192
theorem okpairTotal7121569_16384 : querySum sel valAt 7121569 16384=pairTotal7121569_16384 := pair_interval_join sel valAt 7121569 8192 8192 pairTotal7129761_8192 pairTotal7121569_8192 okpairTotal7129761_8192 okpairTotal7121569_8192
def pairTotal7105185_32768 := pairTotal7121569_16384+pairTotal7105185_16384
theorem okpairTotal7105185_32768 : querySum sel valAt 7105185 32768=pairTotal7105185_32768 := pair_interval_join sel valAt 7105185 16384 16384 pairTotal7121569_16384 pairTotal7105185_16384 okpairTotal7121569_16384 okpairTotal7105185_16384
def pairTotal7137953_8192 := qv1721+qv1720
theorem okpairTotal7137953_8192 : querySum sel valAt 7137953 8192=pairTotal7137953_8192 := pair_interval_join sel valAt 7137953 4096 4096 qv1721 qv1720 qc1721 qc1720
def pairTotal7146145_8192 := qv1723+qv1722
theorem okpairTotal7146145_8192 : querySum sel valAt 7146145 8192=pairTotal7146145_8192 := pair_interval_join sel valAt 7146145 4096 4096 qv1723 qv1722 qc1723 qc1722
def pairTotal7137953_16384 := pairTotal7146145_8192+pairTotal7137953_8192
theorem okpairTotal7137953_16384 : querySum sel valAt 7137953 16384=pairTotal7137953_16384 := pair_interval_join sel valAt 7137953 8192 8192 pairTotal7146145_8192 pairTotal7137953_8192 okpairTotal7146145_8192 okpairTotal7137953_8192
def pairTotal7154337_8192 := qv1725+qv1724
theorem okpairTotal7154337_8192 : querySum sel valAt 7154337 8192=pairTotal7154337_8192 := pair_interval_join sel valAt 7154337 4096 4096 qv1725 qv1724 qc1725 qc1724
def pairTotal7162529_8192 := qv1727+qv1726
theorem okpairTotal7162529_8192 : querySum sel valAt 7162529 8192=pairTotal7162529_8192 := pair_interval_join sel valAt 7162529 4096 4096 qv1727 qv1726 qc1727 qc1726
def pairTotal7154337_16384 := pairTotal7162529_8192+pairTotal7154337_8192
theorem okpairTotal7154337_16384 : querySum sel valAt 7154337 16384=pairTotal7154337_16384 := pair_interval_join sel valAt 7154337 8192 8192 pairTotal7162529_8192 pairTotal7154337_8192 okpairTotal7162529_8192 okpairTotal7154337_8192
def pairTotal7137953_32768 := pairTotal7154337_16384+pairTotal7137953_16384
theorem okpairTotal7137953_32768 : querySum sel valAt 7137953 32768=pairTotal7137953_32768 := pair_interval_join sel valAt 7137953 16384 16384 pairTotal7154337_16384 pairTotal7137953_16384 okpairTotal7154337_16384 okpairTotal7137953_16384
def pairTotal7105185_65536 := pairTotal7137953_32768+pairTotal7105185_32768
theorem okpairTotal7105185_65536 : querySum sel valAt 7105185 65536=pairTotal7105185_65536 := pair_interval_join sel valAt 7105185 32768 32768 pairTotal7137953_32768 pairTotal7105185_32768 okpairTotal7137953_32768 okpairTotal7105185_32768
def pairTotal7039649_131072 := pairTotal7105185_65536+pairTotal7039649_65536
theorem okpairTotal7039649_131072 : querySum sel valAt 7039649 131072=pairTotal7039649_131072 := pair_interval_join sel valAt 7039649 65536 65536 pairTotal7105185_65536 pairTotal7039649_65536 okpairTotal7105185_65536 okpairTotal7039649_65536
def pairTotal6908577_262144 := pairTotal7039649_131072+pairTotal6908577_131072
theorem okpairTotal6908577_262144 : querySum sel valAt 6908577 262144=pairTotal6908577_262144 := pair_interval_join sel valAt 6908577 131072 131072 pairTotal7039649_131072 pairTotal6908577_131072 okpairTotal7039649_131072 okpairTotal6908577_131072
def pairTotal7170721_8192 := qv1729+qv1728
theorem okpairTotal7170721_8192 : querySum sel valAt 7170721 8192=pairTotal7170721_8192 := pair_interval_join sel valAt 7170721 4096 4096 qv1729 qv1728 qc1729 qc1728
def pairTotal7178913_8192 := qv1731+qv1730
theorem okpairTotal7178913_8192 : querySum sel valAt 7178913 8192=pairTotal7178913_8192 := pair_interval_join sel valAt 7178913 4096 4096 qv1731 qv1730 qc1731 qc1730
def pairTotal7170721_16384 := pairTotal7178913_8192+pairTotal7170721_8192
theorem okpairTotal7170721_16384 : querySum sel valAt 7170721 16384=pairTotal7170721_16384 := pair_interval_join sel valAt 7170721 8192 8192 pairTotal7178913_8192 pairTotal7170721_8192 okpairTotal7178913_8192 okpairTotal7170721_8192
def pairTotal7187105_8192 := qv1733+qv1732
theorem okpairTotal7187105_8192 : querySum sel valAt 7187105 8192=pairTotal7187105_8192 := pair_interval_join sel valAt 7187105 4096 4096 qv1733 qv1732 qc1733 qc1732
def pairTotal7195297_8192 := qv1735+qv1734
theorem okpairTotal7195297_8192 : querySum sel valAt 7195297 8192=pairTotal7195297_8192 := pair_interval_join sel valAt 7195297 4096 4096 qv1735 qv1734 qc1735 qc1734
def pairTotal7187105_16384 := pairTotal7195297_8192+pairTotal7187105_8192
theorem okpairTotal7187105_16384 : querySum sel valAt 7187105 16384=pairTotal7187105_16384 := pair_interval_join sel valAt 7187105 8192 8192 pairTotal7195297_8192 pairTotal7187105_8192 okpairTotal7195297_8192 okpairTotal7187105_8192
def pairTotal7170721_32768 := pairTotal7187105_16384+pairTotal7170721_16384
theorem okpairTotal7170721_32768 : querySum sel valAt 7170721 32768=pairTotal7170721_32768 := pair_interval_join sel valAt 7170721 16384 16384 pairTotal7187105_16384 pairTotal7170721_16384 okpairTotal7187105_16384 okpairTotal7170721_16384
def pairTotal7203489_8192 := qv1737+qv1736
theorem okpairTotal7203489_8192 : querySum sel valAt 7203489 8192=pairTotal7203489_8192 := pair_interval_join sel valAt 7203489 4096 4096 qv1737 qv1736 qc1737 qc1736
def pairTotal7211681_8192 := qv1739+qv1738
theorem okpairTotal7211681_8192 : querySum sel valAt 7211681 8192=pairTotal7211681_8192 := pair_interval_join sel valAt 7211681 4096 4096 qv1739 qv1738 qc1739 qc1738
def pairTotal7203489_16384 := pairTotal7211681_8192+pairTotal7203489_8192
theorem okpairTotal7203489_16384 : querySum sel valAt 7203489 16384=pairTotal7203489_16384 := pair_interval_join sel valAt 7203489 8192 8192 pairTotal7211681_8192 pairTotal7203489_8192 okpairTotal7211681_8192 okpairTotal7203489_8192
def pairTotal7219873_8192 := qv1741+qv1740
theorem okpairTotal7219873_8192 : querySum sel valAt 7219873 8192=pairTotal7219873_8192 := pair_interval_join sel valAt 7219873 4096 4096 qv1741 qv1740 qc1741 qc1740
def pairTotal7228065_8192 := qv1743+qv1742
theorem okpairTotal7228065_8192 : querySum sel valAt 7228065 8192=pairTotal7228065_8192 := pair_interval_join sel valAt 7228065 4096 4096 qv1743 qv1742 qc1743 qc1742
def pairTotal7219873_16384 := pairTotal7228065_8192+pairTotal7219873_8192
theorem okpairTotal7219873_16384 : querySum sel valAt 7219873 16384=pairTotal7219873_16384 := pair_interval_join sel valAt 7219873 8192 8192 pairTotal7228065_8192 pairTotal7219873_8192 okpairTotal7228065_8192 okpairTotal7219873_8192
def pairTotal7203489_32768 := pairTotal7219873_16384+pairTotal7203489_16384
theorem okpairTotal7203489_32768 : querySum sel valAt 7203489 32768=pairTotal7203489_32768 := pair_interval_join sel valAt 7203489 16384 16384 pairTotal7219873_16384 pairTotal7203489_16384 okpairTotal7219873_16384 okpairTotal7203489_16384
def pairTotal7170721_65536 := pairTotal7203489_32768+pairTotal7170721_32768
theorem okpairTotal7170721_65536 : querySum sel valAt 7170721 65536=pairTotal7170721_65536 := pair_interval_join sel valAt 7170721 32768 32768 pairTotal7203489_32768 pairTotal7170721_32768 okpairTotal7203489_32768 okpairTotal7170721_32768
def pairTotal7236257_8192 := qv1745+qv1744
theorem okpairTotal7236257_8192 : querySum sel valAt 7236257 8192=pairTotal7236257_8192 := pair_interval_join sel valAt 7236257 4096 4096 qv1745 qv1744 qc1745 qc1744
def pairTotal7244449_8192 := qv1747+qv1746
theorem okpairTotal7244449_8192 : querySum sel valAt 7244449 8192=pairTotal7244449_8192 := pair_interval_join sel valAt 7244449 4096 4096 qv1747 qv1746 qc1747 qc1746
def pairTotal7236257_16384 := pairTotal7244449_8192+pairTotal7236257_8192
theorem okpairTotal7236257_16384 : querySum sel valAt 7236257 16384=pairTotal7236257_16384 := pair_interval_join sel valAt 7236257 8192 8192 pairTotal7244449_8192 pairTotal7236257_8192 okpairTotal7244449_8192 okpairTotal7236257_8192
def pairTotal7252641_8192 := qv1749+qv1748
theorem okpairTotal7252641_8192 : querySum sel valAt 7252641 8192=pairTotal7252641_8192 := pair_interval_join sel valAt 7252641 4096 4096 qv1749 qv1748 qc1749 qc1748
def pairTotal7260833_8192 := qv1751+qv1750
theorem okpairTotal7260833_8192 : querySum sel valAt 7260833 8192=pairTotal7260833_8192 := pair_interval_join sel valAt 7260833 4096 4096 qv1751 qv1750 qc1751 qc1750
def pairTotal7252641_16384 := pairTotal7260833_8192+pairTotal7252641_8192
theorem okpairTotal7252641_16384 : querySum sel valAt 7252641 16384=pairTotal7252641_16384 := pair_interval_join sel valAt 7252641 8192 8192 pairTotal7260833_8192 pairTotal7252641_8192 okpairTotal7260833_8192 okpairTotal7252641_8192
def pairTotal7236257_32768 := pairTotal7252641_16384+pairTotal7236257_16384
theorem okpairTotal7236257_32768 : querySum sel valAt 7236257 32768=pairTotal7236257_32768 := pair_interval_join sel valAt 7236257 16384 16384 pairTotal7252641_16384 pairTotal7236257_16384 okpairTotal7252641_16384 okpairTotal7236257_16384
def pairTotal7269025_8192 := qv1753+qv1752
theorem okpairTotal7269025_8192 : querySum sel valAt 7269025 8192=pairTotal7269025_8192 := pair_interval_join sel valAt 7269025 4096 4096 qv1753 qv1752 qc1753 qc1752
def pairTotal7277217_8192 := qv1755+qv1754
theorem okpairTotal7277217_8192 : querySum sel valAt 7277217 8192=pairTotal7277217_8192 := pair_interval_join sel valAt 7277217 4096 4096 qv1755 qv1754 qc1755 qc1754
def pairTotal7269025_16384 := pairTotal7277217_8192+pairTotal7269025_8192
theorem okpairTotal7269025_16384 : querySum sel valAt 7269025 16384=pairTotal7269025_16384 := pair_interval_join sel valAt 7269025 8192 8192 pairTotal7277217_8192 pairTotal7269025_8192 okpairTotal7277217_8192 okpairTotal7269025_8192
def pairTotal7285409_8192 := qv1757+qv1756
theorem okpairTotal7285409_8192 : querySum sel valAt 7285409 8192=pairTotal7285409_8192 := pair_interval_join sel valAt 7285409 4096 4096 qv1757 qv1756 qc1757 qc1756
def pairTotal7293601_8192 := qv1759+qv1758
theorem okpairTotal7293601_8192 : querySum sel valAt 7293601 8192=pairTotal7293601_8192 := pair_interval_join sel valAt 7293601 4096 4096 qv1759 qv1758 qc1759 qc1758
def pairTotal7285409_16384 := pairTotal7293601_8192+pairTotal7285409_8192
theorem okpairTotal7285409_16384 : querySum sel valAt 7285409 16384=pairTotal7285409_16384 := pair_interval_join sel valAt 7285409 8192 8192 pairTotal7293601_8192 pairTotal7285409_8192 okpairTotal7293601_8192 okpairTotal7285409_8192
def pairTotal7269025_32768 := pairTotal7285409_16384+pairTotal7269025_16384
theorem okpairTotal7269025_32768 : querySum sel valAt 7269025 32768=pairTotal7269025_32768 := pair_interval_join sel valAt 7269025 16384 16384 pairTotal7285409_16384 pairTotal7269025_16384 okpairTotal7285409_16384 okpairTotal7269025_16384
def pairTotal7236257_65536 := pairTotal7269025_32768+pairTotal7236257_32768
theorem okpairTotal7236257_65536 : querySum sel valAt 7236257 65536=pairTotal7236257_65536 := pair_interval_join sel valAt 7236257 32768 32768 pairTotal7269025_32768 pairTotal7236257_32768 okpairTotal7269025_32768 okpairTotal7236257_32768
def pairTotal7170721_131072 := pairTotal7236257_65536+pairTotal7170721_65536
theorem okpairTotal7170721_131072 : querySum sel valAt 7170721 131072=pairTotal7170721_131072 := pair_interval_join sel valAt 7170721 65536 65536 pairTotal7236257_65536 pairTotal7170721_65536 okpairTotal7236257_65536 okpairTotal7170721_65536
def pairTotal7301793_8192 := qv1761+qv1760
theorem okpairTotal7301793_8192 : querySum sel valAt 7301793 8192=pairTotal7301793_8192 := pair_interval_join sel valAt 7301793 4096 4096 qv1761 qv1760 qc1761 qc1760
def pairTotal7309985_8192 := qv1763+qv1762
theorem okpairTotal7309985_8192 : querySum sel valAt 7309985 8192=pairTotal7309985_8192 := pair_interval_join sel valAt 7309985 4096 4096 qv1763 qv1762 qc1763 qc1762
def pairTotal7301793_16384 := pairTotal7309985_8192+pairTotal7301793_8192
theorem okpairTotal7301793_16384 : querySum sel valAt 7301793 16384=pairTotal7301793_16384 := pair_interval_join sel valAt 7301793 8192 8192 pairTotal7309985_8192 pairTotal7301793_8192 okpairTotal7309985_8192 okpairTotal7301793_8192
def pairTotal7318177_8192 := qv1765+qv1764
theorem okpairTotal7318177_8192 : querySum sel valAt 7318177 8192=pairTotal7318177_8192 := pair_interval_join sel valAt 7318177 4096 4096 qv1765 qv1764 qc1765 qc1764
def pairTotal7326369_8192 := qv1767+qv1766
theorem okpairTotal7326369_8192 : querySum sel valAt 7326369 8192=pairTotal7326369_8192 := pair_interval_join sel valAt 7326369 4096 4096 qv1767 qv1766 qc1767 qc1766
def pairTotal7318177_16384 := pairTotal7326369_8192+pairTotal7318177_8192
theorem okpairTotal7318177_16384 : querySum sel valAt 7318177 16384=pairTotal7318177_16384 := pair_interval_join sel valAt 7318177 8192 8192 pairTotal7326369_8192 pairTotal7318177_8192 okpairTotal7326369_8192 okpairTotal7318177_8192
def pairTotal7301793_32768 := pairTotal7318177_16384+pairTotal7301793_16384
theorem okpairTotal7301793_32768 : querySum sel valAt 7301793 32768=pairTotal7301793_32768 := pair_interval_join sel valAt 7301793 16384 16384 pairTotal7318177_16384 pairTotal7301793_16384 okpairTotal7318177_16384 okpairTotal7301793_16384
def pairTotal7334561_8192 := qv1769+qv1768
theorem okpairTotal7334561_8192 : querySum sel valAt 7334561 8192=pairTotal7334561_8192 := pair_interval_join sel valAt 7334561 4096 4096 qv1769 qv1768 qc1769 qc1768
def pairTotal7342753_8192 := qv1771+qv1770
theorem okpairTotal7342753_8192 : querySum sel valAt 7342753 8192=pairTotal7342753_8192 := pair_interval_join sel valAt 7342753 4096 4096 qv1771 qv1770 qc1771 qc1770
def pairTotal7334561_16384 := pairTotal7342753_8192+pairTotal7334561_8192
theorem okpairTotal7334561_16384 : querySum sel valAt 7334561 16384=pairTotal7334561_16384 := pair_interval_join sel valAt 7334561 8192 8192 pairTotal7342753_8192 pairTotal7334561_8192 okpairTotal7342753_8192 okpairTotal7334561_8192
def pairTotal7350945_8192 := qv1773+qv1772
theorem okpairTotal7350945_8192 : querySum sel valAt 7350945 8192=pairTotal7350945_8192 := pair_interval_join sel valAt 7350945 4096 4096 qv1773 qv1772 qc1773 qc1772
def pairTotal7359137_8192 := qv1775+qv1774
theorem okpairTotal7359137_8192 : querySum sel valAt 7359137 8192=pairTotal7359137_8192 := pair_interval_join sel valAt 7359137 4096 4096 qv1775 qv1774 qc1775 qc1774
def pairTotal7350945_16384 := pairTotal7359137_8192+pairTotal7350945_8192
theorem okpairTotal7350945_16384 : querySum sel valAt 7350945 16384=pairTotal7350945_16384 := pair_interval_join sel valAt 7350945 8192 8192 pairTotal7359137_8192 pairTotal7350945_8192 okpairTotal7359137_8192 okpairTotal7350945_8192
def pairTotal7334561_32768 := pairTotal7350945_16384+pairTotal7334561_16384
theorem okpairTotal7334561_32768 : querySum sel valAt 7334561 32768=pairTotal7334561_32768 := pair_interval_join sel valAt 7334561 16384 16384 pairTotal7350945_16384 pairTotal7334561_16384 okpairTotal7350945_16384 okpairTotal7334561_16384
def pairTotal7301793_65536 := pairTotal7334561_32768+pairTotal7301793_32768
theorem okpairTotal7301793_65536 : querySum sel valAt 7301793 65536=pairTotal7301793_65536 := pair_interval_join sel valAt 7301793 32768 32768 pairTotal7334561_32768 pairTotal7301793_32768 okpairTotal7334561_32768 okpairTotal7301793_32768
def pairTotal7367329_8192 := qv1777+qv1776
theorem okpairTotal7367329_8192 : querySum sel valAt 7367329 8192=pairTotal7367329_8192 := pair_interval_join sel valAt 7367329 4096 4096 qv1777 qv1776 qc1777 qc1776
def pairTotal7375521_8192 := qv1779+qv1778
theorem okpairTotal7375521_8192 : querySum sel valAt 7375521 8192=pairTotal7375521_8192 := pair_interval_join sel valAt 7375521 4096 4096 qv1779 qv1778 qc1779 qc1778
def pairTotal7367329_16384 := pairTotal7375521_8192+pairTotal7367329_8192
theorem okpairTotal7367329_16384 : querySum sel valAt 7367329 16384=pairTotal7367329_16384 := pair_interval_join sel valAt 7367329 8192 8192 pairTotal7375521_8192 pairTotal7367329_8192 okpairTotal7375521_8192 okpairTotal7367329_8192
def pairTotal7383713_8192 := qv1781+qv1780
theorem okpairTotal7383713_8192 : querySum sel valAt 7383713 8192=pairTotal7383713_8192 := pair_interval_join sel valAt 7383713 4096 4096 qv1781 qv1780 qc1781 qc1780
def pairTotal7391905_8192 := qv1783+qv1782
theorem okpairTotal7391905_8192 : querySum sel valAt 7391905 8192=pairTotal7391905_8192 := pair_interval_join sel valAt 7391905 4096 4096 qv1783 qv1782 qc1783 qc1782
def pairTotal7383713_16384 := pairTotal7391905_8192+pairTotal7383713_8192
theorem okpairTotal7383713_16384 : querySum sel valAt 7383713 16384=pairTotal7383713_16384 := pair_interval_join sel valAt 7383713 8192 8192 pairTotal7391905_8192 pairTotal7383713_8192 okpairTotal7391905_8192 okpairTotal7383713_8192
def pairTotal7367329_32768 := pairTotal7383713_16384+pairTotal7367329_16384
theorem okpairTotal7367329_32768 : querySum sel valAt 7367329 32768=pairTotal7367329_32768 := pair_interval_join sel valAt 7367329 16384 16384 pairTotal7383713_16384 pairTotal7367329_16384 okpairTotal7383713_16384 okpairTotal7367329_16384
def pairTotal7400097_8192 := qv1785+qv1784
theorem okpairTotal7400097_8192 : querySum sel valAt 7400097 8192=pairTotal7400097_8192 := pair_interval_join sel valAt 7400097 4096 4096 qv1785 qv1784 qc1785 qc1784
def pairTotal7408289_8192 := qv1787+qv1786
theorem okpairTotal7408289_8192 : querySum sel valAt 7408289 8192=pairTotal7408289_8192 := pair_interval_join sel valAt 7408289 4096 4096 qv1787 qv1786 qc1787 qc1786
def pairTotal7400097_16384 := pairTotal7408289_8192+pairTotal7400097_8192
theorem okpairTotal7400097_16384 : querySum sel valAt 7400097 16384=pairTotal7400097_16384 := pair_interval_join sel valAt 7400097 8192 8192 pairTotal7408289_8192 pairTotal7400097_8192 okpairTotal7408289_8192 okpairTotal7400097_8192
def pairTotal7416481_8192 := qv1789+qv1788
theorem okpairTotal7416481_8192 : querySum sel valAt 7416481 8192=pairTotal7416481_8192 := pair_interval_join sel valAt 7416481 4096 4096 qv1789 qv1788 qc1789 qc1788
def pairTotal7424673_8192 := qv1791+qv1790
theorem okpairTotal7424673_8192 : querySum sel valAt 7424673 8192=pairTotal7424673_8192 := pair_interval_join sel valAt 7424673 4096 4096 qv1791 qv1790 qc1791 qc1790
def pairTotal7416481_16384 := pairTotal7424673_8192+pairTotal7416481_8192
theorem okpairTotal7416481_16384 : querySum sel valAt 7416481 16384=pairTotal7416481_16384 := pair_interval_join sel valAt 7416481 8192 8192 pairTotal7424673_8192 pairTotal7416481_8192 okpairTotal7424673_8192 okpairTotal7416481_8192
def pairTotal7400097_32768 := pairTotal7416481_16384+pairTotal7400097_16384
theorem okpairTotal7400097_32768 : querySum sel valAt 7400097 32768=pairTotal7400097_32768 := pair_interval_join sel valAt 7400097 16384 16384 pairTotal7416481_16384 pairTotal7400097_16384 okpairTotal7416481_16384 okpairTotal7400097_16384
def pairTotal7367329_65536 := pairTotal7400097_32768+pairTotal7367329_32768
theorem okpairTotal7367329_65536 : querySum sel valAt 7367329 65536=pairTotal7367329_65536 := pair_interval_join sel valAt 7367329 32768 32768 pairTotal7400097_32768 pairTotal7367329_32768 okpairTotal7400097_32768 okpairTotal7367329_32768
def pairTotal7301793_131072 := pairTotal7367329_65536+pairTotal7301793_65536
theorem okpairTotal7301793_131072 : querySum sel valAt 7301793 131072=pairTotal7301793_131072 := pair_interval_join sel valAt 7301793 65536 65536 pairTotal7367329_65536 pairTotal7301793_65536 okpairTotal7367329_65536 okpairTotal7301793_65536
def pairTotal7170721_262144 := pairTotal7301793_131072+pairTotal7170721_131072
theorem okpairTotal7170721_262144 : querySum sel valAt 7170721 262144=pairTotal7170721_262144 := pair_interval_join sel valAt 7170721 131072 131072 pairTotal7301793_131072 pairTotal7170721_131072 okpairTotal7301793_131072 okpairTotal7170721_131072
def pairTotal6908577_524288 := pairTotal7170721_262144+pairTotal6908577_262144
theorem okpairTotal6908577_524288 : querySum sel valAt 6908577 524288=pairTotal6908577_524288 := pair_interval_join sel valAt 6908577 262144 262144 pairTotal7170721_262144 pairTotal6908577_262144 okpairTotal7170721_262144 okpairTotal6908577_262144
end FiroozCount.WordCert14
