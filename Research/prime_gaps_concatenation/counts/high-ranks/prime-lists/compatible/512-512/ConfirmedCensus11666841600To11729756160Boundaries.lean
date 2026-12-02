module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11666841600To11729756160Bounds0
import ConfirmedCensus11666841600To11729756160Bounds1
import ConfirmedCensus11666841600To11729756160Bounds10
import ConfirmedCensus11666841600To11729756160Bounds11
import ConfirmedCensus11666841600To11729756160Bounds12
import ConfirmedCensus11666841600To11729756160Bounds13
import ConfirmedCensus11666841600To11729756160Bounds2
import ConfirmedCensus11666841600To11729756160Bounds3
import ConfirmedCensus11666841600To11729756160Bounds4
import ConfirmedCensus11666841600To11729756160Bounds5
import ConfirmedCensus11666841600To11729756160Bounds6
import ConfirmedCensus11666841600To11729756160Bounds7
import ConfirmedCensus11666841600To11729756160Bounds8
import ConfirmedCensus11666841600To11729756160Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11666841600To11729756160
theorem b0_128 : Nat.count Nat.Prime 11666841600+392430 ≤ Nat.count Nat.Prime 11675934720 :=
  join_positive_delta (a:=11666841600) (b:=11671265280) (c:=11675934720) (u:=190980) (v:=201450) (w:=392430) b0_64 b64_128 (by decide)
theorem b128_256 : Nat.count Nat.Prime 11675934720+403053 ≤ Nat.count Nat.Prime 11685273600 :=
  join_positive_delta (a:=11675934720) (b:=11680481280) (c:=11685273600) (u:=195885) (v:=207168) (w:=403053) b128_192 b192_256 (by decide)
theorem b0_256 : Nat.count Nat.Prime 11666841600+795483 ≤ Nat.count Nat.Prime 11685273600 :=
  join_positive_delta (a:=11666841600) (b:=11675934720) (c:=11685273600) (u:=392430) (v:=403053) (w:=795483) b0_128 b128_256 (by decide)
theorem b256_384 : Nat.count Nat.Prime 11685273600+406537 ≤ Nat.count Nat.Prime 11694689091 :=
  join_positive_delta (a:=11685273600) (b:=11690065920) (c:=11694689091) (u:=206641) (v:=199896) (w:=406537) b256_320 b320_384 (by decide)
theorem b256_448 : Nat.count Nat.Prime 11685273600+619411 ≤ Nat.count Nat.Prime 11699614732 :=
  join_positive_delta (a:=11685273600) (b:=11694689091) (c:=11699614732) (u:=406537) (v:=212874) (w:=619411) b256_384 b384_448 (by decide)
theorem b0_448 : Nat.count Nat.Prime 11666841600+1414894 ≤ Nat.count Nat.Prime 11699614732 :=
  join_positive_delta (a:=11666841600) (b:=11685273600) (c:=11699614732) (u:=795483) (v:=619411) (w:=1414894) b0_256 b256_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 11699614732+409567 ≤ Nat.count Nat.Prime 11709112320 :=
  join_positive_delta (a:=11699614732) (b:=11704442880) (c:=11709112320) (u:=208442) (v:=201125) (w:=409567) b448_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 11709112320+423251 ≤ Nat.count Nat.Prime 11718942720 :=
  join_positive_delta (a:=11709112320) (b:=11713781760) (c:=11718942720) (u:=200962) (v:=222289) (w:=423251) b576_640 b640_704 (by decide)
theorem b448_704 : Nat.count Nat.Prime 11699614732+832818 ≤ Nat.count Nat.Prime 11718942720 :=
  join_positive_delta (a:=11699614732) (b:=11709112320) (c:=11718942720) (u:=409567) (v:=423251) (w:=832818) b448_576 b576_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 11718942720+413224 ≤ Nat.count Nat.Prime 11728527360 :=
  join_positive_delta (a:=11718942720) (b:=11723975413) (c:=11728527360) (u:=217112) (v:=196112) (w:=413224) b704_768 b768_832 (by decide)
