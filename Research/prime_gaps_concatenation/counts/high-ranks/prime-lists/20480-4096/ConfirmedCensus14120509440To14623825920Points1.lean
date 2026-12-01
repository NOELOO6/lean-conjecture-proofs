module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c96 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127759360=632906328 :=
  positive_midpoint (a:=14125301760) (b:=14127759360) (c:=14130462720) (lo:=632801200) (mid:=632906328) (hi:=633022072) (u:=105128) (v:=115744) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126548447=632854525 :=
  positive_midpoint (a:=14125301760) (b:=14126548447) (c:=14127759360) (lo:=632801200) (mid:=632854525) (hi:=632906328) (u:=53325) (v:=51803) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125830070=632823756 :=
  positive_midpoint (a:=14125301760) (b:=14125830070) (c:=14126548447) (lo:=632801200) (mid:=632823756) (hi:=632854525) (u:=22556) (v:=30769) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125630533=632815206 :=
  positive_midpoint (a:=14125301760) (b:=14125630533) (c:=14125830070) (lo:=632801200) (mid:=632815206) (hi:=632823756) (u:=14006) (v:=8550) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125510814=632810149 :=
  positive_midpoint (a:=14125301760) (b:=14125510814) (c:=14125630533) (lo:=632801200) (mid:=632810149) (hi:=632815206) (u:=8949) (v:=5057) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125424640=632806432 :=
  positive_midpoint (a:=14125301760) (b:=14125424640) (c:=14125510814) (lo:=632801200) (mid:=632806432) (hi:=632810149) (u:=5232) (v:=3717) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125547520=632811682 :=
  positive_midpoint (a:=14125510814) (b:=14125547520) (c:=14125630533) (lo:=632810149) (mid:=632811682) (hi:=632815206) (u:=1533) (v:=3524) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125710347=632818635 :=
  positive_midpoint (a:=14125630533) (b:=14125710347) (c:=14125830070) (lo:=632815206) (mid:=632818635) (hi:=632823756) (u:=3429) (v:=5121) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125670400=632816934 :=
  positive_midpoint (a:=14125630533) (b:=14125670400) (c:=14125710347) (lo:=632815206) (mid:=632816934) (hi:=632818635) (u:=1728) (v:=1701) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125793280=632822209 :=
  positive_midpoint (a:=14125710347) (b:=14125793280) (c:=14125830070) (lo:=632818635) (mid:=632822209) (hi:=632823756) (u:=3574) (v:=1547) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126161920=632837897 :=
  positive_midpoint (a:=14125830070) (b:=14126161920) (c:=14126548447) (lo:=632823756) (mid:=632837897) (hi:=632854525) (u:=14141) (v:=16628) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126039040=632832671 :=
  positive_midpoint (a:=14125830070) (b:=14126039040) (c:=14126161920) (lo:=632823756) (mid:=632832671) (hi:=632837897) (u:=8915) (v:=5226) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14125916160=632827429 :=
  positive_midpoint (a:=14125830070) (b:=14125916160) (c:=14126039040) (lo:=632823756) (mid:=632827429) (hi:=632832671) (u:=3673) (v:=5242) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126069521=632833954 :=
  positive_midpoint (a:=14126039040) (b:=14126069521) (c:=14126161920) (lo:=632832671) (mid:=632833954) (hi:=632837897) (u:=1283) (v:=3943) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126407680=632848466 :=
  positive_midpoint (a:=14126161920) (b:=14126407680) (c:=14126548447) (lo:=632837897) (mid:=632848466) (hi:=632854525) (u:=10569) (v:=6059) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126284800=632843190 :=
  positive_midpoint (a:=14126161920) (b:=14126284800) (c:=14126407680) (lo:=632837897) (mid:=632843190) (hi:=632848466) (u:=5293) (v:=5276) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126530560=632853743 :=
  positive_midpoint (a:=14126407680) (b:=14126530560) (c:=14126548447) (lo:=632848466) (mid:=632853743) (hi:=632854525) (u:=5277) (v:=782) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127147150=632880237 :=
  positive_midpoint (a:=14126548447) (b:=14127147150) (c:=14127759360) (lo:=632854525) (mid:=632880237) (hi:=632906328) (u:=25712) (v:=26091) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126899200=632869549 :=
  positive_midpoint (a:=14126548447) (b:=14126899200) (c:=14127147150) (lo:=632854525) (mid:=632869549) (hi:=632880237) (u:=15024) (v:=10688) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126776320=632864304 :=
  positive_midpoint (a:=14126548447) (b:=14126776320) (c:=14126899200) (lo:=632854525) (mid:=632864304) (hi:=632869549) (u:=9779) (v:=5245) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126653440=632859067 :=
  positive_midpoint (a:=14126548447) (b:=14126653440) (c:=14126776320) (lo:=632854525) (mid:=632859067) (hi:=632864304) (u:=4542) (v:=5237) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126827835=632866490 :=
  positive_midpoint (a:=14126776320) (b:=14126827835) (c:=14126899200) (lo:=632864304) (mid:=632866490) (hi:=632869549) (u:=2186) (v:=3059) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127022080=632874786 :=
  positive_midpoint (a:=14126899200) (b:=14127022080) (c:=14127147150) (lo:=632869549) (mid:=632874786) (hi:=632880237) (u:=5237) (v:=5451) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14126907663=632869909 :=
  positive_midpoint (a:=14126899200) (b:=14126907663) (c:=14127022080) (lo:=632869549) (mid:=632869909) (hi:=632874786) (u:=360) (v:=4877) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127144960=632880142 :=
  positive_midpoint (a:=14127022080) (b:=14127144960) (c:=14127147150) (lo:=632874786) (mid:=632880142) (hi:=632880237) (u:=5356) (v:=95) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127513600=632895895 :=
  positive_midpoint (a:=14127147150) (b:=14127513600) (c:=14127759360) (lo:=632880237) (mid:=632895895) (hi:=632906328) (u:=15658) (v:=10433) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127306813=632887044 :=
  positive_midpoint (a:=14127147150) (b:=14127306813) (c:=14127513600) (lo:=632880237) (mid:=632887044) (hi:=632895895) (u:=6807) (v:=8851) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127267840=632885411 :=
  positive_midpoint (a:=14127147150) (b:=14127267840) (c:=14127306813) (lo:=632880237) (mid:=632885411) (hi:=632887044) (u:=5174) (v:=1633) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127390720=632890604 :=
  positive_midpoint (a:=14127306813) (b:=14127390720) (c:=14127513600) (lo:=632887044) (mid:=632890604) (hi:=632895895) (u:=3560) (v:=5291) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127666068=632902361 :=
  positive_midpoint (a:=14127513600) (b:=14127666068) (c:=14127759360) (lo:=632895895) (mid:=632902361) (hi:=632906328) (u:=6466) (v:=3967) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127636480=632901130 :=
  positive_midpoint (a:=14127513600) (b:=14127636480) (c:=14127666068) (lo:=632895895) (mid:=632901130) (hi:=632902361) (u:=5235) (v:=1231) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127745905=632905749 :=
  positive_midpoint (a:=14127666068) (b:=14127745905) (c:=14127759360) (lo:=632902361) (mid:=632905749) (hi:=632906328) (u:=3388) (v:=579) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129111040=632964176 :=
  positive_midpoint (a:=14127759360) (b:=14129111040) (c:=14130462720) (lo:=632906328) (mid:=632964176) (hi:=633022072) (u:=57848) (v:=57896) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128373760=632932614 :=
  positive_midpoint (a:=14127759360) (b:=14128373760) (c:=14129111040) (lo:=632906328) (mid:=632932614) (hi:=632964176) (u:=26286) (v:=31562) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128128000=632922135 :=
  positive_midpoint (a:=14127759360) (b:=14128128000) (c:=14128373760) (lo:=632906328) (mid:=632922135) (hi:=632932614) (u:=15807) (v:=10479) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128005120=632916908 :=
  positive_midpoint (a:=14127759360) (b:=14128005120) (c:=14128128000) (lo:=632906328) (mid:=632916908) (hi:=632922135) (u:=10580) (v:=5227) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14127882240=632911638 :=
  positive_midpoint (a:=14127759360) (b:=14127882240) (c:=14128005120) (lo:=632906328) (mid:=632911638) (hi:=632916908) (u:=5310) (v:=5270) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128025341=632917791 :=
  positive_midpoint (a:=14128005120) (b:=14128025341) (c:=14128128000) (lo:=632916908) (mid:=632917791) (hi:=632922135) (u:=883) (v:=4344) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128264866=632927908 :=
  positive_midpoint (a:=14128128000) (b:=14128264866) (c:=14128373760) (lo:=632922135) (mid:=632927908) (hi:=632932614) (u:=5773) (v:=4706) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128250880=632927304 :=
  positive_midpoint (a:=14128128000) (b:=14128250880) (c:=14128264866) (lo:=632922135) (mid:=632927304) (hi:=632927908) (u:=5169) (v:=604) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128344710=632931389 :=
  positive_midpoint (a:=14128264866) (b:=14128344710) (c:=14128373760) (lo:=632927908) (mid:=632931389) (hi:=632932614) (u:=3481) (v:=1225) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128742400=632948387 :=
  positive_midpoint (a:=14128373760) (b:=14128742400) (c:=14129111040) (lo:=632932614) (mid:=632948387) (hi:=632964176) (u:=15773) (v:=15789) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128504399=632938240 :=
  positive_midpoint (a:=14128373760) (b:=14128504399) (c:=14128742400) (lo:=632932614) (mid:=632938240) (hi:=632948387) (u:=5626) (v:=10147) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128496640=632937876 :=
  positive_midpoint (a:=14128373760) (b:=14128496640) (c:=14128504399) (lo:=632932614) (mid:=632937876) (hi:=632938240) (u:=5262) (v:=364) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128619520=632943123 :=
  positive_midpoint (a:=14128504399) (b:=14128619520) (c:=14128742400) (lo:=632938240) (mid:=632943123) (hi:=632948387) (u:=4883) (v:=5264) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128943565=632956988 :=
  positive_midpoint (a:=14128742400) (b:=14128943565) (c:=14129111040) (lo:=632948387) (mid:=632956988) (hi:=632964176) (u:=8601) (v:=7188) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128865280=632953626 :=
  positive_midpoint (a:=14128742400) (b:=14128865280) (c:=14128943565) (lo:=632948387) (mid:=632953626) (hi:=632956988) (u:=5239) (v:=3362) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14128988160=632958879 :=
  positive_midpoint (a:=14128943565) (b:=14128988160) (c:=14129111040) (lo:=632956988) (mid:=632958879) (hi:=632964176) (u:=1891) (v:=5297) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129821979=632994653 :=
  positive_midpoint (a:=14129111040) (b:=14129821979) (c:=14130462720) (lo:=632964176) (mid:=632994653) (hi:=633022072) (u:=30477) (v:=27419) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129356800=632974717 :=
  positive_midpoint (a:=14129111040) (b:=14129356800) (c:=14129821979) (lo:=632964176) (mid:=632974717) (hi:=632994653) (u:=10541) (v:=19936) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129233920=632969388 :=
  positive_midpoint (a:=14129111040) (b:=14129233920) (c:=14129356800) (lo:=632964176) (mid:=632969388) (hi:=632974717) (u:=5212) (v:=5329) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129223049=632968941 :=
  positive_midpoint (a:=14129111040) (b:=14129223049) (c:=14129233920) (lo:=632964176) (mid:=632968941) (hi:=632969388) (u:=4765) (v:=447) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129342831=632974123 :=
  positive_midpoint (a:=14129233920) (b:=14129342831) (c:=14129356800) (lo:=632969388) (mid:=632974123) (hi:=632974717) (u:=4735) (v:=594) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129602560=632985196 :=
  positive_midpoint (a:=14129356800) (b:=14129602560) (c:=14129821979) (lo:=632974717) (mid:=632985196) (hi:=632994653) (u:=10479) (v:=9457) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129479680=632979966 :=
  positive_midpoint (a:=14129356800) (b:=14129479680) (c:=14129602560) (lo:=632974717) (mid:=632979966) (hi:=632985196) (u:=5249) (v:=5230) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129725440=632990484 :=
  positive_midpoint (a:=14129602560) (b:=14129725440) (c:=14129821979) (lo:=632985196) (mid:=632990484) (hi:=632994653) (u:=5288) (v:=4169) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130061565=633004902 :=
  positive_midpoint (a:=14129821979) (b:=14130061565) (c:=14130462720) (lo:=632994653) (mid:=633004902) (hi:=633022072) (u:=10249) (v:=17170) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129941771=632999762 :=
  positive_midpoint (a:=14129821979) (b:=14129941771) (c:=14130061565) (lo:=632994653) (mid:=632999762) (hi:=633004902) (u:=5109) (v:=5140) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129848320=632995773 :=
  positive_midpoint (a:=14129821979) (b:=14129848320) (c:=14129941771) (lo:=632994653) (mid:=632995773) (hi:=632999762) (u:=1120) (v:=3989) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14129971200=633001002 :=
  positive_midpoint (a:=14129941771) (b:=14129971200) (c:=14130061565) (lo:=632999762) (mid:=633001002) (hi:=633004902) (u:=1240) (v:=3900) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130216960=633011532 :=
  positive_midpoint (a:=14130061565) (b:=14130216960) (c:=14130462720) (lo:=633004902) (mid:=633011532) (hi:=633022072) (u:=6630) (v:=10540) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130094080=633006281 :=
  positive_midpoint (a:=14130061565) (b:=14130094080) (c:=14130216960) (lo:=633004902) (mid:=633006281) (hi:=633011532) (u:=1379) (v:=5251) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130339840=633016799 :=
  positive_midpoint (a:=14130216960) (b:=14130339840) (c:=14130462720) (lo:=633011532) (mid:=633016799) (hi:=633022072) (u:=5267) (v:=5273) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank707939FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125510813:ℕ).primeCounting=632810149 := c66 h0 h1
