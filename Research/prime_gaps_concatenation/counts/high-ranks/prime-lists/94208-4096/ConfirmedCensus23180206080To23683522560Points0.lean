module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c32 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183523840=1015999748 :=
  positive_midpoint (a:=23180206080) (b:=23183523840) (c:=23186841600) (lo:=1015860226) (mid:=1015999748) (hi:=1016138738) (u:=139522) (v:=138990) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181803520=1015927442 :=
  positive_midpoint (a:=23180206080) (b:=23181803520) (c:=23183523840) (lo:=1015860226) (mid:=1015927442) (hi:=1015999748) (u:=67216) (v:=72306) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181066240=1015896415 :=
  positive_midpoint (a:=23180206080) (b:=23181066240) (c:=23181803520) (lo:=1015860226) (mid:=1015896415) (hi:=1015927442) (u:=36189) (v:=31027) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180574720=1015875767 :=
  positive_midpoint (a:=23180206080) (b:=23180574720) (c:=23181066240) (lo:=1015860226) (mid:=1015875767) (hi:=1015896415) (u:=15541) (v:=20648) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180396803=1015868286 :=
  positive_midpoint (a:=23180206080) (b:=23180396803) (c:=23180574720) (lo:=1015860226) (mid:=1015868286) (hi:=1015875767) (u:=8060) (v:=7481) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180328960=1015865426 :=
  positive_midpoint (a:=23180206080) (b:=23180328960) (c:=23180396803) (lo:=1015860226) (mid:=1015865426) (hi:=1015868286) (u:=5200) (v:=2860) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180451840=1015870569 :=
  positive_midpoint (a:=23180396803) (b:=23180451840) (c:=23180574720) (lo:=1015868286) (mid:=1015870569) (hi:=1015875767) (u:=2283) (v:=5198) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180820480=1015886123 :=
  positive_midpoint (a:=23180574720) (b:=23180820480) (c:=23181066240) (lo:=1015875767) (mid:=1015886123) (hi:=1015896415) (u:=10356) (v:=10292) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180697600=1015880979 :=
  positive_midpoint (a:=23180574720) (b:=23180697600) (c:=23180820480) (lo:=1015875767) (mid:=1015880979) (hi:=1015886123) (u:=5212) (v:=5144) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180943360=1015891310 :=
  positive_midpoint (a:=23180820480) (b:=23180943360) (c:=23181066240) (lo:=1015886123) (mid:=1015891310) (hi:=1015896415) (u:=5187) (v:=5105) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181434880=1015911890 :=
  positive_midpoint (a:=23181066240) (b:=23181434880) (c:=23181803520) (lo:=1015896415) (mid:=1015911890) (hi:=1015927442) (u:=15475) (v:=15552) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181312000=1015906727 :=
  positive_midpoint (a:=23181066240) (b:=23181312000) (c:=23181434880) (lo:=1015896415) (mid:=1015906727) (hi:=1015911890) (u:=10312) (v:=5163) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181189120=1015901585 :=
  positive_midpoint (a:=23181066240) (b:=23181189120) (c:=23181312000) (lo:=1015896415) (mid:=1015901585) (hi:=1015906727) (u:=5170) (v:=5142) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181364038=1015908909 :=
  positive_midpoint (a:=23181312000) (b:=23181364038) (c:=23181434880) (lo:=1015906727) (mid:=1015908909) (hi:=1015911890) (u:=2182) (v:=2981) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181578991=1015917928 :=
  positive_midpoint (a:=23181434880) (b:=23181578991) (c:=23181803520) (lo:=1015911890) (mid:=1015917928) (hi:=1015927442) (u:=6038) (v:=9514) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181557760=1015917026 :=
  positive_midpoint (a:=23181434880) (b:=23181557760) (c:=23181578991) (lo:=1015911890) (mid:=1015917026) (hi:=1015917928) (u:=5136) (v:=902) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181680640=1015922224 :=
  positive_midpoint (a:=23181578991) (b:=23181680640) (c:=23181803520) (lo:=1015917928) (mid:=1015922224) (hi:=1015927442) (u:=4296) (v:=5218) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182540800=1015958341 :=
  positive_midpoint (a:=23181803520) (b:=23182540800) (c:=23183523840) (lo:=1015927442) (mid:=1015958341) (hi:=1015999748) (u:=30899) (v:=41407) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182172160=1015942993 :=
  positive_midpoint (a:=23181803520) (b:=23182172160) (c:=23182540800) (lo:=1015927442) (mid:=1015942993) (hi:=1015958341) (u:=15551) (v:=15348) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182008907=1015936064 :=
  positive_midpoint (a:=23181803520) (b:=23182008907) (c:=23182172160) (lo:=1015927442) (mid:=1015936064) (hi:=1015942993) (u:=8622) (v:=6929) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23181926400=1015932573 :=
  positive_midpoint (a:=23181803520) (b:=23181926400) (c:=23182008907) (lo:=1015927442) (mid:=1015932573) (hi:=1015936064) (u:=5131) (v:=3491) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182049280=1015937802 :=
  positive_midpoint (a:=23182008907) (b:=23182049280) (c:=23182172160) (lo:=1015936064) (mid:=1015937802) (hi:=1015942993) (u:=1738) (v:=5191) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182331355=1015949664 :=
  positive_midpoint (a:=23182172160) (b:=23182331355) (c:=23182540800) (lo:=1015942993) (mid:=1015949664) (hi:=1015958341) (u:=6671) (v:=8677) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182295040=1015948140 :=
  positive_midpoint (a:=23182172160) (b:=23182295040) (c:=23182331355) (lo:=1015942993) (mid:=1015948140) (hi:=1015949664) (u:=5147) (v:=1524) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182417920=1015953252 :=
  positive_midpoint (a:=23182331355) (b:=23182417920) (c:=23182540800) (lo:=1015949664) (mid:=1015953252) (hi:=1015958341) (u:=3588) (v:=5089) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183032320=1015978973 :=
  positive_midpoint (a:=23182540800) (b:=23183032320) (c:=23183523840) (lo:=1015958341) (mid:=1015978973) (hi:=1015999748) (u:=20632) (v:=20775) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182786560=1015968711 :=
  positive_midpoint (a:=23182540800) (b:=23182786560) (c:=23183032320) (lo:=1015958341) (mid:=1015968711) (hi:=1015978973) (u:=10370) (v:=10262) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182663680=1015963529 :=
  positive_midpoint (a:=23182540800) (b:=23182663680) (c:=23182786560) (lo:=1015958341) (mid:=1015963529) (hi:=1015968711) (u:=5188) (v:=5182) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23182909440=1015973832 :=
  positive_midpoint (a:=23182786560) (b:=23182909440) (c:=23183032320) (lo:=1015968711) (mid:=1015973832) (hi:=1015978973) (u:=5121) (v:=5141) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183278080=1015989355 :=
  positive_midpoint (a:=23183032320) (b:=23183278080) (c:=23183523840) (lo:=1015978973) (mid:=1015989355) (hi:=1015999748) (u:=10382) (v:=10393) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183155200=1015984133 :=
  positive_midpoint (a:=23183032320) (b:=23183155200) (c:=23183278080) (lo:=1015978973) (mid:=1015984133) (hi:=1015989355) (u:=5160) (v:=5222) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183400960=1015994528 :=
  positive_midpoint (a:=23183278080) (b:=23183400960) (c:=23183523840) (lo:=1015989355) (mid:=1015994528) (hi:=1015999748) (u:=5173) (v:=5220) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185126278=1016066803 :=
  positive_midpoint (a:=23183523840) (b:=23185126278) (c:=23186841600) (lo:=1015999748) (mid:=1016066803) (hi:=1016138738) (u:=67055) (v:=71935) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184261120=1016030753 :=
  positive_midpoint (a:=23183523840) (b:=23184261120) (c:=23185126278) (lo:=1015999748) (mid:=1016030753) (hi:=1016066803) (u:=31005) (v:=36050) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183892480=1016015100 :=
  positive_midpoint (a:=23183523840) (b:=23183892480) (c:=23184261120) (lo:=1015999748) (mid:=1016015100) (hi:=1016030753) (u:=15352) (v:=15653) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183646720=1016004870 :=
  positive_midpoint (a:=23183523840) (b:=23183646720) (c:=23183892480) (lo:=1015999748) (mid:=1016004870) (hi:=1016015100) (u:=5122) (v:=10230) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183621236=1016003810 :=
  positive_midpoint (a:=23183523840) (b:=23183621236) (c:=23183646720) (lo:=1015999748) (mid:=1016003810) (hi:=1016004870) (u:=4062) (v:=1060) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23183769600=1016009958 :=
  positive_midpoint (a:=23183646720) (b:=23183769600) (c:=23183892480) (lo:=1016004870) (mid:=1016009958) (hi:=1016015100) (u:=5088) (v:=5142) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184138240=1016025563 :=
  positive_midpoint (a:=23183892480) (b:=23184138240) (c:=23184261120) (lo:=1016015100) (mid:=1016025563) (hi:=1016030753) (u:=10463) (v:=5190) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184015360=1016020402 :=
  positive_midpoint (a:=23183892480) (b:=23184015360) (c:=23184138240) (lo:=1016015100) (mid:=1016020402) (hi:=1016025563) (u:=5302) (v:=5161) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184158729=1016026414 :=
  positive_midpoint (a:=23184138240) (b:=23184158729) (c:=23184261120) (lo:=1016025563) (mid:=1016026414) (hi:=1016030753) (u:=851) (v:=4339) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184752640=1016051332 :=
  positive_midpoint (a:=23184261120) (b:=23184752640) (c:=23185126278) (lo:=1016030753) (mid:=1016051332) (hi:=1016066803) (u:=20579) (v:=15471) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184506880=1016041028 :=
  positive_midpoint (a:=23184261120) (b:=23184506880) (c:=23184752640) (lo:=1016030753) (mid:=1016041028) (hi:=1016051332) (u:=10275) (v:=10304) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184384000=1016035905 :=
  positive_midpoint (a:=23184261120) (b:=23184384000) (c:=23184506880) (lo:=1016030753) (mid:=1016035905) (hi:=1016041028) (u:=5152) (v:=5123) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184629760=1016046203 :=
  positive_midpoint (a:=23184506880) (b:=23184629760) (c:=23184752640) (lo:=1016041028) (mid:=1016046203) (hi:=1016051332) (u:=5175) (v:=5129) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184998400=1016061419 :=
  positive_midpoint (a:=23184752640) (b:=23184998400) (c:=23185126278) (lo:=1016051332) (mid:=1016061419) (hi:=1016066803) (u:=10087) (v:=5384) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23184875520=1016056397 :=
  positive_midpoint (a:=23184752640) (b:=23184875520) (c:=23184998400) (lo:=1016051332) (mid:=1016056397) (hi:=1016061419) (u:=5065) (v:=5022) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185121280=1016066583 :=
  positive_midpoint (a:=23184998400) (b:=23185121280) (c:=23185126278) (lo:=1016061419) (mid:=1016066583) (hi:=1016066803) (u:=5164) (v:=220) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185981440=1016102691 :=
  positive_midpoint (a:=23185126278) (b:=23185981440) (c:=23186841600) (lo:=1016066803) (mid:=1016102691) (hi:=1016138738) (u:=35888) (v:=36047) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185612800=1016087171 :=
  positive_midpoint (a:=23185126278) (b:=23185612800) (c:=23185981440) (lo:=1016066803) (mid:=1016087171) (hi:=1016102691) (u:=20368) (v:=15520) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185367040=1016076932 :=
  positive_midpoint (a:=23185126278) (b:=23185367040) (c:=23185612800) (lo:=1016066803) (mid:=1016076932) (hi:=1016087171) (u:=10129) (v:=10239) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185244160=1016071733 :=
  positive_midpoint (a:=23185126278) (b:=23185244160) (c:=23185367040) (lo:=1016066803) (mid:=1016071733) (hi:=1016076932) (u:=4930) (v:=5199) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185489920=1016082116 :=
  positive_midpoint (a:=23185367040) (b:=23185489920) (c:=23185612800) (lo:=1016076932) (mid:=1016082116) (hi:=1016087171) (u:=5184) (v:=5055) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185858560=1016097535 :=
  positive_midpoint (a:=23185612800) (b:=23185858560) (c:=23185981440) (lo:=1016087171) (mid:=1016097535) (hi:=1016102691) (u:=10364) (v:=5156) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185735680=1016092377 :=
  positive_midpoint (a:=23185612800) (b:=23185735680) (c:=23185858560) (lo:=1016087171) (mid:=1016092377) (hi:=1016097535) (u:=5206) (v:=5158) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23185878873=1016098390 :=
  positive_midpoint (a:=23185858560) (b:=23185878873) (c:=23185981440) (lo:=1016097535) (mid:=1016098390) (hi:=1016102691) (u:=855) (v:=4301) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186416470=1016121008 :=
  positive_midpoint (a:=23185981440) (b:=23186416470) (c:=23186841600) (lo:=1016102691) (mid:=1016121008) (hi:=1016138738) (u:=18317) (v:=17730) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186227200=1016113018 :=
  positive_midpoint (a:=23185981440) (b:=23186227200) (c:=23186416470) (lo:=1016102691) (mid:=1016113018) (hi:=1016121008) (u:=10327) (v:=7990) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186104320=1016107831 :=
  positive_midpoint (a:=23185981440) (b:=23186104320) (c:=23186227200) (lo:=1016102691) (mid:=1016107831) (hi:=1016113018) (u:=5140) (v:=5187) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186350080=1016118177 :=
  positive_midpoint (a:=23186227200) (b:=23186350080) (c:=23186416470) (lo:=1016113018) (mid:=1016118177) (hi:=1016121008) (u:=5159) (v:=2831) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186595840=1016128539 :=
  positive_midpoint (a:=23186416470) (b:=23186595840) (c:=23186841600) (lo:=1016121008) (mid:=1016128539) (hi:=1016138738) (u:=7531) (v:=10199) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186472960=1016123348 :=
  positive_midpoint (a:=23186416470) (b:=23186472960) (c:=23186595840) (lo:=1016121008) (mid:=1016123348) (hi:=1016128539) (u:=2340) (v:=5191) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186718720=1016133624 :=
  positive_midpoint (a:=23186595840) (b:=23186718720) (c:=23186841600) (lo:=1016128539) (mid:=1016133624) (hi:=1016138738) (u:=5085) (v:=5114) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank431399FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23180396802:ℕ).primeCounting=1015868286 := c2 h0 h1
theorem rank431381FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23181364037:ℕ).primeCounting=1015908909 := c11 h0 h1
theorem rank431377FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23181578990:ℕ).primeCounting=1015917928 := c14 h0 h1
theorem rank431369FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23182008906:ℕ).primeCounting=1015936064 := c18 h0 h1
theorem rank431363FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23182331354:ℕ).primeCounting=1015949664 := c22 h0 h1
theorem rank431339FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23183621235:ℕ).primeCounting=1016003810 := c33 h0 h1
theorem rank431329FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23184158728:ℕ).primeCounting=1016026414 := c39 h0 h1
theorem rank431311FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23185126277:ℕ).primeCounting=1016066803 := c48 h0 h1
theorem rank431297FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23185878872:ℕ).primeCounting=1016098390 := c55 h0 h1
theorem rank431287FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23186416469:ℕ).primeCounting=1016121008 := c60 h0 h1
end ConfirmedCensus23180206080To23683522560
