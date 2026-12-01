module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c4128 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960396800=625745292 :=
  positive_midpoint (a:=13957649700) (b:=13960396800) (c:=13963345920) (lo:=625627826) (mid:=625745292) (hi:=625871616) (u:=117466) (v:=126324) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958896633=625681048 :=
  positive_midpoint (a:=13957649700) (b:=13958896633) (c:=13960396800) (lo:=625627826) (mid:=625681048) (hi:=625745292) (u:=53222) (v:=64244) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958307840=625656000 :=
  positive_midpoint (a:=13957649700) (b:=13958307840) (c:=13958896633) (lo:=625627826) (mid:=625656000) (hi:=625681048) (u:=28174) (v:=25048) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13957816320=625634997 :=
  positive_midpoint (a:=13957649700) (b:=13957816320) (c:=13958307840) (lo:=625627826) (mid:=625634997) (hi:=625656000) (u:=7171) (v:=21003) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13957727627=625631213 :=
  positive_midpoint (a:=13957649700) (b:=13957727627) (c:=13957816320) (lo:=625627826) (mid:=625631213) (hi:=625634997) (u:=3387) (v:=3784) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13957693440=625629718 :=
  positive_midpoint (a:=13957649700) (b:=13957693440) (c:=13957727627) (lo:=625627826) (mid:=625629718) (hi:=625631213) (u:=1892) (v:=1495) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13957766590=625632874 :=
  positive_midpoint (a:=13957727627) (b:=13957766590) (c:=13957816320) (lo:=625631213) (mid:=625632874) (hi:=625634997) (u:=1661) (v:=2123) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958062080=625645454 :=
  positive_midpoint (a:=13957816320) (b:=13958062080) (c:=13958307840) (lo:=625634997) (mid:=625645454) (hi:=625656000) (u:=10457) (v:=10546) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13957939200=625640202 :=
  positive_midpoint (a:=13957816320) (b:=13957939200) (c:=13958062080) (lo:=625634997) (mid:=625640202) (hi:=625645454) (u:=5205) (v:=5252) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958184960=625650774 :=
  positive_midpoint (a:=13958062080) (b:=13958184960) (c:=13958307840) (lo:=625645454) (mid:=625650774) (hi:=625656000) (u:=5320) (v:=5226) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958553600=625666461 :=
  positive_midpoint (a:=13958307840) (b:=13958553600) (c:=13958896633) (lo:=625656000) (mid:=625666461) (hi:=625681048) (u:=10461) (v:=14587) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958430720=625661239 :=
  positive_midpoint (a:=13958307840) (b:=13958430720) (c:=13958553600) (lo:=625656000) (mid:=625661239) (hi:=625666461) (u:=5239) (v:=5222) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958429007=625661157 :=
  positive_midpoint (a:=13958307840) (b:=13958429007) (c:=13958430720) (lo:=625656000) (mid:=625661157) (hi:=625661239) (u:=5157) (v:=82) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958467975=625662838 :=
  positive_midpoint (a:=13958430720) (b:=13958467975) (c:=13958553600) (lo:=625661239) (mid:=625662838) (hi:=625666461) (u:=1599) (v:=3623) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958701785=625672736 :=
  positive_midpoint (a:=13958553600) (b:=13958701785) (c:=13958896633) (lo:=625666461) (mid:=625672736) (hi:=625681048) (u:=6275) (v:=8312) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958676480=625671675 :=
  positive_midpoint (a:=13958553600) (b:=13958676480) (c:=13958701785) (lo:=625666461) (mid:=625671675) (hi:=625672736) (u:=5214) (v:=1061) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958799360=625676918 :=
  positive_midpoint (a:=13958701785) (b:=13958799360) (c:=13958896633) (lo:=625672736) (mid:=625676918) (hi:=625681048) (u:=4182) (v:=4130) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959637106=625712774 :=
  positive_midpoint (a:=13958896633) (b:=13959637106) (c:=13960396800) (lo:=625681048) (mid:=625712774) (hi:=625745292) (u:=31726) (v:=32518) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959168000=625692711 :=
  positive_midpoint (a:=13958896633) (b:=13959168000) (c:=13959637106) (lo:=625681048) (mid:=625692711) (hi:=625712774) (u:=11663) (v:=20063) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959013545=625686034 :=
  positive_midpoint (a:=13958896633) (b:=13959013545) (c:=13959168000) (lo:=625681048) (mid:=625686034) (hi:=625692711) (u:=4986) (v:=6677) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13958922240=625682176 :=
  positive_midpoint (a:=13958896633) (b:=13958922240) (c:=13959013545) (lo:=625681048) (mid:=625682176) (hi:=625686034) (u:=1128) (v:=3858) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959045120=625687439 :=
  positive_midpoint (a:=13959013545) (b:=13959045120) (c:=13959168000) (lo:=625686034) (mid:=625687439) (hi:=625692711) (u:=1405) (v:=5272) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959413760=625703169 :=
  positive_midpoint (a:=13959168000) (b:=13959413760) (c:=13959637106) (lo:=625692711) (mid:=625703169) (hi:=625712774) (u:=10458) (v:=9605) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959290880=625697933 :=
  positive_midpoint (a:=13959168000) (b:=13959290880) (c:=13959413760) (lo:=625692711) (mid:=625697933) (hi:=625703169) (u:=5222) (v:=5236) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959536640=625708499 :=
  positive_midpoint (a:=13959413760) (b:=13959536640) (c:=13959637106) (lo:=625703169) (mid:=625708499) (hi:=625712774) (u:=5330) (v:=4275) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960028160=625729439 :=
  positive_midpoint (a:=13959637106) (b:=13960028160) (c:=13960396800) (lo:=625712774) (mid:=625729439) (hi:=625745292) (u:=16665) (v:=15853) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959782400=625718971 :=
  positive_midpoint (a:=13959637106) (b:=13959782400) (c:=13960028160) (lo:=625712774) (mid:=625718971) (hi:=625729439) (u:=6197) (v:=10468) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959659520=625713702 :=
  positive_midpoint (a:=13959637106) (b:=13959659520) (c:=13959782400) (lo:=625712774) (mid:=625713702) (hi:=625718971) (u:=928) (v:=5269) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13959905280=625724239 :=
  positive_midpoint (a:=13959782400) (b:=13959905280) (c:=13960028160) (lo:=625718971) (mid:=625724239) (hi:=625729439) (u:=5268) (v:=5200) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960221745=625737771 :=
  positive_midpoint (a:=13960028160) (b:=13960221745) (c:=13960396800) (lo:=625729439) (mid:=625737771) (hi:=625745292) (u:=8332) (v:=7521) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960151040=625734799 :=
  positive_midpoint (a:=13960028160) (b:=13960151040) (c:=13960221745) (lo:=625729439) (mid:=625734799) (hi:=625737771) (u:=5360) (v:=2972) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960273920=625739997 :=
  positive_midpoint (a:=13960221745) (b:=13960273920) (c:=13960396800) (lo:=625737771) (mid:=625739997) (hi:=625745292) (u:=2226) (v:=5295) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961748480=625803390 :=
  positive_midpoint (a:=13960396800) (b:=13961748480) (c:=13963345920) (lo:=625745292) (mid:=625803390) (hi:=625871616) (u:=58098) (v:=68226) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961040321=625773039 :=
  positive_midpoint (a:=13960396800) (b:=13961040321) (c:=13961748480) (lo:=625745292) (mid:=625773039) (hi:=625803390) (u:=27747) (v:=30351) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960765440=625761144 :=
  positive_midpoint (a:=13960396800) (b:=13960765440) (c:=13961040321) (lo:=625745292) (mid:=625761144) (hi:=625773039) (u:=15852) (v:=11895) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960642560=625755897 :=
  positive_midpoint (a:=13960396800) (b:=13960642560) (c:=13960765440) (lo:=625745292) (mid:=625755897) (hi:=625761144) (u:=10605) (v:=5247) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960519680=625750635 :=
  positive_midpoint (a:=13960396800) (b:=13960519680) (c:=13960642560) (lo:=625745292) (mid:=625750635) (hi:=625755897) (u:=5343) (v:=5262) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960650511=625756249 :=
  positive_midpoint (a:=13960642560) (b:=13960650511) (c:=13960765440) (lo:=625755897) (mid:=625756249) (hi:=625761144) (u:=352) (v:=4895) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960888320=625766506 :=
  positive_midpoint (a:=13960765440) (b:=13960888320) (c:=13961040321) (lo:=625761144) (mid:=625766506) (hi:=625773039) (u:=5362) (v:=6533) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13960806433=625762891 :=
  positive_midpoint (a:=13960765440) (b:=13960806433) (c:=13960888320) (lo:=625761144) (mid:=625762891) (hi:=625766506) (u:=1747) (v:=3615) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961011200=625771775 :=
  positive_midpoint (a:=13960888320) (b:=13961011200) (c:=13961040321) (lo:=625766506) (mid:=625771775) (hi:=625773039) (u:=5269) (v:=1264) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961469138=625791485 :=
  positive_midpoint (a:=13961040321) (b:=13961469138) (c:=13961748480) (lo:=625773039) (mid:=625791485) (hi:=625803390) (u:=18446) (v:=11905) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961256960=625782323 :=
  positive_midpoint (a:=13961040321) (b:=13961256960) (c:=13961469138) (lo:=625773039) (mid:=625782323) (hi:=625791485) (u:=9284) (v:=9162) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961134080=625777104 :=
  positive_midpoint (a:=13961040321) (b:=13961134080) (c:=13961256960) (lo:=625773039) (mid:=625777104) (hi:=625782323) (u:=4065) (v:=5219) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961379840=625787670 :=
  positive_midpoint (a:=13961256960) (b:=13961379840) (c:=13961469138) (lo:=625782323) (mid:=625787670) (hi:=625791485) (u:=5347) (v:=3815) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961625078=625798136 :=
  positive_midpoint (a:=13961469138) (b:=13961625078) (c:=13961748480) (lo:=625791485) (mid:=625798136) (hi:=625803390) (u:=6651) (v:=5254) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961502720=625792938 :=
  positive_midpoint (a:=13961469138) (b:=13961502720) (c:=13961625078) (lo:=625791485) (mid:=625792938) (hi:=625798136) (u:=1453) (v:=5198) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961625600=625798151 :=
  positive_midpoint (a:=13961625078) (b:=13961625600) (c:=13961748480) (lo:=625798136) (mid:=625798151) (hi:=625803390) (u:=15) (v:=5239) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962731520=625845489 :=
  positive_midpoint (a:=13961748480) (b:=13962731520) (c:=13963345920) (lo:=625803390) (mid:=625845489) (hi:=625871616) (u:=42099) (v:=26127) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962240000=625824441 :=
  positive_midpoint (a:=13961748480) (b:=13962240000) (c:=13962731520) (lo:=625803390) (mid:=625824441) (hi:=625845489) (u:=21051) (v:=21048) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961994240=625813906 :=
  positive_midpoint (a:=13961748480) (b:=13961994240) (c:=13962240000) (lo:=625803390) (mid:=625813906) (hi:=625824441) (u:=10516) (v:=10535) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13961871360=625808681 :=
  positive_midpoint (a:=13961748480) (b:=13961871360) (c:=13961994240) (lo:=625803390) (mid:=625808681) (hi:=625813906) (u:=5291) (v:=5225) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962117120=625819200 :=
  positive_midpoint (a:=13961994240) (b:=13962117120) (c:=13962240000) (lo:=625813906) (mid:=625819200) (hi:=625824441) (u:=5294) (v:=5241) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962485760=625834875 :=
  positive_midpoint (a:=13962240000) (b:=13962485760) (c:=13962731520) (lo:=625824441) (mid:=625834875) (hi:=625845489) (u:=10434) (v:=10614) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962362880=625829672 :=
  positive_midpoint (a:=13962240000) (b:=13962362880) (c:=13962485760) (lo:=625824441) (mid:=625829672) (hi:=625834875) (u:=5231) (v:=5203) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962608640=625840186 :=
  positive_midpoint (a:=13962485760) (b:=13962608640) (c:=13962731520) (lo:=625834875) (mid:=625840186) (hi:=625845489) (u:=5311) (v:=5303) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13963106680=625861455 :=
  positive_midpoint (a:=13962731520) (b:=13963106680) (c:=13963345920) (lo:=625845489) (mid:=625861455) (hi:=625871616) (u:=15966) (v:=10161) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962977280=625855930 :=
  positive_midpoint (a:=13962731520) (b:=13962977280) (c:=13963106680) (lo:=625845489) (mid:=625855930) (hi:=625861455) (u:=10441) (v:=5525) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13962854400=625850753 :=
  positive_midpoint (a:=13962731520) (b:=13962854400) (c:=13962977280) (lo:=625845489) (mid:=625850753) (hi:=625855930) (u:=5264) (v:=5177) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13963100160=625861172 :=
  positive_midpoint (a:=13962977280) (b:=13963100160) (c:=13963106680) (lo:=625855930) (mid:=625861172) (hi:=625861455) (u:=5242) (v:=283) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13963223040=625866388 :=
  positive_midpoint (a:=13963106680) (b:=13963223040) (c:=13963345920) (lo:=625861455) (mid:=625866388) (hi:=625871616) (u:=4933) (v:=5228) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13963145674=625863123 :=
  positive_midpoint (a:=13963106680) (b:=13963145674) (c:=13963223040) (lo:=625861455) (mid:=625863123) (hi:=625866388) (u:=1668) (v:=3265) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13963340646=625871374 :=
  positive_midpoint (a:=13963223040) (b:=13963340646) (c:=13963345920) (lo:=625866388) (mid:=625871374) (hi:=625871616) (u:=4986) (v:=242) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank716453FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13957649699:ℕ).primeCounting=625627826 := c4096 h0 h1
