module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11603927040To11666841600Boundaries
import ConfirmedCensus11603927040To11666841600Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11603927040To11666841600
theorem c224 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620515840=525193767 :=
  positive_midpoint (a:=11618058240) (b:=11620515840) (c:=11622757825) (lo:=525087628) (mid:=525193767) (hi:=525290639) (u:=106139) (v:=96872) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619409920=525146064 :=
  positive_midpoint (a:=11618058240) (b:=11619409920) (c:=11620515840) (lo:=525087628) (mid:=525146064) (hi:=525193767) (u:=58436) (v:=47703) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618795520=525119530 :=
  positive_midpoint (a:=11618058240) (b:=11618795520) (c:=11619409920) (lo:=525087628) (mid:=525119530) (hi:=525146064) (u:=31902) (v:=26534) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618436600=525104069 :=
  positive_midpoint (a:=11618058240) (b:=11618436600) (c:=11618795520) (lo:=525087628) (mid:=525104069) (hi:=525119530) (u:=16441) (v:=15461) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618304000=525098388 :=
  positive_midpoint (a:=11618058240) (b:=11618304000) (c:=11618436600) (lo:=525087628) (mid:=525098388) (hi:=525104069) (u:=10760) (v:=5681) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618181120=525092997 :=
  positive_midpoint (a:=11618058240) (b:=11618181120) (c:=11618304000) (lo:=525087628) (mid:=525092997) (hi:=525098388) (u:=5369) (v:=5391) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618426880=525103652 :=
  positive_midpoint (a:=11618304000) (b:=11618426880) (c:=11618436600) (lo:=525098388) (mid:=525103652) (hi:=525104069) (u:=5264) (v:=417) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618598588=525111078 :=
  positive_midpoint (a:=11618436600) (b:=11618598588) (c:=11618795520) (lo:=525104069) (mid:=525111078) (hi:=525119530) (u:=7009) (v:=8452) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618549760=525109032 :=
  positive_midpoint (a:=11618436600) (b:=11618549760) (c:=11618598588) (lo:=525104069) (mid:=525109032) (hi:=525111078) (u:=4963) (v:=2046) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618672640=525114281 :=
  positive_midpoint (a:=11618598588) (b:=11618672640) (c:=11618795520) (lo:=525111078) (mid:=525114281) (hi:=525119530) (u:=3203) (v:=5249) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619164160=525135541 :=
  positive_midpoint (a:=11618795520) (b:=11619164160) (c:=11619409920) (lo:=525119530) (mid:=525135541) (hi:=525146064) (u:=16011) (v:=10523) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618949578=525126238 :=
  positive_midpoint (a:=11618795520) (b:=11618949578) (c:=11619164160) (lo:=525119530) (mid:=525126238) (hi:=525135541) (u:=6708) (v:=9303) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618918400=525124896 :=
  positive_midpoint (a:=11618795520) (b:=11618918400) (c:=11618949578) (lo:=525119530) (mid:=525124896) (hi:=525126238) (u:=5366) (v:=1342) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619041280=525130192 :=
  positive_midpoint (a:=11618949578) (b:=11619041280) (c:=11619164160) (lo:=525126238) (mid:=525130192) (hi:=525135541) (u:=3954) (v:=5349) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619246585=525139052 :=
  positive_midpoint (a:=11619164160) (b:=11619246585) (c:=11619409920) (lo:=525135541) (mid:=525139052) (hi:=525146064) (u:=3511) (v:=7012) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619165582=525135598 :=
  positive_midpoint (a:=11619164160) (b:=11619165582) (c:=11619246585) (lo:=525135541) (mid:=525135598) (hi:=525139052) (u:=57) (v:=3454) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619287040=525140813 :=
  positive_midpoint (a:=11619246585) (b:=11619287040) (c:=11619409920) (lo:=525139052) (mid:=525140813) (hi:=525146064) (u:=1761) (v:=5251) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619901440=525167303 :=
  positive_midpoint (a:=11619409920) (b:=11619901440) (c:=11620515840) (lo:=525146064) (mid:=525167303) (hi:=525193767) (u:=21239) (v:=26464) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619678623=525157731 :=
  positive_midpoint (a:=11619409920) (b:=11619678623) (c:=11619901440) (lo:=525146064) (mid:=525157731) (hi:=525167303) (u:=11667) (v:=9572) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619532800=525151406 :=
  positive_midpoint (a:=11619409920) (b:=11619532800) (c:=11619678623) (lo:=525146064) (mid:=525151406) (hi:=525157731) (u:=5342) (v:=6325) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619489603=525149517 :=
  positive_midpoint (a:=11619409920) (b:=11619489603) (c:=11619532800) (lo:=525146064) (mid:=525149517) (hi:=525151406) (u:=3453) (v:=1889) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619655680=525156730 :=
  positive_midpoint (a:=11619532800) (b:=11619655680) (c:=11619678623) (lo:=525151406) (mid:=525156730) (hi:=525157731) (u:=5324) (v:=1001) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619813642=525163542 :=
  positive_midpoint (a:=11619678623) (b:=11619813642) (c:=11619901440) (lo:=525157731) (mid:=525163542) (hi:=525167303) (u:=5811) (v:=3761) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619778560=525162054 :=
  positive_midpoint (a:=11619678623) (b:=11619778560) (c:=11619813642) (lo:=525157731) (mid:=525162054) (hi:=525163542) (u:=4323) (v:=1488) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11619894655=525167013 :=
  positive_midpoint (a:=11619813642) (b:=11619894655) (c:=11619901440) (lo:=525163542) (mid:=525167013) (hi:=525167303) (u:=3471) (v:=290) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620147200=525177913 :=
  positive_midpoint (a:=11619901440) (b:=11620147200) (c:=11620515840) (lo:=525167303) (mid:=525177913) (hi:=525193767) (u:=10610) (v:=15854) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620056683=525173982 :=
  positive_midpoint (a:=11619901440) (b:=11620056683) (c:=11620147200) (lo:=525167303) (mid:=525173982) (hi:=525177913) (u:=6679) (v:=3931) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620024320=525172609 :=
  positive_midpoint (a:=11619901440) (b:=11620024320) (c:=11620056683) (lo:=525167303) (mid:=525172609) (hi:=525173982) (u:=5306) (v:=1373) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620083688=525175172 :=
  positive_midpoint (a:=11620056683) (b:=11620083688) (c:=11620147200) (lo:=525173982) (mid:=525175172) (hi:=525177913) (u:=1190) (v:=2741) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620270080=525183163 :=
  positive_midpoint (a:=11620147200) (b:=11620270080) (c:=11620515840) (lo:=525177913) (mid:=525183163) (hi:=525193767) (u:=5250) (v:=10604) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620218716=525180953 :=
  positive_midpoint (a:=11620147200) (b:=11620218716) (c:=11620270080) (lo:=525177913) (mid:=525180953) (hi:=525183163) (u:=3040) (v:=2210) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620392960=525188451 :=
  positive_midpoint (a:=11620270080) (b:=11620392960) (c:=11620515840) (lo:=525183163) (mid:=525188451) (hi:=525193767) (u:=5288) (v:=5316) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621744640=525246790 :=
  positive_midpoint (a:=11620515840) (b:=11621744640) (c:=11622757825) (lo:=525193767) (mid:=525246790) (hi:=525290639) (u:=53023) (v:=43849) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621055959=525217119 :=
  positive_midpoint (a:=11620515840) (b:=11621055959) (c:=11621744640) (lo:=525193767) (mid:=525217119) (hi:=525246790) (u:=23352) (v:=29671) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620761600=525204480 :=
  positive_midpoint (a:=11620515840) (b:=11620761600) (c:=11621055959) (lo:=525193767) (mid:=525204480) (hi:=525217119) (u:=10713) (v:=12639) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620638720=525199088 :=
  positive_midpoint (a:=11620515840) (b:=11620638720) (c:=11620761600) (lo:=525193767) (mid:=525199088) (hi:=525204480) (u:=5321) (v:=5392) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620569804=525196073 :=
  positive_midpoint (a:=11620515840) (b:=11620569804) (c:=11620638720) (lo:=525193767) (mid:=525196073) (hi:=525199088) (u:=2306) (v:=3015) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620704843=525202019 :=
  positive_midpoint (a:=11620638720) (b:=11620704843) (c:=11620761600) (lo:=525199088) (mid:=525202019) (hi:=525204480) (u:=2931) (v:=2461) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620974931=525213559 :=
  positive_midpoint (a:=11620761600) (b:=11620974931) (c:=11621055959) (lo:=525204480) (mid:=525213559) (hi:=525217119) (u:=9079) (v:=3560) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11620884480=525209732 :=
  positive_midpoint (a:=11620761600) (b:=11620884480) (c:=11620974931) (lo:=525204480) (mid:=525209732) (hi:=525213559) (u:=5252) (v:=3827) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621007360=525214994 :=
  positive_midpoint (a:=11620974931) (b:=11621007360) (c:=11621055959) (lo:=525213559) (mid:=525214994) (hi:=525217119) (u:=1435) (v:=2125) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621376000=525230947 :=
  positive_midpoint (a:=11621055959) (b:=11621376000) (c:=11621744640) (lo:=525217119) (mid:=525230947) (hi:=525246790) (u:=13828) (v:=15843) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621136989=525220605 :=
  positive_midpoint (a:=11621055959) (b:=11621136989) (c:=11621376000) (lo:=525217119) (mid:=525220605) (hi:=525230947) (u:=3486) (v:=10342) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621130240=525220322 :=
  positive_midpoint (a:=11621055959) (b:=11621130240) (c:=11621136989) (lo:=525217119) (mid:=525220322) (hi:=525220605) (u:=3203) (v:=283) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621253120=525225609 :=
  positive_midpoint (a:=11621136989) (b:=11621253120) (c:=11621376000) (lo:=525220605) (mid:=525225609) (hi:=525230947) (u:=5004) (v:=5338) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621498880=525236163 :=
  positive_midpoint (a:=11621376000) (b:=11621498880) (c:=11621744640) (lo:=525230947) (mid:=525236163) (hi:=525246790) (u:=5216) (v:=10627) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621434109=525233414 :=
  positive_midpoint (a:=11621376000) (b:=11621434109) (c:=11621498880) (lo:=525230947) (mid:=525233414) (hi:=525236163) (u:=2467) (v:=2749) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621621760=525241358 :=
  positive_midpoint (a:=11621498880) (b:=11621621760) (c:=11621744640) (lo:=525236163) (mid:=525241358) (hi:=525246790) (u:=5195) (v:=5432) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622325558=525271829 :=
  positive_midpoint (a:=11621744640) (b:=11622325558) (c:=11622757825) (lo:=525246790) (mid:=525271829) (hi:=525290639) (u:=25039) (v:=18810) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622113280=525262700 :=
  positive_midpoint (a:=11621744640) (b:=11622113280) (c:=11622325558) (lo:=525246790) (mid:=525262700) (hi:=525271829) (u:=15910) (v:=9129) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621947351=525255556 :=
  positive_midpoint (a:=11621744640) (b:=11621947351) (c:=11622113280) (lo:=525246790) (mid:=525255556) (hi:=525262700) (u:=8766) (v:=7144) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621867520=525252104 :=
  positive_midpoint (a:=11621744640) (b:=11621867520) (c:=11621947351) (lo:=525246790) (mid:=525252104) (hi:=525255556) (u:=5314) (v:=3452) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11621990400=525257420 :=
  positive_midpoint (a:=11621947351) (b:=11621990400) (c:=11622113280) (lo:=525255556) (mid:=525257420) (hi:=525262700) (u:=1864) (v:=5280) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622236160=525268002 :=
  positive_midpoint (a:=11622113280) (b:=11622236160) (c:=11622325558) (lo:=525262700) (mid:=525268002) (hi:=525271829) (u:=5302) (v:=3827) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622190481=525266036 :=
  positive_midpoint (a:=11622113280) (b:=11622190481) (c:=11622236160) (lo:=525262700) (mid:=525266036) (hi:=525268002) (u:=3336) (v:=1966) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622271527=525269532 :=
  positive_midpoint (a:=11622236160) (b:=11622271527) (c:=11622325558) (lo:=525268002) (mid:=525269532) (hi:=525271829) (u:=1530) (v:=2297) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622595721=525283602 :=
  positive_midpoint (a:=11622325558) (b:=11622595721) (c:=11622757825) (lo:=525271829) (mid:=525283602) (hi:=525290639) (u:=11773) (v:=7037) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622481920=525278636 :=
  positive_midpoint (a:=11622325558) (b:=11622481920) (c:=11622595721) (lo:=525271829) (mid:=525278636) (hi:=525283602) (u:=6807) (v:=4966) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622359040=525273313 :=
  positive_midpoint (a:=11622325558) (b:=11622359040) (c:=11622481920) (lo:=525271829) (mid:=525273313) (hi:=525278636) (u:=1484) (v:=5323) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622514671=525280094 :=
  positive_midpoint (a:=11622481920) (b:=11622514671) (c:=11622595721) (lo:=525278636) (mid:=525280094) (hi:=525283602) (u:=1458) (v:=3508) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622727680=525289327 :=
  positive_midpoint (a:=11622595721) (b:=11622727680) (c:=11622757825) (lo:=525283602) (mid:=525289327) (hi:=525290639) (u:=5725) (v:=1312) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622604800=525283992 :=
  positive_midpoint (a:=11622595721) (b:=11622604800) (c:=11622727680) (lo:=525283602) (mid:=525283992) (hi:=525289327) (u:=390) (v:=5335) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622730808=525289466 :=
  positive_midpoint (a:=11622727680) (b:=11622730808) (c:=11622757825) (lo:=525289327) (mid:=525289466) (hi:=525290639) (u:=139) (v:=1173) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank860701FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11618436599:ℕ).primeCounting=525104069 := c196 h0 h1
