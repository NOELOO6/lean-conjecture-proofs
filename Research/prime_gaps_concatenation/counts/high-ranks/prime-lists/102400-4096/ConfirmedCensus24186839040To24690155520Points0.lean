module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Boundaries
import ConfirmedCensus24186839040To24690155520Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem c32 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190279680=1058146502 :=
  positive_midpoint (a:=24186839040) (b:=24190279680) (c:=24194088960) (lo:=1058002481) (mid:=1058146502) (hi:=1058306090) (u:=144021) (v:=159588) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188559360=1058074581 :=
  positive_midpoint (a:=24186839040) (b:=24188559360) (c:=24190279680) (lo:=1058002481) (mid:=1058074581) (hi:=1058146502) (u:=72100) (v:=71921) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187699200=1058038479 :=
  positive_midpoint (a:=24186839040) (b:=24187699200) (c:=24188559360) (lo:=1058002481) (mid:=1058038479) (hi:=1058074581) (u:=35998) (v:=36102) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187207680=1058018015 :=
  positive_midpoint (a:=24186839040) (b:=24187207680) (c:=24187699200) (lo:=1058002481) (mid:=1058018015) (hi:=1058038479) (u:=15534) (v:=20464) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187084800=1058012868 :=
  positive_midpoint (a:=24186839040) (b:=24187084800) (c:=24187207680) (lo:=1058002481) (mid:=1058012868) (hi:=1058018015) (u:=10387) (v:=5147) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24186961920=1058007637 :=
  positive_midpoint (a:=24186839040) (b:=24186961920) (c:=24187084800) (lo:=1058002481) (mid:=1058007637) (hi:=1058012868) (u:=5156) (v:=5231) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187130996=1058014803 :=
  positive_midpoint (a:=24187084800) (b:=24187130996) (c:=24187207680) (lo:=1058012868) (mid:=1058014803) (hi:=1058018015) (u:=1935) (v:=3212) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187453440=1058028193 :=
  positive_midpoint (a:=24187207680) (b:=24187453440) (c:=24187699200) (lo:=1058018015) (mid:=1058028193) (hi:=1058038479) (u:=10178) (v:=10286) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187330560=1058023086 :=
  positive_midpoint (a:=24187207680) (b:=24187330560) (c:=24187453440) (lo:=1058018015) (mid:=1058023086) (hi:=1058028193) (u:=5071) (v:=5107) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187576320=1058033375 :=
  positive_midpoint (a:=24187453440) (b:=24187576320) (c:=24187699200) (lo:=1058028193) (mid:=1058033375) (hi:=1058038479) (u:=5182) (v:=5104) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188067840=1058053901 :=
  positive_midpoint (a:=24187699200) (b:=24188067840) (c:=24188559360) (lo:=1058038479) (mid:=1058053901) (hi:=1058074581) (u:=15422) (v:=20680) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187944960=1058048749 :=
  positive_midpoint (a:=24187699200) (b:=24187944960) (c:=24188067840) (lo:=1058038479) (mid:=1058048749) (hi:=1058053901) (u:=10270) (v:=5152) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187822080=1058043586 :=
  positive_midpoint (a:=24187699200) (b:=24187822080) (c:=24187944960) (lo:=1058038479) (mid:=1058043586) (hi:=1058048749) (u:=5107) (v:=5163) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24187950048=1058048972 :=
  positive_midpoint (a:=24187944960) (b:=24187950048) (c:=24188067840) (lo:=1058048749) (mid:=1058048972) (hi:=1058053901) (u:=223) (v:=4929) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188313600=1058064217 :=
  positive_midpoint (a:=24188067840) (b:=24188313600) (c:=24188559360) (lo:=1058053901) (mid:=1058064217) (hi:=1058074581) (u:=10316) (v:=10364) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188190720=1058059057 :=
  positive_midpoint (a:=24188067840) (b:=24188190720) (c:=24188313600) (lo:=1058053901) (mid:=1058059057) (hi:=1058064217) (u:=5156) (v:=5160) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188436480=1058069454 :=
  positive_midpoint (a:=24188313600) (b:=24188436480) (c:=24188559360) (lo:=1058064217) (mid:=1058069454) (hi:=1058074581) (u:=5237) (v:=5127) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189296640=1058105394 :=
  positive_midpoint (a:=24188559360) (b:=24189296640) (c:=24190279680) (lo:=1058074581) (mid:=1058105394) (hi:=1058146502) (u:=30813) (v:=41108) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188928000=1058090039 :=
  positive_midpoint (a:=24188559360) (b:=24188928000) (c:=24189296640) (lo:=1058074581) (mid:=1058090039) (hi:=1058105394) (u:=15458) (v:=15355) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188682240=1058079706 :=
  positive_midpoint (a:=24188559360) (b:=24188682240) (c:=24188928000) (lo:=1058074581) (mid:=1058079706) (hi:=1058090039) (u:=5125) (v:=10333) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188652136=1058078468 :=
  positive_midpoint (a:=24188559360) (b:=24188652136) (c:=24188682240) (lo:=1058074581) (mid:=1058078468) (hi:=1058079706) (u:=3887) (v:=1238) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24188805120=1058084934 :=
  positive_midpoint (a:=24188682240) (b:=24188805120) (c:=24188928000) (lo:=1058079706) (mid:=1058084934) (hi:=1058090039) (u:=5228) (v:=5105) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189050880=1058095167 :=
  positive_midpoint (a:=24188928000) (b:=24189050880) (c:=24189296640) (lo:=1058090039) (mid:=1058095167) (hi:=1058105394) (u:=5128) (v:=10227) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189003196=1058093181 :=
  positive_midpoint (a:=24188928000) (b:=24189003196) (c:=24189050880) (lo:=1058090039) (mid:=1058093181) (hi:=1058095167) (u:=3142) (v:=1986) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189173760=1058100251 :=
  positive_midpoint (a:=24189050880) (b:=24189173760) (c:=24189296640) (lo:=1058095167) (mid:=1058100251) (hi:=1058105394) (u:=5084) (v:=5143) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189788160=1058126057 :=
  positive_midpoint (a:=24189296640) (b:=24189788160) (c:=24190279680) (lo:=1058105394) (mid:=1058126057) (hi:=1058146502) (u:=20663) (v:=20445) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189542400=1058115681 :=
  positive_midpoint (a:=24189296640) (b:=24189542400) (c:=24189788160) (lo:=1058105394) (mid:=1058115681) (hi:=1058126057) (u:=10287) (v:=10376) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189419520=1058110556 :=
  positive_midpoint (a:=24189296640) (b:=24189419520) (c:=24189542400) (lo:=1058105394) (mid:=1058110556) (hi:=1058115681) (u:=5162) (v:=5125) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189665280=1058120837 :=
  positive_midpoint (a:=24189542400) (b:=24189665280) (c:=24189788160) (lo:=1058115681) (mid:=1058120837) (hi:=1058126057) (u:=5156) (v:=5220) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190033920=1058136323 :=
  positive_midpoint (a:=24189788160) (b:=24190033920) (c:=24190279680) (lo:=1058126057) (mid:=1058136323) (hi:=1058146502) (u:=10266) (v:=10179) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24189911040=1058131167 :=
  positive_midpoint (a:=24189788160) (b:=24189911040) (c:=24190033920) (lo:=1058126057) (mid:=1058131167) (hi:=1058136323) (u:=5110) (v:=5156) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190156800=1058141424 :=
  positive_midpoint (a:=24190033920) (b:=24190156800) (c:=24190279680) (lo:=1058136323) (mid:=1058141424) (hi:=1058146502) (u:=5101) (v:=5078) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192245760=1058228793 :=
  positive_midpoint (a:=24190279680) (b:=24192245760) (c:=24194088960) (lo:=1058146502) (mid:=1058228793) (hi:=1058306090) (u:=82291) (v:=77297) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191262720=1058187581 :=
  positive_midpoint (a:=24190279680) (b:=24191262720) (c:=24192245760) (lo:=1058146502) (mid:=1058187581) (hi:=1058228793) (u:=41079) (v:=41212) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190771200=1058167097 :=
  positive_midpoint (a:=24190279680) (b:=24190771200) (c:=24191262720) (lo:=1058146502) (mid:=1058167097) (hi:=1058187581) (u:=20595) (v:=20484) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190525440=1058156807 :=
  positive_midpoint (a:=24190279680) (b:=24190525440) (c:=24190771200) (lo:=1058146502) (mid:=1058156807) (hi:=1058167097) (u:=10305) (v:=10290) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190402560=1058151643 :=
  positive_midpoint (a:=24190279680) (b:=24190402560) (c:=24190525440) (lo:=1058146502) (mid:=1058151643) (hi:=1058156807) (u:=5141) (v:=5164) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190648320=1058161995 :=
  positive_midpoint (a:=24190525440) (b:=24190648320) (c:=24190771200) (lo:=1058156807) (mid:=1058161995) (hi:=1058167097) (u:=5188) (v:=5102) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191016960=1058177308 :=
  positive_midpoint (a:=24190771200) (b:=24191016960) (c:=24191262720) (lo:=1058167097) (mid:=1058177308) (hi:=1058187581) (u:=10211) (v:=10273) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24190894080=1058172202 :=
  positive_midpoint (a:=24190771200) (b:=24190894080) (c:=24191016960) (lo:=1058167097) (mid:=1058172202) (hi:=1058177308) (u:=5105) (v:=5106) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191139840=1058182457 :=
  positive_midpoint (a:=24191016960) (b:=24191139840) (c:=24191262720) (lo:=1058177308) (mid:=1058182457) (hi:=1058187581) (u:=5149) (v:=5124) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191754240=1058208235 :=
  positive_midpoint (a:=24191262720) (b:=24191754240) (c:=24192245760) (lo:=1058187581) (mid:=1058208235) (hi:=1058228793) (u:=20654) (v:=20558) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191508480=1058197905 :=
  positive_midpoint (a:=24191262720) (b:=24191508480) (c:=24191754240) (lo:=1058187581) (mid:=1058197905) (hi:=1058208235) (u:=10324) (v:=10330) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191385600=1058192767 :=
  positive_midpoint (a:=24191262720) (b:=24191385600) (c:=24191508480) (lo:=1058187581) (mid:=1058192767) (hi:=1058197905) (u:=5186) (v:=5138) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191631360=1058203068 :=
  positive_midpoint (a:=24191508480) (b:=24191631360) (c:=24191754240) (lo:=1058197905) (mid:=1058203068) (hi:=1058208235) (u:=5163) (v:=5167) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192000000=1058218429 :=
  positive_midpoint (a:=24191754240) (b:=24192000000) (c:=24192245760) (lo:=1058208235) (mid:=1058218429) (hi:=1058228793) (u:=10194) (v:=10364) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24191877120=1058213287 :=
  positive_midpoint (a:=24191754240) (b:=24191877120) (c:=24192000000) (lo:=1058208235) (mid:=1058213287) (hi:=1058218429) (u:=5052) (v:=5142) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192122880=1058223653 :=
  positive_midpoint (a:=24192000000) (b:=24192122880) (c:=24192245760) (lo:=1058218429) (mid:=1058223653) (hi:=1058228793) (u:=5224) (v:=5140) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193105920=1058264811 :=
  positive_midpoint (a:=24192245760) (b:=24193105920) (c:=24194088960) (lo:=1058228793) (mid:=1058264811) (hi:=1058306090) (u:=36018) (v:=41279) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192614400=1058244206 :=
  positive_midpoint (a:=24192245760) (b:=24192614400) (c:=24193105920) (lo:=1058228793) (mid:=1058244206) (hi:=1058264811) (u:=15413) (v:=20605) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192397298=1058235126 :=
  positive_midpoint (a:=24192245760) (b:=24192397298) (c:=24192614400) (lo:=1058228793) (mid:=1058235126) (hi:=1058244206) (u:=6333) (v:=9080) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192368640=1058233974 :=
  positive_midpoint (a:=24192245760) (b:=24192368640) (c:=24192397298) (lo:=1058228793) (mid:=1058233974) (hi:=1058235126) (u:=5181) (v:=1152) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192491520=1058239055 :=
  positive_midpoint (a:=24192397298) (b:=24192491520) (c:=24192614400) (lo:=1058235126) (mid:=1058239055) (hi:=1058244206) (u:=3929) (v:=5151) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192860160=1058254541 :=
  positive_midpoint (a:=24192614400) (b:=24192860160) (c:=24193105920) (lo:=1058244206) (mid:=1058254541) (hi:=1058264811) (u:=10335) (v:=10270) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192737280=1058249302 :=
  positive_midpoint (a:=24192614400) (b:=24192737280) (c:=24192860160) (lo:=1058244206) (mid:=1058249302) (hi:=1058254541) (u:=5096) (v:=5239) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24192983040=1058259718 :=
  positive_midpoint (a:=24192860160) (b:=24192983040) (c:=24193105920) (lo:=1058254541) (mid:=1058259718) (hi:=1058264811) (u:=5177) (v:=5093) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193597440=1058285359 :=
  positive_midpoint (a:=24193105920) (b:=24193597440) (c:=24194088960) (lo:=1058264811) (mid:=1058285359) (hi:=1058306090) (u:=20548) (v:=20731) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193351680=1058275196 :=
  positive_midpoint (a:=24193105920) (b:=24193351680) (c:=24193597440) (lo:=1058264811) (mid:=1058275196) (hi:=1058285359) (u:=10385) (v:=10163) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193228800=1058269982 :=
  positive_midpoint (a:=24193105920) (b:=24193228800) (c:=24193351680) (lo:=1058264811) (mid:=1058269982) (hi:=1058275196) (u:=5171) (v:=5214) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193474560=1058280254 :=
  positive_midpoint (a:=24193351680) (b:=24193474560) (c:=24193597440) (lo:=1058275196) (mid:=1058280254) (hi:=1058285359) (u:=5058) (v:=5105) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193843200=1058295822 :=
  positive_midpoint (a:=24193597440) (b:=24193843200) (c:=24194088960) (lo:=1058285359) (mid:=1058295822) (hi:=1058306090) (u:=10463) (v:=10268) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193720320=1058290566 :=
  positive_midpoint (a:=24193597440) (b:=24193720320) (c:=24193843200) (lo:=1058285359) (mid:=1058290566) (hi:=1058295822) (u:=5207) (v:=5256) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24193966080=1058300883 :=
  positive_midpoint (a:=24193843200) (b:=24193966080) (c:=24194088960) (lo:=1058295822) (mid:=1058300883) (hi:=1058306090) (u:=5061) (v:=5207) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank413443FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24187130995:ℕ).primeCounting=1058014803 := c3 h0 h1
theorem rank413429FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24187950047:ℕ).primeCounting=1058048972 := c11 h0 h1
theorem rank413417FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24188652135:ℕ).primeCounting=1058078468 := c17 h0 h1
theorem rank413411FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24189003195:ℕ).primeCounting=1058093181 := c21 h0 h1
theorem rank413353FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24192397297:ℕ).primeCounting=1058235126 := c50 h0 h1
end ConfirmedCensus24186839040To24690155520
