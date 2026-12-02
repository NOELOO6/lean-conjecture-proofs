module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Boundaries
import ConfirmedCensus32239902720To32743219200Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem c96 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250716160=1393162527 :=
  positive_midpoint (a:=32247152640) (b:=32250716160) (c:=32254402560) (lo:=1393015022) (mid:=1393162527) (hi:=1393314661) (u:=147505) (v:=152134) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248995840=1393091230 :=
  positive_midpoint (a:=32247152640) (b:=32248995840) (c:=32250716160) (lo:=1393015022) (mid:=1393091230) (hi:=1393162527) (u:=76208) (v:=71297) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248135680=1393055650 :=
  positive_midpoint (a:=32247152640) (b:=32248135680) (c:=32248995840) (lo:=1393015022) (mid:=1393055650) (hi:=1393091230) (u:=40628) (v:=35580) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247644160=1393035374 :=
  positive_midpoint (a:=32247152640) (b:=32247644160) (c:=32248135680) (lo:=1393015022) (mid:=1393035374) (hi:=1393055650) (u:=20352) (v:=20276) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247398400=1393025203 :=
  positive_midpoint (a:=32247152640) (b:=32247398400) (c:=32247644160) (lo:=1393015022) (mid:=1393025203) (hi:=1393035374) (u:=10181) (v:=10171) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247275520=1393020099 :=
  positive_midpoint (a:=32247152640) (b:=32247275520) (c:=32247398400) (lo:=1393015022) (mid:=1393020099) (hi:=1393025203) (u:=5077) (v:=5104) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247521280=1393030307 :=
  positive_midpoint (a:=32247398400) (b:=32247521280) (c:=32247644160) (lo:=1393025203) (mid:=1393030307) (hi:=1393035374) (u:=5104) (v:=5067) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247889920=1393045467 :=
  positive_midpoint (a:=32247644160) (b:=32247889920) (c:=32248135680) (lo:=1393035374) (mid:=1393045467) (hi:=1393055650) (u:=10093) (v:=10183) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247767040=1393040376 :=
  positive_midpoint (a:=32247644160) (b:=32247767040) (c:=32247889920) (lo:=1393035374) (mid:=1393040376) (hi:=1393045467) (u:=5002) (v:=5091) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248012800=1393050614 :=
  positive_midpoint (a:=32247889920) (b:=32248012800) (c:=32248135680) (lo:=1393045467) (mid:=1393050614) (hi:=1393055650) (u:=5147) (v:=5036) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248597993=1393074747 :=
  positive_midpoint (a:=32248135680) (b:=32248597993) (c:=32248995840) (lo:=1393055650) (mid:=1393074747) (hi:=1393091230) (u:=19097) (v:=16483) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248381440=1393065848 :=
  positive_midpoint (a:=32248135680) (b:=32248381440) (c:=32248597993) (lo:=1393055650) (mid:=1393065848) (hi:=1393074747) (u:=10198) (v:=8899) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248258560=1393060797 :=
  positive_midpoint (a:=32248135680) (b:=32248258560) (c:=32248381440) (lo:=1393055650) (mid:=1393060797) (hi:=1393065848) (u:=5147) (v:=5051) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248504320=1393070882 :=
  positive_midpoint (a:=32248381440) (b:=32248504320) (c:=32248597993) (lo:=1393065848) (mid:=1393070882) (hi:=1393074747) (u:=5034) (v:=3865) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248750080=1393081037 :=
  positive_midpoint (a:=32248597993) (b:=32248750080) (c:=32248995840) (lo:=1393074747) (mid:=1393081037) (hi:=1393091230) (u:=6290) (v:=10193) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248627200=1393075918 :=
  positive_midpoint (a:=32248597993) (b:=32248627200) (c:=32248750080) (lo:=1393074747) (mid:=1393075918) (hi:=1393081037) (u:=1171) (v:=5119) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32248872960=1393086138 :=
  positive_midpoint (a:=32248750080) (b:=32248872960) (c:=32248995840) (lo:=1393081037) (mid:=1393086138) (hi:=1393091230) (u:=5101) (v:=5092) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249733120=1393121813 :=
  positive_midpoint (a:=32248995840) (b:=32249733120) (c:=32250716160) (lo:=1393091230) (mid:=1393121813) (hi:=1393162527) (u:=30583) (v:=40714) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249364480=1393106676 :=
  positive_midpoint (a:=32248995840) (b:=32249364480) (c:=32249733120) (lo:=1393091230) (mid:=1393106676) (hi:=1393121813) (u:=15446) (v:=15137) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249118720=1393096316 :=
  positive_midpoint (a:=32248995840) (b:=32249118720) (c:=32249364480) (lo:=1393091230) (mid:=1393096316) (hi:=1393106676) (u:=5086) (v:=10360) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249013987=1393091965 :=
  positive_midpoint (a:=32248995840) (b:=32249013987) (c:=32249118720) (lo:=1393091230) (mid:=1393091965) (hi:=1393096316) (u:=735) (v:=4351) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249241600=1393101557 :=
  positive_midpoint (a:=32249118720) (b:=32249241600) (c:=32249364480) (lo:=1393096316) (mid:=1393101557) (hi:=1393106676) (u:=5241) (v:=5119) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249610240=1393116785 :=
  positive_midpoint (a:=32249364480) (b:=32249610240) (c:=32249733120) (lo:=1393106676) (mid:=1393116785) (hi:=1393121813) (u:=10109) (v:=5028) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249487360=1393111740 :=
  positive_midpoint (a:=32249364480) (b:=32249487360) (c:=32249610240) (lo:=1393106676) (mid:=1393111740) (hi:=1393116785) (u:=5064) (v:=5045) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249637998=1393117918 :=
  positive_midpoint (a:=32249610240) (b:=32249637998) (c:=32249733120) (lo:=1393116785) (mid:=1393117918) (hi:=1393121813) (u:=1133) (v:=3895) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250224640=1393142222 :=
  positive_midpoint (a:=32249733120) (b:=32250224640) (c:=32250716160) (lo:=1393121813) (mid:=1393142222) (hi:=1393162527) (u:=20409) (v:=20305) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249978880=1393132012 :=
  positive_midpoint (a:=32249733120) (b:=32249978880) (c:=32250224640) (lo:=1393121813) (mid:=1393132012) (hi:=1393142222) (u:=10199) (v:=10210) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32249856000=1393126898 :=
  positive_midpoint (a:=32249733120) (b:=32249856000) (c:=32249978880) (lo:=1393121813) (mid:=1393126898) (hi:=1393132012) (u:=5085) (v:=5114) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250101760=1393137149 :=
  positive_midpoint (a:=32249978880) (b:=32250101760) (c:=32250224640) (lo:=1393132012) (mid:=1393137149) (hi:=1393142222) (u:=5137) (v:=5073) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250470400=1393152369 :=
  positive_midpoint (a:=32250224640) (b:=32250470400) (c:=32250716160) (lo:=1393142222) (mid:=1393152369) (hi:=1393162527) (u:=10147) (v:=10158) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250347520=1393147286 :=
  positive_midpoint (a:=32250224640) (b:=32250347520) (c:=32250470400) (lo:=1393142222) (mid:=1393147286) (hi:=1393152369) (u:=5064) (v:=5083) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250593280=1393157426 :=
  positive_midpoint (a:=32250470400) (b:=32250593280) (c:=32250716160) (lo:=1393152369) (mid:=1393157426) (hi:=1393162527) (u:=5057) (v:=5101) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252682240=1393243696 :=
  positive_midpoint (a:=32250716160) (b:=32252682240) (c:=32254402560) (lo:=1393162527) (mid:=1393243696) (hi:=1393314661) (u:=81169) (v:=70965) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251699200=1393202988 :=
  positive_midpoint (a:=32250716160) (b:=32251699200) (c:=32252682240) (lo:=1393162527) (mid:=1393202988) (hi:=1393243696) (u:=40461) (v:=40708) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251207680=1393182805 :=
  positive_midpoint (a:=32250716160) (b:=32251207680) (c:=32251699200) (lo:=1393162527) (mid:=1393182805) (hi:=1393202988) (u:=20278) (v:=20183) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250961920=1393172595 :=
  positive_midpoint (a:=32250716160) (b:=32250961920) (c:=32251207680) (lo:=1393162527) (mid:=1393172595) (hi:=1393182805) (u:=10068) (v:=10210) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32250839040=1393167581 :=
  positive_midpoint (a:=32250716160) (b:=32250839040) (c:=32250961920) (lo:=1393162527) (mid:=1393167581) (hi:=1393172595) (u:=5054) (v:=5014) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251084800=1393177723 :=
  positive_midpoint (a:=32250961920) (b:=32251084800) (c:=32251207680) (lo:=1393172595) (mid:=1393177723) (hi:=1393182805) (u:=5128) (v:=5082) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251453440=1393192884 :=
  positive_midpoint (a:=32251207680) (b:=32251453440) (c:=32251699200) (lo:=1393182805) (mid:=1393192884) (hi:=1393202988) (u:=10079) (v:=10104) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251330560=1393187924 :=
  positive_midpoint (a:=32251207680) (b:=32251330560) (c:=32251453440) (lo:=1393182805) (mid:=1393187924) (hi:=1393192884) (u:=5119) (v:=4960) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251576320=1393197978 :=
  positive_midpoint (a:=32251453440) (b:=32251576320) (c:=32251699200) (lo:=1393192884) (mid:=1393197978) (hi:=1393202988) (u:=5094) (v:=5010) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252190720=1393223395 :=
  positive_midpoint (a:=32251699200) (b:=32252190720) (c:=32252682240) (lo:=1393202988) (mid:=1393223395) (hi:=1393243696) (u:=20407) (v:=20301) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251944960=1393213264 :=
  positive_midpoint (a:=32251699200) (b:=32251944960) (c:=32252190720) (lo:=1393202988) (mid:=1393213264) (hi:=1393223395) (u:=10276) (v:=10131) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32251822080=1393208154 :=
  positive_midpoint (a:=32251699200) (b:=32251822080) (c:=32251944960) (lo:=1393202988) (mid:=1393208154) (hi:=1393213264) (u:=5166) (v:=5110) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252067840=1393218302 :=
  positive_midpoint (a:=32251944960) (b:=32252067840) (c:=32252190720) (lo:=1393213264) (mid:=1393218302) (hi:=1393223395) (u:=5038) (v:=5093) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252436480=1393233500 :=
  positive_midpoint (a:=32252190720) (b:=32252436480) (c:=32252682240) (lo:=1393223395) (mid:=1393233500) (hi:=1393243696) (u:=10105) (v:=10196) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252313600=1393228434 :=
  positive_midpoint (a:=32252190720) (b:=32252313600) (c:=32252436480) (lo:=1393223395) (mid:=1393228434) (hi:=1393233500) (u:=5039) (v:=5066) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252559360=1393238579 :=
  positive_midpoint (a:=32252436480) (b:=32252559360) (c:=32252682240) (lo:=1393233500) (mid:=1393238579) (hi:=1393243696) (u:=5079) (v:=5117) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253542400=1393279140 :=
  positive_midpoint (a:=32252682240) (b:=32253542400) (c:=32254402560) (lo:=1393243696) (mid:=1393279140) (hi:=1393314661) (u:=35444) (v:=35521) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253050880=1393258799 :=
  positive_midpoint (a:=32252682240) (b:=32253050880) (c:=32253542400) (lo:=1393243696) (mid:=1393258799) (hi:=1393279140) (u:=15103) (v:=20341) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252928000=1393253769 :=
  positive_midpoint (a:=32252682240) (b:=32252928000) (c:=32253050880) (lo:=1393243696) (mid:=1393253769) (hi:=1393258799) (u:=10073) (v:=5030) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252805120=1393248694 :=
  positive_midpoint (a:=32252682240) (b:=32252805120) (c:=32252928000) (lo:=1393243696) (mid:=1393248694) (hi:=1393253769) (u:=4998) (v:=5075) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32252966467=1393255330 :=
  positive_midpoint (a:=32252928000) (b:=32252966467) (c:=32253050880) (lo:=1393253769) (mid:=1393255330) (hi:=1393258799) (u:=1561) (v:=3469) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253296640=1393268953 :=
  positive_midpoint (a:=32253050880) (b:=32253296640) (c:=32253542400) (lo:=1393258799) (mid:=1393268953) (hi:=1393279140) (u:=10154) (v:=10187) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253173760=1393263843 :=
  positive_midpoint (a:=32253050880) (b:=32253173760) (c:=32253296640) (lo:=1393258799) (mid:=1393263843) (hi:=1393268953) (u:=5044) (v:=5110) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253419520=1393274091 :=
  positive_midpoint (a:=32253296640) (b:=32253419520) (c:=32253542400) (lo:=1393268953) (mid:=1393274091) (hi:=1393279140) (u:=5138) (v:=5049) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253911040=1393294273 :=
  positive_midpoint (a:=32253542400) (b:=32253911040) (c:=32254402560) (lo:=1393279140) (mid:=1393294273) (hi:=1393314661) (u:=15133) (v:=20388) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253665280=1393284175 :=
  positive_midpoint (a:=32253542400) (b:=32253665280) (c:=32253911040) (lo:=1393279140) (mid:=1393284175) (hi:=1393294273) (u:=5035) (v:=10098) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253590631=1393281101 :=
  positive_midpoint (a:=32253542400) (b:=32253590631) (c:=32253665280) (lo:=1393279140) (mid:=1393281101) (hi:=1393284175) (u:=1961) (v:=3074) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32253788160=1393289207 :=
  positive_midpoint (a:=32253665280) (b:=32253788160) (c:=32253911040) (lo:=1393284175) (mid:=1393289207) (hi:=1393294273) (u:=5032) (v:=5066) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254156800=1393304506 :=
  positive_midpoint (a:=32253911040) (b:=32254156800) (c:=32254402560) (lo:=1393294273) (mid:=1393304506) (hi:=1393314661) (u:=10233) (v:=10155) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254033920=1393299406 :=
  positive_midpoint (a:=32253911040) (b:=32254033920) (c:=32254156800) (lo:=1393294273) (mid:=1393299406) (hi:=1393304506) (u:=5133) (v:=5100) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254279680=1393309583 :=
  positive_midpoint (a:=32254156800) (b:=32254279680) (c:=32254402560) (lo:=1393304506) (mid:=1393309583) (hi:=1393314661) (u:=5077) (v:=5078) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank310091FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32248597992:ℕ).primeCounting=1393074747 := c76 h0 h1
theorem rank310087FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32249013986:ℕ).primeCounting=1393091965 := c81 h0 h1
theorem rank310081FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32249637997:ℕ).primeCounting=1393117918 := c87 h0 h1
theorem rank310049FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32252966466:ℕ).primeCounting=1393255330 := c115 h0 h1
theorem rank310043FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32253590630:ℕ).primeCounting=1393281101 := c121 h0 h1
end ConfirmedCensus32239902720To32743219200
