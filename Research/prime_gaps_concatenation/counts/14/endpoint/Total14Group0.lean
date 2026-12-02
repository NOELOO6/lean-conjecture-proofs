import PairGroups
import Word14Q0
import Word14Q1
import Word14Q2
import Word14Q3
import Word14Q4
import Word14Q5
import Word14Q6
import Word14Q7
import Word14Q8
import Word14Q9
import Word14Q10
import Word14Q11
import Word14Q12
import Word14Q13
import Word14Q14
import Word14Q15
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal92833_8192 := qv1+qv0
theorem okpairTotal92833_8192 : querySum sel valAt 92833 8192=pairTotal92833_8192 := pair_interval_join sel valAt 92833 4096 4096 qv1 qv0 qc1 qc0
def pairTotal101025_8192 := qv3+qv2
theorem okpairTotal101025_8192 : querySum sel valAt 101025 8192=pairTotal101025_8192 := pair_interval_join sel valAt 101025 4096 4096 qv3 qv2 qc3 qc2
def pairTotal92833_16384 := pairTotal101025_8192+pairTotal92833_8192
theorem okpairTotal92833_16384 : querySum sel valAt 92833 16384=pairTotal92833_16384 := pair_interval_join sel valAt 92833 8192 8192 pairTotal101025_8192 pairTotal92833_8192 okpairTotal101025_8192 okpairTotal92833_8192
def pairTotal109217_8192 := qv5+qv4
theorem okpairTotal109217_8192 : querySum sel valAt 109217 8192=pairTotal109217_8192 := pair_interval_join sel valAt 109217 4096 4096 qv5 qv4 qc5 qc4
def pairTotal117409_8192 := qv7+qv6
theorem okpairTotal117409_8192 : querySum sel valAt 117409 8192=pairTotal117409_8192 := pair_interval_join sel valAt 117409 4096 4096 qv7 qv6 qc7 qc6
def pairTotal109217_16384 := pairTotal117409_8192+pairTotal109217_8192
theorem okpairTotal109217_16384 : querySum sel valAt 109217 16384=pairTotal109217_16384 := pair_interval_join sel valAt 109217 8192 8192 pairTotal117409_8192 pairTotal109217_8192 okpairTotal117409_8192 okpairTotal109217_8192
def pairTotal92833_32768 := pairTotal109217_16384+pairTotal92833_16384
theorem okpairTotal92833_32768 : querySum sel valAt 92833 32768=pairTotal92833_32768 := pair_interval_join sel valAt 92833 16384 16384 pairTotal109217_16384 pairTotal92833_16384 okpairTotal109217_16384 okpairTotal92833_16384
def pairTotal125601_8192 := qv9+qv8
theorem okpairTotal125601_8192 : querySum sel valAt 125601 8192=pairTotal125601_8192 := pair_interval_join sel valAt 125601 4096 4096 qv9 qv8 qc9 qc8
def pairTotal133793_8192 := qv11+qv10
theorem okpairTotal133793_8192 : querySum sel valAt 133793 8192=pairTotal133793_8192 := pair_interval_join sel valAt 133793 4096 4096 qv11 qv10 qc11 qc10
def pairTotal125601_16384 := pairTotal133793_8192+pairTotal125601_8192
theorem okpairTotal125601_16384 : querySum sel valAt 125601 16384=pairTotal125601_16384 := pair_interval_join sel valAt 125601 8192 8192 pairTotal133793_8192 pairTotal125601_8192 okpairTotal133793_8192 okpairTotal125601_8192
def pairTotal141985_8192 := qv13+qv12
theorem okpairTotal141985_8192 : querySum sel valAt 141985 8192=pairTotal141985_8192 := pair_interval_join sel valAt 141985 4096 4096 qv13 qv12 qc13 qc12
def pairTotal150177_8192 := qv15+qv14
theorem okpairTotal150177_8192 : querySum sel valAt 150177 8192=pairTotal150177_8192 := pair_interval_join sel valAt 150177 4096 4096 qv15 qv14 qc15 qc14
def pairTotal141985_16384 := pairTotal150177_8192+pairTotal141985_8192
theorem okpairTotal141985_16384 : querySum sel valAt 141985 16384=pairTotal141985_16384 := pair_interval_join sel valAt 141985 8192 8192 pairTotal150177_8192 pairTotal141985_8192 okpairTotal150177_8192 okpairTotal141985_8192
def pairTotal125601_32768 := pairTotal141985_16384+pairTotal125601_16384
theorem okpairTotal125601_32768 : querySum sel valAt 125601 32768=pairTotal125601_32768 := pair_interval_join sel valAt 125601 16384 16384 pairTotal141985_16384 pairTotal125601_16384 okpairTotal141985_16384 okpairTotal125601_16384
def pairTotal92833_65536 := pairTotal125601_32768+pairTotal92833_32768
theorem okpairTotal92833_65536 : querySum sel valAt 92833 65536=pairTotal92833_65536 := pair_interval_join sel valAt 92833 32768 32768 pairTotal125601_32768 pairTotal92833_32768 okpairTotal125601_32768 okpairTotal92833_32768
def pairTotal158369_8192 := qv17+qv16
theorem okpairTotal158369_8192 : querySum sel valAt 158369 8192=pairTotal158369_8192 := pair_interval_join sel valAt 158369 4096 4096 qv17 qv16 qc17 qc16
def pairTotal166561_8192 := qv19+qv18
theorem okpairTotal166561_8192 : querySum sel valAt 166561 8192=pairTotal166561_8192 := pair_interval_join sel valAt 166561 4096 4096 qv19 qv18 qc19 qc18
def pairTotal158369_16384 := pairTotal166561_8192+pairTotal158369_8192
theorem okpairTotal158369_16384 : querySum sel valAt 158369 16384=pairTotal158369_16384 := pair_interval_join sel valAt 158369 8192 8192 pairTotal166561_8192 pairTotal158369_8192 okpairTotal166561_8192 okpairTotal158369_8192
def pairTotal174753_8192 := qv21+qv20
theorem okpairTotal174753_8192 : querySum sel valAt 174753 8192=pairTotal174753_8192 := pair_interval_join sel valAt 174753 4096 4096 qv21 qv20 qc21 qc20
def pairTotal182945_8192 := qv23+qv22
theorem okpairTotal182945_8192 : querySum sel valAt 182945 8192=pairTotal182945_8192 := pair_interval_join sel valAt 182945 4096 4096 qv23 qv22 qc23 qc22
def pairTotal174753_16384 := pairTotal182945_8192+pairTotal174753_8192
theorem okpairTotal174753_16384 : querySum sel valAt 174753 16384=pairTotal174753_16384 := pair_interval_join sel valAt 174753 8192 8192 pairTotal182945_8192 pairTotal174753_8192 okpairTotal182945_8192 okpairTotal174753_8192
def pairTotal158369_32768 := pairTotal174753_16384+pairTotal158369_16384
theorem okpairTotal158369_32768 : querySum sel valAt 158369 32768=pairTotal158369_32768 := pair_interval_join sel valAt 158369 16384 16384 pairTotal174753_16384 pairTotal158369_16384 okpairTotal174753_16384 okpairTotal158369_16384
def pairTotal191137_8192 := qv25+qv24
theorem okpairTotal191137_8192 : querySum sel valAt 191137 8192=pairTotal191137_8192 := pair_interval_join sel valAt 191137 4096 4096 qv25 qv24 qc25 qc24
def pairTotal199329_8192 := qv27+qv26
theorem okpairTotal199329_8192 : querySum sel valAt 199329 8192=pairTotal199329_8192 := pair_interval_join sel valAt 199329 4096 4096 qv27 qv26 qc27 qc26
def pairTotal191137_16384 := pairTotal199329_8192+pairTotal191137_8192
theorem okpairTotal191137_16384 : querySum sel valAt 191137 16384=pairTotal191137_16384 := pair_interval_join sel valAt 191137 8192 8192 pairTotal199329_8192 pairTotal191137_8192 okpairTotal199329_8192 okpairTotal191137_8192
def pairTotal207521_8192 := qv29+qv28
theorem okpairTotal207521_8192 : querySum sel valAt 207521 8192=pairTotal207521_8192 := pair_interval_join sel valAt 207521 4096 4096 qv29 qv28 qc29 qc28
def pairTotal215713_8192 := qv31+qv30
theorem okpairTotal215713_8192 : querySum sel valAt 215713 8192=pairTotal215713_8192 := pair_interval_join sel valAt 215713 4096 4096 qv31 qv30 qc31 qc30
def pairTotal207521_16384 := pairTotal215713_8192+pairTotal207521_8192
theorem okpairTotal207521_16384 : querySum sel valAt 207521 16384=pairTotal207521_16384 := pair_interval_join sel valAt 207521 8192 8192 pairTotal215713_8192 pairTotal207521_8192 okpairTotal215713_8192 okpairTotal207521_8192
def pairTotal191137_32768 := pairTotal207521_16384+pairTotal191137_16384
theorem okpairTotal191137_32768 : querySum sel valAt 191137 32768=pairTotal191137_32768 := pair_interval_join sel valAt 191137 16384 16384 pairTotal207521_16384 pairTotal191137_16384 okpairTotal207521_16384 okpairTotal191137_16384
def pairTotal158369_65536 := pairTotal191137_32768+pairTotal158369_32768
theorem okpairTotal158369_65536 : querySum sel valAt 158369 65536=pairTotal158369_65536 := pair_interval_join sel valAt 158369 32768 32768 pairTotal191137_32768 pairTotal158369_32768 okpairTotal191137_32768 okpairTotal158369_32768
def pairTotal92833_131072 := pairTotal158369_65536+pairTotal92833_65536
theorem okpairTotal92833_131072 : querySum sel valAt 92833 131072=pairTotal92833_131072 := pair_interval_join sel valAt 92833 65536 65536 pairTotal158369_65536 pairTotal92833_65536 okpairTotal158369_65536 okpairTotal92833_65536
def pairTotal223905_8192 := qv33+qv32
theorem okpairTotal223905_8192 : querySum sel valAt 223905 8192=pairTotal223905_8192 := pair_interval_join sel valAt 223905 4096 4096 qv33 qv32 qc33 qc32
def pairTotal232097_8192 := qv35+qv34
theorem okpairTotal232097_8192 : querySum sel valAt 232097 8192=pairTotal232097_8192 := pair_interval_join sel valAt 232097 4096 4096 qv35 qv34 qc35 qc34
def pairTotal223905_16384 := pairTotal232097_8192+pairTotal223905_8192
theorem okpairTotal223905_16384 : querySum sel valAt 223905 16384=pairTotal223905_16384 := pair_interval_join sel valAt 223905 8192 8192 pairTotal232097_8192 pairTotal223905_8192 okpairTotal232097_8192 okpairTotal223905_8192
def pairTotal240289_8192 := qv37+qv36
theorem okpairTotal240289_8192 : querySum sel valAt 240289 8192=pairTotal240289_8192 := pair_interval_join sel valAt 240289 4096 4096 qv37 qv36 qc37 qc36
def pairTotal248481_8192 := qv39+qv38
theorem okpairTotal248481_8192 : querySum sel valAt 248481 8192=pairTotal248481_8192 := pair_interval_join sel valAt 248481 4096 4096 qv39 qv38 qc39 qc38
def pairTotal240289_16384 := pairTotal248481_8192+pairTotal240289_8192
theorem okpairTotal240289_16384 : querySum sel valAt 240289 16384=pairTotal240289_16384 := pair_interval_join sel valAt 240289 8192 8192 pairTotal248481_8192 pairTotal240289_8192 okpairTotal248481_8192 okpairTotal240289_8192
def pairTotal223905_32768 := pairTotal240289_16384+pairTotal223905_16384
theorem okpairTotal223905_32768 : querySum sel valAt 223905 32768=pairTotal223905_32768 := pair_interval_join sel valAt 223905 16384 16384 pairTotal240289_16384 pairTotal223905_16384 okpairTotal240289_16384 okpairTotal223905_16384
def pairTotal256673_8192 := qv41+qv40
theorem okpairTotal256673_8192 : querySum sel valAt 256673 8192=pairTotal256673_8192 := pair_interval_join sel valAt 256673 4096 4096 qv41 qv40 qc41 qc40
def pairTotal264865_8192 := qv43+qv42
theorem okpairTotal264865_8192 : querySum sel valAt 264865 8192=pairTotal264865_8192 := pair_interval_join sel valAt 264865 4096 4096 qv43 qv42 qc43 qc42
def pairTotal256673_16384 := pairTotal264865_8192+pairTotal256673_8192
theorem okpairTotal256673_16384 : querySum sel valAt 256673 16384=pairTotal256673_16384 := pair_interval_join sel valAt 256673 8192 8192 pairTotal264865_8192 pairTotal256673_8192 okpairTotal264865_8192 okpairTotal256673_8192
def pairTotal273057_8192 := qv45+qv44
theorem okpairTotal273057_8192 : querySum sel valAt 273057 8192=pairTotal273057_8192 := pair_interval_join sel valAt 273057 4096 4096 qv45 qv44 qc45 qc44
def pairTotal281249_8192 := qv47+qv46
theorem okpairTotal281249_8192 : querySum sel valAt 281249 8192=pairTotal281249_8192 := pair_interval_join sel valAt 281249 4096 4096 qv47 qv46 qc47 qc46
def pairTotal273057_16384 := pairTotal281249_8192+pairTotal273057_8192
theorem okpairTotal273057_16384 : querySum sel valAt 273057 16384=pairTotal273057_16384 := pair_interval_join sel valAt 273057 8192 8192 pairTotal281249_8192 pairTotal273057_8192 okpairTotal281249_8192 okpairTotal273057_8192
def pairTotal256673_32768 := pairTotal273057_16384+pairTotal256673_16384
theorem okpairTotal256673_32768 : querySum sel valAt 256673 32768=pairTotal256673_32768 := pair_interval_join sel valAt 256673 16384 16384 pairTotal273057_16384 pairTotal256673_16384 okpairTotal273057_16384 okpairTotal256673_16384
def pairTotal223905_65536 := pairTotal256673_32768+pairTotal223905_32768
theorem okpairTotal223905_65536 : querySum sel valAt 223905 65536=pairTotal223905_65536 := pair_interval_join sel valAt 223905 32768 32768 pairTotal256673_32768 pairTotal223905_32768 okpairTotal256673_32768 okpairTotal223905_32768
def pairTotal289441_8192 := qv49+qv48
theorem okpairTotal289441_8192 : querySum sel valAt 289441 8192=pairTotal289441_8192 := pair_interval_join sel valAt 289441 4096 4096 qv49 qv48 qc49 qc48
def pairTotal297633_8192 := qv51+qv50
theorem okpairTotal297633_8192 : querySum sel valAt 297633 8192=pairTotal297633_8192 := pair_interval_join sel valAt 297633 4096 4096 qv51 qv50 qc51 qc50
def pairTotal289441_16384 := pairTotal297633_8192+pairTotal289441_8192
theorem okpairTotal289441_16384 : querySum sel valAt 289441 16384=pairTotal289441_16384 := pair_interval_join sel valAt 289441 8192 8192 pairTotal297633_8192 pairTotal289441_8192 okpairTotal297633_8192 okpairTotal289441_8192
def pairTotal305825_8192 := qv53+qv52
theorem okpairTotal305825_8192 : querySum sel valAt 305825 8192=pairTotal305825_8192 := pair_interval_join sel valAt 305825 4096 4096 qv53 qv52 qc53 qc52
def pairTotal314017_8192 := qv55+qv54
theorem okpairTotal314017_8192 : querySum sel valAt 314017 8192=pairTotal314017_8192 := pair_interval_join sel valAt 314017 4096 4096 qv55 qv54 qc55 qc54
def pairTotal305825_16384 := pairTotal314017_8192+pairTotal305825_8192
theorem okpairTotal305825_16384 : querySum sel valAt 305825 16384=pairTotal305825_16384 := pair_interval_join sel valAt 305825 8192 8192 pairTotal314017_8192 pairTotal305825_8192 okpairTotal314017_8192 okpairTotal305825_8192
def pairTotal289441_32768 := pairTotal305825_16384+pairTotal289441_16384
theorem okpairTotal289441_32768 : querySum sel valAt 289441 32768=pairTotal289441_32768 := pair_interval_join sel valAt 289441 16384 16384 pairTotal305825_16384 pairTotal289441_16384 okpairTotal305825_16384 okpairTotal289441_16384
def pairTotal322209_8192 := qv57+qv56
theorem okpairTotal322209_8192 : querySum sel valAt 322209 8192=pairTotal322209_8192 := pair_interval_join sel valAt 322209 4096 4096 qv57 qv56 qc57 qc56
def pairTotal330401_8192 := qv59+qv58
theorem okpairTotal330401_8192 : querySum sel valAt 330401 8192=pairTotal330401_8192 := pair_interval_join sel valAt 330401 4096 4096 qv59 qv58 qc59 qc58
def pairTotal322209_16384 := pairTotal330401_8192+pairTotal322209_8192
theorem okpairTotal322209_16384 : querySum sel valAt 322209 16384=pairTotal322209_16384 := pair_interval_join sel valAt 322209 8192 8192 pairTotal330401_8192 pairTotal322209_8192 okpairTotal330401_8192 okpairTotal322209_8192
def pairTotal338593_8192 := qv61+qv60
theorem okpairTotal338593_8192 : querySum sel valAt 338593 8192=pairTotal338593_8192 := pair_interval_join sel valAt 338593 4096 4096 qv61 qv60 qc61 qc60
def pairTotal346785_8192 := qv63+qv62
theorem okpairTotal346785_8192 : querySum sel valAt 346785 8192=pairTotal346785_8192 := pair_interval_join sel valAt 346785 4096 4096 qv63 qv62 qc63 qc62
def pairTotal338593_16384 := pairTotal346785_8192+pairTotal338593_8192
theorem okpairTotal338593_16384 : querySum sel valAt 338593 16384=pairTotal338593_16384 := pair_interval_join sel valAt 338593 8192 8192 pairTotal346785_8192 pairTotal338593_8192 okpairTotal346785_8192 okpairTotal338593_8192
def pairTotal322209_32768 := pairTotal338593_16384+pairTotal322209_16384
theorem okpairTotal322209_32768 : querySum sel valAt 322209 32768=pairTotal322209_32768 := pair_interval_join sel valAt 322209 16384 16384 pairTotal338593_16384 pairTotal322209_16384 okpairTotal338593_16384 okpairTotal322209_16384
def pairTotal289441_65536 := pairTotal322209_32768+pairTotal289441_32768
theorem okpairTotal289441_65536 : querySum sel valAt 289441 65536=pairTotal289441_65536 := pair_interval_join sel valAt 289441 32768 32768 pairTotal322209_32768 pairTotal289441_32768 okpairTotal322209_32768 okpairTotal289441_32768
def pairTotal223905_131072 := pairTotal289441_65536+pairTotal223905_65536
theorem okpairTotal223905_131072 : querySum sel valAt 223905 131072=pairTotal223905_131072 := pair_interval_join sel valAt 223905 65536 65536 pairTotal289441_65536 pairTotal223905_65536 okpairTotal289441_65536 okpairTotal223905_65536
def pairTotal92833_262144 := pairTotal223905_131072+pairTotal92833_131072
theorem okpairTotal92833_262144 : querySum sel valAt 92833 262144=pairTotal92833_262144 := pair_interval_join sel valAt 92833 131072 131072 pairTotal223905_131072 pairTotal92833_131072 okpairTotal223905_131072 okpairTotal92833_131072
def pairTotal354977_8192 := qv65+qv64
theorem okpairTotal354977_8192 : querySum sel valAt 354977 8192=pairTotal354977_8192 := pair_interval_join sel valAt 354977 4096 4096 qv65 qv64 qc65 qc64
def pairTotal363169_8192 := qv67+qv66
theorem okpairTotal363169_8192 : querySum sel valAt 363169 8192=pairTotal363169_8192 := pair_interval_join sel valAt 363169 4096 4096 qv67 qv66 qc67 qc66
def pairTotal354977_16384 := pairTotal363169_8192+pairTotal354977_8192
theorem okpairTotal354977_16384 : querySum sel valAt 354977 16384=pairTotal354977_16384 := pair_interval_join sel valAt 354977 8192 8192 pairTotal363169_8192 pairTotal354977_8192 okpairTotal363169_8192 okpairTotal354977_8192
def pairTotal371361_8192 := qv69+qv68
theorem okpairTotal371361_8192 : querySum sel valAt 371361 8192=pairTotal371361_8192 := pair_interval_join sel valAt 371361 4096 4096 qv69 qv68 qc69 qc68
def pairTotal379553_8192 := qv71+qv70
theorem okpairTotal379553_8192 : querySum sel valAt 379553 8192=pairTotal379553_8192 := pair_interval_join sel valAt 379553 4096 4096 qv71 qv70 qc71 qc70
def pairTotal371361_16384 := pairTotal379553_8192+pairTotal371361_8192
theorem okpairTotal371361_16384 : querySum sel valAt 371361 16384=pairTotal371361_16384 := pair_interval_join sel valAt 371361 8192 8192 pairTotal379553_8192 pairTotal371361_8192 okpairTotal379553_8192 okpairTotal371361_8192
def pairTotal354977_32768 := pairTotal371361_16384+pairTotal354977_16384
theorem okpairTotal354977_32768 : querySum sel valAt 354977 32768=pairTotal354977_32768 := pair_interval_join sel valAt 354977 16384 16384 pairTotal371361_16384 pairTotal354977_16384 okpairTotal371361_16384 okpairTotal354977_16384
def pairTotal387745_8192 := qv73+qv72
theorem okpairTotal387745_8192 : querySum sel valAt 387745 8192=pairTotal387745_8192 := pair_interval_join sel valAt 387745 4096 4096 qv73 qv72 qc73 qc72
def pairTotal395937_8192 := qv75+qv74
theorem okpairTotal395937_8192 : querySum sel valAt 395937 8192=pairTotal395937_8192 := pair_interval_join sel valAt 395937 4096 4096 qv75 qv74 qc75 qc74
def pairTotal387745_16384 := pairTotal395937_8192+pairTotal387745_8192
theorem okpairTotal387745_16384 : querySum sel valAt 387745 16384=pairTotal387745_16384 := pair_interval_join sel valAt 387745 8192 8192 pairTotal395937_8192 pairTotal387745_8192 okpairTotal395937_8192 okpairTotal387745_8192
def pairTotal404129_8192 := qv77+qv76
theorem okpairTotal404129_8192 : querySum sel valAt 404129 8192=pairTotal404129_8192 := pair_interval_join sel valAt 404129 4096 4096 qv77 qv76 qc77 qc76
def pairTotal412321_8192 := qv79+qv78
theorem okpairTotal412321_8192 : querySum sel valAt 412321 8192=pairTotal412321_8192 := pair_interval_join sel valAt 412321 4096 4096 qv79 qv78 qc79 qc78
def pairTotal404129_16384 := pairTotal412321_8192+pairTotal404129_8192
theorem okpairTotal404129_16384 : querySum sel valAt 404129 16384=pairTotal404129_16384 := pair_interval_join sel valAt 404129 8192 8192 pairTotal412321_8192 pairTotal404129_8192 okpairTotal412321_8192 okpairTotal404129_8192
def pairTotal387745_32768 := pairTotal404129_16384+pairTotal387745_16384
theorem okpairTotal387745_32768 : querySum sel valAt 387745 32768=pairTotal387745_32768 := pair_interval_join sel valAt 387745 16384 16384 pairTotal404129_16384 pairTotal387745_16384 okpairTotal404129_16384 okpairTotal387745_16384
def pairTotal354977_65536 := pairTotal387745_32768+pairTotal354977_32768
theorem okpairTotal354977_65536 : querySum sel valAt 354977 65536=pairTotal354977_65536 := pair_interval_join sel valAt 354977 32768 32768 pairTotal387745_32768 pairTotal354977_32768 okpairTotal387745_32768 okpairTotal354977_32768
def pairTotal420513_8192 := qv81+qv80
theorem okpairTotal420513_8192 : querySum sel valAt 420513 8192=pairTotal420513_8192 := pair_interval_join sel valAt 420513 4096 4096 qv81 qv80 qc81 qc80
def pairTotal428705_8192 := qv83+qv82
theorem okpairTotal428705_8192 : querySum sel valAt 428705 8192=pairTotal428705_8192 := pair_interval_join sel valAt 428705 4096 4096 qv83 qv82 qc83 qc82
def pairTotal420513_16384 := pairTotal428705_8192+pairTotal420513_8192
theorem okpairTotal420513_16384 : querySum sel valAt 420513 16384=pairTotal420513_16384 := pair_interval_join sel valAt 420513 8192 8192 pairTotal428705_8192 pairTotal420513_8192 okpairTotal428705_8192 okpairTotal420513_8192
def pairTotal436897_8192 := qv85+qv84
theorem okpairTotal436897_8192 : querySum sel valAt 436897 8192=pairTotal436897_8192 := pair_interval_join sel valAt 436897 4096 4096 qv85 qv84 qc85 qc84
def pairTotal445089_8192 := qv87+qv86
theorem okpairTotal445089_8192 : querySum sel valAt 445089 8192=pairTotal445089_8192 := pair_interval_join sel valAt 445089 4096 4096 qv87 qv86 qc87 qc86
def pairTotal436897_16384 := pairTotal445089_8192+pairTotal436897_8192
theorem okpairTotal436897_16384 : querySum sel valAt 436897 16384=pairTotal436897_16384 := pair_interval_join sel valAt 436897 8192 8192 pairTotal445089_8192 pairTotal436897_8192 okpairTotal445089_8192 okpairTotal436897_8192
def pairTotal420513_32768 := pairTotal436897_16384+pairTotal420513_16384
theorem okpairTotal420513_32768 : querySum sel valAt 420513 32768=pairTotal420513_32768 := pair_interval_join sel valAt 420513 16384 16384 pairTotal436897_16384 pairTotal420513_16384 okpairTotal436897_16384 okpairTotal420513_16384
def pairTotal453281_8192 := qv89+qv88
theorem okpairTotal453281_8192 : querySum sel valAt 453281 8192=pairTotal453281_8192 := pair_interval_join sel valAt 453281 4096 4096 qv89 qv88 qc89 qc88
def pairTotal461473_8192 := qv91+qv90
theorem okpairTotal461473_8192 : querySum sel valAt 461473 8192=pairTotal461473_8192 := pair_interval_join sel valAt 461473 4096 4096 qv91 qv90 qc91 qc90
def pairTotal453281_16384 := pairTotal461473_8192+pairTotal453281_8192
theorem okpairTotal453281_16384 : querySum sel valAt 453281 16384=pairTotal453281_16384 := pair_interval_join sel valAt 453281 8192 8192 pairTotal461473_8192 pairTotal453281_8192 okpairTotal461473_8192 okpairTotal453281_8192
def pairTotal469665_8192 := qv93+qv92
theorem okpairTotal469665_8192 : querySum sel valAt 469665 8192=pairTotal469665_8192 := pair_interval_join sel valAt 469665 4096 4096 qv93 qv92 qc93 qc92
def pairTotal477857_8192 := qv95+qv94
theorem okpairTotal477857_8192 : querySum sel valAt 477857 8192=pairTotal477857_8192 := pair_interval_join sel valAt 477857 4096 4096 qv95 qv94 qc95 qc94
def pairTotal469665_16384 := pairTotal477857_8192+pairTotal469665_8192
theorem okpairTotal469665_16384 : querySum sel valAt 469665 16384=pairTotal469665_16384 := pair_interval_join sel valAt 469665 8192 8192 pairTotal477857_8192 pairTotal469665_8192 okpairTotal477857_8192 okpairTotal469665_8192
def pairTotal453281_32768 := pairTotal469665_16384+pairTotal453281_16384
theorem okpairTotal453281_32768 : querySum sel valAt 453281 32768=pairTotal453281_32768 := pair_interval_join sel valAt 453281 16384 16384 pairTotal469665_16384 pairTotal453281_16384 okpairTotal469665_16384 okpairTotal453281_16384
def pairTotal420513_65536 := pairTotal453281_32768+pairTotal420513_32768
theorem okpairTotal420513_65536 : querySum sel valAt 420513 65536=pairTotal420513_65536 := pair_interval_join sel valAt 420513 32768 32768 pairTotal453281_32768 pairTotal420513_32768 okpairTotal453281_32768 okpairTotal420513_32768
def pairTotal354977_131072 := pairTotal420513_65536+pairTotal354977_65536
theorem okpairTotal354977_131072 : querySum sel valAt 354977 131072=pairTotal354977_131072 := pair_interval_join sel valAt 354977 65536 65536 pairTotal420513_65536 pairTotal354977_65536 okpairTotal420513_65536 okpairTotal354977_65536
def pairTotal486049_8192 := qv97+qv96
theorem okpairTotal486049_8192 : querySum sel valAt 486049 8192=pairTotal486049_8192 := pair_interval_join sel valAt 486049 4096 4096 qv97 qv96 qc97 qc96
def pairTotal494241_8192 := qv99+qv98
theorem okpairTotal494241_8192 : querySum sel valAt 494241 8192=pairTotal494241_8192 := pair_interval_join sel valAt 494241 4096 4096 qv99 qv98 qc99 qc98
def pairTotal486049_16384 := pairTotal494241_8192+pairTotal486049_8192
theorem okpairTotal486049_16384 : querySum sel valAt 486049 16384=pairTotal486049_16384 := pair_interval_join sel valAt 486049 8192 8192 pairTotal494241_8192 pairTotal486049_8192 okpairTotal494241_8192 okpairTotal486049_8192
def pairTotal502433_8192 := qv101+qv100
theorem okpairTotal502433_8192 : querySum sel valAt 502433 8192=pairTotal502433_8192 := pair_interval_join sel valAt 502433 4096 4096 qv101 qv100 qc101 qc100
def pairTotal510625_8192 := qv103+qv102
theorem okpairTotal510625_8192 : querySum sel valAt 510625 8192=pairTotal510625_8192 := pair_interval_join sel valAt 510625 4096 4096 qv103 qv102 qc103 qc102
def pairTotal502433_16384 := pairTotal510625_8192+pairTotal502433_8192
theorem okpairTotal502433_16384 : querySum sel valAt 502433 16384=pairTotal502433_16384 := pair_interval_join sel valAt 502433 8192 8192 pairTotal510625_8192 pairTotal502433_8192 okpairTotal510625_8192 okpairTotal502433_8192
def pairTotal486049_32768 := pairTotal502433_16384+pairTotal486049_16384
theorem okpairTotal486049_32768 : querySum sel valAt 486049 32768=pairTotal486049_32768 := pair_interval_join sel valAt 486049 16384 16384 pairTotal502433_16384 pairTotal486049_16384 okpairTotal502433_16384 okpairTotal486049_16384
def pairTotal518817_8192 := qv105+qv104
theorem okpairTotal518817_8192 : querySum sel valAt 518817 8192=pairTotal518817_8192 := pair_interval_join sel valAt 518817 4096 4096 qv105 qv104 qc105 qc104
def pairTotal527009_8192 := qv107+qv106
theorem okpairTotal527009_8192 : querySum sel valAt 527009 8192=pairTotal527009_8192 := pair_interval_join sel valAt 527009 4096 4096 qv107 qv106 qc107 qc106
def pairTotal518817_16384 := pairTotal527009_8192+pairTotal518817_8192
theorem okpairTotal518817_16384 : querySum sel valAt 518817 16384=pairTotal518817_16384 := pair_interval_join sel valAt 518817 8192 8192 pairTotal527009_8192 pairTotal518817_8192 okpairTotal527009_8192 okpairTotal518817_8192
def pairTotal535201_8192 := qv109+qv108
theorem okpairTotal535201_8192 : querySum sel valAt 535201 8192=pairTotal535201_8192 := pair_interval_join sel valAt 535201 4096 4096 qv109 qv108 qc109 qc108
def pairTotal543393_8192 := qv111+qv110
theorem okpairTotal543393_8192 : querySum sel valAt 543393 8192=pairTotal543393_8192 := pair_interval_join sel valAt 543393 4096 4096 qv111 qv110 qc111 qc110
def pairTotal535201_16384 := pairTotal543393_8192+pairTotal535201_8192
theorem okpairTotal535201_16384 : querySum sel valAt 535201 16384=pairTotal535201_16384 := pair_interval_join sel valAt 535201 8192 8192 pairTotal543393_8192 pairTotal535201_8192 okpairTotal543393_8192 okpairTotal535201_8192
def pairTotal518817_32768 := pairTotal535201_16384+pairTotal518817_16384
theorem okpairTotal518817_32768 : querySum sel valAt 518817 32768=pairTotal518817_32768 := pair_interval_join sel valAt 518817 16384 16384 pairTotal535201_16384 pairTotal518817_16384 okpairTotal535201_16384 okpairTotal518817_16384
def pairTotal486049_65536 := pairTotal518817_32768+pairTotal486049_32768
theorem okpairTotal486049_65536 : querySum sel valAt 486049 65536=pairTotal486049_65536 := pair_interval_join sel valAt 486049 32768 32768 pairTotal518817_32768 pairTotal486049_32768 okpairTotal518817_32768 okpairTotal486049_32768
def pairTotal551585_8192 := qv113+qv112
theorem okpairTotal551585_8192 : querySum sel valAt 551585 8192=pairTotal551585_8192 := pair_interval_join sel valAt 551585 4096 4096 qv113 qv112 qc113 qc112
def pairTotal559777_8192 := qv115+qv114
theorem okpairTotal559777_8192 : querySum sel valAt 559777 8192=pairTotal559777_8192 := pair_interval_join sel valAt 559777 4096 4096 qv115 qv114 qc115 qc114
def pairTotal551585_16384 := pairTotal559777_8192+pairTotal551585_8192
theorem okpairTotal551585_16384 : querySum sel valAt 551585 16384=pairTotal551585_16384 := pair_interval_join sel valAt 551585 8192 8192 pairTotal559777_8192 pairTotal551585_8192 okpairTotal559777_8192 okpairTotal551585_8192
def pairTotal567969_8192 := qv117+qv116
theorem okpairTotal567969_8192 : querySum sel valAt 567969 8192=pairTotal567969_8192 := pair_interval_join sel valAt 567969 4096 4096 qv117 qv116 qc117 qc116
def pairTotal576161_8192 := qv119+qv118
theorem okpairTotal576161_8192 : querySum sel valAt 576161 8192=pairTotal576161_8192 := pair_interval_join sel valAt 576161 4096 4096 qv119 qv118 qc119 qc118
def pairTotal567969_16384 := pairTotal576161_8192+pairTotal567969_8192
theorem okpairTotal567969_16384 : querySum sel valAt 567969 16384=pairTotal567969_16384 := pair_interval_join sel valAt 567969 8192 8192 pairTotal576161_8192 pairTotal567969_8192 okpairTotal576161_8192 okpairTotal567969_8192
def pairTotal551585_32768 := pairTotal567969_16384+pairTotal551585_16384
theorem okpairTotal551585_32768 : querySum sel valAt 551585 32768=pairTotal551585_32768 := pair_interval_join sel valAt 551585 16384 16384 pairTotal567969_16384 pairTotal551585_16384 okpairTotal567969_16384 okpairTotal551585_16384
def pairTotal584353_8192 := qv121+qv120
theorem okpairTotal584353_8192 : querySum sel valAt 584353 8192=pairTotal584353_8192 := pair_interval_join sel valAt 584353 4096 4096 qv121 qv120 qc121 qc120
def pairTotal592545_8192 := qv123+qv122
theorem okpairTotal592545_8192 : querySum sel valAt 592545 8192=pairTotal592545_8192 := pair_interval_join sel valAt 592545 4096 4096 qv123 qv122 qc123 qc122
def pairTotal584353_16384 := pairTotal592545_8192+pairTotal584353_8192
theorem okpairTotal584353_16384 : querySum sel valAt 584353 16384=pairTotal584353_16384 := pair_interval_join sel valAt 584353 8192 8192 pairTotal592545_8192 pairTotal584353_8192 okpairTotal592545_8192 okpairTotal584353_8192
def pairTotal600737_8192 := qv125+qv124
theorem okpairTotal600737_8192 : querySum sel valAt 600737 8192=pairTotal600737_8192 := pair_interval_join sel valAt 600737 4096 4096 qv125 qv124 qc125 qc124
def pairTotal608929_8192 := qv127+qv126
theorem okpairTotal608929_8192 : querySum sel valAt 608929 8192=pairTotal608929_8192 := pair_interval_join sel valAt 608929 4096 4096 qv127 qv126 qc127 qc126
def pairTotal600737_16384 := pairTotal608929_8192+pairTotal600737_8192
theorem okpairTotal600737_16384 : querySum sel valAt 600737 16384=pairTotal600737_16384 := pair_interval_join sel valAt 600737 8192 8192 pairTotal608929_8192 pairTotal600737_8192 okpairTotal608929_8192 okpairTotal600737_8192
def pairTotal584353_32768 := pairTotal600737_16384+pairTotal584353_16384
theorem okpairTotal584353_32768 : querySum sel valAt 584353 32768=pairTotal584353_32768 := pair_interval_join sel valAt 584353 16384 16384 pairTotal600737_16384 pairTotal584353_16384 okpairTotal600737_16384 okpairTotal584353_16384
def pairTotal551585_65536 := pairTotal584353_32768+pairTotal551585_32768
theorem okpairTotal551585_65536 : querySum sel valAt 551585 65536=pairTotal551585_65536 := pair_interval_join sel valAt 551585 32768 32768 pairTotal584353_32768 pairTotal551585_32768 okpairTotal584353_32768 okpairTotal551585_32768
def pairTotal486049_131072 := pairTotal551585_65536+pairTotal486049_65536
theorem okpairTotal486049_131072 : querySum sel valAt 486049 131072=pairTotal486049_131072 := pair_interval_join sel valAt 486049 65536 65536 pairTotal551585_65536 pairTotal486049_65536 okpairTotal551585_65536 okpairTotal486049_65536
def pairTotal354977_262144 := pairTotal486049_131072+pairTotal354977_131072
theorem okpairTotal354977_262144 : querySum sel valAt 354977 262144=pairTotal354977_262144 := pair_interval_join sel valAt 354977 131072 131072 pairTotal486049_131072 pairTotal354977_131072 okpairTotal486049_131072 okpairTotal354977_131072
def pairTotal92833_524288 := pairTotal354977_262144+pairTotal92833_262144
theorem okpairTotal92833_524288 : querySum sel valAt 92833 524288=pairTotal92833_524288 := pair_interval_join sel valAt 92833 262144 262144 pairTotal354977_262144 pairTotal92833_262144 okpairTotal354977_262144 okpairTotal92833_262144
end FiroozCount.WordCert14
