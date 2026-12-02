import PairGroups
import Word14Q240
import Word14Q241
import Word14Q242
import Word14Q243
import Word14Q244
import Word14Q245
import Word14Q246
import Word14Q247
import Word14Q248
import Word14Q249
import Word14Q250
import Word14Q251
import Word14Q252
import Word14Q253
import Word14Q254
import Word14Q255
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal7957153_8192 := qv1921+qv1920
theorem okpairTotal7957153_8192 : querySum sel valAt 7957153 8192=pairTotal7957153_8192 := pair_interval_join sel valAt 7957153 4096 4096 qv1921 qv1920 qc1921 qc1920
def pairTotal7965345_8192 := qv1923+qv1922
theorem okpairTotal7965345_8192 : querySum sel valAt 7965345 8192=pairTotal7965345_8192 := pair_interval_join sel valAt 7965345 4096 4096 qv1923 qv1922 qc1923 qc1922
def pairTotal7957153_16384 := pairTotal7965345_8192+pairTotal7957153_8192
theorem okpairTotal7957153_16384 : querySum sel valAt 7957153 16384=pairTotal7957153_16384 := pair_interval_join sel valAt 7957153 8192 8192 pairTotal7965345_8192 pairTotal7957153_8192 okpairTotal7965345_8192 okpairTotal7957153_8192
def pairTotal7973537_8192 := qv1925+qv1924
theorem okpairTotal7973537_8192 : querySum sel valAt 7973537 8192=pairTotal7973537_8192 := pair_interval_join sel valAt 7973537 4096 4096 qv1925 qv1924 qc1925 qc1924
def pairTotal7981729_8192 := qv1927+qv1926
theorem okpairTotal7981729_8192 : querySum sel valAt 7981729 8192=pairTotal7981729_8192 := pair_interval_join sel valAt 7981729 4096 4096 qv1927 qv1926 qc1927 qc1926
def pairTotal7973537_16384 := pairTotal7981729_8192+pairTotal7973537_8192
theorem okpairTotal7973537_16384 : querySum sel valAt 7973537 16384=pairTotal7973537_16384 := pair_interval_join sel valAt 7973537 8192 8192 pairTotal7981729_8192 pairTotal7973537_8192 okpairTotal7981729_8192 okpairTotal7973537_8192
def pairTotal7957153_32768 := pairTotal7973537_16384+pairTotal7957153_16384
theorem okpairTotal7957153_32768 : querySum sel valAt 7957153 32768=pairTotal7957153_32768 := pair_interval_join sel valAt 7957153 16384 16384 pairTotal7973537_16384 pairTotal7957153_16384 okpairTotal7973537_16384 okpairTotal7957153_16384
def pairTotal7989921_8192 := qv1929+qv1928
theorem okpairTotal7989921_8192 : querySum sel valAt 7989921 8192=pairTotal7989921_8192 := pair_interval_join sel valAt 7989921 4096 4096 qv1929 qv1928 qc1929 qc1928
def pairTotal7998113_8192 := qv1931+qv1930
theorem okpairTotal7998113_8192 : querySum sel valAt 7998113 8192=pairTotal7998113_8192 := pair_interval_join sel valAt 7998113 4096 4096 qv1931 qv1930 qc1931 qc1930
def pairTotal7989921_16384 := pairTotal7998113_8192+pairTotal7989921_8192
theorem okpairTotal7989921_16384 : querySum sel valAt 7989921 16384=pairTotal7989921_16384 := pair_interval_join sel valAt 7989921 8192 8192 pairTotal7998113_8192 pairTotal7989921_8192 okpairTotal7998113_8192 okpairTotal7989921_8192
def pairTotal8006305_8192 := qv1933+qv1932
theorem okpairTotal8006305_8192 : querySum sel valAt 8006305 8192=pairTotal8006305_8192 := pair_interval_join sel valAt 8006305 4096 4096 qv1933 qv1932 qc1933 qc1932
def pairTotal8014497_8192 := qv1935+qv1934
theorem okpairTotal8014497_8192 : querySum sel valAt 8014497 8192=pairTotal8014497_8192 := pair_interval_join sel valAt 8014497 4096 4096 qv1935 qv1934 qc1935 qc1934
def pairTotal8006305_16384 := pairTotal8014497_8192+pairTotal8006305_8192
theorem okpairTotal8006305_16384 : querySum sel valAt 8006305 16384=pairTotal8006305_16384 := pair_interval_join sel valAt 8006305 8192 8192 pairTotal8014497_8192 pairTotal8006305_8192 okpairTotal8014497_8192 okpairTotal8006305_8192
def pairTotal7989921_32768 := pairTotal8006305_16384+pairTotal7989921_16384
theorem okpairTotal7989921_32768 : querySum sel valAt 7989921 32768=pairTotal7989921_32768 := pair_interval_join sel valAt 7989921 16384 16384 pairTotal8006305_16384 pairTotal7989921_16384 okpairTotal8006305_16384 okpairTotal7989921_16384
def pairTotal7957153_65536 := pairTotal7989921_32768+pairTotal7957153_32768
theorem okpairTotal7957153_65536 : querySum sel valAt 7957153 65536=pairTotal7957153_65536 := pair_interval_join sel valAt 7957153 32768 32768 pairTotal7989921_32768 pairTotal7957153_32768 okpairTotal7989921_32768 okpairTotal7957153_32768
def pairTotal8022689_8192 := qv1937+qv1936
theorem okpairTotal8022689_8192 : querySum sel valAt 8022689 8192=pairTotal8022689_8192 := pair_interval_join sel valAt 8022689 4096 4096 qv1937 qv1936 qc1937 qc1936
def pairTotal8030881_8192 := qv1939+qv1938
theorem okpairTotal8030881_8192 : querySum sel valAt 8030881 8192=pairTotal8030881_8192 := pair_interval_join sel valAt 8030881 4096 4096 qv1939 qv1938 qc1939 qc1938
def pairTotal8022689_16384 := pairTotal8030881_8192+pairTotal8022689_8192
theorem okpairTotal8022689_16384 : querySum sel valAt 8022689 16384=pairTotal8022689_16384 := pair_interval_join sel valAt 8022689 8192 8192 pairTotal8030881_8192 pairTotal8022689_8192 okpairTotal8030881_8192 okpairTotal8022689_8192
def pairTotal8039073_8192 := qv1941+qv1940
theorem okpairTotal8039073_8192 : querySum sel valAt 8039073 8192=pairTotal8039073_8192 := pair_interval_join sel valAt 8039073 4096 4096 qv1941 qv1940 qc1941 qc1940
def pairTotal8047265_8192 := qv1943+qv1942
theorem okpairTotal8047265_8192 : querySum sel valAt 8047265 8192=pairTotal8047265_8192 := pair_interval_join sel valAt 8047265 4096 4096 qv1943 qv1942 qc1943 qc1942
def pairTotal8039073_16384 := pairTotal8047265_8192+pairTotal8039073_8192
theorem okpairTotal8039073_16384 : querySum sel valAt 8039073 16384=pairTotal8039073_16384 := pair_interval_join sel valAt 8039073 8192 8192 pairTotal8047265_8192 pairTotal8039073_8192 okpairTotal8047265_8192 okpairTotal8039073_8192
def pairTotal8022689_32768 := pairTotal8039073_16384+pairTotal8022689_16384
theorem okpairTotal8022689_32768 : querySum sel valAt 8022689 32768=pairTotal8022689_32768 := pair_interval_join sel valAt 8022689 16384 16384 pairTotal8039073_16384 pairTotal8022689_16384 okpairTotal8039073_16384 okpairTotal8022689_16384
def pairTotal8055457_8192 := qv1945+qv1944
theorem okpairTotal8055457_8192 : querySum sel valAt 8055457 8192=pairTotal8055457_8192 := pair_interval_join sel valAt 8055457 4096 4096 qv1945 qv1944 qc1945 qc1944
def pairTotal8063649_8192 := qv1947+qv1946
theorem okpairTotal8063649_8192 : querySum sel valAt 8063649 8192=pairTotal8063649_8192 := pair_interval_join sel valAt 8063649 4096 4096 qv1947 qv1946 qc1947 qc1946
def pairTotal8055457_16384 := pairTotal8063649_8192+pairTotal8055457_8192
theorem okpairTotal8055457_16384 : querySum sel valAt 8055457 16384=pairTotal8055457_16384 := pair_interval_join sel valAt 8055457 8192 8192 pairTotal8063649_8192 pairTotal8055457_8192 okpairTotal8063649_8192 okpairTotal8055457_8192
def pairTotal8071841_8192 := qv1949+qv1948
theorem okpairTotal8071841_8192 : querySum sel valAt 8071841 8192=pairTotal8071841_8192 := pair_interval_join sel valAt 8071841 4096 4096 qv1949 qv1948 qc1949 qc1948
def pairTotal8080033_8192 := qv1951+qv1950
theorem okpairTotal8080033_8192 : querySum sel valAt 8080033 8192=pairTotal8080033_8192 := pair_interval_join sel valAt 8080033 4096 4096 qv1951 qv1950 qc1951 qc1950
def pairTotal8071841_16384 := pairTotal8080033_8192+pairTotal8071841_8192
theorem okpairTotal8071841_16384 : querySum sel valAt 8071841 16384=pairTotal8071841_16384 := pair_interval_join sel valAt 8071841 8192 8192 pairTotal8080033_8192 pairTotal8071841_8192 okpairTotal8080033_8192 okpairTotal8071841_8192
def pairTotal8055457_32768 := pairTotal8071841_16384+pairTotal8055457_16384
theorem okpairTotal8055457_32768 : querySum sel valAt 8055457 32768=pairTotal8055457_32768 := pair_interval_join sel valAt 8055457 16384 16384 pairTotal8071841_16384 pairTotal8055457_16384 okpairTotal8071841_16384 okpairTotal8055457_16384
def pairTotal8022689_65536 := pairTotal8055457_32768+pairTotal8022689_32768
theorem okpairTotal8022689_65536 : querySum sel valAt 8022689 65536=pairTotal8022689_65536 := pair_interval_join sel valAt 8022689 32768 32768 pairTotal8055457_32768 pairTotal8022689_32768 okpairTotal8055457_32768 okpairTotal8022689_32768
def pairTotal7957153_131072 := pairTotal8022689_65536+pairTotal7957153_65536
theorem okpairTotal7957153_131072 : querySum sel valAt 7957153 131072=pairTotal7957153_131072 := pair_interval_join sel valAt 7957153 65536 65536 pairTotal8022689_65536 pairTotal7957153_65536 okpairTotal8022689_65536 okpairTotal7957153_65536
def pairTotal8088225_8192 := qv1953+qv1952
theorem okpairTotal8088225_8192 : querySum sel valAt 8088225 8192=pairTotal8088225_8192 := pair_interval_join sel valAt 8088225 4096 4096 qv1953 qv1952 qc1953 qc1952
def pairTotal8096417_8192 := qv1955+qv1954
theorem okpairTotal8096417_8192 : querySum sel valAt 8096417 8192=pairTotal8096417_8192 := pair_interval_join sel valAt 8096417 4096 4096 qv1955 qv1954 qc1955 qc1954
def pairTotal8088225_16384 := pairTotal8096417_8192+pairTotal8088225_8192
theorem okpairTotal8088225_16384 : querySum sel valAt 8088225 16384=pairTotal8088225_16384 := pair_interval_join sel valAt 8088225 8192 8192 pairTotal8096417_8192 pairTotal8088225_8192 okpairTotal8096417_8192 okpairTotal8088225_8192
def pairTotal8104609_8192 := qv1957+qv1956
theorem okpairTotal8104609_8192 : querySum sel valAt 8104609 8192=pairTotal8104609_8192 := pair_interval_join sel valAt 8104609 4096 4096 qv1957 qv1956 qc1957 qc1956
def pairTotal8112801_8192 := qv1959+qv1958
theorem okpairTotal8112801_8192 : querySum sel valAt 8112801 8192=pairTotal8112801_8192 := pair_interval_join sel valAt 8112801 4096 4096 qv1959 qv1958 qc1959 qc1958
def pairTotal8104609_16384 := pairTotal8112801_8192+pairTotal8104609_8192
theorem okpairTotal8104609_16384 : querySum sel valAt 8104609 16384=pairTotal8104609_16384 := pair_interval_join sel valAt 8104609 8192 8192 pairTotal8112801_8192 pairTotal8104609_8192 okpairTotal8112801_8192 okpairTotal8104609_8192
def pairTotal8088225_32768 := pairTotal8104609_16384+pairTotal8088225_16384
theorem okpairTotal8088225_32768 : querySum sel valAt 8088225 32768=pairTotal8088225_32768 := pair_interval_join sel valAt 8088225 16384 16384 pairTotal8104609_16384 pairTotal8088225_16384 okpairTotal8104609_16384 okpairTotal8088225_16384
def pairTotal8120993_8192 := qv1961+qv1960
theorem okpairTotal8120993_8192 : querySum sel valAt 8120993 8192=pairTotal8120993_8192 := pair_interval_join sel valAt 8120993 4096 4096 qv1961 qv1960 qc1961 qc1960
def pairTotal8129185_8192 := qv1963+qv1962
theorem okpairTotal8129185_8192 : querySum sel valAt 8129185 8192=pairTotal8129185_8192 := pair_interval_join sel valAt 8129185 4096 4096 qv1963 qv1962 qc1963 qc1962
def pairTotal8120993_16384 := pairTotal8129185_8192+pairTotal8120993_8192
theorem okpairTotal8120993_16384 : querySum sel valAt 8120993 16384=pairTotal8120993_16384 := pair_interval_join sel valAt 8120993 8192 8192 pairTotal8129185_8192 pairTotal8120993_8192 okpairTotal8129185_8192 okpairTotal8120993_8192
def pairTotal8137377_8192 := qv1965+qv1964
theorem okpairTotal8137377_8192 : querySum sel valAt 8137377 8192=pairTotal8137377_8192 := pair_interval_join sel valAt 8137377 4096 4096 qv1965 qv1964 qc1965 qc1964
def pairTotal8145569_8192 := qv1967+qv1966
theorem okpairTotal8145569_8192 : querySum sel valAt 8145569 8192=pairTotal8145569_8192 := pair_interval_join sel valAt 8145569 4096 4096 qv1967 qv1966 qc1967 qc1966
def pairTotal8137377_16384 := pairTotal8145569_8192+pairTotal8137377_8192
theorem okpairTotal8137377_16384 : querySum sel valAt 8137377 16384=pairTotal8137377_16384 := pair_interval_join sel valAt 8137377 8192 8192 pairTotal8145569_8192 pairTotal8137377_8192 okpairTotal8145569_8192 okpairTotal8137377_8192
def pairTotal8120993_32768 := pairTotal8137377_16384+pairTotal8120993_16384
theorem okpairTotal8120993_32768 : querySum sel valAt 8120993 32768=pairTotal8120993_32768 := pair_interval_join sel valAt 8120993 16384 16384 pairTotal8137377_16384 pairTotal8120993_16384 okpairTotal8137377_16384 okpairTotal8120993_16384
def pairTotal8088225_65536 := pairTotal8120993_32768+pairTotal8088225_32768
theorem okpairTotal8088225_65536 : querySum sel valAt 8088225 65536=pairTotal8088225_65536 := pair_interval_join sel valAt 8088225 32768 32768 pairTotal8120993_32768 pairTotal8088225_32768 okpairTotal8120993_32768 okpairTotal8088225_32768
def pairTotal8153761_8192 := qv1969+qv1968
theorem okpairTotal8153761_8192 : querySum sel valAt 8153761 8192=pairTotal8153761_8192 := pair_interval_join sel valAt 8153761 4096 4096 qv1969 qv1968 qc1969 qc1968
def pairTotal8161953_8192 := qv1971+qv1970
theorem okpairTotal8161953_8192 : querySum sel valAt 8161953 8192=pairTotal8161953_8192 := pair_interval_join sel valAt 8161953 4096 4096 qv1971 qv1970 qc1971 qc1970
def pairTotal8153761_16384 := pairTotal8161953_8192+pairTotal8153761_8192
theorem okpairTotal8153761_16384 : querySum sel valAt 8153761 16384=pairTotal8153761_16384 := pair_interval_join sel valAt 8153761 8192 8192 pairTotal8161953_8192 pairTotal8153761_8192 okpairTotal8161953_8192 okpairTotal8153761_8192
def pairTotal8170145_8192 := qv1973+qv1972
theorem okpairTotal8170145_8192 : querySum sel valAt 8170145 8192=pairTotal8170145_8192 := pair_interval_join sel valAt 8170145 4096 4096 qv1973 qv1972 qc1973 qc1972
def pairTotal8178337_8192 := qv1975+qv1974
theorem okpairTotal8178337_8192 : querySum sel valAt 8178337 8192=pairTotal8178337_8192 := pair_interval_join sel valAt 8178337 4096 4096 qv1975 qv1974 qc1975 qc1974
def pairTotal8170145_16384 := pairTotal8178337_8192+pairTotal8170145_8192
theorem okpairTotal8170145_16384 : querySum sel valAt 8170145 16384=pairTotal8170145_16384 := pair_interval_join sel valAt 8170145 8192 8192 pairTotal8178337_8192 pairTotal8170145_8192 okpairTotal8178337_8192 okpairTotal8170145_8192
def pairTotal8153761_32768 := pairTotal8170145_16384+pairTotal8153761_16384
theorem okpairTotal8153761_32768 : querySum sel valAt 8153761 32768=pairTotal8153761_32768 := pair_interval_join sel valAt 8153761 16384 16384 pairTotal8170145_16384 pairTotal8153761_16384 okpairTotal8170145_16384 okpairTotal8153761_16384
def pairTotal8186529_8192 := qv1977+qv1976
theorem okpairTotal8186529_8192 : querySum sel valAt 8186529 8192=pairTotal8186529_8192 := pair_interval_join sel valAt 8186529 4096 4096 qv1977 qv1976 qc1977 qc1976
def pairTotal8194721_8192 := qv1979+qv1978
theorem okpairTotal8194721_8192 : querySum sel valAt 8194721 8192=pairTotal8194721_8192 := pair_interval_join sel valAt 8194721 4096 4096 qv1979 qv1978 qc1979 qc1978
def pairTotal8186529_16384 := pairTotal8194721_8192+pairTotal8186529_8192
theorem okpairTotal8186529_16384 : querySum sel valAt 8186529 16384=pairTotal8186529_16384 := pair_interval_join sel valAt 8186529 8192 8192 pairTotal8194721_8192 pairTotal8186529_8192 okpairTotal8194721_8192 okpairTotal8186529_8192
def pairTotal8202913_8192 := qv1981+qv1980
theorem okpairTotal8202913_8192 : querySum sel valAt 8202913 8192=pairTotal8202913_8192 := pair_interval_join sel valAt 8202913 4096 4096 qv1981 qv1980 qc1981 qc1980
def pairTotal8211105_8192 := qv1983+qv1982
theorem okpairTotal8211105_8192 : querySum sel valAt 8211105 8192=pairTotal8211105_8192 := pair_interval_join sel valAt 8211105 4096 4096 qv1983 qv1982 qc1983 qc1982
def pairTotal8202913_16384 := pairTotal8211105_8192+pairTotal8202913_8192
theorem okpairTotal8202913_16384 : querySum sel valAt 8202913 16384=pairTotal8202913_16384 := pair_interval_join sel valAt 8202913 8192 8192 pairTotal8211105_8192 pairTotal8202913_8192 okpairTotal8211105_8192 okpairTotal8202913_8192
def pairTotal8186529_32768 := pairTotal8202913_16384+pairTotal8186529_16384
theorem okpairTotal8186529_32768 : querySum sel valAt 8186529 32768=pairTotal8186529_32768 := pair_interval_join sel valAt 8186529 16384 16384 pairTotal8202913_16384 pairTotal8186529_16384 okpairTotal8202913_16384 okpairTotal8186529_16384
def pairTotal8153761_65536 := pairTotal8186529_32768+pairTotal8153761_32768
theorem okpairTotal8153761_65536 : querySum sel valAt 8153761 65536=pairTotal8153761_65536 := pair_interval_join sel valAt 8153761 32768 32768 pairTotal8186529_32768 pairTotal8153761_32768 okpairTotal8186529_32768 okpairTotal8153761_32768
def pairTotal8088225_131072 := pairTotal8153761_65536+pairTotal8088225_65536
theorem okpairTotal8088225_131072 : querySum sel valAt 8088225 131072=pairTotal8088225_131072 := pair_interval_join sel valAt 8088225 65536 65536 pairTotal8153761_65536 pairTotal8088225_65536 okpairTotal8153761_65536 okpairTotal8088225_65536
def pairTotal7957153_262144 := pairTotal8088225_131072+pairTotal7957153_131072
theorem okpairTotal7957153_262144 : querySum sel valAt 7957153 262144=pairTotal7957153_262144 := pair_interval_join sel valAt 7957153 131072 131072 pairTotal8088225_131072 pairTotal7957153_131072 okpairTotal8088225_131072 okpairTotal7957153_131072
def pairTotal8219297_8192 := qv1985+qv1984
theorem okpairTotal8219297_8192 : querySum sel valAt 8219297 8192=pairTotal8219297_8192 := pair_interval_join sel valAt 8219297 4096 4096 qv1985 qv1984 qc1985 qc1984
def pairTotal8227489_8192 := qv1987+qv1986
theorem okpairTotal8227489_8192 : querySum sel valAt 8227489 8192=pairTotal8227489_8192 := pair_interval_join sel valAt 8227489 4096 4096 qv1987 qv1986 qc1987 qc1986
def pairTotal8219297_16384 := pairTotal8227489_8192+pairTotal8219297_8192
theorem okpairTotal8219297_16384 : querySum sel valAt 8219297 16384=pairTotal8219297_16384 := pair_interval_join sel valAt 8219297 8192 8192 pairTotal8227489_8192 pairTotal8219297_8192 okpairTotal8227489_8192 okpairTotal8219297_8192
def pairTotal8235681_8192 := qv1989+qv1988
theorem okpairTotal8235681_8192 : querySum sel valAt 8235681 8192=pairTotal8235681_8192 := pair_interval_join sel valAt 8235681 4096 4096 qv1989 qv1988 qc1989 qc1988
def pairTotal8243873_8192 := qv1991+qv1990
theorem okpairTotal8243873_8192 : querySum sel valAt 8243873 8192=pairTotal8243873_8192 := pair_interval_join sel valAt 8243873 4096 4096 qv1991 qv1990 qc1991 qc1990
def pairTotal8235681_16384 := pairTotal8243873_8192+pairTotal8235681_8192
theorem okpairTotal8235681_16384 : querySum sel valAt 8235681 16384=pairTotal8235681_16384 := pair_interval_join sel valAt 8235681 8192 8192 pairTotal8243873_8192 pairTotal8235681_8192 okpairTotal8243873_8192 okpairTotal8235681_8192
def pairTotal8219297_32768 := pairTotal8235681_16384+pairTotal8219297_16384
theorem okpairTotal8219297_32768 : querySum sel valAt 8219297 32768=pairTotal8219297_32768 := pair_interval_join sel valAt 8219297 16384 16384 pairTotal8235681_16384 pairTotal8219297_16384 okpairTotal8235681_16384 okpairTotal8219297_16384
def pairTotal8252065_8192 := qv1993+qv1992
theorem okpairTotal8252065_8192 : querySum sel valAt 8252065 8192=pairTotal8252065_8192 := pair_interval_join sel valAt 8252065 4096 4096 qv1993 qv1992 qc1993 qc1992
def pairTotal8260257_8192 := qv1995+qv1994
theorem okpairTotal8260257_8192 : querySum sel valAt 8260257 8192=pairTotal8260257_8192 := pair_interval_join sel valAt 8260257 4096 4096 qv1995 qv1994 qc1995 qc1994
def pairTotal8252065_16384 := pairTotal8260257_8192+pairTotal8252065_8192
theorem okpairTotal8252065_16384 : querySum sel valAt 8252065 16384=pairTotal8252065_16384 := pair_interval_join sel valAt 8252065 8192 8192 pairTotal8260257_8192 pairTotal8252065_8192 okpairTotal8260257_8192 okpairTotal8252065_8192
def pairTotal8268449_8192 := qv1997+qv1996
theorem okpairTotal8268449_8192 : querySum sel valAt 8268449 8192=pairTotal8268449_8192 := pair_interval_join sel valAt 8268449 4096 4096 qv1997 qv1996 qc1997 qc1996
def pairTotal8276641_8192 := qv1999+qv1998
theorem okpairTotal8276641_8192 : querySum sel valAt 8276641 8192=pairTotal8276641_8192 := pair_interval_join sel valAt 8276641 4096 4096 qv1999 qv1998 qc1999 qc1998
def pairTotal8268449_16384 := pairTotal8276641_8192+pairTotal8268449_8192
theorem okpairTotal8268449_16384 : querySum sel valAt 8268449 16384=pairTotal8268449_16384 := pair_interval_join sel valAt 8268449 8192 8192 pairTotal8276641_8192 pairTotal8268449_8192 okpairTotal8276641_8192 okpairTotal8268449_8192
def pairTotal8252065_32768 := pairTotal8268449_16384+pairTotal8252065_16384
theorem okpairTotal8252065_32768 : querySum sel valAt 8252065 32768=pairTotal8252065_32768 := pair_interval_join sel valAt 8252065 16384 16384 pairTotal8268449_16384 pairTotal8252065_16384 okpairTotal8268449_16384 okpairTotal8252065_16384
def pairTotal8219297_65536 := pairTotal8252065_32768+pairTotal8219297_32768
theorem okpairTotal8219297_65536 : querySum sel valAt 8219297 65536=pairTotal8219297_65536 := pair_interval_join sel valAt 8219297 32768 32768 pairTotal8252065_32768 pairTotal8219297_32768 okpairTotal8252065_32768 okpairTotal8219297_32768
def pairTotal8284833_8192 := qv2001+qv2000
theorem okpairTotal8284833_8192 : querySum sel valAt 8284833 8192=pairTotal8284833_8192 := pair_interval_join sel valAt 8284833 4096 4096 qv2001 qv2000 qc2001 qc2000
def pairTotal8293025_8192 := qv2003+qv2002
theorem okpairTotal8293025_8192 : querySum sel valAt 8293025 8192=pairTotal8293025_8192 := pair_interval_join sel valAt 8293025 4096 4096 qv2003 qv2002 qc2003 qc2002
def pairTotal8284833_16384 := pairTotal8293025_8192+pairTotal8284833_8192
theorem okpairTotal8284833_16384 : querySum sel valAt 8284833 16384=pairTotal8284833_16384 := pair_interval_join sel valAt 8284833 8192 8192 pairTotal8293025_8192 pairTotal8284833_8192 okpairTotal8293025_8192 okpairTotal8284833_8192
def pairTotal8301217_8192 := qv2005+qv2004
theorem okpairTotal8301217_8192 : querySum sel valAt 8301217 8192=pairTotal8301217_8192 := pair_interval_join sel valAt 8301217 4096 4096 qv2005 qv2004 qc2005 qc2004
def pairTotal8309409_8192 := qv2007+qv2006
theorem okpairTotal8309409_8192 : querySum sel valAt 8309409 8192=pairTotal8309409_8192 := pair_interval_join sel valAt 8309409 4096 4096 qv2007 qv2006 qc2007 qc2006
def pairTotal8301217_16384 := pairTotal8309409_8192+pairTotal8301217_8192
theorem okpairTotal8301217_16384 : querySum sel valAt 8301217 16384=pairTotal8301217_16384 := pair_interval_join sel valAt 8301217 8192 8192 pairTotal8309409_8192 pairTotal8301217_8192 okpairTotal8309409_8192 okpairTotal8301217_8192
def pairTotal8284833_32768 := pairTotal8301217_16384+pairTotal8284833_16384
theorem okpairTotal8284833_32768 : querySum sel valAt 8284833 32768=pairTotal8284833_32768 := pair_interval_join sel valAt 8284833 16384 16384 pairTotal8301217_16384 pairTotal8284833_16384 okpairTotal8301217_16384 okpairTotal8284833_16384
def pairTotal8317601_8192 := qv2009+qv2008
theorem okpairTotal8317601_8192 : querySum sel valAt 8317601 8192=pairTotal8317601_8192 := pair_interval_join sel valAt 8317601 4096 4096 qv2009 qv2008 qc2009 qc2008
def pairTotal8325793_8192 := qv2011+qv2010
theorem okpairTotal8325793_8192 : querySum sel valAt 8325793 8192=pairTotal8325793_8192 := pair_interval_join sel valAt 8325793 4096 4096 qv2011 qv2010 qc2011 qc2010
def pairTotal8317601_16384 := pairTotal8325793_8192+pairTotal8317601_8192
theorem okpairTotal8317601_16384 : querySum sel valAt 8317601 16384=pairTotal8317601_16384 := pair_interval_join sel valAt 8317601 8192 8192 pairTotal8325793_8192 pairTotal8317601_8192 okpairTotal8325793_8192 okpairTotal8317601_8192
def pairTotal8333985_8192 := qv2013+qv2012
theorem okpairTotal8333985_8192 : querySum sel valAt 8333985 8192=pairTotal8333985_8192 := pair_interval_join sel valAt 8333985 4096 4096 qv2013 qv2012 qc2013 qc2012
def pairTotal8342177_8192 := qv2015+qv2014
theorem okpairTotal8342177_8192 : querySum sel valAt 8342177 8192=pairTotal8342177_8192 := pair_interval_join sel valAt 8342177 4096 4096 qv2015 qv2014 qc2015 qc2014
def pairTotal8333985_16384 := pairTotal8342177_8192+pairTotal8333985_8192
theorem okpairTotal8333985_16384 : querySum sel valAt 8333985 16384=pairTotal8333985_16384 := pair_interval_join sel valAt 8333985 8192 8192 pairTotal8342177_8192 pairTotal8333985_8192 okpairTotal8342177_8192 okpairTotal8333985_8192
def pairTotal8317601_32768 := pairTotal8333985_16384+pairTotal8317601_16384
theorem okpairTotal8317601_32768 : querySum sel valAt 8317601 32768=pairTotal8317601_32768 := pair_interval_join sel valAt 8317601 16384 16384 pairTotal8333985_16384 pairTotal8317601_16384 okpairTotal8333985_16384 okpairTotal8317601_16384
def pairTotal8284833_65536 := pairTotal8317601_32768+pairTotal8284833_32768
theorem okpairTotal8284833_65536 : querySum sel valAt 8284833 65536=pairTotal8284833_65536 := pair_interval_join sel valAt 8284833 32768 32768 pairTotal8317601_32768 pairTotal8284833_32768 okpairTotal8317601_32768 okpairTotal8284833_32768
def pairTotal8219297_131072 := pairTotal8284833_65536+pairTotal8219297_65536
theorem okpairTotal8219297_131072 : querySum sel valAt 8219297 131072=pairTotal8219297_131072 := pair_interval_join sel valAt 8219297 65536 65536 pairTotal8284833_65536 pairTotal8219297_65536 okpairTotal8284833_65536 okpairTotal8219297_65536
def pairTotal8350369_8192 := qv2017+qv2016
theorem okpairTotal8350369_8192 : querySum sel valAt 8350369 8192=pairTotal8350369_8192 := pair_interval_join sel valAt 8350369 4096 4096 qv2017 qv2016 qc2017 qc2016
def pairTotal8358561_8192 := qv2019+qv2018
theorem okpairTotal8358561_8192 : querySum sel valAt 8358561 8192=pairTotal8358561_8192 := pair_interval_join sel valAt 8358561 4096 4096 qv2019 qv2018 qc2019 qc2018
def pairTotal8350369_16384 := pairTotal8358561_8192+pairTotal8350369_8192
theorem okpairTotal8350369_16384 : querySum sel valAt 8350369 16384=pairTotal8350369_16384 := pair_interval_join sel valAt 8350369 8192 8192 pairTotal8358561_8192 pairTotal8350369_8192 okpairTotal8358561_8192 okpairTotal8350369_8192
def pairTotal8366753_8192 := qv2021+qv2020
theorem okpairTotal8366753_8192 : querySum sel valAt 8366753 8192=pairTotal8366753_8192 := pair_interval_join sel valAt 8366753 4096 4096 qv2021 qv2020 qc2021 qc2020
def pairTotal8374945_8192 := qv2023+qv2022
theorem okpairTotal8374945_8192 : querySum sel valAt 8374945 8192=pairTotal8374945_8192 := pair_interval_join sel valAt 8374945 4096 4096 qv2023 qv2022 qc2023 qc2022
def pairTotal8366753_16384 := pairTotal8374945_8192+pairTotal8366753_8192
theorem okpairTotal8366753_16384 : querySum sel valAt 8366753 16384=pairTotal8366753_16384 := pair_interval_join sel valAt 8366753 8192 8192 pairTotal8374945_8192 pairTotal8366753_8192 okpairTotal8374945_8192 okpairTotal8366753_8192
def pairTotal8350369_32768 := pairTotal8366753_16384+pairTotal8350369_16384
theorem okpairTotal8350369_32768 : querySum sel valAt 8350369 32768=pairTotal8350369_32768 := pair_interval_join sel valAt 8350369 16384 16384 pairTotal8366753_16384 pairTotal8350369_16384 okpairTotal8366753_16384 okpairTotal8350369_16384
def pairTotal8383137_8192 := qv2025+qv2024
theorem okpairTotal8383137_8192 : querySum sel valAt 8383137 8192=pairTotal8383137_8192 := pair_interval_join sel valAt 8383137 4096 4096 qv2025 qv2024 qc2025 qc2024
def pairTotal8391329_8192 := qv2027+qv2026
theorem okpairTotal8391329_8192 : querySum sel valAt 8391329 8192=pairTotal8391329_8192 := pair_interval_join sel valAt 8391329 4096 4096 qv2027 qv2026 qc2027 qc2026
def pairTotal8383137_16384 := pairTotal8391329_8192+pairTotal8383137_8192
theorem okpairTotal8383137_16384 : querySum sel valAt 8383137 16384=pairTotal8383137_16384 := pair_interval_join sel valAt 8383137 8192 8192 pairTotal8391329_8192 pairTotal8383137_8192 okpairTotal8391329_8192 okpairTotal8383137_8192
def pairTotal8399521_8192 := qv2029+qv2028
theorem okpairTotal8399521_8192 : querySum sel valAt 8399521 8192=pairTotal8399521_8192 := pair_interval_join sel valAt 8399521 4096 4096 qv2029 qv2028 qc2029 qc2028
def pairTotal8407713_8192 := qv2031+qv2030
theorem okpairTotal8407713_8192 : querySum sel valAt 8407713 8192=pairTotal8407713_8192 := pair_interval_join sel valAt 8407713 4096 4096 qv2031 qv2030 qc2031 qc2030
def pairTotal8399521_16384 := pairTotal8407713_8192+pairTotal8399521_8192
theorem okpairTotal8399521_16384 : querySum sel valAt 8399521 16384=pairTotal8399521_16384 := pair_interval_join sel valAt 8399521 8192 8192 pairTotal8407713_8192 pairTotal8399521_8192 okpairTotal8407713_8192 okpairTotal8399521_8192
def pairTotal8383137_32768 := pairTotal8399521_16384+pairTotal8383137_16384
theorem okpairTotal8383137_32768 : querySum sel valAt 8383137 32768=pairTotal8383137_32768 := pair_interval_join sel valAt 8383137 16384 16384 pairTotal8399521_16384 pairTotal8383137_16384 okpairTotal8399521_16384 okpairTotal8383137_16384
def pairTotal8350369_65536 := pairTotal8383137_32768+pairTotal8350369_32768
theorem okpairTotal8350369_65536 : querySum sel valAt 8350369 65536=pairTotal8350369_65536 := pair_interval_join sel valAt 8350369 32768 32768 pairTotal8383137_32768 pairTotal8350369_32768 okpairTotal8383137_32768 okpairTotal8350369_32768
def pairTotal8415905_8192 := qv2033+qv2032
theorem okpairTotal8415905_8192 : querySum sel valAt 8415905 8192=pairTotal8415905_8192 := pair_interval_join sel valAt 8415905 4096 4096 qv2033 qv2032 qc2033 qc2032
def pairTotal8424097_8192 := qv2035+qv2034
theorem okpairTotal8424097_8192 : querySum sel valAt 8424097 8192=pairTotal8424097_8192 := pair_interval_join sel valAt 8424097 4096 4096 qv2035 qv2034 qc2035 qc2034
def pairTotal8415905_16384 := pairTotal8424097_8192+pairTotal8415905_8192
theorem okpairTotal8415905_16384 : querySum sel valAt 8415905 16384=pairTotal8415905_16384 := pair_interval_join sel valAt 8415905 8192 8192 pairTotal8424097_8192 pairTotal8415905_8192 okpairTotal8424097_8192 okpairTotal8415905_8192
def pairTotal8432289_8192 := qv2037+qv2036
theorem okpairTotal8432289_8192 : querySum sel valAt 8432289 8192=pairTotal8432289_8192 := pair_interval_join sel valAt 8432289 4096 4096 qv2037 qv2036 qc2037 qc2036
def pairTotal8440481_8192 := qv2039+qv2038
theorem okpairTotal8440481_8192 : querySum sel valAt 8440481 8192=pairTotal8440481_8192 := pair_interval_join sel valAt 8440481 4096 4096 qv2039 qv2038 qc2039 qc2038
def pairTotal8432289_16384 := pairTotal8440481_8192+pairTotal8432289_8192
theorem okpairTotal8432289_16384 : querySum sel valAt 8432289 16384=pairTotal8432289_16384 := pair_interval_join sel valAt 8432289 8192 8192 pairTotal8440481_8192 pairTotal8432289_8192 okpairTotal8440481_8192 okpairTotal8432289_8192
def pairTotal8415905_32768 := pairTotal8432289_16384+pairTotal8415905_16384
theorem okpairTotal8415905_32768 : querySum sel valAt 8415905 32768=pairTotal8415905_32768 := pair_interval_join sel valAt 8415905 16384 16384 pairTotal8432289_16384 pairTotal8415905_16384 okpairTotal8432289_16384 okpairTotal8415905_16384
def pairTotal8448673_8192 := qv2041+qv2040
theorem okpairTotal8448673_8192 : querySum sel valAt 8448673 8192=pairTotal8448673_8192 := pair_interval_join sel valAt 8448673 4096 4096 qv2041 qv2040 qc2041 qc2040
def pairTotal8456865_8192 := qv2043+qv2042
theorem okpairTotal8456865_8192 : querySum sel valAt 8456865 8192=pairTotal8456865_8192 := pair_interval_join sel valAt 8456865 4096 4096 qv2043 qv2042 qc2043 qc2042
def pairTotal8448673_16384 := pairTotal8456865_8192+pairTotal8448673_8192
theorem okpairTotal8448673_16384 : querySum sel valAt 8448673 16384=pairTotal8448673_16384 := pair_interval_join sel valAt 8448673 8192 8192 pairTotal8456865_8192 pairTotal8448673_8192 okpairTotal8456865_8192 okpairTotal8448673_8192
def pairTotal8465057_8192 := qv2045+qv2044
theorem okpairTotal8465057_8192 : querySum sel valAt 8465057 8192=pairTotal8465057_8192 := pair_interval_join sel valAt 8465057 4096 4096 qv2045 qv2044 qc2045 qc2044
def pairTotal8473249_8192 := qv2047+qv2046
theorem okpairTotal8473249_8192 : querySum sel valAt 8473249 8192=pairTotal8473249_8192 := pair_interval_join sel valAt 8473249 4096 4096 qv2047 qv2046 qc2047 qc2046
def pairTotal8465057_16384 := pairTotal8473249_8192+pairTotal8465057_8192
theorem okpairTotal8465057_16384 : querySum sel valAt 8465057 16384=pairTotal8465057_16384 := pair_interval_join sel valAt 8465057 8192 8192 pairTotal8473249_8192 pairTotal8465057_8192 okpairTotal8473249_8192 okpairTotal8465057_8192
def pairTotal8448673_32768 := pairTotal8465057_16384+pairTotal8448673_16384
theorem okpairTotal8448673_32768 : querySum sel valAt 8448673 32768=pairTotal8448673_32768 := pair_interval_join sel valAt 8448673 16384 16384 pairTotal8465057_16384 pairTotal8448673_16384 okpairTotal8465057_16384 okpairTotal8448673_16384
def pairTotal8415905_65536 := pairTotal8448673_32768+pairTotal8415905_32768
theorem okpairTotal8415905_65536 : querySum sel valAt 8415905 65536=pairTotal8415905_65536 := pair_interval_join sel valAt 8415905 32768 32768 pairTotal8448673_32768 pairTotal8415905_32768 okpairTotal8448673_32768 okpairTotal8415905_32768
def pairTotal8350369_131072 := pairTotal8415905_65536+pairTotal8350369_65536
theorem okpairTotal8350369_131072 : querySum sel valAt 8350369 131072=pairTotal8350369_131072 := pair_interval_join sel valAt 8350369 65536 65536 pairTotal8415905_65536 pairTotal8350369_65536 okpairTotal8415905_65536 okpairTotal8350369_65536
def pairTotal8219297_262144 := pairTotal8350369_131072+pairTotal8219297_131072
theorem okpairTotal8219297_262144 : querySum sel valAt 8219297 262144=pairTotal8219297_262144 := pair_interval_join sel valAt 8219297 131072 131072 pairTotal8350369_131072 pairTotal8219297_131072 okpairTotal8350369_131072 okpairTotal8219297_131072
def pairTotal7957153_524288 := pairTotal8219297_262144+pairTotal7957153_262144
theorem okpairTotal7957153_524288 : querySum sel valAt 7957153 524288=pairTotal7957153_524288 := pair_interval_join sel valAt 7957153 262144 262144 pairTotal8219297_262144 pairTotal7957153_262144 okpairTotal8219297_262144 okpairTotal7957153_262144
end FiroozCount.WordCert14
