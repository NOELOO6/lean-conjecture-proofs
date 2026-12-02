import PairGroups
import Word14Q256
import Word14Q257
import Word14Q258
import Word14Q259
import Word14Q260
import Word14Q261
import Word14Q262
import Word14Q263
import Word14Q264
import Word14Q265
import Word14Q266
import Word14Q267
import Word14Q268
import Word14Q269
import Word14Q270
import Word14Q271
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal8481441_8192 := qv2049+qv2048
theorem okpairTotal8481441_8192 : querySum sel valAt 8481441 8192=pairTotal8481441_8192 := pair_interval_join sel valAt 8481441 4096 4096 qv2049 qv2048 qc2049 qc2048
def pairTotal8489633_8192 := qv2051+qv2050
theorem okpairTotal8489633_8192 : querySum sel valAt 8489633 8192=pairTotal8489633_8192 := pair_interval_join sel valAt 8489633 4096 4096 qv2051 qv2050 qc2051 qc2050
def pairTotal8481441_16384 := pairTotal8489633_8192+pairTotal8481441_8192
theorem okpairTotal8481441_16384 : querySum sel valAt 8481441 16384=pairTotal8481441_16384 := pair_interval_join sel valAt 8481441 8192 8192 pairTotal8489633_8192 pairTotal8481441_8192 okpairTotal8489633_8192 okpairTotal8481441_8192
def pairTotal8497825_8192 := qv2053+qv2052
theorem okpairTotal8497825_8192 : querySum sel valAt 8497825 8192=pairTotal8497825_8192 := pair_interval_join sel valAt 8497825 4096 4096 qv2053 qv2052 qc2053 qc2052
def pairTotal8506017_8192 := qv2055+qv2054
theorem okpairTotal8506017_8192 : querySum sel valAt 8506017 8192=pairTotal8506017_8192 := pair_interval_join sel valAt 8506017 4096 4096 qv2055 qv2054 qc2055 qc2054
def pairTotal8497825_16384 := pairTotal8506017_8192+pairTotal8497825_8192
theorem okpairTotal8497825_16384 : querySum sel valAt 8497825 16384=pairTotal8497825_16384 := pair_interval_join sel valAt 8497825 8192 8192 pairTotal8506017_8192 pairTotal8497825_8192 okpairTotal8506017_8192 okpairTotal8497825_8192
def pairTotal8481441_32768 := pairTotal8497825_16384+pairTotal8481441_16384
theorem okpairTotal8481441_32768 : querySum sel valAt 8481441 32768=pairTotal8481441_32768 := pair_interval_join sel valAt 8481441 16384 16384 pairTotal8497825_16384 pairTotal8481441_16384 okpairTotal8497825_16384 okpairTotal8481441_16384
def pairTotal8514209_8192 := qv2057+qv2056
theorem okpairTotal8514209_8192 : querySum sel valAt 8514209 8192=pairTotal8514209_8192 := pair_interval_join sel valAt 8514209 4096 4096 qv2057 qv2056 qc2057 qc2056
def pairTotal8522401_8192 := qv2059+qv2058
theorem okpairTotal8522401_8192 : querySum sel valAt 8522401 8192=pairTotal8522401_8192 := pair_interval_join sel valAt 8522401 4096 4096 qv2059 qv2058 qc2059 qc2058
def pairTotal8514209_16384 := pairTotal8522401_8192+pairTotal8514209_8192
theorem okpairTotal8514209_16384 : querySum sel valAt 8514209 16384=pairTotal8514209_16384 := pair_interval_join sel valAt 8514209 8192 8192 pairTotal8522401_8192 pairTotal8514209_8192 okpairTotal8522401_8192 okpairTotal8514209_8192
def pairTotal8530593_8192 := qv2061+qv2060
theorem okpairTotal8530593_8192 : querySum sel valAt 8530593 8192=pairTotal8530593_8192 := pair_interval_join sel valAt 8530593 4096 4096 qv2061 qv2060 qc2061 qc2060
def pairTotal8538785_8192 := qv2063+qv2062
theorem okpairTotal8538785_8192 : querySum sel valAt 8538785 8192=pairTotal8538785_8192 := pair_interval_join sel valAt 8538785 4096 4096 qv2063 qv2062 qc2063 qc2062
def pairTotal8530593_16384 := pairTotal8538785_8192+pairTotal8530593_8192
theorem okpairTotal8530593_16384 : querySum sel valAt 8530593 16384=pairTotal8530593_16384 := pair_interval_join sel valAt 8530593 8192 8192 pairTotal8538785_8192 pairTotal8530593_8192 okpairTotal8538785_8192 okpairTotal8530593_8192
def pairTotal8514209_32768 := pairTotal8530593_16384+pairTotal8514209_16384
theorem okpairTotal8514209_32768 : querySum sel valAt 8514209 32768=pairTotal8514209_32768 := pair_interval_join sel valAt 8514209 16384 16384 pairTotal8530593_16384 pairTotal8514209_16384 okpairTotal8530593_16384 okpairTotal8514209_16384
def pairTotal8481441_65536 := pairTotal8514209_32768+pairTotal8481441_32768
theorem okpairTotal8481441_65536 : querySum sel valAt 8481441 65536=pairTotal8481441_65536 := pair_interval_join sel valAt 8481441 32768 32768 pairTotal8514209_32768 pairTotal8481441_32768 okpairTotal8514209_32768 okpairTotal8481441_32768
def pairTotal8546977_8192 := qv2065+qv2064
theorem okpairTotal8546977_8192 : querySum sel valAt 8546977 8192=pairTotal8546977_8192 := pair_interval_join sel valAt 8546977 4096 4096 qv2065 qv2064 qc2065 qc2064
def pairTotal8555169_8192 := qv2067+qv2066
theorem okpairTotal8555169_8192 : querySum sel valAt 8555169 8192=pairTotal8555169_8192 := pair_interval_join sel valAt 8555169 4096 4096 qv2067 qv2066 qc2067 qc2066
def pairTotal8546977_16384 := pairTotal8555169_8192+pairTotal8546977_8192
theorem okpairTotal8546977_16384 : querySum sel valAt 8546977 16384=pairTotal8546977_16384 := pair_interval_join sel valAt 8546977 8192 8192 pairTotal8555169_8192 pairTotal8546977_8192 okpairTotal8555169_8192 okpairTotal8546977_8192
def pairTotal8563361_8192 := qv2069+qv2068
theorem okpairTotal8563361_8192 : querySum sel valAt 8563361 8192=pairTotal8563361_8192 := pair_interval_join sel valAt 8563361 4096 4096 qv2069 qv2068 qc2069 qc2068
def pairTotal8571553_8192 := qv2071+qv2070
theorem okpairTotal8571553_8192 : querySum sel valAt 8571553 8192=pairTotal8571553_8192 := pair_interval_join sel valAt 8571553 4096 4096 qv2071 qv2070 qc2071 qc2070
def pairTotal8563361_16384 := pairTotal8571553_8192+pairTotal8563361_8192
theorem okpairTotal8563361_16384 : querySum sel valAt 8563361 16384=pairTotal8563361_16384 := pair_interval_join sel valAt 8563361 8192 8192 pairTotal8571553_8192 pairTotal8563361_8192 okpairTotal8571553_8192 okpairTotal8563361_8192
def pairTotal8546977_32768 := pairTotal8563361_16384+pairTotal8546977_16384
theorem okpairTotal8546977_32768 : querySum sel valAt 8546977 32768=pairTotal8546977_32768 := pair_interval_join sel valAt 8546977 16384 16384 pairTotal8563361_16384 pairTotal8546977_16384 okpairTotal8563361_16384 okpairTotal8546977_16384
def pairTotal8579745_8192 := qv2073+qv2072
theorem okpairTotal8579745_8192 : querySum sel valAt 8579745 8192=pairTotal8579745_8192 := pair_interval_join sel valAt 8579745 4096 4096 qv2073 qv2072 qc2073 qc2072
def pairTotal8587937_8192 := qv2075+qv2074
theorem okpairTotal8587937_8192 : querySum sel valAt 8587937 8192=pairTotal8587937_8192 := pair_interval_join sel valAt 8587937 4096 4096 qv2075 qv2074 qc2075 qc2074
def pairTotal8579745_16384 := pairTotal8587937_8192+pairTotal8579745_8192
theorem okpairTotal8579745_16384 : querySum sel valAt 8579745 16384=pairTotal8579745_16384 := pair_interval_join sel valAt 8579745 8192 8192 pairTotal8587937_8192 pairTotal8579745_8192 okpairTotal8587937_8192 okpairTotal8579745_8192
def pairTotal8596129_8192 := qv2077+qv2076
theorem okpairTotal8596129_8192 : querySum sel valAt 8596129 8192=pairTotal8596129_8192 := pair_interval_join sel valAt 8596129 4096 4096 qv2077 qv2076 qc2077 qc2076
def pairTotal8604321_8192 := qv2079+qv2078
theorem okpairTotal8604321_8192 : querySum sel valAt 8604321 8192=pairTotal8604321_8192 := pair_interval_join sel valAt 8604321 4096 4096 qv2079 qv2078 qc2079 qc2078
def pairTotal8596129_16384 := pairTotal8604321_8192+pairTotal8596129_8192
theorem okpairTotal8596129_16384 : querySum sel valAt 8596129 16384=pairTotal8596129_16384 := pair_interval_join sel valAt 8596129 8192 8192 pairTotal8604321_8192 pairTotal8596129_8192 okpairTotal8604321_8192 okpairTotal8596129_8192
def pairTotal8579745_32768 := pairTotal8596129_16384+pairTotal8579745_16384
theorem okpairTotal8579745_32768 : querySum sel valAt 8579745 32768=pairTotal8579745_32768 := pair_interval_join sel valAt 8579745 16384 16384 pairTotal8596129_16384 pairTotal8579745_16384 okpairTotal8596129_16384 okpairTotal8579745_16384
def pairTotal8546977_65536 := pairTotal8579745_32768+pairTotal8546977_32768
theorem okpairTotal8546977_65536 : querySum sel valAt 8546977 65536=pairTotal8546977_65536 := pair_interval_join sel valAt 8546977 32768 32768 pairTotal8579745_32768 pairTotal8546977_32768 okpairTotal8579745_32768 okpairTotal8546977_32768
def pairTotal8481441_131072 := pairTotal8546977_65536+pairTotal8481441_65536
theorem okpairTotal8481441_131072 : querySum sel valAt 8481441 131072=pairTotal8481441_131072 := pair_interval_join sel valAt 8481441 65536 65536 pairTotal8546977_65536 pairTotal8481441_65536 okpairTotal8546977_65536 okpairTotal8481441_65536
def pairTotal8612513_8192 := qv2081+qv2080
theorem okpairTotal8612513_8192 : querySum sel valAt 8612513 8192=pairTotal8612513_8192 := pair_interval_join sel valAt 8612513 4096 4096 qv2081 qv2080 qc2081 qc2080
def pairTotal8620705_8192 := qv2083+qv2082
theorem okpairTotal8620705_8192 : querySum sel valAt 8620705 8192=pairTotal8620705_8192 := pair_interval_join sel valAt 8620705 4096 4096 qv2083 qv2082 qc2083 qc2082
def pairTotal8612513_16384 := pairTotal8620705_8192+pairTotal8612513_8192
theorem okpairTotal8612513_16384 : querySum sel valAt 8612513 16384=pairTotal8612513_16384 := pair_interval_join sel valAt 8612513 8192 8192 pairTotal8620705_8192 pairTotal8612513_8192 okpairTotal8620705_8192 okpairTotal8612513_8192
def pairTotal8628897_8192 := qv2085+qv2084
theorem okpairTotal8628897_8192 : querySum sel valAt 8628897 8192=pairTotal8628897_8192 := pair_interval_join sel valAt 8628897 4096 4096 qv2085 qv2084 qc2085 qc2084
def pairTotal8637089_8192 := qv2087+qv2086
theorem okpairTotal8637089_8192 : querySum sel valAt 8637089 8192=pairTotal8637089_8192 := pair_interval_join sel valAt 8637089 4096 4096 qv2087 qv2086 qc2087 qc2086
def pairTotal8628897_16384 := pairTotal8637089_8192+pairTotal8628897_8192
theorem okpairTotal8628897_16384 : querySum sel valAt 8628897 16384=pairTotal8628897_16384 := pair_interval_join sel valAt 8628897 8192 8192 pairTotal8637089_8192 pairTotal8628897_8192 okpairTotal8637089_8192 okpairTotal8628897_8192
def pairTotal8612513_32768 := pairTotal8628897_16384+pairTotal8612513_16384
theorem okpairTotal8612513_32768 : querySum sel valAt 8612513 32768=pairTotal8612513_32768 := pair_interval_join sel valAt 8612513 16384 16384 pairTotal8628897_16384 pairTotal8612513_16384 okpairTotal8628897_16384 okpairTotal8612513_16384
def pairTotal8645281_8192 := qv2089+qv2088
theorem okpairTotal8645281_8192 : querySum sel valAt 8645281 8192=pairTotal8645281_8192 := pair_interval_join sel valAt 8645281 4096 4096 qv2089 qv2088 qc2089 qc2088
def pairTotal8653473_8192 := qv2091+qv2090
theorem okpairTotal8653473_8192 : querySum sel valAt 8653473 8192=pairTotal8653473_8192 := pair_interval_join sel valAt 8653473 4096 4096 qv2091 qv2090 qc2091 qc2090
def pairTotal8645281_16384 := pairTotal8653473_8192+pairTotal8645281_8192
theorem okpairTotal8645281_16384 : querySum sel valAt 8645281 16384=pairTotal8645281_16384 := pair_interval_join sel valAt 8645281 8192 8192 pairTotal8653473_8192 pairTotal8645281_8192 okpairTotal8653473_8192 okpairTotal8645281_8192
def pairTotal8661665_8192 := qv2093+qv2092
theorem okpairTotal8661665_8192 : querySum sel valAt 8661665 8192=pairTotal8661665_8192 := pair_interval_join sel valAt 8661665 4096 4096 qv2093 qv2092 qc2093 qc2092
def pairTotal8669857_8192 := qv2095+qv2094
theorem okpairTotal8669857_8192 : querySum sel valAt 8669857 8192=pairTotal8669857_8192 := pair_interval_join sel valAt 8669857 4096 4096 qv2095 qv2094 qc2095 qc2094
def pairTotal8661665_16384 := pairTotal8669857_8192+pairTotal8661665_8192
theorem okpairTotal8661665_16384 : querySum sel valAt 8661665 16384=pairTotal8661665_16384 := pair_interval_join sel valAt 8661665 8192 8192 pairTotal8669857_8192 pairTotal8661665_8192 okpairTotal8669857_8192 okpairTotal8661665_8192
def pairTotal8645281_32768 := pairTotal8661665_16384+pairTotal8645281_16384
theorem okpairTotal8645281_32768 : querySum sel valAt 8645281 32768=pairTotal8645281_32768 := pair_interval_join sel valAt 8645281 16384 16384 pairTotal8661665_16384 pairTotal8645281_16384 okpairTotal8661665_16384 okpairTotal8645281_16384
def pairTotal8612513_65536 := pairTotal8645281_32768+pairTotal8612513_32768
theorem okpairTotal8612513_65536 : querySum sel valAt 8612513 65536=pairTotal8612513_65536 := pair_interval_join sel valAt 8612513 32768 32768 pairTotal8645281_32768 pairTotal8612513_32768 okpairTotal8645281_32768 okpairTotal8612513_32768
def pairTotal8678049_8192 := qv2097+qv2096
theorem okpairTotal8678049_8192 : querySum sel valAt 8678049 8192=pairTotal8678049_8192 := pair_interval_join sel valAt 8678049 4096 4096 qv2097 qv2096 qc2097 qc2096
def pairTotal8686241_8192 := qv2099+qv2098
theorem okpairTotal8686241_8192 : querySum sel valAt 8686241 8192=pairTotal8686241_8192 := pair_interval_join sel valAt 8686241 4096 4096 qv2099 qv2098 qc2099 qc2098
def pairTotal8678049_16384 := pairTotal8686241_8192+pairTotal8678049_8192
theorem okpairTotal8678049_16384 : querySum sel valAt 8678049 16384=pairTotal8678049_16384 := pair_interval_join sel valAt 8678049 8192 8192 pairTotal8686241_8192 pairTotal8678049_8192 okpairTotal8686241_8192 okpairTotal8678049_8192
def pairTotal8694433_8192 := qv2101+qv2100
theorem okpairTotal8694433_8192 : querySum sel valAt 8694433 8192=pairTotal8694433_8192 := pair_interval_join sel valAt 8694433 4096 4096 qv2101 qv2100 qc2101 qc2100
def pairTotal8702625_8192 := qv2103+qv2102
theorem okpairTotal8702625_8192 : querySum sel valAt 8702625 8192=pairTotal8702625_8192 := pair_interval_join sel valAt 8702625 4096 4096 qv2103 qv2102 qc2103 qc2102
def pairTotal8694433_16384 := pairTotal8702625_8192+pairTotal8694433_8192
theorem okpairTotal8694433_16384 : querySum sel valAt 8694433 16384=pairTotal8694433_16384 := pair_interval_join sel valAt 8694433 8192 8192 pairTotal8702625_8192 pairTotal8694433_8192 okpairTotal8702625_8192 okpairTotal8694433_8192
def pairTotal8678049_32768 := pairTotal8694433_16384+pairTotal8678049_16384
theorem okpairTotal8678049_32768 : querySum sel valAt 8678049 32768=pairTotal8678049_32768 := pair_interval_join sel valAt 8678049 16384 16384 pairTotal8694433_16384 pairTotal8678049_16384 okpairTotal8694433_16384 okpairTotal8678049_16384
def pairTotal8710817_8192 := qv2105+qv2104
theorem okpairTotal8710817_8192 : querySum sel valAt 8710817 8192=pairTotal8710817_8192 := pair_interval_join sel valAt 8710817 4096 4096 qv2105 qv2104 qc2105 qc2104
def pairTotal8719009_8192 := qv2107+qv2106
theorem okpairTotal8719009_8192 : querySum sel valAt 8719009 8192=pairTotal8719009_8192 := pair_interval_join sel valAt 8719009 4096 4096 qv2107 qv2106 qc2107 qc2106
def pairTotal8710817_16384 := pairTotal8719009_8192+pairTotal8710817_8192
theorem okpairTotal8710817_16384 : querySum sel valAt 8710817 16384=pairTotal8710817_16384 := pair_interval_join sel valAt 8710817 8192 8192 pairTotal8719009_8192 pairTotal8710817_8192 okpairTotal8719009_8192 okpairTotal8710817_8192
def pairTotal8727201_8192 := qv2109+qv2108
theorem okpairTotal8727201_8192 : querySum sel valAt 8727201 8192=pairTotal8727201_8192 := pair_interval_join sel valAt 8727201 4096 4096 qv2109 qv2108 qc2109 qc2108
def pairTotal8735393_8192 := qv2111+qv2110
theorem okpairTotal8735393_8192 : querySum sel valAt 8735393 8192=pairTotal8735393_8192 := pair_interval_join sel valAt 8735393 4096 4096 qv2111 qv2110 qc2111 qc2110
def pairTotal8727201_16384 := pairTotal8735393_8192+pairTotal8727201_8192
theorem okpairTotal8727201_16384 : querySum sel valAt 8727201 16384=pairTotal8727201_16384 := pair_interval_join sel valAt 8727201 8192 8192 pairTotal8735393_8192 pairTotal8727201_8192 okpairTotal8735393_8192 okpairTotal8727201_8192
def pairTotal8710817_32768 := pairTotal8727201_16384+pairTotal8710817_16384
theorem okpairTotal8710817_32768 : querySum sel valAt 8710817 32768=pairTotal8710817_32768 := pair_interval_join sel valAt 8710817 16384 16384 pairTotal8727201_16384 pairTotal8710817_16384 okpairTotal8727201_16384 okpairTotal8710817_16384
def pairTotal8678049_65536 := pairTotal8710817_32768+pairTotal8678049_32768
theorem okpairTotal8678049_65536 : querySum sel valAt 8678049 65536=pairTotal8678049_65536 := pair_interval_join sel valAt 8678049 32768 32768 pairTotal8710817_32768 pairTotal8678049_32768 okpairTotal8710817_32768 okpairTotal8678049_32768
def pairTotal8612513_131072 := pairTotal8678049_65536+pairTotal8612513_65536
theorem okpairTotal8612513_131072 : querySum sel valAt 8612513 131072=pairTotal8612513_131072 := pair_interval_join sel valAt 8612513 65536 65536 pairTotal8678049_65536 pairTotal8612513_65536 okpairTotal8678049_65536 okpairTotal8612513_65536
def pairTotal8481441_262144 := pairTotal8612513_131072+pairTotal8481441_131072
theorem okpairTotal8481441_262144 : querySum sel valAt 8481441 262144=pairTotal8481441_262144 := pair_interval_join sel valAt 8481441 131072 131072 pairTotal8612513_131072 pairTotal8481441_131072 okpairTotal8612513_131072 okpairTotal8481441_131072
def pairTotal8743585_8192 := qv2113+qv2112
theorem okpairTotal8743585_8192 : querySum sel valAt 8743585 8192=pairTotal8743585_8192 := pair_interval_join sel valAt 8743585 4096 4096 qv2113 qv2112 qc2113 qc2112
def pairTotal8751777_8192 := qv2115+qv2114
theorem okpairTotal8751777_8192 : querySum sel valAt 8751777 8192=pairTotal8751777_8192 := pair_interval_join sel valAt 8751777 4096 4096 qv2115 qv2114 qc2115 qc2114
def pairTotal8743585_16384 := pairTotal8751777_8192+pairTotal8743585_8192
theorem okpairTotal8743585_16384 : querySum sel valAt 8743585 16384=pairTotal8743585_16384 := pair_interval_join sel valAt 8743585 8192 8192 pairTotal8751777_8192 pairTotal8743585_8192 okpairTotal8751777_8192 okpairTotal8743585_8192
def pairTotal8759969_8192 := qv2117+qv2116
theorem okpairTotal8759969_8192 : querySum sel valAt 8759969 8192=pairTotal8759969_8192 := pair_interval_join sel valAt 8759969 4096 4096 qv2117 qv2116 qc2117 qc2116
def pairTotal8768161_8192 := qv2119+qv2118
theorem okpairTotal8768161_8192 : querySum sel valAt 8768161 8192=pairTotal8768161_8192 := pair_interval_join sel valAt 8768161 4096 4096 qv2119 qv2118 qc2119 qc2118
def pairTotal8759969_16384 := pairTotal8768161_8192+pairTotal8759969_8192
theorem okpairTotal8759969_16384 : querySum sel valAt 8759969 16384=pairTotal8759969_16384 := pair_interval_join sel valAt 8759969 8192 8192 pairTotal8768161_8192 pairTotal8759969_8192 okpairTotal8768161_8192 okpairTotal8759969_8192
def pairTotal8743585_32768 := pairTotal8759969_16384+pairTotal8743585_16384
theorem okpairTotal8743585_32768 : querySum sel valAt 8743585 32768=pairTotal8743585_32768 := pair_interval_join sel valAt 8743585 16384 16384 pairTotal8759969_16384 pairTotal8743585_16384 okpairTotal8759969_16384 okpairTotal8743585_16384
def pairTotal8776353_8192 := qv2121+qv2120
theorem okpairTotal8776353_8192 : querySum sel valAt 8776353 8192=pairTotal8776353_8192 := pair_interval_join sel valAt 8776353 4096 4096 qv2121 qv2120 qc2121 qc2120
def pairTotal8784545_8192 := qv2123+qv2122
theorem okpairTotal8784545_8192 : querySum sel valAt 8784545 8192=pairTotal8784545_8192 := pair_interval_join sel valAt 8784545 4096 4096 qv2123 qv2122 qc2123 qc2122
def pairTotal8776353_16384 := pairTotal8784545_8192+pairTotal8776353_8192
theorem okpairTotal8776353_16384 : querySum sel valAt 8776353 16384=pairTotal8776353_16384 := pair_interval_join sel valAt 8776353 8192 8192 pairTotal8784545_8192 pairTotal8776353_8192 okpairTotal8784545_8192 okpairTotal8776353_8192
def pairTotal8792737_8192 := qv2125+qv2124
theorem okpairTotal8792737_8192 : querySum sel valAt 8792737 8192=pairTotal8792737_8192 := pair_interval_join sel valAt 8792737 4096 4096 qv2125 qv2124 qc2125 qc2124
def pairTotal8800929_8192 := qv2127+qv2126
theorem okpairTotal8800929_8192 : querySum sel valAt 8800929 8192=pairTotal8800929_8192 := pair_interval_join sel valAt 8800929 4096 4096 qv2127 qv2126 qc2127 qc2126
def pairTotal8792737_16384 := pairTotal8800929_8192+pairTotal8792737_8192
theorem okpairTotal8792737_16384 : querySum sel valAt 8792737 16384=pairTotal8792737_16384 := pair_interval_join sel valAt 8792737 8192 8192 pairTotal8800929_8192 pairTotal8792737_8192 okpairTotal8800929_8192 okpairTotal8792737_8192
def pairTotal8776353_32768 := pairTotal8792737_16384+pairTotal8776353_16384
theorem okpairTotal8776353_32768 : querySum sel valAt 8776353 32768=pairTotal8776353_32768 := pair_interval_join sel valAt 8776353 16384 16384 pairTotal8792737_16384 pairTotal8776353_16384 okpairTotal8792737_16384 okpairTotal8776353_16384
def pairTotal8743585_65536 := pairTotal8776353_32768+pairTotal8743585_32768
theorem okpairTotal8743585_65536 : querySum sel valAt 8743585 65536=pairTotal8743585_65536 := pair_interval_join sel valAt 8743585 32768 32768 pairTotal8776353_32768 pairTotal8743585_32768 okpairTotal8776353_32768 okpairTotal8743585_32768
def pairTotal8809121_8192 := qv2129+qv2128
theorem okpairTotal8809121_8192 : querySum sel valAt 8809121 8192=pairTotal8809121_8192 := pair_interval_join sel valAt 8809121 4096 4096 qv2129 qv2128 qc2129 qc2128
def pairTotal8817313_8192 := qv2131+qv2130
theorem okpairTotal8817313_8192 : querySum sel valAt 8817313 8192=pairTotal8817313_8192 := pair_interval_join sel valAt 8817313 4096 4096 qv2131 qv2130 qc2131 qc2130
def pairTotal8809121_16384 := pairTotal8817313_8192+pairTotal8809121_8192
theorem okpairTotal8809121_16384 : querySum sel valAt 8809121 16384=pairTotal8809121_16384 := pair_interval_join sel valAt 8809121 8192 8192 pairTotal8817313_8192 pairTotal8809121_8192 okpairTotal8817313_8192 okpairTotal8809121_8192
def pairTotal8825505_8192 := qv2133+qv2132
theorem okpairTotal8825505_8192 : querySum sel valAt 8825505 8192=pairTotal8825505_8192 := pair_interval_join sel valAt 8825505 4096 4096 qv2133 qv2132 qc2133 qc2132
def pairTotal8833697_8192 := qv2135+qv2134
theorem okpairTotal8833697_8192 : querySum sel valAt 8833697 8192=pairTotal8833697_8192 := pair_interval_join sel valAt 8833697 4096 4096 qv2135 qv2134 qc2135 qc2134
def pairTotal8825505_16384 := pairTotal8833697_8192+pairTotal8825505_8192
theorem okpairTotal8825505_16384 : querySum sel valAt 8825505 16384=pairTotal8825505_16384 := pair_interval_join sel valAt 8825505 8192 8192 pairTotal8833697_8192 pairTotal8825505_8192 okpairTotal8833697_8192 okpairTotal8825505_8192
def pairTotal8809121_32768 := pairTotal8825505_16384+pairTotal8809121_16384
theorem okpairTotal8809121_32768 : querySum sel valAt 8809121 32768=pairTotal8809121_32768 := pair_interval_join sel valAt 8809121 16384 16384 pairTotal8825505_16384 pairTotal8809121_16384 okpairTotal8825505_16384 okpairTotal8809121_16384
def pairTotal8841889_8192 := qv2137+qv2136
theorem okpairTotal8841889_8192 : querySum sel valAt 8841889 8192=pairTotal8841889_8192 := pair_interval_join sel valAt 8841889 4096 4096 qv2137 qv2136 qc2137 qc2136
def pairTotal8850081_8192 := qv2139+qv2138
theorem okpairTotal8850081_8192 : querySum sel valAt 8850081 8192=pairTotal8850081_8192 := pair_interval_join sel valAt 8850081 4096 4096 qv2139 qv2138 qc2139 qc2138
def pairTotal8841889_16384 := pairTotal8850081_8192+pairTotal8841889_8192
theorem okpairTotal8841889_16384 : querySum sel valAt 8841889 16384=pairTotal8841889_16384 := pair_interval_join sel valAt 8841889 8192 8192 pairTotal8850081_8192 pairTotal8841889_8192 okpairTotal8850081_8192 okpairTotal8841889_8192
def pairTotal8858273_8192 := qv2141+qv2140
theorem okpairTotal8858273_8192 : querySum sel valAt 8858273 8192=pairTotal8858273_8192 := pair_interval_join sel valAt 8858273 4096 4096 qv2141 qv2140 qc2141 qc2140
def pairTotal8866465_8192 := qv2143+qv2142
theorem okpairTotal8866465_8192 : querySum sel valAt 8866465 8192=pairTotal8866465_8192 := pair_interval_join sel valAt 8866465 4096 4096 qv2143 qv2142 qc2143 qc2142
def pairTotal8858273_16384 := pairTotal8866465_8192+pairTotal8858273_8192
theorem okpairTotal8858273_16384 : querySum sel valAt 8858273 16384=pairTotal8858273_16384 := pair_interval_join sel valAt 8858273 8192 8192 pairTotal8866465_8192 pairTotal8858273_8192 okpairTotal8866465_8192 okpairTotal8858273_8192
def pairTotal8841889_32768 := pairTotal8858273_16384+pairTotal8841889_16384
theorem okpairTotal8841889_32768 : querySum sel valAt 8841889 32768=pairTotal8841889_32768 := pair_interval_join sel valAt 8841889 16384 16384 pairTotal8858273_16384 pairTotal8841889_16384 okpairTotal8858273_16384 okpairTotal8841889_16384
def pairTotal8809121_65536 := pairTotal8841889_32768+pairTotal8809121_32768
theorem okpairTotal8809121_65536 : querySum sel valAt 8809121 65536=pairTotal8809121_65536 := pair_interval_join sel valAt 8809121 32768 32768 pairTotal8841889_32768 pairTotal8809121_32768 okpairTotal8841889_32768 okpairTotal8809121_32768
def pairTotal8743585_131072 := pairTotal8809121_65536+pairTotal8743585_65536
theorem okpairTotal8743585_131072 : querySum sel valAt 8743585 131072=pairTotal8743585_131072 := pair_interval_join sel valAt 8743585 65536 65536 pairTotal8809121_65536 pairTotal8743585_65536 okpairTotal8809121_65536 okpairTotal8743585_65536
def pairTotal8874657_8192 := qv2145+qv2144
theorem okpairTotal8874657_8192 : querySum sel valAt 8874657 8192=pairTotal8874657_8192 := pair_interval_join sel valAt 8874657 4096 4096 qv2145 qv2144 qc2145 qc2144
def pairTotal8882849_8192 := qv2147+qv2146
theorem okpairTotal8882849_8192 : querySum sel valAt 8882849 8192=pairTotal8882849_8192 := pair_interval_join sel valAt 8882849 4096 4096 qv2147 qv2146 qc2147 qc2146
def pairTotal8874657_16384 := pairTotal8882849_8192+pairTotal8874657_8192
theorem okpairTotal8874657_16384 : querySum sel valAt 8874657 16384=pairTotal8874657_16384 := pair_interval_join sel valAt 8874657 8192 8192 pairTotal8882849_8192 pairTotal8874657_8192 okpairTotal8882849_8192 okpairTotal8874657_8192
def pairTotal8891041_8192 := qv2149+qv2148
theorem okpairTotal8891041_8192 : querySum sel valAt 8891041 8192=pairTotal8891041_8192 := pair_interval_join sel valAt 8891041 4096 4096 qv2149 qv2148 qc2149 qc2148
def pairTotal8899233_8192 := qv2151+qv2150
theorem okpairTotal8899233_8192 : querySum sel valAt 8899233 8192=pairTotal8899233_8192 := pair_interval_join sel valAt 8899233 4096 4096 qv2151 qv2150 qc2151 qc2150
def pairTotal8891041_16384 := pairTotal8899233_8192+pairTotal8891041_8192
theorem okpairTotal8891041_16384 : querySum sel valAt 8891041 16384=pairTotal8891041_16384 := pair_interval_join sel valAt 8891041 8192 8192 pairTotal8899233_8192 pairTotal8891041_8192 okpairTotal8899233_8192 okpairTotal8891041_8192
def pairTotal8874657_32768 := pairTotal8891041_16384+pairTotal8874657_16384
theorem okpairTotal8874657_32768 : querySum sel valAt 8874657 32768=pairTotal8874657_32768 := pair_interval_join sel valAt 8874657 16384 16384 pairTotal8891041_16384 pairTotal8874657_16384 okpairTotal8891041_16384 okpairTotal8874657_16384
def pairTotal8907425_8192 := qv2153+qv2152
theorem okpairTotal8907425_8192 : querySum sel valAt 8907425 8192=pairTotal8907425_8192 := pair_interval_join sel valAt 8907425 4096 4096 qv2153 qv2152 qc2153 qc2152
def pairTotal8915617_8192 := qv2155+qv2154
theorem okpairTotal8915617_8192 : querySum sel valAt 8915617 8192=pairTotal8915617_8192 := pair_interval_join sel valAt 8915617 4096 4096 qv2155 qv2154 qc2155 qc2154
def pairTotal8907425_16384 := pairTotal8915617_8192+pairTotal8907425_8192
theorem okpairTotal8907425_16384 : querySum sel valAt 8907425 16384=pairTotal8907425_16384 := pair_interval_join sel valAt 8907425 8192 8192 pairTotal8915617_8192 pairTotal8907425_8192 okpairTotal8915617_8192 okpairTotal8907425_8192
def pairTotal8923809_8192 := qv2157+qv2156
theorem okpairTotal8923809_8192 : querySum sel valAt 8923809 8192=pairTotal8923809_8192 := pair_interval_join sel valAt 8923809 4096 4096 qv2157 qv2156 qc2157 qc2156
def pairTotal8932001_8192 := qv2159+qv2158
theorem okpairTotal8932001_8192 : querySum sel valAt 8932001 8192=pairTotal8932001_8192 := pair_interval_join sel valAt 8932001 4096 4096 qv2159 qv2158 qc2159 qc2158
def pairTotal8923809_16384 := pairTotal8932001_8192+pairTotal8923809_8192
theorem okpairTotal8923809_16384 : querySum sel valAt 8923809 16384=pairTotal8923809_16384 := pair_interval_join sel valAt 8923809 8192 8192 pairTotal8932001_8192 pairTotal8923809_8192 okpairTotal8932001_8192 okpairTotal8923809_8192
def pairTotal8907425_32768 := pairTotal8923809_16384+pairTotal8907425_16384
theorem okpairTotal8907425_32768 : querySum sel valAt 8907425 32768=pairTotal8907425_32768 := pair_interval_join sel valAt 8907425 16384 16384 pairTotal8923809_16384 pairTotal8907425_16384 okpairTotal8923809_16384 okpairTotal8907425_16384
def pairTotal8874657_65536 := pairTotal8907425_32768+pairTotal8874657_32768
theorem okpairTotal8874657_65536 : querySum sel valAt 8874657 65536=pairTotal8874657_65536 := pair_interval_join sel valAt 8874657 32768 32768 pairTotal8907425_32768 pairTotal8874657_32768 okpairTotal8907425_32768 okpairTotal8874657_32768
def pairTotal8940193_8192 := qv2161+qv2160
theorem okpairTotal8940193_8192 : querySum sel valAt 8940193 8192=pairTotal8940193_8192 := pair_interval_join sel valAt 8940193 4096 4096 qv2161 qv2160 qc2161 qc2160
def pairTotal8948385_8192 := qv2163+qv2162
theorem okpairTotal8948385_8192 : querySum sel valAt 8948385 8192=pairTotal8948385_8192 := pair_interval_join sel valAt 8948385 4096 4096 qv2163 qv2162 qc2163 qc2162
def pairTotal8940193_16384 := pairTotal8948385_8192+pairTotal8940193_8192
theorem okpairTotal8940193_16384 : querySum sel valAt 8940193 16384=pairTotal8940193_16384 := pair_interval_join sel valAt 8940193 8192 8192 pairTotal8948385_8192 pairTotal8940193_8192 okpairTotal8948385_8192 okpairTotal8940193_8192
def pairTotal8956577_8192 := qv2165+qv2164
theorem okpairTotal8956577_8192 : querySum sel valAt 8956577 8192=pairTotal8956577_8192 := pair_interval_join sel valAt 8956577 4096 4096 qv2165 qv2164 qc2165 qc2164
def pairTotal8964769_8192 := qv2167+qv2166
theorem okpairTotal8964769_8192 : querySum sel valAt 8964769 8192=pairTotal8964769_8192 := pair_interval_join sel valAt 8964769 4096 4096 qv2167 qv2166 qc2167 qc2166
def pairTotal8956577_16384 := pairTotal8964769_8192+pairTotal8956577_8192
theorem okpairTotal8956577_16384 : querySum sel valAt 8956577 16384=pairTotal8956577_16384 := pair_interval_join sel valAt 8956577 8192 8192 pairTotal8964769_8192 pairTotal8956577_8192 okpairTotal8964769_8192 okpairTotal8956577_8192
def pairTotal8940193_32768 := pairTotal8956577_16384+pairTotal8940193_16384
theorem okpairTotal8940193_32768 : querySum sel valAt 8940193 32768=pairTotal8940193_32768 := pair_interval_join sel valAt 8940193 16384 16384 pairTotal8956577_16384 pairTotal8940193_16384 okpairTotal8956577_16384 okpairTotal8940193_16384
def pairTotal8972961_8192 := qv2169+qv2168
theorem okpairTotal8972961_8192 : querySum sel valAt 8972961 8192=pairTotal8972961_8192 := pair_interval_join sel valAt 8972961 4096 4096 qv2169 qv2168 qc2169 qc2168
def pairTotal8981153_8192 := qv2171+qv2170
theorem okpairTotal8981153_8192 : querySum sel valAt 8981153 8192=pairTotal8981153_8192 := pair_interval_join sel valAt 8981153 4096 4096 qv2171 qv2170 qc2171 qc2170
def pairTotal8972961_16384 := pairTotal8981153_8192+pairTotal8972961_8192
theorem okpairTotal8972961_16384 : querySum sel valAt 8972961 16384=pairTotal8972961_16384 := pair_interval_join sel valAt 8972961 8192 8192 pairTotal8981153_8192 pairTotal8972961_8192 okpairTotal8981153_8192 okpairTotal8972961_8192
def pairTotal8989345_8192 := qv2173+qv2172
theorem okpairTotal8989345_8192 : querySum sel valAt 8989345 8192=pairTotal8989345_8192 := pair_interval_join sel valAt 8989345 4096 4096 qv2173 qv2172 qc2173 qc2172
def pairTotal8997537_8192 := qv2175+qv2174
theorem okpairTotal8997537_8192 : querySum sel valAt 8997537 8192=pairTotal8997537_8192 := pair_interval_join sel valAt 8997537 4096 4096 qv2175 qv2174 qc2175 qc2174
def pairTotal8989345_16384 := pairTotal8997537_8192+pairTotal8989345_8192
theorem okpairTotal8989345_16384 : querySum sel valAt 8989345 16384=pairTotal8989345_16384 := pair_interval_join sel valAt 8989345 8192 8192 pairTotal8997537_8192 pairTotal8989345_8192 okpairTotal8997537_8192 okpairTotal8989345_8192
def pairTotal8972961_32768 := pairTotal8989345_16384+pairTotal8972961_16384
theorem okpairTotal8972961_32768 : querySum sel valAt 8972961 32768=pairTotal8972961_32768 := pair_interval_join sel valAt 8972961 16384 16384 pairTotal8989345_16384 pairTotal8972961_16384 okpairTotal8989345_16384 okpairTotal8972961_16384
def pairTotal8940193_65536 := pairTotal8972961_32768+pairTotal8940193_32768
theorem okpairTotal8940193_65536 : querySum sel valAt 8940193 65536=pairTotal8940193_65536 := pair_interval_join sel valAt 8940193 32768 32768 pairTotal8972961_32768 pairTotal8940193_32768 okpairTotal8972961_32768 okpairTotal8940193_32768
def pairTotal8874657_131072 := pairTotal8940193_65536+pairTotal8874657_65536
theorem okpairTotal8874657_131072 : querySum sel valAt 8874657 131072=pairTotal8874657_131072 := pair_interval_join sel valAt 8874657 65536 65536 pairTotal8940193_65536 pairTotal8874657_65536 okpairTotal8940193_65536 okpairTotal8874657_65536
def pairTotal8743585_262144 := pairTotal8874657_131072+pairTotal8743585_131072
theorem okpairTotal8743585_262144 : querySum sel valAt 8743585 262144=pairTotal8743585_262144 := pair_interval_join sel valAt 8743585 131072 131072 pairTotal8874657_131072 pairTotal8743585_131072 okpairTotal8874657_131072 okpairTotal8743585_131072
def pairTotal8481441_524288 := pairTotal8743585_262144+pairTotal8481441_262144
theorem okpairTotal8481441_524288 : querySum sel valAt 8481441 524288=pairTotal8481441_524288 := pair_interval_join sel valAt 8481441 262144 262144 pairTotal8743585_262144 pairTotal8481441_262144 okpairTotal8743585_262144 okpairTotal8481441_262144
end FiroozCount.WordCert14
