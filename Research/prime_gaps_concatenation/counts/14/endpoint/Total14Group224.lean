import PairGroups
import Word14Q224
import Word14Q225
import Word14Q226
import Word14Q227
import Word14Q228
import Word14Q229
import Word14Q230
import Word14Q231
import Word14Q232
import Word14Q233
import Word14Q234
import Word14Q235
import Word14Q236
import Word14Q237
import Word14Q238
import Word14Q239
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal7432865_8192 := qv1793+qv1792
theorem okpairTotal7432865_8192 : querySum sel valAt 7432865 8192=pairTotal7432865_8192 := pair_interval_join sel valAt 7432865 4096 4096 qv1793 qv1792 qc1793 qc1792
def pairTotal7441057_8192 := qv1795+qv1794
theorem okpairTotal7441057_8192 : querySum sel valAt 7441057 8192=pairTotal7441057_8192 := pair_interval_join sel valAt 7441057 4096 4096 qv1795 qv1794 qc1795 qc1794
def pairTotal7432865_16384 := pairTotal7441057_8192+pairTotal7432865_8192
theorem okpairTotal7432865_16384 : querySum sel valAt 7432865 16384=pairTotal7432865_16384 := pair_interval_join sel valAt 7432865 8192 8192 pairTotal7441057_8192 pairTotal7432865_8192 okpairTotal7441057_8192 okpairTotal7432865_8192
def pairTotal7449249_8192 := qv1797+qv1796
theorem okpairTotal7449249_8192 : querySum sel valAt 7449249 8192=pairTotal7449249_8192 := pair_interval_join sel valAt 7449249 4096 4096 qv1797 qv1796 qc1797 qc1796
def pairTotal7457441_8192 := qv1799+qv1798
theorem okpairTotal7457441_8192 : querySum sel valAt 7457441 8192=pairTotal7457441_8192 := pair_interval_join sel valAt 7457441 4096 4096 qv1799 qv1798 qc1799 qc1798
def pairTotal7449249_16384 := pairTotal7457441_8192+pairTotal7449249_8192
theorem okpairTotal7449249_16384 : querySum sel valAt 7449249 16384=pairTotal7449249_16384 := pair_interval_join sel valAt 7449249 8192 8192 pairTotal7457441_8192 pairTotal7449249_8192 okpairTotal7457441_8192 okpairTotal7449249_8192
def pairTotal7432865_32768 := pairTotal7449249_16384+pairTotal7432865_16384
theorem okpairTotal7432865_32768 : querySum sel valAt 7432865 32768=pairTotal7432865_32768 := pair_interval_join sel valAt 7432865 16384 16384 pairTotal7449249_16384 pairTotal7432865_16384 okpairTotal7449249_16384 okpairTotal7432865_16384
def pairTotal7465633_8192 := qv1801+qv1800
theorem okpairTotal7465633_8192 : querySum sel valAt 7465633 8192=pairTotal7465633_8192 := pair_interval_join sel valAt 7465633 4096 4096 qv1801 qv1800 qc1801 qc1800
def pairTotal7473825_8192 := qv1803+qv1802
theorem okpairTotal7473825_8192 : querySum sel valAt 7473825 8192=pairTotal7473825_8192 := pair_interval_join sel valAt 7473825 4096 4096 qv1803 qv1802 qc1803 qc1802
def pairTotal7465633_16384 := pairTotal7473825_8192+pairTotal7465633_8192
theorem okpairTotal7465633_16384 : querySum sel valAt 7465633 16384=pairTotal7465633_16384 := pair_interval_join sel valAt 7465633 8192 8192 pairTotal7473825_8192 pairTotal7465633_8192 okpairTotal7473825_8192 okpairTotal7465633_8192
def pairTotal7482017_8192 := qv1805+qv1804
theorem okpairTotal7482017_8192 : querySum sel valAt 7482017 8192=pairTotal7482017_8192 := pair_interval_join sel valAt 7482017 4096 4096 qv1805 qv1804 qc1805 qc1804
def pairTotal7490209_8192 := qv1807+qv1806
theorem okpairTotal7490209_8192 : querySum sel valAt 7490209 8192=pairTotal7490209_8192 := pair_interval_join sel valAt 7490209 4096 4096 qv1807 qv1806 qc1807 qc1806
def pairTotal7482017_16384 := pairTotal7490209_8192+pairTotal7482017_8192
theorem okpairTotal7482017_16384 : querySum sel valAt 7482017 16384=pairTotal7482017_16384 := pair_interval_join sel valAt 7482017 8192 8192 pairTotal7490209_8192 pairTotal7482017_8192 okpairTotal7490209_8192 okpairTotal7482017_8192
def pairTotal7465633_32768 := pairTotal7482017_16384+pairTotal7465633_16384
theorem okpairTotal7465633_32768 : querySum sel valAt 7465633 32768=pairTotal7465633_32768 := pair_interval_join sel valAt 7465633 16384 16384 pairTotal7482017_16384 pairTotal7465633_16384 okpairTotal7482017_16384 okpairTotal7465633_16384
def pairTotal7432865_65536 := pairTotal7465633_32768+pairTotal7432865_32768
theorem okpairTotal7432865_65536 : querySum sel valAt 7432865 65536=pairTotal7432865_65536 := pair_interval_join sel valAt 7432865 32768 32768 pairTotal7465633_32768 pairTotal7432865_32768 okpairTotal7465633_32768 okpairTotal7432865_32768
def pairTotal7498401_8192 := qv1809+qv1808
theorem okpairTotal7498401_8192 : querySum sel valAt 7498401 8192=pairTotal7498401_8192 := pair_interval_join sel valAt 7498401 4096 4096 qv1809 qv1808 qc1809 qc1808
def pairTotal7506593_8192 := qv1811+qv1810
theorem okpairTotal7506593_8192 : querySum sel valAt 7506593 8192=pairTotal7506593_8192 := pair_interval_join sel valAt 7506593 4096 4096 qv1811 qv1810 qc1811 qc1810
def pairTotal7498401_16384 := pairTotal7506593_8192+pairTotal7498401_8192
theorem okpairTotal7498401_16384 : querySum sel valAt 7498401 16384=pairTotal7498401_16384 := pair_interval_join sel valAt 7498401 8192 8192 pairTotal7506593_8192 pairTotal7498401_8192 okpairTotal7506593_8192 okpairTotal7498401_8192
def pairTotal7514785_8192 := qv1813+qv1812
theorem okpairTotal7514785_8192 : querySum sel valAt 7514785 8192=pairTotal7514785_8192 := pair_interval_join sel valAt 7514785 4096 4096 qv1813 qv1812 qc1813 qc1812
def pairTotal7522977_8192 := qv1815+qv1814
theorem okpairTotal7522977_8192 : querySum sel valAt 7522977 8192=pairTotal7522977_8192 := pair_interval_join sel valAt 7522977 4096 4096 qv1815 qv1814 qc1815 qc1814
def pairTotal7514785_16384 := pairTotal7522977_8192+pairTotal7514785_8192
theorem okpairTotal7514785_16384 : querySum sel valAt 7514785 16384=pairTotal7514785_16384 := pair_interval_join sel valAt 7514785 8192 8192 pairTotal7522977_8192 pairTotal7514785_8192 okpairTotal7522977_8192 okpairTotal7514785_8192
def pairTotal7498401_32768 := pairTotal7514785_16384+pairTotal7498401_16384
theorem okpairTotal7498401_32768 : querySum sel valAt 7498401 32768=pairTotal7498401_32768 := pair_interval_join sel valAt 7498401 16384 16384 pairTotal7514785_16384 pairTotal7498401_16384 okpairTotal7514785_16384 okpairTotal7498401_16384
def pairTotal7531169_8192 := qv1817+qv1816
theorem okpairTotal7531169_8192 : querySum sel valAt 7531169 8192=pairTotal7531169_8192 := pair_interval_join sel valAt 7531169 4096 4096 qv1817 qv1816 qc1817 qc1816
def pairTotal7539361_8192 := qv1819+qv1818
theorem okpairTotal7539361_8192 : querySum sel valAt 7539361 8192=pairTotal7539361_8192 := pair_interval_join sel valAt 7539361 4096 4096 qv1819 qv1818 qc1819 qc1818
def pairTotal7531169_16384 := pairTotal7539361_8192+pairTotal7531169_8192
theorem okpairTotal7531169_16384 : querySum sel valAt 7531169 16384=pairTotal7531169_16384 := pair_interval_join sel valAt 7531169 8192 8192 pairTotal7539361_8192 pairTotal7531169_8192 okpairTotal7539361_8192 okpairTotal7531169_8192
def pairTotal7547553_8192 := qv1821+qv1820
theorem okpairTotal7547553_8192 : querySum sel valAt 7547553 8192=pairTotal7547553_8192 := pair_interval_join sel valAt 7547553 4096 4096 qv1821 qv1820 qc1821 qc1820
def pairTotal7555745_8192 := qv1823+qv1822
theorem okpairTotal7555745_8192 : querySum sel valAt 7555745 8192=pairTotal7555745_8192 := pair_interval_join sel valAt 7555745 4096 4096 qv1823 qv1822 qc1823 qc1822
def pairTotal7547553_16384 := pairTotal7555745_8192+pairTotal7547553_8192
theorem okpairTotal7547553_16384 : querySum sel valAt 7547553 16384=pairTotal7547553_16384 := pair_interval_join sel valAt 7547553 8192 8192 pairTotal7555745_8192 pairTotal7547553_8192 okpairTotal7555745_8192 okpairTotal7547553_8192
def pairTotal7531169_32768 := pairTotal7547553_16384+pairTotal7531169_16384
theorem okpairTotal7531169_32768 : querySum sel valAt 7531169 32768=pairTotal7531169_32768 := pair_interval_join sel valAt 7531169 16384 16384 pairTotal7547553_16384 pairTotal7531169_16384 okpairTotal7547553_16384 okpairTotal7531169_16384
def pairTotal7498401_65536 := pairTotal7531169_32768+pairTotal7498401_32768
theorem okpairTotal7498401_65536 : querySum sel valAt 7498401 65536=pairTotal7498401_65536 := pair_interval_join sel valAt 7498401 32768 32768 pairTotal7531169_32768 pairTotal7498401_32768 okpairTotal7531169_32768 okpairTotal7498401_32768
def pairTotal7432865_131072 := pairTotal7498401_65536+pairTotal7432865_65536
theorem okpairTotal7432865_131072 : querySum sel valAt 7432865 131072=pairTotal7432865_131072 := pair_interval_join sel valAt 7432865 65536 65536 pairTotal7498401_65536 pairTotal7432865_65536 okpairTotal7498401_65536 okpairTotal7432865_65536
def pairTotal7563937_8192 := qv1825+qv1824
theorem okpairTotal7563937_8192 : querySum sel valAt 7563937 8192=pairTotal7563937_8192 := pair_interval_join sel valAt 7563937 4096 4096 qv1825 qv1824 qc1825 qc1824
def pairTotal7572129_8192 := qv1827+qv1826
theorem okpairTotal7572129_8192 : querySum sel valAt 7572129 8192=pairTotal7572129_8192 := pair_interval_join sel valAt 7572129 4096 4096 qv1827 qv1826 qc1827 qc1826
def pairTotal7563937_16384 := pairTotal7572129_8192+pairTotal7563937_8192
theorem okpairTotal7563937_16384 : querySum sel valAt 7563937 16384=pairTotal7563937_16384 := pair_interval_join sel valAt 7563937 8192 8192 pairTotal7572129_8192 pairTotal7563937_8192 okpairTotal7572129_8192 okpairTotal7563937_8192
def pairTotal7580321_8192 := qv1829+qv1828
theorem okpairTotal7580321_8192 : querySum sel valAt 7580321 8192=pairTotal7580321_8192 := pair_interval_join sel valAt 7580321 4096 4096 qv1829 qv1828 qc1829 qc1828
def pairTotal7588513_8192 := qv1831+qv1830
theorem okpairTotal7588513_8192 : querySum sel valAt 7588513 8192=pairTotal7588513_8192 := pair_interval_join sel valAt 7588513 4096 4096 qv1831 qv1830 qc1831 qc1830
def pairTotal7580321_16384 := pairTotal7588513_8192+pairTotal7580321_8192
theorem okpairTotal7580321_16384 : querySum sel valAt 7580321 16384=pairTotal7580321_16384 := pair_interval_join sel valAt 7580321 8192 8192 pairTotal7588513_8192 pairTotal7580321_8192 okpairTotal7588513_8192 okpairTotal7580321_8192
def pairTotal7563937_32768 := pairTotal7580321_16384+pairTotal7563937_16384
theorem okpairTotal7563937_32768 : querySum sel valAt 7563937 32768=pairTotal7563937_32768 := pair_interval_join sel valAt 7563937 16384 16384 pairTotal7580321_16384 pairTotal7563937_16384 okpairTotal7580321_16384 okpairTotal7563937_16384
def pairTotal7596705_8192 := qv1833+qv1832
theorem okpairTotal7596705_8192 : querySum sel valAt 7596705 8192=pairTotal7596705_8192 := pair_interval_join sel valAt 7596705 4096 4096 qv1833 qv1832 qc1833 qc1832
def pairTotal7604897_8192 := qv1835+qv1834
theorem okpairTotal7604897_8192 : querySum sel valAt 7604897 8192=pairTotal7604897_8192 := pair_interval_join sel valAt 7604897 4096 4096 qv1835 qv1834 qc1835 qc1834
def pairTotal7596705_16384 := pairTotal7604897_8192+pairTotal7596705_8192
theorem okpairTotal7596705_16384 : querySum sel valAt 7596705 16384=pairTotal7596705_16384 := pair_interval_join sel valAt 7596705 8192 8192 pairTotal7604897_8192 pairTotal7596705_8192 okpairTotal7604897_8192 okpairTotal7596705_8192
def pairTotal7613089_8192 := qv1837+qv1836
theorem okpairTotal7613089_8192 : querySum sel valAt 7613089 8192=pairTotal7613089_8192 := pair_interval_join sel valAt 7613089 4096 4096 qv1837 qv1836 qc1837 qc1836
def pairTotal7621281_8192 := qv1839+qv1838
theorem okpairTotal7621281_8192 : querySum sel valAt 7621281 8192=pairTotal7621281_8192 := pair_interval_join sel valAt 7621281 4096 4096 qv1839 qv1838 qc1839 qc1838
def pairTotal7613089_16384 := pairTotal7621281_8192+pairTotal7613089_8192
theorem okpairTotal7613089_16384 : querySum sel valAt 7613089 16384=pairTotal7613089_16384 := pair_interval_join sel valAt 7613089 8192 8192 pairTotal7621281_8192 pairTotal7613089_8192 okpairTotal7621281_8192 okpairTotal7613089_8192
def pairTotal7596705_32768 := pairTotal7613089_16384+pairTotal7596705_16384
theorem okpairTotal7596705_32768 : querySum sel valAt 7596705 32768=pairTotal7596705_32768 := pair_interval_join sel valAt 7596705 16384 16384 pairTotal7613089_16384 pairTotal7596705_16384 okpairTotal7613089_16384 okpairTotal7596705_16384
def pairTotal7563937_65536 := pairTotal7596705_32768+pairTotal7563937_32768
theorem okpairTotal7563937_65536 : querySum sel valAt 7563937 65536=pairTotal7563937_65536 := pair_interval_join sel valAt 7563937 32768 32768 pairTotal7596705_32768 pairTotal7563937_32768 okpairTotal7596705_32768 okpairTotal7563937_32768
def pairTotal7629473_8192 := qv1841+qv1840
theorem okpairTotal7629473_8192 : querySum sel valAt 7629473 8192=pairTotal7629473_8192 := pair_interval_join sel valAt 7629473 4096 4096 qv1841 qv1840 qc1841 qc1840
def pairTotal7637665_8192 := qv1843+qv1842
theorem okpairTotal7637665_8192 : querySum sel valAt 7637665 8192=pairTotal7637665_8192 := pair_interval_join sel valAt 7637665 4096 4096 qv1843 qv1842 qc1843 qc1842
def pairTotal7629473_16384 := pairTotal7637665_8192+pairTotal7629473_8192
theorem okpairTotal7629473_16384 : querySum sel valAt 7629473 16384=pairTotal7629473_16384 := pair_interval_join sel valAt 7629473 8192 8192 pairTotal7637665_8192 pairTotal7629473_8192 okpairTotal7637665_8192 okpairTotal7629473_8192
def pairTotal7645857_8192 := qv1845+qv1844
theorem okpairTotal7645857_8192 : querySum sel valAt 7645857 8192=pairTotal7645857_8192 := pair_interval_join sel valAt 7645857 4096 4096 qv1845 qv1844 qc1845 qc1844
def pairTotal7654049_8192 := qv1847+qv1846
theorem okpairTotal7654049_8192 : querySum sel valAt 7654049 8192=pairTotal7654049_8192 := pair_interval_join sel valAt 7654049 4096 4096 qv1847 qv1846 qc1847 qc1846
def pairTotal7645857_16384 := pairTotal7654049_8192+pairTotal7645857_8192
theorem okpairTotal7645857_16384 : querySum sel valAt 7645857 16384=pairTotal7645857_16384 := pair_interval_join sel valAt 7645857 8192 8192 pairTotal7654049_8192 pairTotal7645857_8192 okpairTotal7654049_8192 okpairTotal7645857_8192
def pairTotal7629473_32768 := pairTotal7645857_16384+pairTotal7629473_16384
theorem okpairTotal7629473_32768 : querySum sel valAt 7629473 32768=pairTotal7629473_32768 := pair_interval_join sel valAt 7629473 16384 16384 pairTotal7645857_16384 pairTotal7629473_16384 okpairTotal7645857_16384 okpairTotal7629473_16384
def pairTotal7662241_8192 := qv1849+qv1848
theorem okpairTotal7662241_8192 : querySum sel valAt 7662241 8192=pairTotal7662241_8192 := pair_interval_join sel valAt 7662241 4096 4096 qv1849 qv1848 qc1849 qc1848
def pairTotal7670433_8192 := qv1851+qv1850
theorem okpairTotal7670433_8192 : querySum sel valAt 7670433 8192=pairTotal7670433_8192 := pair_interval_join sel valAt 7670433 4096 4096 qv1851 qv1850 qc1851 qc1850
def pairTotal7662241_16384 := pairTotal7670433_8192+pairTotal7662241_8192
theorem okpairTotal7662241_16384 : querySum sel valAt 7662241 16384=pairTotal7662241_16384 := pair_interval_join sel valAt 7662241 8192 8192 pairTotal7670433_8192 pairTotal7662241_8192 okpairTotal7670433_8192 okpairTotal7662241_8192
def pairTotal7678625_8192 := qv1853+qv1852
theorem okpairTotal7678625_8192 : querySum sel valAt 7678625 8192=pairTotal7678625_8192 := pair_interval_join sel valAt 7678625 4096 4096 qv1853 qv1852 qc1853 qc1852
def pairTotal7686817_8192 := qv1855+qv1854
theorem okpairTotal7686817_8192 : querySum sel valAt 7686817 8192=pairTotal7686817_8192 := pair_interval_join sel valAt 7686817 4096 4096 qv1855 qv1854 qc1855 qc1854
def pairTotal7678625_16384 := pairTotal7686817_8192+pairTotal7678625_8192
theorem okpairTotal7678625_16384 : querySum sel valAt 7678625 16384=pairTotal7678625_16384 := pair_interval_join sel valAt 7678625 8192 8192 pairTotal7686817_8192 pairTotal7678625_8192 okpairTotal7686817_8192 okpairTotal7678625_8192
def pairTotal7662241_32768 := pairTotal7678625_16384+pairTotal7662241_16384
theorem okpairTotal7662241_32768 : querySum sel valAt 7662241 32768=pairTotal7662241_32768 := pair_interval_join sel valAt 7662241 16384 16384 pairTotal7678625_16384 pairTotal7662241_16384 okpairTotal7678625_16384 okpairTotal7662241_16384
def pairTotal7629473_65536 := pairTotal7662241_32768+pairTotal7629473_32768
theorem okpairTotal7629473_65536 : querySum sel valAt 7629473 65536=pairTotal7629473_65536 := pair_interval_join sel valAt 7629473 32768 32768 pairTotal7662241_32768 pairTotal7629473_32768 okpairTotal7662241_32768 okpairTotal7629473_32768
def pairTotal7563937_131072 := pairTotal7629473_65536+pairTotal7563937_65536
theorem okpairTotal7563937_131072 : querySum sel valAt 7563937 131072=pairTotal7563937_131072 := pair_interval_join sel valAt 7563937 65536 65536 pairTotal7629473_65536 pairTotal7563937_65536 okpairTotal7629473_65536 okpairTotal7563937_65536
def pairTotal7432865_262144 := pairTotal7563937_131072+pairTotal7432865_131072
theorem okpairTotal7432865_262144 : querySum sel valAt 7432865 262144=pairTotal7432865_262144 := pair_interval_join sel valAt 7432865 131072 131072 pairTotal7563937_131072 pairTotal7432865_131072 okpairTotal7563937_131072 okpairTotal7432865_131072
def pairTotal7695009_8192 := qv1857+qv1856
theorem okpairTotal7695009_8192 : querySum sel valAt 7695009 8192=pairTotal7695009_8192 := pair_interval_join sel valAt 7695009 4096 4096 qv1857 qv1856 qc1857 qc1856
def pairTotal7703201_8192 := qv1859+qv1858
theorem okpairTotal7703201_8192 : querySum sel valAt 7703201 8192=pairTotal7703201_8192 := pair_interval_join sel valAt 7703201 4096 4096 qv1859 qv1858 qc1859 qc1858
def pairTotal7695009_16384 := pairTotal7703201_8192+pairTotal7695009_8192
theorem okpairTotal7695009_16384 : querySum sel valAt 7695009 16384=pairTotal7695009_16384 := pair_interval_join sel valAt 7695009 8192 8192 pairTotal7703201_8192 pairTotal7695009_8192 okpairTotal7703201_8192 okpairTotal7695009_8192
def pairTotal7711393_8192 := qv1861+qv1860
theorem okpairTotal7711393_8192 : querySum sel valAt 7711393 8192=pairTotal7711393_8192 := pair_interval_join sel valAt 7711393 4096 4096 qv1861 qv1860 qc1861 qc1860
def pairTotal7719585_8192 := qv1863+qv1862
theorem okpairTotal7719585_8192 : querySum sel valAt 7719585 8192=pairTotal7719585_8192 := pair_interval_join sel valAt 7719585 4096 4096 qv1863 qv1862 qc1863 qc1862
def pairTotal7711393_16384 := pairTotal7719585_8192+pairTotal7711393_8192
theorem okpairTotal7711393_16384 : querySum sel valAt 7711393 16384=pairTotal7711393_16384 := pair_interval_join sel valAt 7711393 8192 8192 pairTotal7719585_8192 pairTotal7711393_8192 okpairTotal7719585_8192 okpairTotal7711393_8192
def pairTotal7695009_32768 := pairTotal7711393_16384+pairTotal7695009_16384
theorem okpairTotal7695009_32768 : querySum sel valAt 7695009 32768=pairTotal7695009_32768 := pair_interval_join sel valAt 7695009 16384 16384 pairTotal7711393_16384 pairTotal7695009_16384 okpairTotal7711393_16384 okpairTotal7695009_16384
def pairTotal7727777_8192 := qv1865+qv1864
theorem okpairTotal7727777_8192 : querySum sel valAt 7727777 8192=pairTotal7727777_8192 := pair_interval_join sel valAt 7727777 4096 4096 qv1865 qv1864 qc1865 qc1864
def pairTotal7735969_8192 := qv1867+qv1866
theorem okpairTotal7735969_8192 : querySum sel valAt 7735969 8192=pairTotal7735969_8192 := pair_interval_join sel valAt 7735969 4096 4096 qv1867 qv1866 qc1867 qc1866
def pairTotal7727777_16384 := pairTotal7735969_8192+pairTotal7727777_8192
theorem okpairTotal7727777_16384 : querySum sel valAt 7727777 16384=pairTotal7727777_16384 := pair_interval_join sel valAt 7727777 8192 8192 pairTotal7735969_8192 pairTotal7727777_8192 okpairTotal7735969_8192 okpairTotal7727777_8192
def pairTotal7744161_8192 := qv1869+qv1868
theorem okpairTotal7744161_8192 : querySum sel valAt 7744161 8192=pairTotal7744161_8192 := pair_interval_join sel valAt 7744161 4096 4096 qv1869 qv1868 qc1869 qc1868
def pairTotal7752353_8192 := qv1871+qv1870
theorem okpairTotal7752353_8192 : querySum sel valAt 7752353 8192=pairTotal7752353_8192 := pair_interval_join sel valAt 7752353 4096 4096 qv1871 qv1870 qc1871 qc1870
def pairTotal7744161_16384 := pairTotal7752353_8192+pairTotal7744161_8192
theorem okpairTotal7744161_16384 : querySum sel valAt 7744161 16384=pairTotal7744161_16384 := pair_interval_join sel valAt 7744161 8192 8192 pairTotal7752353_8192 pairTotal7744161_8192 okpairTotal7752353_8192 okpairTotal7744161_8192
def pairTotal7727777_32768 := pairTotal7744161_16384+pairTotal7727777_16384
theorem okpairTotal7727777_32768 : querySum sel valAt 7727777 32768=pairTotal7727777_32768 := pair_interval_join sel valAt 7727777 16384 16384 pairTotal7744161_16384 pairTotal7727777_16384 okpairTotal7744161_16384 okpairTotal7727777_16384
def pairTotal7695009_65536 := pairTotal7727777_32768+pairTotal7695009_32768
theorem okpairTotal7695009_65536 : querySum sel valAt 7695009 65536=pairTotal7695009_65536 := pair_interval_join sel valAt 7695009 32768 32768 pairTotal7727777_32768 pairTotal7695009_32768 okpairTotal7727777_32768 okpairTotal7695009_32768
def pairTotal7760545_8192 := qv1873+qv1872
theorem okpairTotal7760545_8192 : querySum sel valAt 7760545 8192=pairTotal7760545_8192 := pair_interval_join sel valAt 7760545 4096 4096 qv1873 qv1872 qc1873 qc1872
def pairTotal7768737_8192 := qv1875+qv1874
theorem okpairTotal7768737_8192 : querySum sel valAt 7768737 8192=pairTotal7768737_8192 := pair_interval_join sel valAt 7768737 4096 4096 qv1875 qv1874 qc1875 qc1874
def pairTotal7760545_16384 := pairTotal7768737_8192+pairTotal7760545_8192
theorem okpairTotal7760545_16384 : querySum sel valAt 7760545 16384=pairTotal7760545_16384 := pair_interval_join sel valAt 7760545 8192 8192 pairTotal7768737_8192 pairTotal7760545_8192 okpairTotal7768737_8192 okpairTotal7760545_8192
def pairTotal7776929_8192 := qv1877+qv1876
theorem okpairTotal7776929_8192 : querySum sel valAt 7776929 8192=pairTotal7776929_8192 := pair_interval_join sel valAt 7776929 4096 4096 qv1877 qv1876 qc1877 qc1876
def pairTotal7785121_8192 := qv1879+qv1878
theorem okpairTotal7785121_8192 : querySum sel valAt 7785121 8192=pairTotal7785121_8192 := pair_interval_join sel valAt 7785121 4096 4096 qv1879 qv1878 qc1879 qc1878
def pairTotal7776929_16384 := pairTotal7785121_8192+pairTotal7776929_8192
theorem okpairTotal7776929_16384 : querySum sel valAt 7776929 16384=pairTotal7776929_16384 := pair_interval_join sel valAt 7776929 8192 8192 pairTotal7785121_8192 pairTotal7776929_8192 okpairTotal7785121_8192 okpairTotal7776929_8192
def pairTotal7760545_32768 := pairTotal7776929_16384+pairTotal7760545_16384
theorem okpairTotal7760545_32768 : querySum sel valAt 7760545 32768=pairTotal7760545_32768 := pair_interval_join sel valAt 7760545 16384 16384 pairTotal7776929_16384 pairTotal7760545_16384 okpairTotal7776929_16384 okpairTotal7760545_16384
def pairTotal7793313_8192 := qv1881+qv1880
theorem okpairTotal7793313_8192 : querySum sel valAt 7793313 8192=pairTotal7793313_8192 := pair_interval_join sel valAt 7793313 4096 4096 qv1881 qv1880 qc1881 qc1880
def pairTotal7801505_8192 := qv1883+qv1882
theorem okpairTotal7801505_8192 : querySum sel valAt 7801505 8192=pairTotal7801505_8192 := pair_interval_join sel valAt 7801505 4096 4096 qv1883 qv1882 qc1883 qc1882
def pairTotal7793313_16384 := pairTotal7801505_8192+pairTotal7793313_8192
theorem okpairTotal7793313_16384 : querySum sel valAt 7793313 16384=pairTotal7793313_16384 := pair_interval_join sel valAt 7793313 8192 8192 pairTotal7801505_8192 pairTotal7793313_8192 okpairTotal7801505_8192 okpairTotal7793313_8192
def pairTotal7809697_8192 := qv1885+qv1884
theorem okpairTotal7809697_8192 : querySum sel valAt 7809697 8192=pairTotal7809697_8192 := pair_interval_join sel valAt 7809697 4096 4096 qv1885 qv1884 qc1885 qc1884
def pairTotal7817889_8192 := qv1887+qv1886
theorem okpairTotal7817889_8192 : querySum sel valAt 7817889 8192=pairTotal7817889_8192 := pair_interval_join sel valAt 7817889 4096 4096 qv1887 qv1886 qc1887 qc1886
def pairTotal7809697_16384 := pairTotal7817889_8192+pairTotal7809697_8192
theorem okpairTotal7809697_16384 : querySum sel valAt 7809697 16384=pairTotal7809697_16384 := pair_interval_join sel valAt 7809697 8192 8192 pairTotal7817889_8192 pairTotal7809697_8192 okpairTotal7817889_8192 okpairTotal7809697_8192
def pairTotal7793313_32768 := pairTotal7809697_16384+pairTotal7793313_16384
theorem okpairTotal7793313_32768 : querySum sel valAt 7793313 32768=pairTotal7793313_32768 := pair_interval_join sel valAt 7793313 16384 16384 pairTotal7809697_16384 pairTotal7793313_16384 okpairTotal7809697_16384 okpairTotal7793313_16384
def pairTotal7760545_65536 := pairTotal7793313_32768+pairTotal7760545_32768
theorem okpairTotal7760545_65536 : querySum sel valAt 7760545 65536=pairTotal7760545_65536 := pair_interval_join sel valAt 7760545 32768 32768 pairTotal7793313_32768 pairTotal7760545_32768 okpairTotal7793313_32768 okpairTotal7760545_32768
def pairTotal7695009_131072 := pairTotal7760545_65536+pairTotal7695009_65536
theorem okpairTotal7695009_131072 : querySum sel valAt 7695009 131072=pairTotal7695009_131072 := pair_interval_join sel valAt 7695009 65536 65536 pairTotal7760545_65536 pairTotal7695009_65536 okpairTotal7760545_65536 okpairTotal7695009_65536
def pairTotal7826081_8192 := qv1889+qv1888
theorem okpairTotal7826081_8192 : querySum sel valAt 7826081 8192=pairTotal7826081_8192 := pair_interval_join sel valAt 7826081 4096 4096 qv1889 qv1888 qc1889 qc1888
def pairTotal7834273_8192 := qv1891+qv1890
theorem okpairTotal7834273_8192 : querySum sel valAt 7834273 8192=pairTotal7834273_8192 := pair_interval_join sel valAt 7834273 4096 4096 qv1891 qv1890 qc1891 qc1890
def pairTotal7826081_16384 := pairTotal7834273_8192+pairTotal7826081_8192
theorem okpairTotal7826081_16384 : querySum sel valAt 7826081 16384=pairTotal7826081_16384 := pair_interval_join sel valAt 7826081 8192 8192 pairTotal7834273_8192 pairTotal7826081_8192 okpairTotal7834273_8192 okpairTotal7826081_8192
def pairTotal7842465_8192 := qv1893+qv1892
theorem okpairTotal7842465_8192 : querySum sel valAt 7842465 8192=pairTotal7842465_8192 := pair_interval_join sel valAt 7842465 4096 4096 qv1893 qv1892 qc1893 qc1892
def pairTotal7850657_8192 := qv1895+qv1894
theorem okpairTotal7850657_8192 : querySum sel valAt 7850657 8192=pairTotal7850657_8192 := pair_interval_join sel valAt 7850657 4096 4096 qv1895 qv1894 qc1895 qc1894
def pairTotal7842465_16384 := pairTotal7850657_8192+pairTotal7842465_8192
theorem okpairTotal7842465_16384 : querySum sel valAt 7842465 16384=pairTotal7842465_16384 := pair_interval_join sel valAt 7842465 8192 8192 pairTotal7850657_8192 pairTotal7842465_8192 okpairTotal7850657_8192 okpairTotal7842465_8192
def pairTotal7826081_32768 := pairTotal7842465_16384+pairTotal7826081_16384
theorem okpairTotal7826081_32768 : querySum sel valAt 7826081 32768=pairTotal7826081_32768 := pair_interval_join sel valAt 7826081 16384 16384 pairTotal7842465_16384 pairTotal7826081_16384 okpairTotal7842465_16384 okpairTotal7826081_16384
def pairTotal7858849_8192 := qv1897+qv1896
theorem okpairTotal7858849_8192 : querySum sel valAt 7858849 8192=pairTotal7858849_8192 := pair_interval_join sel valAt 7858849 4096 4096 qv1897 qv1896 qc1897 qc1896
def pairTotal7867041_8192 := qv1899+qv1898
theorem okpairTotal7867041_8192 : querySum sel valAt 7867041 8192=pairTotal7867041_8192 := pair_interval_join sel valAt 7867041 4096 4096 qv1899 qv1898 qc1899 qc1898
def pairTotal7858849_16384 := pairTotal7867041_8192+pairTotal7858849_8192
theorem okpairTotal7858849_16384 : querySum sel valAt 7858849 16384=pairTotal7858849_16384 := pair_interval_join sel valAt 7858849 8192 8192 pairTotal7867041_8192 pairTotal7858849_8192 okpairTotal7867041_8192 okpairTotal7858849_8192
def pairTotal7875233_8192 := qv1901+qv1900
theorem okpairTotal7875233_8192 : querySum sel valAt 7875233 8192=pairTotal7875233_8192 := pair_interval_join sel valAt 7875233 4096 4096 qv1901 qv1900 qc1901 qc1900
def pairTotal7883425_8192 := qv1903+qv1902
theorem okpairTotal7883425_8192 : querySum sel valAt 7883425 8192=pairTotal7883425_8192 := pair_interval_join sel valAt 7883425 4096 4096 qv1903 qv1902 qc1903 qc1902
def pairTotal7875233_16384 := pairTotal7883425_8192+pairTotal7875233_8192
theorem okpairTotal7875233_16384 : querySum sel valAt 7875233 16384=pairTotal7875233_16384 := pair_interval_join sel valAt 7875233 8192 8192 pairTotal7883425_8192 pairTotal7875233_8192 okpairTotal7883425_8192 okpairTotal7875233_8192
def pairTotal7858849_32768 := pairTotal7875233_16384+pairTotal7858849_16384
theorem okpairTotal7858849_32768 : querySum sel valAt 7858849 32768=pairTotal7858849_32768 := pair_interval_join sel valAt 7858849 16384 16384 pairTotal7875233_16384 pairTotal7858849_16384 okpairTotal7875233_16384 okpairTotal7858849_16384
def pairTotal7826081_65536 := pairTotal7858849_32768+pairTotal7826081_32768
theorem okpairTotal7826081_65536 : querySum sel valAt 7826081 65536=pairTotal7826081_65536 := pair_interval_join sel valAt 7826081 32768 32768 pairTotal7858849_32768 pairTotal7826081_32768 okpairTotal7858849_32768 okpairTotal7826081_32768
def pairTotal7891617_8192 := qv1905+qv1904
theorem okpairTotal7891617_8192 : querySum sel valAt 7891617 8192=pairTotal7891617_8192 := pair_interval_join sel valAt 7891617 4096 4096 qv1905 qv1904 qc1905 qc1904
def pairTotal7899809_8192 := qv1907+qv1906
theorem okpairTotal7899809_8192 : querySum sel valAt 7899809 8192=pairTotal7899809_8192 := pair_interval_join sel valAt 7899809 4096 4096 qv1907 qv1906 qc1907 qc1906
def pairTotal7891617_16384 := pairTotal7899809_8192+pairTotal7891617_8192
theorem okpairTotal7891617_16384 : querySum sel valAt 7891617 16384=pairTotal7891617_16384 := pair_interval_join sel valAt 7891617 8192 8192 pairTotal7899809_8192 pairTotal7891617_8192 okpairTotal7899809_8192 okpairTotal7891617_8192
def pairTotal7908001_8192 := qv1909+qv1908
theorem okpairTotal7908001_8192 : querySum sel valAt 7908001 8192=pairTotal7908001_8192 := pair_interval_join sel valAt 7908001 4096 4096 qv1909 qv1908 qc1909 qc1908
def pairTotal7916193_8192 := qv1911+qv1910
theorem okpairTotal7916193_8192 : querySum sel valAt 7916193 8192=pairTotal7916193_8192 := pair_interval_join sel valAt 7916193 4096 4096 qv1911 qv1910 qc1911 qc1910
def pairTotal7908001_16384 := pairTotal7916193_8192+pairTotal7908001_8192
theorem okpairTotal7908001_16384 : querySum sel valAt 7908001 16384=pairTotal7908001_16384 := pair_interval_join sel valAt 7908001 8192 8192 pairTotal7916193_8192 pairTotal7908001_8192 okpairTotal7916193_8192 okpairTotal7908001_8192
def pairTotal7891617_32768 := pairTotal7908001_16384+pairTotal7891617_16384
theorem okpairTotal7891617_32768 : querySum sel valAt 7891617 32768=pairTotal7891617_32768 := pair_interval_join sel valAt 7891617 16384 16384 pairTotal7908001_16384 pairTotal7891617_16384 okpairTotal7908001_16384 okpairTotal7891617_16384
def pairTotal7924385_8192 := qv1913+qv1912
theorem okpairTotal7924385_8192 : querySum sel valAt 7924385 8192=pairTotal7924385_8192 := pair_interval_join sel valAt 7924385 4096 4096 qv1913 qv1912 qc1913 qc1912
def pairTotal7932577_8192 := qv1915+qv1914
theorem okpairTotal7932577_8192 : querySum sel valAt 7932577 8192=pairTotal7932577_8192 := pair_interval_join sel valAt 7932577 4096 4096 qv1915 qv1914 qc1915 qc1914
def pairTotal7924385_16384 := pairTotal7932577_8192+pairTotal7924385_8192
theorem okpairTotal7924385_16384 : querySum sel valAt 7924385 16384=pairTotal7924385_16384 := pair_interval_join sel valAt 7924385 8192 8192 pairTotal7932577_8192 pairTotal7924385_8192 okpairTotal7932577_8192 okpairTotal7924385_8192
def pairTotal7940769_8192 := qv1917+qv1916
theorem okpairTotal7940769_8192 : querySum sel valAt 7940769 8192=pairTotal7940769_8192 := pair_interval_join sel valAt 7940769 4096 4096 qv1917 qv1916 qc1917 qc1916
def pairTotal7948961_8192 := qv1919+qv1918
theorem okpairTotal7948961_8192 : querySum sel valAt 7948961 8192=pairTotal7948961_8192 := pair_interval_join sel valAt 7948961 4096 4096 qv1919 qv1918 qc1919 qc1918
def pairTotal7940769_16384 := pairTotal7948961_8192+pairTotal7940769_8192
theorem okpairTotal7940769_16384 : querySum sel valAt 7940769 16384=pairTotal7940769_16384 := pair_interval_join sel valAt 7940769 8192 8192 pairTotal7948961_8192 pairTotal7940769_8192 okpairTotal7948961_8192 okpairTotal7940769_8192
def pairTotal7924385_32768 := pairTotal7940769_16384+pairTotal7924385_16384
theorem okpairTotal7924385_32768 : querySum sel valAt 7924385 32768=pairTotal7924385_32768 := pair_interval_join sel valAt 7924385 16384 16384 pairTotal7940769_16384 pairTotal7924385_16384 okpairTotal7940769_16384 okpairTotal7924385_16384
def pairTotal7891617_65536 := pairTotal7924385_32768+pairTotal7891617_32768
theorem okpairTotal7891617_65536 : querySum sel valAt 7891617 65536=pairTotal7891617_65536 := pair_interval_join sel valAt 7891617 32768 32768 pairTotal7924385_32768 pairTotal7891617_32768 okpairTotal7924385_32768 okpairTotal7891617_32768
def pairTotal7826081_131072 := pairTotal7891617_65536+pairTotal7826081_65536
theorem okpairTotal7826081_131072 : querySum sel valAt 7826081 131072=pairTotal7826081_131072 := pair_interval_join sel valAt 7826081 65536 65536 pairTotal7891617_65536 pairTotal7826081_65536 okpairTotal7891617_65536 okpairTotal7826081_65536
def pairTotal7695009_262144 := pairTotal7826081_131072+pairTotal7695009_131072
theorem okpairTotal7695009_262144 : querySum sel valAt 7695009 262144=pairTotal7695009_262144 := pair_interval_join sel valAt 7695009 131072 131072 pairTotal7826081_131072 pairTotal7695009_131072 okpairTotal7826081_131072 okpairTotal7695009_131072
def pairTotal7432865_524288 := pairTotal7695009_262144+pairTotal7432865_262144
theorem okpairTotal7432865_524288 : querySum sel valAt 7432865 524288=pairTotal7432865_524288 := pair_interval_join sel valAt 7432865 262144 262144 pairTotal7695009_262144 pairTotal7432865_262144 okpairTotal7695009_262144 okpairTotal7432865_262144
end FiroozCount.WordCert14