theorem rank707933FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125630532:ℕ).primeCounting=632815206 := c68 h0 h1
theorem rank707929FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125710346:ℕ).primeCounting=632818635 := c70 h0 h1
theorem rank707923FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14125830069:ℕ).primeCounting=632823756 := c72 h0 h1
theorem rank707911FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14126069520:ℕ).primeCounting=632833954 := c75 h0 h1
theorem rank707887FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14126548446:ℕ).primeCounting=632854525 := c80 h0 h1
theorem rank707873FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14126827834:ℕ).primeCounting=632866490 := c83 h0 h1
theorem rank707869FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14126907662:ℕ).primeCounting=632869909 := c85 h0 h1
theorem rank707857FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14127147149:ℕ).primeCounting=632880237 := c88 h0 h1
theorem rank707849FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14127306812:ℕ).primeCounting=632887044 := c90 h0 h1
theorem rank707831FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14127666067:ℕ).primeCounting=632902361 := c94 h0 h1
theorem rank707827FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14127745904:ℕ).primeCounting=632905749 := c95 h0 h1
theorem rank707813FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14128025340:ℕ).primeCounting=632917791 := c99 h0 h1
theorem rank707801FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14128264865:ℕ).primeCounting=632927908 := c102 h0 h1
theorem rank707797FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14128344709:ℕ).primeCounting=632931389 := c103 h0 h1
theorem rank707789FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14128504398:ℕ).primeCounting=632938240 := c106 h0 h1
theorem rank707767FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14128943564:ℕ).primeCounting=632956988 := c110 h0 h1
theorem rank707753FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14129223048:ℕ).primeCounting=632968941 := c113 h0 h1
theorem rank707747FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14129342830:ℕ).primeCounting=632974123 := c115 h0 h1
theorem rank707723FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14129821978:ℕ).primeCounting=632994653 := c120 h0 h1
theorem rank707717FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14129941770:ℕ).primeCounting=632999762 := c122 h0 h1
theorem rank707711FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130061564:ℕ).primeCounting=633004902 := c124 h0 h1
end ConfirmedCensus14120509440To14623825920
