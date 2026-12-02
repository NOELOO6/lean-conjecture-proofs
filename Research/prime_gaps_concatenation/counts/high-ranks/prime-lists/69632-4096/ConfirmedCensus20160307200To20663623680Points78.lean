module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds78
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c5006 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662149120=910104604 :=
  positive_midpoint (a:=20660551680) (b:=20662149120) (c:=20663623680) (lo:=910037352) (mid:=910104604) (hi:=910166351) (u:=67252) (v:=61747) b4992_5006 b5006_5020 (c4992 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c4999 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661411840=910073612 :=
  positive_midpoint (a:=20660551680) (b:=20661411840) (c:=20662149120) (lo:=910037352) (mid:=910073612) (hi:=910104604) (u:=36260) (v:=30992) b4992_4999 b4999_5006 (c4992 h0 h1) (c5006 h0 h1) (by decide) (by decide)
theorem c4996 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661043200=910058048 :=
  positive_midpoint (a:=20660551680) (b:=20661043200) (c:=20661411840) (lo:=910037352) (mid:=910058048) (hi:=910073612) (u:=20696) (v:=15564) b4992_4996 b4996_4999 (c4992 h0 h1) (c4999 h0 h1) (by decide) (by decide)
theorem c4994 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20660797440=910047652 :=
  positive_midpoint (a:=20660551680) (b:=20660797440) (c:=20661043200) (lo:=910037352) (mid:=910047652) (hi:=910058048) (u:=10300) (v:=10396) b4992_4994 b4994_4996 (c4992 h0 h1) (c4996 h0 h1) (by decide) (by decide)
theorem c4993 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20660674560=910042558 :=
  positive_midpoint (a:=20660551680) (b:=20660674560) (c:=20660797440) (lo:=910037352) (mid:=910042558) (hi:=910047652) (u:=5206) (v:=5094) delta4992 delta4993 (c4992 h0 h1) (c4994 h0 h1) (by decide) (by decide)
theorem c4995 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20660920320=910052882 :=
  positive_midpoint (a:=20660797440) (b:=20660920320) (c:=20661043200) (lo:=910047652) (mid:=910052882) (hi:=910058048) (u:=5230) (v:=5166) delta4994 delta4995 (c4994 h0 h1) (c4996 h0 h1) (by decide) (by decide)
theorem c4998 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661288960=910068495 :=
  positive_midpoint (a:=20661043200) (b:=20661288960) (c:=20661411840) (lo:=910058048) (mid:=910068495) (hi:=910073612) (u:=10447) (v:=5117) b4996_4998 delta4998 (c4996 h0 h1) (c4999 h0 h1) (by decide) (by decide)
theorem c4997 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661166080=910063279 :=
  positive_midpoint (a:=20661043200) (b:=20661166080) (c:=20661288960) (lo:=910058048) (mid:=910063279) (hi:=910068495) (u:=5231) (v:=5216) delta4996 delta4997 (c4996 h0 h1) (c4998 h0 h1) (by decide) (by decide)
theorem c5003 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661780480=910089180 :=
  positive_midpoint (a:=20661411840) (b:=20661780480) (c:=20662149120) (lo:=910073612) (mid:=910089180) (hi:=910104604) (u:=15568) (v:=15424) b4999_5003 b5003_5006 (c4999 h0 h1) (c5006 h0 h1) (by decide) (by decide)
theorem c5001 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661541228=910079065 :=
  positive_midpoint (a:=20661411840) (b:=20661541228) (c:=20661780480) (lo:=910073612) (mid:=910079065) (hi:=910089180) (u:=5453) (v:=10115) b4999_5001 b5001_5003 (c4999 h0 h1) (c5003 h0 h1) (by decide) (by decide)
theorem c5000 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661534720=910078790 :=
  positive_midpoint (a:=20661411840) (b:=20661534720) (c:=20661541228) (lo:=910073612) (mid:=910078790) (hi:=910079065) (u:=5178) (v:=275) delta4999 delta5000 (c4999 h0 h1) (c5001 h0 h1) (by decide) (by decide)
theorem c5002 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661657600=910084010 :=
  positive_midpoint (a:=20661541228) (b:=20661657600) (c:=20661780480) (lo:=910079065) (mid:=910084010) (hi:=910089180) (u:=4945) (v:=5170) delta5001 delta5002 (c5001 h0 h1) (c5003 h0 h1) (by decide) (by decide)
theorem c5005 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662026240=910099474 :=
  positive_midpoint (a:=20661780480) (b:=20662026240) (c:=20662149120) (lo:=910089180) (mid:=910099474) (hi:=910104604) (u:=10294) (v:=5130) b5003_5005 delta5005 (c5003 h0 h1) (c5006 h0 h1) (by decide) (by decide)
theorem c5004 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20661903360=910094332 :=
  positive_midpoint (a:=20661780480) (b:=20661903360) (c:=20662026240) (lo:=910089180) (mid:=910094332) (hi:=910099474) (u:=5152) (v:=5142) delta5003 delta5004 (c5003 h0 h1) (c5005 h0 h1) (by decide) (by decide)
theorem c5013 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662886400=910135539 :=
  positive_midpoint (a:=20662149120) (b:=20662886400) (c:=20663623680) (lo:=910104604) (mid:=910135539) (hi:=910166351) (u:=30935) (v:=30812) b5006_5013 b5013_5020 (c5006 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c5010 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662517760=910120127 :=
  positive_midpoint (a:=20662149120) (b:=20662517760) (c:=20662886400) (lo:=910104604) (mid:=910120127) (hi:=910135539) (u:=15523) (v:=15412) b5006_5010 b5010_5013 (c5006 h0 h1) (c5013 h0 h1) (by decide) (by decide)
theorem c5008 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662394880=910114941 :=
  positive_midpoint (a:=20662149120) (b:=20662394880) (c:=20662517760) (lo:=910104604) (mid:=910114941) (hi:=910120127) (u:=10337) (v:=5186) b5006_5008 b5008_5010 (c5006 h0 h1) (c5010 h0 h1) (by decide) (by decide)
theorem c5007 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662272000=910109702 :=
  positive_midpoint (a:=20662149120) (b:=20662272000) (c:=20662394880) (lo:=910104604) (mid:=910109702) (hi:=910114941) (u:=5098) (v:=5239) delta5006 delta5007 (c5006 h0 h1) (c5008 h0 h1) (by decide) (by decide)
theorem c5009 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662395061=910114948 :=
  positive_midpoint (a:=20662394880) (b:=20662395061) (c:=20662517760) (lo:=910114941) (mid:=910114948) (hi:=910120127) (u:=7) (v:=5179) delta5008 delta5009 (c5008 h0 h1) (c5010 h0 h1) (by decide) (by decide)
theorem c5012 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662763520=910130396 :=
  positive_midpoint (a:=20662517760) (b:=20662763520) (c:=20662886400) (lo:=910120127) (mid:=910130396) (hi:=910135539) (u:=10269) (v:=5143) b5010_5012 delta5012 (c5010 h0 h1) (c5013 h0 h1) (by decide) (by decide)
theorem c5011 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20662640640=910125220 :=
  positive_midpoint (a:=20662517760) (b:=20662640640) (c:=20662763520) (lo:=910120127) (mid:=910125220) (hi:=910130396) (u:=5093) (v:=5176) delta5010 delta5011 (c5010 h0 h1) (c5012 h0 h1) (by decide) (by decide)
theorem c5017 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663255040=910150923 :=
  positive_midpoint (a:=20662886400) (b:=20663255040) (c:=20663623680) (lo:=910135539) (mid:=910150923) (hi:=910166351) (u:=15384) (v:=15428) b5013_5017 b5017_5020 (c5013 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c5015 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663132160=910145853 :=
  positive_midpoint (a:=20662886400) (b:=20663132160) (c:=20663255040) (lo:=910135539) (mid:=910145853) (hi:=910150923) (u:=10314) (v:=5070) b5013_5015 b5015_5017 (c5013 h0 h1) (c5017 h0 h1) (by decide) (by decide)
theorem c5014 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663009280=910140713 :=
  positive_midpoint (a:=20662886400) (b:=20663009280) (c:=20663132160) (lo:=910135539) (mid:=910140713) (hi:=910145853) (u:=5174) (v:=5140) delta5013 delta5014 (c5013 h0 h1) (c5015 h0 h1) (by decide) (by decide)
theorem c5016 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663163572=910147180 :=
  positive_midpoint (a:=20663132160) (b:=20663163572) (c:=20663255040) (lo:=910145853) (mid:=910147180) (hi:=910150923) (u:=1327) (v:=3743) delta5015 delta5016 (c5015 h0 h1) (c5017 h0 h1) (by decide) (by decide)
theorem c5019 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663500800=910161188 :=
  positive_midpoint (a:=20663255040) (b:=20663500800) (c:=20663623680) (lo:=910150923) (mid:=910161188) (hi:=910166351) (u:=10265) (v:=5163) b5017_5019 delta5019 (c5017 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c5018 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663377920=910156074 :=
  positive_midpoint (a:=20663255040) (b:=20663377920) (c:=20663500800) (lo:=910150923) (mid:=910156074) (hi:=910161188) (u:=5151) (v:=5114) delta5017 delta5018 (c5017 h0 h1) (c5019 h0 h1) (by decide) (by decide)
theorem rank483991FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20661541227:ℕ).primeCounting=910079065 := c5001 h0 h1
theorem rank483971FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20662395060:ℕ).primeCounting=910114948 := c5009 h0 h1
theorem rank483953FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20663163571:ℕ).primeCounting=910147180 := c5016 h0 h1
end ConfirmedCensus20160307200To20663623680