theorem rank860689FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11618598587:ℕ).primeCounting=525111078 := c198 h0 h1
theorem rank860663FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11618949577:ℕ).primeCounting=525126238 := c202 h0 h1
theorem rank860647FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619165581:ℕ).primeCounting=525135598 := c205 h0 h1
theorem rank860641FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619246584:ℕ).primeCounting=525139052 := c206 h0 h1
theorem rank860623FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619489602:ℕ).primeCounting=525149517 := c209 h0 h1
theorem rank860609FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619678622:ℕ).primeCounting=525157731 := c212 h0 h1
theorem rank860599FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619813641:ℕ).primeCounting=525163542 := c214 h0 h1
theorem rank860593FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11619894654:ℕ).primeCounting=525167013 := c215 h0 h1
theorem rank860581FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620056682:ℕ).primeCounting=525173982 := c218 h0 h1
theorem rank860579FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620083687:ℕ).primeCounting=525175172 := c219 h0 h1
theorem rank860569FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620218715:ℕ).primeCounting=525180953 := c221 h0 h1
theorem rank860543FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620569803:ℕ).primeCounting=525196073 := c225 h0 h1
theorem rank860533FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620704842:ℕ).primeCounting=525202019 := c227 h0 h1
theorem rank860513FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11620974930:ℕ).primeCounting=525213559 := c230 h0 h1
theorem rank860507FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11621055958:ℕ).primeCounting=525217119 := c232 h0 h1
theorem rank860501FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11621136988:ℕ).primeCounting=525220605 := c234 h0 h1
theorem rank860479FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11621434108:ℕ).primeCounting=525233414 := c237 h0 h1
theorem rank860441FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11621947350:ℕ).primeCounting=525255556 := c242 h0 h1
theorem rank860423FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622190480:ℕ).primeCounting=525266036 := c245 h0 h1
theorem rank860417FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622271526:ℕ).primeCounting=525269532 := c247 h0 h1
theorem rank860413FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622325557:ℕ).primeCounting=525271829 := c248 h0 h1
theorem rank860399FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622514670:ℕ).primeCounting=525280094 := c251 h0 h1
theorem rank860393FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622595720:ℕ).primeCounting=525283602 := c252 h0 h1
theorem rank860383FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11622730807:ℕ).primeCounting=525289466 := c255 h0 h1
end ConfirmedCensus11603927040To11666841600
