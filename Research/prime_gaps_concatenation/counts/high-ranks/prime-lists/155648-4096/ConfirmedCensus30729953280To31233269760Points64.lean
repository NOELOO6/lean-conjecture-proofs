module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c4128 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190507520=1349314383 :=
  positive_midpoint (a:=31186943898) (b:=31190507520) (c:=31194193920) (lo:=1349166665) (mid:=1349314383) (hi:=1349467543) (u:=147718) (v:=153160) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188787200=1349243385 :=
  positive_midpoint (a:=31186943898) (b:=31188787200) (c:=31190507520) (lo:=1349166665) (mid:=1349243385) (hi:=1349314383) (u:=76720) (v:=70998) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187804160=1349202280 :=
  positive_midpoint (a:=31186943898) (b:=31187804160) (c:=31188787200) (lo:=1349166665) (mid:=1349202280) (hi:=1349243385) (u:=35615) (v:=41105) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187312640=1349181848 :=
  positive_midpoint (a:=31186943898) (b:=31187312640) (c:=31187804160) (lo:=1349166665) (mid:=1349181848) (hi:=1349202280) (u:=15183) (v:=20432) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187066880=1349171698 :=
  positive_midpoint (a:=31186943898) (b:=31187066880) (c:=31187312640) (lo:=1349166665) (mid:=1349171698) (hi:=1349181848) (u:=5033) (v:=10150) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31186944000=1349166670 :=
  positive_midpoint (a:=31186943898) (b:=31186944000) (c:=31187066880) (lo:=1349166665) (mid:=1349166670) (hi:=1349171698) (u:=5) (v:=5028) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187189760=1349176838 :=
  positive_midpoint (a:=31187066880) (b:=31187189760) (c:=31187312640) (lo:=1349171698) (mid:=1349176838) (hi:=1349181848) (u:=5140) (v:=5010) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187558400=1349192075 :=
  positive_midpoint (a:=31187312640) (b:=31187558400) (c:=31187804160) (lo:=1349181848) (mid:=1349192075) (hi:=1349202280) (u:=10227) (v:=10205) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187435520=1349186989 :=
  positive_midpoint (a:=31187312640) (b:=31187435520) (c:=31187558400) (lo:=1349181848) (mid:=1349186989) (hi:=1349192075) (u:=5141) (v:=5086) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187681280=1349197179 :=
  positive_midpoint (a:=31187558400) (b:=31187681280) (c:=31187804160) (lo:=1349192075) (mid:=1349197179) (hi:=1349202280) (u:=5104) (v:=5101) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188295680=1349222963 :=
  positive_midpoint (a:=31187804160) (b:=31188295680) (c:=31188787200) (lo:=1349202280) (mid:=1349222963) (hi:=1349243385) (u:=20683) (v:=20422) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188049920=1349212654 :=
  positive_midpoint (a:=31187804160) (b:=31188049920) (c:=31188295680) (lo:=1349202280) (mid:=1349212654) (hi:=1349222963) (u:=10374) (v:=10309) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31187927040=1349207467 :=
  positive_midpoint (a:=31187804160) (b:=31187927040) (c:=31188049920) (lo:=1349202280) (mid:=1349207467) (hi:=1349212654) (u:=5187) (v:=5187) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188172800=1349217791 :=
  positive_midpoint (a:=31188049920) (b:=31188172800) (c:=31188295680) (lo:=1349212654) (mid:=1349217791) (hi:=1349222963) (u:=5137) (v:=5172) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188541440=1349233113 :=
  positive_midpoint (a:=31188295680) (b:=31188541440) (c:=31188787200) (lo:=1349222963) (mid:=1349233113) (hi:=1349243385) (u:=10150) (v:=10272) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188418560=1349228038 :=
  positive_midpoint (a:=31188295680) (b:=31188418560) (c:=31188541440) (lo:=1349222963) (mid:=1349228038) (hi:=1349233113) (u:=5075) (v:=5075) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188664320=1349238261 :=
  positive_midpoint (a:=31188541440) (b:=31188664320) (c:=31188787200) (lo:=1349233113) (mid:=1349238261) (hi:=1349243385) (u:=5148) (v:=5124) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189647360=1349278928 :=
  positive_midpoint (a:=31188787200) (b:=31189647360) (c:=31190507520) (lo:=1349243385) (mid:=1349278928) (hi:=1349314383) (u:=35543) (v:=35455) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189155840=1349258519 :=
  positive_midpoint (a:=31188787200) (b:=31189155840) (c:=31189647360) (lo:=1349243385) (mid:=1349258519) (hi:=1349278928) (u:=15134) (v:=20409) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188910080=1349248379 :=
  positive_midpoint (a:=31188787200) (b:=31188910080) (c:=31189155840) (lo:=1349243385) (mid:=1349248379) (hi:=1349258519) (u:=4994) (v:=10140) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31188889271=1349247502 :=
  positive_midpoint (a:=31188787200) (b:=31188889271) (c:=31188910080) (lo:=1349243385) (mid:=1349247502) (hi:=1349248379) (u:=4117) (v:=877) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189032960=1349253502 :=
  positive_midpoint (a:=31188910080) (b:=31189032960) (c:=31189155840) (lo:=1349248379) (mid:=1349253502) (hi:=1349258519) (u:=5123) (v:=5017) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189401600=1349268735 :=
  positive_midpoint (a:=31189155840) (b:=31189401600) (c:=31189647360) (lo:=1349258519) (mid:=1349268735) (hi:=1349278928) (u:=10216) (v:=10193) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189278720=1349263654 :=
  positive_midpoint (a:=31189155840) (b:=31189278720) (c:=31189401600) (lo:=1349258519) (mid:=1349263654) (hi:=1349268735) (u:=5135) (v:=5081) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189524480=1349273844 :=
  positive_midpoint (a:=31189401600) (b:=31189524480) (c:=31189647360) (lo:=1349268735) (mid:=1349273844) (hi:=1349278928) (u:=5109) (v:=5084) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190138880=1349299176 :=
  positive_midpoint (a:=31189647360) (b:=31190138880) (c:=31190507520) (lo:=1349278928) (mid:=1349299176) (hi:=1349314383) (u:=20248) (v:=15207) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189893120=1349289003 :=
  positive_midpoint (a:=31189647360) (b:=31189893120) (c:=31190138880) (lo:=1349278928) (mid:=1349289003) (hi:=1349299176) (u:=10075) (v:=10173) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31189770240=1349283990 :=
  positive_midpoint (a:=31189647360) (b:=31189770240) (c:=31189893120) (lo:=1349278928) (mid:=1349283990) (hi:=1349289003) (u:=5062) (v:=5013) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190016000=1349294079 :=
  positive_midpoint (a:=31189893120) (b:=31190016000) (c:=31190138880) (lo:=1349289003) (mid:=1349294079) (hi:=1349299176) (u:=5076) (v:=5097) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190384640=1349309269 :=
  positive_midpoint (a:=31190138880) (b:=31190384640) (c:=31190507520) (lo:=1349299176) (mid:=1349309269) (hi:=1349314383) (u:=10093) (v:=5114) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190261760=1349304259 :=
  positive_midpoint (a:=31190138880) (b:=31190261760) (c:=31190384640) (lo:=1349299176) (mid:=1349304259) (hi:=1349309269) (u:=5083) (v:=5010) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190445743=1349311817 :=
  positive_midpoint (a:=31190384640) (b:=31190445743) (c:=31190507520) (lo:=1349309269) (mid:=1349311817) (hi:=1349314383) (u:=2548) (v:=2566) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192350720=1349391043 :=
  positive_midpoint (a:=31190507520) (b:=31192350720) (c:=31194193920) (lo:=1349314383) (mid:=1349391043) (hi:=1349467543) (u:=76660) (v:=76500) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191367680=1349350061 :=
  positive_midpoint (a:=31190507520) (b:=31191367680) (c:=31192350720) (lo:=1349314383) (mid:=1349350061) (hi:=1349391043) (u:=35678) (v:=40982) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190876160=1349329687 :=
  positive_midpoint (a:=31190507520) (b:=31190876160) (c:=31191367680) (lo:=1349314383) (mid:=1349329687) (hi:=1349350061) (u:=15304) (v:=20374) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190640313=1349319885 :=
  positive_midpoint (a:=31190507520) (b:=31190640313) (c:=31190876160) (lo:=1349314383) (mid:=1349319885) (hi:=1349329687) (u:=5502) (v:=9802) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190630400=1349319484 :=
  positive_midpoint (a:=31190507520) (b:=31190630400) (c:=31190640313) (lo:=1349314383) (mid:=1349319484) (hi:=1349319885) (u:=5101) (v:=401) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190753280=1349324606 :=
  positive_midpoint (a:=31190640313) (b:=31190753280) (c:=31190876160) (lo:=1349319885) (mid:=1349324606) (hi:=1349329687) (u:=4721) (v:=5081) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191121920=1349339767 :=
  positive_midpoint (a:=31190876160) (b:=31191121920) (c:=31191367680) (lo:=1349329687) (mid:=1349339767) (hi:=1349350061) (u:=10080) (v:=10294) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31190999040=1349334682 :=
  positive_midpoint (a:=31190876160) (b:=31190999040) (c:=31191121920) (lo:=1349329687) (mid:=1349334682) (hi:=1349339767) (u:=4995) (v:=5085) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191244800=1349344897 :=
  positive_midpoint (a:=31191121920) (b:=31191244800) (c:=31191367680) (lo:=1349339767) (mid:=1349344897) (hi:=1349350061) (u:=5130) (v:=5164) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191859200=1349370563 :=
  positive_midpoint (a:=31191367680) (b:=31191859200) (c:=31192350720) (lo:=1349350061) (mid:=1349370563) (hi:=1349391043) (u:=20502) (v:=20480) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191613440=1349360307 :=
  positive_midpoint (a:=31191367680) (b:=31191613440) (c:=31191859200) (lo:=1349350061) (mid:=1349360307) (hi:=1349370563) (u:=10246) (v:=10256) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191490560=1349355206 :=
  positive_midpoint (a:=31191367680) (b:=31191490560) (c:=31191613440) (lo:=1349350061) (mid:=1349355206) (hi:=1349360307) (u:=5145) (v:=5101) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191736320=1349365400 :=
  positive_midpoint (a:=31191613440) (b:=31191736320) (c:=31191859200) (lo:=1349360307) (mid:=1349365400) (hi:=1349370563) (u:=5093) (v:=5163) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192104960=1349380871 :=
  positive_midpoint (a:=31191859200) (b:=31192104960) (c:=31192350720) (lo:=1349370563) (mid:=1349380871) (hi:=1349391043) (u:=10308) (v:=10172) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31191982080=1349375715 :=
  positive_midpoint (a:=31191859200) (b:=31191982080) (c:=31192104960) (lo:=1349370563) (mid:=1349375715) (hi:=1349380871) (u:=5152) (v:=5156) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192227840=1349385992 :=
  positive_midpoint (a:=31192104960) (b:=31192227840) (c:=31192350720) (lo:=1349380871) (mid:=1349385992) (hi:=1349391043) (u:=5121) (v:=5051) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193210880=1349426832 :=
  positive_midpoint (a:=31192350720) (b:=31193210880) (c:=31194193920) (lo:=1349391043) (mid:=1349426832) (hi:=1349467543) (u:=35789) (v:=40711) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192719360=1349406490 :=
  positive_midpoint (a:=31192350720) (b:=31192719360) (c:=31193210880) (lo:=1349391043) (mid:=1349406490) (hi:=1349426832) (u:=15447) (v:=20342) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192473600=1349396220 :=
  positive_midpoint (a:=31192350720) (b:=31192473600) (c:=31192719360) (lo:=1349391043) (mid:=1349396220) (hi:=1349406490) (u:=5177) (v:=10270) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192391552=1349392765 :=
  positive_midpoint (a:=31192350720) (b:=31192391552) (c:=31192473600) (lo:=1349391043) (mid:=1349392765) (hi:=1349396220) (u:=1722) (v:=3455) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192596480=1349401364 :=
  positive_midpoint (a:=31192473600) (b:=31192596480) (c:=31192719360) (lo:=1349396220) (mid:=1349401364) (hi:=1349406490) (u:=5144) (v:=5126) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192965120=1349416553 :=
  positive_midpoint (a:=31192719360) (b:=31192965120) (c:=31193210880) (lo:=1349406490) (mid:=1349416553) (hi:=1349426832) (u:=10063) (v:=10279) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31192842240=1349411515 :=
  positive_midpoint (a:=31192719360) (b:=31192842240) (c:=31192965120) (lo:=1349406490) (mid:=1349411515) (hi:=1349416553) (u:=5025) (v:=5038) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193088000=1349421723 :=
  positive_midpoint (a:=31192965120) (b:=31193088000) (c:=31193210880) (lo:=1349416553) (mid:=1349421723) (hi:=1349426832) (u:=5170) (v:=5109) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193702400=1349447183 :=
  positive_midpoint (a:=31193210880) (b:=31193702400) (c:=31194193920) (lo:=1349426832) (mid:=1349447183) (hi:=1349467543) (u:=20351) (v:=20360) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193456640=1349436947 :=
  positive_midpoint (a:=31193210880) (b:=31193456640) (c:=31193702400) (lo:=1349426832) (mid:=1349436947) (hi:=1349447183) (u:=10115) (v:=10236) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193333760=1349431912 :=
  positive_midpoint (a:=31193210880) (b:=31193333760) (c:=31193456640) (lo:=1349426832) (mid:=1349431912) (hi:=1349436947) (u:=5080) (v:=5035) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193579520=1349442090 :=
  positive_midpoint (a:=31193456640) (b:=31193579520) (c:=31193702400) (lo:=1349436947) (mid:=1349442090) (hi:=1349447183) (u:=5143) (v:=5093) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193948160=1349457350 :=
  positive_midpoint (a:=31193702400) (b:=31193948160) (c:=31194193920) (lo:=1349447183) (mid:=1349457350) (hi:=1349467543) (u:=10167) (v:=10193) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31193825280=1349452289 :=
  positive_midpoint (a:=31193702400) (b:=31193825280) (c:=31193948160) (lo:=1349447183) (mid:=1349452289) (hi:=1349457350) (u:=5106) (v:=5061) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31194071040=1349462385 :=
  positive_midpoint (a:=31193948160) (b:=31194071040) (c:=31194193920) (lo:=1349457350) (mid:=1349462385) (hi:=1349467543) (u:=5035) (v:=5158) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank320647FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (31186943897:ℕ).primeCounting=1349166665 := c4096 h0 h1
theorem rank320627FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (31188889270:ℕ).primeCounting=1349247502 := c4113 h0 h1
theorem rank320611FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (31190445742:ℕ).primeCounting=1349311817 := c4127 h0 h1
theorem rank320609FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (31190640312:ℕ).primeCounting=1349319885 := c4130 h0 h1
theorem rank320591FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (31192391551:ℕ).primeCounting=1349392765 := c4145 h0 h1
end ConfirmedCensus30729953280To31233269760
