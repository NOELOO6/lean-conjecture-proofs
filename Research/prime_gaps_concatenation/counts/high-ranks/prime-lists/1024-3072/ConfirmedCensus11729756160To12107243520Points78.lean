import PrimeBatchCensus
import ConfirmedCensus11729756160To12107243520Boundaries
import ConfirmedCensus11729756160To12107243520Bounds78
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
namespace ConfirmedCensus11729756160To12107243520
theorem c4996 : Nat.count Nat.Prime 12106997760=546165744 :=
  positive_midpoint (a:=12106752000) (b:=12106997760) (c:=12107243520) (lo:=546155216) (mid:=546165744) (hi:=546176346) (u:=10528) (v:=10602) b4992_4996 b4996_5000 c4992 c5000 (by decide) (by decide)
theorem c4994 : Nat.count Nat.Prime 12106874880=546160489 :=
  positive_midpoint (a:=12106752000) (b:=12106874880) (c:=12106997760) (lo:=546155216) (mid:=546160489) (hi:=546165744) (u:=5273) (v:=5255) b4992_4994 b4994_4996 c4992 c4996 (by decide) (by decide)
theorem c4993 : Nat.count Nat.Prime 12106786702=546156733 :=
  positive_midpoint (a:=12106752000) (b:=12106786702) (c:=12106874880) (lo:=546155216) (mid:=546156733) (hi:=546160489) (u:=1517) (v:=3756) delta4992 delta4993 c4992 c4994 (by decide) (by decide)
theorem c4995 : Nat.count Nat.Prime 12106962594=546164213 :=
  positive_midpoint (a:=12106874880) (b:=12106962594) (c:=12106997760) (lo:=546160489) (mid:=546164213) (hi:=546165744) (u:=3724) (v:=1531) delta4994 delta4995 c4994 c4996 (by decide) (by decide)
theorem c4998 : Nat.count Nat.Prime 12107120640=546171021 :=
  positive_midpoint (a:=12106997760) (b:=12107120640) (c:=12107243520) (lo:=546165744) (mid:=546171021) (hi:=546176346) (u:=5277) (v:=5325) b4996_4998 b4998_5000 c4996 c5000 (by decide) (by decide)
theorem c4997 : Nat.count Nat.Prime 12107109174=546170496 :=
  positive_midpoint (a:=12106997760) (b:=12107109174) (c:=12107120640) (lo:=546165744) (mid:=546170496) (hi:=546171021) (u:=4752) (v:=525) delta4996 delta4997 c4996 c4998 (by decide) (by decide)
theorem c4999 : Nat.count Nat.Prime 12107138490=546171814 :=
  positive_midpoint (a:=12107120640) (b:=12107138490) (c:=12107243520) (lo:=546171021) (mid:=546171814) (hi:=546176346) (u:=793) (v:=4532) delta4998 delta4999 c4998 c5000 (by decide) (by decide)
theorem rank825983 : (12106786701:ℕ).primeCounting=546156733 := c4993
theorem rank825971 : (12106962593:ℕ).primeCounting=546164213 := c4995
theorem rank825961 : (12107109173:ℕ).primeCounting=546170496 := c4997
theorem rank825959 : (12107138489:ℕ).primeCounting=546171814 := c4999
end ConfirmedCensus11729756160To12107243520