theorem rank716449FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13957727626:ℕ).primeCounting=625631213 := c4098 h0 h1
theorem rank716447FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13957766589:ℕ).primeCounting=625632874 := c4099 h0 h1
theorem rank716413FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13958429006:ℕ).primeCounting=625661157 := c4105 h0 h1
theorem rank716411FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13958467974:ℕ).primeCounting=625662838 := c4107 h0 h1
theorem rank716399FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13958701784:ℕ).primeCounting=625672736 := c4110 h0 h1
theorem rank716389FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13958896632:ℕ).primeCounting=625681048 := c4112 h0 h1
theorem rank716383FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13959013544:ℕ).primeCounting=625686034 := c4114 h0 h1
theorem rank716351FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13959637105:ℕ).primeCounting=625712774 := c4120 h0 h1
theorem rank716321FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13960221744:ℕ).primeCounting=625737771 := c4126 h0 h1
theorem rank716299FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13960650510:ℕ).primeCounting=625756249 := c4131 h0 h1
theorem rank716291FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13960806432:ℕ).primeCounting=625762891 := c4133 h0 h1
theorem rank716279FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13961040320:ℕ).primeCounting=625773039 := c4136 h0 h1
theorem rank716257FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13961469137:ℕ).primeCounting=625791485 := c4140 h0 h1
theorem rank716249FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13961625077:ℕ).primeCounting=625798136 := c4142 h0 h1
theorem rank716173FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13963106679:ℕ).primeCounting=625861455 := c4156 h0 h1
theorem rank716171FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13963145673:ℕ).primeCounting=625863123 := c4157 h0 h1
theorem rank716161FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13963340645:ℕ).primeCounting=625871374 := c4159 h0 h1
end ConfirmedCensus13617192960To14120509440
