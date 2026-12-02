module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c96 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169768960=889362622 :=
  positive_midpoint (a:=20166574080) (b:=20169768960) (c:=20172840960) (lo:=889228010) (mid:=889362622) (hi:=889492045) (u:=134612) (v:=129423) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168294400=889300374 :=
  positive_midpoint (a:=20166574080) (b:=20168294400) (c:=20169768960) (lo:=889228010) (mid:=889300374) (hi:=889362622) (u:=72364) (v:=62248) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167434240=889264204 :=
  positive_midpoint (a:=20166574080) (b:=20167434240) (c:=20168294400) (lo:=889228010) (mid:=889264204) (hi:=889300374) (u:=36194) (v:=36170) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167065600=889248569 :=
  positive_midpoint (a:=20166574080) (b:=20167065600) (c:=20167434240) (lo:=889228010) (mid:=889248569) (hi:=889264204) (u:=20559) (v:=15635) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166819840=889238288 :=
  positive_midpoint (a:=20166574080) (b:=20166819840) (c:=20167065600) (lo:=889228010) (mid:=889238288) (hi:=889248569) (u:=10278) (v:=10281) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166696960=889233087 :=
  positive_midpoint (a:=20166574080) (b:=20166696960) (c:=20166819840) (lo:=889228010) (mid:=889233087) (hi:=889238288) (u:=5077) (v:=5201) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166942720=889243422 :=
  positive_midpoint (a:=20166819840) (b:=20166942720) (c:=20167065600) (lo:=889238288) (mid:=889243422) (hi:=889248569) (u:=5134) (v:=5147) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167311360=889258947 :=
  positive_midpoint (a:=20167065600) (b:=20167311360) (c:=20167434240) (lo:=889248569) (mid:=889258947) (hi:=889264204) (u:=10378) (v:=5257) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167188480=889253736 :=
  positive_midpoint (a:=20167065600) (b:=20167188480) (c:=20167311360) (lo:=889248569) (mid:=889253736) (hi:=889258947) (u:=5167) (v:=5211) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167348660=889260568 :=
  positive_midpoint (a:=20167311360) (b:=20167348660) (c:=20167434240) (lo:=889258947) (mid:=889260568) (hi:=889264204) (u:=1621) (v:=3636) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167925760=889284870 :=
  positive_midpoint (a:=20167434240) (b:=20167925760) (c:=20168294400) (lo:=889264204) (mid:=889284870) (hi:=889300374) (u:=20666) (v:=15504) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167680000=889274486 :=
  positive_midpoint (a:=20167434240) (b:=20167680000) (c:=20167925760) (lo:=889264204) (mid:=889274486) (hi:=889284870) (u:=10282) (v:=10384) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167557120=889269320 :=
  positive_midpoint (a:=20167434240) (b:=20167557120) (c:=20167680000) (lo:=889264204) (mid:=889269320) (hi:=889274486) (u:=5116) (v:=5166) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20167802880=889279646 :=
  positive_midpoint (a:=20167680000) (b:=20167802880) (c:=20167925760) (lo:=889274486) (mid:=889279646) (hi:=889284870) (u:=5160) (v:=5224) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168171520=889295191 :=
  positive_midpoint (a:=20167925760) (b:=20168171520) (c:=20168294400) (lo:=889284870) (mid:=889295191) (hi:=889300374) (u:=10321) (v:=5183) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168048640=889290006 :=
  positive_midpoint (a:=20167925760) (b:=20168048640) (c:=20168171520) (lo:=889284870) (mid:=889290006) (hi:=889295191) (u:=5136) (v:=5185) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168243488=889298227 :=
  positive_midpoint (a:=20168171520) (b:=20168243488) (c:=20168294400) (lo:=889295191) (mid:=889298227) (hi:=889300374) (u:=3036) (v:=2147) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169031680=889331537 :=
  positive_midpoint (a:=20168294400) (b:=20169031680) (c:=20169768960) (lo:=889300374) (mid:=889331537) (hi:=889362622) (u:=31163) (v:=31085) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168568899=889312069 :=
  positive_midpoint (a:=20168294400) (b:=20168568899) (c:=20169031680) (lo:=889300374) (mid:=889312069) (hi:=889331537) (u:=11695) (v:=19468) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168417280=889305616 :=
  positive_midpoint (a:=20168294400) (b:=20168417280) (c:=20168568899) (lo:=889300374) (mid:=889305616) (hi:=889312069) (u:=5242) (v:=6453) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168324840=889301633 :=
  positive_midpoint (a:=20168294400) (b:=20168324840) (c:=20168417280) (lo:=889300374) (mid:=889301633) (hi:=889305616) (u:=1259) (v:=3983) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168540160=889310844 :=
  positive_midpoint (a:=20168417280) (b:=20168540160) (c:=20168568899) (lo:=889305616) (mid:=889310844) (hi:=889312069) (u:=5228) (v:=1225) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168785920=889321217 :=
  positive_midpoint (a:=20168568899) (b:=20168785920) (c:=20169031680) (lo:=889312069) (mid:=889321217) (hi:=889331537) (u:=9148) (v:=10320) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168663040=889316001 :=
  positive_midpoint (a:=20168568899) (b:=20168663040) (c:=20168785920) (lo:=889312069) (mid:=889316001) (hi:=889321217) (u:=3932) (v:=5216) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20168908800=889326288 :=
  positive_midpoint (a:=20168785920) (b:=20168908800) (c:=20169031680) (lo:=889321217) (mid:=889326288) (hi:=889331537) (u:=5071) (v:=5249) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169463836=889349756 :=
  positive_midpoint (a:=20169031680) (b:=20169463836) (c:=20169768960) (lo:=889331537) (mid:=889349756) (hi:=889362622) (u:=18219) (v:=12866) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169277440=889341967 :=
  positive_midpoint (a:=20169031680) (b:=20169277440) (c:=20169463836) (lo:=889331537) (mid:=889341967) (hi:=889349756) (u:=10430) (v:=7789) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169154560=889336707 :=
  positive_midpoint (a:=20169031680) (b:=20169154560) (c:=20169277440) (lo:=889331537) (mid:=889336707) (hi:=889341967) (u:=5170) (v:=5260) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169400320=889347077 :=
  positive_midpoint (a:=20169277440) (b:=20169400320) (c:=20169463836) (lo:=889341967) (mid:=889347077) (hi:=889349756) (u:=5110) (v:=2679) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169545197=889353224 :=
  positive_midpoint (a:=20169463836) (b:=20169545197) (c:=20169768960) (lo:=889349756) (mid:=889353224) (hi:=889362622) (u:=3468) (v:=9398) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169523200=889352284 :=
  positive_midpoint (a:=20169463836) (b:=20169523200) (c:=20169545197) (lo:=889349756) (mid:=889352284) (hi:=889353224) (u:=2528) (v:=940) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169646080=889357418 :=
  positive_midpoint (a:=20169545197) (b:=20169646080) (c:=20169768960) (lo:=889353224) (mid:=889357418) (hi:=889362622) (u:=4194) (v:=5204) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171172571=889421850 :=
  positive_midpoint (a:=20169768960) (b:=20171172571) (c:=20172840960) (lo:=889362622) (mid:=889421850) (hi:=889492045) (u:=59228) (v:=70195) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170506240=889393632 :=
  positive_midpoint (a:=20169768960) (b:=20170506240) (c:=20171172571) (lo:=889362622) (mid:=889393632) (hi:=889421850) (u:=31010) (v:=28218) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170014720=889372924 :=
  positive_midpoint (a:=20169768960) (b:=20170014720) (c:=20170506240) (lo:=889362622) (mid:=889372924) (hi:=889393632) (u:=10302) (v:=20708) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169891840=889367759 :=
  positive_midpoint (a:=20169768960) (b:=20169891840) (c:=20170014720) (lo:=889362622) (mid:=889367759) (hi:=889372924) (u:=5137) (v:=5165) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169789287=889363476 :=
  positive_midpoint (a:=20169768960) (b:=20169789287) (c:=20169891840) (lo:=889362622) (mid:=889363476) (hi:=889367759) (u:=854) (v:=4283) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20169952016=889370269 :=
  positive_midpoint (a:=20169891840) (b:=20169952016) (c:=20170014720) (lo:=889367759) (mid:=889370269) (hi:=889372924) (u:=2510) (v:=2655) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170260480=889383278 :=
  positive_midpoint (a:=20170014720) (b:=20170260480) (c:=20170506240) (lo:=889372924) (mid:=889383278) (hi:=889393632) (u:=10354) (v:=10354) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170137600=889378141 :=
  positive_midpoint (a:=20170014720) (b:=20170137600) (c:=20170260480) (lo:=889372924) (mid:=889378141) (hi:=889383278) (u:=5217) (v:=5137) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170383360=889388432 :=
  positive_midpoint (a:=20170260480) (b:=20170383360) (c:=20170506240) (lo:=889383278) (mid:=889388432) (hi:=889393632) (u:=5154) (v:=5200) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170752000=889404126 :=
  positive_midpoint (a:=20170506240) (b:=20170752000) (c:=20171172571) (lo:=889393632) (mid:=889404126) (hi:=889421850) (u:=10494) (v:=17724) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170629120=889398841 :=
  positive_midpoint (a:=20170506240) (b:=20170629120) (c:=20170752000) (lo:=889393632) (mid:=889398841) (hi:=889404126) (u:=5209) (v:=5285) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170521590=889394276 :=
  positive_midpoint (a:=20170506240) (b:=20170521590) (c:=20170629120) (lo:=889393632) (mid:=889394276) (hi:=889398841) (u:=644) (v:=4565) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170684331=889401222 :=
  positive_midpoint (a:=20170629120) (b:=20170684331) (c:=20170752000) (lo:=889398841) (mid:=889401222) (hi:=889404126) (u:=2381) (v:=2904) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170997760=889414508 :=
  positive_midpoint (a:=20170752000) (b:=20170997760) (c:=20171172571) (lo:=889404126) (mid:=889414508) (hi:=889421850) (u:=10382) (v:=7342) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20170874880=889409281 :=
  positive_midpoint (a:=20170752000) (b:=20170874880) (c:=20170997760) (lo:=889404126) (mid:=889409281) (hi:=889414508) (u:=5155) (v:=5227) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171120640=889419713 :=
  positive_midpoint (a:=20170997760) (b:=20171120640) (c:=20171172571) (lo:=889414508) (mid:=889419713) (hi:=889421850) (u:=5205) (v:=2137) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171857920=889450602 :=
  positive_midpoint (a:=20171172571) (b:=20171857920) (c:=20172840960) (lo:=889421850) (mid:=889450602) (hi:=889492045) (u:=28752) (v:=41443) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171489280=889435223 :=
  positive_midpoint (a:=20171172571) (b:=20171489280) (c:=20171857920) (lo:=889421850) (mid:=889435223) (hi:=889450602) (u:=13373) (v:=15379) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171366400=889430063 :=
  positive_midpoint (a:=20171172571) (b:=20171366400) (c:=20171489280) (lo:=889421850) (mid:=889430063) (hi:=889435223) (u:=8213) (v:=5160) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171243520=889424797 :=
  positive_midpoint (a:=20171172571) (b:=20171243520) (c:=20171366400) (lo:=889421850) (mid:=889424797) (hi:=889430063) (u:=2947) (v:=5266) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171416700=889432157 :=
  positive_midpoint (a:=20171366400) (b:=20171416700) (c:=20171489280) (lo:=889430063) (mid:=889432157) (hi:=889435223) (u:=2094) (v:=3066) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171612160=889440321 :=
  positive_midpoint (a:=20171489280) (b:=20171612160) (c:=20171857920) (lo:=889435223) (mid:=889440321) (hi:=889450602) (u:=5098) (v:=10281) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171498077=889435582 :=
  positive_midpoint (a:=20171489280) (b:=20171498077) (c:=20171612160) (lo:=889435223) (mid:=889435582) (hi:=889440321) (u:=359) (v:=4739) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171735040=889445502 :=
  positive_midpoint (a:=20171612160) (b:=20171735040) (c:=20171857920) (lo:=889440321) (mid:=889445502) (hi:=889450602) (u:=5181) (v:=5100) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172349440=889471265 :=
  positive_midpoint (a:=20171857920) (b:=20172349440) (c:=20172840960) (lo:=889450602) (mid:=889471265) (hi:=889492045) (u:=20663) (v:=20780) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172103680=889460968 :=
  positive_midpoint (a:=20171857920) (b:=20172103680) (c:=20172349440) (lo:=889450602) (mid:=889460968) (hi:=889471265) (u:=10366) (v:=10297) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20171980800=889455810 :=
  positive_midpoint (a:=20171857920) (b:=20171980800) (c:=20172103680) (lo:=889450602) (mid:=889455810) (hi:=889460968) (u:=5208) (v:=5158) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172226560=889466064 :=
  positive_midpoint (a:=20172103680) (b:=20172226560) (c:=20172349440) (lo:=889460968) (mid:=889466064) (hi:=889471265) (u:=5096) (v:=5201) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172595200=889481699 :=
  positive_midpoint (a:=20172349440) (b:=20172595200) (c:=20172840960) (lo:=889471265) (mid:=889481699) (hi:=889492045) (u:=10434) (v:=10346) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172472320=889476433 :=
  positive_midpoint (a:=20172349440) (b:=20172472320) (c:=20172595200) (lo:=889471265) (mid:=889476433) (hi:=889481699) (u:=5168) (v:=5266) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172718080=889486841 :=
  positive_midpoint (a:=20172595200) (b:=20172718080) (c:=20172840960) (lo:=889481699) (mid:=889486841) (hi:=889492045) (u:=5142) (v:=5204) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank495851FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20167348659:ℕ).primeCounting=889260568 := c71 h0 h1
theorem rank495829FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20168243487:ℕ).primeCounting=889298227 := c79 h0 h1
theorem rank495827FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20168324839:ℕ).primeCounting=889301633 := c81 h0 h1
theorem rank495821FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20168568898:ℕ).primeCounting=889312069 := c84 h0 h1
theorem rank495799FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20169463835:ℕ).primeCounting=889349756 := c92 h0 h1
theorem rank495797FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20169545196:ℕ).primeCounting=889353224 := c94 h0 h1
theorem rank495791FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20169789286:ℕ).primeCounting=889363476 := c97 h0 h1
theorem rank495787FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20169952015:ℕ).primeCounting=889370269 := c99 h0 h1
theorem rank495773FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20170521589:ℕ).primeCounting=889394276 := c105 h0 h1
theorem rank495769FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20170684330:ℕ).primeCounting=889401222 := c107 h0 h1
theorem rank495757FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20171172570:ℕ).primeCounting=889421850 := c112 h0 h1
theorem rank495751FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20171416699:ℕ).primeCounting=889432157 := c115 h0 h1
theorem rank495749FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20171498076:ℕ).primeCounting=889435582 := c117 h0 h1
end ConfirmedCensus20160307200To20663623680
