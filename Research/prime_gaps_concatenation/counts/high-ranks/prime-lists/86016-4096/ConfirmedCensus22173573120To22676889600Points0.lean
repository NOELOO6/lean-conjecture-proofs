module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus22173573120To22676889600Boundaries
import ConfirmedCensus22173573120To22676889600Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22173573120To22676889600
theorem c32 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177013760=973790294 :=
  positive_midpoint (a:=22173573120) (b:=22177013760) (c:=22179962880) (lo:=973646074) (mid:=973790294) (hi:=973914327) (u:=144220) (v:=124033) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175416320=973723435 :=
  positive_midpoint (a:=22173573120) (b:=22175416320) (c:=22177013760) (lo:=973646074) (mid:=973723435) (hi:=973790294) (u:=77361) (v:=66859) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174433280=973682192 :=
  positive_midpoint (a:=22173573120) (b:=22174433280) (c:=22175416320) (lo:=973646074) (mid:=973682192) (hi:=973723435) (u:=36118) (v:=41243) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174064640=973666863 :=
  positive_midpoint (a:=22173573120) (b:=22174064640) (c:=22174433280) (lo:=973646074) (mid:=973666863) (hi:=973682192) (u:=20789) (v:=15329) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22173818880=973656480 :=
  positive_midpoint (a:=22173573120) (b:=22173818880) (c:=22174064640) (lo:=973646074) (mid:=973656480) (hi:=973666863) (u:=10406) (v:=10383) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22173696000=973651229 :=
  positive_midpoint (a:=22173573120) (b:=22173696000) (c:=22173818880) (lo:=973646074) (mid:=973651229) (hi:=973656480) (u:=5155) (v:=5251) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22173941760=973661649 :=
  positive_midpoint (a:=22173818880) (b:=22173941760) (c:=22174064640) (lo:=973656480) (mid:=973661649) (hi:=973666863) (u:=5169) (v:=5214) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174310400=973677050 :=
  positive_midpoint (a:=22174064640) (b:=22174310400) (c:=22174433280) (lo:=973666863) (mid:=973677050) (hi:=973682192) (u:=10187) (v:=5142) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174187520=973671848 :=
  positive_midpoint (a:=22174064640) (b:=22174187520) (c:=22174310400) (lo:=973666863) (mid:=973671848) (hi:=973677050) (u:=4985) (v:=5202) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174374849=973679748 :=
  positive_midpoint (a:=22174310400) (b:=22174374849) (c:=22174433280) (lo:=973677050) (mid:=973679748) (hi:=973682192) (u:=2698) (v:=2444) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174924800=973702766 :=
  positive_midpoint (a:=22174433280) (b:=22174924800) (c:=22175416320) (lo:=973682192) (mid:=973702766) (hi:=973723435) (u:=20574) (v:=20669) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174679040=973692549 :=
  positive_midpoint (a:=22174433280) (b:=22174679040) (c:=22174924800) (lo:=973682192) (mid:=973692549) (hi:=973702766) (u:=10357) (v:=10217) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174556160=973687307 :=
  positive_midpoint (a:=22174433280) (b:=22174556160) (c:=22174679040) (lo:=973682192) (mid:=973687307) (hi:=973692549) (u:=5115) (v:=5242) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22174801920=973697619 :=
  positive_midpoint (a:=22174679040) (b:=22174801920) (c:=22174924800) (lo:=973692549) (mid:=973697619) (hi:=973702766) (u:=5070) (v:=5147) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175170560=973713126 :=
  positive_midpoint (a:=22174924800) (b:=22175170560) (c:=22175416320) (lo:=973702766) (mid:=973713126) (hi:=973723435) (u:=10360) (v:=10309) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175047680=973707989 :=
  positive_midpoint (a:=22174924800) (b:=22175047680) (c:=22175170560) (lo:=973702766) (mid:=973707989) (hi:=973713126) (u:=5223) (v:=5137) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175293440=973718234 :=
  positive_midpoint (a:=22175170560) (b:=22175293440) (c:=22175416320) (lo:=973713126) (mid:=973718234) (hi:=973723435) (u:=5108) (v:=5201) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176153600=973754432 :=
  positive_midpoint (a:=22175416320) (b:=22176153600) (c:=22177013760) (lo:=973723435) (mid:=973754432) (hi:=973790294) (u:=30997) (v:=35862) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175751703=973737603 :=
  positive_midpoint (a:=22175416320) (b:=22175751703) (c:=22176153600) (lo:=973723435) (mid:=973737603) (hi:=973754432) (u:=14168) (v:=16829) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175539200=973728679 :=
  positive_midpoint (a:=22175416320) (b:=22175539200) (c:=22175751703) (lo:=973723435) (mid:=973728679) (hi:=973737603) (u:=5244) (v:=8924) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175456649=973725149 :=
  positive_midpoint (a:=22175416320) (b:=22175456649) (c:=22175539200) (lo:=973723435) (mid:=973725149) (hi:=973728679) (u:=1714) (v:=3530) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175662080=973733838 :=
  positive_midpoint (a:=22175539200) (b:=22175662080) (c:=22175751703) (lo:=973728679) (mid:=973733838) (hi:=973737603) (u:=5159) (v:=3765) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175907840=973744130 :=
  positive_midpoint (a:=22175751703) (b:=22175907840) (c:=22176153600) (lo:=973737603) (mid:=973744130) (hi:=973754432) (u:=6527) (v:=10302) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22175784960=973739016 :=
  positive_midpoint (a:=22175751703) (b:=22175784960) (c:=22175907840) (lo:=973737603) (mid:=973739016) (hi:=973744130) (u:=1413) (v:=5114) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176030720=973749220 :=
  positive_midpoint (a:=22175907840) (b:=22176030720) (c:=22176153600) (lo:=973744130) (mid:=973749220) (hi:=973754432) (u:=5090) (v:=5212) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176522240=973769771 :=
  positive_midpoint (a:=22176153600) (b:=22176522240) (c:=22177013760) (lo:=973754432) (mid:=973769771) (hi:=973790294) (u:=15339) (v:=20523) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176399360=973764663 :=
  positive_midpoint (a:=22176153600) (b:=22176399360) (c:=22176522240) (lo:=973754432) (mid:=973764663) (hi:=973769771) (u:=10231) (v:=5108) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176276480=973759527 :=
  positive_midpoint (a:=22176153600) (b:=22176276480) (c:=22176399360) (lo:=973754432) (mid:=973759527) (hi:=973764663) (u:=5095) (v:=5136) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176440194=973766416 :=
  positive_midpoint (a:=22176399360) (b:=22176440194) (c:=22176522240) (lo:=973764663) (mid:=973766416) (hi:=973769771) (u:=1753) (v:=3355) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176768000=973779960 :=
  positive_midpoint (a:=22176522240) (b:=22176768000) (c:=22177013760) (lo:=973769771) (mid:=973779960) (hi:=973790294) (u:=10189) (v:=10334) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176645120=973774910 :=
  positive_midpoint (a:=22176522240) (b:=22176645120) (c:=22176768000) (lo:=973769771) (mid:=973774910) (hi:=973779960) (u:=5139) (v:=5050) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22176890880=973785118 :=
  positive_midpoint (a:=22176768000) (b:=22176890880) (c:=22177013760) (lo:=973779960) (mid:=973785118) (hi:=973790294) (u:=5158) (v:=5176) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178488320=973852510 :=
  positive_midpoint (a:=22177013760) (b:=22178488320) (c:=22179962880) (lo:=973790294) (mid:=973852510) (hi:=973914327) (u:=62216) (v:=61817) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177751040=973821356 :=
  positive_midpoint (a:=22177013760) (b:=22177751040) (c:=22178488320) (lo:=973790294) (mid:=973821356) (hi:=973852510) (u:=31062) (v:=31154) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177259520=973800669 :=
  positive_midpoint (a:=22177013760) (b:=22177259520) (c:=22177751040) (lo:=973790294) (mid:=973800669) (hi:=973821356) (u:=10375) (v:=20687) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177136640=973795497 :=
  positive_midpoint (a:=22177013760) (b:=22177136640) (c:=22177259520) (lo:=973790294) (mid:=973795497) (hi:=973800669) (u:=5203) (v:=5172) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177030363=973791011 :=
  positive_midpoint (a:=22177013760) (b:=22177030363) (c:=22177136640) (lo:=973790294) (mid:=973791011) (hi:=973795497) (u:=717) (v:=4486) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177227093=973799309 :=
  positive_midpoint (a:=22177136640) (b:=22177227093) (c:=22177259520) (lo:=973795497) (mid:=973799309) (hi:=973800669) (u:=3812) (v:=1360) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177505280=973811109 :=
  positive_midpoint (a:=22177259520) (b:=22177505280) (c:=22177751040) (lo:=973800669) (mid:=973811109) (hi:=973821356) (u:=10440) (v:=10247) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177382400=973805890 :=
  positive_midpoint (a:=22177259520) (b:=22177382400) (c:=22177505280) (lo:=973800669) (mid:=973805890) (hi:=973811109) (u:=5221) (v:=5219) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177628160=973816248 :=
  positive_midpoint (a:=22177505280) (b:=22177628160) (c:=22177751040) (lo:=973811109) (mid:=973816248) (hi:=973821356) (u:=5139) (v:=5108) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178119680=973836879 :=
  positive_midpoint (a:=22177751040) (b:=22178119680) (c:=22178488320) (lo:=973821356) (mid:=973836879) (hi:=973852510) (u:=15523) (v:=15631) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177915676=973828295 :=
  positive_midpoint (a:=22177751040) (b:=22177915676) (c:=22178119680) (lo:=973821356) (mid:=973828295) (hi:=973836879) (u:=6939) (v:=8584) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177873920=973826507 :=
  positive_midpoint (a:=22177751040) (b:=22177873920) (c:=22177915676) (lo:=973821356) (mid:=973826507) (hi:=973828295) (u:=5151) (v:=1788) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22177996800=973831732 :=
  positive_midpoint (a:=22177915676) (b:=22177996800) (c:=22178119680) (lo:=973828295) (mid:=973831732) (hi:=973836879) (u:=3437) (v:=5147) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178242560=973842114 :=
  positive_midpoint (a:=22178119680) (b:=22178242560) (c:=22178488320) (lo:=973836879) (mid:=973842114) (hi:=973852510) (u:=5235) (v:=10396) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178210796=973840800 :=
  positive_midpoint (a:=22178119680) (b:=22178210796) (c:=22178242560) (lo:=973836879) (mid:=973840800) (hi:=973842114) (u:=3921) (v:=1314) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178365440=973847292 :=
  positive_midpoint (a:=22178242560) (b:=22178365440) (c:=22178488320) (lo:=973842114) (mid:=973847292) (hi:=973852510) (u:=5178) (v:=5218) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179102720=973878258 :=
  positive_midpoint (a:=22178488320) (b:=22179102720) (c:=22179962880) (lo:=973852510) (mid:=973878258) (hi:=973914327) (u:=25748) (v:=36069) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178734080=973862823 :=
  positive_midpoint (a:=22178488320) (b:=22178734080) (c:=22179102720) (lo:=973852510) (mid:=973862823) (hi:=973878258) (u:=10313) (v:=15435) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178611200=973857703 :=
  positive_midpoint (a:=22178488320) (b:=22178611200) (c:=22178734080) (lo:=973852510) (mid:=973857703) (hi:=973862823) (u:=5193) (v:=5120) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178505923=973853284 :=
  positive_midpoint (a:=22178488320) (b:=22178505923) (c:=22178611200) (lo:=973852510) (mid:=973853284) (hi:=973857703) (u:=774) (v:=4419) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178702679=973861515 :=
  positive_midpoint (a:=22178611200) (b:=22178702679) (c:=22178734080) (lo:=973857703) (mid:=973861515) (hi:=973862823) (u:=3812) (v:=1308) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178856960=973868006 :=
  positive_midpoint (a:=22178734080) (b:=22178856960) (c:=22179102720) (lo:=973862823) (mid:=973868006) (hi:=973878258) (u:=5183) (v:=10252) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178801059=973865682 :=
  positive_midpoint (a:=22178734080) (b:=22178801059) (c:=22178856960) (lo:=973862823) (mid:=973865682) (hi:=973868006) (u:=2859) (v:=2324) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22178979840=973873125 :=
  positive_midpoint (a:=22178856960) (b:=22178979840) (c:=22179102720) (lo:=973868006) (mid:=973873125) (hi:=973878258) (u:=5119) (v:=5133) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179594240=973898995 :=
  positive_midpoint (a:=22179102720) (b:=22179594240) (c:=22179962880) (lo:=973878258) (mid:=973898995) (hi:=973914327) (u:=20737) (v:=15332) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179348480=973888504 :=
  positive_midpoint (a:=22179102720) (b:=22179348480) (c:=22179594240) (lo:=973878258) (mid:=973888504) (hi:=973898995) (u:=10246) (v:=10491) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179225600=973883378 :=
  positive_midpoint (a:=22179102720) (b:=22179225600) (c:=22179348480) (lo:=973878258) (mid:=973883378) (hi:=973888504) (u:=5120) (v:=5126) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179471360=973893714 :=
  positive_midpoint (a:=22179348480) (b:=22179471360) (c:=22179594240) (lo:=973888504) (mid:=973893714) (hi:=973898995) (u:=5210) (v:=5281) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179840000=973909266 :=
  positive_midpoint (a:=22179594240) (b:=22179840000) (c:=22179962880) (lo:=973898995) (mid:=973909266) (hi:=973914327) (u:=10271) (v:=5061) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179717120=973904100 :=
  positive_midpoint (a:=22179594240) (b:=22179717120) (c:=22179840000) (lo:=973898995) (mid:=973904100) (hi:=973909266) (u:=5105) (v:=5166) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22179883290=973911055 :=
  positive_midpoint (a:=22179840000) (b:=22179883290) (c:=22179962880) (lo:=973909266) (mid:=973911055) (hi:=973914327) (u:=1789) (v:=3272) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank450971FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22174374848:ℕ).primeCounting=973679748 := c7 h0 h1
theorem rank450949FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22175456648:ℕ).primeCounting=973725149 := c17 h0 h1
theorem rank450943FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22175751702:ℕ).primeCounting=973737603 := c20 h0 h1
theorem rank450929FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22176440193:ℕ).primeCounting=973766416 := c27 h0 h1
theorem rank450917FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22177030362:ℕ).primeCounting=973791011 := c33 h0 h1
theorem rank450913FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22177227092:ℕ).primeCounting=973799309 := c35 h0 h1
theorem rank450899FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22177915675:ℕ).primeCounting=973828295 := c42 h0 h1
theorem rank450893FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22178210795:ℕ).primeCounting=973840800 := c45 h0 h1
theorem rank450887FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22178505922:ℕ).primeCounting=973853284 := c49 h0 h1
theorem rank450883FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22178702678:ℕ).primeCounting=973861515 := c51 h0 h1
theorem rank450881FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22178801058:ℕ).primeCounting=973865682 := c53 h0 h1
theorem rank450859FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22179883289:ℕ).primeCounting=973911055 := c63 h0 h1
end ConfirmedCensus22173573120To22676889600
