module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11603927040To11666841600Bounds0
import ConfirmedCensus11603927040To11666841600Bounds1
import ConfirmedCensus11603927040To11666841600Bounds10
import ConfirmedCensus11603927040To11666841600Bounds11
import ConfirmedCensus11603927040To11666841600Bounds12
import ConfirmedCensus11603927040To11666841600Bounds13
import ConfirmedCensus11603927040To11666841600Bounds2
import ConfirmedCensus11603927040To11666841600Bounds3
import ConfirmedCensus11603927040To11666841600Bounds4
import ConfirmedCensus11603927040To11666841600Bounds5
import ConfirmedCensus11603927040To11666841600Bounds6
import ConfirmedCensus11603927040To11666841600Bounds7
import ConfirmedCensus11603927040To11666841600Bounds8
import ConfirmedCensus11603927040To11666841600Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11603927040To11666841600
theorem b0_128 : Nat.count Nat.Prime 11603927040+423564 ≤ Nat.count Nat.Prime 11613757440 :=
  join_positive_delta (a:=11603927040) (b:=11608596480) (c:=11613757440) (u:=201159) (v:=222405) (w:=423564) b0_64 b64_128 (by decide)
theorem b128_256 : Nat.count Nat.Prime 11613757440+388191 ≤ Nat.count Nat.Prime 11622757825 :=
  join_positive_delta (a:=11613757440) (b:=11618058240) (c:=11622757825) (u:=185180) (v:=203011) (w:=388191) b128_192 b192_256 (by decide)
theorem b0_256 : Nat.count Nat.Prime 11603927040+811755 ≤ Nat.count Nat.Prime 11622757825 :=
  join_positive_delta (a:=11603927040) (b:=11613757440) (c:=11622757825) (u:=423564) (v:=388191) (w:=811755) b0_128 b128_256 (by decide)
theorem b256_384 : Nat.count Nat.Prime 11622757825+409666 ≤ Nat.count Nat.Prime 11632248782 :=
  join_positive_delta (a:=11622757825) (b:=11627514887) (c:=11632248782) (u:=205050) (v:=204616) (w:=409666) b256_320 b320_384 (by decide)
theorem b256_448 : Nat.count Nat.Prime 11622757825+613783 ≤ Nat.count Nat.Prime 11636981760 :=
  join_positive_delta (a:=11622757825) (b:=11632248782) (c:=11636981760) (u:=409666) (v:=204117) (w:=613783) b256_384 b384_448 (by decide)
theorem b0_448 : Nat.count Nat.Prime 11603927040+1425538 ≤ Nat.count Nat.Prime 11636981760 :=
  join_positive_delta (a:=11603927040) (b:=11622757825) (c:=11636981760) (u:=811755) (v:=613783) (w:=1425538) b0_256 b256_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 11636981760+407787 ≤ Nat.count Nat.Prime 11646446495 :=
  join_positive_delta (a:=11636981760) (b:=11641774080) (c:=11646446495) (u:=206542) (v:=201245) (w:=407787) b448_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 11646446495+419027 ≤ Nat.count Nat.Prime 11656151040 :=
  join_positive_delta (a:=11646446495) (b:=11651494479) (c:=11656151040) (u:=217971) (v:=201056) (w:=419027) b576_640 b640_704 (by decide)
theorem b448_704 : Nat.count Nat.Prime 11636981760+826814 ≤ Nat.count Nat.Prime 11656151040 :=
  join_positive_delta (a:=11636981760) (b:=11646446495) (c:=11656151040) (u:=407787) (v:=419027) (w:=826814) b448_576 b576_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 11656151040+408675 ≤ Nat.count Nat.Prime 11665612800 :=
  join_positive_delta (a:=11656151040) (b:=11660820480) (c:=11665612800) (u:=201730) (v:=206945) (w:=408675) b704_768 b768_832 (by decide)
