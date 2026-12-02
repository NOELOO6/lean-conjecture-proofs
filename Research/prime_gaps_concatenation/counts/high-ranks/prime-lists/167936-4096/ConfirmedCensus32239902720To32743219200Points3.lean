module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Boundaries
import ConfirmedCensus32239902720To32743219200Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem c224 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265338880=1393767100 :=
  positive_midpoint (a:=32261652480) (b:=32265338880) (c:=32269025280) (lo:=1393614305) (mid:=1393767100) (hi:=1393919301) (u:=152795) (v:=152201) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263618560=1393695667 :=
  positive_midpoint (a:=32261652480) (b:=32263618560) (c:=32265338880) (lo:=1393614305) (mid:=1393695667) (hi:=1393767100) (u:=81362) (v:=71433) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262635520=1393655030 :=
  positive_midpoint (a:=32261652480) (b:=32262635520) (c:=32263618560) (lo:=1393614305) (mid:=1393655030) (hi:=1393695667) (u:=40725) (v:=40637) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262144000=1393634762 :=
  positive_midpoint (a:=32261652480) (b:=32262144000) (c:=32262635520) (lo:=1393614305) (mid:=1393634762) (hi:=1393655030) (u:=20457) (v:=20268) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261898240=1393624519 :=
  positive_midpoint (a:=32261652480) (b:=32261898240) (c:=32262144000) (lo:=1393614305) (mid:=1393624519) (hi:=1393634762) (u:=10214) (v:=10243) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261775360=1393619421 :=
  positive_midpoint (a:=32261652480) (b:=32261775360) (c:=32261898240) (lo:=1393614305) (mid:=1393619421) (hi:=1393624519) (u:=5116) (v:=5098) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262021120=1393629615 :=
  positive_midpoint (a:=32261898240) (b:=32262021120) (c:=32262144000) (lo:=1393624519) (mid:=1393629615) (hi:=1393634762) (u:=5096) (v:=5147) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262389760=1393644941 :=
  positive_midpoint (a:=32262144000) (b:=32262389760) (c:=32262635520) (lo:=1393634762) (mid:=1393644941) (hi:=1393655030) (u:=10179) (v:=10089) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262266880=1393639853 :=
  positive_midpoint (a:=32262144000) (b:=32262266880) (c:=32262389760) (lo:=1393634762) (mid:=1393639853) (hi:=1393644941) (u:=5091) (v:=5088) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262512640=1393649931 :=
  positive_midpoint (a:=32262389760) (b:=32262512640) (c:=32262635520) (lo:=1393644941) (mid:=1393649931) (hi:=1393655030) (u:=4990) (v:=5099) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263127040=1393675279 :=
  positive_midpoint (a:=32262635520) (b:=32263127040) (c:=32263618560) (lo:=1393655030) (mid:=1393675279) (hi:=1393695667) (u:=20249) (v:=20388) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262881280=1393665209 :=
  positive_midpoint (a:=32262635520) (b:=32262881280) (c:=32263127040) (lo:=1393655030) (mid:=1393665209) (hi:=1393675279) (u:=10179) (v:=10070) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32262758400=1393660158 :=
  positive_midpoint (a:=32262635520) (b:=32262758400) (c:=32262881280) (lo:=1393655030) (mid:=1393660158) (hi:=1393665209) (u:=5128) (v:=5051) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263004160=1393670241 :=
  positive_midpoint (a:=32262881280) (b:=32263004160) (c:=32263127040) (lo:=1393665209) (mid:=1393670241) (hi:=1393675279) (u:=5032) (v:=5038) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263372800=1393685400 :=
  positive_midpoint (a:=32263127040) (b:=32263372800) (c:=32263618560) (lo:=1393675279) (mid:=1393685400) (hi:=1393695667) (u:=10121) (v:=10267) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263249920=1393680364 :=
  positive_midpoint (a:=32263127040) (b:=32263249920) (c:=32263372800) (lo:=1393675279) (mid:=1393680364) (hi:=1393685400) (u:=5085) (v:=5036) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263495680=1393690465 :=
  positive_midpoint (a:=32263372800) (b:=32263495680) (c:=32263618560) (lo:=1393685400) (mid:=1393690465) (hi:=1393695667) (u:=5065) (v:=5202) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264601600=1393736447 :=
  positive_midpoint (a:=32263618560) (b:=32264601600) (c:=32265338880) (lo:=1393695667) (mid:=1393736447) (hi:=1393767100) (u:=40780) (v:=30653) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264110080=1393715980 :=
  positive_midpoint (a:=32263618560) (b:=32264110080) (c:=32264601600) (lo:=1393695667) (mid:=1393715980) (hi:=1393736447) (u:=20313) (v:=20467) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263864320=1393705826 :=
  positive_midpoint (a:=32263618560) (b:=32263864320) (c:=32264110080) (lo:=1393695667) (mid:=1393705826) (hi:=1393715980) (u:=10159) (v:=10154) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263741440=1393700755 :=
  positive_midpoint (a:=32263618560) (b:=32263741440) (c:=32263864320) (lo:=1393695667) (mid:=1393700755) (hi:=1393705826) (u:=5088) (v:=5071) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32263987200=1393710922 :=
  positive_midpoint (a:=32263864320) (b:=32263987200) (c:=32264110080) (lo:=1393705826) (mid:=1393710922) (hi:=1393715980) (u:=5096) (v:=5058) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264355840=1393726229 :=
  positive_midpoint (a:=32264110080) (b:=32264355840) (c:=32264601600) (lo:=1393715980) (mid:=1393726229) (hi:=1393736447) (u:=10249) (v:=10218) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264232960=1393721135 :=
  positive_midpoint (a:=32264110080) (b:=32264232960) (c:=32264355840) (lo:=1393715980) (mid:=1393721135) (hi:=1393726229) (u:=5155) (v:=5094) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264478720=1393731329 :=
  positive_midpoint (a:=32264355840) (b:=32264478720) (c:=32264601600) (lo:=1393726229) (mid:=1393731329) (hi:=1393736447) (u:=5100) (v:=5118) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264970240=1393751798 :=
  positive_midpoint (a:=32264601600) (b:=32264970240) (c:=32265338880) (lo:=1393736447) (mid:=1393751798) (hi:=1393767100) (u:=15351) (v:=15302) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264724480=1393741529 :=
  positive_midpoint (a:=32264601600) (b:=32264724480) (c:=32264970240) (lo:=1393736447) (mid:=1393741529) (hi:=1393751798) (u:=5082) (v:=10269) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264621520=1393737248 :=
  positive_midpoint (a:=32264601600) (b:=32264621520) (c:=32264724480) (lo:=1393736447) (mid:=1393737248) (hi:=1393741529) (u:=801) (v:=4281) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32264847360=1393746624 :=
  positive_midpoint (a:=32264724480) (b:=32264847360) (c:=32264970240) (lo:=1393741529) (mid:=1393746624) (hi:=1393751798) (u:=5095) (v:=5174) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265216000=1393762015 :=
  positive_midpoint (a:=32264970240) (b:=32265216000) (c:=32265338880) (lo:=1393751798) (mid:=1393762015) (hi:=1393767100) (u:=10217) (v:=5085) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265093120=1393756910 :=
  positive_midpoint (a:=32264970240) (b:=32265093120) (c:=32265216000) (lo:=1393751798) (mid:=1393756910) (hi:=1393762015) (u:=5112) (v:=5105) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265246136=1393763261 :=
  positive_midpoint (a:=32265216000) (b:=32265246136) (c:=32265338880) (lo:=1393762015) (mid:=1393763261) (hi:=1393767100) (u:=1246) (v:=3839) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267182080=1393843099 :=
  positive_midpoint (a:=32265338880) (b:=32267182080) (c:=32269025280) (lo:=1393767100) (mid:=1393843099) (hi:=1393919301) (u:=75999) (v:=76202) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266199040=1393802555 :=
  positive_midpoint (a:=32265338880) (b:=32266199040) (c:=32267182080) (lo:=1393767100) (mid:=1393802555) (hi:=1393843099) (u:=35455) (v:=40544) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265707520=1393782393 :=
  positive_midpoint (a:=32265338880) (b:=32265707520) (c:=32266199040) (lo:=1393767100) (mid:=1393782393) (hi:=1393802555) (u:=15293) (v:=20162) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265461760=1393772164 :=
  positive_midpoint (a:=32265338880) (b:=32265461760) (c:=32265707520) (lo:=1393767100) (mid:=1393772164) (hi:=1393782393) (u:=5064) (v:=10229) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265454346=1393771863 :=
  positive_midpoint (a:=32265338880) (b:=32265454346) (c:=32265461760) (lo:=1393767100) (mid:=1393771863) (hi:=1393772164) (u:=4763) (v:=301) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265584640=1393777276 :=
  positive_midpoint (a:=32265461760) (b:=32265584640) (c:=32265707520) (lo:=1393772164) (mid:=1393777276) (hi:=1393782393) (u:=5112) (v:=5117) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265953280=1393792627 :=
  positive_midpoint (a:=32265707520) (b:=32265953280) (c:=32266199040) (lo:=1393782393) (mid:=1393792627) (hi:=1393802555) (u:=10234) (v:=9928) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32265830400=1393787486 :=
  positive_midpoint (a:=32265707520) (b:=32265830400) (c:=32265953280) (lo:=1393782393) (mid:=1393787486) (hi:=1393792627) (u:=5093) (v:=5141) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266076160=1393797555 :=
  positive_midpoint (a:=32265953280) (b:=32266076160) (c:=32266199040) (lo:=1393792627) (mid:=1393797555) (hi:=1393802555) (u:=4928) (v:=5000) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266690560=1393822853 :=
  positive_midpoint (a:=32266199040) (b:=32266690560) (c:=32267182080) (lo:=1393802555) (mid:=1393822853) (hi:=1393843099) (u:=20298) (v:=20246) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266444800=1393812680 :=
  positive_midpoint (a:=32266199040) (b:=32266444800) (c:=32266690560) (lo:=1393802555) (mid:=1393812680) (hi:=1393822853) (u:=10125) (v:=10173) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266321920=1393807598 :=
  positive_midpoint (a:=32266199040) (b:=32266321920) (c:=32266444800) (lo:=1393802555) (mid:=1393807598) (hi:=1393812680) (u:=5043) (v:=5082) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266567680=1393817810 :=
  positive_midpoint (a:=32266444800) (b:=32266567680) (c:=32266690560) (lo:=1393812680) (mid:=1393817810) (hi:=1393822853) (u:=5130) (v:=5043) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266936320=1393832920 :=
  positive_midpoint (a:=32266690560) (b:=32266936320) (c:=32267182080) (lo:=1393822853) (mid:=1393832920) (hi:=1393843099) (u:=10067) (v:=10179) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32266813440=1393827865 :=
  positive_midpoint (a:=32266690560) (b:=32266813440) (c:=32266936320) (lo:=1393822853) (mid:=1393827865) (hi:=1393832920) (u:=5012) (v:=5055) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267059200=1393838052 :=
  positive_midpoint (a:=32266936320) (b:=32267059200) (c:=32267182080) (lo:=1393832920) (mid:=1393838052) (hi:=1393843099) (u:=5132) (v:=5047) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268165120=1393883665 :=
  positive_midpoint (a:=32267182080) (b:=32268165120) (c:=32269025280) (lo:=1393843099) (mid:=1393883665) (hi:=1393919301) (u:=40566) (v:=35636) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267673600=1393863343 :=
  positive_midpoint (a:=32267182080) (b:=32267673600) (c:=32268165120) (lo:=1393843099) (mid:=1393863343) (hi:=1393883665) (u:=20244) (v:=20322) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267427840=1393853216 :=
  positive_midpoint (a:=32267182080) (b:=32267427840) (c:=32267673600) (lo:=1393843099) (mid:=1393853216) (hi:=1393863343) (u:=10117) (v:=10127) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267304960=1393848154 :=
  positive_midpoint (a:=32267182080) (b:=32267304960) (c:=32267427840) (lo:=1393843099) (mid:=1393848154) (hi:=1393853216) (u:=5055) (v:=5062) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267550720=1393858261 :=
  positive_midpoint (a:=32267427840) (b:=32267550720) (c:=32267673600) (lo:=1393853216) (mid:=1393858261) (hi:=1393863343) (u:=5045) (v:=5082) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267919360=1393873594 :=
  positive_midpoint (a:=32267673600) (b:=32267919360) (c:=32268165120) (lo:=1393863343) (mid:=1393873594) (hi:=1393883665) (u:=10251) (v:=10071) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32267796480=1393868496 :=
  positive_midpoint (a:=32267673600) (b:=32267796480) (c:=32267919360) (lo:=1393863343) (mid:=1393868496) (hi:=1393873594) (u:=5153) (v:=5098) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268042240=1393878649 :=
  positive_midpoint (a:=32267919360) (b:=32268042240) (c:=32268165120) (lo:=1393873594) (mid:=1393878649) (hi:=1393883665) (u:=5055) (v:=5016) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268577827=1393900704 :=
  positive_midpoint (a:=32268165120) (b:=32268577827) (c:=32269025280) (lo:=1393883665) (mid:=1393900704) (hi:=1393919301) (u:=17039) (v:=18597) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268410880=1393893831 :=
  positive_midpoint (a:=32268165120) (b:=32268410880) (c:=32268577827) (lo:=1393883665) (mid:=1393893831) (hi:=1393900704) (u:=10166) (v:=6873) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268288000=1393888777 :=
  positive_midpoint (a:=32268165120) (b:=32268288000) (c:=32268410880) (lo:=1393883665) (mid:=1393888777) (hi:=1393893831) (u:=5112) (v:=5054) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268533760=1393898893 :=
  positive_midpoint (a:=32268410880) (b:=32268533760) (c:=32268577827) (lo:=1393893831) (mid:=1393898893) (hi:=1393900704) (u:=5062) (v:=1811) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268779520=1393908952 :=
  positive_midpoint (a:=32268577827) (b:=32268779520) (c:=32269025280) (lo:=1393900704) (mid:=1393908952) (hi:=1393919301) (u:=8248) (v:=10349) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268656640=1393903933 :=
  positive_midpoint (a:=32268577827) (b:=32268656640) (c:=32268779520) (lo:=1393900704) (mid:=1393903933) (hi:=1393908952) (u:=3229) (v:=5019) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32268902400=1393914109 :=
  positive_midpoint (a:=32268779520) (b:=32268902400) (c:=32269025280) (lo:=1393908952) (mid:=1393914109) (hi:=1393919301) (u:=5157) (v:=5192) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank309937FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32264621519:ℕ).primeCounting=1393737248 := c217 h0 h1
theorem rank309931FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32265246135:ℕ).primeCounting=1393763261 := c223 h0 h1
theorem rank309929FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32265454345:ℕ).primeCounting=1393771863 := c225 h0 h1
theorem rank309899FromCounts (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : (32268577826:ℕ).primeCounting=1393900704 := c252 h0 h1
end ConfirmedCensus32239902720To32743219200