theorem b704_851 : Nat.count Nat.Prime 11718942720+466448 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11718942720) (b:=11728527360) (c:=11729756160) (u:=413224) (v:=53224) (w:=466448) b704_832 b832_851 (by decide)
theorem b448_851 : Nat.count Nat.Prime 11699614732+1299266 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11699614732) (b:=11718942720) (c:=11729756160) (u:=832818) (v:=466448) (w:=1299266) b448_704 b704_851 (by decide)
theorem b0_851 : Nat.count Nat.Prime 11666841600+2714160 ≤ Nat.count Nat.Prime 11729756160 :=
  join_positive_delta (a:=11666841600) (b:=11699614732) (c:=11729756160) (u:=1414894) (v:=1299266) (w:=2714160) b0_448 b448_851 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11666841600=527192998 := h0
theorem c851 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11729756160=529907158 := h1
theorem c448 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11699614732=528607892 :=
  positive_midpoint (a:=11666841600) (b:=11699614732) (c:=11729756160) (lo:=527192998) (mid:=528607892) (hi:=529907158) (u:=1414894) (v:=1299266) b0_448 b448_851 (c0 h0 h1) (c851 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11685273600=527988481 :=
  positive_midpoint (a:=11666841600) (b:=11685273600) (c:=11699614732) (lo:=527192998) (mid:=527988481) (hi:=528607892) (u:=795483) (v:=619411) b0_256 b256_448 (c0 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11675934720=527585428 :=
  positive_midpoint (a:=11666841600) (b:=11675934720) (c:=11685273600) (lo:=527192998) (mid:=527585428) (hi:=527988481) (u:=392430) (v:=403053) b0_128 b128_256 (c0 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11671265280=527383978 :=
  positive_midpoint (a:=11666841600) (b:=11671265280) (c:=11675934720) (lo:=527192998) (mid:=527383978) (hi:=527585428) (u:=190980) (v:=201450) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680481280=527781313 :=
  positive_midpoint (a:=11675934720) (b:=11680481280) (c:=11685273600) (lo:=527585428) (mid:=527781313) (hi:=527988481) (u:=195885) (v:=207168) b128_192 b192_256 (c128 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11694689091=528395018 :=
  positive_midpoint (a:=11685273600) (b:=11694689091) (c:=11699614732) (lo:=527988481) (mid:=528395018) (hi:=528607892) (u:=406537) (v:=212874) b256_384 b384_448 (c256 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11690065920=528195122 :=
  positive_midpoint (a:=11685273600) (b:=11690065920) (c:=11694689091) (lo:=527988481) (mid:=528195122) (hi:=528395018) (u:=206641) (v:=199896) b256_320 b320_384 (c256 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11718942720=529440710 :=
  positive_midpoint (a:=11699614732) (b:=11718942720) (c:=11729756160) (lo:=528607892) (mid:=529440710) (hi:=529907158) (u:=832818) (v:=466448) b448_704 b704_851 (c448 h0 h1) (c851 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11709112320=529017459 :=
  positive_midpoint (a:=11699614732) (b:=11709112320) (c:=11718942720) (lo:=528607892) (mid:=529017459) (hi:=529440710) (u:=409567) (v:=423251) b448_576 b576_704 (c448 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11704442880=528816334 :=
  positive_midpoint (a:=11699614732) (b:=11704442880) (c:=11709112320) (lo:=528607892) (mid:=528816334) (hi:=529017459) (u:=208442) (v:=201125) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11713781760=529218421 :=
  positive_midpoint (a:=11709112320) (b:=11713781760) (c:=11718942720) (lo:=529017459) (mid:=529218421) (hi:=529440710) (u:=200962) (v:=222289) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11728527360=529853934 :=
  positive_midpoint (a:=11718942720) (b:=11728527360) (c:=11729756160) (lo:=529440710) (mid:=529853934) (hi:=529907158) (u:=413224) (v:=53224) b704_832 b832_851 (c704 h0 h1) (c851 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11723975413=529657822 :=
  positive_midpoint (a:=11718942720) (b:=11723975413) (c:=11728527360) (lo:=529440710) (mid:=529657822) (hi:=529853934) (u:=217112) (v:=196112) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
end ConfirmedCensus11666841600To11729756160
