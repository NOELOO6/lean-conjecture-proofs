module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c32 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123212800=632711748 :=
  positive_midpoint (a:=14120509440) (b:=14123212800) (c:=14125301760) (lo:=632595889) (mid:=632711748) (hi:=632801200) (u:=115859) (v:=89452) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121738240=632648431 :=
  positive_midpoint (a:=14120509440) (b:=14121738240) (c:=14123212800) (lo:=632595889) (mid:=632648431) (hi:=632711748) (u:=52542) (v:=63317) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121123840=632622237 :=
  positive_midpoint (a:=14120509440) (b:=14121123840) (c:=14121738240) (lo:=632595889) (mid:=632622237) (hi:=632648431) (u:=26348) (v:=26194) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14120878080=632611734 :=
  positive_midpoint (a:=14120509440) (b:=14120878080) (c:=14121123840) (lo:=632595889) (mid:=632611734) (hi:=632622237) (u:=15845) (v:=10503) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14120723716=632605033 :=
  positive_midpoint (a:=14120509440) (b:=14120723716) (c:=14120878080) (lo:=632595889) (mid:=632605033) (hi:=632611734) (u:=9144) (v:=6701) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14120632320=632601203 :=
  positive_midpoint (a:=14120509440) (b:=14120632320) (c:=14120723716) (lo:=632595889) (mid:=632601203) (hi:=632605033) (u:=5314) (v:=3830) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14120755200=632606369 :=
  positive_midpoint (a:=14120723716) (b:=14120755200) (c:=14120878080) (lo:=632605033) (mid:=632606369) (hi:=632611734) (u:=1336) (v:=5365) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121042755=632618773 :=
  positive_midpoint (a:=14120878080) (b:=14121042755) (c:=14121123840) (lo:=632611734) (mid:=632618773) (hi:=632622237) (u:=7039) (v:=3464) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121000960=632616959 :=
  positive_midpoint (a:=14120878080) (b:=14121000960) (c:=14121042755) (lo:=632611734) (mid:=632616959) (hi:=632618773) (u:=5225) (v:=1814) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121082636=632620481 :=
  positive_midpoint (a:=14121042755) (b:=14121082636) (c:=14121123840) (lo:=632618773) (mid:=632620481) (hi:=632622237) (u:=1708) (v:=1756) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121521340=632639194 :=
  positive_midpoint (a:=14121123840) (b:=14121521340) (c:=14121738240) (lo:=632622237) (mid:=632639194) (hi:=632648431) (u:=16957) (v:=9237) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121369600=632632778 :=
  positive_midpoint (a:=14121123840) (b:=14121369600) (c:=14121521340) (lo:=632622237) (mid:=632632778) (hi:=632639194) (u:=10541) (v:=6416) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121246720=632627561 :=
  positive_midpoint (a:=14121123840) (b:=14121246720) (c:=14121369600) (lo:=632622237) (mid:=632627561) (hi:=632632778) (u:=5324) (v:=5217) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121492480=632637968 :=
  positive_midpoint (a:=14121369600) (b:=14121492480) (c:=14121521340) (lo:=632632778) (mid:=632637968) (hi:=632639194) (u:=5190) (v:=1226) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121615360=632643206 :=
  positive_midpoint (a:=14121521340) (b:=14121615360) (c:=14121738240) (lo:=632639194) (mid:=632643206) (hi:=632648431) (u:=4012) (v:=5225) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121561224=632640894 :=
  positive_midpoint (a:=14121521340) (b:=14121561224) (c:=14121615360) (lo:=632639194) (mid:=632640894) (hi:=632643206) (u:=1700) (v:=2312) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121680876=632646046 :=
  positive_midpoint (a:=14121615360) (b:=14121680876) (c:=14121738240) (lo:=632643206) (mid:=632646046) (hi:=632648431) (u:=2840) (v:=2385) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122475520=632680173 :=
  positive_midpoint (a:=14121738240) (b:=14122475520) (c:=14123212800) (lo:=632648431) (mid:=632680173) (hi:=632711748) (u:=31742) (v:=31575) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122106880=632664330 :=
  positive_midpoint (a:=14121738240) (b:=14122106880) (c:=14122475520) (lo:=632648431) (mid:=632664330) (hi:=632680173) (u:=15899) (v:=15843) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121920186=632656318 :=
  positive_midpoint (a:=14121738240) (b:=14121920186) (c:=14122106880) (lo:=632648431) (mid:=632656318) (hi:=632664330) (u:=7887) (v:=8012) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121861120=632653717 :=
  positive_midpoint (a:=14121738240) (b:=14121861120) (c:=14121920186) (lo:=632648431) (mid:=632653717) (hi:=632656318) (u:=5286) (v:=2601) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14121984000=632659077 :=
  positive_midpoint (a:=14121920186) (b:=14121984000) (c:=14122106880) (lo:=632656318) (mid:=632659077) (hi:=632664330) (u:=2759) (v:=5253) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122229760=632669625 :=
  positive_midpoint (a:=14122106880) (b:=14122229760) (c:=14122475520) (lo:=632664330) (mid:=632669625) (hi:=632680173) (u:=5295) (v:=10548) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122119618=632664887 :=
  positive_midpoint (a:=14122106880) (b:=14122119618) (c:=14122229760) (lo:=632664330) (mid:=632664887) (hi:=632669625) (u:=557) (v:=4738) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122352640=632674891 :=
  positive_midpoint (a:=14122229760) (b:=14122352640) (c:=14122475520) (lo:=632669625) (mid:=632674891) (hi:=632680173) (u:=5266) (v:=5282) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122844160=632695852 :=
  positive_midpoint (a:=14122475520) (b:=14122844160) (c:=14123212800) (lo:=632680173) (mid:=632695852) (hi:=632711748) (u:=15679) (v:=15896) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122598400=632685358 :=
  positive_midpoint (a:=14122475520) (b:=14122598400) (c:=14122844160) (lo:=632680173) (mid:=632685358) (hi:=632695852) (u:=5185) (v:=10494) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122478608=632680300 :=
  positive_midpoint (a:=14122475520) (b:=14122478608) (c:=14122598400) (lo:=632680173) (mid:=632680300) (hi:=632685358) (u:=127) (v:=5058) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122721280=632690630 :=
  positive_midpoint (a:=14122598400) (b:=14122721280) (c:=14122844160) (lo:=632685358) (mid:=632690630) (hi:=632695852) (u:=5272) (v:=5222) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123076967=632705884 :=
  positive_midpoint (a:=14122844160) (b:=14123076967) (c:=14123212800) (lo:=632695852) (mid:=632705884) (hi:=632711748) (u:=10032) (v:=5864) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14122967040=632701152 :=
  positive_midpoint (a:=14122844160) (b:=14122967040) (c:=14123076967) (lo:=632695852) (mid:=632701152) (hi:=632705884) (u:=5300) (v:=4732) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123089920=632706460 :=
  positive_midpoint (a:=14123076967) (b:=14123089920) (c:=14123212800) (lo:=632705884) (mid:=632706460) (hi:=632711748) (u:=576) (v:=5288) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124154140=632751984 :=
  positive_midpoint (a:=14123212800) (b:=14124154140) (c:=14125301760) (lo:=632711748) (mid:=632751984) (hi:=632801200) (u:=40236) (v:=49216) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123675376=632731519 :=
  positive_midpoint (a:=14123212800) (b:=14123675376) (c:=14124154140) (lo:=632711748) (mid:=632731519) (hi:=632751984) (u:=19771) (v:=20465) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123356218=632717891 :=
  positive_midpoint (a:=14123212800) (b:=14123356218) (c:=14123675376) (lo:=632711748) (mid:=632717891) (hi:=632731519) (u:=6143) (v:=13628) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123316325=632716194 :=
  positive_midpoint (a:=14123212800) (b:=14123316325) (c:=14123356218) (lo:=632711748) (mid:=632716194) (hi:=632717891) (u:=4446) (v:=1697) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123236538=632712805 :=
  positive_midpoint (a:=14123212800) (b:=14123236538) (c:=14123316325) (lo:=632711748) (mid:=632712805) (hi:=632716194) (u:=1057) (v:=3389) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123335680=632717005 :=
  positive_midpoint (a:=14123316325) (b:=14123335680) (c:=14123356218) (lo:=632716194) (mid:=632717005) (hi:=632717891) (u:=811) (v:=886) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123475901=632722957 :=
  positive_midpoint (a:=14123356218) (b:=14123475901) (c:=14123675376) (lo:=632717891) (mid:=632722957) (hi:=632731519) (u:=5066) (v:=8562) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123458560=632722205 :=
  positive_midpoint (a:=14123356218) (b:=14123458560) (c:=14123475901) (lo:=632717891) (mid:=632722205) (hi:=632722957) (u:=4314) (v:=752) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123581440=632727412 :=
  positive_midpoint (a:=14123475901) (b:=14123581440) (c:=14123675376) (lo:=632722957) (mid:=632727412) (hi:=632731519) (u:=4455) (v:=4107) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123950080=632743239 :=
  positive_midpoint (a:=14123675376) (b:=14123950080) (c:=14124154140) (lo:=632731519) (mid:=632743239) (hi:=632751984) (u:=11720) (v:=8745) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123827200=632738034 :=
  positive_midpoint (a:=14123675376) (b:=14123827200) (c:=14123950080) (lo:=632731519) (mid:=632738034) (hi:=632743239) (u:=6515) (v:=5205) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123704320=632732738 :=
  positive_midpoint (a:=14123675376) (b:=14123704320) (c:=14123827200) (lo:=632731519) (mid:=632732738) (hi:=632738034) (u:=1219) (v:=5296) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123834961=632738339 :=
  positive_midpoint (a:=14123827200) (b:=14123834961) (c:=14123950080) (lo:=632738034) (mid:=632738339) (hi:=632743239) (u:=305) (v:=4900) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124072960=632748515 :=
  positive_midpoint (a:=14123950080) (b:=14124072960) (c:=14124154140) (lo:=632743239) (mid:=632748515) (hi:=632751984) (u:=5276) (v:=3469) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14123954651=632743424 :=
  positive_midpoint (a:=14123950080) (b:=14123954651) (c:=14124072960) (lo:=632743239) (mid:=632743424) (hi:=632748515) (u:=185) (v:=5091) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124074344=632748572 :=
  positive_midpoint (a:=14124072960) (b:=14124074344) (c:=14124154140) (lo:=632748515) (mid:=632748572) (hi:=632751984) (u:=57) (v:=3412) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124810240=632780158 :=
  positive_midpoint (a:=14124154140) (b:=14124810240) (c:=14125301760) (lo:=632751984) (mid:=632780158) (hi:=632801200) (u:=28174) (v:=21042) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124564480=632769523 :=
  positive_midpoint (a:=14124154140) (b:=14124564480) (c:=14124810240) (lo:=632751984) (mid:=632769523) (hi:=632780158) (u:=17539) (v:=10635) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124318720=632759032 :=
  positive_midpoint (a:=14124154140) (b:=14124318720) (c:=14124564480) (lo:=632751984) (mid:=632759032) (hi:=632769523) (u:=7048) (v:=10491) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124195840=632753764 :=
  positive_midpoint (a:=14124154140) (b:=14124195840) (c:=14124318720) (lo:=632751984) (mid:=632753764) (hi:=632759032) (u:=1780) (v:=5268) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124441600=632764278 :=
  positive_midpoint (a:=14124318720) (b:=14124441600) (c:=14124564480) (lo:=632759032) (mid:=632764278) (hi:=632769523) (u:=5246) (v:=5245) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124672838=632774192 :=
  positive_midpoint (a:=14124564480) (b:=14124672838) (c:=14124810240) (lo:=632769523) (mid:=632774192) (hi:=632780158) (u:=4669) (v:=5966) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124632937=632772509 :=
  positive_midpoint (a:=14124564480) (b:=14124632937) (c:=14124672838) (lo:=632769523) (mid:=632772509) (hi:=632774192) (u:=2986) (v:=1683) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124687360=632774841 :=
  positive_midpoint (a:=14124672838) (b:=14124687360) (c:=14124810240) (lo:=632774192) (mid:=632774841) (hi:=632780158) (u:=649) (v:=5317) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125151669=632794669 :=
  positive_midpoint (a:=14124810240) (b:=14125151669) (c:=14125301760) (lo:=632780158) (mid:=632794669) (hi:=632801200) (u:=14511) (v:=6531) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124933120=632785370 :=
  positive_midpoint (a:=14124810240) (b:=14124933120) (c:=14125151669) (lo:=632780158) (mid:=632785370) (hi:=632794669) (u:=5212) (v:=9299) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14124912249=632784463 :=
  positive_midpoint (a:=14124810240) (b:=14124912249) (c:=14124933120) (lo:=632780158) (mid:=632784463) (hi:=632785370) (u:=4305) (v:=907) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125056000=632790585 :=
  positive_midpoint (a:=14124933120) (b:=14125056000) (c:=14125151669) (lo:=632785370) (mid:=632790585) (hi:=632794669) (u:=5215) (v:=4084) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125231478=632798169 :=
  positive_midpoint (a:=14125151669) (b:=14125231478) (c:=14125301760) (lo:=632794669) (mid:=632798169) (hi:=632801200) (u:=3500) (v:=3031) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125178880=632795861 :=
  positive_midpoint (a:=14125151669) (b:=14125178880) (c:=14125231478) (lo:=632794669) (mid:=632795861) (hi:=632798169) (u:=1192) (v:=2308) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125271382=632799886 :=
  positive_midpoint (a:=14125231478) (b:=14125271382) (c:=14125301760) (lo:=632798169) (mid:=632799886) (hi:=632801200) (u:=1717) (v:=1314) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank708179FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14120723715:ℕ).primeCounting=632605033 := c2 h0 h1
