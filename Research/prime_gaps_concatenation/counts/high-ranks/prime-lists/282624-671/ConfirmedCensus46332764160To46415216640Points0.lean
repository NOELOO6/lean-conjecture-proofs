module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus46332764160To46415216640Boundaries
import ConfirmedCensus46332764160To46415216640Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus46332764160To46415216640
theorem c32 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336573440=1970721892 :=
  positive_midpoint (a:=46332764160) (b:=46336573440) (c:=46340259840) (lo:=1970566612) (mid:=1970721892) (hi:=1970872162) (u:=155280) (v:=150270) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334607360=1970641649 :=
  positive_midpoint (a:=46332764160) (b:=46334607360) (c:=46336573440) (lo:=1970566612) (mid:=1970641649) (hi:=1970721892) (u:=75037) (v:=80243) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333624320=1970601663 :=
  positive_midpoint (a:=46332764160) (b:=46333624320) (c:=46334607360) (lo:=1970566612) (mid:=1970601663) (hi:=1970641649) (u:=35051) (v:=39986) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333255680=1970586595 :=
  positive_midpoint (a:=46332764160) (b:=46333255680) (c:=46333624320) (lo:=1970566612) (mid:=1970586595) (hi:=1970601663) (u:=19983) (v:=15068) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333009920=1970576539 :=
  positive_midpoint (a:=46332764160) (b:=46333009920) (c:=46333255680) (lo:=1970566612) (mid:=1970576539) (hi:=1970586595) (u:=9927) (v:=10056) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46332887040=1970571577 :=
  positive_midpoint (a:=46332764160) (b:=46332887040) (c:=46333009920) (lo:=1970566612) (mid:=1970571577) (hi:=1970576539) (u:=4965) (v:=4962) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333132800=1970581573 :=
  positive_midpoint (a:=46333009920) (b:=46333132800) (c:=46333255680) (lo:=1970576539) (mid:=1970581573) (hi:=1970586595) (u:=5034) (v:=5022) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333405923=1970592667 :=
  positive_midpoint (a:=46333255680) (b:=46333405923) (c:=46333624320) (lo:=1970586595) (mid:=1970592667) (hi:=1970601663) (u:=6072) (v:=8996) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333378560=1970591552 :=
  positive_midpoint (a:=46333255680) (b:=46333378560) (c:=46333405923) (lo:=1970586595) (mid:=1970591552) (hi:=1970592667) (u:=4957) (v:=1115) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333501440=1970596586 :=
  positive_midpoint (a:=46333405923) (b:=46333501440) (c:=46333624320) (lo:=1970592667) (mid:=1970596586) (hi:=1970601663) (u:=3919) (v:=5077) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334115840=1970621692 :=
  positive_midpoint (a:=46333624320) (b:=46334115840) (c:=46334607360) (lo:=1970601663) (mid:=1970621692) (hi:=1970641649) (u:=20029) (v:=19957) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333870080=1970611692 :=
  positive_midpoint (a:=46333624320) (b:=46333870080) (c:=46334115840) (lo:=1970601663) (mid:=1970611692) (hi:=1970621692) (u:=10029) (v:=10000) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333747200=1970606619 :=
  positive_midpoint (a:=46333624320) (b:=46333747200) (c:=46333870080) (lo:=1970601663) (mid:=1970606619) (hi:=1970611692) (u:=4956) (v:=5073) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46333992960=1970616656 :=
  positive_midpoint (a:=46333870080) (b:=46333992960) (c:=46334115840) (lo:=1970611692) (mid:=1970616656) (hi:=1970621692) (u:=4964) (v:=5036) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334361600=1970631675 :=
  positive_midpoint (a:=46334115840) (b:=46334361600) (c:=46334607360) (lo:=1970621692) (mid:=1970631675) (hi:=1970641649) (u:=9983) (v:=9974) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334238720=1970626681 :=
  positive_midpoint (a:=46334115840) (b:=46334238720) (c:=46334361600) (lo:=1970621692) (mid:=1970626681) (hi:=1970631675) (u:=4989) (v:=4994) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334484480=1970636665 :=
  positive_midpoint (a:=46334361600) (b:=46334484480) (c:=46334607360) (lo:=1970631675) (mid:=1970636665) (hi:=1970641649) (u:=4990) (v:=4984) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335590400=1970681774 :=
  positive_midpoint (a:=46334607360) (b:=46335590400) (c:=46336573440) (lo:=1970641649) (mid:=1970681774) (hi:=1970721892) (u:=40125) (v:=40118) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335098880=1970661708 :=
  positive_midpoint (a:=46334607360) (b:=46335098880) (c:=46335590400) (lo:=1970641649) (mid:=1970661708) (hi:=1970681774) (u:=20059) (v:=20066) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334853120=1970651685 :=
  positive_midpoint (a:=46334607360) (b:=46334853120) (c:=46335098880) (lo:=1970641649) (mid:=1970651685) (hi:=1970661708) (u:=10036) (v:=10023) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334730240=1970646666 :=
  positive_midpoint (a:=46334607360) (b:=46334730240) (c:=46334853120) (lo:=1970641649) (mid:=1970646666) (hi:=1970651685) (u:=5017) (v:=5019) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46334976000=1970656775 :=
  positive_midpoint (a:=46334853120) (b:=46334976000) (c:=46335098880) (lo:=1970651685) (mid:=1970656775) (hi:=1970661708) (u:=5090) (v:=4933) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335344640=1970671751 :=
  positive_midpoint (a:=46335098880) (b:=46335344640) (c:=46335590400) (lo:=1970661708) (mid:=1970671751) (hi:=1970681774) (u:=10043) (v:=10023) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335221760=1970666717 :=
  positive_midpoint (a:=46335098880) (b:=46335221760) (c:=46335344640) (lo:=1970661708) (mid:=1970666717) (hi:=1970671751) (u:=5009) (v:=5034) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335467520=1970676830 :=
  positive_midpoint (a:=46335344640) (b:=46335467520) (c:=46335590400) (lo:=1970671751) (mid:=1970676830) (hi:=1970681774) (u:=5079) (v:=4944) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336081920=1970701972 :=
  positive_midpoint (a:=46335590400) (b:=46336081920) (c:=46336573440) (lo:=1970681774) (mid:=1970701972) (hi:=1970721892) (u:=20198) (v:=19920) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335836160=1970691827 :=
  positive_midpoint (a:=46335590400) (b:=46335836160) (c:=46336081920) (lo:=1970681774) (mid:=1970691827) (hi:=1970701972) (u:=10053) (v:=10145) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335713280=1970686824 :=
  positive_midpoint (a:=46335590400) (b:=46335713280) (c:=46335836160) (lo:=1970681774) (mid:=1970686824) (hi:=1970691827) (u:=5050) (v:=5003) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46335959040=1970696866 :=
  positive_midpoint (a:=46335836160) (b:=46335959040) (c:=46336081920) (lo:=1970691827) (mid:=1970696866) (hi:=1970701972) (u:=5039) (v:=5106) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336327680=1970711933 :=
  positive_midpoint (a:=46336081920) (b:=46336327680) (c:=46336573440) (lo:=1970701972) (mid:=1970711933) (hi:=1970721892) (u:=9961) (v:=9959) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336204800=1970706936 :=
  positive_midpoint (a:=46336081920) (b:=46336204800) (c:=46336327680) (lo:=1970701972) (mid:=1970706936) (hi:=1970711933) (u:=4964) (v:=4997) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336450560=1970716904 :=
  positive_midpoint (a:=46336327680) (b:=46336450560) (c:=46336573440) (lo:=1970711933) (mid:=1970716904) (hi:=1970721892) (u:=4971) (v:=4988) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338539520=1970802051 :=
  positive_midpoint (a:=46336573440) (b:=46338539520) (c:=46340259840) (lo:=1970721892) (mid:=1970802051) (hi:=1970872162) (u:=80159) (v:=70111) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337556480=1970761887 :=
  positive_midpoint (a:=46336573440) (b:=46337556480) (c:=46338539520) (lo:=1970721892) (mid:=1970761887) (hi:=1970802051) (u:=39995) (v:=40164) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337064960=1970741961 :=
  positive_midpoint (a:=46336573440) (b:=46337064960) (c:=46337556480) (lo:=1970721892) (mid:=1970741961) (hi:=1970761887) (u:=20069) (v:=19926) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336819200=1970732000 :=
  positive_midpoint (a:=46336573440) (b:=46336819200) (c:=46337064960) (lo:=1970721892) (mid:=1970732000) (hi:=1970741961) (u:=10108) (v:=9961) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336696320=1970726935 :=
  positive_midpoint (a:=46336573440) (b:=46336696320) (c:=46336819200) (lo:=1970721892) (mid:=1970726935) (hi:=1970732000) (u:=5043) (v:=5065) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46336942080=1970736982 :=
  positive_midpoint (a:=46336819200) (b:=46336942080) (c:=46337064960) (lo:=1970732000) (mid:=1970736982) (hi:=1970741961) (u:=4982) (v:=4979) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337310720=1970751894 :=
  positive_midpoint (a:=46337064960) (b:=46337310720) (c:=46337556480) (lo:=1970741961) (mid:=1970751894) (hi:=1970761887) (u:=9933) (v:=9993) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337187840=1970746969 :=
  positive_midpoint (a:=46337064960) (b:=46337187840) (c:=46337310720) (lo:=1970741961) (mid:=1970746969) (hi:=1970751894) (u:=5008) (v:=4925) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337433600=1970756887 :=
  positive_midpoint (a:=46337310720) (b:=46337433600) (c:=46337556480) (lo:=1970751894) (mid:=1970756887) (hi:=1970761887) (u:=4993) (v:=5000) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338048000=1970781900 :=
  positive_midpoint (a:=46337556480) (b:=46338048000) (c:=46338539520) (lo:=1970761887) (mid:=1970781900) (hi:=1970802051) (u:=20013) (v:=20151) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337802240=1970771861 :=
  positive_midpoint (a:=46337556480) (b:=46337802240) (c:=46338048000) (lo:=1970761887) (mid:=1970771861) (hi:=1970781900) (u:=9974) (v:=10039) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337679360=1970766887 :=
  positive_midpoint (a:=46337556480) (b:=46337679360) (c:=46337802240) (lo:=1970761887) (mid:=1970766887) (hi:=1970771861) (u:=5000) (v:=4974) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46337925120=1970776877 :=
  positive_midpoint (a:=46337802240) (b:=46337925120) (c:=46338048000) (lo:=1970771861) (mid:=1970776877) (hi:=1970781900) (u:=5016) (v:=5023) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338293760=1970791974 :=
  positive_midpoint (a:=46338048000) (b:=46338293760) (c:=46338539520) (lo:=1970781900) (mid:=1970791974) (hi:=1970802051) (u:=10074) (v:=10077) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338170880=1970786985 :=
  positive_midpoint (a:=46338048000) (b:=46338170880) (c:=46338293760) (lo:=1970781900) (mid:=1970786985) (hi:=1970791974) (u:=5085) (v:=4989) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338416640=1970797021 :=
  positive_midpoint (a:=46338293760) (b:=46338416640) (c:=46338539520) (lo:=1970791974) (mid:=1970797021) (hi:=1970802051) (u:=5047) (v:=5030) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339399680=1970837124 :=
  positive_midpoint (a:=46338539520) (b:=46339399680) (c:=46340259840) (lo:=1970802051) (mid:=1970837124) (hi:=1970872162) (u:=35073) (v:=35038) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338988235=1970820320 :=
  positive_midpoint (a:=46338539520) (b:=46338988235) (c:=46339399680) (lo:=1970802051) (mid:=1970820320) (hi:=1970837124) (u:=18269) (v:=16804) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338785280=1970811989 :=
  positive_midpoint (a:=46338539520) (b:=46338785280) (c:=46338988235) (lo:=1970802051) (mid:=1970811989) (hi:=1970820320) (u:=9938) (v:=8331) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338662400=1970807054 :=
  positive_midpoint (a:=46338539520) (b:=46338662400) (c:=46338785280) (lo:=1970802051) (mid:=1970807054) (hi:=1970811989) (u:=5003) (v:=4935) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46338908160=1970817007 :=
  positive_midpoint (a:=46338785280) (b:=46338908160) (c:=46338988235) (lo:=1970811989) (mid:=1970817007) (hi:=1970820320) (u:=5018) (v:=3313) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339153920=1970827081 :=
  positive_midpoint (a:=46338988235) (b:=46339153920) (c:=46339399680) (lo:=1970820320) (mid:=1970827081) (hi:=1970837124) (u:=6761) (v:=10043) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339031040=1970822081 :=
  positive_midpoint (a:=46338988235) (b:=46339031040) (c:=46339153920) (lo:=1970820320) (mid:=1970822081) (hi:=1970827081) (u:=1761) (v:=5000) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339276800=1970832213 :=
  positive_midpoint (a:=46339153920) (b:=46339276800) (c:=46339399680) (lo:=1970827081) (mid:=1970832213) (hi:=1970837124) (u:=5132) (v:=4911) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339847172=1970855363 :=
  positive_midpoint (a:=46339399680) (b:=46339847172) (c:=46340259840) (lo:=1970837124) (mid:=1970855363) (hi:=1970872162) (u:=18239) (v:=16799) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339645440=1970847099 :=
  positive_midpoint (a:=46339399680) (b:=46339645440) (c:=46339847172) (lo:=1970837124) (mid:=1970847099) (hi:=1970855363) (u:=9975) (v:=8264) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339522560=1970842107 :=
  positive_midpoint (a:=46339399680) (b:=46339522560) (c:=46339645440) (lo:=1970837124) (mid:=1970842107) (hi:=1970847099) (u:=4983) (v:=4992) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339768320=1970852189 :=
  positive_midpoint (a:=46339645440) (b:=46339768320) (c:=46339847172) (lo:=1970847099) (mid:=1970852189) (hi:=1970855363) (u:=5090) (v:=3174) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46340014080=1970862144 :=
  positive_midpoint (a:=46339847172) (b:=46340014080) (c:=46340259840) (lo:=1970855363) (mid:=1970862144) (hi:=1970872162) (u:=6781) (v:=10018) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46339891200=1970857118 :=
  positive_midpoint (a:=46339847172) (b:=46339891200) (c:=46340014080) (lo:=1970855363) (mid:=1970857118) (hi:=1970862144) (u:=1755) (v:=5026) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46340136960=1970867187 :=
  positive_midpoint (a:=46340014080) (b:=46340136960) (c:=46340259840) (lo:=1970862144) (mid:=1970867187) (hi:=1970872162) (u:=5043) (v:=4975) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank215827FromCounts (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : (46333405922:ℕ).primeCounting=1970592667 := c6 h0 h1
theorem rank215801FromCounts (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : (46338988234:ℕ).primeCounting=1970820320 := c52 h0 h1
theorem rank215797FromCounts (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : (46339847171:ℕ).primeCounting=1970855363 := c60 h0 h1
end ConfirmedCensus46332764160To46415216640
