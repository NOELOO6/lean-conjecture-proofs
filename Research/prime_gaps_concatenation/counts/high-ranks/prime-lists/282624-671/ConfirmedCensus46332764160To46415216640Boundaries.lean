module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus46332764160To46415216640Bounds0
import ConfirmedCensus46332764160To46415216640Bounds1
import ConfirmedCensus46332764160To46415216640Bounds10
import ConfirmedCensus46332764160To46415216640Bounds2
import ConfirmedCensus46332764160To46415216640Bounds3
import ConfirmedCensus46332764160To46415216640Bounds4
import ConfirmedCensus46332764160To46415216640Bounds5
import ConfirmedCensus46332764160To46415216640Bounds6
import ConfirmedCensus46332764160To46415216640Bounds7
import ConfirmedCensus46332764160To46415216640Bounds8
import ConfirmedCensus46332764160To46415216640Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus46332764160To46415216640
theorem b0_128 : Nat.count Nat.Prime 46332764160+615443 ≤ Nat.count Nat.Prime 46347878400 :=
  join_positive_delta (a:=46332764160) (b:=46340259840) (c:=46347878400) (u:=305550) (v:=309893) (w:=615443) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 46332764160+925839 ≤ Nat.count Nat.Prime 46355496960 :=
  join_positive_delta (a:=46332764160) (b:=46347878400) (c:=46355496960) (u:=615443) (v:=310396) (w:=925839) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 46355496960+610079 ≤ Nat.count Nat.Prime 46370488320 :=
  join_positive_delta (a:=46355496960) (b:=46363050504) (c:=46370488320) (u:=307338) (v:=302741) (w:=610079) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 46355496960+925421 ≤ Nat.count Nat.Prime 46378229760 :=
  join_positive_delta (a:=46355496960) (b:=46370488320) (c:=46378229760) (u:=610079) (v:=315342) (w:=925421) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 46332764160+1851260 ≤ Nat.count Nat.Prime 46378229760 :=
  join_positive_delta (a:=46332764160) (b:=46355496960) (c:=46378229760) (u:=925839) (v:=925421) (w:=1851260) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 46378229760+620242 ≤ Nat.count Nat.Prime 46393466880 :=
  join_positive_delta (a:=46378229760) (b:=46385848320) (c:=46393466880) (u:=310133) (v:=310109) (w:=620242) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 46378229760+930478 ≤ Nat.count Nat.Prime 46401085440 :=
  join_positive_delta (a:=46378229760) (b:=46393466880) (c:=46401085440) (u:=620242) (v:=310236) (w:=930478) b384_512 b512_576 (by decide)
theorem b576_699 : Nat.count Nat.Prime 46401085440+575152 ≤ Nat.count Nat.Prime 46415216640 :=
  join_positive_delta (a:=46401085440) (b:=46408458240) (c:=46415216640) (u:=300034) (v:=275118) (w:=575152) b576_640 b640_699 (by decide)
theorem b384_699 : Nat.count Nat.Prime 46378229760+1505630 ≤ Nat.count Nat.Prime 46415216640 :=
  join_positive_delta (a:=46378229760) (b:=46401085440) (c:=46415216640) (u:=930478) (v:=575152) (w:=1505630) b384_576 b576_699 (by decide)
theorem b0_699 : Nat.count Nat.Prime 46332764160+3356890 ≤ Nat.count Nat.Prime 46415216640 :=
  join_positive_delta (a:=46332764160) (b:=46378229760) (c:=46415216640) (u:=1851260) (v:=1505630) (w:=3356890) b0_384 b384_699 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46332764160=1970566612 := h0
theorem c699 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46415216640=1973923502 := h1
theorem c384 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46378229760=1972417872 :=
  positive_midpoint (a:=46332764160) (b:=46378229760) (c:=46415216640) (lo:=1970566612) (mid:=1972417872) (hi:=1973923502) (u:=1851260) (v:=1505630) b0_384 b384_699 (c0 h0 h1) (c699 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46355496960=1971492451 :=
  positive_midpoint (a:=46332764160) (b:=46355496960) (c:=46378229760) (lo:=1970566612) (mid:=1971492451) (hi:=1972417872) (u:=925839) (v:=925421) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46347878400=1971182055 :=
  positive_midpoint (a:=46332764160) (b:=46347878400) (c:=46355496960) (lo:=1970566612) (mid:=1971182055) (hi:=1971492451) (u:=615443) (v:=310396) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46340259840=1970872162 :=
  positive_midpoint (a:=46332764160) (b:=46340259840) (c:=46347878400) (lo:=1970566612) (mid:=1970872162) (hi:=1971182055) (u:=305550) (v:=309893) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46370488320=1972102530 :=
  positive_midpoint (a:=46355496960) (b:=46370488320) (c:=46378229760) (lo:=1971492451) (mid:=1972102530) (hi:=1972417872) (u:=610079) (v:=315342) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46363050504=1971799789 :=
  positive_midpoint (a:=46355496960) (b:=46363050504) (c:=46370488320) (lo:=1971492451) (mid:=1971799789) (hi:=1972102530) (u:=307338) (v:=302741) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46401085440=1973348350 :=
  positive_midpoint (a:=46378229760) (b:=46401085440) (c:=46415216640) (lo:=1972417872) (mid:=1973348350) (hi:=1973923502) (u:=930478) (v:=575152) b384_576 b576_699 (c384 h0 h1) (c699 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46393466880=1973038114 :=
  positive_midpoint (a:=46378229760) (b:=46393466880) (c:=46401085440) (lo:=1972417872) (mid:=1973038114) (hi:=1973348350) (u:=620242) (v:=310236) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46385848320=1972728005 :=
  positive_midpoint (a:=46378229760) (b:=46385848320) (c:=46393466880) (lo:=1972417872) (mid:=1972728005) (hi:=1973038114) (u:=310133) (v:=310109) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46408458240=1973648384 :=
  positive_midpoint (a:=46401085440) (b:=46408458240) (c:=46415216640) (lo:=1973348350) (mid:=1973648384) (hi:=1973923502) (u:=300034) (v:=275118) b576_640 b640_699 (c576 h0 h1) (c699 h0 h1) (by decide) (by decide)
end ConfirmedCensus46332764160To46415216640
