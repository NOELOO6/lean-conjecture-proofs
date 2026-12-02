module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds63
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c4064 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578219520=948639733 :=
  positive_midpoint (a:=21575147520) (b:=21578219520) (c:=21581783040) (lo:=948510952) (mid:=948639733) (hi:=948789172) (u:=128781) (v:=149439) b4032_4064 b4064_4096 (c4032 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4048 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576881666=948583586 :=
  positive_midpoint (a:=21575147520) (b:=21576881666) (c:=21578219520) (lo:=948510952) (mid:=948583586) (hi:=948639733) (u:=72634) (v:=56147) b4032_4048 b4048_4064 (c4032 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4040 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576007680=948546907 :=
  positive_midpoint (a:=21575147520) (b:=21576007680) (c:=21576881666) (lo:=948510952) (mid:=948546907) (hi:=948583586) (u:=35955) (v:=36679) b4032_4040 b4040_4048 (c4032 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4036 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575639040=948531489 :=
  positive_midpoint (a:=21575147520) (b:=21575639040) (c:=21576007680) (lo:=948510952) (mid:=948531489) (hi:=948546907) (u:=20537) (v:=15418) b4032_4036 b4036_4040 (c4032 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4034 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575393280=948521246 :=
  positive_midpoint (a:=21575147520) (b:=21575393280) (c:=21575639040) (lo:=948510952) (mid:=948521246) (hi:=948531489) (u:=10294) (v:=10243) b4032_4034 b4034_4036 (c4032 h0 h1) (c4036 h0 h1) (by decide) (by decide)
theorem c4033 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575270400=948516110 :=
  positive_midpoint (a:=21575147520) (b:=21575270400) (c:=21575393280) (lo:=948510952) (mid:=948516110) (hi:=948521246) (u:=5158) (v:=5136) delta4032 delta4033 (c4032 h0 h1) (c4034 h0 h1) (by decide) (by decide)
theorem c4035 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575516160=948526313 :=
  positive_midpoint (a:=21575393280) (b:=21575516160) (c:=21575639040) (lo:=948521246) (mid:=948526313) (hi:=948531489) (u:=5067) (v:=5176) delta4034 delta4035 (c4034 h0 h1) (c4036 h0 h1) (by decide) (by decide)
theorem c4038 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575764376=948536776 :=
  positive_midpoint (a:=21575639040) (b:=21575764376) (c:=21576007680) (lo:=948531489) (mid:=948536776) (hi:=948546907) (u:=5287) (v:=10131) b4036_4038 b4038_4040 (c4036 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4037 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575761920=948536675 :=
  positive_midpoint (a:=21575639040) (b:=21575761920) (c:=21575764376) (lo:=948531489) (mid:=948536675) (hi:=948536776) (u:=5186) (v:=101) delta4036 delta4037 (c4036 h0 h1) (c4038 h0 h1) (by decide) (by decide)
theorem c4039 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575884800=948541779 :=
  positive_midpoint (a:=21575764376) (b:=21575884800) (c:=21576007680) (lo:=948536776) (mid:=948541779) (hi:=948546907) (u:=5003) (v:=5128) delta4038 delta4039 (c4038 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4044 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576499200=948567557 :=
  positive_midpoint (a:=21576007680) (b:=21576499200) (c:=21576881666) (lo:=948546907) (mid:=948567557) (hi:=948583586) (u:=20650) (v:=16029) b4040_4044 b4044_4048 (c4040 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4042 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576253440=948557210 :=
  positive_midpoint (a:=21576007680) (b:=21576253440) (c:=21576499200) (lo:=948546907) (mid:=948557210) (hi:=948567557) (u:=10303) (v:=10347) b4040_4042 b4042_4044 (c4040 h0 h1) (c4044 h0 h1) (by decide) (by decide)
theorem c4041 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576130560=948552028 :=
  positive_midpoint (a:=21576007680) (b:=21576130560) (c:=21576253440) (lo:=948546907) (mid:=948552028) (hi:=948557210) (u:=5121) (v:=5182) delta4040 delta4041 (c4040 h0 h1) (c4042 h0 h1) (by decide) (by decide)
theorem c4043 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576376320=948562350 :=
  positive_midpoint (a:=21576253440) (b:=21576376320) (c:=21576499200) (lo:=948557210) (mid:=948562350) (hi:=948567557) (u:=5140) (v:=5207) delta4042 delta4043 (c4042 h0 h1) (c4044 h0 h1) (by decide) (by decide)
theorem c4046 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576744960=948577828 :=
  positive_midpoint (a:=21576499200) (b:=21576744960) (c:=21576881666) (lo:=948567557) (mid:=948577828) (hi:=948583586) (u:=10271) (v:=5758) b4044_4046 b4046_4048 (c4044 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4045 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576622080=948572742 :=
  positive_midpoint (a:=21576499200) (b:=21576622080) (c:=21576744960) (lo:=948567557) (mid:=948572742) (hi:=948577828) (u:=5185) (v:=5086) delta4044 delta4045 (c4044 h0 h1) (c4046 h0 h1) (by decide) (by decide)
theorem c4047 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576867840=948582972 :=
  positive_midpoint (a:=21576744960) (b:=21576867840) (c:=21576881666) (lo:=948577828) (mid:=948582972) (hi:=948583586) (u:=5144) (v:=614) delta4046 delta4047 (c4046 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4056 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577440355=948607078 :=
  positive_midpoint (a:=21576881666) (b:=21577440355) (c:=21578219520) (lo:=948583586) (mid:=948607078) (hi:=948639733) (u:=23492) (v:=32655) b4048_4056 b4056_4064 (c4048 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4052 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577161007=948595450 :=
  positive_midpoint (a:=21576881666) (b:=21577161007) (c:=21577440355) (lo:=948583586) (mid:=948595450) (hi:=948607078) (u:=11864) (v:=11628) b4048_4052 b4052_4056 (c4048 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4050 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576990720=948588208 :=
  positive_midpoint (a:=21576881666) (b:=21576990720) (c:=21577161007) (lo:=948583586) (mid:=948588208) (hi:=948595450) (u:=4622) (v:=7242) b4048_4050 b4050_4052 (c4048 h0 h1) (c4052 h0 h1) (by decide) (by decide)
theorem c4049 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21576974779=948587541 :=
  positive_midpoint (a:=21576881666) (b:=21576974779) (c:=21576990720) (lo:=948583586) (mid:=948587541) (hi:=948588208) (u:=3955) (v:=667) delta4048 delta4049 (c4048 h0 h1) (c4050 h0 h1) (by decide) (by decide)
theorem c4051 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577113600=948593427 :=
  positive_midpoint (a:=21576990720) (b:=21577113600) (c:=21577161007) (lo:=948588208) (mid:=948593427) (hi:=948595450) (u:=5219) (v:=2023) delta4050 delta4051 (c4050 h0 h1) (c4052 h0 h1) (by decide) (by decide)
theorem c4054 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577254122=948599307 :=
  positive_midpoint (a:=21577161007) (b:=21577254122) (c:=21577440355) (lo:=948595450) (mid:=948599307) (hi:=948607078) (u:=3857) (v:=7771) b4052_4054 b4054_4056 (c4052 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4053 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577236480=948598552 :=
  positive_midpoint (a:=21577161007) (b:=21577236480) (c:=21577254122) (lo:=948595450) (mid:=948598552) (hi:=948599307) (u:=3102) (v:=755) delta4052 delta4053 (c4052 h0 h1) (c4054 h0 h1) (by decide) (by decide)
theorem c4055 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577359360=948603662 :=
  positive_midpoint (a:=21577254122) (b:=21577359360) (c:=21577440355) (lo:=948599307) (mid:=948603662) (hi:=948607078) (u:=4355) (v:=3416) delta4054 delta4055 (c4054 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4060 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577850880=948624274 :=
  positive_midpoint (a:=21577440355) (b:=21577850880) (c:=21578219520) (lo:=948607078) (mid:=948624274) (hi:=948639733) (u:=17196) (v:=15459) b4056_4060 b4060_4064 (c4056 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4058 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577605120=948613929 :=
  positive_midpoint (a:=21577440355) (b:=21577605120) (c:=21577850880) (lo:=948607078) (mid:=948613929) (hi:=948624274) (u:=6851) (v:=10345) b4056_4058 b4058_4060 (c4056 h0 h1) (c4060 h0 h1) (by decide) (by decide)
theorem c4057 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577482240=948608858 :=
  positive_midpoint (a:=21577440355) (b:=21577482240) (c:=21577605120) (lo:=948607078) (mid:=948608858) (hi:=948613929) (u:=1780) (v:=5071) delta4056 delta4057 (c4056 h0 h1) (c4058 h0 h1) (by decide) (by decide)
theorem c4059 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577728000=948619145 :=
  positive_midpoint (a:=21577605120) (b:=21577728000) (c:=21577850880) (lo:=948613929) (mid:=948619145) (hi:=948624274) (u:=5216) (v:=5129) delta4058 delta4059 (c4058 h0 h1) (c4060 h0 h1) (by decide) (by decide)
theorem c4062 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578092195=948634413 :=
  positive_midpoint (a:=21577850880) (b:=21578092195) (c:=21578219520) (lo:=948624274) (mid:=948634413) (hi:=948639733) (u:=10139) (v:=5320) b4060_4062 b4062_4064 (c4060 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4061 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21577973760=948629504 :=
  positive_midpoint (a:=21577850880) (b:=21577973760) (c:=21578092195) (lo:=948624274) (mid:=948629504) (hi:=948634413) (u:=5230) (v:=4909) delta4060 delta4061 (c4060 h0 h1) (c4062 h0 h1) (by decide) (by decide)
theorem c4063 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578096640=948634591 :=
  positive_midpoint (a:=21578092195) (b:=21578096640) (c:=21578219520) (lo:=948634413) (mid:=948634591) (hi:=948639733) (u:=178) (v:=5142) delta4062 delta4063 (c4062 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4080 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580062720=948717127 :=
  positive_midpoint (a:=21578219520) (b:=21580062720) (c:=21581783040) (lo:=948639733) (mid:=948717127) (hi:=948789172) (u:=77394) (v:=72045) b4064_4080 b4080_4096 (c4064 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4072 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579202560=948681083 :=
  positive_midpoint (a:=21578219520) (b:=21579202560) (c:=21580062720) (lo:=948639733) (mid:=948681083) (hi:=948717127) (u:=41350) (v:=36044) b4064_4072 b4072_4080 (c4064 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4068 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578711040=948660444 :=
  positive_midpoint (a:=21578219520) (b:=21578711040) (c:=21579202560) (lo:=948639733) (mid:=948660444) (hi:=948681083) (u:=20711) (v:=20639) b4064_4068 b4068_4072 (c4064 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4066 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578465280=948650118 :=
  positive_midpoint (a:=21578219520) (b:=21578465280) (c:=21578711040) (lo:=948639733) (mid:=948650118) (hi:=948660444) (u:=10385) (v:=10326) b4064_4066 b4066_4068 (c4064 h0 h1) (c4068 h0 h1) (by decide) (by decide)
theorem c4065 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578342400=948644886 :=
  positive_midpoint (a:=21578219520) (b:=21578342400) (c:=21578465280) (lo:=948639733) (mid:=948644886) (hi:=948650118) (u:=5153) (v:=5232) delta4064 delta4065 (c4064 h0 h1) (c4066 h0 h1) (by decide) (by decide)
theorem c4067 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578588160=948655265 :=
  positive_midpoint (a:=21578465280) (b:=21578588160) (c:=21578711040) (lo:=948650118) (mid:=948655265) (hi:=948660444) (u:=5147) (v:=5179) delta4066 delta4067 (c4066 h0 h1) (c4068 h0 h1) (by decide) (by decide)
theorem c4070 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578956800=948670765 :=
  positive_midpoint (a:=21578711040) (b:=21578956800) (c:=21579202560) (lo:=948660444) (mid:=948670765) (hi:=948681083) (u:=10321) (v:=10318) b4068_4070 b4070_4072 (c4068 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4069 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21578833920=948665573 :=
  positive_midpoint (a:=21578711040) (b:=21578833920) (c:=21578956800) (lo:=948660444) (mid:=948665573) (hi:=948670765) (u:=5129) (v:=5192) delta4068 delta4069 (c4068 h0 h1) (c4070 h0 h1) (by decide) (by decide)
theorem c4071 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579079680=948675932 :=
  positive_midpoint (a:=21578956800) (b:=21579079680) (c:=21579202560) (lo:=948670765) (mid:=948675932) (hi:=948681083) (u:=5167) (v:=5151) delta4070 delta4071 (c4070 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4076 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579675399=948700850 :=
  positive_midpoint (a:=21579202560) (b:=21579675399) (c:=21580062720) (lo:=948681083) (mid:=948700850) (hi:=948717127) (u:=19767) (v:=16277) b4072_4076 b4076_4080 (c4072 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4074 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579448320=948691277 :=
  positive_midpoint (a:=21579202560) (b:=21579448320) (c:=21579675399) (lo:=948681083) (mid:=948691277) (hi:=948700850) (u:=10194) (v:=9573) b4072_4074 b4074_4076 (c4072 h0 h1) (c4076 h0 h1) (by decide) (by decide)
theorem c4073 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579325440=948686175 :=
  positive_midpoint (a:=21579202560) (b:=21579325440) (c:=21579448320) (lo:=948681083) (mid:=948686175) (hi:=948691277) (u:=5092) (v:=5102) delta4072 delta4073 (c4072 h0 h1) (c4074 h0 h1) (by decide) (by decide)
theorem c4075 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579571200=948696456 :=
  positive_midpoint (a:=21579448320) (b:=21579571200) (c:=21579675399) (lo:=948691277) (mid:=948696456) (hi:=948700850) (u:=5179) (v:=4394) delta4074 delta4075 (c4074 h0 h1) (c4076 h0 h1) (by decide) (by decide)
theorem c4078 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579816960=948706796 :=
  positive_midpoint (a:=21579675399) (b:=21579816960) (c:=21580062720) (lo:=948700850) (mid:=948706796) (hi:=948717127) (u:=5946) (v:=10331) b4076_4078 b4078_4080 (c4076 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4077 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579694080=948701631 :=
  positive_midpoint (a:=21579675399) (b:=21579694080) (c:=21579816960) (lo:=948700850) (mid:=948701631) (hi:=948706796) (u:=781) (v:=5165) delta4076 delta4077 (c4076 h0 h1) (c4078 h0 h1) (by decide) (by decide)
theorem c4079 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21579939840=948711965 :=
  positive_midpoint (a:=21579816960) (b:=21579939840) (c:=21580062720) (lo:=948706796) (mid:=948711965) (hi:=948717127) (u:=5169) (v:=5162) delta4078 delta4079 (c4078 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4088 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580922880=948753019 :=
  positive_midpoint (a:=21580062720) (b:=21580922880) (c:=21581783040) (lo:=948717127) (mid:=948753019) (hi:=948789172) (u:=35892) (v:=36153) b4080_4088 b4088_4096 (c4080 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4084 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580431360=948732538 :=
  positive_midpoint (a:=21580062720) (b:=21580431360) (c:=21580922880) (lo:=948717127) (mid:=948732538) (hi:=948753019) (u:=15411) (v:=20481) b4080_4084 b4084_4088 (c4080 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4082 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580234232=948724328 :=
  positive_midpoint (a:=21580062720) (b:=21580234232) (c:=21580431360) (lo:=948717127) (mid:=948724328) (hi:=948732538) (u:=7201) (v:=8210) b4080_4082 b4082_4084 (c4080 h0 h1) (c4084 h0 h1) (by decide) (by decide)
theorem c4081 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580185600=948722254 :=
  positive_midpoint (a:=21580062720) (b:=21580185600) (c:=21580234232) (lo:=948717127) (mid:=948722254) (hi:=948724328) (u:=5127) (v:=2074) delta4080 delta4081 (c4080 h0 h1) (c4082 h0 h1) (by decide) (by decide)
theorem c4083 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580308480=948727418 :=
  positive_midpoint (a:=21580234232) (b:=21580308480) (c:=21580431360) (lo:=948724328) (mid:=948727418) (hi:=948732538) (u:=3090) (v:=5120) delta4082 delta4083 (c4082 h0 h1) (c4084 h0 h1) (by decide) (by decide)
theorem c4086 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580677120=948742745 :=
  positive_midpoint (a:=21580431360) (b:=21580677120) (c:=21580922880) (lo:=948732538) (mid:=948742745) (hi:=948753019) (u:=10207) (v:=10274) b4084_4086 b4086_4088 (c4084 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4085 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580554240=948737662 :=
  positive_midpoint (a:=21580431360) (b:=21580554240) (c:=21580677120) (lo:=948732538) (mid:=948737662) (hi:=948742745) (u:=5124) (v:=5083) delta4084 delta4085 (c4084 h0 h1) (c4086 h0 h1) (by decide) (by decide)
theorem c4087 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21580800000=948747900 :=
  positive_midpoint (a:=21580677120) (b:=21580800000) (c:=21580922880) (lo:=948742745) (mid:=948747900) (hi:=948753019) (u:=5155) (v:=5119) delta4086 delta4087 (c4086 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4092 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581351986=948770993 :=
  positive_midpoint (a:=21580922880) (b:=21581351986) (c:=21581783040) (lo:=948753019) (mid:=948770993) (hi:=948789172) (u:=17974) (v:=18179) b4088_4092 b4092_4096 (c4088 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4090 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581168640=948763290 :=
  positive_midpoint (a:=21580922880) (b:=21581168640) (c:=21581351986) (lo:=948753019) (mid:=948763290) (hi:=948770993) (u:=10271) (v:=7703) b4088_4090 b4090_4092 (c4088 h0 h1) (c4092 h0 h1) (by decide) (by decide)
theorem c4089 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581045760=948758171 :=
  positive_midpoint (a:=21580922880) (b:=21581045760) (c:=21581168640) (lo:=948753019) (mid:=948758171) (hi:=948763290) (u:=5152) (v:=5119) delta4088 delta4089 (c4088 h0 h1) (c4090 h0 h1) (by decide) (by decide)
theorem c4091 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581291520=948768445 :=
  positive_midpoint (a:=21581168640) (b:=21581291520) (c:=21581351986) (lo:=948763290) (mid:=948768445) (hi:=948770993) (u:=5155) (v:=2548) delta4090 delta4091 (c4090 h0 h1) (c4092 h0 h1) (by decide) (by decide)
theorem c4094 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581537280=948778865 :=
  positive_midpoint (a:=21581351986) (b:=21581537280) (c:=21581783040) (lo:=948770993) (mid:=948778865) (hi:=948789172) (u:=7872) (v:=10307) b4092_4094 b4094_4096 (c4092 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4093 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581414400=948773675 :=
  positive_midpoint (a:=21581351986) (b:=21581414400) (c:=21581537280) (lo:=948770993) (mid:=948773675) (hi:=948778865) (u:=2682) (v:=5190) delta4092 delta4093 (c4092 h0 h1) (c4094 h0 h1) (by decide) (by decide)
theorem c4095 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581660160=948783986 :=
  positive_midpoint (a:=21581537280) (b:=21581660160) (c:=21581783040) (lo:=948778865) (mid:=948783986) (hi:=948789172) (u:=5121) (v:=5186) delta4094 delta4095 (c4094 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem rank463483FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21575764375:ℕ).primeCounting=948536776 := c4038 h0 h1
theorem rank463459FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21576881665:ℕ).primeCounting=948583586 := c4048 h0 h1
theorem rank463457FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21576974778:ℕ).primeCounting=948587541 := c4049 h0 h1
theorem rank463453FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21577161006:ℕ).primeCounting=948595450 := c4052 h0 h1
theorem rank463451FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21577254121:ℕ).primeCounting=948599307 := c4054 h0 h1
theorem rank463447FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21577440354:ℕ).primeCounting=948607078 := c4056 h0 h1
theorem rank463433FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21578092194:ℕ).primeCounting=948634413 := c4062 h0 h1
theorem rank463399FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21579675398:ℕ).primeCounting=948700850 := c4076 h0 h1
theorem rank463387FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21580234231:ℕ).primeCounting=948724328 := c4082 h0 h1
theorem rank463363FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21581351985:ℕ).primeCounting=948770993 := c4092 h0 h1
end ConfirmedCensus21166940160To21670256640
