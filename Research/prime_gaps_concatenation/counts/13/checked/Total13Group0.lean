import PairGroups
import Word13Q0
import Word13Q1
import Word13Q2
import Word13Q3
import Word13Q4
import Word13Q5
import Word13Q6
import Word13Q7
import Word13Q8
import Word13Q9
import Word13Q10
import Word13Q11
import Word13Q12
import Word13Q13
import Word13Q14
import Word13Q15
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal43089_8192 := qv1+qv0
theorem okpairTotal43089_8192 : querySum sel valAt 43089 8192=pairTotal43089_8192 := pair_interval_join sel valAt 43089 4096 4096 qv1 qv0 qc1 qc0
def pairTotal51281_8192 := qv3+qv2
theorem okpairTotal51281_8192 : querySum sel valAt 51281 8192=pairTotal51281_8192 := pair_interval_join sel valAt 51281 4096 4096 qv3 qv2 qc3 qc2
def pairTotal43089_16384 := pairTotal51281_8192+pairTotal43089_8192
theorem okpairTotal43089_16384 : querySum sel valAt 43089 16384=pairTotal43089_16384 := pair_interval_join sel valAt 43089 8192 8192 pairTotal51281_8192 pairTotal43089_8192 okpairTotal51281_8192 okpairTotal43089_8192
def pairTotal59473_8192 := qv5+qv4
theorem okpairTotal59473_8192 : querySum sel valAt 59473 8192=pairTotal59473_8192 := pair_interval_join sel valAt 59473 4096 4096 qv5 qv4 qc5 qc4
def pairTotal67665_8192 := qv7+qv6
theorem okpairTotal67665_8192 : querySum sel valAt 67665 8192=pairTotal67665_8192 := pair_interval_join sel valAt 67665 4096 4096 qv7 qv6 qc7 qc6
def pairTotal59473_16384 := pairTotal67665_8192+pairTotal59473_8192
theorem okpairTotal59473_16384 : querySum sel valAt 59473 16384=pairTotal59473_16384 := pair_interval_join sel valAt 59473 8192 8192 pairTotal67665_8192 pairTotal59473_8192 okpairTotal67665_8192 okpairTotal59473_8192
def pairTotal43089_32768 := pairTotal59473_16384+pairTotal43089_16384
theorem okpairTotal43089_32768 : querySum sel valAt 43089 32768=pairTotal43089_32768 := pair_interval_join sel valAt 43089 16384 16384 pairTotal59473_16384 pairTotal43089_16384 okpairTotal59473_16384 okpairTotal43089_16384
def pairTotal75857_8192 := qv9+qv8
theorem okpairTotal75857_8192 : querySum sel valAt 75857 8192=pairTotal75857_8192 := pair_interval_join sel valAt 75857 4096 4096 qv9 qv8 qc9 qc8
def pairTotal84049_8192 := qv11+qv10
theorem okpairTotal84049_8192 : querySum sel valAt 84049 8192=pairTotal84049_8192 := pair_interval_join sel valAt 84049 4096 4096 qv11 qv10 qc11 qc10
def pairTotal75857_16384 := pairTotal84049_8192+pairTotal75857_8192
theorem okpairTotal75857_16384 : querySum sel valAt 75857 16384=pairTotal75857_16384 := pair_interval_join sel valAt 75857 8192 8192 pairTotal84049_8192 pairTotal75857_8192 okpairTotal84049_8192 okpairTotal75857_8192
def pairTotal92241_8192 := qv13+qv12
theorem okpairTotal92241_8192 : querySum sel valAt 92241 8192=pairTotal92241_8192 := pair_interval_join sel valAt 92241 4096 4096 qv13 qv12 qc13 qc12
def pairTotal100433_8192 := qv15+qv14
theorem okpairTotal100433_8192 : querySum sel valAt 100433 8192=pairTotal100433_8192 := pair_interval_join sel valAt 100433 4096 4096 qv15 qv14 qc15 qc14
def pairTotal92241_16384 := pairTotal100433_8192+pairTotal92241_8192
theorem okpairTotal92241_16384 : querySum sel valAt 92241 16384=pairTotal92241_16384 := pair_interval_join sel valAt 92241 8192 8192 pairTotal100433_8192 pairTotal92241_8192 okpairTotal100433_8192 okpairTotal92241_8192
def pairTotal75857_32768 := pairTotal92241_16384+pairTotal75857_16384
theorem okpairTotal75857_32768 : querySum sel valAt 75857 32768=pairTotal75857_32768 := pair_interval_join sel valAt 75857 16384 16384 pairTotal92241_16384 pairTotal75857_16384 okpairTotal92241_16384 okpairTotal75857_16384
def pairTotal43089_65536 := pairTotal75857_32768+pairTotal43089_32768
theorem okpairTotal43089_65536 : querySum sel valAt 43089 65536=pairTotal43089_65536 := pair_interval_join sel valAt 43089 32768 32768 pairTotal75857_32768 pairTotal43089_32768 okpairTotal75857_32768 okpairTotal43089_32768
def pairTotal108625_8192 := qv17+qv16
theorem okpairTotal108625_8192 : querySum sel valAt 108625 8192=pairTotal108625_8192 := pair_interval_join sel valAt 108625 4096 4096 qv17 qv16 qc17 qc16
def pairTotal116817_8192 := qv19+qv18
theorem okpairTotal116817_8192 : querySum sel valAt 116817 8192=pairTotal116817_8192 := pair_interval_join sel valAt 116817 4096 4096 qv19 qv18 qc19 qc18
def pairTotal108625_16384 := pairTotal116817_8192+pairTotal108625_8192
theorem okpairTotal108625_16384 : querySum sel valAt 108625 16384=pairTotal108625_16384 := pair_interval_join sel valAt 108625 8192 8192 pairTotal116817_8192 pairTotal108625_8192 okpairTotal116817_8192 okpairTotal108625_8192
def pairTotal125009_8192 := qv21+qv20
theorem okpairTotal125009_8192 : querySum sel valAt 125009 8192=pairTotal125009_8192 := pair_interval_join sel valAt 125009 4096 4096 qv21 qv20 qc21 qc20
def pairTotal133201_8192 := qv23+qv22
theorem okpairTotal133201_8192 : querySum sel valAt 133201 8192=pairTotal133201_8192 := pair_interval_join sel valAt 133201 4096 4096 qv23 qv22 qc23 qc22
def pairTotal125009_16384 := pairTotal133201_8192+pairTotal125009_8192
theorem okpairTotal125009_16384 : querySum sel valAt 125009 16384=pairTotal125009_16384 := pair_interval_join sel valAt 125009 8192 8192 pairTotal133201_8192 pairTotal125009_8192 okpairTotal133201_8192 okpairTotal125009_8192
def pairTotal108625_32768 := pairTotal125009_16384+pairTotal108625_16384
theorem okpairTotal108625_32768 : querySum sel valAt 108625 32768=pairTotal108625_32768 := pair_interval_join sel valAt 108625 16384 16384 pairTotal125009_16384 pairTotal108625_16384 okpairTotal125009_16384 okpairTotal108625_16384
def pairTotal141393_8192 := qv25+qv24
theorem okpairTotal141393_8192 : querySum sel valAt 141393 8192=pairTotal141393_8192 := pair_interval_join sel valAt 141393 4096 4096 qv25 qv24 qc25 qc24
def pairTotal149585_8192 := qv27+qv26
theorem okpairTotal149585_8192 : querySum sel valAt 149585 8192=pairTotal149585_8192 := pair_interval_join sel valAt 149585 4096 4096 qv27 qv26 qc27 qc26
def pairTotal141393_16384 := pairTotal149585_8192+pairTotal141393_8192
theorem okpairTotal141393_16384 : querySum sel valAt 141393 16384=pairTotal141393_16384 := pair_interval_join sel valAt 141393 8192 8192 pairTotal149585_8192 pairTotal141393_8192 okpairTotal149585_8192 okpairTotal141393_8192
def pairTotal157777_8192 := qv29+qv28
theorem okpairTotal157777_8192 : querySum sel valAt 157777 8192=pairTotal157777_8192 := pair_interval_join sel valAt 157777 4096 4096 qv29 qv28 qc29 qc28
def pairTotal165969_8192 := qv31+qv30
theorem okpairTotal165969_8192 : querySum sel valAt 165969 8192=pairTotal165969_8192 := pair_interval_join sel valAt 165969 4096 4096 qv31 qv30 qc31 qc30
def pairTotal157777_16384 := pairTotal165969_8192+pairTotal157777_8192
theorem okpairTotal157777_16384 : querySum sel valAt 157777 16384=pairTotal157777_16384 := pair_interval_join sel valAt 157777 8192 8192 pairTotal165969_8192 pairTotal157777_8192 okpairTotal165969_8192 okpairTotal157777_8192
def pairTotal141393_32768 := pairTotal157777_16384+pairTotal141393_16384
theorem okpairTotal141393_32768 : querySum sel valAt 141393 32768=pairTotal141393_32768 := pair_interval_join sel valAt 141393 16384 16384 pairTotal157777_16384 pairTotal141393_16384 okpairTotal157777_16384 okpairTotal141393_16384
def pairTotal108625_65536 := pairTotal141393_32768+pairTotal108625_32768
theorem okpairTotal108625_65536 : querySum sel valAt 108625 65536=pairTotal108625_65536 := pair_interval_join sel valAt 108625 32768 32768 pairTotal141393_32768 pairTotal108625_32768 okpairTotal141393_32768 okpairTotal108625_32768
def pairTotal43089_131072 := pairTotal108625_65536+pairTotal43089_65536
theorem okpairTotal43089_131072 : querySum sel valAt 43089 131072=pairTotal43089_131072 := pair_interval_join sel valAt 43089 65536 65536 pairTotal108625_65536 pairTotal43089_65536 okpairTotal108625_65536 okpairTotal43089_65536
def pairTotal174161_8192 := qv33+qv32
theorem okpairTotal174161_8192 : querySum sel valAt 174161 8192=pairTotal174161_8192 := pair_interval_join sel valAt 174161 4096 4096 qv33 qv32 qc33 qc32
def pairTotal182353_8192 := qv35+qv34
theorem okpairTotal182353_8192 : querySum sel valAt 182353 8192=pairTotal182353_8192 := pair_interval_join sel valAt 182353 4096 4096 qv35 qv34 qc35 qc34
def pairTotal174161_16384 := pairTotal182353_8192+pairTotal174161_8192
theorem okpairTotal174161_16384 : querySum sel valAt 174161 16384=pairTotal174161_16384 := pair_interval_join sel valAt 174161 8192 8192 pairTotal182353_8192 pairTotal174161_8192 okpairTotal182353_8192 okpairTotal174161_8192
def pairTotal190545_8192 := qv37+qv36
theorem okpairTotal190545_8192 : querySum sel valAt 190545 8192=pairTotal190545_8192 := pair_interval_join sel valAt 190545 4096 4096 qv37 qv36 qc37 qc36
def pairTotal198737_8192 := qv39+qv38
theorem okpairTotal198737_8192 : querySum sel valAt 198737 8192=pairTotal198737_8192 := pair_interval_join sel valAt 198737 4096 4096 qv39 qv38 qc39 qc38
def pairTotal190545_16384 := pairTotal198737_8192+pairTotal190545_8192
theorem okpairTotal190545_16384 : querySum sel valAt 190545 16384=pairTotal190545_16384 := pair_interval_join sel valAt 190545 8192 8192 pairTotal198737_8192 pairTotal190545_8192 okpairTotal198737_8192 okpairTotal190545_8192
def pairTotal174161_32768 := pairTotal190545_16384+pairTotal174161_16384
theorem okpairTotal174161_32768 : querySum sel valAt 174161 32768=pairTotal174161_32768 := pair_interval_join sel valAt 174161 16384 16384 pairTotal190545_16384 pairTotal174161_16384 okpairTotal190545_16384 okpairTotal174161_16384
def pairTotal206929_8192 := qv41+qv40
theorem okpairTotal206929_8192 : querySum sel valAt 206929 8192=pairTotal206929_8192 := pair_interval_join sel valAt 206929 4096 4096 qv41 qv40 qc41 qc40
def pairTotal215121_8192 := qv43+qv42
theorem okpairTotal215121_8192 : querySum sel valAt 215121 8192=pairTotal215121_8192 := pair_interval_join sel valAt 215121 4096 4096 qv43 qv42 qc43 qc42
def pairTotal206929_16384 := pairTotal215121_8192+pairTotal206929_8192
theorem okpairTotal206929_16384 : querySum sel valAt 206929 16384=pairTotal206929_16384 := pair_interval_join sel valAt 206929 8192 8192 pairTotal215121_8192 pairTotal206929_8192 okpairTotal215121_8192 okpairTotal206929_8192
def pairTotal223313_8192 := qv45+qv44
theorem okpairTotal223313_8192 : querySum sel valAt 223313 8192=pairTotal223313_8192 := pair_interval_join sel valAt 223313 4096 4096 qv45 qv44 qc45 qc44
def pairTotal231505_8192 := qv47+qv46
theorem okpairTotal231505_8192 : querySum sel valAt 231505 8192=pairTotal231505_8192 := pair_interval_join sel valAt 231505 4096 4096 qv47 qv46 qc47 qc46
def pairTotal223313_16384 := pairTotal231505_8192+pairTotal223313_8192
theorem okpairTotal223313_16384 : querySum sel valAt 223313 16384=pairTotal223313_16384 := pair_interval_join sel valAt 223313 8192 8192 pairTotal231505_8192 pairTotal223313_8192 okpairTotal231505_8192 okpairTotal223313_8192
def pairTotal206929_32768 := pairTotal223313_16384+pairTotal206929_16384
theorem okpairTotal206929_32768 : querySum sel valAt 206929 32768=pairTotal206929_32768 := pair_interval_join sel valAt 206929 16384 16384 pairTotal223313_16384 pairTotal206929_16384 okpairTotal223313_16384 okpairTotal206929_16384
def pairTotal174161_65536 := pairTotal206929_32768+pairTotal174161_32768
theorem okpairTotal174161_65536 : querySum sel valAt 174161 65536=pairTotal174161_65536 := pair_interval_join sel valAt 174161 32768 32768 pairTotal206929_32768 pairTotal174161_32768 okpairTotal206929_32768 okpairTotal174161_32768
def pairTotal239697_8192 := qv49+qv48
theorem okpairTotal239697_8192 : querySum sel valAt 239697 8192=pairTotal239697_8192 := pair_interval_join sel valAt 239697 4096 4096 qv49 qv48 qc49 qc48
def pairTotal247889_8192 := qv51+qv50
theorem okpairTotal247889_8192 : querySum sel valAt 247889 8192=pairTotal247889_8192 := pair_interval_join sel valAt 247889 4096 4096 qv51 qv50 qc51 qc50
def pairTotal239697_16384 := pairTotal247889_8192+pairTotal239697_8192
theorem okpairTotal239697_16384 : querySum sel valAt 239697 16384=pairTotal239697_16384 := pair_interval_join sel valAt 239697 8192 8192 pairTotal247889_8192 pairTotal239697_8192 okpairTotal247889_8192 okpairTotal239697_8192
def pairTotal256081_8192 := qv53+qv52
theorem okpairTotal256081_8192 : querySum sel valAt 256081 8192=pairTotal256081_8192 := pair_interval_join sel valAt 256081 4096 4096 qv53 qv52 qc53 qc52
def pairTotal264273_8192 := qv55+qv54
theorem okpairTotal264273_8192 : querySum sel valAt 264273 8192=pairTotal264273_8192 := pair_interval_join sel valAt 264273 4096 4096 qv55 qv54 qc55 qc54
def pairTotal256081_16384 := pairTotal264273_8192+pairTotal256081_8192
theorem okpairTotal256081_16384 : querySum sel valAt 256081 16384=pairTotal256081_16384 := pair_interval_join sel valAt 256081 8192 8192 pairTotal264273_8192 pairTotal256081_8192 okpairTotal264273_8192 okpairTotal256081_8192
def pairTotal239697_32768 := pairTotal256081_16384+pairTotal239697_16384
theorem okpairTotal239697_32768 : querySum sel valAt 239697 32768=pairTotal239697_32768 := pair_interval_join sel valAt 239697 16384 16384 pairTotal256081_16384 pairTotal239697_16384 okpairTotal256081_16384 okpairTotal239697_16384
def pairTotal272465_8192 := qv57+qv56
theorem okpairTotal272465_8192 : querySum sel valAt 272465 8192=pairTotal272465_8192 := pair_interval_join sel valAt 272465 4096 4096 qv57 qv56 qc57 qc56
def pairTotal280657_8192 := qv59+qv58
theorem okpairTotal280657_8192 : querySum sel valAt 280657 8192=pairTotal280657_8192 := pair_interval_join sel valAt 280657 4096 4096 qv59 qv58 qc59 qc58
def pairTotal272465_16384 := pairTotal280657_8192+pairTotal272465_8192
theorem okpairTotal272465_16384 : querySum sel valAt 272465 16384=pairTotal272465_16384 := pair_interval_join sel valAt 272465 8192 8192 pairTotal280657_8192 pairTotal272465_8192 okpairTotal280657_8192 okpairTotal272465_8192
def pairTotal288849_8192 := qv61+qv60
theorem okpairTotal288849_8192 : querySum sel valAt 288849 8192=pairTotal288849_8192 := pair_interval_join sel valAt 288849 4096 4096 qv61 qv60 qc61 qc60
def pairTotal297041_8192 := qv63+qv62
theorem okpairTotal297041_8192 : querySum sel valAt 297041 8192=pairTotal297041_8192 := pair_interval_join sel valAt 297041 4096 4096 qv63 qv62 qc63 qc62
def pairTotal288849_16384 := pairTotal297041_8192+pairTotal288849_8192
theorem okpairTotal288849_16384 : querySum sel valAt 288849 16384=pairTotal288849_16384 := pair_interval_join sel valAt 288849 8192 8192 pairTotal297041_8192 pairTotal288849_8192 okpairTotal297041_8192 okpairTotal288849_8192
def pairTotal272465_32768 := pairTotal288849_16384+pairTotal272465_16384
theorem okpairTotal272465_32768 : querySum sel valAt 272465 32768=pairTotal272465_32768 := pair_interval_join sel valAt 272465 16384 16384 pairTotal288849_16384 pairTotal272465_16384 okpairTotal288849_16384 okpairTotal272465_16384
def pairTotal239697_65536 := pairTotal272465_32768+pairTotal239697_32768
theorem okpairTotal239697_65536 : querySum sel valAt 239697 65536=pairTotal239697_65536 := pair_interval_join sel valAt 239697 32768 32768 pairTotal272465_32768 pairTotal239697_32768 okpairTotal272465_32768 okpairTotal239697_32768
def pairTotal174161_131072 := pairTotal239697_65536+pairTotal174161_65536
theorem okpairTotal174161_131072 : querySum sel valAt 174161 131072=pairTotal174161_131072 := pair_interval_join sel valAt 174161 65536 65536 pairTotal239697_65536 pairTotal174161_65536 okpairTotal239697_65536 okpairTotal174161_65536
def pairTotal43089_262144 := pairTotal174161_131072+pairTotal43089_131072
theorem okpairTotal43089_262144 : querySum sel valAt 43089 262144=pairTotal43089_262144 := pair_interval_join sel valAt 43089 131072 131072 pairTotal174161_131072 pairTotal43089_131072 okpairTotal174161_131072 okpairTotal43089_131072
def pairTotal305233_8192 := qv65+qv64
theorem okpairTotal305233_8192 : querySum sel valAt 305233 8192=pairTotal305233_8192 := pair_interval_join sel valAt 305233 4096 4096 qv65 qv64 qc65 qc64
def pairTotal313425_8192 := qv67+qv66
theorem okpairTotal313425_8192 : querySum sel valAt 313425 8192=pairTotal313425_8192 := pair_interval_join sel valAt 313425 4096 4096 qv67 qv66 qc67 qc66
def pairTotal305233_16384 := pairTotal313425_8192+pairTotal305233_8192
theorem okpairTotal305233_16384 : querySum sel valAt 305233 16384=pairTotal305233_16384 := pair_interval_join sel valAt 305233 8192 8192 pairTotal313425_8192 pairTotal305233_8192 okpairTotal313425_8192 okpairTotal305233_8192
def pairTotal321617_8192 := qv69+qv68
theorem okpairTotal321617_8192 : querySum sel valAt 321617 8192=pairTotal321617_8192 := pair_interval_join sel valAt 321617 4096 4096 qv69 qv68 qc69 qc68
def pairTotal329809_8192 := qv71+qv70
theorem okpairTotal329809_8192 : querySum sel valAt 329809 8192=pairTotal329809_8192 := pair_interval_join sel valAt 329809 4096 4096 qv71 qv70 qc71 qc70
def pairTotal321617_16384 := pairTotal329809_8192+pairTotal321617_8192
theorem okpairTotal321617_16384 : querySum sel valAt 321617 16384=pairTotal321617_16384 := pair_interval_join sel valAt 321617 8192 8192 pairTotal329809_8192 pairTotal321617_8192 okpairTotal329809_8192 okpairTotal321617_8192
def pairTotal305233_32768 := pairTotal321617_16384+pairTotal305233_16384
theorem okpairTotal305233_32768 : querySum sel valAt 305233 32768=pairTotal305233_32768 := pair_interval_join sel valAt 305233 16384 16384 pairTotal321617_16384 pairTotal305233_16384 okpairTotal321617_16384 okpairTotal305233_16384
def pairTotal338001_8192 := qv73+qv72
theorem okpairTotal338001_8192 : querySum sel valAt 338001 8192=pairTotal338001_8192 := pair_interval_join sel valAt 338001 4096 4096 qv73 qv72 qc73 qc72
def pairTotal346193_8192 := qv75+qv74
theorem okpairTotal346193_8192 : querySum sel valAt 346193 8192=pairTotal346193_8192 := pair_interval_join sel valAt 346193 4096 4096 qv75 qv74 qc75 qc74
def pairTotal338001_16384 := pairTotal346193_8192+pairTotal338001_8192
theorem okpairTotal338001_16384 : querySum sel valAt 338001 16384=pairTotal338001_16384 := pair_interval_join sel valAt 338001 8192 8192 pairTotal346193_8192 pairTotal338001_8192 okpairTotal346193_8192 okpairTotal338001_8192
def pairTotal354385_8192 := qv77+qv76
theorem okpairTotal354385_8192 : querySum sel valAt 354385 8192=pairTotal354385_8192 := pair_interval_join sel valAt 354385 4096 4096 qv77 qv76 qc77 qc76
def pairTotal362577_8192 := qv79+qv78
theorem okpairTotal362577_8192 : querySum sel valAt 362577 8192=pairTotal362577_8192 := pair_interval_join sel valAt 362577 4096 4096 qv79 qv78 qc79 qc78
def pairTotal354385_16384 := pairTotal362577_8192+pairTotal354385_8192
theorem okpairTotal354385_16384 : querySum sel valAt 354385 16384=pairTotal354385_16384 := pair_interval_join sel valAt 354385 8192 8192 pairTotal362577_8192 pairTotal354385_8192 okpairTotal362577_8192 okpairTotal354385_8192
def pairTotal338001_32768 := pairTotal354385_16384+pairTotal338001_16384
theorem okpairTotal338001_32768 : querySum sel valAt 338001 32768=pairTotal338001_32768 := pair_interval_join sel valAt 338001 16384 16384 pairTotal354385_16384 pairTotal338001_16384 okpairTotal354385_16384 okpairTotal338001_16384
def pairTotal305233_65536 := pairTotal338001_32768+pairTotal305233_32768
theorem okpairTotal305233_65536 : querySum sel valAt 305233 65536=pairTotal305233_65536 := pair_interval_join sel valAt 305233 32768 32768 pairTotal338001_32768 pairTotal305233_32768 okpairTotal338001_32768 okpairTotal305233_32768
def pairTotal370769_8192 := qv81+qv80
theorem okpairTotal370769_8192 : querySum sel valAt 370769 8192=pairTotal370769_8192 := pair_interval_join sel valAt 370769 4096 4096 qv81 qv80 qc81 qc80
def pairTotal378961_8192 := qv83+qv82
theorem okpairTotal378961_8192 : querySum sel valAt 378961 8192=pairTotal378961_8192 := pair_interval_join sel valAt 378961 4096 4096 qv83 qv82 qc83 qc82
def pairTotal370769_16384 := pairTotal378961_8192+pairTotal370769_8192
theorem okpairTotal370769_16384 : querySum sel valAt 370769 16384=pairTotal370769_16384 := pair_interval_join sel valAt 370769 8192 8192 pairTotal378961_8192 pairTotal370769_8192 okpairTotal378961_8192 okpairTotal370769_8192
def pairTotal387153_8192 := qv85+qv84
theorem okpairTotal387153_8192 : querySum sel valAt 387153 8192=pairTotal387153_8192 := pair_interval_join sel valAt 387153 4096 4096 qv85 qv84 qc85 qc84
def pairTotal395345_8192 := qv87+qv86
theorem okpairTotal395345_8192 : querySum sel valAt 395345 8192=pairTotal395345_8192 := pair_interval_join sel valAt 395345 4096 4096 qv87 qv86 qc87 qc86
def pairTotal387153_16384 := pairTotal395345_8192+pairTotal387153_8192
theorem okpairTotal387153_16384 : querySum sel valAt 387153 16384=pairTotal387153_16384 := pair_interval_join sel valAt 387153 8192 8192 pairTotal395345_8192 pairTotal387153_8192 okpairTotal395345_8192 okpairTotal387153_8192
def pairTotal370769_32768 := pairTotal387153_16384+pairTotal370769_16384
theorem okpairTotal370769_32768 : querySum sel valAt 370769 32768=pairTotal370769_32768 := pair_interval_join sel valAt 370769 16384 16384 pairTotal387153_16384 pairTotal370769_16384 okpairTotal387153_16384 okpairTotal370769_16384
def pairTotal403537_8192 := qv89+qv88
theorem okpairTotal403537_8192 : querySum sel valAt 403537 8192=pairTotal403537_8192 := pair_interval_join sel valAt 403537 4096 4096 qv89 qv88 qc89 qc88
def pairTotal411729_8192 := qv91+qv90
theorem okpairTotal411729_8192 : querySum sel valAt 411729 8192=pairTotal411729_8192 := pair_interval_join sel valAt 411729 4096 4096 qv91 qv90 qc91 qc90
def pairTotal403537_16384 := pairTotal411729_8192+pairTotal403537_8192
theorem okpairTotal403537_16384 : querySum sel valAt 403537 16384=pairTotal403537_16384 := pair_interval_join sel valAt 403537 8192 8192 pairTotal411729_8192 pairTotal403537_8192 okpairTotal411729_8192 okpairTotal403537_8192
def pairTotal419921_8192 := qv93+qv92
theorem okpairTotal419921_8192 : querySum sel valAt 419921 8192=pairTotal419921_8192 := pair_interval_join sel valAt 419921 4096 4096 qv93 qv92 qc93 qc92
def pairTotal428113_8192 := qv95+qv94
theorem okpairTotal428113_8192 : querySum sel valAt 428113 8192=pairTotal428113_8192 := pair_interval_join sel valAt 428113 4096 4096 qv95 qv94 qc95 qc94
def pairTotal419921_16384 := pairTotal428113_8192+pairTotal419921_8192
theorem okpairTotal419921_16384 : querySum sel valAt 419921 16384=pairTotal419921_16384 := pair_interval_join sel valAt 419921 8192 8192 pairTotal428113_8192 pairTotal419921_8192 okpairTotal428113_8192 okpairTotal419921_8192
def pairTotal403537_32768 := pairTotal419921_16384+pairTotal403537_16384
theorem okpairTotal403537_32768 : querySum sel valAt 403537 32768=pairTotal403537_32768 := pair_interval_join sel valAt 403537 16384 16384 pairTotal419921_16384 pairTotal403537_16384 okpairTotal419921_16384 okpairTotal403537_16384
def pairTotal370769_65536 := pairTotal403537_32768+pairTotal370769_32768
theorem okpairTotal370769_65536 : querySum sel valAt 370769 65536=pairTotal370769_65536 := pair_interval_join sel valAt 370769 32768 32768 pairTotal403537_32768 pairTotal370769_32768 okpairTotal403537_32768 okpairTotal370769_32768
def pairTotal305233_131072 := pairTotal370769_65536+pairTotal305233_65536
theorem okpairTotal305233_131072 : querySum sel valAt 305233 131072=pairTotal305233_131072 := pair_interval_join sel valAt 305233 65536 65536 pairTotal370769_65536 pairTotal305233_65536 okpairTotal370769_65536 okpairTotal305233_65536
def pairTotal436305_8192 := qv97+qv96
theorem okpairTotal436305_8192 : querySum sel valAt 436305 8192=pairTotal436305_8192 := pair_interval_join sel valAt 436305 4096 4096 qv97 qv96 qc97 qc96
def pairTotal444497_8192 := qv99+qv98
theorem okpairTotal444497_8192 : querySum sel valAt 444497 8192=pairTotal444497_8192 := pair_interval_join sel valAt 444497 4096 4096 qv99 qv98 qc99 qc98
def pairTotal436305_16384 := pairTotal444497_8192+pairTotal436305_8192
theorem okpairTotal436305_16384 : querySum sel valAt 436305 16384=pairTotal436305_16384 := pair_interval_join sel valAt 436305 8192 8192 pairTotal444497_8192 pairTotal436305_8192 okpairTotal444497_8192 okpairTotal436305_8192
def pairTotal452689_8192 := qv101+qv100
theorem okpairTotal452689_8192 : querySum sel valAt 452689 8192=pairTotal452689_8192 := pair_interval_join sel valAt 452689 4096 4096 qv101 qv100 qc101 qc100
def pairTotal460881_8192 := qv103+qv102
theorem okpairTotal460881_8192 : querySum sel valAt 460881 8192=pairTotal460881_8192 := pair_interval_join sel valAt 460881 4096 4096 qv103 qv102 qc103 qc102
def pairTotal452689_16384 := pairTotal460881_8192+pairTotal452689_8192
theorem okpairTotal452689_16384 : querySum sel valAt 452689 16384=pairTotal452689_16384 := pair_interval_join sel valAt 452689 8192 8192 pairTotal460881_8192 pairTotal452689_8192 okpairTotal460881_8192 okpairTotal452689_8192
def pairTotal436305_32768 := pairTotal452689_16384+pairTotal436305_16384
theorem okpairTotal436305_32768 : querySum sel valAt 436305 32768=pairTotal436305_32768 := pair_interval_join sel valAt 436305 16384 16384 pairTotal452689_16384 pairTotal436305_16384 okpairTotal452689_16384 okpairTotal436305_16384
def pairTotal469073_8192 := qv105+qv104
theorem okpairTotal469073_8192 : querySum sel valAt 469073 8192=pairTotal469073_8192 := pair_interval_join sel valAt 469073 4096 4096 qv105 qv104 qc105 qc104
def pairTotal477265_8192 := qv107+qv106
theorem okpairTotal477265_8192 : querySum sel valAt 477265 8192=pairTotal477265_8192 := pair_interval_join sel valAt 477265 4096 4096 qv107 qv106 qc107 qc106
def pairTotal469073_16384 := pairTotal477265_8192+pairTotal469073_8192
theorem okpairTotal469073_16384 : querySum sel valAt 469073 16384=pairTotal469073_16384 := pair_interval_join sel valAt 469073 8192 8192 pairTotal477265_8192 pairTotal469073_8192 okpairTotal477265_8192 okpairTotal469073_8192
def pairTotal485457_8192 := qv109+qv108
theorem okpairTotal485457_8192 : querySum sel valAt 485457 8192=pairTotal485457_8192 := pair_interval_join sel valAt 485457 4096 4096 qv109 qv108 qc109 qc108
def pairTotal493649_8192 := qv111+qv110
theorem okpairTotal493649_8192 : querySum sel valAt 493649 8192=pairTotal493649_8192 := pair_interval_join sel valAt 493649 4096 4096 qv111 qv110 qc111 qc110
def pairTotal485457_16384 := pairTotal493649_8192+pairTotal485457_8192
theorem okpairTotal485457_16384 : querySum sel valAt 485457 16384=pairTotal485457_16384 := pair_interval_join sel valAt 485457 8192 8192 pairTotal493649_8192 pairTotal485457_8192 okpairTotal493649_8192 okpairTotal485457_8192
def pairTotal469073_32768 := pairTotal485457_16384+pairTotal469073_16384
theorem okpairTotal469073_32768 : querySum sel valAt 469073 32768=pairTotal469073_32768 := pair_interval_join sel valAt 469073 16384 16384 pairTotal485457_16384 pairTotal469073_16384 okpairTotal485457_16384 okpairTotal469073_16384
def pairTotal436305_65536 := pairTotal469073_32768+pairTotal436305_32768
theorem okpairTotal436305_65536 : querySum sel valAt 436305 65536=pairTotal436305_65536 := pair_interval_join sel valAt 436305 32768 32768 pairTotal469073_32768 pairTotal436305_32768 okpairTotal469073_32768 okpairTotal436305_32768
def pairTotal501841_8192 := qv113+qv112
theorem okpairTotal501841_8192 : querySum sel valAt 501841 8192=pairTotal501841_8192 := pair_interval_join sel valAt 501841 4096 4096 qv113 qv112 qc113 qc112
def pairTotal510033_8192 := qv115+qv114
theorem okpairTotal510033_8192 : querySum sel valAt 510033 8192=pairTotal510033_8192 := pair_interval_join sel valAt 510033 4096 4096 qv115 qv114 qc115 qc114
def pairTotal501841_16384 := pairTotal510033_8192+pairTotal501841_8192
theorem okpairTotal501841_16384 : querySum sel valAt 501841 16384=pairTotal501841_16384 := pair_interval_join sel valAt 501841 8192 8192 pairTotal510033_8192 pairTotal501841_8192 okpairTotal510033_8192 okpairTotal501841_8192
def pairTotal518225_8192 := qv117+qv116
theorem okpairTotal518225_8192 : querySum sel valAt 518225 8192=pairTotal518225_8192 := pair_interval_join sel valAt 518225 4096 4096 qv117 qv116 qc117 qc116
def pairTotal526417_8192 := qv119+qv118
theorem okpairTotal526417_8192 : querySum sel valAt 526417 8192=pairTotal526417_8192 := pair_interval_join sel valAt 526417 4096 4096 qv119 qv118 qc119 qc118
def pairTotal518225_16384 := pairTotal526417_8192+pairTotal518225_8192
theorem okpairTotal518225_16384 : querySum sel valAt 518225 16384=pairTotal518225_16384 := pair_interval_join sel valAt 518225 8192 8192 pairTotal526417_8192 pairTotal518225_8192 okpairTotal526417_8192 okpairTotal518225_8192
def pairTotal501841_32768 := pairTotal518225_16384+pairTotal501841_16384
theorem okpairTotal501841_32768 : querySum sel valAt 501841 32768=pairTotal501841_32768 := pair_interval_join sel valAt 501841 16384 16384 pairTotal518225_16384 pairTotal501841_16384 okpairTotal518225_16384 okpairTotal501841_16384
def pairTotal534609_8192 := qv121+qv120
theorem okpairTotal534609_8192 : querySum sel valAt 534609 8192=pairTotal534609_8192 := pair_interval_join sel valAt 534609 4096 4096 qv121 qv120 qc121 qc120
def pairTotal542801_8192 := qv123+qv122
theorem okpairTotal542801_8192 : querySum sel valAt 542801 8192=pairTotal542801_8192 := pair_interval_join sel valAt 542801 4096 4096 qv123 qv122 qc123 qc122
def pairTotal534609_16384 := pairTotal542801_8192+pairTotal534609_8192
theorem okpairTotal534609_16384 : querySum sel valAt 534609 16384=pairTotal534609_16384 := pair_interval_join sel valAt 534609 8192 8192 pairTotal542801_8192 pairTotal534609_8192 okpairTotal542801_8192 okpairTotal534609_8192
def pairTotal550993_8192 := qv125+qv124
theorem okpairTotal550993_8192 : querySum sel valAt 550993 8192=pairTotal550993_8192 := pair_interval_join sel valAt 550993 4096 4096 qv125 qv124 qc125 qc124
def pairTotal559185_8192 := qv127+qv126
theorem okpairTotal559185_8192 : querySum sel valAt 559185 8192=pairTotal559185_8192 := pair_interval_join sel valAt 559185 4096 4096 qv127 qv126 qc127 qc126
def pairTotal550993_16384 := pairTotal559185_8192+pairTotal550993_8192
theorem okpairTotal550993_16384 : querySum sel valAt 550993 16384=pairTotal550993_16384 := pair_interval_join sel valAt 550993 8192 8192 pairTotal559185_8192 pairTotal550993_8192 okpairTotal559185_8192 okpairTotal550993_8192
def pairTotal534609_32768 := pairTotal550993_16384+pairTotal534609_16384
theorem okpairTotal534609_32768 : querySum sel valAt 534609 32768=pairTotal534609_32768 := pair_interval_join sel valAt 534609 16384 16384 pairTotal550993_16384 pairTotal534609_16384 okpairTotal550993_16384 okpairTotal534609_16384
def pairTotal501841_65536 := pairTotal534609_32768+pairTotal501841_32768
theorem okpairTotal501841_65536 : querySum sel valAt 501841 65536=pairTotal501841_65536 := pair_interval_join sel valAt 501841 32768 32768 pairTotal534609_32768 pairTotal501841_32768 okpairTotal534609_32768 okpairTotal501841_32768
def pairTotal436305_131072 := pairTotal501841_65536+pairTotal436305_65536
theorem okpairTotal436305_131072 : querySum sel valAt 436305 131072=pairTotal436305_131072 := pair_interval_join sel valAt 436305 65536 65536 pairTotal501841_65536 pairTotal436305_65536 okpairTotal501841_65536 okpairTotal436305_65536
def pairTotal305233_262144 := pairTotal436305_131072+pairTotal305233_131072
theorem okpairTotal305233_262144 : querySum sel valAt 305233 262144=pairTotal305233_262144 := pair_interval_join sel valAt 305233 131072 131072 pairTotal436305_131072 pairTotal305233_131072 okpairTotal436305_131072 okpairTotal305233_131072
def pairTotal43089_524288 := pairTotal305233_262144+pairTotal43089_262144
theorem okpairTotal43089_524288 : querySum sel valAt 43089 524288=pairTotal43089_524288 := pair_interval_join sel valAt 43089 262144 262144 pairTotal305233_262144 pairTotal43089_262144 okpairTotal305233_262144 okpairTotal43089_262144
end FiroozCount.WordCert13