theorem rank708163FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121042754:ℕ).primeCounting=632618773 := c6 h0 h1
theorem rank708161FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121082635:ℕ).primeCounting=632620481 := c7 h0 h1
theorem rank708139FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121521339:ℕ).primeCounting=632639194 := c12 h0 h1
theorem rank708137FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121561223:ℕ).primeCounting=632640894 := c13 h0 h1
theorem rank708131FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121680875:ℕ).primeCounting=632646046 := c15 h0 h1
theorem rank708119FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14121920185:ℕ).primeCounting=632656318 := c18 h0 h1
theorem rank708109FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14122119617:ℕ).primeCounting=632664887 := c21 h0 h1
theorem rank708091FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14122478607:ℕ).primeCounting=632680300 := c25 h0 h1
theorem rank708061FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123076966:ℕ).primeCounting=632705884 := c30 h0 h1
theorem rank708053FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123236537:ℕ).primeCounting=632712805 := c33 h0 h1
theorem rank708049FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123316324:ℕ).primeCounting=632716194 := c34 h0 h1
theorem rank708047FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123356217:ℕ).primeCounting=632717891 := c36 h0 h1
theorem rank708041FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123475900:ℕ).primeCounting=632722957 := c38 h0 h1
theorem rank708031FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123675375:ℕ).primeCounting=632731519 := c40 h0 h1
theorem rank708023FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123834960:ℕ).primeCounting=632738339 := c43 h0 h1
theorem rank708017FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14123954650:ℕ).primeCounting=632743424 := c45 h0 h1
theorem rank708011FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14124074343:ℕ).primeCounting=632748572 := c47 h0 h1
theorem rank708007FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14124154139:ℕ).primeCounting=632751984 := c48 h0 h1
theorem rank707983FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14124632936:ℕ).primeCounting=632772509 := c53 h0 h1
theorem rank707981FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14124672837:ℕ).primeCounting=632774192 := c54 h0 h1
theorem rank707969FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14124912248:ℕ).primeCounting=632784463 := c57 h0 h1
theorem rank707957FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125151668:ℕ).primeCounting=632794669 := c60 h0 h1
theorem rank707953FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125231477:ℕ).primeCounting=632798169 := c62 h0 h1
theorem rank707951FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125271381:ℕ).primeCounting=632799886 := c63 h0 h1
end ConfirmedCensus14120509440To14623825920
