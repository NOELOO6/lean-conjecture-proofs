module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35763118080To36266434560Boundaries
import ConfirmedCensus35763118080To36266434560Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35763118080To36266434560
theorem c32 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766681600=1538155498 :=
  positive_midpoint (a:=35763118080) (b:=35766681600) (c:=35770245120) (lo:=1538009255) (mid:=1538155498) (hi:=1538302088) (u:=146243) (v:=146590) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764838400=1538079898 :=
  positive_midpoint (a:=35763118080) (b:=35764838400) (c:=35766681600) (lo:=1538009255) (mid:=1538079898) (hi:=1538155498) (u:=70643) (v:=75600) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763978240=1538044530 :=
  positive_midpoint (a:=35763118080) (b:=35763978240) (c:=35764838400) (lo:=1538009255) (mid:=1538044530) (hi:=1538079898) (u:=35275) (v:=35368) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763609600=1538029483 :=
  positive_midpoint (a:=35763118080) (b:=35763609600) (c:=35763978240) (lo:=1538009255) (mid:=1538029483) (hi:=1538044530) (u:=20228) (v:=15047) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763363840=1538019369 :=
  positive_midpoint (a:=35763118080) (b:=35763363840) (c:=35763609600) (lo:=1538009255) (mid:=1538019369) (hi:=1538029483) (u:=10114) (v:=10114) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763240960=1538014359 :=
  positive_midpoint (a:=35763118080) (b:=35763240960) (c:=35763363840) (lo:=1538009255) (mid:=1538014359) (hi:=1538019369) (u:=5104) (v:=5010) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763486720=1538024472 :=
  positive_midpoint (a:=35763363840) (b:=35763486720) (c:=35763609600) (lo:=1538019369) (mid:=1538024472) (hi:=1538029483) (u:=5103) (v:=5011) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763732480=1538034536 :=
  positive_midpoint (a:=35763609600) (b:=35763732480) (c:=35763978240) (lo:=1538029483) (mid:=1538034536) (hi:=1538044530) (u:=5053) (v:=9994) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763716280=1538033898 :=
  positive_midpoint (a:=35763609600) (b:=35763716280) (c:=35763732480) (lo:=1538029483) (mid:=1538033898) (hi:=1538034536) (u:=4415) (v:=638) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763855360=1538039607 :=
  positive_midpoint (a:=35763732480) (b:=35763855360) (c:=35763978240) (lo:=1538034536) (mid:=1538039607) (hi:=1538044530) (u:=5071) (v:=4923) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764469760=1538064604 :=
  positive_midpoint (a:=35763978240) (b:=35764469760) (c:=35764838400) (lo:=1538044530) (mid:=1538064604) (hi:=1538079898) (u:=20074) (v:=15294) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764224000=1538054554 :=
  positive_midpoint (a:=35763978240) (b:=35764224000) (c:=35764469760) (lo:=1538044530) (mid:=1538054554) (hi:=1538064604) (u:=10024) (v:=10050) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764101120=1538049553 :=
  positive_midpoint (a:=35763978240) (b:=35764101120) (c:=35764224000) (lo:=1538044530) (mid:=1538049553) (hi:=1538054554) (u:=5023) (v:=5001) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764346880=1538059599 :=
  positive_midpoint (a:=35764224000) (b:=35764346880) (c:=35764469760) (lo:=1538054554) (mid:=1538059599) (hi:=1538064604) (u:=5045) (v:=5005) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764592640=1538069760 :=
  positive_midpoint (a:=35764469760) (b:=35764592640) (c:=35764838400) (lo:=1538064604) (mid:=1538069760) (hi:=1538079898) (u:=5156) (v:=10138) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764483722=1538065173 :=
  positive_midpoint (a:=35764469760) (b:=35764483722) (c:=35764592640) (lo:=1538064604) (mid:=1538065173) (hi:=1538069760) (u:=569) (v:=4587) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764715520=1538074794 :=
  positive_midpoint (a:=35764592640) (b:=35764715520) (c:=35764838400) (lo:=1538069760) (mid:=1538074794) (hi:=1538079898) (u:=5034) (v:=5104) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765821440=1538120231 :=
  positive_midpoint (a:=35764838400) (b:=35765821440) (c:=35766681600) (lo:=1538079898) (mid:=1538120231) (hi:=1538155498) (u:=40333) (v:=35267) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765329920=1538100014 :=
  positive_midpoint (a:=35764838400) (b:=35765329920) (c:=35765821440) (lo:=1538079898) (mid:=1538100014) (hi:=1538120231) (u:=20116) (v:=20217) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765084160=1538089897 :=
  positive_midpoint (a:=35764838400) (b:=35765084160) (c:=35765329920) (lo:=1538079898) (mid:=1538089897) (hi:=1538100014) (u:=9999) (v:=10117) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35764961280=1538084859 :=
  positive_midpoint (a:=35764838400) (b:=35764961280) (c:=35765084160) (lo:=1538079898) (mid:=1538084859) (hi:=1538089897) (u:=4961) (v:=5038) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765207040=1538094970 :=
  positive_midpoint (a:=35765084160) (b:=35765207040) (c:=35765329920) (lo:=1538089897) (mid:=1538094970) (hi:=1538100014) (u:=5073) (v:=5044) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765575680=1538110185 :=
  positive_midpoint (a:=35765329920) (b:=35765575680) (c:=35765821440) (lo:=1538100014) (mid:=1538110185) (hi:=1538120231) (u:=10171) (v:=10046) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765452800=1538105071 :=
  positive_midpoint (a:=35765329920) (b:=35765452800) (c:=35765575680) (lo:=1538100014) (mid:=1538105071) (hi:=1538110185) (u:=5057) (v:=5114) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765698560=1538115238 :=
  positive_midpoint (a:=35765575680) (b:=35765698560) (c:=35765821440) (lo:=1538110185) (mid:=1538115238) (hi:=1538120231) (u:=5053) (v:=4993) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766274550=1538138822 :=
  positive_midpoint (a:=35765821440) (b:=35766274550) (c:=35766681600) (lo:=1538120231) (mid:=1538138822) (hi:=1538155498) (u:=18591) (v:=16676) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766067200=1538130366 :=
  positive_midpoint (a:=35765821440) (b:=35766067200) (c:=35766274550) (lo:=1538120231) (mid:=1538130366) (hi:=1538138822) (u:=10135) (v:=8456) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35765944320=1538125323 :=
  positive_midpoint (a:=35765821440) (b:=35765944320) (c:=35766067200) (lo:=1538120231) (mid:=1538125323) (hi:=1538130366) (u:=5092) (v:=5043) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766190080=1538135364 :=
  positive_midpoint (a:=35766067200) (b:=35766190080) (c:=35766274550) (lo:=1538130366) (mid:=1538135364) (hi:=1538138822) (u:=4998) (v:=3458) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766435840=1538145454 :=
  positive_midpoint (a:=35766274550) (b:=35766435840) (c:=35766681600) (lo:=1538138822) (mid:=1538145454) (hi:=1538155498) (u:=6632) (v:=10044) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766312960=1538140383 :=
  positive_midpoint (a:=35766274550) (b:=35766312960) (c:=35766435840) (lo:=1538138822) (mid:=1538140383) (hi:=1538145454) (u:=1561) (v:=5071) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766558720=1538150435 :=
  positive_midpoint (a:=35766435840) (b:=35766558720) (c:=35766681600) (lo:=1538145454) (mid:=1538150435) (hi:=1538155498) (u:=4981) (v:=5063) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768401920=1538226137 :=
  positive_midpoint (a:=35766681600) (b:=35768401920) (c:=35770245120) (lo:=1538155498) (mid:=1538226137) (hi:=1538302088) (u:=70639) (v:=75951) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767553822=1538191315 :=
  positive_midpoint (a:=35766681600) (b:=35767553822) (c:=35768401920) (lo:=1538155498) (mid:=1538191315) (hi:=1538226137) (u:=35817) (v:=34822) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767173120=1538175722 :=
  positive_midpoint (a:=35766681600) (b:=35767173120) (c:=35767553822) (lo:=1538155498) (mid:=1538175722) (hi:=1538191315) (u:=20224) (v:=15593) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766927360=1538165550 :=
  positive_midpoint (a:=35766681600) (b:=35766927360) (c:=35767173120) (lo:=1538155498) (mid:=1538165550) (hi:=1538175722) (u:=10052) (v:=10172) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35766804480=1538160541 :=
  positive_midpoint (a:=35766681600) (b:=35766804480) (c:=35766927360) (lo:=1538155498) (mid:=1538160541) (hi:=1538165550) (u:=5043) (v:=5009) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767050240=1538170711 :=
  positive_midpoint (a:=35766927360) (b:=35767050240) (c:=35767173120) (lo:=1538165550) (mid:=1538170711) (hi:=1538175722) (u:=5161) (v:=5011) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767418880=1538185797 :=
  positive_midpoint (a:=35767173120) (b:=35767418880) (c:=35767553822) (lo:=1538175722) (mid:=1538185797) (hi:=1538191315) (u:=10075) (v:=5518) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767296000=1538180745 :=
  positive_midpoint (a:=35767173120) (b:=35767296000) (c:=35767418880) (lo:=1538175722) (mid:=1538180745) (hi:=1538185797) (u:=5023) (v:=5052) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767541760=1538190800 :=
  positive_midpoint (a:=35767418880) (b:=35767541760) (c:=35767553822) (lo:=1538185797) (mid:=1538190800) (hi:=1538191315) (u:=5003) (v:=515) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768033280=1538211055 :=
  positive_midpoint (a:=35767553822) (b:=35768033280) (c:=35768401920) (lo:=1538191315) (mid:=1538211055) (hi:=1538226137) (u:=19740) (v:=15082) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767787520=1538200884 :=
  positive_midpoint (a:=35767553822) (b:=35767787520) (c:=35768033280) (lo:=1538191315) (mid:=1538200884) (hi:=1538211055) (u:=9569) (v:=10171) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767664640=1538195841 :=
  positive_midpoint (a:=35767553822) (b:=35767664640) (c:=35767787520) (lo:=1538191315) (mid:=1538195841) (hi:=1538200884) (u:=4526) (v:=5043) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35767910400=1538205942 :=
  positive_midpoint (a:=35767787520) (b:=35767910400) (c:=35768033280) (lo:=1538200884) (mid:=1538205942) (hi:=1538211055) (u:=5058) (v:=5113) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768279040=1538221097 :=
  positive_midpoint (a:=35768033280) (b:=35768279040) (c:=35768401920) (lo:=1538211055) (mid:=1538221097) (hi:=1538226137) (u:=10042) (v:=5040) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768156160=1538216069 :=
  positive_midpoint (a:=35768033280) (b:=35768156160) (c:=35768279040) (lo:=1538211055) (mid:=1538216069) (hi:=1538221097) (u:=5014) (v:=5028) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768321429=1538222829 :=
  positive_midpoint (a:=35768279040) (b:=35768321429) (c:=35768401920) (lo:=1538221097) (mid:=1538222829) (hi:=1538226137) (u:=1732) (v:=3308) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769262080=1538261583 :=
  positive_midpoint (a:=35768401920) (b:=35769262080) (c:=35770245120) (lo:=1538226137) (mid:=1538261583) (hi:=1538302088) (u:=35446) (v:=40505) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768893440=1538246296 :=
  positive_midpoint (a:=35768401920) (b:=35768893440) (c:=35769262080) (lo:=1538226137) (mid:=1538246296) (hi:=1538261583) (u:=20159) (v:=15287) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768647680=1538236269 :=
  positive_midpoint (a:=35768401920) (b:=35768647680) (c:=35768893440) (lo:=1538226137) (mid:=1538236269) (hi:=1538246296) (u:=10132) (v:=10027) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768524800=1538231206 :=
  positive_midpoint (a:=35768401920) (b:=35768524800) (c:=35768647680) (lo:=1538226137) (mid:=1538231206) (hi:=1538236269) (u:=5069) (v:=5063) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35768770560=1538241312 :=
  positive_midpoint (a:=35768647680) (b:=35768770560) (c:=35768893440) (lo:=1538236269) (mid:=1538241312) (hi:=1538246296) (u:=5043) (v:=4984) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769089069=1538254433 :=
  positive_midpoint (a:=35768893440) (b:=35769089069) (c:=35769262080) (lo:=1538246296) (mid:=1538254433) (hi:=1538261583) (u:=8137) (v:=7150) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769016320=1538251348 :=
  positive_midpoint (a:=35768893440) (b:=35769016320) (c:=35769089069) (lo:=1538246296) (mid:=1538251348) (hi:=1538254433) (u:=5052) (v:=3085) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769139200=1538256514 :=
  positive_midpoint (a:=35769089069) (b:=35769139200) (c:=35769262080) (lo:=1538254433) (mid:=1538256514) (hi:=1538261583) (u:=2081) (v:=5069) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769753600=1538281895 :=
  positive_midpoint (a:=35769262080) (b:=35769753600) (c:=35770245120) (lo:=1538261583) (mid:=1538281895) (hi:=1538302088) (u:=20312) (v:=20193) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769507840=1538271762 :=
  positive_midpoint (a:=35769262080) (b:=35769507840) (c:=35769753600) (lo:=1538261583) (mid:=1538271762) (hi:=1538281895) (u:=10179) (v:=10133) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769384960=1538266644 :=
  positive_midpoint (a:=35769262080) (b:=35769384960) (c:=35769507840) (lo:=1538261583) (mid:=1538266644) (hi:=1538271762) (u:=5061) (v:=5118) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769630720=1538276802 :=
  positive_midpoint (a:=35769507840) (b:=35769630720) (c:=35769753600) (lo:=1538271762) (mid:=1538276802) (hi:=1538281895) (u:=5040) (v:=5093) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769999360=1538291995 :=
  positive_midpoint (a:=35769753600) (b:=35769999360) (c:=35770245120) (lo:=1538281895) (mid:=1538291995) (hi:=1538302088) (u:=10100) (v:=10093) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35769876480=1538286898 :=
  positive_midpoint (a:=35769753600) (b:=35769876480) (c:=35769999360) (lo:=1538281895) (mid:=1538286898) (hi:=1538291995) (u:=5003) (v:=5097) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35770122240=1538297013 :=
  positive_midpoint (a:=35769999360) (b:=35770122240) (c:=35770245120) (lo:=1538291995) (mid:=1538297013) (hi:=1538302088) (u:=5018) (v:=5075) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank279613FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35763716279:ℕ).primeCounting=1538033898 := c5 h0 h1
theorem rank279607FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35764483721:ℕ).primeCounting=1538065173 := c13 h0 h1
theorem rank279593FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35766274549:ℕ).primeCounting=1538138822 := c28 h0 h1
theorem rank279583FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35767553821:ℕ).primeCounting=1538191315 := c40 h0 h1
theorem rank279577FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35768321428:ℕ).primeCounting=1538222829 := c47 h0 h1
theorem rank279571FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35769089068:ℕ).primeCounting=1538254433 := c54 h0 h1
end ConfirmedCensus35763118080To36266434560