theorem b704_847 : Nat.count Nat.Prime 11656151040+461762 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11656151040) (b:=11665612800) (c:=11666841600) (u:=408675) (v:=53087) (w:=461762) b704_832 b832_847 (by decide)
theorem b448_847 : Nat.count Nat.Prime 11636981760+1288576 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11636981760) (b:=11656151040) (c:=11666841600) (u:=826814) (v:=461762) (w:=1288576) b448_704 b704_847 (by decide)
theorem b0_847 : Nat.count Nat.Prime 11603927040+2714114 ≤ Nat.count Nat.Prime 11666841600 :=
  join_positive_delta (a:=11603927040) (b:=11636981760) (c:=11666841600) (u:=1425538) (v:=1288576) (w:=2714114) b0_448 b448_847 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11603927040=524478884 := h0
theorem c847 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11666841600=527192998 := h1
theorem c448 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11636981760=525904422 :=
  positive_midpoint (a:=11603927040) (b:=11636981760) (c:=11666841600) (lo:=524478884) (mid:=525904422) (hi:=527192998) (u:=1425538) (v:=1288576) b0_448 b448_847 (c0 h0 h1) (c847 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11622757825=525290639 :=
  positive_midpoint (a:=11603927040) (b:=11622757825) (c:=11636981760) (lo:=524478884) (mid:=525290639) (hi:=525904422) (u:=811755) (v:=613783) b0_256 b256_448 (c0 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11613757440=524902448 :=
  positive_midpoint (a:=11603927040) (b:=11613757440) (c:=11622757825) (lo:=524478884) (mid:=524902448) (hi:=525290639) (u:=423564) (v:=388191) b0_128 b128_256 (c0 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608596480=524680043 :=
  positive_midpoint (a:=11603927040) (b:=11608596480) (c:=11613757440) (lo:=524478884) (mid:=524680043) (hi:=524902448) (u:=201159) (v:=222405) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11618058240=525087628 :=
  positive_midpoint (a:=11613757440) (b:=11618058240) (c:=11622757825) (lo:=524902448) (mid:=525087628) (hi:=525290639) (u:=185180) (v:=203011) b128_192 b192_256 (c128 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11632248782=525700305 :=
  positive_midpoint (a:=11622757825) (b:=11632248782) (c:=11636981760) (lo:=525290639) (mid:=525700305) (hi:=525904422) (u:=409666) (v:=204117) b256_384 b384_448 (c256 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11627514887=525495689 :=
  positive_midpoint (a:=11622757825) (b:=11627514887) (c:=11632248782) (lo:=525290639) (mid:=525495689) (hi:=525700305) (u:=205050) (v:=204616) b256_320 b320_384 (c256 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11656151040=526731236 :=
  positive_midpoint (a:=11636981760) (b:=11656151040) (c:=11666841600) (lo:=525904422) (mid:=526731236) (hi:=527192998) (u:=826814) (v:=461762) b448_704 b704_847 (c448 h0 h1) (c847 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11646446495=526312209 :=
  positive_midpoint (a:=11636981760) (b:=11646446495) (c:=11656151040) (lo:=525904422) (mid:=526312209) (hi:=526731236) (u:=407787) (v:=419027) b448_576 b576_704 (c448 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11641774080=526110964 :=
  positive_midpoint (a:=11636981760) (b:=11641774080) (c:=11646446495) (lo:=525904422) (mid:=526110964) (hi:=526312209) (u:=206542) (v:=201245) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11651494479=526530180 :=
  positive_midpoint (a:=11646446495) (b:=11651494479) (c:=11656151040) (lo:=526312209) (mid:=526530180) (hi:=526731236) (u:=217971) (v:=201056) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11665612800=527139911 :=
  positive_midpoint (a:=11656151040) (b:=11665612800) (c:=11666841600) (lo:=526731236) (mid:=527139911) (hi:=527192998) (u:=408675) (v:=53087) b704_832 b832_847 (c704 h0 h1) (c847 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11660820480=526932966 :=
  positive_midpoint (a:=11656151040) (b:=11660820480) (c:=11665612800) (lo:=526731236) (mid:=526932966) (hi:=527139911) (u:=201730) (v:=206945) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
end ConfirmedCensus11603927040To11666841600
